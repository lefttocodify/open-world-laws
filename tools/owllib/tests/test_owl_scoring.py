"""Tests for owl review --score, with a made-up lake that answers as owl-audit score does.

The cases are those of the worked review of Zedland's minimum-wage cell, with the case
it withdrew and one that Lean does not accept. Zedland and its law are invented.
"""

from __future__ import annotations

import contextlib
import io
import json
import subprocess
import sys
import tempfile
import tomllib
import unittest
from collections.abc import Sequence
from pathlib import Path
from typing import Any
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import cli, jsonschema, scoring
from owllib.tests import owl_testing

CELL = "ZZ:labor.minimum-wage"
PATH = "OWL/World/ZZ/Cells/LaborMinimumWage/reviews/1/Cases.lean"
ENCODING = "OWL.World.ZZ.Cells.LaborMinimumWage.Encoding"
STATEMENT = (
    "(cell.answer { year := 2026, month := 7, day := 1 } standardWorker).value? = "
    'some { rate := { amount := { minor := 1300, currency := "ZZD" }, per := .hour } }'
)
EXPECTED = 'some { rate := { amount := { minor := 1300, currency := "ZZD" }, per := .hour } }'
ANSWERED = (
    'some { rate := { amount := { minor := 1250, currency := "ZZD" }, per := OWL.Period.hour } }'
)
UNKNOWN = "Unknown identifier `nothingByThisName`"
REPORT: dict[str, Any] = {
    "file": PATH,
    "cases": [
        {
            "name": "rate_when_the_act_begins",
            "line": 20,
            "statement": "(cell.answer { year := 2026, month := 1, day := 1 } standardWorker)",
            "holds": True,
            "failures": [],
            "errors": [],
        },
        {
            "name": "new_rate_from_july_2026",
            "line": 32,
            "statement": STATEMENT,
            "holds": False,
            "failures": [{"part": STATEMENT, "expected": EXPECTED, "answered": ANSWERED}],
            "errors": [],
        },
        {
            "name": "names_nothing",
            "line": 40,
            "statement": "nothingByThisName = 1",
            "holds": False,
            "failures": [],
            "errors": [UNKNOWN],
        },
    ],
}
LISTING = [
    "holds  rate_when_the_act_begins",
    "FAILS  new_rate_from_july_2026, line 32",
    f"       {STATEMENT}",
    f"         the cell answers: {ANSWERED}",
    f"         the case expects: {EXPECTED}",
    "FAILS  names_nothing, line 40",
    f"       Lean did not accept it: {UNKNOWN}",
    "3 cases: 1 hold, 2 fail",
]


class Lake:
    """A made-up lake: it records each call, builds with `built` and scores with `scored`."""

    def __init__(self, built: int = 0, scored: int = 1, output: str = json.dumps(REPORT)) -> None:
        self.calls: list[tuple[str, ...]] = []
        self.built = built
        self.scored = scored
        self.output = output

    def __call__(self, arguments: Sequence[str], root: Path) -> subprocess.CompletedProcess[str]:
        self.calls.append(tuple(arguments))
        if arguments[1] == "build":
            return subprocess.CompletedProcess(arguments, self.built, "", "error: line one\n")
        return subprocess.CompletedProcess(arguments, self.scored, self.output, "")


class Score(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = Path(self.folder.name)
        owl_testing.write(self.root, {PATH: "-- the review's cases\n"})

    def tearDown(self) -> None:
        self.folder.cleanup()

    def test_the_encoding_is_built_before_the_cases_run(self) -> None:
        lake = Lake()
        scoring.score(self.root, CELL, 1, lake)
        self.assertEqual(
            lake.calls,
            [("lake", "build", ENCODING), ("lake", "exe", "owl-audit", "score", PATH, "--json")],
        )

    def test_the_cases_are_listed_as_owl_audit_score_lists_them(self) -> None:
        self.assertEqual(scoring.listing(scoring.score(self.root, CELL, 1, Lake())), LISTING)

    def test_one_case_is_counted_in_the_singular(self) -> None:
        report = {**REPORT, "cases": REPORT["cases"][:1]}
        scores = scoring.score(self.root, CELL, 1, Lake(scored=0, output=json.dumps(report)))
        self.assertEqual(scoring.listing(scores)[-1], "1 case: 1 hold, 0 fail")

    def test_a_case_lean_did_not_accept_is_not_a_mismatch(self) -> None:
        found = scoring.mismatches(scoring.score(self.root, CELL, 1, Lake()))
        self.assertEqual([case.name for case in found], ["new_rate_from_july_2026"])

    def test_the_draft_of_a_mismatch_becomes_a_valid_record_once_filled_in(self) -> None:
        case = scoring.mismatches(scoring.score(self.root, CELL, 1, Lake()))[0]
        drafted = tomllib.loads(scoring.draft(case))["mismatches"][0]
        self.assertEqual(
            (drafted["case"], drafted["statement"], drafted["expected"], drafted["answered"]),
            ("new_rate_from_july_2026", STATEMENT, EXPECTED, ANSWERED),
        )
        provision = {
            "jurisdiction": "ZZ",
            "provision": "wage-act/3",
            "version": "2027-01-01",
            "language": "en",
        }
        drafted.update(
            date="2026-07-01",
            facts="standardWorker",
            ending="withdrawn",
            reason="Section 3's new wording is in force from 1 January 2027.",
            provision=provision,
        )
        record = {
            "schema": "review/1",
            "cell": CELL,
            "assignment": 1,
            "kind": "cross-read",
            "model": "A model",
            "commit": "1" * 40,
            "provisions": [provision],
            "unmatched": [],
            "mismatches": [drafted],
        }
        contract = owl_testing.TOOLS / "schemas" / "review.schema.json"
        self.assertEqual(jsonschema.Validator(jsonschema.load(contract)).errors(record), [])

    def test_a_review_with_no_cases_file(self) -> None:
        with self.assertRaisesRegex(scoring.ScoreError, "reviews/2/Cases.lean is missing"):
            scoring.score(self.root, CELL, 2, Lake())

    def test_an_encoding_that_does_not_build(self) -> None:
        lake = Lake(built=1)
        with self.assertRaisesRegex(scoring.ScoreError, "does not build:\nerror: line one"):
            scoring.score(self.root, CELL, 1, lake)
        self.assertEqual(len(lake.calls), 1)

    def test_lake_that_does_not_start(self) -> None:
        def missing(arguments: Sequence[str], root: Path) -> subprocess.CompletedProcess[str]:
            raise FileNotFoundError(arguments[0])

        with self.assertRaisesRegex(scoring.ScoreError, "lake could not start: lake is not on"):
            scoring.score(self.root, CELL, 1, missing)

    def test_cases_that_could_not_run(self) -> None:
        with self.assertRaisesRegex(scoring.ScoreError, "could not be run"):
            scoring.score(self.root, CELL, 1, Lake(scored=2, output=""))

    def test_output_that_is_not_the_report(self) -> None:
        with self.assertRaisesRegex(scoring.ScoreError, "other than its report"):
            scoring.score(self.root, CELL, 1, Lake(output="not JSON"))

    def test_the_command(self) -> None:
        output = io.StringIO()
        with (
            mock.patch.object(scoring, "run_program", Lake()),
            contextlib.redirect_stdout(output),
        ):
            status = cli.main(
                ["--root", str(self.root), "review", CELL, "--assignment", "1", "--score"]
            )
        self.assertEqual(status, cli.FAILED)
        text = output.getvalue()
        self.assertTrue(text.startswith("\n".join(LISTING) + "\n\nA case that fails is a mismatch"))
        self.assertEqual(text.count("[[mismatches]]"), 1)
        self.assertIn('case = "new_rate_from_july_2026"', text)


if __name__ == "__main__":
    unittest.main()
