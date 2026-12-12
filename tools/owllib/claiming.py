"""owl next, claim, release and status: claims, from the contributor's side.

`owl next` lists the cells that can be claimed, from the checkout and the open
claims. `owl claim` opens a claim issue in the form the claim form writes, with the
form's two commitments ticked in the account owner's name, and the claim workflow
grants or refuses it. `owl release` gives a claim up with the reason, which stays
on the issue for the next person. `owl status` shows the account's claims and pull
requests.
"""

from __future__ import annotations

from collections.abc import Callable, Sequence
from datetime import datetime
from pathlib import Path
from typing import Any

from owllib import claims, world
from owllib.claimjob import BOTS, is_claim_data, issue_from, pull_from
from owllib.claims import Issue
from owllib.github import GitHub, GitHubError

Write = Callable[[str], None]
FAILED = 1
COMMITMENTS = (
    "I will sign off every commit, and I will read the pull request myself before I mark "
    "it ready for review.",
    "If I cannot finish, I will release the claim and say why.",
)


def open_claims(github: GitHub) -> list[Issue]:
    """Return the open claims, without their comments."""
    return [issue_from(item) for item in github.issues("open") if is_claim_data(item)]


def claimed(issues: Sequence[Issue]) -> dict[str, int]:
    """Return each cell that an open claim asks for or holds, with the earliest claim."""
    cells: dict[str, int] = {}
    for issue in sorted(issues, key=lambda item: (item.created_at, item.number)):
        cell, _ = claims.requested_cell(issue)
        if cell is not None and issue.outcome in (None, claims.GRANTED):
            cells.setdefault(cell, issue.number)
    return cells


def claim_body(cell: str, notes: str) -> str:
    """Return the body of a claim, as the claim form writes it."""
    ticked = "\n".join(f"- [X] {commitment}" for commitment in COMMITMENTS)
    return (
        f"### Cell\n\n{cell}\n\n### Notes\n\n{notes.strip() or claims.NO_RESPONSE}\n\n"
        f"### Before you claim\n\n{ticked}\n"
    )


def next_cells(  # noqa: PLR0913  (each is one input of the command)
    root: Path,
    github: GitHub,
    *,
    jurisdiction: str | None,
    topic: str | None,
    limit: int,
    write: Write = print,
) -> int:
    """List the cells that can be claimed, a place's own first, then in id order."""
    current = world.read(root)
    if jurisdiction is not None and jurisdiction not in current.jurisdictions:
        write(f"owl next: {jurisdiction} is not in the registry")
        return FAILED
    if topic is not None and topic not in current.topics:
        write(f"owl next: {topic} is not a topic defined in OWL/Topics/")
        return FAILED
    if not current.topics:
        write("No topic is defined in OWL/Topics/ yet, so there is no cell to claim.")
        return 0
    unopened = current.unopened_places(jurisdiction)
    if jurisdiction in unopened:
        write(
            f"{jurisdiction} has no source guide yet, so nobody can write its cells and none can "
            f"be claimed: it must be opened first, as {world.OPENING} says."
        )
    others = len([place for place in unopened if place != jurisdiction])
    if others:
        one = others == 1
        noun = "place" if one else "places"
        where = f"registered {noun}" if jurisdiction is None else f"{noun} below {jurisdiction}"
        write(
            f"{others} {where} with law of {'its' if one else 'their'} own "
            f"{'has' if one else 'have'} no source guide yet; {'it' if one else 'each'} must be "
            f"opened first, as {world.OPENING} says."
        )
    try:
        taken = claimed(open_claims(github))
    except GitHubError as error:
        write(f"note: cells with a claim are listed too, as GitHub could not be read: {error}")
        taken = {}
    cells = [cell for cell in current.open_cells(jurisdiction, topic) if cell not in taken]
    for cell in cells[:limit]:
        write(cell)
    shown = min(limit, len(cells))
    rest = f"; add --limit {len(cells)} to list them all" if shown < len(cells) else ""
    write(f"{shown} of {len(cells)} cells that can be claimed{rest}")
    return 0


def claim(root: Path, github: GitHub, cell: str, notes: str, write: Write = print) -> int:
    """Open a claim on a cell, after the checks that can be made here."""
    current = world.read(root)
    problem = current.refusal(cell)
    if problem is not None:
        opening = f", as {world.OPENING} says" if current.must_open(cell) else ""
        write(f"owl claim: {problem}{opening}")
        return FAILED
    holder = claimed(open_claims(github)).get(cell)
    if holder is not None:
        write(f"owl claim: #{holder} already claims {cell}, and the earliest claim wins")
        return FAILED
    write("Claiming in your name, with the claim form's commitments:")
    for commitment in COMMITMENTS:
        write(f"  - {commitment}")
    issue = github.create_issue(f"{claims.TITLE}{cell}", claim_body(cell, notes))
    write(str(issue["html_url"]))
    write("The claim workflow grants or refuses the claim; `tools/owl status` shows which.")
    return 0


def release(github: GitHub, cell: str, reason: str, write: Write = print) -> int:
    """Give up the account's claim on a cell, with the reason."""
    if not reason.strip():
        write("owl release: say why, with --reason, for the next person")
        return FAILED
    login = github.login().lower()
    mine = [
        issue
        for issue in open_claims(github)
        if issue.author.lower() == login and claims.requested_cell(issue)[0] == cell
    ]
    if not mine:
        write(f"owl release: you have no open claim on {cell}")
        return FAILED
    for issue in mine:
        github.comment(issue.number, f"Released: {reason.strip()}")
        github.close_issue(issue.number, claims.NOT_PLANNED)
        write(f"Released #{issue.number}. {cell} is open again once the claim workflow runs.")
    return 0


def pull_status(data: dict[str, Any], now: datetime) -> str:
    """Describe one of the account's pull requests in a line."""
    pull = pull_from(data)
    since = claims.failing_since(pull)
    if since is not None:
        checks = f"checks failing since {claims.day(since)}"
        closes = since + claims.FAILING_FOR
        checks += f", closed on {claims.day(closes)} unless fixed" if closes > now else ""
    elif any(check.completed_at is None for check in pull.checks):
        checks = "checks running"
    else:
        checks = "checks passing" if pull.checks else "no checks yet"
    draft = "draft, " if data.get("isDraft") else ""
    return f"#{pull.number} {data.get('title', '')}: {draft}{checks}"


def status(github: GitHub, now: datetime, write: Write = print) -> int:
    """Show the account's open claims and pull requests."""
    login = github.login()
    mine = [issue for issue in open_claims(github) if issue.author.lower() == login.lower()]
    write(f"Claims of @{login}:" if mine else f"@{login} holds no open claim.")
    for issue in mine:
        cell = claims.requested_cell(issue)[0] or issue.title
        if issue.outcome == claims.GRANTED:
            full = issue_from(
                github.get(github.path("issues", issue.number)), github.comments(issue.number)
            )
            grant = claims.grant_of(full, BOTS)
            granted = f"granted on {claims.day(grant.granted_at)}" if grant else "granted"
            last = (
                f", lapses on {claims.day(grant.granted_at + claims.LONGEST)} at the latest"
                if grant
                else ""
            )
            write(
                f"  #{issue.number} {cell}: {granted}{last}, or after 7 days without activity, "
                "unless your pull request for it is ready for review with its required checks "
                "passed"
            )
        else:
            write(f"  #{issue.number} {cell}: waiting for the claim workflow")
    pulls = github.open_pulls(author=login)
    write(f"Open pull requests of @{login}:" if pulls else f"@{login} has no open pull request.")
    for data in pulls:
        write(f"  {pull_status(data, now)}")
    return 0
