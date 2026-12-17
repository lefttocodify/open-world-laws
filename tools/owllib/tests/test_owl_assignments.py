"""Tests for the review workflow's decisions: who is assigned which cell, and when it ends."""

from __future__ import annotations

import json
import sys
import unittest
from collections.abc import Iterable, Mapping
from datetime import datetime, timedelta
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import assignments, claims
from owllib.assignments import (
    ASSIGNED,
    EXPIRED,
    REFUSED,
    RELEASED,
    REQUEST,
    Account,
    Assignment,
    Cell,
    Comment,
    Dispute,
    Lookups,
    MergedCell,
    Request,
    Revision,
    Standing,
)
from owllib.claims import Action, Check, PullRequest

NOW = claims.parse_time("2026-12-10T12:00:00Z")
JOB = Account("github-actions[bot]", 41898282)
ANA = Account("ana", 101)
BEN = Account("ben", 102)
CLEO = Account("cleo", 103)
KEEPER = Account("keeper", 1)
JP = "JP:labor.minimum-wage"
FR = "FR:labor.minimum-wage"
ES = "ES:labor.minimum-wage"
ZZ = "ZZ:labor.minimum-wage"
AUTHORS = {JP: BEN, FR: BEN, ES: ANA, ZZ: KEEPER}
FOLDER = "OWL/World/JP/Cells/LaborMinimumWage/reviews/1"


def ago(days: float) -> datetime:
    """Return the time some days before now."""
    return NOW - timedelta(days=days)


OLD = Standing(ago(400))
"""An account old enough for the rule that assigns every account that qualifies."""


def form(cell: str = "", reader: str = "", kind: str = "") -> str:
    """Return a request's body, as the form writes it."""
    fields = zip(assignments.FIELDS, (cell, reader, kind), strict=True)
    return "### Before you ask\n\n- [X] I will.\n\n" + "".join(
        f"### {label}\n\n{value or '_No response_'}\n\n" for label, value in fields
    )


def cells(
    reviews: Mapping[str, Mapping[str, str]] | None = None,
    revisions: Mapping[str, Revision] | None = None,
) -> list[Cell]:
    """Return four merged cells: Zedland's first, then Japan's, France's and Spain's."""
    added = {ZZ: 40, JP: 30, FR: 20, ES: 10}
    return [
        Cell(
            cell,
            ago(days),
            f"c{days}",
            (reviews or {}).get(cell, {}),
            (revisions or {}).get(cell),
        )
        for cell, days in added.items()
    ]


def revision(*writers: Account, read: bool = False, every: Iterable[Account] = ()) -> Revision:
    """Return a revision as the ledger records it, written by some accounts."""
    return Revision(2, writers, read, (*writers, *every))


def lookups(
    *,
    authors: Mapping[str, Account] = AUTHORS,
    standing: Mapping[str, Standing] | None = None,
    passed: Mapping[str, Iterable[str]] | None = None,
    accounts: Iterable[Account] = (ANA, BEN, CLEO, KEEPER),
) -> Lookups:
    """Return lookups that answer from what is given; every account is old by default."""
    known = {account.login: account for account in accounts}
    return Lookups(
        author=lambda cell: authors.get(cell.id),
        standing=lambda account: (standing or {}).get(account.login, OLD),
        passed_over=lambda account: frozenset((passed or {}).get(account.login, ())),
        account=lambda login: known.get(login.lower()),
    )


def request(  # noqa: PLR0913  (each is one field of the issue)
    number: int,
    author: Account = ANA,
    *,
    body: str | None = None,
    labels: Iterable[str] = (REQUEST,),
    is_open: bool = True,
    comments: Iterable[Comment] = (),
    created: datetime = NOW,
) -> Request:
    """Return a review request."""
    return Request(
        number,
        assignments.TITLE,
        form() if body is None else body,
        author,
        created,
        is_open,
        frozenset(labels),
        tuple(comments),
    )


def assigned(  # noqa: PLR0913  (each is one field of the assignment)
    number: int,
    cell: str = JP,
    reader: Account = ANA,
    *,
    at: datetime | None = None,
    kind: str = "cross-read",
    is_open: bool = True,
    comments: Iterable[Comment] = (),
) -> Request:
    """Return a request that the job assigned, with its marker."""
    when = at or ago(8)
    marker = assignments.marker(Assignment(cell, kind, reader, when))
    return request(
        number,
        reader,
        labels=(REQUEST, ASSIGNED),
        is_open=is_open,
        comments=(Comment(JOB, when, f"Assigned.\n\n{marker}"), *comments),
        created=when,
    )


def plan(  # noqa: PLR0913  (each is one input of the decision)
    requests: Iterable[Request],
    *,
    merged: Iterable[Cell] | None = None,
    invited: Iterable[int] = (),
    found: Lookups | None = None,
    pulls: Iterable[PullRequest] = (),
    disputes: Iterable[Dispute] = (),
    ledger: bool = False,
    maintainers: Iterable[str] = ("Keeper",),
) -> list[Action]:
    """Decide, as the job would."""
    return assignments.plan(
        tuple(requests),
        tuple(pulls),
        cells=tuple(cells() if merged is None else merged),
        maintainers=maintainers,
        invited=invited,
        lookups=found or lookups(),
        now=NOW,
        disputes=tuple(disputes),
        ledger=ledger,
    )


def marked(action: Action) -> Assignment | None:
    """Return the assignment that an action's comment records."""
    match = assignments.MARKER_RE.search(action.comment)
    return assignments.read_marker(match[1]) if match else None


def pull(  # noqa: PLR0913  (each is one field of the pull request)
    *,
    files: Iterable[str] = (f"{FOLDER}/review.toml",),
    author: str = "ana",
    created: datetime | None = None,
    head: datetime | None = None,
    draft: bool = False,
    failed_at: datetime | None = None,
    drafted_at: datetime | None = None,
) -> PullRequest:
    """Return pull request 5, on the review of assignment 1 unless told otherwise."""
    return PullRequest(
        5,
        author,
        False,
        created or ago(9),
        head,
        tuple(files),
        () if failed_at is None else (Check("build", True, failed_at),),
        draft=draft,
        drafted_at=drafted_at,
    )


class Assigning(unittest.TestCase):
    def test_the_oldest_cell_of_real_law_is_assigned(self) -> None:
        [action] = plan([request(1)])
        self.assertEqual(action.what, "assign")
        self.assertEqual(action.add, (ASSIGNED,))
        self.assertIsNone(action.close)
        self.assertEqual(marked(action), Assignment(JP, "cross-read", ANA, NOW))
        self.assertIn(f"tools/owl review {JP} --assignment 1 --model", action.comment)
        self.assertIn("close this issue and say why", action.comment)
        self.assertIn("on 2026-12-31 at the latest", action.comment)
        self.assertIn(f"while a dispute you opened on {JP} is open", action.comment)
        self.assertIn("open a dispute with the dispute form rather than amending", action.comment)

    def test_a_request_without_the_forms_label_gets_it(self) -> None:
        [action] = plan([request(1, labels=())])
        self.assertEqual(action.add, (REQUEST, ASSIGNED))

    def test_zedland_is_never_picked(self) -> None:
        [action] = plan([request(1)], merged=[cell for cell in cells() if cell.id == ZZ])
        self.assertEqual(action.what, "refuse")
        self.assertIn("no cell can be assigned to @ana now", action.comment)

    def test_a_cell_with_a_merged_cross_read_is_passed_over(self) -> None:
        [action] = plan([request(1)], merged=cells({JP: {"7": "cross-read"}}))
        self.assertEqual(marked(action).cell, FR)  # type: ignore[union-attr]

    def test_a_merged_dual_model_reading_does_not_count(self) -> None:
        [action] = plan([request(1)], merged=cells({JP: {"7": "dual-model"}}))
        self.assertEqual(marked(action).cell, JP)  # type: ignore[union-attr]

    def test_a_cell_the_reader_wrote_is_passed_over(self) -> None:
        [action] = plan([request(1, BEN)])
        self.assertEqual(marked(action).cell, ES)  # type: ignore[union-attr]

    def test_a_cell_whose_author_is_not_known_is_passed_over(self) -> None:
        found = lookups(authors={FR: BEN, ES: ANA, ZZ: KEEPER})
        [action] = plan([request(1)], found=found)
        self.assertEqual(marked(action).cell, FR)  # type: ignore[union-attr]

    def test_a_cell_assigned_to_the_reader_before_is_passed_over(self) -> None:
        [action] = plan([request(1)], found=lookups(passed={"ana": [JP]}))
        self.assertEqual(marked(action).cell, FR)  # type: ignore[union-attr]

    def test_two_requests_get_two_cells_oldest_first(self) -> None:
        later = request(1, ANA, created=ago(1))
        earlier = request(2, BEN, created=ago(2))
        first, second = plan([later, earlier])
        self.assertEqual((first.number, marked(first).cell), (2, ES))  # type: ignore[union-attr]
        self.assertEqual((second.number, marked(second).cell), (1, JP))  # type: ignore[union-attr]

    def test_an_open_assignment_holds_its_cell(self) -> None:
        [action] = plan([assigned(1, JP, BEN, at=ago(1)), request(2)])
        self.assertEqual(marked(action).cell, FR)  # type: ignore[union-attr]

    def test_an_account_holding_one_assignment_is_given_a_second(self) -> None:
        [action] = plan([assigned(1, JP, ANA, at=ago(1)), request(2)])
        self.assertEqual((action.number, action.what), (2, "assign"))
        self.assertEqual(marked(action).cell, FR)  # type: ignore[union-attr]

    def test_an_account_holds_two_assignments_at_most(self) -> None:
        held = [assigned(1, JP, ANA, at=ago(1)), assigned(3, FR, ANA, at=ago(1))]
        [action] = plan([*held, request(4)])
        self.assertEqual((action.number, action.what), (4, "refuse"))
        self.assertEqual(action.add, (REFUSED,))
        self.assertEqual(action.close, claims.NOT_PLANNED)
        self.assertIn(
            "@ana holds 2 open assignments, #1 and #3, and an account holds at most 2 at a time",
            action.comment,
        )

    def test_requests_of_one_account_are_decided_in_turn(self) -> None:
        first, second, third = plan([request(1), request(2), request(3)])
        self.assertEqual([first.what, second.what, third.what], ["assign", "assign", "refuse"])
        self.assertEqual(marked(second).cell, FR)  # type: ignore[union-attr]

    def test_none_is_left(self) -> None:
        reviewed = {cell: {"9": "cross-read"} for cell in (JP, FR, ES)}
        [action] = plan([request(1)], merged=cells(reviewed))
        self.assertIn("no cell can be assigned to @ana now", action.comment)


class Revisions(unittest.TestCase):
    """What the ledger says of a cell's revision: who wrote it, and whether it was read."""

    def test_a_revision_already_read_is_passed_over(self) -> None:
        merged = cells(revisions={JP: revision(BEN, read=True), FR: revision(BEN)})
        [action] = plan([request(1)], merged=merged, ledger=True)
        self.assertEqual(marked(action).cell, FR)  # type: ignore[union-attr]

    def test_a_new_revision_is_read_again(self) -> None:
        merged = cells({JP: {"7": "cross-read"}}, {JP: revision(BEN)})
        [action] = plan([request(1)], merged=merged, ledger=True)
        self.assertEqual(marked(action).cell, JP)  # type: ignore[union-attr]

    def test_the_writer_of_the_revision_does_not_read_it(self) -> None:
        merged = cells(revisions={JP: revision(ANA), FR: revision(BEN)})
        [action] = plan([request(1)], merged=merged, ledger=True)
        self.assertEqual(marked(action).cell, FR)  # type: ignore[union-attr]

    def test_the_cells_author_reads_a_revision_another_account_wrote(self) -> None:
        merged = cells(revisions={JP: revision(ANA, every=[BEN]), FR: revision(BEN)})
        [action] = plan([request(1, BEN)], merged=merged, ledger=True)
        self.assertEqual(marked(action).cell, JP)  # type: ignore[union-attr]

    def test_with_a_ledger_a_cell_it_does_not_hold_is_not_picked(self) -> None:
        merged = cells(revisions={FR: revision(BEN)})
        [action] = plan([request(1)], merged=merged, ledger=True)
        self.assertEqual(marked(action).cell, FR)  # type: ignore[union-attr]
        [refused] = plan([request(1)], merged=cells(), ledger=True)
        self.assertEqual(refused.what, "refuse")

    def test_by_hand_the_revisions_writers_count(self) -> None:
        merged = cells(revisions={ES: revision(BEN, read=True), FR: revision(ANA, every=[BEN])})
        for body, reason in (
            (form(ES, "cleo"), f"{ES} has a merged cross-read of the revision it stands at."),
            (form(FR, "ana"), f"@ana wrote the revision {FR} stands at"),
            (
                form(FR, "cleo", "dual-model"),
                f"made from the account of a writer of the cell, and {FR} was written by @ana, "
                "@ben",
            ),
        ):
            with self.subTest(reason=reason):
                [action] = plan([request(1, KEEPER, body=body)], merged=merged, ledger=True)
                self.assertIn(reason, action.comment)
        [action] = plan(
            [request(1, KEEPER, body=form(FR, "ben", "dual-model"))], merged=merged, ledger=True
        )
        self.assertEqual(marked(action), Assignment(FR, "dual-model", BEN, NOW))


class OpenRule(unittest.TestCase):
    """While OWL_INVITED lists no account: any account at least 60 days old, or a Reviewer."""

    def decide(self, standing: Standing) -> Action:
        [action] = plan([request(1)], found=lookups(standing={"ana": standing}))
        return action

    def test_an_account_60_days_old_is_assigned(self) -> None:
        self.assertEqual(marked(self.decide(Standing(ago(60)))).cell, JP)  # type: ignore[union-attr]

    def test_a_younger_account_is_told_its_age(self) -> None:
        action = self.decide(Standing(ago(59)))
        self.assertEqual((action.what, action.close), ("refuse", claims.NOT_PLANNED))
        self.assertIn(
            "@ana's account is 59 days old, and the review workflow assigns a cross-read to an "
            "account at least 60 days old, or to one that holds the Reviewer role in "
            "GOVERNANCE.md",
            action.comment,
        )

    def test_an_account_whose_age_is_not_known(self) -> None:
        action = self.decide(Standing(None))
        self.assertIn("the age of @ana's account could not be read", action.comment)

    def test_two_cross_reads_that_stand_earn_the_role(self) -> None:
        self.assertEqual(self.decide(Standing(ago(5), standing_reviews=2)).what, "assign")
        self.assertEqual(self.decide(Standing(ago(5), standing_reviews=1)).what, "refuse")

    def test_the_conditions_on_the_cell_hold_for_a_reviewer(self) -> None:
        found = lookups(standing={"ben": Standing(ago(5), standing_reviews=2)})
        [action] = plan([request(1, BEN)], found=found)
        self.assertEqual(marked(action).cell, ES)  # type: ignore[union-attr]


class Invited(unittest.TestCase):
    """While OWL_INVITED lists accounts: only they, and accounts that hold the role."""

    def refusal(self, standing: Standing) -> str:
        found = lookups(standing={"ana": standing})
        [action] = plan([request(1)], invited=(KEEPER.id,), found=found)
        self.assertEqual(action.what, "refuse")
        self.assertIn(
            "While the repository variable OWL_INVITED lists accounts, the review workflow "
            "assigns only those accounts and Reviewers",
            action.comment,
        )
        return action.comment

    def test_an_old_account_that_is_not_invited(self) -> None:
        self.assertIn("the account has 0 merged cells, on 0 days", self.refusal(OLD))

    def test_a_young_account(self) -> None:
        comment = self.refusal(Standing(ago(59)))
        self.assertIn("at least 60 days old, and this one is 59 days old", comment)

    def test_an_account_whose_age_is_not_known(self) -> None:
        self.assertIn("the age of the account could not be read", self.refusal(Standing(None)))

    def test_too_few_cells(self) -> None:
        comment = self.refusal(Standing(ago(90), (MergedCell(ago(5)),)))
        self.assertIn("the account has 1 merged cell, on 1 day", comment)

    def test_two_cells_on_one_day(self) -> None:
        comment = self.refusal(Standing(ago(90), (MergedCell(ago(5)), MergedCell(ago(5)))))
        self.assertIn("has 2 merged cells, on 1 day", comment)

    def test_whether_a_cell_is_partial_is_not_known_yet(self) -> None:
        comment = self.refusal(Standing(ago(90), (MergedCell(ago(5)), MergedCell(ago(9)))))
        self.assertIn("which cells the export marks partial, so none counts yet", comment)

    def test_partial_cells_do_not_count(self) -> None:
        merged = (MergedCell(ago(5), partial=True), MergedCell(ago(9), partial=False))
        self.assertIn("and the account has 1", self.refusal(Standing(ago(90), merged)))

    def test_the_role_once_the_export_says(self) -> None:
        merged = (MergedCell(ago(5), partial=False), MergedCell(ago(9), partial=False))
        found = lookups(standing={"ana": Standing(ago(90), merged)})
        [action] = plan([request(1)], invited=(KEEPER.id,), found=found)
        self.assertEqual(action.what, "assign")

    def test_two_reviews_that_stand_once_the_ledger_says(self) -> None:
        found = lookups(standing={"ana": Standing(ago(5), standing_reviews=2)})
        [action] = plan([request(1)], invited=(KEEPER.id,), found=found)
        self.assertEqual(action.what, "assign")

    def test_an_invited_account_is_not_looked_up(self) -> None:
        def standing(account: Account) -> Standing:
            raise AssertionError(f"looked up {account.login}")

        found = lookups()
        found = Lookups(found.author, standing, found.passed_over, found.account)
        [action] = plan([request(1)], invited=(ANA.id,), found=found)
        self.assertEqual(action.what, "assign")

    def test_the_numbers_are_governances(self) -> None:
        self.assertEqual(assignments.REVIEWER_CELLS, 2)
        self.assertEqual(assignments.REVIEWER_DAYS, 2)
        self.assertEqual(assignments.REVIEWER_AGE, timedelta(days=60))
        self.assertEqual(assignments.EARNED_REVIEWS, 2)
        self.assertEqual(assignments.HELD_AT_ONCE, 2)


class ByHand(unittest.TestCase):
    def by_keeper(self, cell: str = ZZ, reader: str = "", kind: str = "") -> Action:
        [action] = plan([request(1, KEEPER, body=form(cell, reader, kind))])
        return action

    def test_a_maintainer_assigns_a_cell_of_zedland(self) -> None:
        action = self.by_keeper(ZZ, "@ben")
        self.assertEqual(marked(action), Assignment(ZZ, "cross-read", BEN, NOW))
        self.assertIn("Assigned by @keeper: @ben cross-reads", action.comment)
        self.assertIn("say why here, and @keeper closes this issue", action.comment)

    def test_a_dual_model_reading_is_the_authors(self) -> None:
        action = self.by_keeper(ZZ, kind="dual-model")
        self.assertEqual(marked(action), Assignment(ZZ, "dual-model", KEEPER, NOW))
        self.assertIn("--dual-model`", action.comment)
        self.assertIn("with a second model, preferably of another family than", action.comment)
        self.assertIn("a session that has not seen the cell's encoding", action.comment)
        self.assertNotIn("open a dispute", action.comment)
        refused = self.by_keeper(ZZ, "ben", "dual-model")
        self.assertIn(
            "a dual-model reading is made from the account of a writer of the cell, and "
            "ZZ:labor.minimum-wage was written by @keeper",
            refused.comment,
        )

    def test_a_cross_read_is_not_the_authors(self) -> None:
        self.assertIn(
            "@keeper wrote the revision ZZ:labor.minimum-wage stands at",
            self.by_keeper(ZZ).comment,
        )

    def test_what_a_maintainer_names_is_checked(self) -> None:
        for fields, reason in (
            (("", "ben", ""), "names the cell too"),
            (("ZZ", "", ""), "'ZZ' is not a cell id"),
            ((ZZ, "no body", ""), "'no body' is not a GitHub login"),
            ((ZZ, "", "glance"), "the kind is 'glance'"),
            ((ZZ, "dora", ""), "no GitHub account has the login dora"),
            (("DE:labor.minimum-wage", "ben", ""), "is not on main"),
        ):
            with self.subTest(fields=fields):
                self.assertIn(reason, self.by_keeper(*fields).comment)

    def test_a_cell_with_a_review_is_not_assigned_again(self) -> None:
        merged = cells({ZZ: {"3": "cross-read"}, JP: {"4": "dual-model"}})
        for cell, kind, reason in (
            (ZZ, "", "has a merged cross-read of the revision it stands at, in reviews/3"),
            (
                JP,
                "dual-model",
                "has a merged dual-model reading of the revision it stands at, in reviews/4",
            ),
        ):
            [action] = plan([request(1, KEEPER, body=form(cell, "ben", kind))], merged=merged)
            with self.subTest(cell=cell):
                self.assertIn(reason, action.comment)

    def test_a_cross_read_does_not_stop_a_dual_model_reading(self) -> None:
        merged = cells({ZZ: {"3": "cross-read"}})
        [action] = plan([request(1, KEEPER, body=form(ZZ, "", "dual-model"))], merged=merged)
        self.assertEqual(marked(action), Assignment(ZZ, "dual-model", KEEPER, NOW))

    def test_a_held_cell_or_reader(self) -> None:
        held = [assigned(1, ZZ, BEN, at=ago(1)), assigned(3, ES, BEN, at=ago(1))]
        for body, reason in (
            (form(ZZ, "ana"), "#1, an open assignment, holds ZZ:labor.minimum-wage"),
            (form(JP, "ben"), "@ben holds 2 open assignments, #1 and #3"),
            (form(JP, "ben", "dual-model"), "@ben holds 2 open assignments, #1 and #3"),
        ):
            with self.subTest(reason=reason):
                *_, action = plan([*held, request(4, KEEPER, body=body)])
                self.assertIn(reason, action.comment)

    def test_only_a_maintainer_fills_the_fields(self) -> None:
        [action] = plan([request(1, ANA, body=form(JP))])
        self.assertIn("only a maintainer names the cell, the reader or the kind", action.comment)

    def test_a_maintainers_empty_request_is_like_anyones(self) -> None:
        [action] = plan([request(1, KEEPER)])
        self.assertEqual(marked(action).cell, JP)  # type: ignore[union-attr]


class MaintainersOwnReadings(unittest.TestCase):
    """A maintainer's own dual-model readings: one per revision, and outside the limit of 2."""

    def amended(self, *, dual_read: bool) -> list[Cell]:
        """Return the cells, with Japan's amended by the maintainer after two reviews."""
        again = Revision(3, (KEEPER,), False, (BEN, KEEPER), dual_read)
        return cells({JP: {"4": "dual-model", "7": "cross-read"}}, {JP: again})

    def test_an_amended_cell_is_read_again(self) -> None:
        body = form(JP, "", "dual-model")
        merged = self.amended(dual_read=False)
        [action] = plan([request(1, KEEPER, body=body)], merged=merged, ledger=True)
        self.assertEqual(marked(action), Assignment(JP, "dual-model", KEEPER, NOW))

    def test_once_for_each_revision(self) -> None:
        body = form(JP, "", "dual-model")
        merged = self.amended(dual_read=True)
        [action] = plan([request(1, KEEPER, body=body)], merged=merged, ledger=True)
        self.assertEqual(action.what, "refuse")
        self.assertIn(
            f"Refused: {JP} has a merged dual-model reading of the revision it stands at.",
            action.comment,
        )

    def test_a_maintainer_holding_two_is_given_one(self) -> None:
        held = [assigned(1, JP, KEEPER, at=ago(1)), assigned(3, FR, KEEPER, at=ago(1))]
        *_, action = plan([*held, request(4, KEEPER, body=form(ZZ, "", "dual-model"))])
        self.assertEqual(marked(action), Assignment(ZZ, "dual-model", KEEPER, NOW))
        *_, refused = plan([*held, request(4, KEEPER, body=form(ES, ""))])
        self.assertIn("@keeper holds 2 open assignments, #1 and #3", refused.comment)

    def test_they_do_not_count_toward_the_limit(self) -> None:
        held = [
            assigned(1, ZZ, KEEPER, at=ago(1), kind="dual-model"),
            assigned(3, FR, KEEPER, at=ago(1), kind="dual-model"),
        ]
        *_, first, second = plan([*held, request(4, KEEPER), request(5, KEEPER)])
        self.assertEqual(marked(first), Assignment(JP, "cross-read", KEEPER, NOW))
        self.assertEqual(marked(second), Assignment(ES, "cross-read", KEEPER, NOW))
        *_, third = plan([*held, request(4, KEEPER), request(5, KEEPER), request(6, KEEPER)])
        self.assertIn("@keeper holds 2 open assignments, #4 and #5", third.comment)

    def test_another_readers_count(self) -> None:
        held = [
            assigned(1, ZZ, BEN, at=ago(1), kind="dual-model"),
            assigned(3, ES, BEN, at=ago(1), kind="dual-model"),
        ]
        *_, action = plan([*held, request(4, BEN)])
        self.assertIn("@ben holds 2 open assignments, #1 and #3", action.comment)
        *_, action = plan([*held, request(4, KEEPER, body=form(JP, "ben", "dual-model"))])
        self.assertIn("@ben holds 2 open assignments, #1 and #3", action.comment)

    def test_only_a_maintainer_is_left_out(self) -> None:
        held = [
            assigned(1, ZZ, KEEPER, at=ago(1), kind="dual-model"),
            assigned(3, FR, KEEPER, at=ago(1), kind="dual-model"),
        ]
        *_, action = plan([*held, request(4, KEEPER)], maintainers=("ben",))
        self.assertIn("@keeper holds 2 open assignments, #1 and #3", action.comment)


class Lease(unittest.TestCase):
    def test_an_assignment_without_activity_lapses(self) -> None:
        [action] = plan([assigned(1, at=ago(8))])
        self.assertEqual(action.what, "expire")
        self.assertEqual((action.add, action.remove), ((EXPIRED,), (ASSIGNED,)))
        self.assertEqual(action.close, claims.NOT_PLANNED)
        self.assertIn("no activity on it or on a pull request since 2026-12-02", action.comment)

    def test_the_readers_comment_keeps_it(self) -> None:
        comment = Comment(Account("Ana"), ago(2), "Still reading.")
        self.assertEqual(plan([assigned(1, at=ago(8), comments=[comment])]), [])

    def test_the_commits_of_the_readers_draft_keep_it(self) -> None:
        draft = pull(draft=True, head=ago(2))
        self.assertEqual(plan([assigned(1, at=ago(8))], pulls=[draft]), [])
        stale = pull(draft=True, head=ago(9))
        self.assertEqual(plan([assigned(1, at=ago(8))], pulls=[stale])[0].what, "expire")

    def test_a_pull_request_elsewhere_or_by_another_account_does_nothing(self) -> None:
        for other in (pull(files=("OWL/World/JP/x",)), pull(author="ben")):
            with self.subTest(other=other):
                [action] = plan([assigned(1, at=ago(8))], pulls=[other])
                self.assertEqual(action.what, "expire")

    def test_21_days_is_the_longest(self) -> None:
        comment = Comment(ANA, ago(1), "Nearly done.")
        [action] = plan([assigned(1, at=ago(21), comments=[comment])])
        self.assertIn("21 days is the longest an assignment can be held", action.comment)

    def test_it_is_done_once_its_review_is_on_main(self) -> None:
        [action] = plan([assigned(1, at=ago(30))], merged=cells({JP: {"1": "cross-read"}}))
        self.assertEqual((action.what, action.close), ("done", claims.COMPLETED))

    def test_one_closed_before_its_review_is_released(self) -> None:
        [action] = plan([assigned(1, at=ago(2), is_open=False)])
        self.assertEqual(
            (action.what, action.add, action.remove), ("release", (RELEASED,), (ASSIGNED,))
        )
        done = cells({JP: {"1": "cross-read"}})
        self.assertEqual(plan([assigned(1, at=ago(2), is_open=False)], merged=done), [])

    def test_a_decided_request_reopened_is_closed(self) -> None:
        [action] = plan([request(1, labels=(REQUEST, REFUSED))])
        self.assertEqual((action.what, action.close), ("close decided", claims.NOT_PLANNED))


class ReadyPullRequest(unittest.TestCase):
    """A pull request for the review that is ready holds the assignment past 7 and 21 days."""

    def test_a_ready_pull_request_holds_it(self) -> None:
        self.assertEqual(plan([assigned(1, at=ago(40))], pulls=[pull(head=ago(30))]), [])

    def test_a_failed_check_leaves_7_more_days(self) -> None:
        failing = pull(head=ago(30), failed_at=ago(6))
        self.assertEqual(plan([assigned(1, at=ago(40))], pulls=[failing]), [])
        [action] = plan([assigned(1, at=ago(40))], pulls=[pull(head=ago(30), failed_at=ago(7))])
        self.assertIn(
            "it was made on 2026-10-31, more than 21 days ago, and 7 days have passed since a "
            "required check of pull request #5 failed on 2026-12-03",
            action.comment,
        )

    def test_back_to_draft_leaves_7_more_days(self) -> None:
        draft = pull(draft=True, head=ago(30), drafted_at=ago(3))
        self.assertEqual(plan([assigned(1, at=ago(40))], pulls=[draft]), [])
        stale = pull(draft=True, head=ago(30), drafted_at=ago(8))
        [action] = plan([assigned(1, at=ago(40))], pulls=[stale])
        self.assertIn("since pull request #5 went back to draft on 2026-12-02", action.comment)

    def test_a_draft_that_never_was_ready_holds_nothing(self) -> None:
        [action] = plan([assigned(1, at=ago(40))], pulls=[pull(draft=True, head=ago(30))])
        self.assertIn("21 days is the longest an assignment can be held", action.comment)

    def test_within_21_days_the_7_days_count_from_the_failure(self) -> None:
        failing = pull(head=ago(12), failed_at=ago(6))
        self.assertEqual(plan([assigned(1, at=ago(12))], pulls=[failing]), [])
        older = pull(head=ago(12), failed_at=ago(8))
        [action] = plan([assigned(1, at=ago(12))], pulls=[older])
        self.assertIn(
            "a required check of pull request #5 failed on 2026-12-02, and there has been no "
            "activity on it or on a pull request since",
            action.comment,
        )


class DisputeHold(unittest.TestCase):
    """A dispute that the reader opened on the cell holds the assignment while it is open."""

    def test_an_open_dispute_holds_it(self) -> None:
        dispute = Dispute(9, JP, ANA)
        self.assertEqual(plan([assigned(1, at=ago(40))], disputes=[dispute]), [])

    def test_a_dispute_of_another_cell_or_account_holds_nothing(self) -> None:
        for dispute in (Dispute(9, FR, ANA), Dispute(9, JP, BEN)):
            with self.subTest(dispute=dispute):
                [action] = plan([assigned(1, at=ago(8))], disputes=[dispute])
                self.assertEqual(action.what, "expire")

    def test_once_it_closes_at_least_7_days_are_left(self) -> None:
        closed = Dispute(9, JP, ANA, closed_at=ago(6))
        self.assertEqual(plan([assigned(1, at=ago(30))], disputes=[closed]), [])
        [action] = plan([assigned(1, at=ago(30))], disputes=[Dispute(9, JP, ANA, ago(7))])
        self.assertIn(
            "7 days have passed since dispute #9, which its reader opened on "
            f"{JP}, closed on 2026-12-03",
            action.comment,
        )

    def test_the_7_days_count_from_the_close_within_21_days(self) -> None:
        closed = Dispute(9, JP, ANA, closed_at=ago(5))
        self.assertEqual(plan([assigned(1, at=ago(12))], disputes=[closed]), [])

    def test_a_dispute_closed_early_leaves_21_days_as_they_were(self) -> None:
        closed = Dispute(9, JP, ANA, closed_at=ago(20))
        [action] = plan([assigned(1, at=ago(25))], disputes=[closed])
        self.assertIn("21 days is the longest an assignment can be held", action.comment)

    def test_a_dispute_closed_before_the_assignment_counts_for_nothing(self) -> None:
        closed = Dispute(9, JP, ANA, closed_at=ago(9))
        [action] = plan([assigned(1, at=ago(8))], disputes=[closed])
        self.assertIn("no activity on it or on a pull request since 2026-12-02", action.comment)


class Marker(unittest.TestCase):
    def test_it_reads_back(self) -> None:
        assignment = Assignment(JP, "dual-model", BEN, NOW)
        match = assignments.MARKER_RE.search(assignments.marker(assignment))
        self.assertEqual(assignments.read_marker(match[1]), assignment)  # type: ignore[index]

    def test_a_marker_that_is_not_one(self) -> None:
        whole = {
            "cell": JP,
            "kind": "cross-read",
            "reader": "ana",
            "reader_id": 1,
            "assigned_at": "2026-12-01T00:00:00Z",
        }
        self.assertIsNotNone(assignments.read_marker(json.dumps(whole)))
        for text in (
            "{}",
            "not json",
            *(
                json.dumps(whole | {key: value})
                for key, value in (
                    ("cell", "JP"),
                    ("kind", "glance"),
                    ("reader", "a b"),
                    ("reader_id", True),
                    ("assigned_at", "2026-12-01"),
                )
            ),
        ):
            with self.subTest(text=text):
                self.assertIsNone(assignments.read_marker(text))

    def test_a_marker_the_reader_wrote_assigns_nothing(self) -> None:
        forged = assignments.marker(Assignment(FR, "cross-read", ANA, ago(1)))
        comment = Comment(ANA, ago(1), forged)
        claimed = request(1, labels=(REQUEST, ASSIGNED), comments=[comment])
        self.assertIsNone(assignments.assignment_of(claimed))
        [action] = plan([claimed, request(2, BEN)])
        self.assertEqual(marked(action).cell, ES)  # type: ignore[union-attr]
        self.assertEqual(plan([claimed]), [])

    def test_the_job_is_told_by_its_accounts_id_alone(self) -> None:
        marker = assignments.marker(Assignment(FR, "cross-read", ANA, ago(1)))
        for author, found in (
            (JOB, True),
            (Account("renamed[bot]", JOB.id), True),
            (Account(JOB.login, 999), False),
            (Account(JOB.login), False),
        ):
            with self.subTest(author=author):
                claimed = request(1, comments=[Comment(author, ago(1), marker)])
                self.assertEqual(assignments.assignment_of(claimed) is not None, found)


class Reading(unittest.TestCase):
    def test_a_field_of_the_form(self) -> None:
        body = form(JP, "ben").replace("\n", "\r\n")
        self.assertEqual(assignments.form_field(body, "Cell"), JP)
        self.assertEqual(assignments.form_field(body, "Kind"), "")
        self.assertEqual(assignments.form_field("", "Cell"), "")

    def test_an_account_is_one_by_id_or_by_login(self) -> None:
        self.assertTrue(Account("ana", 101).same(Account("ana-renamed", 101)))
        self.assertFalse(Account("ana", 101).same(Account("ana", 999)))
        self.assertTrue(Account("Ana").same(Account("ana", 101)))

    def test_an_issue_that_is_not_a_request_is_passed_over(self) -> None:
        other = Request(1, "Something else", "", ANA, NOW, True, frozenset())
        self.assertEqual(plan([other]), [])
        titled = Request(2, "Review request", form(), ANA, NOW, True, frozenset())
        self.assertTrue(titled.is_request)


if __name__ == "__main__":
    unittest.main()
