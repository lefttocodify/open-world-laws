"""The review job, which the claim workflow runs from a checkout of main, after the claim job.

It reads the review requests and the open pull requests from GitHub, and main's cells
with the history of their cell.toml, decides with owllib.assignments, and applies what
comes back. The checkout must hold main's whole history: the commit that added a
cell's cell.toml dates the cell, and the pull request that merged that commit names
its author until the ledger does. Each run decides everything that waits, as the claim
job does.

The job comments before it labels: if a run stops between the two, the request still
waits, and the next run decides it again.
"""

from __future__ import annotations

import re
from collections.abc import Callable, Iterable, Mapping, Sequence
from datetime import datetime, timedelta
from pathlib import Path
from typing import Any

from owllib import assignments, claims, ids, world
from owllib.assignments import Account, Cell, Lookups, MergedCell, Request, Standing
from owllib.claimjob import apply, comment_from, dated, labels_of, written
from owllib.claims import PullRequest
from owllib.gitdata import GitError, Repository
from owllib.github import NOT_FOUND, GitHub, GitHubError
from owllib.scaffold import REVIEWS

RECENT = timedelta(days=7)
CODEOWNERS = ".github/CODEOWNERS"
OWNER_RE = re.compile(r"@([A-Za-z0-9](?:[A-Za-z0-9]|-(?=[A-Za-z0-9])){0,38})")
RECORD = "review.toml"
CELL_PULLS = 'is:pr is:merged label:"kind: cell"'


def account_from(data: Mapping[str, Any] | None) -> Account:
    """Read an account as the REST API gives it; its id is 0 where none is given."""
    user = data or {}
    number = user.get("id")
    known = number if isinstance(number, int) and not isinstance(number, bool) else 0
    return Account(str(user.get("login") or ""), max(known, 0))


def request_from(data: Mapping[str, Any], comments: Iterable[Mapping[str, Any]] = ()) -> Request:
    """Read an issue as the REST API gives it, with its comments."""
    return Request(
        number=int(data["number"]),
        title=str(data.get("title") or ""),
        body=str(data.get("body") or ""),
        author=account_from(data.get("user")),
        created_at=claims.parse_time(str(data["created_at"])),
        is_open=data.get("state") == "open",
        labels=labels_of(data),
        comments=tuple(comment_from(comment) for comment in comments),
    )


def is_request_data(data: Mapping[str, Any]) -> bool:
    """Say whether an issue, as the REST API gives it, is a review request."""
    title = str(data.get("title") or "")
    return title.startswith(assignments.TITLE) or assignments.REQUEST in labels_of(data)


def gather(
    github: GitHub, now: datetime, bots: Sequence[str]
) -> tuple[list[Request], list[PullRequest]]:
    """Read the open requests, the requests closed lately while assigned, and the open pulls.

    Comments are read only for assigned requests, where the assignment and the
    reader's activity are; the open pull requests only when one is open, and a head
    commit only for a reader's pull request on the review's folder.
    """
    found = [item for item in github.issues("open") if is_request_data(item)]
    found += github.issues("closed", [assignments.ASSIGNED], since=claims.stamp(now - RECENT))
    requests = [
        request_from(
            item,
            github.comments(int(item["number"])) if assignments.ASSIGNED in labels_of(item) else (),
        )
        for item in found
    ]
    leased = any(r.is_open and r.outcome == assignments.ASSIGNED for r in requests)
    if not leased:
        return requests, []
    holders: dict[str, list[str]] = {}
    for request in requests:
        held = request.is_open and request.outcome == assignments.ASSIGNED
        assignment = assignments.assignment_of(request, bots) if held else None
        if assignment is not None:
            folder = f"{assignments.review_folder(assignment, request.number)}/"
            holders.setdefault(assignment.reader.login.lower(), []).append(folder)
    return requests, dated(github, github.open_pulls(), holders)


def added_cells(repository: Repository) -> dict[str, tuple[str, datetime]]:
    """Return the commit that last added each cell.toml on main, and when it was made.

    Raises:
        world.WorldError: the checkout is shallow, or its history cannot be read.
    """
    try:
        shallow = repository.git("rev-parse", "--is-shallow-repository").decode().strip()
        if shallow == "true":
            raise world.WorldError(
                "the checkout of main is shallow, and the review job reads its history: "
                "check it out with fetch-depth 0"
            )
        output = repository.git(
            "log",
            "--no-renames",
            "--diff-filter=A",
            "--format=%x00%H %cI",
            "--name-only",
            "--",
            f":(glob){ids.WORLD}/**/{ids.CELLS}/*/{ids.CELL_FILE}",
        ).decode("utf-8")
    except GitError as error:
        raise world.WorldError(f"main's history cannot be read: {error}") from error
    added: dict[str, tuple[str, datetime]] = {}
    for record in output.split("\0")[1:]:
        heading, *paths = record.strip().splitlines()
        sha, _, made = heading.partition(" ")
        for path in paths:
            added.setdefault(path.strip(), (sha, claims.parse_time(made)))
    return added


def merged_cells(root: Path) -> list[Cell]:
    """Read main's cells: each with the commit that added it and the kinds of its reviews.

    Raises:
        world.WorldError: a cell or a review on main cannot be read, or its history.
    """
    added = added_cells(Repository(root))
    cells: list[Cell] = []
    for path in sorted((root / ids.WORLD).rglob(f"{ids.CELLS}/*/{ids.CELL_FILE}")):
        where = path.relative_to(root).as_posix()
        cell = world.read_toml(path, root).get("id")
        if not isinstance(cell, str):
            raise world.WorldError(f"{where} has no cell id")
        if where not in added:
            raise world.WorldError(f"{where} is in no commit of main")
        commit, made = added[where]
        reviews = {
            record.parent.name: str(world.read_toml(record, root).get("kind"))
            for record in sorted(path.parent.glob(f"{REVIEWS}/*/{RECORD}"))
        }
        cells.append(Cell(cell, made, commit, reviews))
    return cells


def maintainers(root: Path) -> frozenset[str]:
    """Return the logins that .github/CODEOWNERS names, in lower case, without teams."""
    try:
        text = (root / CODEOWNERS).read_text(encoding="utf-8")
    except OSError:
        return frozenset()
    found: set[str] = set()
    for line in text.splitlines():
        for owner in line.split("#", 1)[0].split()[1:]:
            match = OWNER_RE.fullmatch(owner)
            if match is not None:
                found.add(match[1].lower())
    return frozenset(found)


def account_lookup(github: GitHub) -> Callable[[str], Account | None]:
    """Return a lookup of the account with a login, or None where there is none."""

    def account(login: str) -> Account | None:
        try:
            found = account_from(github.account(login))
        except GitHubError as error:
            if NOT_FOUND in str(error):
                return None
            raise
        return found if found.login else None

    return account


def author_lookup(github: GitHub) -> Callable[[Cell], Account | None]:
    """Return a lookup of a cell's author: who opened the pull request that merged its cell.toml.

    The ledger replaces this once it records the credit for each cell.
    """
    found: dict[str, Account | None] = {}

    def author(cell: Cell) -> Account | None:
        if cell.commit not in found:
            merged = [pull for pull in github.commit_pulls(cell.commit) if pull.get("merged_at")]
            account = account_from(merged[0].get("user")) if merged else None
            found[cell.commit] = account if account is not None and account.login else None
        return found[cell.commit]

    return author


def standing_lookup(github: GitHub) -> Callable[[Account], Standing]:
    """Return a lookup of what GitHub tells of an account for the Reviewer role.

    It reads the account's age, and its merged cell pull requests by the kind label
    that the verdict stage gives. Whether each of those cells is partial is left
    unknown, for the export to say; how many of its reviews stand, for the ledger.
    """

    def standing(account: Account) -> Standing:
        data = github.account(account.login)
        created = data.get("created_at")
        query = f"repo:{github.repository} {CELL_PULLS} author:{account.login}"
        merged = tuple(
            MergedCell(
                claims.parse_time(
                    str((item.get("pull_request") or {}).get("merged_at") or item["closed_at"])
                )
            )
            for item in github.search(query)
        )
        return Standing(claims.parse_time(str(created)) if created else None, merged)

    return standing


def passed_over_lookup(github: GitHub, bots: Sequence[str]) -> Callable[[Account], frozenset[str]]:
    """Return a lookup of the cells an account's own requests were assigned and gave up."""

    def passed_over(account: Account) -> frozenset[str]:
        cells: set[str] = set()
        for label in (assignments.RELEASED, assignments.EXPIRED):
            for item in github.issues("closed", [label], creator=account.login):
                request = request_from(item, github.comments(int(item["number"])))
                assignment = assignments.assignment_of(request, bots)
                if assignment is not None and assignment.reader.same(account):
                    cells.add(assignment.cell)
        return frozenset(cells)

    return passed_over


def run(  # noqa: PLR0913  (each is one input of the job)
    github: GitHub,
    root: Path,
    *,
    bots: Sequence[str],
    invited: Iterable[int],
    now: datetime,
    dry_run: bool,
    write: Callable[[str], None] = print,
) -> int:
    """Run the review job on a checkout of main and return its exit status.

    Raises:
        world.WorldError: main's cells, reviews or history cannot be read.
        GitHubError: a call to GitHub failed; what was applied before it stays.
    """
    requests, pulls = gather(github, now, bots)
    if not any(request.is_request for request in requests):
        write("nothing waits")
        return 0
    lookups = Lookups(
        author=author_lookup(github),
        standing=standing_lookup(github),
        passed_over=passed_over_lookup(github, bots),
        account=account_lookup(github),
    )
    actions = assignments.plan(
        requests,
        pulls,
        cells=merged_cells(root),
        maintainers=maintainers(root),
        invited=invited,
        lookups=lookups,
        bots=bots,
        now=now,
    )
    for action in actions:
        write(f"{'would ' if dry_run else ''}{action.what}: issue #{action.number}")
        for line in written(action):
            write(line)
        if not dry_run:
            apply(github, action)
    write(f"{len(actions)} actions" if actions else "nothing waits")
    return 0
