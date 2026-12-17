"""owl review-next: asking for a cell to review, from the reader's side.

It opens a review request in the form the review form writes, with the form's
commitments ticked in the account owner's name and the maintainers' fields left
empty. The review workflow assigns the cell, or says why it cannot, in a comment on
the request. The reader does not choose the cell.
"""

from __future__ import annotations

from collections.abc import Callable

from owllib import assignments, claims
from owllib.assignjob import is_request_data, request_from
from owllib.assignments import Request
from owllib.github import GitHub
from owllib.scaffold import DUAL_MODEL

Write = Callable[[str], None]
FAILED = 1
COMMITMENTS = (
    "I will list my provisions and write my cases from the law's text before I read the "
    "cell's encoding, cases or notes.",
    "I will sign off every commit, and I will read the pull request myself before I mark it "
    "ready for review.",
    "If I cannot finish, I will close this issue and say why.",
)


def request_body() -> str:
    """Return the body of a review request, as the review form writes it."""
    ticked = "\n".join(f"- [X] {commitment}" for commitment in COMMITMENTS)
    empty = "".join(f"### {label}\n\n{claims.NO_RESPONSE}\n\n" for label in assignments.FIELDS)
    return f"### Before you ask\n\n{ticked}\n\n{empty}".rstrip("\n") + "\n"


def own_dual_model(request: Request, login: str) -> bool:
    """Say whether a request asks for a dual-model reading by its own author.

    Only a maintainer's request may fill in the form's fields, so an assigned request
    that names that kind and no other reader is a maintainer's own dual-model reading,
    which the review workflow does not count among the account's open assignments.
    """
    hand, problem = assignments.hand_fields(request)
    if hand is None or problem is not None:
        return False
    return hand.kind == DUAL_MODEL and hand.reader.lower() == login.lower()


def review_next(github: GitHub, write: Write = print) -> int:
    """Ask for a cell to review, unless a request of the account's waits or it holds 2.

    An account holds at most 2 open assignments at a time, leaving out a maintainer's
    own dual-model readings, and asks again only once its request is decided.
    """
    login = github.login()
    mine = [
        request_from(item)
        for item in github.issues("open")
        if is_request_data(item)
        and str((item.get("user") or {}).get("login") or "").lower() == login.lower()
    ]
    waiting = [request for request in mine if request.outcome is None]
    if waiting:
        write(
            f"owl review-next: #{waiting[0].number}, your review request, is open and waiting; "
            "ask again once the review workflow has decided it"
        )
        return FAILED
    held = sorted(
        request.number
        for request in mine
        if request.outcome == assignments.ASSIGNED and not own_dual_model(request, login)
    )
    if len(held) >= assignments.HELD_AT_ONCE:
        listed = " and ".join(f"#{number}" for number in held)
        write(
            f"owl review-next: you hold {listed}, open assignments, and an account holds at "
            f"most {assignments.HELD_AT_ONCE} at a time"
        )
        return FAILED
    write("Asking in your name, with the review form's commitments:")
    for commitment in COMMITMENTS:
        write(f"  - {commitment}")
    issue = github.create_issue(assignments.TITLE, request_body())
    number = issue["number"]
    write(str(issue["html_url"]))
    write(
        "The review workflow assigns a cell in a comment there, or says why it cannot. Then "
        f'run `tools/owl review <cell id> --assignment {number} --model "<agent and model>"`.'
    )
    return 0
