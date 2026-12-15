"""The review workflow's decisions, as code with tests.

A review request is an issue titled `Review request`, opened with the review form or
with `owl review-next`. The reader does not choose the cell: the job assigns it. The
job runs in the claim workflow, after the claim job, one run at a time, and each run
decides everything that waits:

- an assignment is done once its review is on main, in the folder
  `reviews/<issue number>/` of the cell's folder, and is closed.
- an assignment lapses after 7 days without activity, and after 21 days in all, as a
  claim does; the reader's comments on it and the reader's pull requests on its
  review's folder are activity. Two things hold it past both: a pull request of the
  reader's on the review's folder that is open, not a draft and with none of its
  required checks failed, and a dispute that the reader opened on the cell, while it
  is open. When a hold ends, because a required check failed, the pull request went
  back to draft or the dispute closed, the 7 days count from that day at the
  earliest, and the 21 days end no sooner than 7 days after it. An assignment closed
  before its review is on main is released, and its cell can be assigned again.
- every pending request, oldest first, is assigned a cell or refused. An account
  holds at most 2 open assignments at a time.

The cell is the merged cell of real law whose cell.toml came to main first, among
those that have no cross-read of the revision they stand at and no open assignment,
that the reader did not write and was not assigned before. Zedland and Harbour City
are invented, so the job never picks their cells; a maintainer can assign one by
hand, as a dual-model reading is assigned, to try the whole path on invented law. A
maintainer is an account named in .github/CODEOWNERS, as GOVERNANCE.md says, and
assigns by hand by filling in the form's Cell, Reader and Kind. Only a maintainer's
request may fill them in.

Who the workflow assigns a cross-read is GOVERNANCE.md's to say. While the repository
variable OWL_INVITED lists no account, the rule set before the project opened holds,
until a proposal changes it: any account at least 60 days old, or one that holds the
Reviewer role. While OWL_INVITED lists accounts, only those accounts and accounts
that hold the role are assigned, as in the closed beta. An account holds the role
with 2 merged cells that are not partial, merged on at least 2 different days, from
an account at least 60 days old, or with 2 cross-reads that stand. Two parts of the
rule cannot be read yet:

- whether a cell is partial is a flag of the export, which the review job does not
  read yet. Until it does, no merged cell counts toward the role.
- whether a cross-read stands is the ledger's to say. Until a ledger branch exists,
  no cross-read counts toward the role.

The ledger also says which revision a cell stands at, who wrote that revision, and
whether a cross-read of it stands; a cross-read that came to main after the revision
merged counts too, before the ledger records it. Until a ledger branch exists, a
cell's writer is the author of the pull request that added its cell.toml on main,
and any merged cross-read of the cell counts. Once one exists, the workflow picks
only cells that the ledger holds, since the ledger credits no review of another. A
ledger branch that holds no cell yet, as it starts, is read as none.

Nothing here talks to GitHub. The review job reads the requests, the disputes, the
open pull requests, main's cells and the ledger, passes them here with lookups that
ask GitHub one account or one cell at a time, and applies the actions that come back.

What an assignment holds is written down by the job, in a comment of its own that
carries a marker with the cell, the kind, the reader and the time. Only comments by
the job's own account are read for it, and that account is told by its numeric id
alone: never by a login, or by anything that a comment says.
"""

from __future__ import annotations

import json
import re
from collections.abc import Callable, Iterable, Mapping, Sequence
from dataclasses import dataclass, field
from datetime import datetime, timedelta

from owllib import ids
from owllib.claims import (
    COMPLETED,
    LEASE,
    LONGEST,
    NO_RESPONSE,
    NOT_PLANNED,
    Action,
    day,
    parse_time,
    stamp,
)
from owllib.scaffold import CROSS_READ, DUAL_MODEL, REVIEWS, is_invented

REQUEST = "review"
ASSIGNED = "review: assigned"
REFUSED = "review: refused"
RELEASED = "review: released"
EXPIRED = "review: expired"
OUTCOMES = (ASSIGNED, REFUSED, RELEASED, EXPIRED)
TITLE = "Review request"
KINDS = (CROSS_READ, DUAL_MODEL)
DISPUTE = "dispute"
"""The label of a dispute, which the dispute form gives."""

HELD_AT_ONCE = 2
"""Open assignments that an account holds at a time."""
REVIEWER_CELLS = 2
"""Merged cells that are not partial, that the Reviewer role needs."""
REVIEWER_DAYS = 2
"""Different days those cells merged on."""
REVIEWER_AGE = timedelta(days=60)
"""The youngest an account with the role may be, and the youngest the open rule assigns."""
EARNED_REVIEWS = 2
"""Cross-reads that stand, which earn an account the role."""

JOB_ACCOUNTS = frozenset({41898282})
"""The numeric id of the account that the review job writes as: github-actions[bot],
since the claim workflow calls GitHub with the token that GitHub makes for the run."""
REQUIRED_CHECKS = ("lint", "test", "build", "commits", "check", "image", "verdict")
"""The checks and the status that branch protection on main requires (docs/ci.md)."""

MARKER_RE = re.compile(r"<!-- owl-review: (\{[^\n]*?\}) -->")
LOGIN_RE = re.compile(r"[A-Za-z0-9](?:[A-Za-z0-9]|-(?=[A-Za-z0-9])){0,38}")
FIELDS = ("Cell", "Reader", "Kind")


@dataclass(frozen=True)
class Account:
    """A GitHub account: its login, and its numeric id, or 0 where it is not known."""

    login: str
    id: int = 0

    def same(self, other: Account) -> bool:
        """Say whether two accounts are one: by id where both are known, else by login."""
        if self.id and other.id:
            return self.id == other.id
        return self.login.lower() == other.login.lower()


@dataclass(frozen=True)
class Comment:
    """A comment on an issue: the account that wrote it, when, and what it says."""

    author: Account
    created_at: datetime
    body: str


@dataclass(frozen=True)
class Request:
    """An issue that asks for a review, with what the decisions read of it."""

    number: int
    title: str
    body: str
    author: Account
    created_at: datetime
    is_open: bool
    labels: frozenset[str]
    comments: tuple[Comment, ...] = ()

    @property
    def is_request(self) -> bool:
        """Say whether the issue is a review request: by its title, or by the form's label."""
        return self.title.startswith(TITLE) or REQUEST in self.labels

    @property
    def outcome(self) -> str | None:
        """Return the label of what happened to the request, or None while it waits."""
        return next((label for label in OUTCOMES if label in self.labels), None)


@dataclass(frozen=True)
class Revision:
    """The revision a cell stands at, as the ledger records it."""

    number: int
    writers: tuple[Account, ...]
    """The accounts that wrote it: its author, refresher or fixer."""
    read: bool
    """Whether a cross-read of it stands, or came to main after it merged."""
    cell_writers: tuple[Account, ...] = ()
    """The accounts that wrote any revision of the cell that stands."""


@dataclass(frozen=True)
class Cell:
    """A merged cell, as main holds it."""

    id: str
    added_at: datetime
    """When the commit that added its cell.toml on main was made."""
    commit: str
    """That commit."""
    reviews: Mapping[str, str] = field(default_factory=dict)
    """The kind of each review on main, by the name of its folder."""
    revision: Revision | None = None
    """The revision it stands at, where the ledger holds the cell; None elsewhere."""

    @property
    def cross_read(self) -> str | None:
        """Return the folder of a merged cross-read of the cell, or None."""
        return next((name for name, kind in self.reviews.items() if kind == CROSS_READ), None)


@dataclass(frozen=True)
class Pull:
    """An open pull request, with what the review decisions read of it."""

    number: int
    author: str
    created_at: datetime
    files: tuple[str, ...] = ()
    head_date: datetime | None = None
    """When its head commit was made, where it dates an assignment."""
    draft: bool = False
    failed: bool = False
    """Whether a required check failed on its head."""
    failed_at: datetime | None = None
    """When the last such check failed, where the check says."""
    drafted_at: datetime | None = None
    """When it last went back to draft, where that dates an assignment."""


@dataclass(frozen=True)
class Dispute:
    """A dispute of a cell: an issue with the dispute label."""

    number: int
    cell: str
    author: Account
    closed_at: datetime | None = None
    """When it was closed; None while it is open."""


@dataclass(frozen=True)
class Assignment:
    """What an assignment holds, as the job wrote it down."""

    cell: str
    kind: str
    reader: Account
    assigned_at: datetime


@dataclass(frozen=True)
class MergedCell:
    """One of an account's merged cell pull requests."""

    merged_at: datetime
    partial: bool | None = None
    """Whether the cell is partial; None while the job does not read the export's flag."""


@dataclass(frozen=True)
class Standing:
    """What is known of an account, for the Reviewer role."""

    created_at: datetime | None
    merged_cells: tuple[MergedCell, ...] = ()
    standing_reviews: int | None = None
    """How many of its cross-reads stand; None while there is no ledger branch."""


@dataclass(frozen=True)
class Lookups:
    """What the decisions ask GitHub, one account or one cell at a time."""

    author: Callable[[Cell], Account | None]
    """The author of a cell, or None where it cannot be found."""
    standing: Callable[[Account], Standing]
    passed_over: Callable[[Account], frozenset[str]]
    """The cells an account was assigned before, whose assignment ended without a review."""
    account: Callable[[str], Account | None]
    """The account with a login, or None where there is none."""


@dataclass(frozen=True)
class Hand:
    """What a maintainer's request names: the cell, the reader and the kind."""

    cell: str
    reader: str
    kind: str


@dataclass
class Held:
    """The cells that open assignments hold, and the assignments each reader holds."""

    cells: dict[str, int] = field(default_factory=dict)
    readers: dict[str, list[int]] = field(default_factory=dict)

    def hold(self, assignment: Assignment, number: int) -> None:
        """Record that an assignment holds a cell, for a reader."""
        self.cells[assignment.cell] = number
        self.readers.setdefault(assignment.reader.login.lower(), []).append(number)


def marker(assignment: Assignment) -> str:
    """Return the marker that records an assignment in the job's comment."""
    data = {
        "cell": assignment.cell,
        "kind": assignment.kind,
        "reader": assignment.reader.login,
        "reader_id": assignment.reader.id,
        "assigned_at": stamp(assignment.assigned_at),
    }
    return f"<!-- owl-review: {json.dumps(data, separators=(',', ':'))} -->"


def read_marker(text: str) -> Assignment | None:
    """Return the assignment a marker records, or None where it is not one."""
    try:
        data = json.loads(text)
        cell, kind, login = data["cell"], data["kind"], data["reader"]
        reader_id, assigned_at = data["reader_id"], parse_time(data["assigned_at"])
    except (ValueError, KeyError, TypeError):
        return None
    if not (isinstance(cell, str) and ids.CELL_RE.fullmatch(cell)) or kind not in KINDS:
        return None
    if not (isinstance(login, str) and LOGIN_RE.fullmatch(login)):
        return None
    if not isinstance(reader_id, int) or isinstance(reader_id, bool) or reader_id < 0:
        return None
    return Assignment(cell, kind, Account(login, reader_id), assigned_at)


def assignment_of(request: Request, trusted: Iterable[int] = JOB_ACCOUNTS) -> Assignment | None:
    """Return what a request was assigned, from the last marker that the job itself wrote.

    A comment is the job's when the numeric id of its author is one of `trusted`.
    """
    accounts = frozenset(trusted)
    found: Assignment | None = None
    for comment in request.comments:
        if comment.author.id not in accounts:
            continue
        for match in MARKER_RE.finditer(comment.body):
            found = read_marker(match[1]) or found
    return found


def form_field(body: str, label: str) -> str:
    """Return what a form's field holds, or "" where it is empty."""
    pattern = re.compile(rf"^### {re.escape(label)}[ \t]*\n+(?P<value>[^\n]*)", re.MULTILINE)
    match = pattern.search(body.replace("\r\n", "\n"))
    value = match["value"].strip() if match else ""
    return "" if value == NO_RESPONSE else value


def hand_fields(request: Request) -> tuple[Hand | None, str | None]:
    """Return what a request names by hand, if anything, or the reason it is not read.

    The reader is the request's author where the Reader field is empty, and the kind
    is a cross-read where the Kind field is.
    """
    cell, reader, kind = (form_field(request.body, label) for label in FIELDS)
    if not (cell or reader or kind):
        return None, None
    if not cell:
        return None, "a request that names the reader or the kind names the cell too"
    if ids.CELL_RE.fullmatch(cell) is None:
        return None, f"'{cell}' is not a cell id, such as JP:labor.minimum-wage"
    login = reader.removeprefix("@") or request.author.login
    if LOGIN_RE.fullmatch(login) is None:
        return None, f"'{reader}' is not a GitHub login"
    if kind and kind not in KINDS:
        return None, f"the kind is '{kind}', and is {CROSS_READ} or {DUAL_MODEL}"
    return Hand(cell, login, kind or CROSS_READ), None


def review_folder(assignment: Assignment, number: int) -> str:
    """Return the folder of the review that an assignment asks for."""
    return f"{ids.cell_folder(assignment.cell)}/{REVIEWS}/{number}"


def is_done(assignment: Assignment, number: int, cells: Mapping[str, Cell]) -> bool:
    """Say whether an assignment's review is on main."""
    cell = cells.get(assignment.cell)
    return cell is not None and str(number) in cell.reviews


def on_review(pull: Pull, assignment: Assignment, number: int) -> bool:
    """Say whether a pull request is the reader's, on the folder of the review it is assigned."""
    folder = f"{review_folder(assignment, number)}/"
    return pull.author.lower() == assignment.reader.login.lower() and any(
        path.startswith(folder) for path in pull.files
    )


def last_activity(
    request: Request, assignment: Assignment, pulls: Sequence[Pull], now: datetime
) -> datetime:
    """Return the reader's latest activity: on the request, or on a pull request for the review."""
    times = [assignment.assigned_at]
    times.extend(c.created_at for c in request.comments if c.author.same(assignment.reader))
    for pull in pulls:
        if on_review(pull, assignment, request.number):
            times.append(pull.created_at)
            if pull.head_date is not None:
                times.append(min(pull.head_date, now))
    return max(times)


def hold(
    request: Request,
    assignment: Assignment,
    pulls: Sequence[Pull],
    disputes: Sequence[Dispute],
) -> tuple[bool, tuple[datetime, str] | None]:
    """Say whether something holds an assignment now, and which hold ended last.

    A dispute that the reader opened on the cell holds it while it is open. So does a
    pull request of the reader's on the review's folder that is not a draft and none
    of whose required checks failed: a check still running, or not yet run, ends no
    hold. The hold that ended last, after the assignment was made, comes back with
    its time and what ended it.
    """
    ended: list[tuple[datetime, str]] = []
    for dispute in disputes:
        if dispute.cell != assignment.cell or not dispute.author.same(assignment.reader):
            continue
        if dispute.closed_at is None:
            return True, None
        ended.append(
            (
                dispute.closed_at,
                f"dispute #{dispute.number}, which its reader opened on {assignment.cell}, closed",
            )
        )
    for pull in pulls:
        if not on_review(pull, assignment, request.number):
            continue
        if not (pull.draft or pull.failed):
            return True, None
        if pull.failed and pull.failed_at is not None:
            ended.append(
                (pull.failed_at, f"a required check of pull request #{pull.number} failed")
            )
        if pull.draft and pull.drafted_at is not None:
            ended.append((pull.drafted_at, f"pull request #{pull.number} went back to draft"))
    later = [item for item in ended if item[0] > assignment.assigned_at]
    return False, (max(later, key=lambda item: item[0]) if later else None)


def lease_action(  # noqa: PLR0913  (each is one input of the decision)
    request: Request,
    assignment: Assignment,
    cells: Mapping[str, Cell],
    pulls: Sequence[Pull],
    now: datetime,
    *,
    disputes: Sequence[Dispute] = (),
) -> Action | None:
    """Decide whether an assignment is done or has lapsed; None when it stands."""
    if is_done(assignment, request.number, cells):
        return Action(
            request.number,
            "done",
            f"The review of {assignment.cell} is on main, so this assignment is done.",
            close=COMPLETED,
        )
    held, ended = hold(request, assignment, pulls, disputes)
    if held:
        return None
    made = day(assignment.assigned_at)
    latest = last_activity(request, assignment, pulls, now)
    idle = f"there has been no activity on it or on a pull request since {day(latest)}"
    if ended is not None:
        since, what = min(ended[0], now), ended[1]
        if since + LEASE > assignment.assigned_at + LONGEST:
            return (
                None
                if now - since < LEASE
                else expired(
                    request,
                    assignment,
                    f"it was made on {made}, more than 21 days ago, and 7 days have passed "
                    f"since {what} on {day(since)}",
                )
            )
        if since >= latest:
            latest = since
            idle = (
                f"{what} on {day(since)}, and there has been no activity on it or on a pull "
                "request since"
            )
    if now - assignment.assigned_at >= LONGEST:
        return expired(
            request,
            assignment,
            f"it was made on {made}, and 21 days is the longest an assignment can be held",
        )
    return None if now - latest < LEASE else expired(request, assignment, idle)


def expired(request: Request, assignment: Assignment, reason: str) -> Action:
    """Return the action that lets an assignment lapse, and says why."""
    return Action(
        request.number,
        "expire",
        f"This assignment has lapsed: {reason}. {assignment.cell} can be assigned again, "
        "though not to the same account.",
        add=(EXPIRED,),
        remove=(ASSIGNED,),
        close=NOT_PLANNED,
    )


def counted_days(cells: Iterable[MergedCell]) -> int:
    """Return on how many different days, in UTC, some cells merged."""
    return len({day(cell.merged_at) for cell in cells})


def reviewer_refusal(standing: Standing, now: datetime) -> str | None:  # noqa: PLR0911
    """Say why an account does not hold the Reviewer role, or return None when it does.

    A merged cell counts only once the export's flag says that it is not partial, and a
    cross-read only once the ledger says that it stands; the job reads the ledger
    where there is a ledger branch, and does not read the export's flag yet.
    """
    if standing.standing_reviews is not None and standing.standing_reviews >= EARNED_REVIEWS:
        return None
    if standing.created_at is None:
        return "the age of the account could not be read"
    age = (now - standing.created_at).days
    if now - standing.created_at < REVIEWER_AGE:
        return f"the role needs an account at least 60 days old, and this one is {age} days old"
    merged = standing.merged_cells
    if len(merged) < REVIEWER_CELLS or counted_days(merged) < REVIEWER_DAYS:
        return (
            f"the role needs {REVIEWER_CELLS} merged cells that are not partial, merged on "
            f"at least {REVIEWER_DAYS} different days, and the account has {len(merged)} "
            f"merged {'cell' if len(merged) == 1 else 'cells'}, on {counted_days(merged)} "
            f"{'day' if counted_days(merged) == 1 else 'days'}"
        )
    whole = [cell for cell in merged if cell.partial is False]
    if len(whole) >= REVIEWER_CELLS and counted_days(whole) >= REVIEWER_DAYS:
        return None
    if any(cell.partial is None for cell in merged):
        return (
            "the role counts merged cells that are not partial, and this job does not "
            "read yet which cells the export marks partial, so none counts yet"
        )
    return (
        f"the role needs {REVIEWER_CELLS} merged cells that are not partial, merged on at "
        f"least {REVIEWER_DAYS} different days, and the account has {len(whole)}"
    )


def open_refusal(reader: Account, standing: Standing, now: datetime) -> str | None:
    """Say why the rule for every account does not assign a reader a cross-read, or None.

    It assigns an account at least 60 days old, or one that holds the Reviewer role.
    """
    if reviewer_refusal(standing, now) is None:
        return None
    if standing.created_at is None:
        return f"the age of @{reader.login}'s account could not be read"
    if now - standing.created_at < REVIEWER_AGE:
        return (
            f"@{reader.login}'s account is {(now - standing.created_at).days} days old, and "
            "the review workflow assigns a cross-read to an account at least 60 days old, "
            "or to one that holds the Reviewer role in GOVERNANCE.md"
        )
    return None


def refusal(request: Request, reason: str) -> Action:
    """Return the action that refuses a request."""
    return Action(
        request.number,
        "refuse",
        f"Refused: {reason}.",
        add=tuple(label for label in (REQUEST, REFUSED) if label not in request.labels),
        close=NOT_PLANNED,
    )


def assign_message(request: Request, assignment: Assignment, *, by_hand: bool) -> str:
    """Return the comment that makes an assignment, with its marker."""
    reader, cell, number = assignment.reader.login, assignment.cell, request.number
    if assignment.kind == DUAL_MODEL:
        what = (
            f"@{reader} reads {cell} with a second model, preferably of another family than "
            "the author's, from the account of a writer of the cell, in a session that has "
            "not seen the cell's encoding, its cases or its notes: a dual-model reading"
        )
        flag = " --dual-model"
        note = (
            " It takes the revision it reads to L2 only from a maintainer's account, with a "
            "model other than that of every writer of the cell: name the model in each "
            "commit's Assisted-by or Co-Authored-By line."
        )
    else:
        what = f"@{reader} cross-reads {cell}"
        flag = ""
        note = (
            " If you find a fault in the cell, open a dispute with the dispute form rather "
            "than amending the cell: a cross-read counts only from an account that did not "
            "write the revision it reads."
        )
    who = f"by @{request.author.login}" if by_hand else "by the review workflow"
    why = "" if by_hand else ", the merged cell that has waited longest for a cross-read"
    leave = (
        "close this issue and say why"
        if assignment.reader.same(request.author)
        else f"say why here, and @{request.author.login} closes this issue"
    )
    return (
        f"Assigned {who}: {what}{why}. Write the review with `tools/owl review {cell} "
        f'--assignment {number} --model "<agent and model>"{flag}`, and follow '
        "skills/cross-read-cell/SKILL.md: list your provisions and write your cases "
        "before you read the cell's encoding, cases or notes. The assignment lapses after "
        "7 days without activity here or on your pull request for the review, and on "
        f"{day(assignment.assigned_at + LONGEST)} at the latest. It does not lapse while "
        "your pull request for the review is open, not a draft and none of its required "
        f"checks has failed, or while a dispute you opened on {cell} is open; once that "
        f"ends, you have at least 7 more days.{note} If you cannot finish, {leave}."
        f"\n\n{marker(assignment)}"
    )


def assign(request: Request, assignment: Assignment, held: Held, *, by_hand: bool) -> Action:
    """Return the action that makes an assignment, and record what it holds."""
    held.hold(assignment, request.number)
    return Action(
        request.number,
        "assign",
        assign_message(request, assignment, by_hand=by_hand),
        add=tuple(label for label in (REQUEST, ASSIGNED) if label not in request.labels),
    )


def holding(held: Held, reader: Account) -> str | None:
    """Say why a reader cannot take another assignment, or None when they can."""
    numbers = sorted(held.readers.get(reader.login.lower(), []))
    if len(numbers) < HELD_AT_ONCE:
        return None
    listed = " and ".join(f"#{number}" for number in numbers)
    return (
        f"@{reader.login} holds {len(numbers)} open assignments, {listed}, and an account "
        f"holds at most {HELD_AT_ONCE} at a time"
    )


def writers_of(cell: Cell, lookups: Lookups) -> tuple[Account, ...] | None:
    """Return the accounts that wrote the revision a cell stands at, or None where unknown.

    The ledger says; where it does not hold the cell, the writer is the cell's author.
    """
    if cell.revision is not None:
        return cell.revision.writers
    author = lookups.author(cell)
    return None if author is None else (author,)


def cell_writers_of(cell: Cell, lookups: Lookups) -> tuple[Account, ...] | None:
    """Return the accounts that wrote any revision of a cell, or None where unknown.

    The ledger says; where it does not hold the cell, the writer is the cell's author.
    """
    if cell.revision is not None:
        return cell.revision.cell_writers
    author = lookups.author(cell)
    return None if author is None else (author,)


def is_read(cell: Cell) -> bool:
    """Say whether the revision a cell stands at has a cross-read.

    The ledger says, with the cross-reads that came to main after the revision merged;
    where it does not hold the cell, any merged cross-read counts.
    """
    return cell.revision.read if cell.revision is not None else cell.cross_read is not None


def wrote(writers: Iterable[Account], reader: Account) -> bool:
    """Say whether a reader is one of some writers."""
    return any(writer.same(reader) for writer in writers)


def by_hand(  # noqa: PLR0911, PLR0913  (one return per reason to refuse; one input each)
    request: Request,
    hand: Hand,
    *,
    held: Held,
    cells: Mapping[str, Cell],
    lookups: Lookups,
    now: datetime,
) -> Action:
    """Assign the cell a maintainer named, or say why not."""
    cell = cells.get(hand.cell)
    if cell is None:
        return refusal(request, f"{hand.cell} is not on main, and only a merged cell is reviewed")
    reader = (
        request.author
        if hand.reader.lower() == request.author.login.lower()
        else lookups.account(hand.reader)
    )
    if reader is None:
        return refusal(request, f"no GitHub account has the login {hand.reader}")
    holder = held.cells.get(cell.id)
    if holder is not None:
        return refusal(request, f"#{holder}, an open assignment, holds {cell.id}")
    problem = holding(held, reader)
    if problem is not None:
        return refusal(request, problem)
    if hand.kind == CROSS_READ:
        if is_read(cell):
            where = "" if cell.revision is not None else f", in {REVIEWS}/{cell.cross_read}"
            return refusal(
                request, f"{cell.id} has a merged cross-read of the revision it stands at{where}"
            )
        writers = writers_of(cell, lookups)
        if writers is not None and wrote(writers, reader):
            return refusal(
                request,
                f"@{reader.login} wrote the revision {cell.id} stands at, and a cross-read is "
                "by an account that did not write it",
            )
    else:
        if cell.reviews:
            return refusal(request, f"{cell.id} has a merged review already")
        writers = cell_writers_of(cell, lookups)
        if writers is not None and not wrote(writers, reader):
            names = ", ".join(f"@{writer.login}" for writer in writers) or "no account"
            return refusal(
                request,
                "a dual-model reading is made from the account of a writer of the cell, and "
                f"{cell.id} was written by {names}",
            )
    return assign(request, Assignment(cell.id, hand.kind, reader, now), held, by_hand=True)


def next_cell(
    reader: Account,
    *,
    held: Held,
    cells: Mapping[str, Cell],
    lookups: Lookups,
    ledger: bool = False,
) -> Cell | None:
    """Return the cell that a reader is assigned next, or None when there is none.

    With `ledger`, a ledger branch was read, and only the cells it holds are picked.
    """
    passed = lookups.passed_over(reader)
    waiting = sorted(cells.values(), key=lambda cell: (cell.added_at, cell.id))
    for cell in waiting:
        jurisdiction, _ = ids.split_cell(cell.id)
        if is_invented(jurisdiction) or is_read(cell):
            continue
        if cell.id in held.cells or cell.id in passed:
            continue
        if ledger and cell.revision is None:
            continue
        writers = writers_of(cell, lookups)
        if writers is not None and not wrote(writers, reader):
            return cell
    return None


def by_workflow(  # noqa: PLR0913  (each is one input of the decision)
    request: Request,
    *,
    held: Held,
    cells: Mapping[str, Cell],
    invited: frozenset[int],
    lookups: Lookups,
    now: datetime,
    ledger: bool = False,
) -> Action:
    """Assign a reader the cell that has waited longest, or say why not."""
    reader = request.author
    problem = holding(held, reader)
    if problem is not None:
        return refusal(request, problem)
    if invited:
        if reader.id not in invited:
            reason = reviewer_refusal(lookups.standing(reader), now)
            if reason is not None:
                return refusal(
                    request,
                    f"@{reader.login} does not hold the Reviewer role in GOVERNANCE.md: "
                    f"{reason}. While the repository variable OWL_INVITED lists accounts, "
                    "the review workflow assigns only those accounts and Reviewers",
                )
    else:
        reason = open_refusal(reader, lookups.standing(reader), now)
        if reason is not None:
            return refusal(request, reason)
    cell = next_cell(reader, held=held, cells=cells, lookups=lookups, ledger=ledger)
    if cell is None:
        return refusal(
            request,
            f"no cell can be assigned to @{reader.login} now: every merged cell of real law "
            "has a cross-read of the revision it stands at or an open assignment, was "
            "written by this account or was assigned to it before, or has no writer that "
            "can be read. Ask again later",
        )
    return assign(request, Assignment(cell.id, CROSS_READ, reader, now), held, by_hand=False)


def decide_pending(  # noqa: PLR0913  (each is one input of the decision)
    pending: Sequence[Request],
    *,
    held: Held,
    cells: Mapping[str, Cell],
    maintainers: frozenset[str],
    invited: frozenset[int],
    lookups: Lookups,
    now: datetime,
    ledger: bool = False,
) -> list[Action]:
    """Assign or refuse each pending request, oldest first."""
    actions: list[Action] = []
    for request in sorted(pending, key=lambda item: (item.created_at, item.number)):
        hand, problem = hand_fields(request)
        if problem is not None:
            actions.append(refusal(request, problem))
        elif hand is not None:
            if request.author.login.lower() not in maintainers:
                actions.append(
                    refusal(
                        request,
                        "only a maintainer names the cell, the reader or the kind; the "
                        "workflow chooses the cell. Ask again with those fields empty",
                    )
                )
                continue
            actions.append(by_hand(request, hand, held=held, cells=cells, lookups=lookups, now=now))
        else:
            actions.append(
                by_workflow(
                    request,
                    held=held,
                    cells=cells,
                    invited=invited,
                    lookups=lookups,
                    now=now,
                    ledger=ledger,
                )
            )
    return actions


def plan(  # noqa: PLR0913  (each is one input of the decision)
    requests: Sequence[Request],
    pulls: Sequence[Pull],
    *,
    cells: Sequence[Cell],
    maintainers: Iterable[str],
    invited: Iterable[int],
    lookups: Lookups,
    now: datetime,
    disputes: Sequence[Dispute] = (),
    ledger: bool = False,
    trusted: Iterable[int] = JOB_ACCOUNTS,
) -> list[Action]:
    """Decide everything that waits: done, lapsed and released assignments, pending requests.

    `requests` holds the open requests and the closed requests that still carry the
    assigned label; any other issue is passed over. `disputes` holds the open disputes
    and those closed since the oldest open assignment was made. `ledger` says that a
    ledger branch was read, and `trusted` holds the numeric id of the job's account.
    """
    accounts = frozenset(trusted)
    merged = {cell.id: cell for cell in cells}
    actions: list[Action] = []
    held = Held()
    pending: list[Request] = []
    for request in sorted(requests, key=lambda item: item.number):
        if not request.is_request:
            continue
        outcome = request.outcome
        assignment = assignment_of(request, accounts) if outcome == ASSIGNED else None
        if not request.is_open:
            if assignment is not None and not is_done(assignment, request.number, merged):
                actions.append(
                    Action(request.number, "release", add=(RELEASED,), remove=(ASSIGNED,))
                )
            continue
        if outcome is None:
            pending.append(request)
        elif outcome == ASSIGNED:
            if assignment is None:
                continue
            action = lease_action(request, assignment, merged, pulls, now, disputes=disputes)
            if action is None:
                held.hold(assignment, request.number)
            else:
                actions.append(action)
        else:
            actions.append(
                Action(
                    request.number,
                    "close decided",
                    f"This request was decided already ({outcome}). To be assigned a cell, "
                    "ask again.",
                    close=NOT_PLANNED,
                )
            )
    actions.extend(
        decide_pending(
            pending,
            held=held,
            cells=merged,
            maintainers=frozenset(login.lower() for login in maintainers),
            invited=frozenset(invited),
            lookups=lookups,
            now=now,
            ledger=ledger,
        )
    )
    return actions
