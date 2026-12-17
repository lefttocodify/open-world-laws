"""The claim workflow's decisions, as code with tests.

A claim is an issue titled `Claim: <cell id>`, opened with the claim form or with
`owl claim`. The claim job runs one at a time, and each run decides everything that
is waiting, so a run that GitHub drops from its queue loses nothing:

- a granted claim lapses after 7 days without activity, and after 21 days in all;
  the claimant's comments on the claim and their pull requests on the cell are
  activity. A pull request of the claimant's on the cell that is open, not a draft
  and with none of its required checks failed holds it past both, however long that
  lasts. When the hold ends, because a required check failed or the pull request went
  back to draft, the 7 days count from that day at the earliest, and the 21 days end
  no sooner than 7 days after it. A claim whose cell has merged is done and is closed.
- a granted claim that its claimant closed is released, and the cell is open again.
- every pending claim, oldest first, is granted or refused. The earliest claim on a
  cell wins, and an account holds at most 3 claims at once, or 10 once it has 5
  merged cells and 1 merged cross-read. A claim on a cell of a place with no source
  guide, or with no publisher recorded, is refused, and points to the skill that opens
  a place.
- an open pull request whose checks have failed for 7 days is closed.

In the closed beta, claims can be open to invited accounts only: then a pending claim
from an account whose numeric id is not on the list is refused, and says that claims
open to every account later. Claims granted before stay as they are.

Nothing here talks to GitHub. tools/ci/jobs.py reads the issues and pull requests,
passes them here and applies the actions that come back: a comment, labels, a close.

What a claim holds is written down by the job, in a comment of its own that carries a
marker with the cell and the time of the grant. Only comments by the job's own
account are read for it, so editing the title or writing a marker changes nothing.

When a claim lapses, and what holds it, is one rule with a review's assignment
(owllib.assignments), which lapses as a claim does: `Lease`, `Hold` and `lapse`.
"""

from __future__ import annotations

import json
import re
import urllib.parse
from collections import Counter
from collections.abc import Callable, Iterable, Sequence
from dataclasses import dataclass, field
from datetime import UTC, datetime, timedelta

from owllib import ids
from owllib.world import OPENING, World

CLAIM = "claim"
GRANTED = "claim: granted"
REFUSED = "claim: refused"
RELEASED = "claim: released"
EXPIRED = "claim: expired"
OUTCOMES = (GRANTED, REFUSED, RELEASED, EXPIRED)
FAILING = "closed: failing"
TITLE = "Claim: "
NEXT_HINT = "`tools/owl next` lists the cells that can be claimed."

NEW_ACCOUNT_LIMIT = 3
PROVEN_LIMIT = 10
PROVEN_CELLS = 5
PROVEN_CROSS_READS = 1
LEASE = timedelta(days=7)
LONGEST = timedelta(days=21)
FAILING_FOR = timedelta(days=7)
REQUIRED_CHECKS = ("lint", "test", "build", "commits", "check", "image", "verdict")
"""The checks and the status that branch protection on main requires (docs/ci.md)."""

COMPLETED = "completed"
NOT_PLANNED = "not_planned"
MARKER_RE = re.compile(r"<!-- owl-claim: (\{[^\n]*?\}) -->")
FIELD_RE = re.compile(r"^### Cell[ \t]*\n+(?P<value>[^\n]*)", re.MULTILINE)
NO_RESPONSE = "_No response_"


def stamp(moment: datetime) -> str:
    """Write a time as the project does: RFC 3339, in UTC, to the second."""
    return moment.astimezone(UTC).strftime("%Y-%m-%dT%H:%M:%SZ")


def day(moment: datetime) -> str:
    """Write the day of a time, in UTC."""
    return moment.astimezone(UTC).strftime("%Y-%m-%d")


def parse_time(text: str) -> datetime:
    """Read a time as GitHub writes it, such as 2026-12-10T08:00:00Z.

    Raises:
        ValueError: it is not one.
    """
    moment = datetime.fromisoformat(text)
    if moment.tzinfo is None:
        raise ValueError(f"'{text}' has no time zone")
    return moment.astimezone(UTC)


@dataclass(frozen=True)
class Comment:
    """A comment on an issue."""

    author: str
    bot: bool
    created_at: datetime
    body: str


@dataclass(frozen=True)
class Issue:
    """An issue, with what the decisions read of it."""

    number: int
    title: str
    body: str
    author: str
    created_at: datetime
    is_open: bool
    labels: frozenset[str]
    comments: tuple[Comment, ...] = ()
    author_id: int = 0
    """The author's numeric account id, or 0 where it is not known."""

    @property
    def is_claim(self) -> bool:
        """Say whether the issue is a claim: by its title, or by the form's label."""
        return self.title.startswith(TITLE) or CLAIM in self.labels

    @property
    def outcome(self) -> str | None:
        """Return the label of what happened to the claim, or None while it waits."""
        return next((label for label in OUTCOMES if label in self.labels), None)


@dataclass(frozen=True)
class Check:
    """One check on the head commit of a pull request, by its newest run."""

    name: str
    failed: bool
    completed_at: datetime | None
    """When it completed; None while it runs."""


@dataclass(frozen=True)
class PullRequest:
    """An open pull request, with what the decisions read of it."""

    number: int
    author: str
    bot: bool
    created_at: datetime
    head_date: datetime | None
    """When its head commit was made, as the commit says."""
    files: tuple[str, ...]
    checks: tuple[Check, ...]
    draft: bool = False
    drafted_at: datetime | None = None
    """When it last went back to draft, where it is a draft that bears on a lease."""


@dataclass(frozen=True)
class Lease:
    """What a granted claim or an open assignment holds: a folder, for an account, for a time."""

    holder: str
    """The login of the account that holds it."""
    folder: str
    """The folder that the holder's pull request changes, ending in a slash."""
    made_at: datetime
    comments: tuple[datetime, ...]
    """When the holder commented on it."""
    made: str
    """How a lapse says that it was made, such as "it was granted"."""
    what: str
    """What a lapse calls it, such as "a claim"."""


@dataclass(frozen=True)
class Hold:
    """Something that keeps a lease from lapsing, or that did."""

    ended_at: datetime | None = None
    """When it ended; None while it holds."""
    ended_by: str = ""
    """What ended it, such as "pull request #5 went back to draft"."""


@dataclass(frozen=True)
class Grant:
    """What a granted claim holds, as the job wrote it down."""

    cell: str
    granted_at: datetime


@dataclass(frozen=True)
class Record:
    """An account's record, which sets how many claims it may hold."""

    merged_cells: int
    cross_reads: int


@dataclass(frozen=True)
class Action:
    """One thing for the job to do on an issue or a pull request."""

    number: int
    what: str
    comment: str = ""
    add: tuple[str, ...] = ()
    remove: tuple[str, ...] = ()
    close: str | None = None
    """Close it, as completed or as not planned; pull requests ignore the reason."""
    pull_request: bool = False


@dataclass
class Holdings:
    """The cells held by granted claims, and how many each account holds."""

    cells: dict[str, int] = field(default_factory=dict)
    accounts: Counter[str] = field(default_factory=Counter)

    def hold(self, cell: str, number: int, account: str) -> None:
        """Record that a claim holds a cell."""
        self.cells[cell] = number
        self.accounts[account.lower()] += 1


def limit(record: Record) -> int:
    """Return how many claims an account with this record may hold at once."""
    proven = record.merged_cells >= PROVEN_CELLS and record.cross_reads >= PROVEN_CROSS_READS
    return PROVEN_LIMIT if proven else NEW_ACCOUNT_LIMIT


def marker(grant: Grant) -> str:
    """Return the marker that records a grant in the job's comment."""
    data = {"cell": grant.cell, "granted_at": stamp(grant.granted_at)}
    return f"<!-- owl-claim: {json.dumps(data, separators=(',', ':'))} -->"


def grant_of(issue: Issue, bots: Iterable[str]) -> Grant | None:
    """Return what a claim holds, from the last marker that the job itself wrote."""
    trusted = {bot.lower() for bot in bots}
    found: Grant | None = None
    for comment in issue.comments:
        if not comment.bot or comment.author.lower() not in trusted:
            continue
        for match in MARKER_RE.finditer(comment.body):
            try:
                data = json.loads(match[1])
                cell, granted_at = data["cell"], parse_time(data["granted_at"])
            except (ValueError, KeyError, TypeError):
                continue
            if isinstance(cell, str) and ids.CELL_RE.fullmatch(cell):
                found = Grant(cell, granted_at)
    return found


def requested_cell(issue: Issue) -> tuple[str | None, str | None]:
    """Return the cell a claim asks for, or the reason it names none.

    The form puts the cell in its Cell field and asks for it in the title too;
    `owl claim` writes both. When both are there they must agree.
    """
    title = issue.title.removeprefix(TITLE).strip() if issue.title.startswith(TITLE) else ""
    match = FIELD_RE.search(issue.body.replace("\r\n", "\n"))
    value = match["value"].strip() if match else ""
    field_cell = "" if value == NO_RESPONSE else value
    if title and field_cell and title != field_cell:
        return None, f"the title names {title} but the Cell field names {field_cell}"
    cell = field_cell or title
    if not cell:
        return None, "it names no cell; put the cell id in the title, after 'Claim: '"
    if ids.CELL_RE.fullmatch(cell) is None:
        return None, f"'{cell}' is not a cell id, such as JP:labor.minimum-wage"
    return cell, None


def on_lease(pull: PullRequest, lease: Lease) -> bool:
    """Say whether a pull request is the holder's, on the lease's folder."""
    return pull.author.lower() == lease.holder.lower() and any(
        path.startswith(lease.folder) for path in pull.files
    )


def last_activity(lease: Lease, pulls: Iterable[PullRequest], now: datetime) -> datetime:
    """Return the holder's latest activity on a lease: on it, or on a pull request."""
    times = [lease.made_at, *lease.comments]
    for pull in pulls:
        if on_lease(pull, lease):
            times.append(pull.created_at)
            if pull.head_date is not None:
                times.append(min(pull.head_date, now))
    return max(times)


def pull_holds(lease: Lease, pulls: Iterable[PullRequest]) -> list[Hold]:
    """Return how the holder's pull requests on the lease's folder hold it, or held it.

    One holds it while it is open, not a draft, and none of its required checks has
    failed: a check still running, or not yet run, ends no hold. So a pull request
    whose checks wait for a maintainer to start them holds it too.
    """
    holds: list[Hold] = []
    for pull in pulls:
        if not on_lease(pull, lease):
            continue
        what = f"pull request #{pull.number}"
        failed = [check for check in pull.checks if check.failed and check.name in REQUIRED_CHECKS]
        if not (pull.draft or failed):
            holds.append(Hold())
        times = [check.completed_at for check in failed if check.completed_at is not None]
        if times:
            holds.append(Hold(max(times), f"a required check of {what} failed"))
        if pull.draft and pull.drafted_at is not None:
            holds.append(Hold(pull.drafted_at, f"{what} went back to draft"))
    return holds


def lapse(
    lease: Lease, pulls: Sequence[PullRequest], now: datetime, holds: Iterable[Hold] = ()
) -> str | None:
    """Say why a lease has lapsed, or return None while it stands.

    It lapses after 7 days without activity, and after 21 days in all, but not while
    something holds it, however long that lasts: the holder's pull request
    (`pull_holds`), or one of `holds`. Once the last hold that came after the lease was
    made has ended, the 7 days count from that day at the earliest, and the 21 days end
    no sooner than 7 days after it.
    """
    every = [*pull_holds(lease, pulls), *holds]
    if any(hold.ended_at is None for hold in every):
        return None
    made = f"{lease.made} on {day(lease.made_at)}"
    latest = last_activity(lease, pulls, now)
    idle = f"there has been no activity on it or on a pull request since {day(latest)}"
    ends = [
        (min(hold.ended_at, now), hold.ended_by)
        for hold in every
        if hold.ended_at is not None and hold.ended_at > lease.made_at
    ]
    if ends:
        ended_at, ended_by = max(ends, key=lambda end: end[0])
        if ended_at + LEASE > lease.made_at + LONGEST:
            if now - ended_at < LEASE:
                return None
            return (
                f"{made}, more than 21 days ago, and 7 days have passed since {ended_by} on "
                f"{day(ended_at)}"
            )
        if ended_at >= latest:
            latest = ended_at
            idle = (
                f"{ended_by} on {day(ended_at)}, and there has been no activity on it or on a "
                "pull request since"
            )
    if now - lease.made_at >= LONGEST:
        return f"{made}, and 21 days is the longest {lease.what} can be held"
    return None if now - latest < LEASE else idle


def lease_of(issue: Issue, grant: Grant) -> Lease:
    """Return what a granted claim holds: the cell's folder, for the claimant."""
    claimant = issue.author.lower()
    return Lease(
        holder=issue.author,
        folder=f"{ids.cell_folder(grant.cell)}/",
        made_at=grant.granted_at,
        comments=tuple(c.created_at for c in issue.comments if c.author.lower() == claimant),
        made="it was granted",
        what="a claim",
    )


def lease_action(
    issue: Issue, grant: Grant, world: World, pulls: Sequence[PullRequest], now: datetime
) -> Action | None:
    """Decide whether a granted claim is done or has lapsed; None when it stands."""
    if grant.cell in world.merged:
        return Action(
            issue.number,
            "done",
            f"{grant.cell} has merged, so this claim is done.",
            close=COMPLETED,
        )
    reason = lapse(lease_of(issue, grant), pulls, now)
    if reason is None:
        return None
    return Action(
        issue.number,
        "expire",
        f"This claim has lapsed: {reason}. {grant.cell} is open again, and anyone may "
        "claim it, you included.",
        add=(EXPIRED,),
        remove=(GRANTED,),
        close=NOT_PLANNED,
    )


def earlier_claims(repository: str, cell: str) -> str:
    """Return the address of a search for every claim on a cell, with what became of it."""
    query = urllib.parse.quote(f'is:issue in:title "{TITLE}{cell}"')
    return f"https://github.com/{repository}/issues?q={query}"


def grant_message(repository: str, cell: str, now: datetime) -> str:
    """Return the comment that grants a claim, with its marker."""
    return (
        f"Granted: you hold {cell}. The claim lapses after 7 days without activity here "
        f"or on your pull request for the cell, and on {day(now + LONGEST)} at the latest. "
        "It does not lapse while your pull request for the cell is open, not a draft and "
        "none of its required checks has failed; once that ends, you have at least 7 more "
        f"days. If you cannot finish, release it with `tools/owl release {cell} --reason "
        '"..."`, so that the next person knows why. Earlier claims on this cell, and '
        f"why they ended, are [in this search]({earlier_claims(repository, cell)}).\n\n"
        f"{marker(Grant(cell, now))}"
    )


def opening_hint(repository: str) -> str:
    """Return the hint of a refusal on a cell whose place must be opened first."""
    link = f"https://github.com/{repository}/blob/main/{OPENING}"
    return f"[{OPENING}]({link}) says how a place is opened. {NEXT_HINT}"


def refusal(issue: Issue, reason: str, *, hint: str = NEXT_HINT) -> Action:
    """Return the action that refuses a claim."""
    return Action(
        issue.number,
        "refuse",
        f"Refused: {reason}. {hint}",
        add=tuple(label for label in (CLAIM, REFUSED) if label not in issue.labels),
        close=NOT_PLANNED,
    )


def uninvited(issue: Issue) -> Action:
    """Return the action that refuses a claim from an account that is not invited."""
    return refusal(
        issue,
        f"in the closed beta, cells can be claimed only by invited accounts, and @{issue.author} "
        "is not one",
        hint="Claims open to every account later.",
    )


def decide_pending(  # noqa: PLR0913  (each is one input of the decision)
    repository: str,
    pending: Sequence[Issue],
    *,
    holdings: Holdings,
    world: World,
    records: Callable[[str], Record],
    now: datetime,
    invited: frozenset[int] | None = None,
) -> list[Action]:
    """Grant or refuse each pending claim, oldest first; the earliest claim wins.

    `invited` holds the numeric ids of the accounts that may claim, while claims are
    open to invited accounts only; None opens them to every account.
    """
    actions: list[Action] = []
    for issue in sorted(pending, key=lambda item: (item.created_at, item.number)):
        if invited is not None and (issue.author_id <= 0 or issue.author_id not in invited):
            actions.append(uninvited(issue))
            continue
        cell, problem = requested_cell(issue)
        if cell is None:
            actions.append(refusal(issue, problem or "it names no cell"))
            continue
        problem = world.refusal(cell)
        if problem is not None:
            hint = opening_hint(repository) if world.must_open(cell) else NEXT_HINT
            actions.append(refusal(issue, problem, hint=hint))
            continue
        holder = holdings.cells.get(cell)
        if holder is not None:
            actions.append(refusal(issue, f"#{holder}, an earlier claim, holds {cell}"))
            continue
        held = holdings.accounts[issue.author.lower()]
        if held >= NEW_ACCOUNT_LIMIT and held >= limit(records(issue.author)):
            actions.append(
                refusal(
                    issue,
                    f"@{issue.author} holds {held} claims, the most an account may hold "
                    f"until it has {PROVEN_CELLS} merged cells and {PROVEN_CROSS_READS} "
                    f"merged cross-read; it may then hold {PROVEN_LIMIT}"
                    if held < PROVEN_LIMIT
                    else f"@{issue.author} holds {held} claims, the most an account may hold",
                )
            )
            continue
        holdings.hold(cell, issue.number, issue.author)
        actions.append(
            Action(
                issue.number,
                "grant",
                grant_message(repository, cell, now),
                add=tuple(label for label in (CLAIM, GRANTED) if label not in issue.labels),
            )
        )
    return actions


def failing_since(pull: PullRequest) -> datetime | None:
    """Return when the checks of a pull request's head commit first failed, if they did."""
    times = [check.completed_at for check in pull.checks if check.failed and check.completed_at]
    return min(times) if times else None


def decide_failing(pulls: Sequence[PullRequest], now: datetime) -> list[Action]:
    """Close each pull request whose checks have failed for 7 days.

    A bot's pull request is left alone: closing one of Dependabot's tells it to skip
    that version.
    """
    actions: list[Action] = []
    for pull in sorted(pulls, key=lambda item: item.number):
        since = failing_since(pull)
        if pull.bot or since is None or now - since < FAILING_FOR:
            continue
        actions.append(
            Action(
                pull.number,
                "close failing",
                f"Closed: the checks of this pull request have failed since {day(since)}, "
                "for 7 days or more. Fix them and reopen it, or open a new one.",
                add=(FAILING,),
                close=COMPLETED,
                pull_request=True,
            )
        )
    return actions


def plan(  # noqa: PLR0913  (each is one input of the decision)
    repository: str,
    issues: Sequence[Issue],
    pulls: Sequence[PullRequest],
    *,
    world: World,
    records: Callable[[str], Record],
    bots: Iterable[str],
    now: datetime,
    invited: frozenset[int] | None = None,
) -> list[Action]:
    """Decide everything that waits: lapsed and released claims, pending claims, failing pulls.

    `issues` holds the open claims and the closed claims that still carry the
    granted label; any other issue is passed over. `invited` is as `decide_pending`
    takes it.
    """
    trusted = tuple(bots)
    actions: list[Action] = []
    holdings = Holdings()
    pending: list[Issue] = []
    for issue in sorted(issues, key=lambda item: item.number):
        if not issue.is_claim:
            continue
        outcome = issue.outcome
        grant = grant_of(issue, trusted) if outcome == GRANTED else None
        if not issue.is_open:
            if grant is not None and grant.cell not in world.merged:
                actions.append(Action(issue.number, "release", add=(RELEASED,), remove=(GRANTED,)))
            continue
        if outcome is None:
            pending.append(issue)
        elif outcome == GRANTED:
            if grant is None:
                continue
            action = lease_action(issue, grant, world, pulls, now)
            if action is None:
                holdings.hold(grant.cell, issue.number, issue.author)
            else:
                actions.append(action)
        else:
            actions.append(
                Action(
                    issue.number,
                    "close decided",
                    f"This claim was decided already ({outcome}). To claim the cell, "
                    "open a new claim.",
                    close=NOT_PLANNED,
                )
            )
    actions.extend(
        decide_pending(
            repository,
            pending,
            holdings=holdings,
            world=world,
            records=records,
            now=now,
            invited=invited,
        )
    )
    actions.extend(decide_failing(pulls, now))
    return actions
