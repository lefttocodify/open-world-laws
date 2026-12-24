"""Tests of the batches job: what a batch merged in the audits' repository records here."""

from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import batches, credit, ledger
from owllib.gitdata import Repository
from owllib.ledger import Account, Record
from owllib.tests.owl_testing import commit, init

READER = Account(9000000002, "aa-reader")
OTHER = Account(9000000003, "aa-other")
PLACE = "AA"
FILE = ledger.jurisdiction_path(PLACE)


def batch(claim: int, *answers: str, **changed: object) -> dict[str, Any]:
    """Return a made-up batch, with one finding for each answer."""
    return {
        "schema": "finding-batch/1",
        "claim": claim,
        "jurisdiction": PLACE,
        "release": "AA-2027-01-04-12",
        "account": {"account_id": READER.account_id, "login": "an-older-login"},
        "agent": "Example Agent",
        "model": "Example Model 1",
        "read_at": "2027-01-05T10:00:00Z",
        "findings": [
            {
                "id": f"AA:reference-to-repealed:{index:016x}",
                "answer": answer,
                "quote": None if answer == "unsure" else "the words that make the citation",
                "note": "Section 2 cites section 1.",
            }
            for index, answer in enumerate(answers)
        ],
        **changed,
    }


class Batches(unittest.TestCase):
    """A made-up main of the audits' repository, merged one pull request at a time."""

    def setUp(self) -> None:
        self.temporary = tempfile.TemporaryDirectory()
        self.root = init(Path(self.temporary.name) / "audits")
        self.pulls: list[dict[str, Any]] = []
        self.merge({"README.md": "audits\n", "reviews/AA.jsonl": "{}\n"})

    def tearDown(self) -> None:
        self.temporary.cleanup()

    def merge(self, files: dict[str, str | None], account: Account = READER) -> str:
        """Merge a pull request that changes the files given, and return its commit."""
        sha = commit(self.root, files, "a merge")
        number = len(self.pulls) + 1
        self.pulls.append(
            {
                "number": number,
                "merge_commit_sha": sha,
                "merged_at": f"2027-01-{number:02d}T10:00:00Z",
                "user": {"id": account.account_id, "login": account.login},
            }
        )
        return sha

    def add(self, data: dict[str, Any], account: Account = READER) -> str:
        """Merge a batch at the path it names."""
        path = f"reviews/{data['jurisdiction']}/{data['claim']}.json"
        return self.merge({path: json.dumps(data)}, account)

    def run_on(self, files: dict[str, Record]) -> tuple[dict[str, Record], batches.Result]:
        """Run the job on the ledger's files; return them as it leaves them, and what it did."""
        repository = Repository(self.root)
        head = repository.resolve("HEAD")
        merges = credit.placed(credit.pulls(self.pulls), credit.history(repository, head))
        result = batches.record(files, repository, batches.stays(repository, head, merges))
        return {**files, **{path: record for path, record, _ in result.changed}}, result

    def refused(self, needle: str) -> None:
        """Check that the one batch merged is refused, and that a good one beside it is not."""
        self.add(batch(99, "confirmed"))
        files, result = self.run_on({})
        self.assertEqual([entry["batch"]["claim"] for entry in files[FILE]["work"]], [99])
        self.assertEqual(len(result.refused), 1)
        self.assertIn(needle, result.refused[0])
        self.assertIn(result.refused[0], batches.summary(result))

    def test_with_no_batch_merged_nothing_changes(self) -> None:
        files, result = self.run_on({})
        self.assertEqual((files, result), ({}, batches.Result()))

    def test_a_batch_is_recorded_once_for_the_account_that_opened_it(self) -> None:
        sha = self.add(batch(7, "confirmed", "withdrawn", "confirmed", "unsure"))
        files, result = self.run_on({})
        entry = {
            "kind": "finding-check",
            "publisher": None,
            "account": READER.record(),
            "commit": sha,
            "merged_at": "2027-01-02T10:00:00Z",
            "agent": "Example Agent",
            "model": "Example Model 1",
            "withdrawn": None,
            "batch": {"claim": 7, "confirmed": 2, "withdrawn": 1, "unsure": 1},
        }
        self.assertEqual(files[FILE]["work"], [entry])
        self.assertEqual(result.refused, [])
        self.assertEqual(self.run_on(files), (files, batches.Result()))

    def test_a_batch_taken_out_is_withdrawn_and_may_come_back(self) -> None:
        self.add(batch(7, "confirmed"))
        files, _ = self.run_on({})
        removed = self.merge({"reviews/AA/7.json": None}, OTHER)
        files, _ = self.run_on(files)
        (entry,) = files[FILE]["work"]
        self.assertEqual(
            (entry["withdrawn"]["commit"], entry["withdrawn"]["reason"]), (removed, "other")
        )
        self.assertEqual(self.run_on(files), (files, batches.Result()))
        self.add(batch(7, "confirmed", "confirmed"))
        files, _ = self.run_on(files)
        self.assertEqual([e["withdrawn"] is None for e in files[FILE]["work"]], [False, True])

    def test_a_batch_taken_out_before_a_run_records_nothing(self) -> None:
        self.add(batch(7, "confirmed"))
        self.merge({"reviews/AA/7.json": None})
        self.assertEqual(self.run_on({}), ({}, batches.Result()))

    def test_a_later_change_to_a_batch_changes_no_entry(self) -> None:
        self.add(batch(7, "confirmed"))
        self.merge({"reviews/AA/7.json": json.dumps(batch(7, "withdrawn"))})
        files, _ = self.run_on({})
        self.assertEqual(files[FILE]["work"][0]["batch"]["confirmed"], 1)

    def test_another_accounts_batch_is_refused(self) -> None:
        self.add(batch(7, "confirmed"), OTHER)
        self.refused("account 9000000003 opened its pull request")

    def test_a_batch_that_breaks_the_contract_is_refused(self) -> None:
        self.add(batch(7, *["unsure"] * 4))
        self.refused("breaks finding-batch/1: findings: must hold at most 3")

    def test_a_file_of_another_contract_is_refused(self) -> None:
        self.add(batch(7, "confirmed", schema="finding-batch/2"))
        self.refused('schema: must be "finding-batch/1"')

    def test_a_file_that_is_not_json_is_refused(self) -> None:
        self.merge({"reviews/AA/7.json": "[" * 100_000})
        self.refused("is not JSON")

    def test_a_file_too_large_is_refused(self) -> None:
        self.merge({"reviews/AA/7.json": " " * (batches.LARGEST + 1)})
        self.refused("larger than")

    def test_a_key_given_twice_is_refused(self) -> None:
        raw = json.dumps(batch(7, "confirmed")).replace('"claim": 7', '"claim": 8, "claim": 7')
        self.merge({"reviews/AA/7.json": raw})
        self.refused("a key twice")

    def test_a_batch_at_anothers_path_is_refused(self) -> None:
        self.merge({"reviews/AA/8.json": json.dumps(batch(7, "confirmed"))})
        self.refused("does not name its jurisdiction and its claim")

    def test_a_batch_beside_another_change_is_refused(self) -> None:
        self.merge({"reviews/AA/7.json": json.dumps(batch(7, "confirmed")), "README.md": "x\n"})
        self.refused("changes more than the batch's file")

    def test_one_claim_is_not_recorded_for_two_places(self) -> None:
        self.add(batch(7, "confirmed"))
        self.add(batch(7, "confirmed", jurisdiction="BB"))
        files, result = self.run_on({})
        self.assertEqual(list(files), [FILE])
        self.assertIn("claim 7 is in the ledger already", result.refused[0])


if __name__ == "__main__":
    unittest.main()
