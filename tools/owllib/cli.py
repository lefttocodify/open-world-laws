"""The command line of tools/owl.

Each command is a subcommand: `tools/owl setup`, `tools/owl check` and so on.
Commands that are not built yet say so, and say what they wait for, instead of
failing in some other way.
"""

from __future__ import annotations

import argparse
import sys
import webbrowser
from collections.abc import Callable, Sequence
from dataclasses import dataclass
from pathlib import Path

from owllib import checks, environment, mirror, pin, request
from owllib.checks import base as check_base
from owllib.checks.scope import KINDS
from owllib.gitdata import GitError, Repository

ROOT = Path(__file__).resolve().parents[2]
FAILED = 1
NOT_BUILT = 3


@dataclass(frozen=True)
class Pending:
    """A command that is not built yet."""

    summary: str
    waits_for: str


PENDING: dict[str, Pending] = {
    "next": Pending(
        "List open cells, filtered by jurisdiction or topic",
        "the claim workflow, which arrives in the next pull request of the tools",
    ),
    "claim": Pending(
        "Open a claim on a cell",
        "the claim workflow, which arrives in the next pull request of the tools",
    ),
    "release": Pending(
        "Give up a claim, with the reason",
        "the claim workflow, which arrives in the next pull request of the tools",
    ),
    "status": Pending(
        "Show your claims and pull requests",
        "the claim workflow, which arrives in the next pull request of the tools",
    ),
    "new-guide": Pending(
        "Create a source guide from the template, for a jurisdiction that has none",
        "the template of a source guide, which follows the first guide, Spain's",
    ),
    "new-cell": Pending(
        "Create a cell folder from the template",
        "the template of a cell, which follows the worked example in OWL/World/ZZ/ "
        "and the topics in OWL/Topics/",
    ),
    "submit": Pending(
        "Open the pull request as a draft, with its template filled in",
        "the checks of owl check that are not built yet (lint, quote, number, "
        "conformance), and the check that refuses tools older than main's",
    ),
    "review-next": Pending(
        "Be assigned a cell to cross-read",
        "the assignment of cross-reads, and the format of a cell's reviews/ folder",
    ),
    "review": Pending(
        "Run the cross-read of the cell you were assigned",
        "the assignment of cross-reads, and the format of a cell's reviews/ folder",
    ),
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


def default_base(repository: Repository, head: str) -> str:
    """Return where a branch left main: its merge base with origin/main, or with main.

    Raises:
        GitError: there is no main branch to compare with.
    """
    for candidate in ("origin/main", "main"):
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
        for line in (*item.problems, *item.notes):
            print(f"{'':<9}    {line}")
    counts = {
        status: sum(item.status == status for item in outcomes)
        for status in (check_base.PASSED, check_base.FAILED, check_base.NOT_BUILT)
    }
    print(
        f"{counts[check_base.PASSED]} passed, {counts[check_base.FAILED]} failed, "
        f"{counts[check_base.NOT_BUILT]} not built yet"
    )
    return FAILED if counts[check_base.FAILED] else 0


def command_check(arguments: argparse.Namespace) -> int:
    """Run the checks that need no Lean on the commits of a branch, or one of them."""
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
    )
    print(f"owl check: the commits from {base[:12]} to {head[:12]}")
    if uncommitted:
        print("note: changes that are not committed are not checked")
    return report(checks.run(context, [arguments.name] if arguments.name else []))


def command_request_source(arguments: argparse.Namespace) -> int:
    """Check a request for law text against the registry; open the mirror's form, filled in."""
    wanted = request.Request(
        arguments.jurisdiction, arguments.link, arguments.norm, arguments.provisions, arguments.why
    )
    try:
        repo = pin.read(arguments.root).repo
        approved = request.publishers(arguments.root, wanted.jurisdiction)
        request.check_link(wanted.link, wanted.jurisdiction, approved)
    except (pin.PinError, request.RequestError) as error:
        print(f"owl request-source: {error}")
        return FAILED
    address = request.form_address(repo, wanted)
    print(address)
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


def command_pending(arguments: argparse.Namespace) -> int:
    """Say that a command is not built yet, and what it waits for."""
    pending = PENDING[arguments.command]
    print(f"owl {arguments.command} is not built yet. It waits for {pending.waits_for}.")
    return NOT_BUILT


def build_parser() -> argparse.ArgumentParser:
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
    check.add_argument("--base", help="the commit to compare with (default: main)")
    check.add_argument("--head", default="HEAD", help="the commit to check (default: HEAD)")
    check.add_argument("--mirror", type=Path, help="read the mirror from a folder, not the cache")
    check.add_argument("--cache", type=Path, help="where setup keeps the mirror")
    check.add_argument(
        "--all", action="store_true", help="schema: check every declaration, not only changed ones"
    )
    check.set_defaults(handler=command_check)

    source = commands.add_parser(
        "request-source",
        help="open the text mirror's form to ask for law text, filled in",
        description=command_request_source.__doc__,
    )
    source.add_argument("jurisdiction", help="the jurisdiction id, such as ES or US-WA/seattle")
    source.add_argument("link", help="the publisher's own page for the text")
    source.add_argument("--norm", default="", help="the norm, for the title")
    source.add_argument(
        "--provisions", default="", help="the provisions you need, such as article 27"
    )
    source.add_argument("--why", default="", help="what you need the text for")
    source.add_argument("--no-browser", action="store_true", help="print the address only")
    source.set_defaults(handler=command_request_source)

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
