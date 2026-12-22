"""Tests for the cases check, with a lint report of Zedland's minimum-wage cell."""

from __future__ import annotations

import re
import sys
import unittest
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib.checks.base import FAILED, FLAGGED, PASSED, Outcome
from owllib.checks.cases import READ
from owllib.tests import owl_cells, owl_testing
from owllib.tests.owl_cells import cell_of, report

# The example's case of the rate amended from 2027, the only one that exercises the
# general branch of the version from 2027, and a case on a date of that version
# that names the agriculture exception only.
AMENDED, AGRICULTURAL = 5, 9
UNEXERCISED = (
    f"{owl_cells.ENCODING}:87:7: no case exercises `statutory-rate`, which gives a determined "
    "answer in the version from 2027-01-01"
)
CASES = f"{owl_cells.FOLDER}/Cases.lean"
CONVERTED = (owl_cells.ROOT / CASES).read_text(encoding="utf-8")
"""The worked cell's Cases.lean: eleven cases, each proved by and_intros <;> rfl."""
WORKED = re.sub(r"^  and_intros <;> rfl$", "  decide +kernel", CONVERTED, flags=re.MULTILINE)
"""The same cases, each proved by decide +kernel, as they were before the new form."""
FIRST = "standard_worker_gets_statutory_rate"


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


class ProofsAlone(owl_cells.ReportTest):
    """A maintenance pull request that changes a merged cell's Cases.lean, on main."""

    check_name = "cases"

    def setUp(self) -> None:
        super().setUp()
        self.empty = self.base
        review = f"{owl_cells.FOLDER}/reviews/1/Cases.lean"
        merged = {**owl_cells.CELL, CASES: WORKED, review: WORKED}
        self.base = owl_testing.commit(self.repo, merged, "a merged cell")

    def maintain(self, text: str | None, path: str = CASES) -> Outcome:
        """Run the check on a maintenance pull request that writes `text` at `path`."""
        return self.run_check(files={path: text}, kind="maintenance")

    def assert_flagged(self, text: str, what: str, line: int | None = None) -> None:
        """Check that a change is flagged, with what it changes and where, and not noted."""
        result = self.maintain(text)
        at = CASES if line is None else f"{CASES}:{line}"
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(result.flags, (f"{at}: this maintenance pull request {what}: {READ}",))
        self.assertFalse([note for note in result.notes if "proofs alone" in note])

    def test_a_change_of_proofs_alone_is_noted(self) -> None:
        kept = CONVERTED.replace("by\n  and_intros <;> rfl", "by\n  decide +kernel", 1)
        moved = kept.replace("by\n  and_intros <;> rfl", "by and_intros <;> rfl", 1)
        for text in (CONVERTED, kept, moved):
            result = self.maintain(text)
            self.assertEqual(result.status, PASSED, result.flags)
            self.assertIn(f"{CASES}: 11 cases, proofs alone changed", result.notes)

    def test_a_changed_statement_is_flagged(self) -> None:
        text = CONVERTED.replace("minor := 1250", "minor := 1251", 1)
        self.assert_flagged(text, f"changes the statement of {FIRST}", 16)

    def test_a_case_renamed_added_or_moved_is_flagged(self) -> None:
        self.assert_flagged(
            CONVERTED.replace(f"theorem {FIRST} :", "theorem standard_rate :"),
            f"removes the case {FIRST} and adds the case standard_rate",
        )
        first, second = (
            CONVERTED.index("/-- The standard worker"),
            CONVERTED.index("/-- The answer"),
        )
        third = CONVERTED.index("/-- The first day of coverage")
        self.assert_flagged(
            CONVERTED[:first]
            + CONVERTED[second:third]
            + CONVERTED[first:second]
            + CONVERTED[third:],
            "puts the cases in another order",
        )
        case = CONVERTED[second:third].replace("statutory_rate_cites", "rate_cites")
        self.assert_flagged(
            CONVERTED[:third] + case + CONVERTED[third:],
            "adds the case rate_cites_both_languages",
        )

    def test_anything_else_outside_the_proofs_is_flagged(self) -> None:
        outside = "changes the text outside the proofs"
        for was, now, line in (
            ("the case pins the amount", "the case pins 12.50", 16),
            ("A day in June 2026", "The first day of June 2026", 13),
            ("day := 1 }\n\n/-- The standard", "day := 2 }\n\n/-- The standard", 14),
            ("by\n  and_intros <;> rfl\n", "by\n  and_intros <;> rfl -- by rfl\n", 20),
            ("end OWL.World", "-- the end\nend OWL.World", 88),
        ):
            with self.subTest(now=now):
                self.assertEqual(CONVERTED.count(was) > 0, True)
                self.assert_flagged(CONVERTED.replace(was, now, 1), outside, line)

    def test_a_statement_wrapped_otherwise_is_flagged(self) -> None:
        text = CONVERTED.replace(
            " ∧\n    (cell.fire { year := 2027", " ∧ (cell.fire { year := 2027"
        )
        self.assertNotEqual(text, CONVERTED)
        line = text.count("\n", 0, text.index(" ∧ (cell.fire { year := 2027")) + 1
        self.assert_flagged(text, "changes the text outside the proofs", line)

    def test_the_file_removed_is_flagged(self) -> None:
        result = self.maintain(None)
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags, (f"{CASES}: this maintenance pull request removes it: {READ}",)
        )

    def test_other_changes_are_not_read_so(self) -> None:
        changed = CONVERTED.replace("minor := 1250", "minor := 1251", 1)
        alone = ("10 cases in 1 cell read for the branches they exercise",)
        amendment = self.run_check(files={CASES: changed}, kind="amendment")
        review = self.maintain(changed, f"{owl_cells.FOLDER}/reviews/1/Cases.lean")
        self.base = self.empty
        unmerged = self.run_check(files={**owl_cells.CELL, CASES: changed}, kind="maintenance")
        for result in (amendment, review, unmerged):
            self.assertEqual(result.status, PASSED, result.flags)
            self.assertEqual(result.notes, alone)


if __name__ == "__main__":
    unittest.main()
