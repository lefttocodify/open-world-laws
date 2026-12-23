"""The command line of tools/owl.

Each command is a subcommand: `tools/owl setup`, `tools/owl check` and so on.
Commands that are not built yet say so, and say what they wait for, instead of
failing in some other way.
"""

from __future__ import annotations

import argparse
import os
import sys
import tempfile
import webbrowser
from collections.abc import Callable, Sequence
from dataclasses import dataclass
from datetime import UTC, datetime
from pathlib import Path

from owllib import (
    assigning,
    checks,
    claiming,
    environment,
    ids,
    ledger,
    mirror,
    mutants,
    pin,
    points,
    request,
    scaffold,
    scoring,
    submission,
    world,
)
from owllib.checks import base as check_base
from owllib.checks.scope import KINDS
from owllib.gitdata import GitError, Repository
from owllib.github import REPOSITORY, GitHub, GitHubError

ROOT = Path(__file__).resolve().parents[2]
FAILED = 1
NOT_BUILT = 3


@dataclass(frozen=True)
class Pending:
    """A command that is not built yet."""

    summary: str
    waits_for: str


PENDING: dict[str, Pending] = {
    "refresh": Pending(
        "Show which of a cell's provisions have a newer version in the mirror",
        "the export of each cell's citations as data, which comes with the Lean lint, "
        "and the job that moves the pin",
    ),
}

Handler = Callable[[argparse.Namespace], int]


def command_setup(arguments: argparse.Namespace) -> int:
    """Check Lean, the toolchain and the GitHub login, fetch the mirror, and build."""
    cache = arguments.cache or mirror.cache_home()
    steps = environment.setup(arguments.root, cache, build_package=not arguments.no_build)
    for step in steps:
        mark = "ok  " if step.ok else "FAIL"
        first, *rest = step.detail.splitlines() or [""]
        print(f"{mark}  {step.name}: {first}")
        for line in rest:
            print(f"      {line}")
    failed = [step.name for step in steps if not step.ok]
    if failed:
        print(f"setup failed: {', '.join(failed)}")
        return FAILED
    print("setup passed")
    return 0


def command_mirror(arguments: argparse.Namespace) -> int:
    """Print the folder that holds the text mirror at the pinned commit, as setup fetched it."""
    cache = arguments.cache or mirror.cache_home()
    try:
        pinned = pin.read(arguments.root)
        mirror.open_pinned(pinned, cache=cache)
    except (pin.PinError, mirror.MirrorError) as error:
        print(f"owl mirror: {error}", file=sys.stderr)
        return FAILED
    print(mirror.cache_repository(cache, pinned.repo))
    return 0


def project_remotes(repository: Repository, project: str) -> list[str]:
    """Return the remotes whose address is the project's repository, `owner/name`, by name.

    A clone of the project names it `origin`; a clone of a fork, such as
    `gh repo fork --clone` makes, names the fork `origin` and the project `upstream`.
    """
    try:
        listed = repository.git("config", "--get-regexp", r"^remote\..*\.url$").decode()
    except GitError:
        return []
    found: list[str] = []
    for line in listed.splitlines():
        key, _, url = line.partition(" ")
        match = submission.REMOTE_RE.search(url.strip())
        owner_name = f"{match['owner']}/{match['name']}" if match else ""
        if owner_name.lower() == project.lower():
            found.append(key.removeprefix("remote.").removesuffix(".url"))
    return sorted(found)


def main_candidates(repository: Repository, project: str = REPOSITORY) -> list[str]:
    """Return the branches that may hold the project's main, the likeliest first.

    The main of a remote that fetches the project comes first. In a clone of a fork,
    origin/main is the fork's own main, which lags the project's until someone brings
    it up to date, so comparing with it would count the project's newer commits as the
    branch's own. Then origin/main, then a local main.
    """
    remotes = [f"{name}/main" for name in project_remotes(repository, project)]
    return list(dict.fromkeys([*remotes, "origin/main", "main"]))


def default_base(repository: Repository, head: str) -> str:
    """Return where a branch left the project's main: its merge base with it.

    The project's main is the first of `main_candidates` that the clone holds.

    Raises:
        GitError: there is no main branch to compare with.
    """
    project = os.environ.get("OWL_REPOSITORY") or REPOSITORY
    for candidate in main_candidates(repository, project):
        try:
            return repository.merge_base(repository.resolve(candidate), head)
        except GitError:
            continue
    raise GitError("there is no main branch to compare with; name a commit with --base")


def report(outcomes: Sequence[check_base.Outcome]) -> int:
    """Print each check's outcome and a summary; return the exit status."""
    for item in outcomes:
        if item.status == check_base.NOT_BUILT:
            print(f"{item.status:<9}  {item.name}: {'; '.join(item.notes)}")
            continue
        print(f"{item.status:<9}  {item.name}")
        for line in (*item.problems, *(f"flag: {flag}" for flag in item.flags), *item.notes):
            print(f"{'':<9}    {line}")
    counts = {
        status: sum(item.status == status for item in outcomes)
        for status in (
            check_base.PASSED,
            check_base.FLAGGED,
            check_base.FAILED,
            check_base.NOT_BUILT,
        )
    }
    print(
        f"{counts[check_base.PASSED]} passed, {counts[check_base.FLAGGED]} flagged for a person, "
        f"{counts[check_base.FAILED]} failed, {counts[check_base.NOT_BUILT]} not built yet"
    )
    return FAILED if counts[check_base.FAILED] else 0


def command_check(arguments: argparse.Namespace) -> int:
    """Run the checks that need no Lean on the commits of a branch, or one of them.

    When the commits move the pin, it first fetches both pinned commits and the
    mirror's main branch into the cache, for the hash check to read.
    """
    if arguments.targets and arguments.name != "hash":
        print("owl check: only the hash check takes paths, of snapshots in the mirror")
        return FAILED
    repository = Repository(arguments.root)
    try:
        head = repository.resolve(arguments.head)
        base = (
            repository.merge_base(repository.resolve(arguments.base), head)
            if arguments.base
            else default_base(repository, head)
        )
        uncommitted = arguments.head == "HEAD" and repository.uncommitted()
    except GitError as error:
        print(f"owl check: {error}")
        return FAILED
    context = check_base.Context(
        arguments.root,
        repository,
        base,
        head,
        kind=arguments.kind,
        snapshots=arguments.targets,
        mirror_folder=arguments.mirror,
        cache=arguments.cache,
        everything=arguments.all,
        lint_report=arguments.lint_report,
    )
    print(f"owl check: the commits from {base[:12]} to {head[:12]}")
    if uncommitted:
        print("note: changes that are not committed are not checked")
    if arguments.mirror is None:
        cache = arguments.cache or mirror.cache_home()
        if step := environment.fetch_for_move(repository, base, head, cache):
            print(f"note: {step.detail}" if step.ok else f"owl check: {step.detail}")
    return report(checks.run(context, [arguments.name] if arguments.name else []))


def command_request_source(arguments: argparse.Namespace) -> int:
    """Check a request for law text against the registry; open the mirror's form, filled in."""
    wanted = request.Request(
        arguments.jurisdiction, arguments.link, arguments.norm, arguments.provisions, arguments.why
    )
    try:
        repo = pin.read(arguments.root).repo
        approved = request.publishers(arguments.root, wanted.jurisdiction)
        chosen = request.check_link(wanted.link, wanted.jurisdiction, approved)
    except (pin.PinError, request.RequestError) as error:
        print(f"owl request-source: {error}")
        return FAILED
    address = request.form_address(repo, wanted)
    print(address)
    note = request.secondary_note(chosen, wanted.jurisdiction, approved)
    if note:
        print(note)
    missing = [
        name
        for name, value in (("--provisions", wanted.provisions), ("--why", wanted.why))
        if not value
    ]
    if missing:
        print(f"The form asks for what you left out ({', '.join(missing)}); fill it in there.")
    print(
        "Read the form, tick its last box once you have looked for the text in the "
        "mirror's manifest, and submit it."
    )
    if not arguments.no_browser and not webbrowser.open(address):
        print("No browser opened; open the address above.")
    return 0


def github() -> GitHub:
    """Return the GitHub calls on the project's repository, or on OWL_REPOSITORY."""
    return GitHub(os.environ.get("OWL_REPOSITORY") or REPOSITORY)


def on_github(command: Callable[[], int], name: str) -> int:
    """Run a command that calls GitHub, and report what stops it."""
    try:
        return command()
    except (GitHubError, world.WorldError) as error:
        print(f"owl {name}: {error}")
        return FAILED


def command_next(arguments: argparse.Namespace) -> int:
    """List the cells that can be claimed: a place's own first, then in id order."""
    return on_github(
        lambda: claiming.next_cells(
            arguments.root,
            github(),
            jurisdiction=arguments.jurisdiction,
            topic=arguments.topic,
            limit=arguments.limit,
        ),
        "next",
    )


def command_claim(arguments: argparse.Namespace) -> int:
    """Open a claim on a cell; the claim workflow grants or refuses it."""
    return on_github(
        lambda: claiming.claim(arguments.root, github(), arguments.cell, arguments.notes), "claim"
    )


def command_release(arguments: argparse.Namespace) -> int:
    """Give up your claim on a cell, with the reason, for the next person."""
    return on_github(
        lambda: claiming.release(github(), arguments.cell, arguments.reason), "release"
    )


def command_status(arguments: argparse.Namespace) -> int:
    """Show your open claims and pull requests."""
    del arguments
    return on_github(lambda: claiming.status(github(), datetime.now(UTC)), "status")


def command_review_next(arguments: argparse.Namespace) -> int:
    """Ask for a merged cell to cross-read; the review workflow assigns it."""
    del arguments
    return on_github(lambda: assigning.review_next(github()), "review-next")


def command_new_cell(arguments: argparse.Namespace) -> int:
    """Write a new cell's five files from the template, ready for the law to be written in."""
    try:
        written = scaffold.new_cell(
            arguments.root, arguments.cell, arguments.start, arguments.language or ()
        )
    except (scaffold.ScaffoldError, world.WorldError) as error:
        print(f"owl new-cell: {error}")
        return FAILED
    print("\n".join(written))
    print(
        "Where the law goes, Encoding.lean names writeTheCitation and writeTheOutcome; "
        "`lake exe owl-audit lint` reports each until it is written. Cases.lean holds no "
        "case yet."
    )
    return 0


def command_new_guide(arguments: argparse.Namespace) -> int:
    """Write a jurisdiction's source guide from the template, from what the registry says."""
    try:
        written = scaffold.new_guide(arguments.root, arguments.jurisdiction)
    except (scaffold.ScaffoldError, world.WorldError) as error:
        print(f"owl new-guide: {error}")
        return FAILED
    print("\n".join(written))
    print("Each line that starts with Write says what to write in its place.")
    return 0


def command_review(arguments: argparse.Namespace) -> int:
    """Write the three files of a review of a merged cell, or run its cases with --score.

    The review is read at the commit where your branch left main. With --score, the
    cell's encoding is built and the review's cases run against it: each that fails is
    listed with what the encoding answered, and a mismatch is drafted for review.toml.
    With --mutants, copies of the cell are made with one change each to its encoding,
    and the cell's cases and its reviews' run against each: a change that no case
    notices survived, and a person decides whether a case is missing.
    """
    if arguments.score:
        return review_score(arguments)
    if arguments.mutants:
        return review_mutants(arguments)
    if arguments.model is None:
        print("owl review: name the model that does the reading, with --model")
        return FAILED
    repository = Repository(arguments.root)
    try:
        commit = default_base(repository, repository.resolve("HEAD"))
        written = scaffold.new_review(
            arguments.root,
            arguments.cell,
            arguments.assignment,
            arguments.model,
            commit,
            dual_model=arguments.dual_model,
        )
    except (GitError, scaffold.ScaffoldError, world.WorldError) as error:
        print(f"owl review: {error}")
        return FAILED
    print("\n".join(written))
    print(
        f"The cell is read at {commit[:12]}, where your branch left main. Before you open its "
        "Encoding.lean, Cases.lean and NOTES.md, list in review.toml the provisions you find, "
        "and write your cases in Cases.lean. Then run them: owl review "
        f"{arguments.cell} --assignment {arguments.assignment} --score"
    )
    return 0


def review_score(arguments: argparse.Namespace) -> int:
    """Run a review's cases against the encoding; list them and draft each mismatch."""
    try:
        scores = scoring.score(arguments.root, arguments.cell, arguments.assignment)
    except scoring.ScoreError as error:
        print(f"owl review: {error}")
        return FAILED
    print("\n".join(scoring.listing(scores)))
    found = scoring.mismatches(scores)
    if found:
        print(f"\n{scoring.DRAFT_NOTE}")
        for case in found:
            print(f"\n{scoring.draft(case)}")
    return 0 if all(case.holds for case in scores) else FAILED


def review_mutants(arguments: argparse.Namespace) -> int:
    """Change copies of the cell's encoding, and run its cases and its reviews' against each."""
    try:
        folder = ids.cell_folder(arguments.cell)
        path = scoring.cases_path(arguments.cell, arguments.assignment)
    except ids.IdError as error:
        print(f"owl review: {error}")
        return FAILED
    if not (arguments.root / path).is_file():
        print(
            f"owl review: {path} is missing; owl review {arguments.cell} --assignment "
            f"{arguments.assignment} --model <model> writes it"
        )
        return FAILED
    print(
        "Making copies of the cell, each with one change to its encoding, apart from this "
        "checkout, and running the cell's cases and its reviews' against each"
    )
    with tempfile.TemporaryDirectory(prefix="owl-mutants-") as work:
        try:
            result = mutants.mutate(
                arguments.root,
                folder,
                Path(work) / "copies",
                lint=mutants.local_lint(arguments.root),
                build=mutants.local_build,
            )
        except mutants.MutantError as error:
            print(f"owl review: {error}")
            return FAILED
    print("\n".join(result.lines()))
    return 0 if result.word in (mutants.CAUGHT, mutants.NOTHING) else FAILED


def command_submit(arguments: argparse.Namespace) -> int:
    """Check the branch, push it, and open its pull request as a draft, its template filled in."""
    repository = Repository(arguments.root)
    try:
        head = repository.resolve("HEAD")
        base = (
            repository.merge_base(repository.resolve(arguments.base), head)
            if arguments.base
            else default_base(repository, head)
        )
    except GitError as error:
        print(f"owl submit: {error}")
        return FAILED
    context = check_base.Context(arguments.root, repository, base, head, cache=arguments.cache)
    return submission.submit(
        context,
        github(),
        kind=arguments.kind,
        model=arguments.model,
        title=arguments.title,
        dry_run=arguments.dry_run,
        run_checks=lambda checked: checks.run(checked, []),
    )


def command_points(arguments: argparse.Namespace) -> int:
    """Print an account's points, and why, from a local copy of the ledger.

    Without an account, it prints every account's place and points, in the board's
    order. It reads the local ledger branch, or the folder --ledger names, and nothing
    from GitHub; docs/points.md says what earns points.
    """
    try:
        formula = points.load_formula()
        if arguments.ledger is not None:
            files: dict[str, ledger.Record] | None = points.read_folder(arguments.ledger)
            commit, source = None, f"the ledger in {arguments.ledger}"
        else:
            files = ledger.read_branch(arguments.root)
            commit = ledger.tip(arguments.root)
            source = f"the local ledger branch at {commit}"
        if files is None:
            print(
                "There is no local ledger branch, so there are no points to show. Fetch it "
                "with 'git fetch origin ledger:ledger', or name a folder that holds it "
                "with --ledger."
            )
            return 0
        result = points.compute(files, formula, commit)
    except (ledger.LedgerError, points.PointsError) as error:
        print(f"owl points: {error}", file=sys.stderr)
        return FAILED
    if arguments.account is None:
        lines = points.board_lines(result)
    else:
        entry = points.find(result, arguments.account)
        if entry is None:
            print(f"{arguments.account} has no points in {source}.")
            return 0
        lines = points.account_lines(entry, points.items(files, formula))
    print("\n".join([*lines, f"From {source}, with the formula of tools/points.toml."]))
    return 0


def command_pending(arguments: argparse.Namespace) -> int:
    """Say that a command is not built yet, and what it waits for."""
    pending = PENDING[arguments.command]
    print(f"owl {arguments.command} is not built yet. It waits for {pending.waits_for}.")
    return NOT_BUILT


def build_parser() -> argparse.ArgumentParser:  # noqa: PLR0915  (one statement per argument)
    """Return the parser of owl's command line."""
    parser = argparse.ArgumentParser(
        prog="owl",
        description="The Open World Laws command: it wraps every step of a contribution.",
    )
    parser.add_argument("--root", type=Path, default=ROOT, help=argparse.SUPPRESS)
    commands = parser.add_subparsers(dest="command", required=True, metavar="command")

    setup = commands.add_parser(
        "setup",
        help="check Lean, the toolchain and the GitHub login; fetch the mirror; build",
        description=command_setup.__doc__,
    )
    setup.add_argument("--no-build", action="store_true", help="do not run 'lake build'")
    setup.add_argument(
        "--cache", type=Path, help="where to keep the mirror (default: OWL_CACHE or ~/.cache)"
    )
    setup.set_defaults(handler=command_setup)

    texts = commands.add_parser(
        "mirror",
        help="print the folder that holds the pinned text mirror",
        description=command_mirror.__doc__,
    )
    texts.add_argument(
        "--cache", type=Path, help="where setup keeps the mirror (default: OWL_CACHE or ~/.cache)"
    )
    texts.set_defaults(handler=command_mirror)

    check = commands.add_parser(
        "check",
        help="run the checks that need no Lean, against the pinned mirror",
        description=command_check.__doc__,
        epilog="checks: "
        + "; ".join(f"{name}, {spec.summary}" for name, spec in checks.CHECKS.items()),
    )
    check.add_argument("name", nargs="?", choices=tuple(checks.CHECKS), help="one check only")
    check.add_argument("targets", nargs="*", metavar="snapshot", help="for hash: mirror paths")
    check.add_argument("--kind", choices=tuple(KINDS), help="the kind of pull request")
    check.add_argument("--base", help="the commit to compare with (default: the project's main)")
    check.add_argument("--head", default="HEAD", help="the commit to check (default: HEAD)")
    check.add_argument("--mirror", type=Path, help="read the mirror from a folder, not the cache")
    check.add_argument("--cache", type=Path, help="where setup keeps the mirror")
    check.add_argument(
        "--all", action="store_true", help="schema: check every declaration, not only changed ones"
    )
    check.add_argument(
        "--lint-report",
        type=Path,
        help="read the lint's findings from this report instead of running the lint",
    )
    check.set_defaults(handler=command_check)

    source = commands.add_parser(
        "request-source",
        help="open the text mirror's form to ask for law text, filled in",
        description=command_request_source.__doc__,
    )
    source.add_argument("jurisdiction", help="the jurisdiction id, such as ES or US-WA/seattle")
    source.add_argument(
        "link",
        help="the page of the text, on a domain of a publisher that the registry lists: "
        "the official publisher's wherever the text can be had there",
    )
    source.add_argument("--norm", default="", help="the norm, for the title")
    source.add_argument(
        "--provisions", default="", help="the provisions you need, such as article 27"
    )
    source.add_argument("--why", default="", help="what you need the text for")
    source.add_argument("--no-browser", action="store_true", help="print the address only")
    source.set_defaults(handler=command_request_source)

    following = commands.add_parser(
        "next", help="list the cells that can be claimed", description=command_next.__doc__
    )
    following.add_argument("--jurisdiction", help="a place, such as JP; the places below it too")
    following.add_argument("--topic", help="a topic, such as labor.minimum-wage")
    following.add_argument("--limit", type=int, default=20, help="how many to list (default: 20)")
    following.set_defaults(handler=command_next)

    claim = commands.add_parser(
        "claim", help="open a claim on a cell", description=command_claim.__doc__
    )
    claim.add_argument("cell", help="the cell id, such as JP:labor.minimum-wage")
    claim.add_argument("--notes", default="", help="anything the next person should know")
    claim.set_defaults(handler=command_claim)

    release = commands.add_parser(
        "release", help="give up a claim, with the reason", description=command_release.__doc__
    )
    release.add_argument("cell", help="the cell id of your claim")
    release.add_argument("--reason", required=True, help="why, for the next person")
    release.set_defaults(handler=command_release)

    status = commands.add_parser(
        "status", help="show your claims and pull requests", description=command_status.__doc__
    )
    status.set_defaults(handler=command_status)

    review_next = commands.add_parser(
        "review-next",
        help="ask for a merged cell to cross-read",
        description=command_review_next.__doc__,
    )
    review_next.set_defaults(handler=command_review_next)

    new_cell = commands.add_parser(
        "new-cell",
        help="write a new cell's five files from the template",
        description=command_new_cell.__doc__,
    )
    new_cell.add_argument("cell", help="the cell id, such as ZZ/harbour:labor.annual-leave")
    new_cell.add_argument(
        "--from",
        dest="start",
        required=True,
        metavar="YYYY-MM-DD",
        help="the first day the cell covers",
    )
    new_cell.add_argument(
        "--language",
        action="append",
        help="a language of the texts the cell cites, once for each "
        "(default: the authentic languages in jurisdiction.toml)",
    )
    new_cell.set_defaults(handler=command_new_cell)

    new_guide = commands.add_parser(
        "new-guide",
        help="write a jurisdiction's source guide from the template",
        description=command_new_guide.__doc__,
    )
    new_guide.add_argument("jurisdiction", help="the jurisdiction id, such as US-WA/seattle")
    new_guide.set_defaults(handler=command_new_guide)

    review = commands.add_parser(
        "review",
        help="write a review's three files from the template, or run its cases with --score",
        description=command_review.__doc__,
    )
    review.add_argument("cell", help="the merged cell read, such as ZZ:labor.minimum-wage")
    review.add_argument(
        "--assignment",
        type=int,
        required=True,
        metavar="N",
        help="the number of the issue that assigned the reading, which names the review's folder",
    )
    review.add_argument(
        "--model", help="the model that does the reading, as your commits' trailers name it"
    )
    review.add_argument(
        "--dual-model",
        action="store_true",
        help="a dual-model reading, from the cell's author's account, which a maintainer assigns",
    )
    run = review.add_mutually_exclusive_group()
    run.add_argument(
        "--score",
        action="store_true",
        help="run the review's cases against the encoding, and draft each mismatch",
    )
    run.add_argument(
        "--mutants",
        action="store_true",
        help="change copies of the encoding, and say which change no case notices",
    )
    review.set_defaults(handler=command_review)

    submit = commands.add_parser(
        "submit",
        help="push the branch and open its pull request as a draft, its template filled in",
        description=command_submit.__doc__,
    )
    submit.add_argument(
        "--kind", choices=tuple(KINDS), help="the kind of pull request (default: the one it fits)"
    )
    submit.add_argument(
        "--model",
        help="the agent and the model (default: each commit's Assisted-by or Co-Authored-By line)",
    )
    submit.add_argument("--title", help="the title (default: the first commit's subject)")
    submit.add_argument("--base", help="the commit to compare with (default: the project's main)")
    submit.add_argument("--cache", type=Path, help="where setup keeps the mirror")
    submit.add_argument(
        "--dry-run", action="store_true", help="print the pull request; push and open nothing"
    )
    submit.set_defaults(handler=command_submit)

    scores = commands.add_parser(
        "points",
        help="print an account's points, and why, from a local copy of the ledger",
        description=command_points.__doc__,
    )
    scores.add_argument(
        "account", nargs="?", help="a login or an account id (default: every account)"
    )
    scores.add_argument(
        "--ledger",
        type=Path,
        metavar="DIR",
        help="a folder that holds the ledger branch's files (default: the local ledger branch)",
    )
    scores.set_defaults(handler=command_points)

    for name, pending in PENDING.items():
        command = commands.add_parser(
            name, help=f"{pending.summary[:1].lower()}{pending.summary[1:]} (not built yet)"
        )
        command.add_argument("rest", nargs=argparse.REMAINDER, help=argparse.SUPPRESS)
        command.set_defaults(handler=command_pending)
    return parser


def main(argv: Sequence[str] | None = None) -> int:
    """Run the command named on the command line and return the exit status."""
    arguments = build_parser().parse_args(list(sys.argv[1:] if argv is None else argv))
    handler: Handler = arguments.handler
    return handler(arguments)
