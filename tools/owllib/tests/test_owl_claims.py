"""Tests for the claim workflow's decisions: grants, refusals, limits, leases, closes."""

from __future__ import annotations

import sys
import tempfile
import unittest
from collections.abc import Iterable, Sequence
from datetime import datetime, timedelta
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import claims, world
from owllib.claims import Check, Comment, Grant, Issue, PullRequest, Record
from owllib.tests import owl_testing

REPOSITORY = "lefttocodify/open-world-laws"
NOW = claims.parse_time("2026-12-10T12:00:00Z")
BOT = "github-actions[bot]"
CELL = "ZZ:labor.minimum-wage"
OTHER = "ZZ:gov.head-of-state.term-limit"
FOLDER = "OWL/World/ZZ/Cells/LaborMinimumWage"
NEW = Record(0, 0)
PROVEN = Record(claims.PROVEN_CELLS, claims.PROVEN_CROSS_READS)


def ago(days: float) -> datetime:
    """Return the time some days before NOW."""
    return NOW - timedelta(days=days)


def claim(  # noqa: PLR0913  (each is one field of the claim)
    number: int,
    cell: str = CELL,
    *,
    author: str = "ana",
    days: float = 0,
    labels: Iterable[str] = (claims.CLAIM,),
    comments: Sequence[Comment] = (),
    is_open: bool = True,
    body: str = "",
    author_id: int = 0,
) -> Issue:
    """Return a claim issue opened some days ago."""
    return Issue(
        number=number,
        title=f"{claims.TITLE}{cell}",
        body=body,
        author=author,
        created_at=ago(days),
        is_open=is_open,
        labels=frozenset(labels),
        comments=tuple(comments),
        author_id=author_id,
    )


def grant_comment(cell: str = CELL, days: float = 0, *, author: str = BOT) -> Comment:
    """Return the job's comment that granted a claim some days ago."""
    body = f"Granted.\n\n{claims.marker(Grant(cell, ago(days)))}"
    return Comment(author, author.endswith("[bot]"), ago(days), body)


def granted(  # noqa: PLR0913  (each is one field of the claim)
    number: int,
    cell: str = CELL,
    *,
    days: float = 0,
    author: str = "ana",
    comments: Sequence[Comment] = (),
    is_open: bool = True,
) -> Issue:
    """Return a claim that the job granted some days ago."""
    return claim(
        number,
        cell,
        days=days,
        author=author,
        labels=(claims.CLAIM, claims.GRANTED),
        comments=(grant_comment(cell, days), *comments),
        is_open=is_open,
    )


def pull(
    *checks: Check,
    author: str = "ana",
    path: str = f"{FOLDER}/cell.toml",
    head: datetime | None = None,
    draft: bool = False,
    drafted_at: datetime | None = None,
) -> PullRequest:
    """Return pull request 5, opened 30 days ago on the cell unless told otherwise."""
    return PullRequest(
        5,
        author,
        False,
        ago(30),
        head,
        (path,),
        checks,
        draft=draft,
        drafted_at=drafted_at,
    )


class Decisions(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        root = owl_testing.make_world(
            Path(self.folder.name),
            places={
                **dict.fromkeys(("ZZ", "ZZ/harbour", "XX", "YY", "WW"), True),
                "AQ": False,
            },
            blocked={"XX": ["*"]},
            merged=["ZZ/harbour:gov.head-of-state.term-limit"],
            guides=["ZZ", "ZZ/harbour", "XX", "WW"],
            publishers=["ZZ", "ZZ/harbour", "XX"],
        )
        self.world = world.read(root)
        self.records: dict[str, Record] = {}
        self.looked_up: list[str] = []

    def tearDown(self) -> None:
        self.folder.cleanup()

    def record(self, author: str) -> Record:
        self.looked_up.append(author)
        return self.records.get(author, NEW)

    def plan(
        self, issues: Sequence[Issue], pulls: Sequence[PullRequest] = ()
    ) -> list[claims.Action]:
        return claims.plan(
            REPOSITORY,
            issues,
            pulls,
            world=self.world,
            records=self.record,
            bots=[BOT],
            now=NOW,
        )

    def only(self, issues: Sequence[Issue], pulls: Sequence[PullRequest] = ()) -> claims.Action:
        actions = self.plan(issues, pulls)
        self.assertEqual(len(actions), 1, actions)
        return actions[0]


class Pending(Decisions):
    def test_a_claim_is_granted_with_a_marker(self) -> None:
        action = self.only([claim(1)])
        self.assertEqual((action.what, action.close), ("grant", None))
        self.assertEqual(action.add, (claims.GRANTED,))
        self.assertIn(claims.marker(Grant(CELL, NOW)), action.comment)
        self.assertIn("on 2026-12-31 at the latest", action.comment)
        self.assertIn(
            "It does not lapse while your pull request for the cell is open, not a draft and "
            "none of its required checks has failed; once that ends, you have at least 7 more "
            "days",
            action.comment,
        )
        self.assertIn(
            "is%3Aissue%20in%3Atitle%20%22Claim%3A%20ZZ%3Alabor.minimum-wage%22", action.comment
        )

    def test_a_claim_opened_without_the_form_gets_its_label(self) -> None:
        self.assertEqual(self.only([claim(1, labels=())]).add, (claims.CLAIM, claims.GRANTED))

    def test_the_earliest_claim_wins(self) -> None:
        actions = self.plan([claim(2, days=1, author="ben"), claim(1, days=0.5)])
        verdicts = {action.number: action for action in actions}
        self.assertEqual(verdicts[2].what, "grant")
        self.assertEqual(verdicts[1].what, "refuse")
        self.assertIn("#2, an earlier claim, holds", verdicts[1].comment)
        self.assertEqual(verdicts[1].close, claims.NOT_PLANNED)

    def test_a_held_cell_is_refused(self) -> None:
        action = self.only([granted(1, author="ben"), claim(2)])
        self.assertEqual((action.number, action.what), (2, "refuse"))

    def test_refusals_say_why(self) -> None:
        cases = {
            "QQ:labor.minimum-wage": "QQ is not in the registry",
            "AQ:labor.minimum-wage": "no law of its own",
            "XX:labor.minimum-wage": "is blocked",
            "ZZ:labor.overtime": "is not a topic defined",
            "ZZ/harbour:gov.head-of-state.term-limit": "has merged",
            "ZZ labor": "is not a cell id",
        }
        for cell, reason in cases.items():
            with self.subTest(cell=cell):
                action = self.only([claim(1, cell)])
                self.assertEqual(action.what, "refuse")
                self.assertIn(reason, action.comment)
                self.assertIn(claims.REFUSED, action.add)

    def test_a_place_with_no_source_guide_must_be_opened_first(self) -> None:
        action = self.only([claim(1, "YY:labor.minimum-wage")])
        self.assertEqual((action.what, action.close), ("refuse", claims.NOT_PLANNED))
        self.assertIn(
            "YY has no source guide yet, so nobody can write its cells: it must be opened first",
            action.comment,
        )
        link = f"https://github.com/{REPOSITORY}/blob/main/{world.OPENING}"
        self.assertIn(f"[{world.OPENING}]({link}) says how a place is opened.", action.comment)
        self.assertIn(claims.NEXT_HINT, action.comment)

    def test_a_place_with_a_guide_waits_for_its_publisher(self) -> None:
        action = self.only([claim(1, "WW:labor.minimum-wage")])
        self.assertEqual((action.what, action.close), ("refuse", claims.NOT_PLANNED))
        self.assertIn(
            "WW has a source guide but no publisher in OWL/World/WW/jurisdiction.toml yet, so "
            "nobody can write its cells: a maintainer records one once the guide is reviewed. "
            f"[{world.OPENING}](",
            action.comment,
        )
        self.assertIn(claims.NEXT_HINT, action.comment)

    def test_only_a_place_to_open_points_to_the_skill(self) -> None:
        for cell in ("XX:labor.minimum-wage", "AQ:labor.minimum-wage", "QQ:labor.minimum-wage"):
            with self.subTest(cell=cell):
                action = self.only([claim(1, cell)])
                self.assertEqual(action.what, "refuse")
                self.assertNotIn(world.OPENING, action.comment)
                self.assertIn(claims.NEXT_HINT, action.comment)

    def test_the_title_and_the_field_must_agree(self) -> None:
        body = f"### Cell\r\n\r\n{OTHER}\r\n\r\n### Notes\r\n\r\n_No response_\r\n"
        action = self.only([claim(1, body=body)])
        self.assertIn("the title names", action.comment)
        self.assertEqual(claims.requested_cell(claim(1, OTHER, body=body)), (OTHER, None))

    def test_the_field_alone_names_the_cell(self) -> None:
        issue = Issue(1, "Please", f"### Cell\n\n{CELL}\n", "ana", NOW, True, frozenset({"claim"}))
        self.assertEqual(claims.requested_cell(issue), (CELL, None))
        empty = Issue(1, "Claim: ", "### Cell\n\n_No response_\n", "ana", NOW, True, frozenset())
        self.assertIn("names no cell", claims.requested_cell(empty)[1] or "")

    def test_a_new_account_holds_three(self) -> None:
        cells = [f"ZZ:{t}" for t in ("labor.minimum-wage", "gov.head-of-state.term-limit")]
        cells += ["ZZ/harbour:labor.minimum-wage"]
        issues = [granted(n, cell) for n, cell in enumerate(cells, start=1)]
        action = self.only([*issues, claim(9, "XX:labor.minimum-wage")])
        self.assertIn("is blocked", action.comment)
        self.world = world.World(
            {
                **self.world.jurisdictions,
                "XX": world.Jurisdiction("XX", own_law=True, has_publisher=True, blocked={}),
            },
            self.world.topics,
            self.world.merged,
            self.world.guides,
        )
        action = self.only([*issues, claim(9, "XX:labor.minimum-wage")])
        self.assertEqual(action.what, "refuse")
        self.assertIn("holds 3 claims", action.comment)
        self.assertIn("until it has 5 merged cells and 1 merged cross-read", action.comment)
        self.records["ana"] = PROVEN
        self.assertEqual(self.only([*issues, claim(9, "XX:labor.minimum-wage")]).what, "grant")

    def test_the_record_is_read_only_at_the_limit(self) -> None:
        self.plan([claim(1)])
        self.assertEqual(self.looked_up, [])

    def test_ten_is_the_most(self) -> None:
        self.records["ana"] = PROVEN
        self.assertEqual(claims.limit(PROVEN), claims.PROVEN_LIMIT)
        self.assertEqual(claims.limit(Record(9, 0)), claims.NEW_ACCOUNT_LIMIT)
        holdings = claims.Holdings()
        for number in range(claims.PROVEN_LIMIT):
            holdings.hold(f"ZZ:topic.n{number}", number, "Ana")
        actions = claims.decide_pending(
            REPOSITORY,
            [claim(20)],
            holdings=holdings,
            world=self.world,
            records=self.record,
            now=NOW,
        )
        self.assertIn("holds 10 claims, the most an account may hold", actions[0].comment)


class Invited(Decisions):
    """While claims are open to invited accounts only, for the closed beta."""

    def plan_invited(self, issues: Sequence[Issue], invited: Iterable[int]) -> list[claims.Action]:
        return claims.plan(
            REPOSITORY,
            issues,
            (),
            world=self.world,
            records=self.record,
            bots=[BOT],
            now=NOW,
            invited=frozenset(invited),
        )

    def test_an_invited_accounts_claim_is_granted(self) -> None:
        actions = self.plan_invited([claim(1, author_id=11)], {11, 12})
        self.assertEqual([(action.number, action.what) for action in actions], [(1, "grant")])

    def test_any_other_accounts_claim_is_refused_and_told_why(self) -> None:
        (action,) = self.plan_invited([claim(1, author="ben", author_id=22)], {11})
        self.assertEqual((action.what, action.close), ("refuse", claims.NOT_PLANNED))
        self.assertEqual(action.add, (claims.REFUSED,))
        self.assertIn(
            "in the closed beta, cells can be claimed only by invited accounts, and @ben is not "
            "one. Claims open to every account later.",
            action.comment,
        )
        self.assertNotIn(claims.NEXT_HINT, action.comment)
        self.assertEqual(self.looked_up, [])

    def test_an_account_whose_id_is_not_known_is_not_invited(self) -> None:
        for invited in ({11}, {0, 11}):
            with self.subTest(invited=invited):
                (action,) = self.plan_invited([claim(1)], invited)
                self.assertEqual(action.what, "refuse")

    def test_an_empty_list_refuses_every_claim(self) -> None:
        (action,) = self.plan_invited([claim(1, author_id=11)], ())
        self.assertEqual(action.what, "refuse")

    def test_a_refused_claim_holds_no_cell(self) -> None:
        early = claim(1, author="ben", author_id=22, days=1)
        actions = self.plan_invited([early, claim(2, author_id=11)], {11})
        self.assertEqual(
            {action.number: action.what for action in actions}, {1: "refuse", 2: "grant"}
        )

    def test_a_claim_granted_before_keeps_its_lease(self) -> None:
        self.assertEqual(self.plan_invited([granted(1, author="ben", days=1)], {11}), [])

    def test_with_no_list_every_account_may_claim(self) -> None:
        self.assertEqual(self.only([claim(1, author_id=22)]).what, "grant")


class Markers(Decisions):
    def test_only_the_jobs_own_markers_count(self) -> None:
        forged = grant_comment(OTHER, author="ana")
        issue = claim(1, labels=(claims.CLAIM, claims.GRANTED), comments=[forged])
        self.assertIsNone(claims.grant_of(issue, [BOT]))
        other_bot = grant_comment(OTHER, author="other[bot]")
        issue = claim(1, labels=(claims.CLAIM, claims.GRANTED), comments=[other_bot])
        self.assertIsNone(claims.grant_of(issue, [BOT]))

    def test_the_last_marker_counts(self) -> None:
        issue = granted(1, comments=[grant_comment(OTHER, 0)])
        self.assertEqual(claims.grant_of(issue, [BOT]), Grant(OTHER, NOW))

    def test_a_broken_marker_is_passed_over(self) -> None:
        bodies = [
            '<!-- owl-claim: {"cell": "ZZ:labor.minimum-wage"} -->',
            "<!-- owl-claim: {not json} -->",
            '<!-- owl-claim: {"cell": "not a cell", "granted_at": "2026-12-10T12:00:00Z"} -->',
            '<!-- owl-claim: {"cell": 1, "granted_at": "2026-12-10T12:00:00Z"} -->',
        ]
        for body in bodies:
            with self.subTest(body=body):
                comment = Comment(BOT, True, NOW, body)
                self.assertIsNone(claims.grant_of(claim(1, comments=[comment]), [BOT]))

    def test_a_granted_label_without_a_marker_holds_nothing(self) -> None:
        issue = claim(1, labels=(claims.CLAIM, claims.GRANTED), author="ben")
        self.assertEqual(self.only([issue, claim(2)]).what, "grant")

    def test_a_forged_marker_does_not_move_a_claim(self) -> None:
        forged = grant_comment(OTHER, author="ana")
        issue = granted(1, comments=[forged])
        self.assertEqual(self.only([issue, claim(2, OTHER, author="ben")]).what, "grant")


class Leases(Decisions):
    def test_a_claim_with_recent_activity_stands(self) -> None:
        comment = Comment("ana", False, ago(2), "Working on it.")
        self.assertEqual(self.plan([granted(1, days=8, comments=[comment])]), [])

    def test_a_claim_without_activity_for_7_days_lapses(self) -> None:
        action = self.only([granted(1, days=8)])
        self.assertEqual(action.what, "expire")
        self.assertEqual((action.add, action.remove), ((claims.EXPIRED,), (claims.GRANTED,)))
        self.assertIn("no activity on it or on a pull request since 2026-12-02", action.comment)

    def test_someone_elses_comment_is_not_activity(self) -> None:
        comment = Comment("ben", False, ago(1), "Is this still going?")
        self.assertEqual(self.only([granted(1, days=8, comments=[comment])]).what, "expire")

    def test_the_commits_of_the_claimants_draft_on_the_cell_are_activity(self) -> None:
        self.assertEqual(self.plan([granted(1, days=8)], [pull(head=ago(1), draft=True)]), [])
        elsewhere = pull(head=ago(1), draft=True, path="OWL/World/ZZ/x.toml")
        self.assertEqual(self.only([granted(1, days=8)], [elsewhere]).what, "expire")
        theirs = pull(head=ago(1), draft=True, author="ben")
        self.assertEqual(self.only([granted(1, days=8)], [theirs]).what, "expire")

    def test_a_commit_dated_in_the_future_counts_as_now(self) -> None:
        draft = pull(head=NOW + timedelta(days=365), draft=True)
        self.assertEqual(self.plan([granted(1, days=8)], [draft]), [])
        self.assertEqual(self.only([granted(1, days=21)], [draft]).what, "expire")

    def test_21_days_is_the_longest(self) -> None:
        comment = Comment("ana", False, ago(1), "Still on it.")
        action = self.only([granted(1, days=21, comments=[comment])])
        self.assertEqual(action.what, "expire")
        self.assertIn("21 days is the longest", action.comment)

    def test_a_lapsed_claim_frees_the_cell_in_the_same_run(self) -> None:
        actions = self.plan([granted(1, days=8, author="ben"), claim(2)])
        self.assertEqual([(a.number, a.what) for a in actions], [(1, "expire"), (2, "grant")])

    def test_a_merged_cell_closes_its_claim(self) -> None:
        issue = granted(1, "ZZ/harbour:gov.head-of-state.term-limit", days=3)
        action = self.only([issue])
        self.assertEqual((action.what, action.close, action.add), ("done", claims.COMPLETED, ()))

    def test_a_claim_closed_by_its_claimant_is_released(self) -> None:
        action = self.only([granted(1, is_open=False)])
        self.assertEqual(action.what, "release")
        self.assertEqual((action.add, action.remove), ((claims.RELEASED,), (claims.GRANTED,)))
        self.assertIsNone(action.close)

    def test_a_decided_claim_that_was_reopened_is_closed_again(self) -> None:
        action = self.only([claim(1, labels=(claims.CLAIM, claims.REFUSED))])
        self.assertEqual((action.what, action.close), ("close decided", claims.NOT_PLANNED))

    def test_issues_that_are_not_claims_are_passed_over(self) -> None:
        issue = Issue(1, "Dispute: ZZ:labor.minimum-wage", "", "ana", NOW, True, frozenset())
        self.assertEqual(self.plan([issue]), [])


class ReadyPullRequest(Decisions):
    """The claimant's pull request, ready and with no required check failed, holds the claim."""

    def expired(self, days: float, held_by: PullRequest) -> str:
        """Return what the comment says that lets a claim lapse, granted some days ago."""
        actions = self.plan([granted(1, days=days)], [held_by])
        [action] = [action for action in actions if action.number == 1]
        self.assertEqual(action.what, "expire")
        return action.comment

    def test_it_holds_the_claim_past_21_days_with_no_limit_of_its_own(self) -> None:
        passed = [Check(name, False, ago(29)) for name in claims.REQUIRED_CHECKS]
        for days in (8, 21, 60, 400):
            with self.subTest(days=days):
                self.assertEqual(self.plan([granted(1, days=days)], [pull(*passed)]), [])

    def test_a_check_still_running_or_not_yet_run_ends_no_hold(self) -> None:
        verdict = Check("verdict", False, ago(29))
        for checks in ((), (verdict,), (verdict, Check("build", False, None))):
            with self.subTest(checks=checks):
                self.assertEqual(self.plan([granted(1, days=60)], [pull(*checks)]), [])

    def test_a_failed_required_check_leaves_7_days(self) -> None:
        for name in claims.REQUIRED_CHECKS:
            with self.subTest(name=name):
                recent = pull(Check(name, True, ago(6)))
                self.assertEqual(self.plan([granted(1, days=60)], [recent]), [])
                self.assertIn(
                    "it was granted on 2026-10-11, more than 21 days ago, and 7 days have passed "
                    "since a required check of pull request #5 failed on 2026-12-03",
                    self.expired(60, pull(Check(name, True, ago(7)))),
                )

    def test_a_check_that_is_not_required_ends_no_hold(self) -> None:
        self.assertEqual(
            self.plan([granted(1, days=60)], [pull(Check("probes", True, ago(6)))]), []
        )

    def test_back_to_draft_leaves_7_days(self) -> None:
        recent = pull(draft=True, drafted_at=ago(6))
        self.assertEqual(self.plan([granted(1, days=60)], [recent]), [])
        self.assertIn(
            "since pull request #5 went back to draft on 2026-12-03",
            self.expired(60, pull(draft=True, drafted_at=ago(7))),
        )

    def test_the_later_end_counts(self) -> None:
        failed = Check("lint", True, ago(5))
        older = pull(failed, draft=True, drafted_at=ago(8))
        self.assertEqual(self.plan([granted(1, days=60)], [older]), [])
        self.assertIn(
            "went back to draft on 2026-12-02",
            self.expired(60, pull(Check("lint", True, ago(9)), draft=True, drafted_at=ago(8))),
        )

    def test_a_draft_that_was_never_ready_holds_nothing(self) -> None:
        self.assertIn(
            "it was granted on 2026-10-11, and 21 days is the longest a claim can be held",
            self.expired(60, pull(draft=True)),
        )

    def test_within_21_days_the_7_days_count_from_the_end(self) -> None:
        recent = pull(draft=True, drafted_at=ago(6))
        self.assertEqual(self.plan([granted(1, days=12)], [recent]), [])
        self.assertIn(
            "pull request #5 went back to draft on 2026-12-02, and there has been no activity on "
            "it or on a pull request since",
            self.expired(12, pull(draft=True, drafted_at=ago(8))),
        )

    def test_a_hold_that_ended_early_leaves_21_days_as_they_were(self) -> None:
        self.assertIn(
            "21 days is the longest a claim can be held",
            self.expired(21, pull(draft=True, drafted_at=ago(14))),
        )

    def test_only_the_claimants_pull_request_on_the_cell_holds_it(self) -> None:
        for other in (pull(author="ben"), pull(path="OWL/World/ZZ/Cells/LaborOvertime/a")):
            with self.subTest(other=other):
                self.assertIn("21 days is the longest", self.expired(60, other))

    def test_a_merged_cell_closes_its_claim_all_the_same(self) -> None:
        issue = granted(1, "ZZ/harbour:gov.head-of-state.term-limit", days=60)
        ready = pull(path="OWL/World/ZZ/Harbour/Cells/GovHeadOfStateTermLimit/cell.toml")
        self.assertEqual(self.only([issue], [ready]).what, "done")


class Failing(Decisions):
    def pull(self, *checks: Check, bot: bool = False) -> PullRequest:
        return PullRequest(7, "ana", bot, ago(20), ago(10), ("tools/x.py",), checks)

    def test_failing_for_7_days_closes(self) -> None:
        action = self.only(
            [], [self.pull(Check("lint", True, ago(8)), Check("test", False, ago(1)))]
        )
        self.assertEqual((action.what, action.pull_request), ("close failing", True))
        self.assertEqual(action.add, (claims.FAILING,))
        self.assertIn("failed since 2026-12-02", action.comment)

    def test_failing_for_less_stays(self) -> None:
        self.assertEqual(self.plan([], [self.pull(Check("lint", True, ago(6)))]), [])

    def test_passing_stays(self) -> None:
        self.assertEqual(self.plan([], [self.pull(Check("lint", False, ago(30)))]), [])

    def test_a_bots_pull_request_stays(self) -> None:
        self.assertEqual(self.plan([], [self.pull(Check("lint", True, ago(30)), bot=True)]), [])


class Times(unittest.TestCase):
    def test_times_are_read_and_written_in_utc(self) -> None:
        moment = claims.parse_time("2026-12-10T13:00:00+01:00")
        self.assertEqual(claims.stamp(moment), "2026-12-10T12:00:00Z")
        with self.assertRaises(ValueError):
            claims.parse_time("2026-12-10T12:00:00")


if __name__ == "__main__":
    unittest.main()
