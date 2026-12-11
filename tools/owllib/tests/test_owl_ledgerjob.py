"""Tests of the ledger jobs: what each writes on the ledger branch, and what each refuses."""

from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import ledger, ledgerjob
from owllib.ledger import Account, Credit, Dispute, LedgerError, Merge, Work
from owllib.tests.owl_testing import TOOLS, commit, git, init

EXAMPLES = TOOLS / "schemas" / "examples"
CELL = "ZZ:labor.minimum-wage"
OTHER = "AA:labor.minimum-wage"
TEXTS = "82fc4de1e09ea3b97150933a5ac86d7c1c0a1284"
MERGED = "3e04bb15e3c7241ad6192a3f8488202f8967123e"
REVIEWED = "c4a1f0e2d3b5968778695a4b3c2d1e0f9a8b7c6d"
REVERT = "f" * 40
AUTHOR = Account(9000000001, "zz-author")
READER = Account(9000000002, "zz-reviewer")


def cross_read(cell: str) -> dict[str, Any]:
    """Return the ledger file of a cell written by one account and cross-read by another."""
    new = Merge(
        cell,
        "new",
        MERGED,
        "2027-01-06T10:31:05Z",
        TEXTS,
        (Credit("author", AUTHOR),),
        settles=True,
    )
    review = Merge(
        cell, None, REVIEWED, "2027-01-20T09:12:40Z", TEXTS, (Credit("reviewer", READER),), True
    )
    return ledger.record(ledger.record(None, new), review)


class LedgerJobs(unittest.TestCase):
    def setUp(self) -> None:
        self.temporary = tempfile.TemporaryDirectory()
        self.root = init(Path(self.temporary.name) / "repo")
        commit(self.root, {"README.md": "main\n"}, "chore: start")

    def tearDown(self) -> None:
        self.temporary.cleanup()

    def start(self, files: dict[str, dict[str, Any]]) -> None:
        """Create the ledger branch, holding the files given."""
        git(self.root, "branch", "ledger")
        if files:
            ledger.commit(self.root, files, "ledger: start")

    def branch(self) -> dict[str, Any]:
        """Return the files of the ledger branch."""
        files = ledger.read_branch(self.root)
        assert files is not None
        return files

    def test_without_the_branch_nothing_is_written(self) -> None:
        board = json.loads((EXAMPLES / "board.json").read_text(encoding="utf-8"))
        for written in (
            ledgerjob.withdraw(self.root, MERGED, REVERT, "2027-02-01", "other"),
            ledgerjob.dispute(self.root, CELL, Dispute(41, READER, 1, "2027-01-25")),
            ledgerjob.decide(self.root, CELL, 41, "upheld", "2027-02-01"),
            ledgerjob.work(
                self.root, "ZZ", Work("source-guide", AUTHOR, MERGED, "2027-01-06T10:31:05Z")
            ),
            ledgerjob.firsts(self.root, board),
        ):
            self.assertEqual(written, ledgerjob.Written(None, ledgerjob.NO_BRANCH))
        self.assertEqual(git(self.root, "branch", "--list", "ledger"), "")

    def test_a_revert_withdraws_its_entries_in_every_file(self) -> None:
        cells = {ledger.path_for(cell): cross_read(cell) for cell in (CELL, OTHER)}
        guide = ledger.worked(
            None, "ZZ", Work("source-guide", AUTHOR, REVIEWED, "2027-01-20T09:12:40Z")
        )
        self.start({**cells, ledger.jurisdiction_path("ZZ"): guide})
        written = ledgerjob.withdraw(self.root, REVIEWED, REVERT, "2027-02-01", "invented-source")
        self.assertIsNotNone(written.commit)
        files = self.branch()
        for cell in (CELL, OTHER):
            self.assertEqual(files[ledger.path_for(cell)]["level"], "L1")
        self.assertEqual(
            files[ledger.jurisdiction_path("ZZ")]["work"][0]["withdrawn"]["reason"],
            "invented-source",
        )
        with self.assertRaisesRegex(LedgerError, "that stands"):
            ledgerjob.withdraw(self.root, REVIEWED, REVERT, "2027-02-01", "other")

    def test_a_dispute_is_recorded_then_decided(self) -> None:
        self.start({ledger.path_for(CELL): cross_read(CELL)})
        ledgerjob.dispute(self.root, CELL, Dispute(41, READER, 1, "2027-01-25"))
        written = ledgerjob.decide(self.root, CELL, 41, "rejected", "2027-02-02")
        self.assertIn("dispute #41 rejected", written.message)
        dispute = self.branch()[ledger.path_for(CELL)]["disputes"][0]
        self.assertEqual((dispute["outcome"], dispute["decided"]), ("rejected", "2027-02-02"))
        with self.assertRaisesRegex(LedgerError, "not in the ledger"):
            ledgerjob.dispute(self.root, OTHER, Dispute(42, READER, 1, "2027-01-25"))

    def test_work_starts_a_jurisdiction_file_and_adds_to_it(self) -> None:
        self.start({})
        importer = Work(
            "importer", READER, REVIEWED, "2026-12-02T08:45:00Z", "Zedland Office of Legislation"
        )
        ledgerjob.work(
            self.root, "ZZ", Work("source-guide", AUTHOR, MERGED, "2026-11-30T15:02:11Z")
        )
        written = ledgerjob.work(self.root, "ZZ", importer)
        self.assertIn("importer of Zedland Office of Legislation", written.message)
        work = self.branch()[ledger.jurisdiction_path("ZZ")]["work"]
        self.assertEqual([entry["kind"] for entry in work], ["source-guide", "importer"])

    def test_the_firsts_of_a_board_are_recorded_once(self) -> None:
        self.start({ledger.path_for(OTHER): cross_read(OTHER)})
        board = {
            "topics": [{"topic": "labor.minimum-wage", "launch": False}],
            "jurisdictions": [
                {
                    "jurisdiction": "AA",
                    "kind": "local",
                    "invented": False,
                    "cells": [
                        {
                            "cell": OTHER,
                            "topic": "labor.minimum-wage",
                            "in_total": True,
                            "done": True,
                            "since": "2027-01-20",
                        }
                    ],
                },
                {
                    "jurisdiction": "BB",
                    "kind": "local",
                    "invented": False,
                    "cells": [
                        {
                            "cell": "BB:labor.minimum-wage",
                            "topic": "labor.minimum-wage",
                            "in_total": True,
                            "done": False,
                            "since": None,
                        }
                    ],
                },
            ],
        }
        written = ledgerjob.firsts(self.root, board)
        self.assertEqual(written.message, f"ledger: firsts: first-done {OTHER}")
        self.assertEqual(
            self.branch()[ledger.path_for(OTHER)]["firsts"],
            [{"first": "first-done", "revision": 1, "date": "2027-01-20"}],
        )
        again = ledgerjob.firsts(self.root, board)
        self.assertIsNone(again.commit)

    def test_a_board_is_read_only_when_it_keeps_its_contract(self) -> None:
        path = Path(self.temporary.name) / "board.json"
        path.write_text((EXAMPLES / "board.json").read_text(encoding="utf-8"), encoding="utf-8")
        with self.assertRaisesRegex(LedgerError, "made-up file"):
            ledgerjob.read_board(path)
        board = json.loads(path.read_text(encoding="utf-8"))
        del board["fixture"]
        path.write_text(json.dumps(board), encoding="utf-8")
        self.assertEqual(ledgerjob.read_board(path)["schema"], "board/1")
        with self.assertRaisesRegex(LedgerError, "cannot be read"):
            ledgerjob.read_board(path.with_name("absent.json"))


if __name__ == "__main__":
    unittest.main()
