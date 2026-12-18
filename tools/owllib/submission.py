"""owl submit: push a branch and open its pull request as a draft, with the template filled in.

`owl submit` refuses while the work tree has changes that are not committed, on
main, when main's tools/ differ from the branch's, when a check of `owl check`
fails, and, for a cell, while the account holds no granted claim on it. Then it
fills in the template of the pull request's kind: the cell id, the topic version
and the claim; the model, from each commit's Assisted-by or Co-Authored-By line;
each branch whose outcome is not determined, from the lint's report; the choices
the encoding makes, from the cell's NOTES.md; and what could not be checked, from
the cell's NOTES.md and the checks' flags. For a review, it fills in the
assignment, the kind, the commit read, the provisions, the count of blind cases
and the mismatches from the review's record, and what could not be checked from
the review's NOTES.md and the checks' flags. For a refresh or an amendment, it
lists each case of a merged review that the change moves to superseded, each
branch whose outcome is not determined and what could not be checked, as for a
cell. It ticks a box only where a check established it, and never the account
owner's. It pushes the branch to origin and opens the pull request on the
project's repository as a draft. Marking it ready for review is the account
owner's sign-off, so no command here does that.
"""

from __future__ import annotations

import re
import tomllib
from collections.abc import Callable, Iterable, Mapping, Sequence
from dataclasses import dataclass

from owllib import claiming, claims, ids, lintreport
from owllib.checks import base as check_base
from owllib.checks import cells as check_cells
from owllib.checks import review as check_review
from owllib.checks.scope import cell_of, fitting, jurisdiction_file
from owllib.gitdata import Commit, GitError
from owllib.github import GitHub, GitHubError

TEMPLATES = ".github/PULL_REQUEST_TEMPLATE"
MAIN = "main"
TOOLS = "tools"
NOTES = "NOTES.md"
LEFT_TO_A_PERSON = "Left to a person"
CHOICES = "Choices"
"""The heading of a cell's NOTES.md, and of the cell template, for the decisions of the encoding."""
CHANGES_A_CELL = ("cell", "refresh", "amendment")
"""The kinds whose pull request says which outcomes are not determined, and what was not checked."""
NOT_CHECKED = "Not checked"
"""The heading of a review's NOTES.md under which the reader says what they could not check."""
TRAILER_RE = re.compile(
    r"^(?:Assisted-by|Co-Authored-By):[ \t]*(?P<value>.+?)[ \t]*$", re.IGNORECASE | re.MULTILINE
)
EMAIL_RE = re.compile(r"[ \t]*<[^>]*>$")
FIELD_RE = re.compile(r"- (?P<field>[A-Z][A-Za-z ]*):.*")
BOX_RE = re.compile(r"- \[ \] (?P<text>.*)")
REMOTE_RE = re.compile(r"github\.com[:/](?P<owner>[^/]+)/(?P<name>[^/]+?)(?:\.git)?/?$")
CASE_WORDS = {
    "determined": "determined",
    "undetermined": "undetermined",
    "not-applicable": "not applicable",
    "no-rule": "no rule",
    "delegated": "delegated",
}
Write = Callable[[str], None]
RunChecks = Callable[[check_base.Context], list[check_base.Outcome]]


class SubmitError(Exception):
    """Why a branch cannot be submitted yet."""


@dataclass(frozen=True)
class Draft:
    """A pull request, ready to open."""

    kind: str
    title: str
    body: str
    branch: str
    head: str
    """The branch as the pull request names it: `owner:branch` from a fork."""
    refusal: str | None = None
    """Why a real submit would refuse, found by a dry run; None where it would go on."""


def models(commits: Iterable[Commit]) -> list[str]:
    """Return what the commits' Assisted-by and Co-Authored-By lines name, once each."""
    found: dict[str, None] = {}
    for commit in commits:
        for match in TRAILER_RE.finditer(commit.message):
            found.setdefault(EMAIL_RE.sub("", match["value"]), None)
    return list(found)


def section(text: str, heading: str) -> str:
    """Return what a Markdown file says under a second-level heading, or ""."""
    lines = text.replace("\r\n", "\n").split("\n")
    try:
        start = lines.index(f"## {heading}") + 1
    except ValueError:
        return ""
    rest = lines[start:]
    end = next((index for index, line in enumerate(rest) if line.startswith("## ")), len(rest))
    return "\n".join(rest[:end]).strip()


def versions_of(cell: lintreport.Cell, branch: int) -> str:
    """Write the first days of the versions a branch is part of."""
    starts = [
        version.in_force.start or "the start"
        for version in cell.versions
        if branch in version.branches
    ]
    if not starts:
        return "no version"
    shown = ", ".join(starts[:-1]) + (" and " if len(starts) > 1 else "") + starts[-1]
    return f"the version{'s' if len(starts) > 1 else ''} from {shown}"


def outcome_lines(cells: Sequence[lintreport.Cell]) -> list[str]:
    """Return a line for each branch with an outcome that is not determined, as the lint read it.

    A branch whose answer is in parts can give a determined answer with a part that is
    not, so a line names every kind of outcome its branch gives.
    """
    lines: list[str] = []
    for cell in cells:
        for index, branch in enumerate(cell.branches):
            own = [item for item in cell.outcomes if item.branch == index]
            cases = list(dict.fromkeys(CASE_WORDS[o.case] for o in own if o.case in CASE_WORDS))
            if cases in ([], [CASE_WORDS["determined"]]):
                continue
            human = any(item.case == "human" for item in own)
            searches = list(dict.fromkeys(s for item in own for s in item.searched))
            what = "an exception" if branch.kind == "exception" else "a branch"
            blocker = ", with a `human` blocker" if human else ""
            line = (
                f"- `{branch.name}`, {what} in {versions_of(cell, index)}: "
                f"{' and '.join(cases)}{blocker}. {branch.summary}"
            )
            if searches:
                line += " Searched: " + "; ".join(searches) + "."
            lines.append(line)
    return lines


def fill(
    template: str,
    fields: Mapping[str, str],
    sections: Mapping[str, str],
    ticked: Callable[[str], bool],
) -> str:
    """Fill in a pull request template.

    A field line such as `- Cell id:` takes its value, a section takes its text in
    place of the template's comment, and a box is ticked where `ticked` says so.
    """
    out: list[str] = []
    skipping = False
    for line in template.replace("\r\n", "\n").split("\n"):
        if line.startswith("## "):
            skipping = False
            out.append(line)
            text = sections.get(line.removeprefix("## "))
            if text is not None:
                out.extend(["", text, ""])
                skipping = True
            continue
        if skipping:
            continue
        field = FIELD_RE.fullmatch(line)
        box = BOX_RE.fullmatch(line)
        if field is not None and field["field"] in fields:
            out.append(f"- {field['field']}: {fields[field['field']]}")
        elif box is not None and ticked(box["text"]):
            out.append(f"- [x] {box['text']}")
        else:
            out.append(line)
    return "\n".join(out)


def established(outcomes: Sequence[check_base.Outcome]) -> Callable[[str], bool]:
    """Return which boxes of a template the checks established."""
    passed = {item.name for item in outcomes if item.passed or item.status == check_base.FLAGGED}
    every = all(item.status in (check_base.PASSED, check_base.FLAGGED) for item in outcomes)

    def ticked(text: str) -> bool:
        if text.startswith("I, the account owner"):
            return False
        if "`tools/owl check` passes" in text:
            return every
        if "changes only" in text:
            return "scope" in passed
        if "sign-off line" in text:
            return "signoff" in passed
        if "`lake exe owl-audit lint` passes" in text:
            return "lint" in passed
        return False

    return ticked


def remote_head(url: str, repository: str, branch: str) -> str:
    """Return how a pull request on `repository` names a branch pushed to `url`.

    Raises:
        SubmitError: the remote is not a repository on GitHub.
    """
    match = REMOTE_RE.search(url.strip())
    if match is None:
        raise SubmitError(f"origin is {url.strip()}, not a repository on GitHub")
    if f"{match['owner']}/{match['name']}".lower() == repository.lower():
        return branch
    return f"{match['owner']}:{branch}"


def cell_ids(context: check_base.Context) -> list[str]:
    """Return the ids of the cells the change touches, from their cell.toml on the head."""
    found: list[str] = []
    for folder in sorted({p[0] for c in context.changes if (p := cell_of(c.path))}):
        raw = context.head_tree.read(f"{folder}/{ids.CELL_FILE}")
        try:
            identifier = tomllib.loads(raw.decode("utf-8")).get("id") if raw else None
        except (UnicodeDecodeError, tomllib.TOMLDecodeError):
            identifier = None
        if isinstance(identifier, str):
            found.append(identifier)
    return found


def jurisdiction_ids(context: check_base.Context) -> list[str]:
    """Return the ids of the jurisdictions whose own files the change touches."""
    found: list[str] = []
    for folder in sorted({p[0] for c in context.changes if (p := jurisdiction_file(c.path))}):
        raw = context.head_tree.read(f"{folder}/{ids.REGISTRY_FILE}")
        try:
            identifier = tomllib.loads(raw.decode("utf-8")).get("id") if raw else None
        except (UnicodeDecodeError, tomllib.TOMLDecodeError):
            identifier = None
        if isinstance(identifier, str):
            found.append(identifier)
    return found


def granted_claim(github: GitHub, cell: str) -> int | None:
    """Return the account's granted claim on a cell, or None when it holds none."""
    login = github.login()
    for issue in claiming.open_claims(github):
        requested, _ = claims.requested_cell(issue)
        if requested == cell and issue.author == login and issue.outcome == claims.GRANTED:
            return issue.number
    return None


def notes_parts(
    context: check_base.Context, heading: str, folders: Sequence[str] | None = None
) -> list[str]:
    """Return what each NOTES.md says under a heading: a block for each that says anything.

    The NOTES.md read are the cells' own, or those of `folders` where given.
    """
    parts: list[str] = []
    for folder in check_cells.folders(context) if folders is None else folders:
        raw = context.head_tree.read(f"{folder}/{NOTES}")
        text = section(raw.decode("utf-8", "replace"), heading) if raw else ""
        if text:
            parts.append(f"From `{folder}/{NOTES}`, under {heading}:\n\n{text}")
    return parts


def choices(context: check_base.Context) -> str:
    """Return each decision the encoding makes, as the cells' NOTES.md give it under Choices."""
    return "\n\n".join(notes_parts(context, CHOICES)) or f"None: no {NOTES} names a choice."


def what_was_not_checked(
    context: check_base.Context,
    outcomes: Sequence[check_base.Outcome],
    folders: Sequence[str] | None = None,
    heading: str = LEFT_TO_A_PERSON,
) -> str:
    """Return what NOTES.md leaves to a person, and each flag of the checks.

    The NOTES.md read are the cells' own, or those of `folders` where given, under `heading`.
    """
    parts = notes_parts(context, heading, folders)
    flags = [f"- {item.name}: {flag}" for item in outcomes for flag in item.flags]
    if flags:
        parts.append("Flagged by the checks, for a person to read:\n\n" + "\n".join(flags))
    return "\n\n".join(parts) or "Nothing: no check flagged anything."


def provision_lines(record: Mapping[str, object]) -> list[str]:
    """Return a line for each provision a review's reader found, and each found by one side."""
    lines = [
        f"- {table['jurisdiction']} {table['provision']}@{table['version']}, in {table['language']}"
        for table in check_review.tables(record, "provisions")
    ]
    unmatched = [
        f"- {table['jurisdiction']} {table['provision']}@{table['version']}, found by the "
        f"{table['found_by']}: {table['why']}"
        for table in check_review.tables(record, "unmatched")
    ]
    if unmatched:
        lines += ["", "Found by one side only:", "", *unmatched]
    return lines or ["None."]


def mismatch_lines(record: Mapping[str, object]) -> list[str]:
    """Return a line for each mismatch: its case, its ending, why, and its pull request."""
    lines: list[str] = []
    for table in check_review.tables(record, "mismatches"):
        number = table.get("pull_request")
        changed = f" Pull request #{number}." if isinstance(number, int) and number > 0 else ""
        ending = f"{table['ending']}. {table['reason']}{changed}"
        lines.append(f"- `{table['case']}`, on {table['date']}: {ending}")
    return lines or ["None."]


def review_parts(
    context: check_base.Context, outcomes: Sequence[check_base.Outcome]
) -> tuple[dict[str, str], dict[str, str]]:
    """Return the fields and sections of a review's pull request, from the review it adds.

    A review pull request adds one review. For another kind, or with no review added or
    a record that cannot be read, nothing is filled in.
    """
    added = sorted(check_review.added(context), key=lambda review: review.folder)
    if context.kind != "review" or not added:
        return {}, {}
    review = added[0]
    raw = context.head_tree.read(f"{review.folder}/{check_review.RECORD}")
    try:
        record = tomllib.loads(raw.decode("utf-8")) if raw else None
    except (UnicodeDecodeError, tomllib.TOMLDecodeError):
        record = None
    if not isinstance(record, dict):
        return {}, {}
    found, _ = check_cells.read(context)
    theorems = sum(
        case.origin == check_review.REVIEW and case.review == review.name
        for cell in found
        if cell.folder == review.cell
        for case in cell.cases
    )
    left = sum(
        table.get("ending") != check_review.FIXED
        for table in check_review.tables(record, "mismatches")
    )
    fields = {
        "Assignment": f"#{record.get('assignment')}",
        "Kind": str(record.get("kind")),
        "Commit read": str(record.get("commit")),
    }
    sections = {
        "Provisions found": "\n".join(provision_lines(record)),
        "Blind cases": (
            f"{theorems + left}: {theorems} in `{check_review.CASES}`, and {left} that left it."
        ),
        "Mismatches": "\n".join(mismatch_lines(record)),
        "What could not be checked": what_was_not_checked(
            context, outcomes, [review.folder], NOT_CHECKED
        ),
    }
    return fields, sections


def superseded_parts(context: check_base.Context) -> dict[str, str]:
    """Return the section of a refresh or an amendment that lists what it changes in reviews.

    It lists the cases it supersedes, and the new fields of Local it gives a review's literals.
    """
    if context.kind not in ("refresh", "amendment"):
        return {}
    lines: list[str] = []
    for review in check_review.reviews(context):
        if not context.base_tree.exists(f"{review.folder}/{check_review.RECORD}"):
            continue
        before = check_review.read_record(context.base_tree, review)
        after = check_review.read_record(context.head_tree, review)
        kept = len(check_review.tables(before, check_review.SUPERSEDED))
        lines.extend(
            f"- `{table['case']}`, of review {review.name}: {table['reason']}"
            for table in check_review.tables(after, check_review.SUPERSEDED)[kept:]
        )
        path = f"{review.folder}/{check_review.CASES}"
        found = check_review.tokens(check_review.text_at(context.head_tree, path))
        fields = check_review.new_fields(review.cell, context)
        given = {found[start].text for start, _ in check_review.assignments(found, fields)}
        lines.extend(
            f"- `{field}`, a new field of `Local`, in the literals of review {review.name}, with "
            "the value that `fromStandard` gives it"
            for field in fields
            if field in given
        )
    return {"Superseded cases": "\n".join(lines) or "None."}


def cell_parts(
    context: check_base.Context,
    github: GitHub,
    outcomes: Sequence[check_base.Outcome],
    cells: Sequence[str],
) -> tuple[dict[str, str], dict[str, str], str | None]:
    """Return the fields and sections of a pull request that changes a cell, and any refusal.

    Each such kind says which outcomes are not determined and what could not be checked.
    A cell also gives its topic version, its claim and its choices, and is refused while
    the account holds no granted claim on it.
    """
    fields: dict[str, str] = {}
    sections: dict[str, str] = {}
    if context.kind not in CHANGES_A_CELL:
        return fields, sections, None
    found, _ = check_cells.read(context)
    lines = outcome_lines(found)
    sections["Outcomes that are not determined"] = (
        "\n".join(lines) or "None: every branch gives a determined answer."
    )
    sections["What could not be checked"] = what_was_not_checked(context, outcomes)
    if context.kind != "cell":
        return fields, sections, None
    headers = [cell.header for cell in found if cell.header is not None]
    if headers:
        fields["Topic version"] = str(headers[0].topic_version)
    sections[CHOICES] = choices(context)
    claim = granted_claim(github, cells[0]) if cells else None
    if claim is not None:
        fields["Claim"] = f"#{claim}"
        return fields, sections, None
    refusal = (
        f"you hold no granted claim on {', '.join(cells) or 'the cell'}; claim it "
        "with owl claim, and while CONTRIBUTING.md says that cells cannot be claimed "
        "yet, do not submit"
    )
    return fields, sections, refusal


def kind_of(context: check_base.Context, kind: str | None) -> str:
    """Return the kind of pull request: the one named, or the one the change fits.

    Raises:
        SubmitError: none is named, and the change fits no kind or more than one.
    """
    if kind is not None:
        return kind
    kinds = fitting(context.changes, context.base_tree, context.head_tree)
    if len(kinds) != 1:
        shown = ", ".join(kinds) or "no kind a contributor may send"
        raise SubmitError(f"name the kind with --kind: the change fits {shown}")
    return kinds[0]


def check_tools(context: check_base.Context, github: GitHub) -> None:
    """Refuse when main's tools/ on GitHub differ from the branch's.

    Raises:
        SubmitError: they differ, or main's tools/ cannot be found.
        GitError: the branch's tools/ cannot be read.
    """
    tree = github.get(github.path("git", "trees", MAIN))
    remote = next(
        (item.get("sha") for item in tree.get("tree", []) if item.get("path") == TOOLS), None
    )
    if remote is None:
        raise SubmitError(f"{github.repository}'s {MAIN} has no {TOOLS}/ folder")
    local = context.repository.git("rev-parse", f"{context.head}:{TOOLS}").decode().strip()
    if local != remote:
        raise SubmitError(
            f"this branch's {TOOLS}/ are not {MAIN}'s, so the checks here may not be CI's: "
            "rebase the branch onto main, run owl check again, then owl submit"
        )


def prepare(  # noqa: PLR0913  (each is one input of the pull request)
    context: check_base.Context,
    github: GitHub,
    *,
    kind: str | None,
    model: str | None,
    title: str | None,
    run_checks: RunChecks,
    need_claim: bool = True,
) -> Draft:
    """Check a branch and return its pull request, filled in; nothing is sent.

    Raises:
        SubmitError: the branch cannot be submitted yet, with the reason.
        GitError: git cannot read the branch.
        GitHubError: a call to GitHub failed.
        lintreport.LintReportError: the lint could not run.
    """
    repository = context.repository
    branch = repository.git("rev-parse", "--abbrev-ref", "HEAD").decode().strip()
    if branch in ("HEAD", MAIN):
        raise SubmitError("work on a branch of your own, not on main or a detached HEAD")
    if repository.uncommitted():
        raise SubmitError("commit your changes first: owl submit sends commits only")
    context.kind = kind_of(context, kind)
    template_path = context.root / TEMPLATES / f"{context.kind}.md"
    if not template_path.is_file():
        raise SubmitError(f"a {context.kind} pull request has no template, so open it by hand")
    check_tools(context, github)
    outcomes = run_checks(context)
    failed = [item.name for item in outcomes if item.status == check_base.FAILED]
    if failed:
        raise SubmitError(f"these checks failed: {', '.join(failed)}; owl check shows why")
    named = [model] if model else models(context.commits)
    if not named:
        raise SubmitError(
            "no commit names a model in an Assisted-by or Co-Authored-By line; add one, "
            "or name the agent and the model with --model"
        )
    fields: dict[str, str] = {}
    sections: dict[str, str] = {"Model": "\n".join(f"- {name}" for name in named)}
    cells = cell_ids(context)
    if cells:
        fields["Cell id"] = ", ".join(cells)
    cell_fields, cell_sections, refusal = cell_parts(context, github, outcomes, cells)
    if refusal is not None and need_claim:
        raise SubmitError(refusal)
    fields.update(cell_fields)
    sections.update(cell_sections)
    review_fields, review_sections = review_parts(context, outcomes)
    fields.update(review_fields)
    sections.update(review_sections)
    sections.update(superseded_parts(context))
    places = jurisdiction_ids(context)
    if places:
        fields["Jurisdiction id"] = ", ".join(places)
    body = fill(template_path.read_text(encoding="utf-8"), fields, sections, established(outcomes))
    subject = context.commits[0].message.split("\n", 1)[0] if context.commits else ""
    url = repository.git("remote", "get-url", "origin").decode()
    return Draft(
        context.kind,
        title or subject,
        body,
        branch,
        remote_head(url, github.repository, branch),
        refusal,
    )


def show(draft: Draft, write: Write) -> int:
    """Print what a submit would send, and return the status that it would end with."""
    if draft.refusal is None:
        write(f"owl submit: would push {draft.branch} to origin and open, as a draft:")
    else:
        write(
            "owl submit: a real submit would refuse, for the reason on the last line; once "
            f"that is resolved, it would push {draft.branch} to origin and open, as a draft:"
        )
    write(f"title: {draft.title}\nhead: {draft.head}\n\n{draft.body}")
    if draft.refusal is None:
        return 0
    write(f"owl submit: a real submit would refuse, and send nothing: {draft.refusal}")
    return 1


def submit(  # noqa: PLR0913  (each is one input of the command)
    context: check_base.Context,
    github: GitHub,
    *,
    kind: str | None = None,
    model: str | None = None,
    title: str | None = None,
    dry_run: bool = False,
    run_checks: RunChecks,
    write: Write = print,
) -> int:
    """Check a branch, push it and open its pull request as a draft; return the exit status."""
    try:
        draft = prepare(
            context,
            github,
            kind=kind,
            model=model,
            title=title,
            run_checks=run_checks,
            need_claim=not dry_run,
        )
        if dry_run:
            return show(draft, write)
        context.repository.git(
            "push", "--set-upstream", "origin", f"HEAD:refs/heads/{draft.branch}"
        )
        created = github.send(
            "POST",
            github.path("pulls"),
            {
                "title": draft.title,
                "head": draft.head,
                "base": MAIN,
                "body": draft.body,
                "draft": True,
            },
        )
    except (SubmitError, GitError, GitHubError, lintreport.LintReportError) as error:
        write(f"owl submit: {error}")
        return 1
    write(f"Opened the pull request as a draft: {created['html_url']}")
    write("Only the account's owner marks it ready for review, after reading it.")
    return 0
