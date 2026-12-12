"""The review job, which the claim workflow runs from a checkout of main, after the claim job.

It reads the review requests, the disputes and the open pull requests from GitHub,
main's cells with the history of their cell.toml and their reviews, and the ledger's
files where the repository has a ledger branch; it decides with owllib.assignments,
and applies what comes back. The checkout must hold main's whole history: the commit
that added a cell's cell.toml dates the cell, and, for a cell the ledger does not
hold, the pull request that merged that commit names its author. Each run decides
everything that waits, as the claim job does.

The job comments before it labels: if a run stops between the two, the request still
waits, and the next run decides it again.
"""

from __future__ import annotations

import re
from collections.abc import Callable, Iterable, Mapping, Sequence
from dataclasses import dataclass, replace
from datetime import datetime, timedelta
from pathlib import Path
from typing import Any

from owllib import assignments, claimjob, claims, ids, ledger, points, world
from owllib.assignments import (
    JOB_ACCOUNTS,
    Account,
    Cell,
    Comment,
    Dispute,
    Lookups,
    MergedCell,
    Pull,
    Request,
    Revision,
    Standing,
)
from owllib.claimjob import apply, labels_of, written
from owllib.gitdata import GitError, Repository
from owllib.github import NOT_FOUND, GitHub, GitHubError
from owllib.scaffold import CROSS_READ, REVIEWS, is_invented

RECENT = timedelta(days=7)
CODEOWNERS = ".github/CODEOWNERS"
OWNER_RE = re.compile(r"@([A-Za-z0-9](?:[A-Za-z0-9]|-(?=[A-Za-z0-9])){0,38})")
RECORD = "review.toml"
CELL_PULLS = 'is:pr is:merged label:"kind: cell"'
DISPUTE_TITLE = "Dispute:"
"""How the dispute form begins a dispute's title, before the cell id."""

Record = Mapping[str, Any]


def account_from(data: Mapping[str, Any] | None) -> Account:
    """Read an account as the REST API gives it; its id is 0 where none is given."""
    user = data or {}
    number = user.get("id")
    known = number if isinstance(number, int) and not isinstance(number, bool) else 0
    return Account(str(user.get("login") or ""), max(known, 0))


def comment_from(data: Mapping[str, Any]) -> Comment:
    """Read a comment as the REST API gives it, with its author's login and numeric id."""
    return Comment(
        account_from(data.get("user")),
        claims.parse_time(str(data["created_at"])),
        str(data.get("body") or ""),
    )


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


def dispute_from(data: Mapping[str, Any]) -> Dispute | None:
    """Read a dispute as the REST API gives it, or None where it is not one that names a cell.

    A dispute carries the dispute label. Its cell is the dispute form's Cell field, or
    else the title after "Dispute: ".
    """
    if assignments.DISPUTE not in labels_of(data):
        return None
    cell = assignments.form_field(str(data.get("body") or ""), "Cell")
    if ids.CELL_RE.fullmatch(cell) is None:
        cell = str(data.get("title") or "").removeprefix(DISPUTE_TITLE).strip()
    if ids.CELL_RE.fullmatch(cell) is None:
        return None
    author = account_from(data.get("user"))
    if data.get("state") == "open":
        return Dispute(int(data["number"]), cell, author)
    closed = data.get("closed_at")
    if not closed:
        return None
    return Dispute(int(data["number"]), cell, author, claims.parse_time(str(closed)))


def required_failure(rollup: Iterable[Mapping[str, Any]]) -> tuple[bool, datetime | None]:
    """Say whether a required check failed on a pull request's head, and when the last did."""
    failed = [
        check
        for check in map(claimjob.check_from, rollup)
        if check.name in assignments.REQUIRED_CHECKS and check.failed
    ]
    times = [check.completed_at for check in failed if check.completed_at is not None]
    return bool(failed), max(times, default=None)


def drafted_at(github: GitHub, number: int) -> datetime | None:
    """Return when a pull request last went back to draft, as its timeline says, or None."""
    times = [
        claims.parse_time(str(event["created_at"]))
        for event in github.timeline(number)
        if event.get("event") == "convert_to_draft" and event.get("created_at")
    ]
    return max(times, default=None)


def review_pulls(
    github: GitHub, items: Iterable[Mapping[str, Any]], holders: Mapping[str, Sequence[str]]
) -> list[Pull]:
    """Read open pull requests, as `gh pr list` gives them, with what dates or holds a review.

    A pull request bears on an assignment when its author holds the assignment and it
    changes a file in the review's folder: `holders` maps each holder's login, in lower
    case, to those folders, each ending in a slash. For such a pull request alone, the
    date of its head commit is read, and for a draft, when it last went back to draft:
    one call each, since `gh pr list` gives neither (owllib.github).
    """
    pulls: list[Pull] = []
    for item in items:
        author = item.get("author") or {}
        login = str(author.get("login") or "")
        files = tuple(str(entry["path"]) for entry in item.get("files") or [])
        failed, failed_at = required_failure(item.get("statusCheckRollup") or [])
        pull = Pull(
            number=int(item["number"]),
            author=login,
            created_at=claims.parse_time(str(item["createdAt"])),
            files=files,
            draft=item.get("isDraft") is True,
            failed=failed,
            failed_at=failed_at,
        )
        folders = tuple(holders.get(login.lower(), ()))
        if folders and any(path.startswith(folders) for path in files):
            head = str(item.get("headRefOid") or "")
            date = github.commit_date(head) if head else None
            pull = replace(
                pull,
                head_date=claims.parse_time(date) if date else None,
                drafted_at=drafted_at(github, pull.number) if pull.draft else None,
            )
        pulls.append(pull)
    return pulls


@dataclass(frozen=True)
class Gathered:
    """What the review job reads from GitHub: the requests, and what bears on assignments."""

    requests: list[Request]
    pulls: list[Pull]
    disputes: list[Dispute]


def gather(github: GitHub, now: datetime, trusted: Iterable[int] = JOB_ACCOUNTS) -> Gathered:
    """Read the requests, and what bears on the open assignments.

    The open requests are read, and the requests closed lately while assigned, with
    comments only for assigned ones, where the assignment and the reader's activity
    are. While an assignment is open, so are the open pull requests, and the disputes
    open now or closed since the oldest open assignment was made.
    """
    opened = github.issues("open")
    found = [item for item in opened if is_request_data(item)]
    found += github.issues("closed", [assignments.ASSIGNED], since=claims.stamp(now - RECENT))
    requests = [
        request_from(
            item,
            github.comments(int(item["number"])) if assignments.ASSIGNED in labels_of(item) else (),
        )
        for item in found
    ]
    holders: dict[str, list[str]] = {}
    oldest: datetime | None = None
    for request in requests:
        held = request.is_open and request.outcome == assignments.ASSIGNED
        assignment = assignments.assignment_of(request, trusted) if held else None
        if assignment is None:
            continue
        folder = f"{assignments.review_folder(assignment, request.number)}/"
        holders.setdefault(assignment.reader.login.lower(), []).append(folder)
        made = assignment.assigned_at
        oldest = made if oldest is None else min(oldest, made)
    if oldest is None:
        return Gathered(requests, [], [])
    closed = github.issues("closed", [assignments.DISPUTE], since=claims.stamp(oldest))
    disputes = [found for found in map(dispute_from, [*opened, *closed]) if found is not None]
    return Gathered(requests, review_pulls(github, github.open_pulls(), holders), disputes)


def added_files(repository: Repository, pattern: str) -> dict[str, tuple[str, datetime]]:
    """Return the commit that last added each file a pathspec matches on main, and its time.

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
            pattern,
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


def added_cells(repository: Repository) -> dict[str, tuple[str, datetime]]:
    """Return the commit that last added each cell.toml on main, and when it was made.

    Raises:
        world.WorldError: the checkout is shallow, or its history cannot be read.
    """
    return added_files(repository, f":(glob){ids.WORLD}/**/{ids.CELLS}/*/{ids.CELL_FILE}")


def added_reviews(repository: Repository) -> dict[str, tuple[str, datetime]]:
    """Return the commit that last added each review's review.toml on main, and its time.

    Raises:
        world.WorldError: the checkout is shallow, or its history cannot be read.
    """
    return added_files(repository, f":(glob){ids.WORLD}/**/{ids.CELLS}/*/{REVIEWS}/*/{RECORD}")


def ledger_files(folder: Path | None) -> dict[str, Record] | None:
    """Read the cells' files of the ledger branch, written to a folder, by their paths.

    None stands for a repository with no ledger branch, or with one that holds no cell
    yet, as the branch starts: main alone then says what each cell stands at.

    Raises:
        ledger.LedgerError: a file cannot be read, breaks a rule, or is not at its path.
    """
    if folder is None:
        return None
    base = folder / ledger.FOLDER
    files: dict[str, Record] = {}
    for path in sorted(base.rglob("*.json")) if base.is_dir() else []:
        where = path.relative_to(folder).as_posix()
        try:
            text = path.read_text(encoding="utf-8")
        except (OSError, UnicodeDecodeError) as error:
            raise ledger.LedgerError(f"{where} cannot be read: {error}") from error
        files[where] = ledger.read_file(where, text)
    return files or None


def ledger_account(entry: Mapping[str, Any]) -> Account:
    """Return the account of an entry of the ledger, as the decisions compare accounts."""
    account = entry["account"]
    return Account(str(account.get("login") or ""), int(account["account_id"]))


def revision_of(record: Record, came: Iterable[datetime]) -> Revision:
    """Return the revision a cell stands at, from the cell's file in the ledger.

    `came` holds when each cross-read of the cell on main came to main: one that came
    after the revision merged reads it, before the ledger records it.
    """
    stands = ledger.current(record)
    number = int(stands["revision"])
    merged = claims.parse_time(str(stands["merged_at"]))
    standing = {
        int(entry["revision"]) for entry in record["revisions"] if entry["withdrawn"] is None
    }
    contributors = record["contributors"]
    writers = tuple(
        dict.fromkeys(
            ledger_account(entry)
            for entry in contributors
            if int(entry["revision"]) == number and entry["role"] in ledger.WRITERS
        )
    )
    every = tuple(
        dict.fromkeys(
            ledger_account(entry)
            for entry in contributors
            if int(entry["revision"]) in standing
            and entry["role"] in ledger.WRITERS
            and entry["withdrawn"] is None
        )
    )
    read = points.raised(record, number) is not None or any(when >= merged for when in came)
    return Revision(number, writers, read, every)


def merged_cells(root: Path, files: Mapping[str, Record] | None = None) -> list[Cell]:
    """Read main's cells: each with the commit that added it and the kinds of its reviews.

    With the ledger's `files`, each cell the ledger holds comes with the revision it
    stands at.

    Raises:
        world.WorldError: a cell or a review on main cannot be read, or its history.
        ledger.LedgerError: a cell's id has no place in the ledger.
    """
    repository = Repository(root)
    added = added_cells(repository)
    came = added_reviews(repository) if files is not None else {}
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
        found = None if files is None else files.get(ledger.path_for(cell))
        revision = None
        if found is not None:
            folder = path.parent.relative_to(root).as_posix()
            records = (
                f"{folder}/{REVIEWS}/{name}/{RECORD}"
                for name, kind in reviews.items()
                if kind == CROSS_READ
            )
            revision = revision_of(found, [came[record][1] for record in records if record in came])
        cells.append(Cell(cell, made, commit, reviews, revision))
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


def standing_reviews(files: Mapping[str, Record], account: Account) -> int:
    """Count an account's cross-reads that stand, as the ledger records them.

    A cross-read counts when it was not withdrawn, the account did not write the
    revision it read, and the cell's law is not invented. A dual-model reading is no
    cross-read.
    """
    count = 0
    for record in files.values():
        jurisdiction, _ = ids.split_cell(str(record["cell"]))
        if is_invented(jurisdiction):
            continue
        for entry in record["contributors"]:
            if entry["role"] != ledger.REVIEWER or entry["withdrawn"] is not None:
                continue
            if not ledger_account(entry).same(account):
                continue
            if entry["account"]["account_id"] in ledger.writers(record, int(entry["revision"])):
                continue
            count += 1
    return count


def standing_lookup(
    github: GitHub, files: Mapping[str, Record] | None = None
) -> Callable[[Account], Standing]:
    """Return a lookup of what is known of an account for the Reviewer role.

    It reads the account's age, and its merged cell pull requests by the kind label
    that the verdict stage gives. Whether each of those cells is partial is left
    unknown, for the export to say. How many of its cross-reads stand comes from the
    ledger's `files`, and is unknown without a ledger branch.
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
        reviews = None if files is None else standing_reviews(files, account)
        return Standing(claims.parse_time(str(created)) if created else None, merged, reviews)

    return standing


def passed_over_lookup(
    github: GitHub, trusted: Iterable[int] = JOB_ACCOUNTS
) -> Callable[[Account], frozenset[str]]:
    """Return a lookup of the cells an account's own requests were assigned and gave up."""
    accounts = frozenset(trusted)

    def passed_over(account: Account) -> frozenset[str]:
        cells: set[str] = set()
        for label in (assignments.RELEASED, assignments.EXPIRED):
            for item in github.issues("closed", [label], creator=account.login):
                request = request_from(item, github.comments(int(item["number"])))
                assignment = assignments.assignment_of(request, accounts)
                if assignment is not None and assignment.reader.same(account):
                    cells.add(assignment.cell)
        return frozenset(cells)

    return passed_over


def cell_writers(
    root: Path, github: GitHub, cell: str, files: Mapping[str, Record] | None
) -> tuple[Account, ...] | None:
    """Return the accounts that wrote a merged cell, or None where none can be read.

    Where the ledger holds the cell, they are the writers of each of its revisions that
    stands. Elsewhere the writer is the author of the pull request that added its
    cell.toml on main.

    Raises:
        world.WorldError: main's history cannot be read.
        ledger.LedgerError: the cell's id has no place in the ledger.
        GitHubError: a call to GitHub failed.
    """
    record = None if files is None else files.get(ledger.path_for(cell))
    if record is not None:
        return revision_of(record, ()).cell_writers
    added = added_cells(Repository(root)).get(f"{ids.cell_folder(cell)}/{ids.CELL_FILE}")
    if added is None:
        return None
    commit, made = added
    author = author_lookup(github)(Cell(cell, made, commit))
    return None if author is None else (author,)


def run(  # noqa: PLR0913  (each is one input of the job)
    github: GitHub,
    root: Path,
    *,
    invited: Iterable[int],
    now: datetime,
    dry_run: bool,
    files: Mapping[str, Record] | None = None,
    trusted: Iterable[int] = JOB_ACCOUNTS,
    write: Callable[[str], None] = print,
) -> int:
    """Run the review job on a checkout of main and return its exit status.

    `files` holds the ledger's files by their paths, or None where there is no ledger to
    read, as `ledger_files` gives them. `trusted` holds the numeric id of the account the
    job writes as.

    Raises:
        world.WorldError: main's cells, reviews or history cannot be read.
        ledger.LedgerError: a cell's id has no place in the ledger.
        GitHubError: a call to GitHub failed; what was applied before it stays.
    """
    gathered = gather(github, now, trusted)
    if not any(request.is_request for request in gathered.requests):
        write("nothing waits")
        return 0
    lookups = Lookups(
        author=author_lookup(github),
        standing=standing_lookup(github, files),
        passed_over=passed_over_lookup(github, trusted),
        account=account_lookup(github),
    )
    actions = assignments.plan(
        gathered.requests,
        gathered.pulls,
        cells=merged_cells(root, files),
        maintainers=maintainers(root),
        invited=invited,
        lookups=lookups,
        now=now,
        disputes=gathered.disputes,
        ledger=files is not None,
        trusted=trusted,
    )
    for action in actions:
        write(f"{'would ' if dry_run else ''}{action.what}: issue #{action.number}")
        for line in written(action):
            write(line)
        if not dry_run:
            apply(github, action)
    write(f"{len(actions)} actions" if actions else "nothing waits")
    return 0
