"""Tests for the classes check, with a lint report of Zedland's minimum-wage cell.

The report's cell has two versions, from 1 January 2026 to 31 December 2026 and from 1
January 2027, each with the exceptions `apprentice` and `agriculture` and the general
branch `statutory-rate`.
"""

from __future__ import annotations

import sys
import unittest
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import lintreport
from owllib.checks import classes
from owllib.checks.base import FAILED, PASSED, Outcome
from owllib.checks.classes import Span
from owllib.tests import owl_cells, owl_testing
from owllib.tests.owl_cells import ENCODING, FOLDER, cell_of, report

NOTES = f"{FOLDER}/NOTES.md"
FIRST = 9
"""The line of NOTES.md that the first line of "Classes" is on, in `notes`."""
APPRENTICE = (
    '- From 1 January 2026, Wage Act 2025, section 4, "An apprentice may be paid a lower rate '
    'where reasonable.": a rate the Act does not set, with a `human` blocker: `apprentice`.'
)
AGRICULTURE = (
    "- From 1 January 2026, Wage Act 2025, section 7: delegated to the Agricultural Wages "
    "Board: `agriculture`."
)
YOUNG = (
    "- A young worker, whom the topic's module names: sections 3 to 7 were read, and the text "
    "gives this class no different answer."
)
READ_ONE = "{} class lines in 1 cell read against the branches of each version"
READ_NONE = "0 class lines in 0 cells read against the branches of each version"
CASES = f"{FOLDER}/Cases.lean"
CONVERTED = {CASES: "-- proved by and_intros <;> rfl\n"}
"""A change to the cases alone, as a change of proof form is."""


def notes(*lines: str, choices: str = "- The rule has two versions.") -> str:
    """Return a cell's NOTES.md whose section "Classes" holds these lines."""
    return "\n".join(
        [
            "# Zedland's minimum wage: reading notes",
            "",
            "## What the text says",
            "",
            "- Wage Act 2025, section 3: the rate.",
            "",
            "## Classes",
            "",
            *lines,
            "",
            "## Choices",
            "",
            choices,
            "",
        ]
    )


def unnamed(name: str, line: int, since: str) -> str:
    """Return the problem of an exception that no line names in the version from `since`."""
    return (
        f"{ENCODING}:{line}:3: `{name}`, an exception of the version from {since}, is named by "
        'no line of "Classes" in NOTES.md that holds for it'
    )


class Classes(owl_cells.ReportTest):
    check_name = "classes"

    def check_notes(
        self, *lines: str, choices: str | None = None, data: dict[str, Any] | None = None
    ) -> Outcome:
        """Commit the cell with notes that hold these lines, and run the check."""
        text = notes(*lines) if choices is None else notes(*lines, choices=choices)
        return self.run_check(data, {**owl_cells.CELL, NOTES: text})

    def test_every_exception_named_in_every_version_passes(self) -> None:
        result = self.check_notes(APPRENTICE, AGRICULTURE, YOUNG)
        self.assertEqual(result.status, PASSED, result.problems)
        self.assertEqual(result.notes, (READ_ONE.format(3),))

    def test_an_exception_that_no_line_names(self) -> None:
        result = self.check_notes(APPRENTICE, YOUNG)
        self.assertEqual(result.status, FAILED)
        self.assertEqual(
            result.problems,
            (unnamed("agriculture", 58, "2026-01-01"), unnamed("agriculture", 58, "2027-01-01")),
        )

    def test_a_line_with_neither_a_branch_nor_the_words(self) -> None:
        result = self.check_notes(APPRENTICE, AGRICULTURE, "- A young worker: the same rate.")
        self.assertEqual(
            result.problems,
            (
                f"{NOTES}:{FIRST + 2}: the line names no branch of the cell in backticks, and "
                'does not say "the text gives this class no different answer": A young worker: '
                "the same rate.",
            ),
        )

    def test_a_period_limits_the_versions_a_line_holds_for(self) -> None:
        later = "- From 1 January 2027, Wage Act 2025, section 4: `apprentice`."
        result = self.check_notes(later, AGRICULTURE, YOUNG)
        self.assertEqual(result.problems, (unnamed("apprentice", 49, "2026-01-01"),))

    def test_a_heading_gives_its_period_to_the_lines_under_it(self) -> None:
        result = self.check_notes(
            "- Until 31 December 2026, the Act as enacted:",
            "  - an apprentice: `apprentice`;",
            "  - an agricultural worker: `agriculture`.",
            "- From 1 January 2027, the Act as amended:",
            "  - an apprentice: `apprentice`;",
            "  - an agricultural worker: `agriculture`.",
        )
        self.assertEqual(result.status, PASSED, result.problems)
        self.assertEqual(result.notes, (READ_ONE.format(4),))

    def test_a_heading_with_no_period_leaves_the_lines_under_it_every_version(self) -> None:
        result = self.check_notes(
            APPRENTICE,
            AGRICULTURE,
            "- The classes the topic names:",
            "  - an apprentice: `apprentice`.",
        )
        self.assertEqual(result.status, PASSED, result.problems)

    def test_a_branch_may_carry_a_period_of_its_own(self) -> None:
        own = "- An apprentice: `apprentice` from 1 January 2027."
        result = self.check_notes(own, AGRICULTURE, YOUNG)
        self.assertEqual(
            result.problems,
            (
                f"{NOTES}:{FIRST}: the line holds for the version from 2026-01-01, and names no "
                'branch of it, nor says "the text gives this class no different answer" there',
                unnamed("apprentice", 49, "2026-01-01"),
            ),
        )

    def test_the_words_never_stand_for_an_exception(self) -> None:
        own = (
            "- An apprentice: `apprentice` from 1 January 2027; before it, the text gives this "
            "class no different answer."
        )
        result = self.check_notes(own, AGRICULTURE)
        self.assertEqual(result.problems, (unnamed("apprentice", 49, "2026-01-01"),))

    def test_a_line_that_names_an_exception_a_version_lacks(self) -> None:
        data = report()
        cell_of(data)["versions"][1].update(exceptions=[0], precedence=[])
        result = self.check_notes(APPRENTICE, AGRICULTURE, YOUNG, data=data)
        self.assertEqual(
            result.problems,
            (f"{NOTES}:{FIRST + 1}: `agriculture` is no exception of the version from 2027-01-01",),
        )

    def test_a_line_for_days_the_cell_does_not_cover(self) -> None:
        before = "- Until 31 December 2025: the text gives this class no different answer."
        result = self.check_notes(APPRENTICE, AGRICULTURE, before)
        self.assertEqual(
            result.problems,
            (
                f"{NOTES}:{FIRST + 2}: the line holds for the days until 2025-12-31, when the "
                "cell has no version",
            ),
        )

    def test_the_general_branch_answers_a_class_that_the_answer_holds(self) -> None:
        general = "- A worker of 18, whose rate the answer holds: `statutory-rate`."
        result = self.check_notes(APPRENTICE, AGRICULTURE, general)
        self.assertEqual(result.status, PASSED, result.problems)

    def test_a_name_after_on_is_a_local_fact(self) -> None:
        fact = "- From 1 January 2026, section 4: `apprentice`, on the fact `agriculture`."
        result = self.check_notes(fact, YOUNG)
        self.assertEqual(
            result.problems,
            (unnamed("agriculture", 58, "2026-01-01"), unnamed("agriculture", 58, "2027-01-01")),
        )

    def test_words_that_leave_a_class_out_fail(self) -> None:
        choices = (
            "- The cell does not encode it, and answers so only because it is not asked about."
        )
        result = self.check_notes(APPRENTICE, AGRICULTURE, YOUNG, choices=choices)
        line = FIRST + 3 + 3
        self.assertEqual(
            [problem.split(":")[0:3] for problem in result.problems],
            [[NOTES, str(line), ' "not encode"'], [NOTES, str(line), ' "not asked"']],
        )

    def test_words_on_what_a_topic_asks_pass(self) -> None:
        choices = "- The topic does not ask about the pay of a worker on call."
        result = self.check_notes(APPRENTICE, AGRICULTURE, YOUNG, choices=choices)
        self.assertEqual(result.status, PASSED, result.problems)

    def test_notes_with_no_section(self) -> None:
        text = "# Notes\n\n## What the text says\n\n- The rate.\n\n## Choices\n\n- None.\n"
        result = self.run_check(files={**owl_cells.CELL, NOTES: text})
        self.assertEqual(len(result.problems), 1)
        self.assertTrue(
            result.problems[0].startswith(f'{NOTES}: there is no section "## Classes"'),
            result.problems,
        )

    def test_a_section_with_no_list(self) -> None:
        result = self.check_notes("Every class has its branch.")
        self.assertEqual(len(result.problems), 1)
        self.assertTrue(
            result.problems[0].startswith(f'{NOTES}: "Classes" has no list'), result.problems
        )

    def test_a_cell_with_no_notes(self) -> None:
        result = self.run_check()
        self.assertEqual(result.problems, (f"{FOLDER}: the cell has no NOTES.md",))

    def test_a_cell_the_report_leaves_out(self) -> None:
        data = report()
        data["cells"] = []
        result = self.check_notes(APPRENTICE, AGRICULTURE, data=data)
        self.assertEqual(
            result.problems, (f"{FOLDER}: the lint's report says nothing about this cell",)
        )

    def test_a_change_to_a_review_alone_reads_no_cell(self) -> None:
        result = self.run_check(files={f"{FOLDER}/reviews/1/NOTES.md": "# A review\n"})
        self.assertEqual(result.status, PASSED, result.problems)
        self.assertEqual(result.notes, (READ_NONE,))

    def merge_with_no_classes(self, *left_out: str) -> None:
        """Put the cell on main with notes that have no "Classes", without the files named."""
        files = {**owl_cells.CELL, NOTES: "# Notes\n", CASES: "-- proved by decide\n"}
        kept = {path: text for path, text in files.items() if path not in left_out}
        self.base = owl_testing.commit(self.repo, kept, "a cell merged before the rule")

    def test_maintenance_of_a_merged_cells_cases_alone_reads_no_cell(self) -> None:
        self.merge_with_no_classes()
        result = self.run_check(files=CONVERTED, kind="maintenance")
        self.assertEqual(result.status, PASSED, result.problems)
        self.assertEqual(result.notes, (READ_NONE,))

    def test_any_other_change_to_a_cell_reads_it(self) -> None:
        def assert_read(result: Outcome) -> None:
            self.assertEqual(result.status, FAILED)
            self.assertEqual(len(result.problems), 1, result.problems)
            self.assertIn('there is no section "## Classes"', result.problems[0])

        self.merge_with_no_classes()
        for kind in ("amendment", "refresh", None):
            with self.subTest(kind=kind):
                assert_read(self.run_check(files=CONVERTED, kind=kind))
        for name in ("NOTES.md", "Encoding.lean", "Local.lean", "cell.toml"):
            with self.subTest(also=name):
                files = {**CONVERTED, f"{FOLDER}/{name}": "# Changed too\n"}
                assert_read(self.run_check(files=files, kind="maintenance"))
        with self.subTest("every cell"):
            assert_read(self.run_check(files=CONVERTED, kind="maintenance", everything=True))
        with self.subTest("a cell that is not on main"):
            owl_testing.git(self.repo, "checkout", "--quiet", "--detach", f"{self.base}~1")
            self.merge_with_no_classes(f"{FOLDER}/cell.toml")
            assert_read(self.run_check(files=CONVERTED, kind="maintenance"))

    def test_all_reads_every_cell(self) -> None:
        self.base = owl_testing.commit(
            self.repo, {**owl_cells.CELL, NOTES: notes(APPRENTICE)}, "the cell"
        )
        other = {"OWL/World/ZZ/README.md": "Zedland\n"}
        self.assertEqual(self.run_check(files=other).status, PASSED)
        result = self.run_check(files=other, everything=True)
        self.assertEqual(
            result.problems,
            (unnamed("agriculture", 58, "2026-01-01"), unnamed("agriculture", 58, "2027-01-01")),
        )


class Periods(unittest.TestCase):
    def test_the_periods_a_line_may_open_with(self) -> None:
        for text, expected in (
            ("From 1 July 2022, section 6: `short-list`.", Span("2022-07-01", None)),
            ("Since 2015: no class.", Span("2015-01-01", None)),
            ("From 1 July 1990 to 31 December 2014, section 3:", Span("1990-07-01", "2014-12-31")),
            ("from 1 July to 31 December 2014", Span("2014-07-01", "2014-12-31")),
            ("Until 30 June 2026 no provision read", Span(None, "2026-06-30")),
            ("Before 1 January 2001 no provision read", Span(None, "2000-12-31")),
            ("In 2026, one rate", Span("2026-01-01", "2026-12-31")),
            ("in each version", Span()),
            ("in each version from 19 August 1982", Span("1982-08-19", None)),
            ("From 2026-07-01, the bylaw", Span("2026-07-01", None)),
        ):
            with self.subTest(text):
                self.assertEqual(classes.period(text), expected)

    def test_a_line_that_opens_with_no_period(self) -> None:
        for text in ("The classes the topic names:", "22.1, until 8 January 2003", "a spouse"):
            with self.subTest(text):
                self.assertIsNone(classes.period(text))

    def test_a_span_meets_the_versions_that_share_a_day_with_it(self) -> None:
        version = lintreport.Period("2026-01-01", "2026-12-31")
        self.assertTrue(Span(None, "2026-01-01").meets(version))
        self.assertTrue(Span("2026-12-31", None).meets(version))
        self.assertFalse(Span(None, "2025-12-31").meets(version))
        self.assertFalse(Span("2027-01-01", None).meets(version))


class Mentions(unittest.TestCase):
    names = frozenset(
        {"refugee", "ibero-american", "listed-country", "sephardic", "spouse", "apprentice"}
    )

    def mentioned(self, text: str) -> list[tuple[str, Span | None]]:
        """Return the branches a line names, with their own periods."""
        return classes.mentions(text, set(self.names))

    def test_names_after_on_are_local_facts(self) -> None:
        self.assertEqual(
            self.mentioned("five years, `refugee`, on `refugee` or `asylum`;"),
            [("refugee", None)],
        )

    def test_a_name_followed_by_on_is_a_branch_again(self) -> None:
        self.assertEqual(
            [
                name
                for name, _ in self.mentioned(
                    "two years, `ibero-american` on `iberoamerican`, `listed-country` on "
                    "`listed`, and `sephardic` on `sephardic`."
                )
            ],
            ["ibero-american", "listed-country", "sephardic"],
        )

    def test_a_branch_followed_by_its_own_period(self) -> None:
        self.assertEqual(
            self.mentioned("a spouse: `spouse` in each version from 19 August 1982; before it,"),
            [("spouse", Span("1982-08-19", None))],
        )
        self.assertEqual(
            self.mentioned("an apprentice: `apprentice` from 1 July 2026; before it"),
            [("apprentice", Span("2026-07-01", None))],
        )

    def test_backticks_that_name_no_branch(self) -> None:
        self.assertEqual(self.mentioned("a `human` blocker on `reasonable`"), [])


class Lists(unittest.TestCase):
    def test_lines_continue_and_a_paragraph_ends_the_list(self) -> None:
        lines = list(
            enumerate(
                [
                    "Every class, with its branch.",
                    "",
                    "- From 1 July 2026:",
                    "  - an apprentice,",
                    "    paid the national rate: `apprentice`.",
                    "",
                    "Those that the topic leaves out are under What the text says.",
                ],
                1,
            )
        )
        found = list(classes.leaves(classes.items(lines)))
        self.assertEqual(
            [item.text for item in found], ["an apprentice, paid the national rate: `apprentice`."]
        )
        self.assertEqual(classes.holds_for(found[0]), Span("2026-07-01", None))


if __name__ == "__main__":
    unittest.main()
