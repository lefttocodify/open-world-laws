"""Run the jobs that the trusted workflows run, from a checkout of main.

    python3 tools/ci/jobs.py claims [--dry-run]
        Decide every claim that waits, every lease and every pull request that has
        failed for 7 days, and apply the decisions. It writes to GitHub only when
        OWL_CLAIMS is "on", the switch that opens claims; otherwise it says what
        it would do. It reads the repository from GITHUB_REPOSITORY, calls GitHub
        with the token in GH_TOKEN, and trusts the grant comments of the accounts
        in OWL_CLAIM_BOTS, comma-separated (default: github-actions[bot]).

Each job decides with code in tools/owllib/, which has tests; the workflow only
calls it. The checkout is main's: a job never runs code from a pull request.
"""

from __future__ import annotations

import argparse
import os
import sys
from collections.abc import Sequence
from datetime import UTC, datetime
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from owllib import claimjob, world
from owllib.github import GitHub, GitHubError

ROOT = Path(__file__).resolve().parents[2]
FAILED = 1
SWITCH = "OWL_CLAIMS"
ON = "on"


def bots() -> tuple[str, ...]:
    """Return the accounts whose grant comments the claim job trusts."""
    named = os.environ.get("OWL_CLAIM_BOTS", "")
    return tuple(name.strip() for name in named.split(",") if name.strip()) or claimjob.BOTS


def command_claims(arguments: argparse.Namespace) -> int:
    """Run the claim job."""
    repository = os.environ.get("GITHUB_REPOSITORY", "")
    if not repository:
        print("jobs.py claims: GITHUB_REPOSITORY is not set")
        return FAILED
    switched_on = os.environ.get(SWITCH, "") == ON
    if not switched_on:
        print(f"{SWITCH} is not '{ON}', so claims are not open: deciding without writing")
    try:
        return claimjob.run(
            GitHub(repository),
            arguments.root,
            bots=bots(),
            now=datetime.now(UTC),
            dry_run=arguments.dry_run or not switched_on,
        )
    except (GitHubError, world.WorldError) as error:
        print(f"jobs.py claims: {error}")
        return FAILED


def main(argv: Sequence[str] | None = None) -> int:
    """Run the job named on the command line and return its exit status."""
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--root", type=Path, default=ROOT, help=argparse.SUPPRESS)
    jobs = parser.add_subparsers(dest="job", required=True)
    claims = jobs.add_parser("claims", help="decide claims, leases and failing pull requests")
    claims.add_argument("--dry-run", action="store_true", help="say what it would do, only")
    claims.set_defaults(handler=command_claims)
    arguments = parser.parse_args(argv)
    return int(arguments.handler(arguments))


if __name__ == "__main__":
    sys.exit(main())
