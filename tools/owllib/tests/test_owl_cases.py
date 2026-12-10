"""Tests for the cases check, with a lint report of Zedland's minimum-wage cell."""

from __future__ import annotations

import sys
import unittest
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib.checks.base import FAILED, PASSED
from owllib.tests import owl_cells
from owllib.tests.owl_cells import cell_of, report

# The example's case of the rate amended from 2027, the only one that exercises the
# general branch of the version from 2027, and a case on a date of that version
# that names the agriculture exception only.
AMENDED, AGRICULTURAL = 5, 9
UNEXERCISED = (
    f"{owl_cells.ENCODING}:87:7: no case exercises `statutory-rate`, which gives a determined "
    "answer in the version from 2027-01-01"
)


def without_the_amended_case() -> dict[str, Any]:
    """Return the example report without its case of the rate amended from 2027."""
    data = report()
    del cell_of(data)["cases"][AMENDED]
    return data


class Cases(owl_cells.ReportTest):
    check_name = "cases"

    def test_the_example_cell_has_enough_cases_and_exercises_its_branches(self) -> None:
        result = self.run_check()
        self.assertEqual(result.status, PASSED, result.problems)
        self.assertEqual(result.notes, ("10 cases in 1 cell read for the branches they exercise",))

    def test_a_cell_with_too_few_of_its_authors_cases(self) -> None:
        data = report()
        for case in cell_of(data)["cases"][:6]:
            case.update(origin="review", review="blind-1")
        result = self.run_check(data)
        self.assertEqual(result.status, FAILED)
        self.assertEqual(
            result.problems,
            (
                f"{owl_cells.FOLDER}/Cases.lean: the cell has 4 cases of its author's; a cell "
                "has at least 5, for the standard question, each exception and each boundary",
            ),
        )

    def test_a_determined_branch_that_no_case_exercises(self) -> None:
        result = self.run_check(without_the_amended_case())
        self.assertEqual(result.status, FAILED)
        self.assertEqual(len(result.problems), 1)
        self.assertTrue(result.problems[0].startswith(UNEXERCISED), result.problems)

    def test_a_case_exercises_a_branch_it_names(self) -> None:
        data = without_the_amended_case()
        cell_of(data)["cases"][AGRICULTURAL - 1]["strings"].append("statutory-rate")
        result = self.run_check(data)
        self.assertEqual(result.status, PASSED, result.problems)

    def test_a_reviewers_case_exercises_a_branch(self) -> None:
        data = report()
        cell_of(data)["cases"][AMENDED].update(origin="review", review="blind-1")
        result = self.run_check(data)
        self.assertEqual(result.status, PASSED, result.problems)

    def test_a_case_on_a_date_outside_the_version_does_not_count(self) -> None:
        data = report()
        cell_of(data)["cases"][AMENDED]["dates"] = ["2026-12-31"]
        result = self.run_check(data)
        self.assertEqual(result.status, FAILED)
        self.assertTrue(result.problems[0].startswith(UNEXERCISED), result.problems)

    def test_a_case_that_does_not_evaluate_the_cell_does_not_count(self) -> None:
        data = report()
        cell_of(data)["cases"][AMENDED]["evaluates"] = False
        result = self.run_check(data)
        self.assertEqual(result.status, FAILED)
        self.assertTrue(result.problems[0].startswith(UNEXERCISED), result.problems)

    def test_a_version_with_one_branch_is_exercised_by_any_case_in_it(self) -> None:
        data = without_the_amended_case()
        cell_of(data)["versions"][1]["exceptions"] = []
        cell_of(data)["versions"][1]["precedence"] = []
        result = self.run_check(data)
        self.assertEqual(result.status, PASSED, result.problems)

    def test_a_branch_with_no_determined_answer_needs_no_case(self) -> None:
        data = report()
        for case in cell_of(data)["cases"]:
            case["strings"] = [text for text in case["strings"] if text != "apprentice"]
        result = self.run_check(data)
        self.assertEqual(result.status, PASSED, result.problems)


if __name__ == "__main__":
    unittest.main()
