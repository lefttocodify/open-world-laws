"""The review workflow's decisions, as code with tests.

A review request is an issue titled `Review request`, opened with the review form or
with `owl review-next`. The reader does not choose the cell: the job assigns it. The
job runs in the claim workflow, after the claim job, one run at a time, and each run
decides everything that waits:

- an assignment is done once its review is on main, in the folder
  `reviews/<issue number>/` of the cell's folder, and is closed.
- an assignment lapses after 7 days without activity, and after 21 days in all, as a
  claim does; the reader's comments on it and the reader's pull requests on its
  review's folder are activity. An assignment closed before its review is on main
  is released, and its cell can be assigned again.
- every pending request, oldest first, is assigned a cell or refused. An account
  holds one open assignment at a time.

The cell is the merged cell of real law whose cell.toml came to main first, among
those with no merged cross-read and no open assignment, that the reader did not
write and was not assigned before. Zedland and Harbour City are invented, so the job
never picks their cells; a maintainer can assign one by hand, as a dual-model reading
is assigned, to try the whole path on invented law. A maintainer is an account named
in .github/CODEOWNERS, as GOVERNANCE.md says, and assigns by hand by filling in the
form's Cell, Reader and Kind. Only a maintainer's request may fill them in.

Who is assigned a cross-read is GOVERNANCE.md's Reviewer role. An account holds it
with 2 merged cells that are not partial, merged on at least 2 different days, from
an account at least 60 days old. In the closed beta, an invited account, one whose
numeric id the repository variable OWL_INVITED lists, cross-reads pilot cells without
it, and 2 of its reviews that stand earn it the role. Every merged cell of real law
counts as a pilot cell while the beta lasts. Two parts of the rule cannot be read yet:

- whether a cell is partial is a flag of the export, which the review job does not
  read yet. Until it does, no merged cell counts toward the role, and only invited
  accounts are assigned.
- whether a review stands is the ledger's to say, and no job writes the ledger yet.
  Until one does, no review counts toward the role.

Until the ledger records who wrote a cell, its author is the author of the pull
request that added its cell.toml on main.

Nothing here talks to GitHub. The review job reads the requests, the open pull
requests and main's cells, passes them here with lookups that ask GitHub one account
or one cell at a time, and applies the actions that come back.

What an assignment holds is written down by the job, in a comment of its own that
carries a marker with the cell, the kind, the reader and the time. Only comments by
the job's own account are read for it, as for a claim.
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
    Comment,
    PullRequest,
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

REVIEWER_CELLS = 2
"""Merged cells that are not partial, that the Reviewer role needs."""
REVIEWER_DAYS = 2
"""Different days those cells merged on."""
REVIEWER_AGE = timedelta(days=60)
"""The youngest an account with the role may be."""
EARNED_REVIEWS = 2
"""Reviews that stand, which earn an invited account the role."""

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
class Cell:
    """A merged cell, as main holds it."""

    id: str
    added_at: datetime
    """When the commit that added its cell.toml on main was made."""
    commit: str
    """That commit."""
    reviews: Mapping[str, str] = field(default_factory=dict)
    """The kind of each review on main, by the name of its folder."""

    @property
    def cross_read(self) -> str | None:
        """Return the folder of a merged cross-read of the cell, or None."""
        return next((name for name, kind in self.reviews.items() if kind == CROSS_READ), None)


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
    """How many of its reviews stand; None until the ledger says."""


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
    """The cells that open assignments hold, and the readers that hold them."""

    cells: dict[str, int] = field(default_factory=dict)
    readers: dict[str, int] = field(default_factory=dict)

    def hold(self, assignment: Assignment, number: int) -> None:
        """Record that an assignment holds a cell, for a reader."""
        self.cells[assignment.cell] = number
        self.readers[assignment.reader.login.lower()] = number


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


def assignment_of(request: Request, bots: Iterable[str]) -> Assignment | None:
    """Return what a request was assigned, from the last marker that the job itself wrote."""
    trusted = {bot.lower() for bot in bots}
    found: Assignment | None = None
    for comment in request.comments:
        if not comment.bot or comment.author.lower() not in trusted:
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


def last_activity(
    request: Request, assignment: Assignment, pulls: Sequence[PullRequest], now: datetime
) -> datetime:
    """Return the reader's latest activity: on the request, or on a pull request for the review."""
    times = [assignment.assigned_at]
    reader = assignment.reader.login.lower()
    times.extend(c.created_at for c in request.comments if c.author.lower() == reader)
    folder = f"{review_folder(assignment, request.number)}/"
    for pull in pulls:
        if pull.author.lower() == reader and any(f.startswith(folder) for f in pull.files):
            times.append(pull.created_at)
            if pull.head_date is not None:
                times.append(min(pull.head_date, now))
    return max(times)


def lease_action(
    request: Request,
    assignment: Assignment,
    cells: Mapping[str, Cell],
    pulls: Sequence[PullRequest],
    now: datetime,
) -> Action | None:
    """Decide whether an assignment is done or has lapsed; None when it stands."""
    if is_done(assignment, request.number, cells):
        return Action(
            request.number,
            "done",
            f"The review of {assignment.cell} is on main, so this assignment is done.",
            close=COMPLETED,
        )
    if now - assignment.assigned_at >= LONGEST:
        reason = (
            f"it was made on {day(assignment.assigned_at)}, and 21 days is the longest an "
            "assignment can be held"
        )
    else:
        latest = last_activity(request, assignment, pulls, now)
        if now - latest < LEASE:
            return None
        reason = f"there has been no activity on it or on a pull request since {day(latest)}"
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
    review only once the ledger says that it stands; the job reads neither yet.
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
            "the author's, from the cell's author's account, in a session that has not seen "
            "the cell's encoding, its cases or its notes: a dual-model reading"
        )
        flag = " --dual-model"
    else:
        what = f"@{reader} cross-reads {cell}"
        flag = ""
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
        f"{day(assignment.assigned_at + LONGEST)} at the latest. If you cannot finish, "
        f"{leave}.\n\n{marker(assignment)}"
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


def holding(held: Held, reader: Account, cells: Mapping[str, int]) -> str | None:
    """Say why a reader cannot take another assignment, or None when they can."""
    number = held.readers.get(reader.login.lower())
    if number is None:
        return None
    cell = next((cell for cell, holder in cells.items() if holder == number), "a cell")
    return (
        f"@{reader.login} holds #{number}, an assignment of {cell}, and an account holds "
        "one assignment at a time"
    )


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
    problem = holding(held, reader, held.cells)
    if problem is not None:
        return refusal(request, problem)
    author = lookups.author(cell)
    if hand.kind == CROSS_READ:
        if cell.cross_read is not None:
            return refusal(
                request, f"{cell.id} has a merged cross-read, in {REVIEWS}/{cell.cross_read}"
            )
        if author is not None and author.same(reader):
            return refusal(
                request,
                f"@{reader.login} wrote {cell.id}, and a cross-read is by an account that "
                "did not write the cell",
            )
    else:
        if cell.reviews:
            return refusal(request, f"{cell.id} has a merged review already")
        if author is not None and not author.same(reader):
            return refusal(
                request,
                f"a dual-model reading is made from the cell's author's account, and "
                f"{cell.id}'s author is @{author.login}",
            )
    return assign(request, Assignment(cell.id, hand.kind, reader, now), held, by_hand=True)


def next_cell(
    reader: Account, *, held: Held, cells: Mapping[str, Cell], lookups: Lookups
) -> Cell | None:
    """Return the cell that a reader is assigned next, or None when there is none."""
    passed = lookups.passed_over(reader)
    waiting = sorted(cells.values(), key=lambda cell: (cell.added_at, cell.id))
    for cell in waiting:
        jurisdiction, _ = ids.split_cell(cell.id)
        if is_invented(jurisdiction) or cell.cross_read is not None:
            continue
        if cell.id in held.cells or cell.id in passed:
            continue
        author = lookups.author(cell)
        if author is not None and not author.same(reader):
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
) -> Action:
    """Assign a reader the cell that has waited longest, or say why not."""
    reader = request.author
    problem = holding(held, reader, held.cells)
    if problem is not None:
        return refusal(request, problem)
    if reader.id not in invited:
        reason = reviewer_refusal(lookups.standing(reader), now)
        if reason is not None:
            return refusal(
                request,
                f"@{reader.login} does not hold the Reviewer role in GOVERNANCE.md: {reason}. "
                "In the closed beta, an invited account is assigned without it; for now, "
                "only invited accounts are",
            )
    cell = next_cell(reader, held=held, cells=cells, lookups=lookups)
    if cell is None:
        return refusal(
            request,
            f"no cell can be assigned to @{reader.login} now: every merged cell of real law "
            "has a cross-read or an open assignment, was written by this account or was "
            "assigned to it before, or has no author that can be read. Ask again later",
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
                    request, held=held, cells=cells, invited=invited, lookups=lookups, now=now
                )
            )
    return actions


def plan(  # noqa: PLR0913  (each is one input of the decision)
    requests: Sequence[Request],
    pulls: Sequence[PullRequest],
    *,
    cells: Sequence[Cell],
    maintainers: Iterable[str],
    invited: Iterable[int],
    lookups: Lookups,
    bots: Iterable[str],
    now: datetime,
) -> list[Action]:
    """Decide everything that waits: done, lapsed and released assignments, pending requests.

    `requests` holds the open requests and the closed requests that still carry the
    assigned label; any other issue is passed over.
    """
    trusted = tuple(bots)
    merged = {cell.id: cell for cell in cells}
    actions: list[Action] = []
    held = Held()
    pending: list[Request] = []
    for request in sorted(requests, key=lambda item: item.number):
        if not request.is_request:
            continue
        outcome = request.outcome
        assignment = assignment_of(request, trusted) if outcome == ASSIGNED else None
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
            action = lease_action(request, assignment, merged, pulls, now)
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
        )
    )
    return actions
