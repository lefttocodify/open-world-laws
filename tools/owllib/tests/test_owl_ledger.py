"""Tests of the ledger writer: each merge's effect on a cell's file, and the branch commit."""

from __future__ import annotations

import copy
import dataclasses
import json
import sys
import tempfile
import unittest
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import ledger
from owllib.ledger import Account, Credit, LedgerError, Merge
from owllib.tests.owl_testing import TOOLS, commit, git, init

EXAMPLE = TOOLS / "schemas" / "examples" / "ledger.json"
CELL = "ZZ:labor.minimum-wage"
TEXTS = "82fc4de1e09ea3b97150933a5ac86d7c1c0a1284"
NEWER_TEXTS = "8d45e8f2c8b5696e6c7ec89016a68c0ea232d263"
AUTHOR = Account(9000000001, "zz-author")
READER = Account(9000000002, "zz-reviewer")
EXPERT = Account(9000000003, "zz-expert")


BASE = Merge(
    CELL, None, "3e04bb15e3c7241ad6192a3f8488202f8967123e", "2027-01-06T10:31:05Z", TEXTS, ()
)


def merge(change: str | None, *given: Credit, **fields: Any) -> Merge:  # noqa: ANN401
    """Return a merge of the cell with the given credit, and any field changed."""
    return dataclasses.replace(BASE, change=change, credits=given, **fields)


def new_cell() -> dict[str, Any]:
    """Return the ledger file of a cell just merged by its author."""
    return ledger.record(
        None, merge("new", Credit("author", AUTHOR, "example-agent", "example-model-a"))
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
        self.assertEqual(
            record["contributors"],
            [
                {
                    "role": "author",
                    "account": {"account_id": AUTHOR.account_id, "login": "zz-author"},
                    "revision": 1,
                    "agent": "example-agent",
                    "model": "example-model-a",
                    "date": "2027-01-06",
                }
            ],
        )
        self.assertEqual(ledger.read(ledger.dumps(record)), record)

    def test_a_cross_read_by_someone_else_reaches_l2(self) -> None:
        reviewed = ledger.record(
            new_cell(), merge(None, Credit("reviewer", READER), merged_at="2027-01-20T09:12:40Z")
        )
        self.assertEqual((reviewed["revision"], reviewed["level"]), (1, "L2"))
        self.assertEqual(reviewed["revisions"][0]["level"], "L2")
        self.assertEqual(reviewed["contributors"][-1]["role"], "reviewer")

    def test_the_author_cannot_cross_read_their_own_revision(self) -> None:
        reviewed = ledger.record(
            new_cell(), merge(None, Credit("reviewer", AUTHOR), merged_at="2027-01-20T09:12:40Z")
        )
        self.assertEqual(reviewed["level"], "L1")
        self.assertEqual(len(reviewed["contributors"]), 2)

    def test_a_dual_model_reading_is_credited_and_gives_no_level(self) -> None:
        read = ledger.record(
            new_cell(),
            merge(None, Credit("second-model", AUTHOR), merged_at="2027-01-20T09:12:40Z"),
        )
        self.assertEqual((read["revision"], read["level"]), (1, "L1"))
        self.assertEqual(read["contributors"][-1]["role"], "second-model")

    def test_a_review_credits_no_writer(self) -> None:
        with self.assertRaisesRegex(ledger.LedgerError, "a review credits reviewers, experts"):
            ledger.record(
                new_cell(), merge(None, Credit("fixer", READER), merged_at="2027-01-20T09:12:40Z")
            )

    def test_an_expert_reaches_l3_and_a_level_never_goes_down(self) -> None:
        expert = ledger.record(
            new_cell(), merge(None, Credit("expert", EXPERT), merged_at="2027-02-01T00:00:00Z")
        )
        self.assertEqual(expert["level"], "L3")
        later = ledger.record(
            expert, merge(None, Credit("reviewer", READER), merged_at="2027-02-02T00:00:00Z")
        )
        self.assertEqual(later["level"], "L3")

    def test_a_refresh_starts_a_new_revision_at_l1(self) -> None:
        reviewed = ledger.record(
            new_cell(), merge(None, Credit("reviewer", READER), merged_at="2027-01-20T09:12:40Z")
        )
        refreshed = ledger.record(
            reviewed,
            merge(
                "refresh",
                Credit("refresher", READER),
                merged_at="2027-07-02T08:00:00Z",
                commit="a" * 40,
                review_due="2028-07-02",
            ),
        )
        self.assertEqual((refreshed["revision"], refreshed["level"]), (2, "L1"))
        self.assertEqual([entry["level"] for entry in refreshed["revisions"]], ["L2", "L1"])
        self.assertEqual(refreshed["review_due"], "2028-07-02")
        # The refresher wrote revision 2, so their cross-read of it does not count.
        again = ledger.record(
            refreshed, merge(None, Credit("reviewer", READER), merged_at="2027-07-03T08:00:00Z")
        )
        self.assertEqual(again["level"], "L1")
        crossed = ledger.record(
            refreshed, merge(None, Credit("reviewer", AUTHOR), merged_at="2027-07-03T08:00:00Z")
        )
        self.assertEqual(crossed["level"], "L2")

    def test_an_amendment_records_its_correction(self) -> None:
        amended = ledger.record(
            new_cell(),
            merge(
                "amendment",
                Credit("fixer", READER),
                merged_at="2027-03-01T00:00:00Z",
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
        broken: dict[str, dict[str, Any]] = {}
        for name in ("numbering", "revision", "level", "credit", "second new", "order", "schema"):
            broken[name] = copy.deepcopy(example)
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
        for name, record in broken.items():
            with self.subTest(name):
                self.assertTrue(ledger.problems(record))
                with self.assertRaises(LedgerError):
                    ledger.read(json.dumps(record))
        with self.assertRaises(LedgerError):
            ledger.read("[]")
        with self.assertRaises(LedgerError):
            ledger.read("{")


class TestCommit(unittest.TestCase):
    def setUp(self) -> None:
        self.temporary = tempfile.TemporaryDirectory()
        self.root = init(Path(self.temporary.name) / "repo")
        self.main = commit(self.root, {"README.md": "main\n"}, "chore: start")

    def tearDown(self) -> None:
        self.temporary.cleanup()

    def test_without_the_branch_nothing_is_written(self) -> None:
        record = new_cell()
        self.assertIsNone(ledger.commit(self.root, {ledger.path_for(CELL): record}, "ledger"))
        self.assertEqual(git(self.root, "branch", "--list", "ledger"), "")

    def test_files_are_committed_on_the_branch_only(self) -> None:
        git(self.root, "branch", "ledger")
        record = new_cell()
        path = ledger.path_for(CELL)
        created = ledger.commit(self.root, {path: record}, "ledger: ZZ:labor.minimum-wage")
        assert created is not None
        self.assertEqual(git(self.root, "rev-parse", "ledger").strip(), created)
        self.assertEqual(git(self.root, "rev-parse", "HEAD").strip(), self.main)
        self.assertEqual(git(self.root, "status", "--porcelain"), "")
        self.assertEqual(ledger.read(git(self.root, "show", f"ledger:{path}")), record)
        self.assertEqual(git(self.root, "show", "ledger:README.md"), "main\n")
        self.assertEqual(
            git(self.root, "log", "-1", "--format=%an", "ledger").strip(), "github-actions[bot]"
        )

    def test_a_file_at_the_wrong_path_or_breaking_a_rule_is_refused(self) -> None:
        git(self.root, "branch", "ledger")
        record = new_cell()
        broken = {**record, "level": "L3"}
        for files in (
            {"cells/ZZ/gov.head-of-state.term-limit.json": record},
            {"../outside.json": record},
            {ledger.path_for(CELL): broken},
        ):
            with self.subTest(next(iter(files))), self.assertRaises(LedgerError):
                ledger.commit(self.root, files, "ledger")
        self.assertEqual(git(self.root, "rev-parse", "ledger").strip(), self.main)


if __name__ == "__main__":
    unittest.main()
