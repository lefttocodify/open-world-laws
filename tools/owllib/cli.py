"""The command line of tools/owl.

Each command is a subcommand: `tools/owl setup`, `tools/owl check` and so on.
Commands that are not built yet say so, and say what they wait for, instead of
failing in some other way.
"""

from __future__ import annotations

import argparse
import sys
from collections.abc import Callable, Sequence
from dataclasses import dataclass
from pathlib import Path

from owllib import environment, mirror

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
