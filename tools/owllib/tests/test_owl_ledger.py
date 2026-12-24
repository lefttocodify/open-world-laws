"""Tests of the ledger writer: each change's effect on a ledger file, and the branch."""

from __future__ import annotations

import copy
import dataclasses
import json
import sys
import tempfile
import unittest
from collections.abc import Callable
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import ledger
from owllib.ledger import Account, Cited, Credit, Dispute, First, LedgerError, Merge, Work
from owllib.tests.owl_testing import TOOLS, commit, git, init

EXAMPLE = TOOLS / "schemas" / "examples" / "ledger.json"
JURISDICTION_EXAMPLE = TOOLS / "schemas" / "examples" / "ledger-jurisdiction.json"
CELL = "ZZ:labor.minimum-wage"
TEXTS = "82fc4de1e09ea3b97150933a5ac86d7c1c0a1284"
NEWER_TEXTS = "8d45e8f2c8b5696e6c7ec89016a68c0ea232d263"
NEW_COMMIT = "3e04bb15e3c7241ad6192a3f8488202f8967123e"
REVIEW_COMMIT = "c4a1f0e2d3b5968778695a4b3c2d1e0f9a8b7c6d"
REFRESH_COMMIT = "a" * 40
REVERT = "f" * 40
AUTHOR = Account(9000000001, "zz-author")
READER = Account(9000000002, "zz-reviewer")
EXPERT = Account(9000000003, "zz-expert")
ASKER = Account(9000000004, "zz-reader")
PUBLISHER = "Zedland Office of Legislation"


def cited(provision: str, requested_by: Account | None = None) -> Cited:
    """Return a snapshot of Zedland's wage act, as the mirror records it."""
    return Cited(
        "ZZ",
        provision,
        "2026-01-01",
        "en",
        PUBLISHER,
        "official",
        "2026-12-09T09:00:00Z",
        requested_by,
    )


BASE = Merge(CELL, None, NEW_COMMIT, "2027-01-06T10:31:05Z", TEXTS, (), settles=True)


def merge(change: str | None, *given: Credit, **fields: Any) -> Merge:  # noqa: ANN401
    """Return a merge of the cell with the given credit, and any field changed."""
    return dataclasses.replace(BASE, change=change, credits=given, **fields)


def review(*given: Credit, at: str = "2027-01-20T09:12:40Z", **fields: Any) -> Merge:  # noqa: ANN401
    """Return the merge of a review of the cell, with its own commit."""
    return merge(None, *given, merged_at=at, commit=fields.pop("commit", REVIEW_COMMIT), **fields)


def new_cell(*sources: Cited) -> dict[str, Any]:
    """Return the ledger file of a cell just merged by its author."""
    return ledger.record(
        None,
        merge(
            "new",
            Credit("author", AUTHOR, "example-agent", "example-model-a"),
            sources=sources,
        ),
    )


def cross_read() -> dict[str, Any]:
    """Return the ledger file of the cell after a second person's cross-read."""
    return ledger.record(new_cell(), review(Credit("reviewer", READER)))


# A model other than the author's `example-model-a`, and one that may be it.
OTHER_MODEL = "Claude Code with example-model-b"
SAME_MODEL = "Claude Code with Example Model A"


def reading(model: str | None = OTHER_MODEL, *, maintainer: bool = True) -> Credit:
    """Return the credit of a dual-model reading from the author's account."""
    return Credit("second-model", AUTHOR, "Claude Code", model, maintainer)


def refreshed() -> dict[str, Any]:
    """Return the ledger file of the cross-read cell after a refresh by its reviewer."""
    return ledger.record(
        cross_read(),
        merge(
            "refresh",
            Credit("refresher", READER),
            merged_at="2027-07-02T08:00:00Z",
            commit=REFRESH_COMMIT,
            review_due="2028-07-02",
        ),
    )


class TestRecord(unittest.TestCase):
    def test_the_example_keeps_every_rule(self) -> None:
        record = ledger.read(EXAMPLE.read_text(encoding="utf-8"))
        self.assertEqual(record["cell"], CELL)
        self.assertEqual(ledger.path_for(CELL), "cells/ZZ/labor.minimum-wage.json")
        self.assertEqual(ledger.path_for("US-WA/seattle:a.b"), "cells/US-WA/seattle/a.b.json")

    def test_a_new_cell_starts_at_one_reading(self) -> None:
        record = new_cell()
        self.assertEqual((record["revision"], record["level"]), (1, "L1"))
        self.assertEqual(record["revisions"][0]["change"], "new")
        self.assertEqual(record["last_checked"], "2027-01-06T10:31:05Z")
        self.assertEqual(record["texts_commit"], TEXTS)
        self.assertEqual((record["disputes"], record["firsts"]), ([], []))
        self.assertEqual(
            record["contributors"],
            [
                {
                    "role": "author",
                    "account": {"account_id": AUTHOR.account_id, "login": "zz-author"},
                    "revision": 1,
                    "commit": NEW_COMMIT,
                    "agent": "example-agent",
                    "model": "example-model-a",
                    "date": "2027-01-06",
                    "withdrawn": None,
                }
            ],
        )
        self.assertEqual(ledger.read(ledger.dumps(record)), record)

    def test_a_revision_records_its_sources_sorted_and_whether_it_settles(self) -> None:
        record = new_cell(cited("wage-act/4"), cited("wage-act/3", ASKER))
        revision = record["revisions"][0]
        self.assertEqual(
            [source["provision"] for source in revision["sources"]], ["wage-act/3", "wage-act/4"]
        )
        self.assertEqual(
            revision["sources"][0]["requested_by"], {"account_id": 9000000004, "login": "zz-reader"}
        )
        self.assertIsNone(revision["sources"][1]["requested_by"])
        self.assertIs(revision["settles"], True)
        self.assertIsNone(revision["withdrawn"])
        with self.assertRaisesRegex(LedgerError, "each snapshot once"):
            new_cell(cited("wage-act/3"), cited("wage-act/3", ASKER))

    def test_a_review_records_again_whether_the_revision_settles(self) -> None:
        reviewed = ledger.record(new_cell(), review(Credit("reviewer", READER), settles=False))
        self.assertIs(reviewed["revisions"][0]["settles"], False)
        self.assertEqual(reviewed["contributors"][-1]["commit"], REVIEW_COMMIT)
        with self.assertRaisesRegex(LedgerError, "brings none"):
            ledger.record(new_cell(), review(Credit("reviewer", READER), sources=(cited("a"),)))

    def test_a_cross_read_by_someone_else_reaches_l2(self) -> None:
        reviewed = cross_read()
        self.assertEqual((reviewed["revision"], reviewed["level"]), (1, "L2"))
        self.assertEqual(reviewed["revisions"][0]["level"], "L2")
        self.assertEqual(reviewed["contributors"][-1]["role"], "reviewer")

    def test_the_author_cannot_cross_read_their_own_revision(self) -> None:
        reviewed = ledger.record(new_cell(), review(Credit("reviewer", AUTHOR)))
        self.assertEqual(reviewed["level"], "L1")
        self.assertEqual(len(reviewed["contributors"]), 2)

    def test_a_dual_model_reading_from_another_account_gives_no_level(self) -> None:
        read = ledger.record(new_cell(), review(Credit("second-model", AUTHOR)))
        self.assertEqual((read["revision"], read["level"]), (1, "L1"))
        self.assertEqual(read["contributors"][-1]["role"], "second-model")
        self.assertIs(read["contributors"][-1]["raises"], False)
        # Even with a model other than the author's: only a maintainer's reading raises.
        other = ledger.record(new_cell(), review(reading(OTHER_MODEL, maintainer=False)))
        self.assertEqual(other["level"], "L1")
        self.assertIs(other["contributors"][-1]["raises"], False)

    def test_a_review_credits_no_writer(self) -> None:
        with self.assertRaisesRegex(ledger.LedgerError, "a review credits reviewers, experts"):
            ledger.record(new_cell(), review(Credit("fixer", READER)))

    def test_an_expert_reaches_l3_and_a_level_never_goes_down(self) -> None:
        expert = ledger.record(
            new_cell(), review(Credit("expert", EXPERT), at="2027-02-01T00:00:00Z")
        )
        self.assertEqual(expert["level"], "L3")
        later = ledger.record(
            expert,
            review(Credit("reviewer", READER), at="2027-02-02T00:00:00Z", commit="b" * 40),
        )
        self.assertEqual(later["level"], "L3")

    def test_a_refresh_starts_a_new_revision_at_l1(self) -> None:
        record = refreshed()
        self.assertEqual((record["revision"], record["level"]), (2, "L1"))
        self.assertEqual([entry["level"] for entry in record["revisions"]], ["L2", "L1"])
        self.assertEqual(record["review_due"], "2028-07-02")
        self.assertEqual(record["contributors"][-1]["commit"], REFRESH_COMMIT)
        # The refresher wrote revision 2, so their cross-read of it does not count.
        again = ledger.record(
            record, review(Credit("reviewer", READER), at="2027-07-03T08:00:00Z", commit="b" * 40)
        )
        self.assertEqual(again["level"], "L1")
        crossed = ledger.record(
            record, review(Credit("reviewer", AUTHOR), at="2027-07-03T08:00:00Z", commit="b" * 40)
        )
        self.assertEqual(crossed["level"], "L2")

    def test_an_amendment_records_its_correction(self) -> None:
        amended = ledger.record(
            new_cell(),
            merge(
                "amendment",
                Credit("fixer", READER),
                merged_at="2027-03-01T00:00:00Z",
                commit=REFRESH_COMMIT,
                correction="The apprentice rate applies from the first day.",
            ),
        )
        self.assertEqual(amended["revisions"][-1]["change"], "amendment")
        self.assertEqual(
            amended["revisions"][-1]["correction"],
            "The apprentice rate applies from the first day.",
        )

    def test_merges_that_do_not_fit_the_history_are_refused(self) -> None:
        record = new_cell()
        refused = {
            "new twice": (
                record,
                merge("new", Credit("author", READER), merged_at="2027-02-01T00:00:00Z"),
            ),
            "review of nothing": (None, merge(None, Credit("reviewer", READER))),
            "refresh of nothing": (None, merge("refresh", Credit("refresher", READER))),
            "review in a revision": (
                record,
                merge("refresh", Credit("refresher", READER), Credit("reviewer", AUTHOR)),
            ),
            "author in a review": (record, merge(None, Credit("author", READER))),
            "unknown change": (record, merge("rewrite", Credit("fixer", READER))),
            "unknown role": (record, merge("refresh", Credit("owner", READER))),
            "another cell": (
                record,
                merge(None, Credit("reviewer", READER), cell="ZZ/harbour:labor.minimum-wage"),
            ),
            "before the last check": (
                record,
                merge(None, Credit("reviewer", READER), merged_at="2027-01-01T00:00:00Z"),
            ),
            "no credit": (record, merge(None)),
            "not a cell": (None, merge("new", Credit("author", AUTHOR), cell="../ZZ:x.y")),
        }
        for name, (previous, change) in refused.items():
            with self.subTest(name), self.assertRaises(LedgerError):
                ledger.record(previous, change)

    def test_a_check_moves_only_freshness(self) -> None:
        record = new_cell()
        later = ledger.checked(record, NEWER_TEXTS, "2027-02-01T00:00:00Z")
        self.assertEqual(later["texts_commit"], NEWER_TEXTS)
        self.assertEqual(later["last_checked"], "2027-02-01T00:00:00Z")
        self.assertEqual(
            {
                key: value
                for key, value in later.items()
                if key not in ("texts_commit", "last_checked")
            },
            {
                key: value
                for key, value in record.items()
                if key not in ("texts_commit", "last_checked")
            },
        )
        with self.assertRaises(LedgerError):
            ledger.checked(record, NEWER_TEXTS, "2026-12-31T00:00:00Z")

    def test_broken_files_are_refused(self) -> None:
        example = json.loads(EXAMPLE.read_text(encoding="utf-8"))
        names = (
            "numbering", "revision", "level", "credit", "second new", "order", "schema",
            "reviews", "writer's commit", "half withdrawn", "withdrawn early", "sources",
            "dispute twice", "dispute of nothing", "open and decided", "decided early",
            "checked early", "first twice", "first of nothing",
        )  # fmt: skip
        broken = {name: copy.deepcopy(example) for name in names}
        broken["numbering"]["revisions"][0]["revision"] = 2
        broken["numbering"]["revision"] = 2
        broken["revision"]["revision"] = 2
        broken["level"]["level"] = "L3"
        broken["credit"]["contributors"][0]["revision"] = 2
        second = copy.deepcopy(example["revisions"][0])
        second.update(revision=2, merged_at="2027-02-01T00:00:00Z")
        broken["second new"]["revisions"].append(second)
        broken["second new"]["revision"] = 2
        earlier = copy.deepcopy(example["revisions"][0])
        earlier.update(revision=2, merged_at="2026-01-01T00:00:00Z", change="refresh")
        broken["order"]["revisions"].append(earlier)
        broken["order"]["revision"] = 2
        broken["schema"]["schema"] = "ledger/2"
        # The cross-read is the only review that raises revision 1.
        broken["reviews"]["contributors"].pop()
        broken["writer's commit"]["contributors"][0]["commit"] = REVIEW_COMMIT
        withdrawal = {"date": "2027-03-01", "commit": REVERT, "reason": "other"}
        broken["half withdrawn"]["contributors"][0]["withdrawn"] = withdrawal
        broken["withdrawn early"]["contributors"][-1]["withdrawn"] = {
            **withdrawal,
            "date": "2027-01-19",
        }
        broken["withdrawn early"]["revisions"][0]["level"] = "L1"
        broken["withdrawn early"]["level"] = "L1"
        broken["sources"]["revisions"][0]["sources"].reverse()
        broken["dispute twice"]["disputes"].append(copy.deepcopy(example["disputes"][0]))
        broken["dispute of nothing"]["disputes"][0]["revision"] = 2
        broken["open and decided"]["disputes"][0]["outcome"] = "open"
        broken["decided early"]["disputes"][0]["decided"] = "2027-01-24"
        broken["checked early"]["disputes"][0]["checked"] = "2027-01-05"
        first = {"first": "first-done", "revision": 1, "date": "2027-01-20"}
        broken["first twice"]["firsts"] = [first, first]
        broken["first of nothing"]["firsts"] = [{**first, "revision": 2}]
        for name, record in broken.items():
            with self.subTest(name):
                self.assertTrue(ledger.problems(record))
                with self.assertRaises(LedgerError):
                    ledger.read(json.dumps(record))
        with self.assertRaises(LedgerError):
            ledger.read("[]")
        with self.assertRaises(LedgerError):
            ledger.read("{")


def revised(
    record: dict[str, Any], change: str, writer: Credit, at: str, made: str
) -> dict[str, Any]:
    """Return a cell's ledger file after a refresh or an amendment by the given writer."""
    return ledger.record(record, merge(change, writer, merged_at=at, commit=made))


def undecided_reading() -> dict[str, Any]:
    """Return the file of a cell read by a maintainer's second model, as the trusted stage
    recorded it before it decided whether a dual-model reading raises its revision."""
    old = ledger.record(new_cell(), review(reading()))
    del old["contributors"][-1]["raises"]
    old["revisions"][0]["level"] = old["level"] = "L1"
    return old


class TestDualModel(unittest.TestCase):
    def test_a_model_is_compared_by_its_words(self) -> None:
        words = ledger.model_words
        self.assertEqual(
            words("Claude Code with Claude Fable 5.2"),
            ("claude", "code", "with", "claude", "fable", "5", "2"),
        )
        for unrecorded in (None, "", "  ", "—"):
            with self.subTest(unrecorded=unrecorded):
                self.assertEqual(words(unrecorded), ())
        may_be = {
            ("Claude Code with Claude Opus 5.5", "Claude Opus 5.5"): True,
            ("claude-opus-5-5", "Claude Opus 5.5"): True,
            ("Opus 5.5", "Claude Opus 5.5"): True,
            ("Claude Opus 5", "Claude Opus 5.5"): True,
            ("Claude Opus 5.5", "Claude Opus 5.5"): True,
            ("Claude Code with Claude Fable 5.2", "Claude Opus 5.5"): False,
            ("Claude Opus 5.6", "Claude Opus 5.5"): False,
            ("Claude Opus 5.5 Codex", "Claude Opus 5.6"): False,
        }
        for (one, other), expected in may_be.items():
            with self.subTest(one=one, other=other):
                self.assertIs(ledger.may_be_same(words(one), words(other)), expected)
                self.assertIs(ledger.may_be_same(words(other), words(one)), expected)

    def test_a_maintainers_reading_with_another_model_reaches_l2(self) -> None:
        read = ledger.record(new_cell(), review(reading()))
        self.assertEqual((read["revision"], read["level"]), (1, "L2"))
        self.assertEqual(read["revisions"][0]["level"], "L2")
        entry = read["contributors"][-1]
        self.assertEqual((entry["role"], entry["raises"]), ("second-model", True))
        self.assertEqual(ledger.raising(read, 1), [entry])
        self.assertEqual(ledger.read(ledger.dumps(read)), read)
        # A cross-read after it keeps the level, and an expert's review still reaches L3.
        crossed = ledger.record(read, review(Credit("reviewer", READER), commit="b" * 40))
        self.assertEqual(crossed["level"], "L2")
        self.assertEqual(len(ledger.raising(crossed, 1)), 2)
        expert = ledger.record(
            crossed,
            review(Credit("expert", EXPERT), at="2027-02-01T00:00:00Z", commit="c" * 40),
        )
        self.assertEqual(expert["level"], "L3")

    def test_a_model_that_may_be_the_writers_raises_nothing(self) -> None:
        for model in ("example-model-a", "EXAMPLE_MODEL_A", SAME_MODEL, "model a"):
            with self.subTest(model=model):
                read = ledger.record(new_cell(), review(reading(model)))
                self.assertEqual(read["level"], "L1")
                self.assertIs(read["contributors"][-1]["raises"], False)

    def test_a_model_not_recorded_raises_nothing(self) -> None:
        for model in (None, "—"):
            with self.subTest(reader=model):
                read = ledger.record(new_cell(), review(reading(model)))
                self.assertEqual(read["level"], "L1")
                self.assertIs(read["contributors"][-1]["raises"], False)
        unstated = ledger.record(None, merge("new", Credit("author", AUTHOR, "example-agent")))
        read = ledger.record(unstated, review(reading()))
        self.assertEqual(read["level"], "L1")
        self.assertIs(read["contributors"][-1]["raises"], False)

    def test_every_writer_of_the_cell_up_to_the_revision_counts(self) -> None:
        fixed = revised(
            new_cell(),
            "amendment",
            Credit("fixer", READER, None, "example-model-c"),
            "2027-03-01T00:00:00Z",
            REFRESH_COMMIT,
        )
        at = "2027-03-02T00:00:00Z"
        for model, raises in (
            ("example-model-c", False),  # the fixer's, who wrote revision 2
            ("example-model-a", False),  # the author's, who wrote revision 1
            ("example-model-b", True),
        ):
            with self.subTest(model=model):
                read = ledger.record(fixed, review(reading(model), at=at, commit="b" * 40))
                self.assertIs(read["contributors"][-1]["raises"], raises)
                self.assertEqual(read["revision"], 2)
                self.assertEqual(read["level"], "L2" if raises else "L1")
                self.assertEqual(read["revisions"][0]["level"], "L1")

    def test_the_writer_of_a_withdrawn_revision_does_not_count(self) -> None:
        refresh = revised(
            new_cell(),
            "refresh",
            Credit("refresher", READER, None, "example-model-b"),
            "2027-03-01T00:00:00Z",
            REFRESH_COMMIT,
        )
        reverted = ledger.withdrawn(refresh, REFRESH_COMMIT, REVERT, "2027-03-02", "other")
        fixed = revised(
            reverted,
            "amendment",
            Credit("fixer", AUTHOR, None, "example-model-c"),
            "2027-03-03T00:00:00Z",
            "d" * 40,
        )
        at = "2027-03-04T00:00:00Z"
        for model, raises in (("example-model-b", True), ("example-model-a", False)):
            with self.subTest(model=model):
                read = ledger.record(fixed, review(reading(model), at=at, commit="b" * 40))
                self.assertEqual(read["revision"], 3)
                self.assertIs(read["contributors"][-1]["raises"], raises)
                self.assertEqual(read["level"], "L2" if raises else "L1")

    def test_withdrawing_the_reading_takes_the_level_back(self) -> None:
        read = ledger.record(new_cell(), review(reading()))
        record = ledger.withdrawn(read, REVIEW_COMMIT, REVERT, "2027-02-01", "other")
        self.assertEqual((record["revision"], record["level"]), (1, "L1"))
        self.assertEqual(ledger.raising(record, 1), [])
        self.assertIs(record["contributors"][-1]["raises"], True)

    def test_a_reading_raises_only_the_revision_it_read(self) -> None:
        read = ledger.record(new_cell(), review(reading()))
        amended = revised(
            read,
            "amendment",
            Credit("fixer", AUTHOR, None, "example-model-a"),
            "2027-03-01T00:00:00Z",
            REFRESH_COMMIT,
        )
        self.assertEqual((amended["revision"], amended["level"]), (2, "L1"))
        self.assertEqual([entry["level"] for entry in amended["revisions"]], ["L2", "L1"])
        self.assertEqual(ledger.raising(amended, 2), [])

    def test_a_file_whose_raises_the_file_does_not_bear_out_is_refused(self) -> None:
        read = ledger.record(new_cell(), review(reading()))
        self.assertEqual(ledger.problems(read), [])
        broken = {
            name: copy.deepcopy(read)
            for name in ("on a writer", "on a cross-read", "same model", "unrecorded", "writer's")
        }
        broken["on a writer"]["contributors"][0]["raises"] = False
        broken["on a cross-read"]["contributors"].append(
            {
                **copy.deepcopy(read["contributors"][-1]),
                "role": "reviewer",
                "account": {"account_id": READER.account_id, "login": READER.login},
                "commit": "b" * 40,
            }
        )
        broken["same model"]["contributors"][-1]["model"] = SAME_MODEL
        broken["unrecorded"]["contributors"][-1]["model"] = None
        broken["writer's"]["contributors"][0]["model"] = None
        for name, record in broken.items():
            with self.subTest(name):
                self.assertTrue(ledger.problems(record))
                with self.assertRaises(LedgerError):
                    ledger.read(json.dumps(record))
        # A reading that raises nothing needs no model: the rule fails closed.
        closed = copy.deepcopy(broken["same model"])
        closed["contributors"][-1]["raises"] = False
        closed["revisions"][0]["level"] = closed["level"] = "L1"
        self.assertEqual(ledger.problems(closed), [])

    def test_a_reading_recorded_before_the_rule_is_decided_once(self) -> None:
        old = undecided_reading()
        self.assertEqual(ledger.problems(old), [])
        self.assertEqual(ledger.undecided_readings(old), [old["contributors"][-1]])
        asked: list[str] = []

        def was(answer: bool | None) -> Callable[[Any], bool | None]:
            def maintainer(entry: Any) -> bool | None:  # noqa: ANN401
                asked.append(entry["commit"])
                return answer

            return maintainer

        raised = ledger.readings_decided(old, was(True))
        self.assertEqual((raised["level"], raised["revisions"][0]["level"]), ("L2", "L2"))
        self.assertIs(raised["contributors"][-1]["raises"], True)
        self.assertEqual(ledger.undecided_readings(raised), [])
        not_raised = ledger.readings_decided(old, was(False))
        self.assertEqual(not_raised["level"], "L1")
        self.assertIs(not_raised["contributors"][-1]["raises"], False)
        unknown = ledger.readings_decided(old, was(None))
        self.assertEqual(unknown, old)
        self.assertEqual(asked, [REVIEW_COMMIT] * 3)
        # A reading decided already is left as it is, and nobody is asked again.
        self.assertEqual(ledger.readings_decided(raised, was(False)), raised)
        self.assertEqual(len(asked), 3)
        # The same rule as a reading's merge: a model that may be the author's raises nothing.
        same = copy.deepcopy(old)
        same["contributors"][-1]["model"] = SAME_MODEL
        self.assertIs(ledger.readings_decided(same, was(True))["contributors"][-1]["raises"], False)


class TestReviewFolder(unittest.TestCase):
    """The folder under the cell's reviews/ that a review's entry names, by its number."""

    def test_a_review_names_its_folder(self) -> None:
        record = ledger.record(new_cell(), review(Credit("reviewer", READER, review=14)))
        author, reviewer = record["contributors"]
        self.assertEqual(reviewer["review"], 14)
        self.assertNotIn("review", author)
        read = ledger.record(
            new_cell(), review(dataclasses.replace(reading(), review=12), commit="b" * 40)
        )
        self.assertEqual(
            (read["contributors"][-1]["raises"], read["contributors"][-1]["review"]), (True, 12)
        )
        self.assertEqual(ledger.problems(record), [])
        self.assertEqual(ledger.unnumbered_reviews(record), [])

    def test_only_a_reviews_entry_names_a_folder_by_a_number_above_zero(self) -> None:
        with self.assertRaisesRegex(LedgerError, "only a review's entry names"):
            ledger.record(None, merge("new", Credit("author", AUTHOR, review=3)))
        named = cross_read()
        for value in (0, -2, True, "14", 1.5, None):
            broken = copy.deepcopy(named)
            broken["contributors"][-1]["review"] = value
            with self.subTest(value=value):
                self.assertTrue(ledger.problems(broken))
                with self.assertRaises(LedgerError):
                    ledger.read(json.dumps(broken))

    def test_two_entries_name_one_folder_only_after_a_revert(self) -> None:
        first = ledger.record(new_cell(), review(Credit("reviewer", READER, review=14)))
        again = review(Credit("reviewer", READER, review=14), at="2027-02-10T09:00:00Z")
        twice = dataclasses.replace(again, commit="b" * 40)
        with self.assertRaisesRegex(LedgerError, "2 entries name reviews/14"):
            ledger.record(first, twice)
        other = dataclasses.replace(twice, credits=(Credit("reviewer", EXPERT, review=14),))
        with self.assertRaisesRegex(LedgerError, "2 entries name reviews/14"):
            ledger.record(first, other)
        # A maintainer reverted the review's merge, and it merged again: the same review.
        reverted = ledger.withdrawn(first, REVIEW_COMMIT, REVERT, "2027-02-01", "other")
        merged_again = ledger.record(reverted, twice)
        numbers = [entry.get("review") for entry in merged_again["contributors"]]
        self.assertEqual(numbers, [None, 14, 14])
        self.assertEqual(merged_again["level"], "L2")
        # Not in another role, and not by another account, even after the revert.
        for credit in (Credit("expert", READER, review=14), Credit("reviewer", EXPERT, review=14)):
            with self.subTest(credit.role, account=credit.account.login):
                late = dataclasses.replace(twice, credits=(credit,))
                with self.assertRaisesRegex(LedgerError, "2 entries name reviews/14"):
                    ledger.record(reverted, late)

    def test_reviews_recorded_without_a_folder_are_given_one_once(self) -> None:
        old = cross_read()
        self.assertNotIn("review", old["contributors"][-1])
        self.assertEqual(ledger.unnumbered_reviews(old), [old["contributors"][-1]])
        named = ledger.reviews_numbered(old, {REVIEW_COMMIT: 14, NEW_COMMIT: 3})
        self.assertEqual([entry.get("review") for entry in named["contributors"]], [None, 14])
        self.assertEqual({**named, "contributors": old["contributors"]}, old)
        self.assertEqual(ledger.unnumbered_reviews(named), [])
        # A folder named already stays, and an entry whose folder is not given stays without.
        self.assertEqual(ledger.reviews_numbered(named, {REVIEW_COMMIT: 9}), named)
        self.assertEqual(ledger.reviews_numbered(old, {}), old)


class TestWithdraw(unittest.TestCase):
    def test_withdrawing_a_cross_read_takes_the_level_back(self) -> None:
        record = ledger.withdrawn(cross_read(), REVIEW_COMMIT, REVERT, "2027-02-01", "other")
        self.assertEqual((record["revision"], record["level"]), (1, "L1"))
        reviewer = record["contributors"][-1]
        self.assertEqual(
            reviewer["withdrawn"], {"date": "2027-02-01", "commit": REVERT, "reason": "other"}
        )
        self.assertIsNone(record["contributors"][0]["withdrawn"])
        self.assertIsNone(record["revisions"][0]["withdrawn"])

    def test_withdrawing_a_refresh_stands_the_cell_at_the_revision_before(self) -> None:
        record = ledger.withdrawn(
            refreshed(), REFRESH_COMMIT, REVERT, "2027-07-10", "invented-source"
        )
        self.assertEqual((record["revision"], record["level"]), (1, "L2"))
        self.assertEqual(record["revisions"][1]["withdrawn"]["reason"], "invented-source")
        self.assertEqual(record["contributors"][-1]["withdrawn"]["reason"], "invented-source")
        # A revision after it is numbered on, and the cell stands at it.
        later = ledger.record(
            record,
            merge(
                "amendment",
                Credit("fixer", AUTHOR),
                merged_at="2027-08-01T00:00:00Z",
                commit="d" * 40,
            ),
        )
        self.assertEqual((later["revision"], later["level"]), (3, "L1"))

    def test_withdrawing_a_new_cell_leaves_nothing_standing(self) -> None:
        record = ledger.withdrawn(new_cell(), NEW_COMMIT, REVERT, "2027-01-07", "hidden-gap")
        self.assertEqual(record["revision"], 1)
        self.assertTrue(all(entry["withdrawn"] for entry in record["contributors"]))

    def test_a_withdrawal_that_does_not_fit_is_refused(self) -> None:
        record = cross_read()
        for merged, on, reason in (
            ("e" * 40, "2027-02-01", "other"),
            (REVIEW_COMMIT, "2027-02-01", "spite"),
            (REVIEW_COMMIT, "2027-01-19", "other"),
        ):
            with self.subTest(merged=merged, on=on, reason=reason), self.assertRaises(LedgerError):
                ledger.withdrawn(record, merged, REVERT, on, reason)
        once = ledger.withdrawn(record, REVIEW_COMMIT, REVERT, "2027-02-01", "other")
        with self.assertRaisesRegex(LedgerError, "that stands"):
            ledger.withdrawn(once, REVIEW_COMMIT, REVERT, "2027-02-02", "other")


class TestDisputes(unittest.TestCase):
    def test_a_dispute_is_recorded_open_then_decided(self) -> None:
        record = ledger.disputed(cross_read(), Dispute(41, ASKER, 1, "2027-01-25"))
        self.assertEqual(
            record["disputes"],
            [
                {
                    "issue": 41,
                    "account": ASKER.record(),
                    "revision": 1,
                    "checked": "2027-01-25",
                    "outcome": "open",
                    "decided": None,
                }
            ],
        )
        decided = ledger.decided(record, 41, "upheld", "2027-02-02")
        self.assertEqual(decided["disputes"][0]["outcome"], "upheld")
        self.assertEqual(decided["disputes"][0]["decided"], "2027-02-02")

    def test_a_dispute_that_does_not_fit_is_refused(self) -> None:
        record = ledger.disputed(cross_read(), Dispute(41, ASKER, 1, "2027-01-25"))
        attempts: dict[str, Callable[[], object]] = {
            "twice": lambda: ledger.disputed(record, Dispute(41, ASKER, 1, "2027-01-26")),
            "no revision": lambda: ledger.disputed(record, Dispute(42, ASKER, 2, "2027-01-26")),
            "before the merge": lambda: ledger.disputed(
                record, Dispute(42, ASKER, 1, "2027-01-01")
            ),
            "not a decision": lambda: ledger.decided(record, 41, "open", "2027-02-02"),
            "no such issue": lambda: ledger.decided(record, 40, "upheld", "2027-02-02"),
            "before the check": lambda: ledger.decided(record, 41, "upheld", "2027-01-24"),
            "decided twice": lambda: ledger.decided(
                ledger.decided(record, 41, "rejected", "2027-02-02"), 41, "upheld", "2027-02-03"
            ),
        }
        for name, attempt in attempts.items():
            with self.subTest(name), self.assertRaises(LedgerError):
                attempt()


def board_cell(cell: str, since: str | None, *, done: bool = True) -> dict[str, Any]:
    """Return a cell as the board writes it, as far as the firsts read it."""
    place, topic = cell.split(":")
    in_total = not place.startswith("ZZ")
    return {"cell": cell, "topic": topic, "in_total": in_total, "done": done, "since": since}


def board(*places: tuple[str, str, list[dict[str, Any]]]) -> dict[str, Any]:
    """Return a board with two topics, launch topics both, and the places given."""
    return {
        "topics": [
            {"topic": "labor.annual-leave", "launch": True},
            {"topic": "labor.minimum-wage", "launch": True},
            {"topic": "tax.later", "launch": False},
        ],
        "jurisdictions": [
            {
                "jurisdiction": place,
                "kind": kind,
                "invented": place.startswith("ZZ"),
                "cells": cells,
            }
            for place, kind, cells in places
        ],
    }


def file_of(cell: str, merged_at: str = "2027-01-06T10:31:05Z") -> dict[str, Any]:
    """Return a cross-read cell's ledger file under another id."""
    record = cross_read()
    record["cell"] = cell
    record["revisions"][0]["merged_at"] = merged_at
    return record


class TestFirsts(unittest.TestCase):
    def test_the_board_gives_each_first_once(self) -> None:
        cells = {
            "AA:labor.annual-leave": "2027-02-01",
            "AA:labor.minimum-wage": "2027-01-20",
            "BB:labor.annual-leave": "2027-01-25",
            "AA/town:labor.minimum-wage": "2027-01-21",
            "ZZ:labor.annual-leave": "2027-01-01",
        }
        records = {cell: file_of(cell) for cell in cells}
        shown = board(
            ("AA", "iso-3166-1", [board_cell(c, s) for c, s in cells.items() if c[:3] == "AA:"]),
            (
                "AA/town",
                "local",
                [
                    board_cell("AA/town:labor.annual-leave", None, done=False),
                    board_cell("AA/town:labor.minimum-wage", "2027-01-21"),
                ],
            ),
            (
                "BB",
                "iso-3166-1",
                [
                    board_cell("BB:labor.annual-leave", "2027-01-25"),
                    board_cell("BB:labor.minimum-wage", None, done=False),
                ],
            ),
            ("ZZ", "iso-3166-1", [board_cell("ZZ:labor.annual-leave", "2027-01-01")]),
        )
        found = ledger.new_firsts(shown, records)
        self.assertEqual(
            found,
            [
                First("AA/town:labor.minimum-wage", "first-done", 1, "2027-01-21"),
                First("AA:labor.annual-leave", "completes-country", 1, "2027-02-01"),
                First("AA:labor.minimum-wage", "first-done", 1, "2027-01-20"),
                First("BB:labor.annual-leave", "first-done", 1, "2027-01-25"),
            ],
        )
        for first in found:
            records[first.cell] = ledger.reached(records[first.cell], first)
        self.assertEqual(ledger.new_firsts(shown, records), [])
        # Once BB's other cell is done, every cell of minimum wage in the total is done.
        # Annual leave is not done in AA/town, so no first completes it.
        shown["jurisdictions"][2]["cells"][1] = board_cell("BB:labor.minimum-wage", "2027-03-01")
        records["BB:labor.minimum-wage"] = file_of("BB:labor.minimum-wage")
        self.assertEqual(
            ledger.new_firsts(shown, records),
            [
                First("BB:labor.minimum-wage", "completes-country", 1, "2027-03-01"),
                First("BB:labor.minimum-wage", "completes-topic", 1, "2027-03-01"),
            ],
        )

    def test_a_first_whose_revision_is_withdrawn_is_given_again(self) -> None:
        cell, other = "AA:labor.minimum-wage", "AA:labor.annual-leave"
        records = {cell: file_of(cell), other: file_of(other)}
        records[cell] = ledger.reached(records[cell], First(cell, "first-done", 1, "2027-01-20"))
        with self.assertRaisesRegex(LedgerError, "recorded twice"):
            ledger.reached(records[cell], First(cell, "first-done", 1, "2027-01-20"))
        with self.assertRaisesRegex(LedgerError, "about"):
            ledger.reached(records[cell], First(other, "first-done", 1, "2027-01-20"))
        shown = board(
            ("AA", "local", [board_cell(other, "2027-02-01")]),
            ("BB", "local", [board_cell("BB:labor.annual-leave", None, done=False)]),
        )
        self.assertEqual(ledger.new_firsts(shown, records), [])
        records[cell] = ledger.withdrawn(records[cell], NEW_COMMIT, REVERT, "2027-02-02", "other")
        self.assertEqual(
            ledger.new_firsts(shown, records), [First(other, "first-done", 1, "2027-02-01")]
        )
        self.assertEqual(ledger.standing_firsts(records.values()), [])


def work(kind: str, merged: str = REVIEW_COMMIT, publisher: str | None = None) -> Work:
    """Return a piece of work for Zedland."""
    return Work(kind, AUTHOR, merged, "2026-12-02T08:45:00Z", publisher, "example-agent", None)


class TestJurisdiction(unittest.TestCase):
    def test_the_example_keeps_every_rule(self) -> None:
        record = ledger.read_jurisdiction(JURISDICTION_EXAMPLE.read_text(encoding="utf-8"))
        self.assertEqual(record["jurisdiction"], "ZZ")
        self.assertEqual(
            ledger.jurisdiction_path("US-WA/seattle"), "jurisdictions/US-WA/seattle.json"
        )
        with self.assertRaises(LedgerError):
            ledger.jurisdiction_path("../ZZ")

    def test_work_is_added_in_the_order_it_is_recorded(self) -> None:
        record = ledger.worked(None, "ZZ", work("source-guide"))
        record = ledger.worked(record, "ZZ", work("importer", NEW_COMMIT, PUBLISHER))
        self.assertEqual([entry["kind"] for entry in record["work"]], ["source-guide", "importer"])
        self.assertEqual(record["work"][1]["publisher"], PUBLISHER)
        self.assertIsNone(record["work"][0]["withdrawn"])
        after = ledger.work_withdrawn(record, NEW_COMMIT, REVERT, "2026-12-03", "other")
        self.assertEqual(after["work"][1]["withdrawn"]["commit"], REVERT)
        self.assertIsNone(after["work"][0]["withdrawn"])

    def test_work_that_does_not_fit_is_refused(self) -> None:
        record = ledger.worked(None, "ZZ", work("source-guide"))
        attempts: dict[str, Callable[[], object]] = {
            "twice": lambda: ledger.worked(record, "ZZ", work("source-guide")),
            "unknown kind": lambda: ledger.worked(record, "ZZ", work("translation")),
            "importer alone": lambda: ledger.worked(record, "ZZ", work("importer", NEW_COMMIT)),
            "guide with publisher": lambda: ledger.worked(
                record, "ZZ", work("source-guide", NEW_COMMIT, PUBLISHER)
            ),
            "another place": lambda: ledger.worked(record, "ZZ/harbour", work("importer")),
            "nothing to withdraw": lambda: ledger.work_withdrawn(
                record, NEW_COMMIT, REVERT, "2026-12-03", "other"
            ),
            "withdrawn early": lambda: ledger.work_withdrawn(
                record, REVIEW_COMMIT, REVERT, "2026-12-01", "other"
            ),
        }
        for name, attempt in attempts.items():
            with self.subTest(name), self.assertRaises(LedgerError):
                attempt()


class TestBranch(unittest.TestCase):
    def setUp(self) -> None:
        self.temporary = tempfile.TemporaryDirectory()
        self.root = init(Path(self.temporary.name) / "repo")
        self.main = commit(self.root, {"README.md": "main\n"}, "chore: start")

    def tearDown(self) -> None:
        self.temporary.cleanup()

    def test_without_the_branch_nothing_is_written_or_read(self) -> None:
        record = new_cell()
        self.assertIsNone(ledger.commit(self.root, {ledger.path_for(CELL): record}, "ledger"))
        self.assertIsNone(ledger.read_branch(self.root))
        self.assertEqual(git(self.root, "branch", "--list", "ledger"), "")

    def test_files_are_committed_on_the_branch_only_and_read_back(self) -> None:
        git(self.root, "branch", "ledger")
        record = new_cell(cited("wage-act/3", ASKER))
        guide = ledger.worked(None, "ZZ/harbour", work("source-guide"))
        path = ledger.path_for(CELL)
        files = {path: record, ledger.jurisdiction_path("ZZ/harbour"): guide}
        created = ledger.commit(self.root, files, "ledger: ZZ:labor.minimum-wage")
        assert created is not None
        self.assertEqual(git(self.root, "rev-parse", "ledger").strip(), created)
        self.assertEqual(git(self.root, "rev-parse", "HEAD").strip(), self.main)
        self.assertEqual(git(self.root, "status", "--porcelain"), "")
        self.assertEqual(ledger.read(git(self.root, "show", f"ledger:{path}")), record)
        self.assertEqual(git(self.root, "show", "ledger:README.md"), "main\n")
        self.assertEqual(
            git(self.root, "log", "-1", "--format=%an", "ledger").strip(), "github-actions[bot]"
        )
        self.assertEqual(ledger.read_branch(self.root), files)

    def test_a_file_at_the_wrong_path_or_breaking_a_rule_is_refused(self) -> None:
        git(self.root, "branch", "ledger")
        record = new_cell()
        broken = {**record, "level": "L3"}
        guide = ledger.worked(None, "ZZ", work("source-guide"))
        for files in (
            {"cells/ZZ/gov.head-of-state.term-limit.json": record},
            {"../outside.json": record},
            {ledger.path_for(CELL): broken},
            {"jurisdictions/ZZ/harbour.json": guide},
            {ledger.path_for(CELL): guide},
        ):
            with self.subTest(next(iter(files))), self.assertRaises(LedgerError):
                ledger.commit(self.root, files, "ledger")
        self.assertEqual(git(self.root, "rev-parse", "ledger").strip(), self.main)


if __name__ == "__main__":
    unittest.main()
