"""The sign-off check: every commit carries its author's sign-off.

Each commit of the change has a Signed-off-by line in the form the commit-message
lint accepts, and one of its sign-offs names the commit's author by email: the
owner of the account that submits the work signs off, and answers for it. A merge
commit is refused; the branch is rebased instead.
"""

from __future__ import annotations

import re

from owllib.checks.base import Context, Outcome, counted, outcome

NAME = "signoff"
# The commit-message lint's SIGN_OFF, with the name and the email captured.
SIGN_OFF_RE = re.compile(r"^Signed-off-by: (?P<name>\S.*) <(?P<email>[^<>@\s]+@[^<>@\s]+)>$")


def sign_offs(message: str) -> list[str]:
    """Return the email of every sign-off in a commit message, as written."""
    return [match["email"] for line in message.splitlines() if (match := SIGN_OFF_RE.match(line))]


def check(context: Context) -> Outcome:
    """Check every commit of the change for its author's sign-off."""
    problems: list[str] = []
    for commit in context.commits:
        short = commit.sha[:12]
        if len(commit.parents) > 1:
            problems.append(f"{short}: a merge commit; rebase the branch instead")
            continue
        emails = sign_offs(commit.message)
        if not emails:
            problems.append(f"{short}: no Signed-off-by line; commit with 'git commit -s'")
        elif commit.author_email.lower() not in {email.lower() for email in emails}:
            problems.append(
                f"{short}: signed off by {', '.join(emails)}, but authored by "
                f"{commit.author_email}; the author signs off"
            )
    count = len(context.commits)
    notes = (
        [f"{counted(count, 'commit', 'commits')}, each signed off by its author"]
        if count
        else ["no commits"]
    )
    return outcome(NAME, problems, [] if problems else notes)
