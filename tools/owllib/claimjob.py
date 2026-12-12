"""The claim job, which the claim workflow runs from a checkout of main.

It reads the claims and the open pull requests from GitHub, decides with
owllib.claims, and applies what comes back. The workflow lets one run go at a time,
and each run decides everything that waits, so a run that GitHub drops from its
queue loses nothing: the next run, or the daily one, does its work.

The job comments before it labels: if a run stops between the two, the claim still
waits, and the next run decides it again.
"""

from __future__ import annotations

import json
from collections.abc import Callable, Iterable, Mapping, Sequence
from dataclasses import replace
from datetime import datetime, timedelta
from pathlib import Path
from typing import Any

from owllib import claims, ids, world
from owllib.claims import Check, Comment, Issue, PullRequest, Record
from owllib.github import GitHub

BOTS = ("github-actions[bot]",)
RECENT = timedelta(days=7)
FAILED_CONCLUSIONS = frozenset({"FAILURE", "TIMED_OUT", "STARTUP_FAILURE"})
FAILED_STATES = frozenset({"FAILURE", "ERROR"})
PASSED_CONCLUSIONS = frozenset({"SUCCESS", "NEUTRAL", "SKIPPED"})
"""The conclusions that branch protection takes as a pass of a required check."""
RUNNING_STATES = frozenset({"PENDING", "EXPECTED"})
COMPLETED = "COMPLETED"


def is_bot(login: str, flagged: object = False) -> bool:
    """Say whether an account is a bot: flagged as one, or named as GitHub names them."""
    return bool(flagged) or login.endswith("[bot]") or login.startswith("app/")


def labels_of(data: Mapping[str, Any]) -> frozenset[str]:
    """Return the names of an issue's labels."""
    return frozenset(str(label["name"]) for label in data.get("labels") or [])


def comment_from(data: Mapping[str, Any]) -> Comment:
    """Read a comment as the REST API gives it."""
    user = data.get("user") or {}
    login = str(user.get("login") or "")
    return Comment(
        login,
        user.get("type") == "Bot",
        claims.parse_time(str(data["created_at"])),
        str(data.get("body") or ""),
    )


def account_id(user: Mapping[str, Any]) -> int:
    """Return an account's numeric id as the REST API gives it, or 0 where none is given."""
    number = user.get("id")
    return number if isinstance(number, int) and not isinstance(number, bool) and number > 0 else 0


def issue_from(data: Mapping[str, Any], comments: Iterable[Mapping[str, Any]] = ()) -> Issue:
    """Read an issue as the REST API gives it, with its comments."""
    user = data.get("user") or {}
    return Issue(
        number=int(data["number"]),
        title=str(data.get("title") or ""),
        body=str(data.get("body") or ""),
        author=str(user.get("login") or ""),
        created_at=claims.parse_time(str(data["created_at"])),
        is_open=data.get("state") == "open",
        labels=labels_of(data),
        comments=tuple(comment_from(comment) for comment in comments),
        author_id=account_id(user),
    )


def check_from(data: Mapping[str, Any]) -> Check:
    """Read one entry of a pull request's check rollup, as `gh pr list` gives it.

    A check run that has not completed has no time of completion, whatever date the
    rollup gives it.
    """
    if data.get("__typename") == "StatusContext":
        started, state = data.get("startedAt"), data.get("state")
        return Check(
            str(data.get("context") or ""),
            state in FAILED_STATES,
            claims.parse_time(str(started)) if started else None,
            passed=state == "SUCCESS",
            running=state in RUNNING_STATES,
        )
    completed, conclusion = data.get("completedAt"), data.get("conclusion")
    running = data.get("status", COMPLETED) != COMPLETED
    return Check(
        str(data.get("name") or ""),
        conclusion in FAILED_CONCLUSIONS,
        claims.parse_time(str(completed)) if completed and not running else None,
        passed=conclusion in PASSED_CONCLUSIONS,
        running=running,
    )


def pull_from(data: Mapping[str, Any]) -> PullRequest:
    """Read a pull request as `gh pr list` gives it, without the date of its head commit."""
    author = data.get("author") or {}
    login = str(author.get("login") or "")
    return PullRequest(
        number=int(data["number"]),
        author=login,
        bot=is_bot(login, author.get("is_bot")),
        created_at=claims.parse_time(str(data["createdAt"])),
        head_date=None,
        files=tuple(str(item["path"]) for item in data.get("files") or []),
        checks=tuple(check_from(item) for item in data.get("statusCheckRollup") or []),
        draft=bool(data.get("isDraft")),
    )


def dated(
    github: GitHub, items: Iterable[Mapping[str, Any]], holders: Mapping[str, Sequence[str]]
) -> list[PullRequest]:
    """Read open pull requests, with the date of the head commit where it dates activity.

    A pull request is activity on a lease when its author holds the lease and it changes
    a file in the lease's folder: `holders` maps each holder's login, in lower case, to
    those folders, each ending in a slash. The head commit of such a pull request is read
    alone, one call each, since `gh pr list` cannot ask for commits (owllib.github), and
    so is when it last went back to draft, where it is a draft.
    """
    pulls: list[PullRequest] = []
    for item in items:
        pull = pull_from(item)
        folders = tuple(holders.get(pull.author.lower(), ()))
        head = str(item.get("headRefOid") or "")
        if folders and any(path.startswith(folders) for path in pull.files):
            date = github.commit_date(head) if head else None
            pull = replace(pull, head_date=claims.parse_time(date) if date else None)
            if pull.draft:
                drafted = github.drafted_at(pull.number)
                pull = replace(pull, drafted_at=claims.parse_time(drafted) if drafted else None)
        pulls.append(pull)
    return pulls


def written(action: claims.Action) -> list[str]:
    """Return what an action writes, a line for each part.

    The comment comes on one line, then the labels it adds and takes off, then whether
    it closes the issue or the pull request.
    """
    lines = [f"  comment: {' '.join(action.comment.split())}"] if action.comment else []
    labels = [f"adds {json.dumps(name)}" for name in action.add]
    labels += [f"removes {json.dumps(name)}" for name in action.remove]
    if labels:
        lines.append(f"  labels: {', '.join(labels)}")
    if action.close is not None:
        closed = "" if action.pull_request else f", as {action.close.replace('_', ' ')}"
        lines.append(f"  closes it{closed}")
    return lines


def is_claim_data(data: Mapping[str, Any]) -> bool:
    """Say whether an issue, as the REST API gives it, is a claim."""
    return str(data.get("title") or "").startswith(claims.TITLE) or claims.CLAIM in labels_of(data)


def gather(
    github: GitHub, now: datetime, bots: Sequence[str]
) -> tuple[list[Issue], list[PullRequest]]:
    """Read the open claims, the claims closed lately while granted, and the open pulls.

    Comments are read only for granted claims, where the grant and the claimant's
    activity are, and a head commit only for a claimant's pull request on the cell.
    """
    found = [item for item in github.issues("open") if is_claim_data(item)]
    found += github.issues("closed", [claims.GRANTED], since=claims.stamp(now - RECENT))
    issues = [
        issue_from(
            item,
            github.comments(int(item["number"])) if claims.GRANTED in labels_of(item) else (),
        )
        for item in found
    ]
    holders: dict[str, list[str]] = {}
    for issue in issues:
        held = issue.is_open and issue.outcome == claims.GRANTED
        grant = claims.grant_of(issue, bots) if held else None
        if grant is not None:
            folder = f"{ids.cell_folder(grant.cell)}/"
            holders.setdefault(issue.author.lower(), []).append(folder)
    return issues, dated(github, github.open_pulls(), holders)


def records(github: GitHub) -> Callable[[str], Record]:
    """Return a lookup of an account's record: its merged cells and merged cross-reads.

    Both are counted from merged pull requests by their kind label, which the
    verdict stage applies.
    """

    def record(author: str) -> Record:
        merged = f"repo:{github.repository} is:pr is:merged author:{author}"
        return Record(
            merged_cells=github.count(f'{merged} label:"kind: cell"'),
            cross_reads=github.count(f'{merged} label:"kind: review"'),
        )

    return record


def apply(github: GitHub, action: claims.Action) -> None:
    """Carry out one action: comment, then labels, then the close."""
    if action.comment:
        github.comment(action.number, action.comment)
    if action.add:
        github.add_labels(action.number, action.add)
    for label in action.remove:
        github.remove_label(action.number, label)
    if action.close is not None:
        if action.pull_request:
            github.close_pull(action.number)
        else:
            github.close_issue(action.number, action.close)


def run(  # noqa: PLR0913  (each is one input of the job)
    github: GitHub,
    root: Path,
    *,
    bots: Sequence[str],
    now: datetime,
    dry_run: bool,
    invited: frozenset[int] | None = None,
    write: Callable[[str], None] = print,
) -> int:
    """Run the claim job on a checkout of main and return its exit status.

    `invited` holds the numeric ids of the accounts that may claim, while claims are
    open to invited accounts only; None opens them to every account.

    Raises:
        world.WorldError: main's registry or cells cannot be read.
        GitHubError: a call to GitHub failed; what was applied before it stays.
    """
    current = world.read(root)
    issues, pulls = gather(github, now, bots)
    actions = claims.plan(
        github.repository,
        issues,
        pulls,
        world=current,
        records=records(github),
        bots=bots,
        now=now,
        invited=invited,
    )
    for action in actions:
        kind = "pull request" if action.pull_request else "issue"
        write(f"{'would ' if dry_run else ''}{action.what}: {kind} #{action.number}")
        for line in written(action):
            write(line)
        if not dry_run:
            apply(github, action)
    write(f"{len(actions)} actions" if actions else "nothing waits")
    return 0
