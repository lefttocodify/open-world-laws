"""The verdict: what the trusted stage of CI concludes about a pull request.

The verdict workflow runs from main's copy of its workflow file, with a checkout of
main, so its code and its rules are main's whatever the pull request changes. The
pull request is data:

- its commits are fetched as git objects and read with owllib.gitdata, never
  checked out, built or run here;
- its description, author, number and draft flag come from the event that GitHub
  wrote, and are checked before anything uses them. Only a first line that is
  exactly one of the templates' headings declares a kind;
- the Lean build and the axiom audit run in another job, which holds no secret and
  no write token, with main's lakefile and audit program over the pull request's
  Lean files (see `stage`). Its result reaches the verdict as one word. A pull
  request that changes that build tooling is built by the job on a mix of main's
  tooling and its own Lean files, so the job's result is not judged: a person
  merges it, whatever kind it declares;
- on a review pull request, the mutation check runs in a job of the same kind,
  which changes copies of each reviewed cell and runs its cases against each
  (owllib.mutants). Its result reaches the verdict as one word, which can make the
  pull request wait for a person and never makes it fail.

The verdict repeats the mechanical checks of owl check with main's code, and says
whether the pull request passed and whether it may merge with no person, in words
from fixed lists: nothing the pull request wrote reaches the commit status, the
step outputs, a label or a command.

It also gives the pull request the label of the kind it declares, such as
"kind: cell". Once it merges, the claim job counts an account's merged cells and
cross-reads by those labels. A closed pull request is left alone, so that editing
its description after it merged changes neither its label nor its status.
"""

from __future__ import annotations

import html
import re
from collections.abc import Iterable, Mapping, Sequence
from dataclasses import dataclass
from pathlib import Path
from typing import Any

from owllib import checks, mutants
from owllib.checks import base as check_base
from owllib.checks.scope import KINDS, SAFE_PATH_RE, cell_of, kind_from_body
from owllib.gitdata import REGULAR, GitError, Repository
from owllib.pin import Pin

SHA_RE = re.compile(r"[0-9a-f]{40}")
LOGIN_RE = re.compile(r"[A-Za-z0-9](?:[A-Za-z0-9-]{0,38})(?:\[bot\])?")
MAIN = "main"
CONTEXT = "verdict"
SUCCESS = "success"
FAILURE = "failure"
YES = "yes"
NO = "no"
LEAN_RESULTS = (SUCCESS, FAILURE, "cancelled", "skipped")
UNKNOWN = "unknown"
MAINTENANCE = "maintenance"
STATES = ("open", "closed")
# The label of each kind of pull request, as .github/labels.yml lists it.
KIND_LABELS = {name: "kind: " + name.replace("-", " ") for name in KINDS}
MERGED_NEEDED = 2
DESCRIPTION_LIMIT = 140
# Where the verdict looks for the lint's report when it is given none: nowhere, so
# the checks that need it fail rather than run Lean in the job that holds a token.
MISSING_REPORT = Path("/nonexistent/lint-report.json")
OUTPUT_RE = re.compile(
    r"(?:state=(?:success|failure)|automatic=(?:yes|no)|kind=[a-z-]+"
    r"|word=(?:caught|survived|nothing|unjudged))"
)
# What the Lean job takes from main whatever the pull request holds: the package's
# build files and the audit program, the build tooling. Everything else under OWL/ is
# the pull request's.
LEAN_FOLDER = "OWL/"
TOOLING_FILES = frozenset(
    {"lakefile.toml", "lakefile.lean", "lake-manifest.json", "lean-toolchain"}
)
TOOLING_FOLDERS = ("OWL/Audit/",)
TOOLING_REASON = "it changes the build tooling"
REVIEW = "review"
MUTANTS = "mutants"
"""The mutation check's name among the outcomes, as its job is named."""
REVIEWS = "reviews"


class VerdictError(ValueError):
    """Input the verdict refuses to read: it decides nothing from it."""


@dataclass(frozen=True)
class Request:
    """The pull request, as the event describes it once each field is checked."""

    number: int
    head: str
    body: str
    author: str
    draft: bool
    closed: bool = False

    @classmethod
    def from_event(cls, event: Mapping[str, Any]) -> Request:
        """Read the pull request of a pull_request or pull_request_target event.

        Raises:
            VerdictError: a field is missing, of the wrong type or malformed, or the
                pull request is not against main.
        """
        pull = event.get("pull_request")
        if not isinstance(pull, Mapping):
            raise VerdictError("the event describes no pull request")
        number = pull.get("number")
        if not isinstance(number, int) or isinstance(number, bool) or number < 1:
            raise VerdictError("the pull request's number is not a positive integer")
        head = field(pull, "head", "sha")
        if SHA_RE.fullmatch(head) is None:
            raise VerdictError("the head is not a full commit id")
        if field(pull, "base", "ref") != MAIN:
            raise VerdictError("the pull request is not against main")
        body = pull.get("body") or ""
        if not isinstance(body, str):
            raise VerdictError("the description is not text")
        draft = pull.get("draft")
        if not isinstance(draft, bool):
            raise VerdictError("the draft flag is not true or false")
        state = pull.get("state")
        if state not in STATES:
            raise VerdictError("the pull request is neither open nor closed")
        author = field(pull, "user", "login")
        return cls(number, head, body, author, draft, closed=state == "closed")


def field(data: Mapping[str, Any], outer: str, inner: str) -> str:
    """Return a string nested one level down in the event.

    Raises:
        VerdictError: it is not there, or is not a string.
    """
    holder = data.get(outer)
    value = holder.get(inner) if isinstance(holder, Mapping) else None
    if not isinstance(value, str):
        raise VerdictError(f"the event has no {outer}.{inner}")
    return value


def declared_kind(body: str) -> tuple[str, bool]:
    """Return the kind a description declares, and whether it declares one at all.

    A description that declares none is a maintenance pull request, which a person
    reviews and merges.
    """
    kind = kind_from_body(body)
    return (kind, True) if kind is not None else (MAINTENANCE, False)


def lean_result(text: str) -> str:
    """Return the Lean job's result if it is one GitHub gives, and 'unknown' otherwise."""
    return text if text in LEAN_RESULTS else UNKNOWN


def mutation(kind: str, result: str, word: str) -> tuple[check_base.Outcome, ...]:
    """Return the mutation check's outcome, from its job's result and the word it gave.

    The job runs on a review pull request only, and never fails one. A change that
    every case let through, a change it could not judge, and a job that did not end
    with a word are each flagged for a person.
    """
    if kind != REVIEW:
        return ()
    log = "the log of the mutants job"
    if lean_result(result) != SUCCESS:
        flag = f"the mutation check did not end ({lean_result(result)}): a person reads {log}"
    elif word == mutants.SURVIVED:
        flag = (
            "a change to a reviewed cell survived every case: "
            f"{log} names each such change and its place, and a person decides whether a "
            "case is missing"
        )
    elif word == mutants.UNJUDGED:
        flag = f"the mutation check could not judge every change: {log} says why"
    elif word == mutants.CAUGHT:
        return (check_base.Outcome(MUTANTS, check_base.PASSED, notes=("every change caught",)),)
    elif word == mutants.NOTHING:
        return (check_base.Outcome(MUTANTS, check_base.PASSED, notes=("nothing to change",)),)
    else:
        flag = f"the mutation check gave no word: a person reads {log}"
    return (check_base.Outcome(MUTANTS, check_base.FLAGGED, flags=(flag,)),)


def plain(text: str) -> str:
    """Write text from a check for a Markdown summary, so it renders as text only."""
    flat = " ".join(text.split())
    return html.escape(flat).replace("`", "&#96;").replace("|", "&#124;")


@dataclass(frozen=True)
class Verdict:
    """What the verdict concludes: passed or failed, and merged by whom."""

    state: str
    kind: str
    declared: bool
    automatic: bool
    lean: str
    outcomes: tuple[check_base.Outcome, ...]
    failed: tuple[str, ...]
    waiting: tuple[str, ...]
    """Why a person merges it, when it passed but is not automatic."""
    tooling: tuple[str, ...] = ()
    """The build tooling it changes. When there is any, the Lean job is not judged."""

    def description(self) -> str:
        """Return the commit status's description: fixed words and names of checks."""
        if self.state == FAILURE:
            text = "Failed: " + ", ".join(self.failed)
        elif self.automatic:
            text = "Passed; it merges automatically"
        else:
            text = "Passed; a person merges it: " + "; ".join(self.waiting)
        return text if len(text) <= DESCRIPTION_LIMIT else text[: DESCRIPTION_LIMIT - 3] + "..."

    def outputs(self) -> dict[str, str]:
        """Return the step outputs, every one from a fixed list.

        Raises:
            VerdictError: a value is outside its list, which would be a bug here.
        """
        values = {
            "state": self.state,
            "automatic": YES if self.automatic else NO,
            "kind": self.kind,
        }
        for key, value in values.items():
            if OUTPUT_RE.fullmatch(f"{key}={value}") is None or (
                key == "kind" and value not in KINDS
            ):
                raise VerdictError(f"output {key} has a value outside its list")
        return values

    def labels(self, current: Iterable[str]) -> tuple[list[str], list[str]]:
        """Return the labels to add and to remove, given the pull request's labels.

        The pull request ends with its kind's label and no other kind's. Labels that
        name no kind, such as a maintainer's, stay as they are.
        """
        wanted = KIND_LABELS[self.kind]
        have = set(current)
        stale = sorted(label for label in KIND_LABELS.values() if label in have and label != wanted)
        return ([] if wanted in have else [wanted]), stale

    def lean_report(self) -> str:
        """Return the Lean job's result as the summary reports it."""
        if self.tooling:
            return f"not judged, since {TOOLING_REASON} (the job's result: {self.lean})"
        return self.lean

    def summary(self, number: int, head: str) -> str:
        """Return the run's summary in Markdown, with every text from a check escaped."""
        lines = [
            f"## Verdict on pull request #{number}, commit {head[:12]}",
            "",
            f"**{self.description()}**",
            "",
            f"Kind: {self.kind}" + ("" if self.declared else " (no kind declared)"),
            f"Lean build and axiom audit, with main's tooling: {self.lean_report()}",
            "",
            "| Check | Result |",
            "| --- | --- |",
        ]
        lines += [f"| {item.name} | {item.status} |" for item in self.outcomes]
        details = [
            f"- {item.name}: {plain(line)}"
            for item in self.outcomes
            for line in (*item.problems, *(f"flag: {flag}" for flag in item.flags), *item.notes)
        ]
        if details:
            lines += ["", "### Details", "", *details]
        if self.tooling:
            lines += ["", "### Build tooling it changes", ""]
            lines += [f"- {plain(path)}" for path in self.tooling]
        if self.waiting and self.state == SUCCESS:
            lines += ["", "### Why a person merges it", ""]
            lines += [f"- {reason}" for reason in self.waiting]
        return "\n".join(lines) + "\n"


def judge(  # noqa: PLR0913  (each is one input the verdict reads)
    request: Request,
    outcomes: Sequence[check_base.Outcome],
    lean: str,
    merged: int,
    tooling: Sequence[str] = (),
    *,
    mutated: tuple[str, str] = ("skipped", ""),
) -> Verdict:
    """Decide the verdict from the checks' outcomes, the Lean job's result and the author.

    It passes when no check failed and the Lean job succeeded. It merges with no
    person only when it passed, declares a kind that merges automatically, every
    check is built and flags nothing for a person, it is not a draft, and its author
    has had at least two pull requests merged before.

    A pull request that changes the build tooling, `tooling`, leaves the Lean job's
    result unjudged: the job built main's tooling with the pull request's other Lean
    files, a mix that need not build. Such a pull request passes or fails on the
    other checks alone, and a person merges it, whatever kind it declares. The
    untrusted build of the check stage builds its own tooling.

    On a review pull request, `mutated` holds the mutation job's result and the word
    it gave, which become one more outcome (`mutation`).
    """
    kind, declared = declared_kind(request.body)
    outcomes = (*outcomes, *mutation(kind, *mutated))
    lean = lean_result(lean)
    failed = [item.name for item in outcomes if item.status == check_base.FAILED]
    if lean != SUCCESS and not tooling:
        failed.append(f"Lean build or audit ({lean})")
    waiting: list[str] = []
    if not declared:
        waiting.append("it declares no kind")
    elif not KINDS[kind].automatic:
        waiting.append(f"a {kind} pull request is merged by a person")
    if tooling:
        waiting.append(TOOLING_REASON)
    not_built = [item.name for item in outcomes if item.status == check_base.NOT_BUILT]
    if not_built:
        waiting.append(f"not built yet: {', '.join(not_built)}")
    flagged = [item.name for item in outcomes if item.status == check_base.FLAGGED]
    if flagged:
        waiting.append(f"flagged for a person: {', '.join(flagged)}")
    if request.draft:
        waiting.append("it is a draft")
    if merged < MERGED_NEEDED:
        pulls = "pull request" if merged == 1 else "pull requests"
        waiting.append(f"its author has {merged} merged {pulls}; {MERGED_NEEDED} are needed")
    return Verdict(
        state=FAILURE if failed else SUCCESS,
        kind=kind,
        declared=declared,
        automatic=not failed and not waiting,
        lean=lean,
        outcomes=tuple(outcomes),
        failed=tuple(failed),
        waiting=tuple(waiting),
        tooling=tuple(tooling),
    )


def head_of(repository: Repository, request: Request) -> str:
    """Return the pull request's head, once git holds exactly that commit.

    Raises:
        VerdictError: the commit was not fetched.
    """
    try:
        head = repository.resolve(request.head)
    except GitError as error:
        raise VerdictError(f"commit {request.head} was not fetched") from error
    if head != request.head:
        raise VerdictError(f"{request.head} names {head}, another commit")
    return head


@dataclass(frozen=True)
class Examined:
    """What the verdict's checks found in a pull request, and the build tooling it changes."""

    outcomes: tuple[check_base.Outcome, ...]
    tooling: tuple[str, ...] = ()


def examine(  # noqa: PLR0913  (each is one input the checks read)
    root: Path,
    request: Request,
    *,
    cache: Path | None = None,
    mirror_folder: Path | None = None,
    pinned: Pin | None = None,
    lint_report: Path | None = None,
) -> Examined:
    """Run every check on the pull request, and find the build tooling it changes.

    Raises:
        VerdictError: the head was not fetched.
        GitError: git cannot read the commits.
    """
    outcomes = run_checks(
        root,
        request,
        cache=cache,
        mirror_folder=mirror_folder,
        pinned=pinned,
        lint_report=lint_report,
    )
    return Examined(tuple(outcomes), tooling_changes(root, request))


def run_checks(  # noqa: PLR0913  (each is one input the checks read)
    root: Path,
    request: Request,
    *,
    cache: Path | None = None,
    mirror_folder: Path | None = None,
    pinned: Pin | None = None,
    lint_report: Path | None = None,
) -> list[check_base.Outcome]:
    """Run every check of owl check on the pull request, with the rules in `root`.

    `root` is a checkout of main that also holds the pull request's fetched commits.
    The change runs from where the head left main to the head. What the lint found
    comes from `lint_report`, the report of the Lean job, which ran main's lint
    over the staged files before building any of them. The verdict never runs Lean
    itself, so without a report every check that needs one fails.

    Raises:
        VerdictError: the head was not fetched.
        GitError: git cannot read the commits.
    """
    repository = Repository(root)
    head = head_of(repository, request)
    base = repository.merge_base(repository.resolve("HEAD"), head)
    kind, _ = declared_kind(request.body)
    context = check_base.Context(
        root,
        repository,
        base,
        head,
        kind=kind,
        cache=cache,
        mirror_folder=mirror_folder,
        pinned=pinned,
        lint_report=lint_report or MISSING_REPORT,
    )
    return checks.run(context)


def is_tooling(path: str) -> bool:
    """Say whether a path is one the Lean job always takes from main."""
    return path in TOOLING_FILES or path.startswith(TOOLING_FOLDERS)


def tooling_changes(root: Path, request: Request) -> tuple[str, ...]:
    """Return the build tooling that the pull request changes, from where it left main.

    A rename counts at both of its paths, and a change undone by a later commit
    does not count.

    Raises:
        VerdictError: the head was not fetched.
        GitError: git cannot read the commits.
    """
    repository = Repository(root)
    head = head_of(repository, request)
    base = repository.merge_base(repository.resolve("HEAD"), head)
    paths = (change.path for change in repository.changes(base, head))
    return tuple(sorted(path for path in paths if is_tooling(path)))


def stage(root: Path, request: Request, target: Path) -> list[str]:
    """Write main's files to an empty folder, with the pull request's Lean changes on top.

    The Lean job builds and audits the folder. Main's lakefile, toolchain and audit
    program stay main's, whatever the pull request holds; every other change under
    OWL/ is the pull request's, applied as a rebase would. Files are read as git
    objects and written as plain files: no symbolic link, no submodule, no path
    with a hidden or unusual name, and no folder outside `target`.

    Returns the problems that stopped it, or nothing once the folder is written.

    Raises:
        VerdictError: the head was not fetched, or `target` is not an empty folder.
        GitError: git cannot read the commits.
    """
    if target.exists() and any(target.iterdir()):
        raise VerdictError(f"{target} is not empty")
    repository = Repository(root)
    head = head_of(repository, request)
    main = repository.resolve("HEAD")
    base = repository.merge_base(main, head)
    changes = [
        change
        for change in repository.changes(base, head)
        if change.path.startswith(LEAN_FOLDER) and not is_tooling(change.path)
    ]
    problems = [
        f"{ascii(change.path)[1:-1]}: not a plain file with a plain name"
        for change in changes
        if SAFE_PATH_RE.fullmatch(change.path) is None
        or "/." in f"/{change.path}"
        or (change.status != "D" and change.new_mode != REGULAR)
    ]
    if problems:
        return problems
    files: dict[str, bytes | None] = {}
    main_tree = repository.tree(main)
    for path, entry in main_tree.entries.items():
        if entry.mode == REGULAR and SAFE_PATH_RE.fullmatch(path) and "/." not in f"/{path}":
            files[path] = main_tree.read(path)
    head_tree = repository.tree(head)
    for change in changes:
        files[change.path] = None if change.status == "D" else head_tree.read(change.path)
    target.mkdir(parents=True, exist_ok=True)
    for path, content in sorted(files.items()):
        if content is None:
            continue
        destination = target.joinpath(*path.split("/"))
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_bytes(content)
    return []


def reviewed_cells(root: Path, request: Request) -> tuple[str, ...]:
    """Return the folder of each cell whose reviews the pull request changes.

    The change runs from where the head left main to the head, and only paths the
    stage writes count: a plain name under a cell's `reviews/`.

    Raises:
        VerdictError: the head was not fetched.
        GitError: git cannot read the commits.
    """
    repository = Repository(root)
    head = head_of(repository, request)
    base = repository.merge_base(repository.resolve("HEAD"), head)
    found: set[str] = set()
    for change in repository.changes(base, head):
        place = cell_of(change.path)
        if (
            place is not None
            and place[1].startswith(f"{REVIEWS}/")
            and SAFE_PATH_RE.fullmatch(change.path)
            and "/." not in f"/{change.path}"
        ):
            found.add(place[0])
    return tuple(sorted(found))
