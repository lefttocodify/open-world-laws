"""Tests for the number check, with a lint report of Zedland's minimum-wage cell."""

from __future__ import annotations

import sys
import unittest
from fractions import Fraction
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import lintreport
from owllib.checks import number
from owllib.checks.base import FAILED, FLAGGED, PASSED
from owllib.tests import owl_cells
from owllib.tests.owl_cells import cell_of, report

# The amount that the 2026 version's determined answer gives, 12.50, and the citations
# of section 3 in English and in French that the answer rests on, by index.
RATE_2026 = 0
WAGE_EN, WAGE_FR = 0, 1
AT = lintreport.Place("OWL/World/ZZ/Cells/X/Encoding.lean", 1, 1)


def amount(form: str, **fields: Any) -> lintreport.Amount:  # noqa: ANN401
    """Return an amount the lint read."""
    return lintreport.Amount(form, fields, AT)


class Figures(unittest.TestCase):
    def test_each_form_gives_the_figures_a_text_states(self) -> None:
        week = lintreport.Unit("working-day", 6)
        cases = {
            "money": (amount("money", minor=1250, currency="ZZD"), [(Fraction(25, 2), "")]),
            "yen": (amount("money", minor=500, currency="JPY"), [(Fraction(500), "")]),
            "share": (
                amount("ratio", num=2, den=3, bound="at-least"),
                [(Fraction(2, 3), "at-least")],
            ),
            "ratio": (amount("ratio", num=1, den=2, bound=None), [(Fraction(1, 2), "")]),
            "duration": (amount("duration", count=20, unit=week), [(Fraction(20), "")]),
            "days as counted": (
                amount("duration", count=15, unit=lintreport.Unit("unqualified-day", None)),
                [(Fraction(15), "")],
            ),
            "age": (amount("age", years=18, months=0), [(Fraction(18), "")]),
            "age and months": (
                amount("age", years=16, months=6),
                [(Fraction(16), ""), (Fraction(6), "")],
            ),
            "number": (amount("number", value=500), [(Fraction(500), "")]),
        }
        for name, (given, wanted) in cases.items():
            with self.subTest(name):
                self.assertEqual(number.figures(given), wanted)

    def test_a_currency_the_table_lacks_gives_none(self) -> None:
        self.assertIsNone(number.figures(amount("money", minor=1250, currency="XYZ")))


class NumberCheck(owl_cells.ReportTest):
    check_name = "number"

    def test_the_example_cell_states_its_figures(self) -> None:
        result = self.run_check()
        self.assertEqual(result.status, PASSED, (result.problems, result.flags))
        self.assertEqual(result.notes, ("2 figures in 1 cell looked for in their quotes",))

    def test_a_figure_no_quote_states_is_flagged_not_failed(self) -> None:
        data = report()
        cell_of(data)["amounts"][RATE_2026]["minor"] = 1275
        result = self.run_check(data)
        self.assertEqual(result.status, FLAGGED)
        self.assertEqual(result.problems, ())
        self.assertEqual(
            result.flags,
            (f"{owl_cells.ENCODING}:78:45: no quote states 12.75; they state 12.5",),
        )

    def test_a_currency_the_table_lacks_is_flagged(self) -> None:
        data = report()
        cell_of(data)["amounts"][RATE_2026]["currency"] = "XYZ"
        result = self.run_check(data)
        self.assertEqual(result.status, FLAGGED)
        self.assertIn("the table of currencies has no XYZ", result.flags[0])

    def test_quotes_in_a_language_with_no_table_are_flagged(self) -> None:
        data = report()
        for index in (WAGE_EN, WAGE_FR):
            cell_of(data)["citations"][index]["language"] = "de"
        result = self.run_check(data)
        self.assertEqual(result.status, FLAGGED)
        self.assertIn("no table of number words exists for de", result.flags[0])

    def test_a_vote_threshold_keeps_its_bound(self) -> None:
        data = report()
        cell = cell_of(data)
        cell["citations"][WAGE_EN]["quote"] = "A decision needs more than half of the votes cast."
        cell["citations"][WAGE_FR] = cell["citations"][WAGE_EN]
        share = {"form": "ratio", "num": 1, "den": 2, "at": owl_cells.place(78)}
        cell["amounts"][RATE_2026] = {**share, "bound": "more-than"}
        self.assertEqual(self.run_check(data).status, PASSED)
        cell["amounts"][RATE_2026] = {**share, "bound": "at-least"}
        result = self.run_check(data)
        self.assertEqual(result.status, FLAGGED)
        self.assertIn("the quote says more than 1/2, not at least 1/2", result.flags[0])

    def test_a_limit_of_one_term_is_found_in_a_single_term(self) -> None:
        data = report()
        cell = cell_of(data)
        cell["amounts"][RATE_2026] = {"form": "number", "value": 1, "at": owl_cells.place(78)}
        for quote, status in (
            ("The President may serve a single term of six years.", PASSED),
            ("The President may not be elected again.", FLAGGED),
        ):
            with self.subTest(quote):
                cell["citations"][WAGE_EN]["quote"] = quote
                cell["citations"][WAGE_FR] = cell["citations"][WAGE_EN]
                self.assertEqual(self.run_check(data).status, status)

    def test_only_determined_answers_are_read(self) -> None:
        data = report()
        cell = cell_of(data)
        for answer in cell["outcomes"]:
            if answer["case"] == "determined":
                answer.update(case="undetermined", amounts=[])
        cell["amounts"][RATE_2026]["minor"] = 1275
        result = self.run_check(data)
        self.assertEqual(result.status, PASSED)
        self.assertEqual(result.notes, ("0 figures in 1 cell looked for in their quotes",))

    def test_an_answer_a_case_supposes_for_a_needed_cell_is_not_read(self) -> None:
        data = report()
        cell = cell_of(data)
        cell["amounts"][RATE_2026]["minor"] = 1275
        for answer in cell["outcomes"]:
            if RATE_2026 in answer["amounts"]:
                answer["at"]["file"] = f"{owl_cells.FOLDER}/Cases.lean"
        result = self.run_check(data)
        self.assertEqual(result.status, PASSED, result.flags)

    def test_a_cell_the_report_leaves_out_fails(self) -> None:
        data = report()
        data["cells"] = []
        self.assertEqual(self.run_check(data).status, FAILED)


if __name__ == "__main__":
    unittest.main()
