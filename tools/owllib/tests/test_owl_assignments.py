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
    Lookups,
    MergedCell,
    Request,
    Standing,
)
from owllib.claims import Action, Comment, PullRequest

NOW = claims.parse_time("2026-12-10T12:00:00Z")
BOT = "github-actions[bot]"
ANA = Account("ana", 101)
BEN = Account("ben", 102)
KEEPER = Account("keeper", 1)
JP = "JP:labor.minimum-wage"
FR = "FR:labor.minimum-wage"
ES = "ES:labor.minimum-wage"
ZZ = "ZZ:labor.minimum-wage"
AUTHORS = {JP: BEN, FR: BEN, ES: ANA, ZZ: KEEPER}


def ago(days: float) -> datetime:
    """Return the time some days before now."""
    return NOW - timedelta(days=days)


def form(cell: str = "", reader: str = "", kind: str = "") -> str:
    """Return a request's body, as the form writes it."""
    fields = zip(assignments.FIELDS, (cell, reader, kind), strict=True)
    return "### Before you ask\n\n- [X] I will.\n\n" + "".join(
        f"### {label}\n\n{value or '_No response_'}\n\n" for label, value in fields
    )


def cells(reviews: Mapping[str, Mapping[str, str]] | None = None) -> list[Cell]:
    """Return four merged cells: Zedland's first, then Japan's, France's and Spain's."""
    added = {ZZ: 40, JP: 30, FR: 20, ES: 10}
    return [
        Cell(cell, ago(days), f"c{days}", (reviews or {}).get(cell, {}))
        for cell, days in added.items()
    ]


def lookups(
    *,
    authors: Mapping[str, Account] = AUTHORS,
    standing: Mapping[str, Standing] | None = None,
    passed: Mapping[str, Iterable[str]] | None = None,
    accounts: Iterable[Account] = (ANA, BEN, KEEPER),
) -> Lookups:
    """Return lookups that answer from what is given."""
    known = {account.login: account for account in accounts}
    return Lookups(
        author=lambda cell: authors.get(cell.id),
        standing=lambda account: (standing or {}).get(account.login, Standing(None)),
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
        comments=(Comment(BOT, True, when, f"Assigned.\n\n{marker}"), *comments),
        created=when,
    )


def plan(  # noqa: PLR0913  (each is one input of the decision)
    requests: Iterable[Request],
    *,
    merged: Iterable[Cell] | None = None,
    invited: Iterable[int] = (ANA.id, BEN.id),
    found: Lookups | None = None,
    pulls: Iterable[PullRequest] = (),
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
        bots=(BOT,),
        now=NOW,
    )


def marked(action: Action) -> Assignment | None:
    """Return the assignment that an action's comment records."""
    match = assignments.MARKER_RE.search(action.comment)
    return assignments.read_marker(match[1]) if match else None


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

    def test_an_account_holds_one_assignment_at_a_time(self) -> None:
        [action] = plan([assigned(1, JP, ANA, at=ago(1)), request(2)])
        self.assertEqual((action.number, action.what), (2, "refuse"))
        self.assertEqual(action.add, (REFUSED,))
        self.assertEqual(action.close, claims.NOT_PLANNED)
        self.assertIn(f"@ana holds #1, an assignment of {JP}", action.comment)

    def test_none_is_left(self) -> None:
        reviewed = {cell: {"9": "cross-read"} for cell in (JP, FR, ES)}
        [action] = plan([request(1)], merged=cells(reviewed))
        self.assertIn("no cell can be assigned to @ana now", action.comment)


class Reviewer(unittest.TestCase):
    def refusal(self, standing: Standing) -> str:
        found = lookups(standing={"ana": standing})
        [action] = plan([request(1)], invited=(), found=found)
        self.assertEqual(action.what, "refuse")
        self.assertIn("for now, only invited accounts are", action.comment)
        return action.comment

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
        [action] = plan([request(1)], invited=(), found=found)
        self.assertEqual(action.what, "assign")

    def test_two_reviews_that_stand_once_the_ledger_says(self) -> None:
        found = lookups(standing={"ana": Standing(ago(5), standing_reviews=2)})
        [action] = plan([request(1)], invited=(), found=found)
        self.assertEqual(action.what, "assign")

    def test_an_invited_account_is_not_looked_up(self) -> None:
        def standing(account: Account) -> Standing:
            raise AssertionError(f"looked up {account.login}")

        found = lookups()
        found = Lookups(found.author, standing, found.passed_over, found.account)
        [action] = plan([request(1)], found=found)
        self.assertEqual(action.what, "assign")

    def test_the_numbers_are_governances(self) -> None:
        self.assertEqual(assignments.REVIEWER_CELLS, 2)
        self.assertEqual(assignments.REVIEWER_DAYS, 2)
        self.assertEqual(assignments.REVIEWER_AGE, timedelta(days=60))
        self.assertEqual(assignments.EARNED_REVIEWS, 2)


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
        refused = self.by_keeper(ZZ, "ben", "dual-model")
        self.assertIn("ZZ:labor.minimum-wage's author is @keeper", refused.comment)

    def test_a_cross_read_is_not_the_authors(self) -> None:
        self.assertIn("@keeper wrote ZZ:labor.minimum-wage", self.by_keeper(ZZ).comment)

    def test_what_a_maintainer_names_is_checked(self) -> None:
        for fields, reason in (
            (("", "ben", ""), "names the cell too"),
            (("ZZ", "", ""), "'ZZ' is not a cell id"),
            ((ZZ, "no body", ""), "'no body' is not a GitHub login"),
            ((ZZ, "", "glance"), "the kind is 'glance'"),
            ((ZZ, "cleo", ""), "no GitHub account has the login cleo"),
            (("DE:labor.minimum-wage", "ben", ""), "is not on main"),
        ):
            with self.subTest(fields=fields):
                self.assertIn(reason, self.by_keeper(*fields).comment)

    def test_a_cell_with_a_review_is_not_assigned_again(self) -> None:
        merged = cells({ZZ: {"3": "cross-read"}, JP: {"4": "dual-model"}})
        for cell, kind, reason in (
            (ZZ, "", "has a merged cross-read, in reviews/3"),
            (JP, "dual-model", "has a merged review already"),
        ):
            [action] = plan([request(1, KEEPER, body=form(cell, "ben", kind))], merged=merged)
            with self.subTest(cell=cell):
                self.assertIn(reason, action.comment)

    def test_a_held_cell_or_reader(self) -> None:
        held = assigned(1, ZZ, BEN, at=ago(1))
        for body, reason in (
            (form(ZZ, "ana"), "#1, an open assignment, holds ZZ:labor.minimum-wage"),
            (form(JP, "ben"), "@ben holds #1"),
        ):
            with self.subTest(reason=reason):
                *_, action = plan([held, request(2, KEEPER, body=body)])
                self.assertIn(reason, action.comment)

    def test_only_a_maintainer_fills_the_fields(self) -> None:
        [action] = plan([request(1, ANA, body=form(JP))])
        self.assertIn("only a maintainer names the cell, the reader or the kind", action.comment)

    def test_a_maintainers_empty_request_is_like_anyones(self) -> None:
        [action] = plan([request(1, KEEPER)], invited=(KEEPER.id,))
        self.assertEqual(marked(action).cell, JP)  # type: ignore[union-attr]


class Lease(unittest.TestCase):
    def test_an_assignment_without_activity_lapses(self) -> None:
        [action] = plan([assigned(1, at=ago(8))])
        self.assertEqual(action.what, "expire")
        self.assertEqual((action.add, action.remove), ((EXPIRED,), (ASSIGNED,)))
        self.assertEqual(action.close, claims.NOT_PLANNED)
        self.assertIn("no activity on it or on a pull request since 2026-12-02", action.comment)

    def test_the_readers_comment_keeps_it(self) -> None:
        comment = Comment("Ana", False, ago(2), "Still reading.")
        self.assertEqual(plan([assigned(1, at=ago(8), comments=[comment])]), [])

    def test_the_readers_pull_request_keeps_it(self) -> None:
        folder = "OWL/World/JP/Cells/LaborMinimumWage/reviews/1"
        pull = PullRequest(5, "ana", False, ago(9), ago(2), (f"{folder}/review.toml",), ())
        self.assertEqual(plan([assigned(1, at=ago(8))], pulls=[pull]), [])
        elsewhere = PullRequest(5, "ana", False, ago(9), ago(2), ("OWL/World/JP/x",), ())
        self.assertEqual(plan([assigned(1, at=ago(8))], pulls=[elsewhere])[0].what, "expire")

    def test_21_days_is_the_longest(self) -> None:
        comment = Comment("ana", False, ago(1), "Nearly done.")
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
        comment = Comment("ana", False, ago(1), forged)
        claimed = request(1, labels=(REQUEST, ASSIGNED), comments=[comment])
        self.assertIsNone(assignments.assignment_of(claimed, (BOT,)))
        [action] = plan([claimed, request(2, BEN)])
        self.assertEqual(marked(action).cell, ES)  # type: ignore[union-attr]
        self.assertEqual(plan([claimed]), [])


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
