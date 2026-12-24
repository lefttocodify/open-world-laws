"""Tests of the points: each account's points from the ledger's files, by the formula."""

from __future__ import annotations

import contextlib
import io
import itertools
import json
import re
import sys
import tempfile
import unittest
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import cli, ledger, points
from owllib.ledger import Account, Answers, Cited, Credit, Dispute, First, LedgerError, Merge, Work
from owllib.tests.owl_testing import TOOLS, commit, git, init

EXAMPLES = TOOLS / "schemas" / "examples"
GUIDE = TOOLS.parent / "docs" / "points.md"
CELL = "AA:labor.minimum-wage"
LEAVE = "AA:labor.annual-leave"
TEXTS = "82fc4de1e09ea3b97150933a5ac86d7c1c0a1284"
PUBLISHER = "Office of Legislation"
AUTHOR = Account(1001, "author")
READER = Account(1002, "reader")
WRITER = Account(1003, "writer")
ASKER = Account(1004, "asker")
EXPERT = Account(1005, "expert")
OPENER = Account(1006, "opener")
SECOND = Account(1007, "second-reader")
FORMULA = points.load_formula()
COMMITS = itertools.count(1)


def cited(
    provision: str,
    asker: Account | None = None,
    *,
    version: str = "2026-01-01",
    tier: str = "official",
    fetched: str | None = "2026-12-09T09:00:00Z",
) -> Cited:
    """Return a snapshot of a law of AA, as the trusted stage read it in the mirror."""
    return Cited("AA", provision, version, "en", PUBLISHER, tier, fetched, asker)


class History:
    """A cell's ledger file, built change by change as the trusted stage records them."""

    def __init__(self, cell: str = CELL) -> None:
        self.cell = cell
        self.file: dict[str, Any] | None = None

    def merge(
        self,
        change: str | None,
        day: str,
        *given: Credit,
        settles: bool = True,
        sources: tuple[Cited, ...] = (),
    ) -> str:
        """Record a merge on the day, and return its commit."""
        commit = f"{next(COMMITS):040x}"
        correction = "the amount changed" if change == "amendment" else None
        done = Merge(
            self.cell,
            change,
            commit,
            f"{day}T12:00:00Z",
            TEXTS,
            given,
            settles=settles,
            sources=sources,
            correction=correction,
        )
        self.file = ledger.record(self.file, done)
        return commit

    def new(self, day: str = "2027-01-06", *sources: Cited, settles: bool = True) -> str:
        """Record the cell's first merge, by its author."""
        return self.merge(
            "new",
            day,
            Credit("author", AUTHOR, "agent", "model-a"),
            settles=settles,
            sources=sources,
        )

    def review(
        self,
        day: str = "2027-01-20",
        account: Account = READER,
        role: str = "reviewer",
        *,
        settles: bool = True,
    ) -> str:
        """Record a review of the revision the cell stands at."""
        return self.merge(None, day, Credit(role, account), settles=settles)

    def read(
        self,
        day: str = "2027-01-10",
        account: Account = AUTHOR,
        model: str = "model-b",
        *,
        maintainer: bool = True,
    ) -> str:
        """Record a dual-model reading of the revision the cell stands at: by default from a
        maintainer's account, the author's, with a model other than every writer's."""
        reading = Credit("second-model", account, "agent", model, maintainer)
        return self.merge(None, day, reading)

    def withdraw(self, merged: str, day: str, reason: str = "invented-source") -> None:
        """Withdraw what a merge made, after its revert."""
        assert self.file is not None
        self.file = ledger.withdrawn(self.file, merged, "f" * 40, day, reason)

    def dispute(self, issue: int, account: Account, checked: str, outcome: str = "") -> None:
        """Record a checked dispute of revision 1, and decide it a week later if told to."""
        assert self.file is not None
        self.file = ledger.disputed(self.file, Dispute(issue, account, 1, checked))
        if outcome:
            self.file = ledger.decided(self.file, issue, outcome, "2027-03-01")

    def reached(self, first: str, day: str) -> None:
        """Record a first that revision 1 reached."""
        assert self.file is not None
        self.file = ledger.reached(self.file, First(self.cell, first, 1, day))


class Place:
    """A jurisdiction's ledger file, built entry by entry."""

    def __init__(self, jurisdiction: str = "AA") -> None:
        self.jurisdiction = jurisdiction
        self.file: dict[str, Any] | None = None

    def work(
        self,
        kind: str,
        account: Account,
        day: str,
        publisher: str | None = None,
        **named: Any,  # noqa: ANN401  (each is a field of Work)
    ) -> str:
        """Record a merged piece of work, and return its commit."""
        commit = f"{next(COMMITS):040x}"
        done = Work(kind, account, commit, f"{day}T08:00:00Z", publisher, **named)
        self.file = ledger.worked(self.file, self.jurisdiction, done)
        return commit

    def withdraw(self, merged: str, day: str) -> None:
        """Withdraw a piece of work, after its revert."""
        assert self.file is not None
        self.file = ledger.work_withdrawn(self.file, merged, "f" * 40, day, "other")


def files(*entries: History | Place) -> dict[str, dict[str, Any]]:
    """Return the ledger branch's files that the entries make, by their paths."""
    found: dict[str, dict[str, Any]] = {}
    for entry in entries:
        assert entry.file is not None
        if isinstance(entry, History):
            found[ledger.path_for(entry.cell)] = entry.file
        else:
            found[ledger.jurisdiction_path(entry.jurisdiction)] = entry.file
    return found


def computed(*entries: History | Place) -> dict[str, Any]:
    """Return the points file of the entries, with the formula of the repository."""
    return points.compute(files(*entries), FORMULA, None)


def board(*entries: History | Place) -> dict[str, tuple[int, int]]:
    """Return each account's points paid and pending, by login."""
    return {
        entry["account"]["login"]: (entry["paid"], entry["pending"])
        for entry in computed(*entries)["accounts"]
    }


def rules(result: dict[str, Any], login: str) -> dict[str, tuple[int, int]]:
    """Return an account's points paid and pending, by rule."""
    [entry] = [found for found in result["accounts"] if found["account"]["login"] == login]
    return {rule["rule"]: (rule["paid"], rule["pending"]) for rule in entry["rules"]}


def last_paid(result: dict[str, Any], login: str) -> str | None:
    """Return the day of an account's last points paid."""
    [entry] = [found for found in result["accounts"] if found["account"]["login"] == login]
    day: str | None = entry["last_paid"]
    return day


class TestFormula(unittest.TestCase):
    def test_the_formula_gives_every_rule_a_number(self) -> None:
        self.assertEqual(tuple(FORMULA), points.RULES)
        self.assertTrue(all(value >= 0 for value in FORMULA.values()))
        example = points.load_formula(EXAMPLES / "points-formula.toml")
        self.assertEqual(set(example.values()), {1})

    def test_a_formula_that_breaks_its_contract_is_refused(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "points.toml"
            path.write_text('schema = "points-formula/1"\n[points]\ncell = 10\n', encoding="utf-8")
            with self.assertRaisesRegex(points.PointsError, "breaks points-formula/1"):
                points.load_formula(path)
            path.write_text("schema = ", encoding="utf-8")
            with self.assertRaisesRegex(points.PointsError, "cannot be read"):
                points.load_formula(path)

    def test_the_guide_gives_the_numbers_of_the_formula(self) -> None:
        rows = re.findall(r"^\| `([a-z_]+)` \| (\d+) \|", GUIDE.read_text("utf-8"), re.MULTILINE)
        self.assertEqual({rule: int(number) for rule, number in rows}, FORMULA)
        self.assertEqual(len(rows), len(FORMULA))


class TestCells(unittest.TestCase):
    def test_a_cell_is_pending_at_l1_and_paid_when_a_cross_read_takes_it_to_l2(self) -> None:
        cell = History()
        cell.new()
        self.assertEqual(board(cell), {"author": (0, 10)})
        cell.review()
        result = computed(cell)
        self.assertEqual(board(cell), {"reader": (15, 0), "author": (10, 0)})
        self.assertEqual(rules(result, "author"), {"cell": (10, 0)})
        self.assertEqual(rules(result, "reader"), {"cross_read": (15, 0)})
        self.assertEqual(last_paid(result, "author"), "2027-01-20")

    def test_an_author_cross_reading_their_own_revision_earns_nothing_more(self) -> None:
        cell = History()
        cell.new()
        cell.review(account=AUTHOR)
        self.assertEqual(board(cell), {"author": (0, 10)})

    def test_an_expert_pays_the_cell_and_leaves_no_cross_read_to_pay(self) -> None:
        cell = History()
        cell.new()
        cell.review("2027-01-15", EXPERT, "expert")
        cell.review()
        self.assertEqual(board(cell), {"author": (10, 0)})

    def test_a_dual_model_reading_not_from_a_maintainer_earns_nothing_and_raises_nothing(
        self,
    ) -> None:
        cell = History()
        cell.new()
        cell.review(account=READER, role="second-model")
        cell.read("2027-01-21", maintainer=False)
        self.assertEqual(board(cell), {"author": (0, 10)})

    def test_a_maintainers_dual_model_reading_settles_the_revision_and_earns_nothing(
        self,
    ) -> None:
        cell = History()
        cell.new("2027-01-06", cited("wage-act/3", ASKER))
        cell.read("2027-01-10")
        result = computed(cell)
        self.assertEqual(board(cell), {"author": (10, 0), "asker": (3, 0)})
        self.assertEqual(rules(result, "author"), {"cell": (10, 0)})
        self.assertEqual(last_paid(result, "author"), "2027-01-10")

    def test_a_dual_model_reading_with_a_writers_model_settles_nothing(self) -> None:
        for model in ("model-a", "Claude Code with model A"):
            with self.subTest(model=model):
                cell = History()
                cell.new()
                cell.read(model=model)
                self.assertEqual(board(cell), {"author": (0, 10)})

    def test_a_cross_read_after_a_dual_model_reading_is_paid_from_its_own_day(self) -> None:
        cell = History()
        cell.new()
        cell.read("2027-01-10")
        cell.review("2027-01-20")
        cell.review("2027-01-25", SECOND)
        result = computed(cell)
        self.assertEqual(board(cell), {"reader": (15, 0), "author": (10, 0)})
        self.assertEqual(last_paid(result, "author"), "2027-01-10")
        self.assertEqual(last_paid(result, "reader"), "2027-01-20")

    def test_an_expert_before_any_cross_read_leaves_none_to_pay(self) -> None:
        cell = History()
        cell.new()
        cell.read("2027-01-10")
        cell.review("2027-01-15", EXPERT, "expert")
        cell.review("2027-01-20")
        result = computed(cell)
        self.assertEqual(board(cell), {"author": (10, 0)})
        self.assertEqual(last_paid(result, "author"), "2027-01-10")

    def test_a_dual_model_reading_withdrawn_takes_back_what_it_paid(self) -> None:
        cell = History()
        cell.new()
        reading = cell.read()
        self.assertEqual(board(cell), {"author": (10, 0)})
        cell.withdraw(reading, "2027-01-25", "other")
        self.assertEqual(board(cell), {"author": (0, 10)})

    def test_a_dual_model_reading_pays_only_for_the_revision_it_read(self) -> None:
        cell = History()
        cell.new()
        cell.read("2027-01-10")
        cell.merge("amendment", "2027-02-01", Credit("fixer", WRITER, "agent", "model-c"))
        self.assertEqual(board(cell), {"author": (10, 0), "writer": (0, 5)})
        # A refresh or an amendment that a maintainer's second model reads is paid from then.
        cell.read("2027-02-05", WRITER, "model-d")
        result = computed(cell)
        self.assertEqual(rules(result, "writer"), {"amendment": (5, 0)})
        self.assertEqual(last_paid(result, "writer"), "2027-02-05")

    def test_a_review_later_withdrawn_takes_back_what_it_paid(self) -> None:
        cell = History()
        cell.new()
        reviewed = cell.review()
        cell.withdraw(reviewed, "2027-01-25", "other")
        self.assertEqual(board(cell), {"author": (0, 10)})
        cell.review("2027-02-01", SECOND)
        result = computed(cell)
        self.assertEqual(board(cell), {"second-reader": (15, 0), "author": (10, 0)})
        self.assertEqual(last_paid(result, "author"), "2027-02-01")

    def test_a_cell_reverted_after_it_was_paid_loses_its_points(self) -> None:
        cell = History()
        merged = cell.new("2027-01-06", cited("wage-act/3", ASKER))
        cell.review()
        self.assertEqual(board(cell), {"reader": (15, 0), "author": (10, 0), "asker": (3, 0)})
        cell.withdraw(merged, "2027-02-01")
        self.assertEqual(computed(cell)["accounts"], [])

    def test_a_refresh_back_at_l1_keeps_what_was_paid_and_waits_for_its_own_review(self) -> None:
        cell = History()
        cell.new()
        cell.review()
        cell.merge("refresh", "2027-03-01", Credit("refresher", WRITER))
        self.assertEqual(board(cell), {"reader": (15, 0), "author": (10, 0), "writer": (0, 5)})
        cell.review("2027-03-10", SECOND)
        result = computed(cell)
        self.assertEqual(rules(result, "writer"), {"refresh": (5, 0)})
        self.assertEqual(rules(result, "second-reader"), {"cross_read": (15, 0)})
        self.assertEqual(last_paid(result, "writer"), "2027-03-10")

    def test_an_amendment_is_paid_as_a_refresh_is(self) -> None:
        cell = History()
        cell.new()
        cell.merge("amendment", "2027-02-01", Credit("fixer", WRITER))
        cell.review("2027-02-10", SECOND)
        self.assertEqual(rules(computed(cell), "writer"), {"amendment": (5, 0)})

    def test_a_revision_that_settles_nothing_waits_for_one_that_does(self) -> None:
        cell = History()
        cell.new(settles=False)
        cell.review(settles=False)
        self.assertEqual(board(cell), {"reader": (0, 15), "author": (0, 10)})
        cell.merge("refresh", "2027-03-01", Credit("refresher", WRITER), settles=True)
        self.assertEqual(board(cell), {"reader": (0, 15), "author": (0, 10), "writer": (0, 5)})
        cell.review("2027-03-10", SECOND)
        result = computed(cell)
        self.assertEqual(
            board(cell),
            {"reader": (15, 0), "second-reader": (15, 0), "author": (10, 0), "writer": (5, 0)},
        )
        self.assertEqual(last_paid(result, "author"), "2027-03-10")

    def test_a_scan_and_a_first_are_paid_with_the_cell(self) -> None:
        cell = History()
        cell.new("2027-01-06", cited("wage-act/3", tier="official-transcribed"))
        cell.review()
        cell.reached("first-done", "2027-01-21")
        cell.reached("completes-country", "2027-01-21")
        result = computed(cell)
        self.assertEqual(
            rules(result, "author"), {"cell": (10, 0), "scan": (5, 0), "first_done": (5, 0)}
        )
        self.assertEqual(last_paid(result, "author"), "2027-01-21")
        [author] = [entry for entry in result["accounts"] if entry["account"] == AUTHOR.record()]
        self.assertEqual(
            [entry["first"] for entry in author["firsts"]], ["first-done", "completes-country"]
        )

    def test_a_first_waits_for_the_cell_to_be_paid(self) -> None:
        cell = History()
        cell.new()
        cell.reached("first-done", "2027-01-07")
        self.assertEqual(rules(computed(cell), "author"), {"cell": (0, 10), "first_done": (0, 5)})


class TestProvisions(unittest.TestCase):
    def test_a_provision_is_paid_once_to_the_first_account_that_asked_for_it(self) -> None:
        wage = History()
        wage.new("2027-01-06", cited("wage-act/3", ASKER), cited("wage-act/4"))
        leave = History(LEAVE)
        leave.new("2027-01-08", cited("wage-act/3", READER, version="2027-01-01"))
        wage.merge(
            "refresh",
            "2027-03-01",
            Credit("refresher", WRITER),
            sources=(cited("wage-act/3", ASKER), cited("wage-act/3", READER, version="2027-01-01")),
        )
        result = computed(wage, leave)
        self.assertEqual(rules(result, "asker"), {"provision": (0, 3)})
        self.assertNotIn("reader", board(wage, leave))
        leave.review("2027-01-30", SECOND)
        result = computed(wage, leave)
        self.assertEqual(rules(result, "asker"), {"provision": (3, 0)})
        self.assertEqual(last_paid(result, "asker"), "2027-01-30")

    def test_a_provision_waits_for_a_revision_that_cites_it_and_settles(self) -> None:
        cell = History()
        cell.new("2027-01-06", cited("wage-act/3", ASKER), settles=False)
        cell.review(settles=False)
        self.assertEqual(rules(computed(cell), "asker"), {"provision": (0, 3)})

    def test_the_projects_own_imports_pay_no_one(self) -> None:
        cell = History()
        cell.new("2027-01-06", cited("wage-act/3"))
        cell.review()
        self.assertEqual(board(cell), {"reader": (15, 0), "author": (10, 0)})


class TestDisputes(unittest.TestCase):
    def test_a_dispute_is_pending_while_open_and_paid_when_upheld(self) -> None:
        cell = History()
        cell.new()
        cell.dispute(41, OPENER, "2027-01-10")
        self.assertEqual(rules(computed(cell), "opener"), {"dispute": (0, 10)})
        cell.file = ledger.decided(cell.file or {}, 41, "upheld", "2027-01-14")
        result = computed(cell)
        self.assertEqual(rules(result, "opener"), {"dispute": (10, 0)})
        self.assertEqual(last_paid(result, "opener"), "2027-01-14")

    def test_a_dispute_rejected_or_by_the_writer_earns_nothing(self) -> None:
        cell = History()
        cell.new()
        cell.dispute(41, OPENER, "2027-01-10", "rejected")
        cell.dispute(42, AUTHOR, "2027-01-10", "upheld")
        self.assertEqual(board(cell), {"author": (0, 10)})


class TestJurisdictions(unittest.TestCase):
    def test_a_source_guide_is_paid_once_for_each_jurisdiction_when_it_merged(self) -> None:
        place = Place()
        first = place.work("source-guide", AUTHOR, "2026-11-30")
        place.work("source-guide", READER, "2027-02-01")
        result = computed(place)
        self.assertEqual(board(place), {"author": (15, 0)})
        self.assertEqual(last_paid(result, "author"), "2026-11-30")
        place.withdraw(first, "2027-02-02")
        self.assertEqual(board(place), {"reader": (15, 0)})

    def test_each_interaction_record_that_stands_is_paid(self) -> None:
        place = Place()
        place.work("interaction-record", WRITER, "2027-01-05")
        reverted = place.work("interaction-record", WRITER, "2027-01-06")
        place.work("interaction-record", WRITER, "2027-01-07")
        place.withdraw(reverted, "2027-01-08")
        self.assertEqual(board(place), {"writer": (10, 0)})

    def test_a_batch_of_findings_is_paid_when_it_merged_and_once_more_for_a_misreading(
        self,
    ) -> None:
        place = Place()
        place.work("finding-check", READER, "2027-02-01", batch=Answers(7, 19, 0, 1))
        self.assertEqual(rules(computed(place), "reader"), {"finding_check": (1, 0)})
        merged = place.work("finding-check", READER, "2027-02-03", batch=Answers(8, 17, 3, 0))
        paid = computed(place)
        self.assertEqual(rules(paid, "reader"), {"finding_check": (2, 0), "misreading": (3, 0)})
        self.assertEqual(last_paid(paid, "reader"), "2027-02-03")
        place.withdraw(merged, "2027-02-04")
        self.assertEqual(rules(computed(place), "reader"), {"finding_check": (1, 0)})

    def test_an_importer_is_paid_once_per_publisher_when_a_cell_citing_its_texts_settles(
        self,
    ) -> None:
        place = Place()
        place.work("importer", WRITER, "2026-12-02", PUBLISHER)
        place.work("importer", READER, "2026-12-05", PUBLISHER)
        before = History()
        before.new("2027-01-06", cited("wage-act/3", fetched="2026-12-01T09:00:00Z"))
        before.review()
        typed = History(LEAVE)
        typed.new("2027-01-06", cited("leave-act/1", fetched=None))
        typed.review()
        self.assertEqual(rules(computed(place, before, typed), "writer"), {"importer": (0, 30)})
        self.assertNotIn("importer", rules(computed(place, before, typed), "reader"))
        later = History("AA:labor.working-time")
        later.new("2027-02-01", cited("time-act/2", fetched="2026-12-09T09:00:00Z"))
        later.review("2027-02-12", SECOND)
        result = computed(place, before, typed, later)
        self.assertEqual(rules(result, "writer"), {"importer": (30, 0)})
        self.assertEqual(last_paid(result, "writer"), "2027-02-12")


class TestBoard(unittest.TestCase):
    def test_accounts_are_ordered_by_points_paid_then_by_who_reached_them_first(self) -> None:
        aa, bb = Place("AA"), Place("BB")
        aa.work("source-guide", WRITER, "2027-01-20")
        aa.work("interaction-record", WRITER, "2027-01-05")
        aa.work("interaction-record", WRITER, "2027-01-06")
        bb.work("source-guide", READER, "2027-01-10")
        bb.work("interaction-record", READER, "2027-01-01")
        bb.work("interaction-record", READER, "2027-01-02")
        bb.work("interaction-record", EXPERT, "2027-01-03")
        bb.work("interaction-record", SECOND, "2027-01-03")
        cell = History()
        cell.new()
        result = computed(aa, bb, cell)
        order = [
            (entry["account"]["login"], entry["rank"], entry["paid"], entry["pending"])
            for entry in result["accounts"]
        ]
        self.assertEqual(
            order,
            [
                ("reader", 1, 25, 0),
                ("writer", 1, 25, 0),
                ("expert", 3, 5, 0),
                ("second-reader", 3, 5, 0),
                ("author", 5, 0, 10),
            ],
        )

    def test_the_same_files_give_the_same_points(self) -> None:
        cell = History()
        cell.new("2027-01-06", cited("wage-act/3", ASKER))
        cell.review()
        place = Place()
        place.work("source-guide", AUTHOR, "2026-11-30", agent="agent", model="model-b")
        given = files(cell, place)
        backwards = dict(reversed(list(given.items())))
        first = points.compute(given, FORMULA, "ab" * 20)
        self.assertEqual(
            points.dumps(first), points.dumps(points.compute(backwards, FORMULA, "ab" * 20))
        )
        self.assertEqual(first["ledger_commit"], "ab" * 20)
        self.assertEqual(first["formula"], FORMULA)

    def test_each_agent_and_model_named_is_counted(self) -> None:
        cell = History()
        cell.new()
        other = History(LEAVE)
        other.new()
        place = Place()
        place.work("source-guide", AUTHOR, "2026-11-30", agent="agent", model="model-b")
        reverted = place.work("interaction-record", AUTHOR, "2026-12-01", agent="x", model="y")
        place.withdraw(reverted, "2026-12-02")
        [author] = computed(cell, other, place)["accounts"]
        self.assertEqual(
            author["models"],
            [
                {"agent": "agent", "model": "model-a", "entries": 2},
                {"agent": "agent", "model": "model-b", "entries": 1},
            ],
        )

    def test_the_login_shown_is_the_last_the_ledger_records(self) -> None:
        cell = History()
        cell.new()
        place = Place()
        place.work("source-guide", Account(AUTHOR.account_id, "renamed"), "2027-02-01")
        [author] = computed(cell, place)["accounts"]
        self.assertEqual(author["account"], {"account_id": AUTHOR.account_id, "login": "renamed"})

    def test_invented_places_earn_nothing(self) -> None:
        cell = History("ZZ:labor.minimum-wage")
        cell.new()
        cell.review()
        place = Place("ZZ")
        place.work("source-guide", AUTHOR, "2026-11-30")
        self.assertEqual(computed(cell, place)["accounts"], [])

    def test_the_example_is_what_the_ledger_examples_give(self) -> None:
        example = json.loads((EXAMPLES / "points.json").read_text(encoding="utf-8"))
        given = {
            "cells/ZZ/labor.minimum-wage.json": json.loads(
                (EXAMPLES / "ledger.json").read_text(encoding="utf-8")
            ),
            "jurisdictions/ZZ.json": json.loads(
                (EXAMPLES / "ledger-jurisdiction.json").read_text(encoding="utf-8")
            ),
        }
        result = points.compute(given, FORMULA, None, invented=lambda _: False)
        self.assertEqual({**result, "fixture": example["fixture"]}, example)


class TestFolder(unittest.TestCase):
    def test_a_folder_that_holds_the_ledger_is_read_and_checked(self) -> None:
        cell = History()
        cell.new()
        place = Place()
        place.work("source-guide", AUTHOR, "2026-11-30")
        given = files(cell, place)
        with tempfile.TemporaryDirectory() as name:
            folder = Path(name)
            write_folder(folder, given)
            self.assertEqual(points.read_folder(folder), given)
            (folder / "cells" / "AA" / "labor.annual-leave.json").write_text(
                ledger.dumps(cell.file or {}), encoding="utf-8"
            )
            with self.assertRaises(LedgerError):
                points.read_folder(folder)

    def test_an_empty_folder_gives_no_points(self) -> None:
        with tempfile.TemporaryDirectory() as name:
            self.assertEqual(points.read_folder(Path(name)), {})
            self.assertEqual(points.compute({}, FORMULA, None)["accounts"], [])


def write_folder(folder: Path, given: dict[str, dict[str, Any]]) -> None:
    """Write the ledger branch's files into a folder."""
    for path, record in given.items():
        (folder / path).parent.mkdir(parents=True, exist_ok=True)
        (folder / path).write_text(ledger.dumps(record), encoding="utf-8")


class TestCommand(unittest.TestCase):
    def setUp(self) -> None:
        self.temporary = tempfile.TemporaryDirectory()
        self.base = Path(self.temporary.name)
        cell = History()
        cell.new()
        cell.review()
        cell.merge("refresh", "2027-03-01", Credit("refresher", WRITER, "agent", "model-c"))
        cell.reached("first-done", "2027-01-21")
        self.given = files(cell)

    def tearDown(self) -> None:
        self.temporary.cleanup()

    def owl(self, *arguments: str) -> tuple[int, str, str]:
        output, errors = io.StringIO(), io.StringIO()
        with contextlib.redirect_stdout(output), contextlib.redirect_stderr(errors):
            status = cli.main(["--root", str(self.base / "repo"), "points", *arguments])
        return status, output.getvalue(), errors.getvalue()

    def test_without_a_ledger_branch_it_says_so_and_fails_nothing(self) -> None:
        init(self.base / "repo")
        status, output, _ = self.owl()
        self.assertEqual(status, 0)
        self.assertIn("There is no local ledger branch", output)

    def test_an_account_is_shown_with_each_payment_and_why(self) -> None:
        write_folder(self.base / "ledger", self.given)
        status, output, _ = self.owl("WRITER", "--ledger", str(self.base / "ledger"))
        self.assertEqual(status, 0)
        self.assertEqual(
            output.splitlines(),
            [
                "writer (account 1003): 0 points paid, 5 pending; place 3",
                "    5  refresh: refreshed AA:labor.minimum-wage, revision 2; "
                "pending: waits for the revision, or a later one, to be settled at L2",
                "  named: agent with model-c, in 1 entries",
                f"From the ledger in {self.base / 'ledger'}, with the formula of "
                "tools/points.toml.",
            ],
        )
        status, output, _ = self.owl("1001", "--ledger", str(self.base / "ledger"))
        self.assertIn("    5  first_done: AA:labor.minimum-wage was the first cell done", output)
        self.assertIn("  first: first-done, AA:labor.minimum-wage revision 1, 2027-01-21", output)
        status, output, _ = self.owl("nobody", "--ledger", str(self.base / "ledger"))
        self.assertEqual(status, 0)
        self.assertIn("nobody has no points in the ledger", output)

    def test_the_board_is_read_from_the_local_ledger_branch(self) -> None:
        root = init(self.base / "repo")
        commit(root, {"README.md": "main\n"}, "chore: start")
        git(root, "branch", "ledger")
        written = ledger.commit(root, self.given, "ledger: AA:labor.minimum-wage")
        status, output, _ = self.owl()
        self.assertEqual(status, 0)
        self.assertEqual(
            output.splitlines(),
            [
                "place    paid  pending  account",
                "    1      15        0  reader",
                "    1      15        0  author",
                "    3       0        5  writer",
                f"From the local ledger branch at {written}, with the formula of "
                "tools/points.toml.",
            ],
        )

    def test_a_ledger_that_breaks_a_rule_fails(self) -> None:
        folder = self.base / "ledger"
        write_folder(folder, self.given)
        (folder / "cells" / "AA" / "labor.annual-leave.json").write_text(
            ledger.dumps(next(iter(self.given.values()))), encoding="utf-8"
        )
        status, _, errors = self.owl("--ledger", str(folder))
        self.assertEqual(status, cli.FAILED)
        self.assertIn("owl points:", errors)
        status, _, errors = self.owl("--ledger", str(self.base / "nowhere"))
        self.assertEqual(status, cli.FAILED)
        self.assertIn("is not a folder", errors)


if __name__ == "__main__":
    unittest.main()
