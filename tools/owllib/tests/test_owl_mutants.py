"""Tests for the mutation check: its changes, how it makes them, and how it judges each.

The cell is Zedland's minimum-wage cell: its Encoding.lean and cell.toml as the repository
holds them, and the example report of lint-report/1, which the lint wrote over it. Zedland
and its law are invented. No test runs the lint or lake: a fake lint reads each amount and
date back from a copy's text at the places the example gives, and the end of each negated
condition, and a fake build answers as a test says.
"""

from __future__ import annotations

import contextlib
import io
import re
import sys
import tempfile
import unittest
from collections.abc import Callable, Sequence
from pathlib import Path
from typing import Any
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import cli, lintreport, mutants
from owllib.lintreport import Place, Span
from owllib.mutants import CONDITION, Built, Change, Edit, MutantError
from owllib.tests import owl_cells

FOLDER = owl_cells.FOLDER
ENCODING = owl_cells.ENCODING
TEXT = (owl_cells.ROOT / ENCODING).read_text(encoding="utf-8")
CELLS = f"{FOLDER}/Cases.lean"
REVIEW = f"{FOLDER}/reviews/1/Cases.lean"
TOML = f"{FOLDER}/cell.toml"
TOML_TEXT = (owl_cells.ROOT / TOML).read_text(encoding="utf-8")
FIRST_DAY = 'covers_from = "2026-01-01"'
MODULE = "OWL.World.ZZ.Cells.LaborMinimumWage"
CELL_ID = "ZZ:labor.minimum-wage"
APPRENTICE = "l.apprentice"
AGRICULTURE = "l.sector == .agriculture"


def at(line: int, column: int, file: str = ENCODING) -> Place:
    """Return a place, line and column from 1."""
    return Place(file, line, column)


def example(change: Callable[[dict[str, Any]], None] | None = None) -> lintreport.Cell:
    """Return the example's cell, after a change to its data."""
    data = owl_cells.report()
    if change is not None:
        change(owl_cells.cell_of(data))
    return lintreport.parse(data).cells[0]


def numbers(cell: dict[str, Any], values: Sequence[int]) -> None:
    """Make the encoding's amounts numbers, on lines 10 on, and leave out its versions and
    the places of its conditions.

    Outcomes and cases point at the first two amounts by index, so those stay where they
    are in the list: they become the first two numbers, or move to Cases.lean.
    """
    amounts = [
        {"form": "number", "value": v, "at": owl_cells.place(10 + i)} for i, v in enumerate(values)
    ]
    for index in (0, 1):
        moved = {**cell["amounts"][index], "at": owl_cells.place(300 + index, CELLS)}
        cell["amounts"][index] = amounts.pop(0) if amounts else moved
    cell["amounts"] += amounts
    cell["versions"] = []
    unplace(cell)


def unplace(cell: dict[str, Any], name: str | None = None) -> None:
    """Give one exception's condition no place, or every exception's, as for a named applies."""
    for branch in cell["branches"]:
        if name is None or branch["name"] == name:
            branch["condition"] = None


def literal_at(text: str, place: dict[str, Any]) -> str:
    """Return the structure literal at a place the report gives."""
    start = mutants.offset(text, lintreport.place(place))
    return text[start : mutants.literal_end(text, start)]


def field(literal: str, name: str) -> int:
    """Return a numeral field of a literal."""
    found = re.search(rf"\b{name} := ([0-9]+)", literal)
    assert found is not None, (name, literal)
    return int(found[1])


def read_back(text: str) -> dict[str, Any]:
    """Return the example report with Encoding.lean's amounts and dates read from `text`."""
    data = owl_cells.report()
    cell = owl_cells.cell_of(data)
    for amount in cell["amounts"]:
        if amount["at"]["file"] == ENCODING:
            amount["minor"] = field(literal_at(text, amount["at"]), "minor")
    for dated in cell["dates"]:
        if dated["at"]["file"] == ENCODING:
            literal = literal_at(text, dated["at"])
            year, month, day = (field(literal, name) for name in mutants.DATE_FIELDS)
            dated["date"] = f"{year:04}-{month:02}-{day:02}"
    for branch in cell["branches"]:
        span = branch["condition"]
        if span is not None:
            start, end = lintreport.place(span["start"]), lintreport.place(span["end"])
            before = mutants.span_text(TEXT, Span(start, end))
            negated = f"!({before})"
            if text.startswith(negated, mutants.offset(text, start)):
                span["end"] = {**span["end"], "column": span["end"]["column"] + 3}
    return data


class Plan(unittest.TestCase):
    def test_the_minimum_wage_cell_has_six_places_and_eight_changes(self) -> None:
        changes, places = mutants.plan(example(), TEXT)
        self.assertEqual(places, 6)
        self.assertEqual(
            [change.shown() for change in changes],
            [
                f"{ENCODING}:52:27: condition of apprentice, {APPRENTICE} → !({APPRENTICE})",
                f"{ENCODING}:61:27: condition of agriculture, {AGRICULTURE} → !({AGRICULTURE})",
                f"{ENCODING}:71:18: first day 2026-01-01 → 2026-01-02, the cell's first day "
                "with it",
                f"{ENCODING}:78:45: money minor 1250 → 1251",
                f"{ENCODING}:85:27: first day 2027-01-01 → 2027-01-02, the version before it "
                "ending a day later",
                f"{ENCODING}:91:45: money minor 1300 → 1301",
                f"{ENCODING}:78:45: money minor 1250 → 1249",
                f"{ENCODING}:91:45: money minor 1300 → 1299",
            ],
        )

    def test_a_first_day_moves_with_the_day_that_joins_it(self) -> None:
        changes, _ = mutants.plan(example(), TEXT)
        firsts = [change for change in changes if change.edit.form == mutants.DATE]
        self.assertEqual(
            [change.joined for change in firsts],
            [
                Edit(at(99, 26), mutants.DATE, "2026-01-01", "2026-01-02"),
                Edit(at(72, 22), mutants.DATE, "2026-12-31", "2027-01-01"),
            ],
        )

    def test_only_the_encodings_amounts_change(self) -> None:
        changes, _ = mutants.plan(example(), TEXT)
        self.assertEqual({edit.place.file for c in changes for edit in c.edits}, {ENCODING})

    def test_each_place_changes_once_before_any_changes_twice_and_8_at_most(self) -> None:
        changes, places = mutants.plan(example(lambda cell: numbers(cell, range(6))), TEXT)
        self.assertEqual(places, 6)
        self.assertEqual(
            [(c.edit.place.line, c.edit.after) for c in changes],
            [
                (10, "1"),
                (11, "2"),
                (12, "3"),
                (13, "4"),
                (14, "5"),
                (15, "6"),
                (11, "0"),
                (12, "1"),
            ],
        )

    def test_an_amount_is_never_changed_below_zero(self) -> None:
        changes, places = mutants.plan(example(lambda cell: numbers(cell, [0])), TEXT)
        self.assertEqual((places, [c.edit.after for c in changes]), (1, ["1"]))

    def test_a_first_version_that_begins_before_the_cell_is_left_alone(self) -> None:
        def earlier(cell: dict[str, Any]) -> None:
            cell["versions"][0]["in_force"]["start"] = "2025-06-01"
            cell["dates"][0]["date"] = "2025-06-01"

        changes, _ = mutants.plan(example(earlier), TEXT)
        self.assertNotIn(at(71, 18), [c.edit.place for c in changes])
        self.assertIn(at(85, 27), [c.edit.place for c in changes])

    def test_a_day_written_by_a_name_gives_no_change(self) -> None:
        def named(cell: dict[str, Any]) -> None:
            cell["dates"] = [dated for dated in cell["dates"] if dated["at"]["line"] != 72]

        changes, places = mutants.plan(example(named), TEXT)
        self.assertNotIn(at(85, 27), [c.edit.place for c in changes])
        self.assertEqual(places, 5)

    def test_a_cell_with_no_amount_and_no_version_has_nothing_to_change(self) -> None:
        self.assertEqual(mutants.plan(example(lambda cell: numbers(cell, [])), TEXT), ([], 0))

    def test_each_exceptions_condition_is_negated_where_the_report_places_it(self) -> None:
        changes, _ = mutants.plan(example(), TEXT)
        self.assertEqual(
            [change.edit for change in changes if change.edit.form == CONDITION],
            [
                Edit(at(52, 27), CONDITION, APPRENTICE, f"!({APPRENTICE})", "apprentice"),
                Edit(at(61, 27), CONDITION, AGRICULTURE, f"!({AGRICULTURE})", "agriculture"),
            ],
        )
        self.assertEqual([c.joined for c in changes if c.edit.form == CONDITION], [None, None])

    def test_a_condition_the_report_does_not_place_is_not_negated(self) -> None:
        cell = example(lambda data: unplace(data, "agriculture"))
        changes, places = mutants.plan(cell, TEXT)
        self.assertEqual(places, 5)
        self.assertEqual([c.edit.name for c in changes if c.edit.form == CONDITION], ["apprentice"])
        self.assertEqual([branch.name for branch in mutants.unnegated(cell)], ["agriculture"])
        self.assertEqual(mutants.unnegated(example()), ())

    def test_a_condition_placed_outside_the_file_is_refused(self) -> None:
        def outside(cell: dict[str, Any]) -> None:
            span = cell["branches"][0]["condition"]
            span["start"]["line"] = span["end"]["line"] = 999

        with self.assertRaisesRegex(MutantError, "is not in the file"):
            mutants.plan(example(outside), TEXT)


class Changing(unittest.TestCase):
    def test_money_changes_by_its_minor_unit_and_nothing_else(self) -> None:
        change = Change(Edit(at(78, 45), "money", "1250", "1251"))
        new = mutants.changed(TEXT, change)
        self.assertEqual(new, TEXT.replace("minor := 1250,", "minor := 1251,", 1))
        self.assertEqual(new.count("1251"), TEXT.count("1251") + 1)

    def test_a_first_day_and_the_last_day_before_it_change_together(self) -> None:
        [change] = [c for c in mutants.plan(example(), TEXT)[0] if c.edit.place == at(85, 27)]
        lines = mutants.changed(TEXT, change).split("\n")
        self.assertEqual(lines[71], "        stop := some { year := 2027, month := 1, day := 1 } }")
        self.assertEqual(
            lines[84], "  { inForce := { start := { year := 2027, month := 1, day := 2 } }"
        )
        self.assertEqual(lines[70], TEXT.split("\n")[70])

    def test_the_first_versions_day_moves_the_cells_first_day(self) -> None:
        [change] = [c for c in mutants.plan(example(), TEXT)[0] if c.edit.place == at(71, 18)]
        lines = mutants.changed(TEXT, change).split("\n")
        self.assertIn("{ year := 2026, month := 1, day := 2 }", lines[70])
        self.assertIn("{ year := 2026, month := 1, day := 2 }", lines[98])

    def test_the_cells_first_day_moves_covers_from_too(self) -> None:
        [change] = [c for c in mutants.plan(example(), TEXT)[0] if c.edit.place == at(71, 18)]
        self.assertEqual(
            mutants.covered(TOML_TEXT, change),
            TOML_TEXT.replace(FIRST_DAY, 'covers_from = "2026-01-02"'),
        )

    def test_only_the_first_versions_day_moves_the_cells(self) -> None:
        moving = [c.edit.place for c in mutants.plan(example(), TEXT)[0] if c.moves_cell]
        self.assertEqual(moving, [at(71, 18)])

    def test_a_cell_toml_that_does_not_give_the_day_on_one_line_is_refused(self) -> None:
        [change] = [c for c in mutants.plan(example(), TEXT)[0] if c.edit.place == at(71, 18)]
        for text in (
            TOML_TEXT.replace(FIRST_DAY, 'covers_from = "2025-12-31"'),
            TOML_TEXT.replace(FIRST_DAY, f"# {FIRST_DAY}"),
            f"{TOML_TEXT}{FIRST_DAY}\n",
        ):
            with self.subTest(text=text), self.assertRaisesRegex(MutantError, FIRST_DAY):
                mutants.covered(text, change)

    def test_a_day_rolls_over_a_month_and_a_year(self) -> None:
        text = "def x : Date := { year := 2026, month := 12, day := 31 }\n"
        edit = Edit(at(1, 17, "x"), mutants.DATE, "2026-12-31", "2027-01-01")
        self.assertEqual(
            mutants.edited(text, edit), "def x : Date := { year := 2027, month := 1, day := 1 }\n"
        )

    def test_each_form_changes_its_own_field(self) -> None:
        duration = "{ count := 3, unit := .workingDay 5 }"
        for form, text, before, after, expected in (
            ("ratio", "{ num := 1, den := 2 }", "1", "2", "{ num := 2, den := 2 }"),
            ("duration", duration, "3", "2", duration.replace("3", "2")),
            ("age", "{ years := 18, months := 6 }", "18", "19", "{ years := 19, months := 6 }"),
            ("number", "5000)] [s11]", "5000", "4999", "4999)] [s11]"),
        ):
            with self.subTest(form):
                edit = Edit(at(1, 1, "x"), form, before, after)
                self.assertEqual(mutants.edited(text, edit), expected)

    def test_a_condition_is_negated_in_place_on_one_line_or_several(self) -> None:
        one = Edit(at(52, 27), CONDITION, APPRENTICE, f"!({APPRENTICE})", "apprentice")
        self.assertEqual(
            mutants.edited(TEXT, one),
            TEXT.replace(f"=> {APPRENTICE}\n", f"=> !({APPRENTICE})\n", 1),
        )
        text = "  applies := fun _ l =>\n    l.age < 18 ||\n      l.trainee\n  outcome := x"
        before = "l.age < 18 ||\n      l.trainee"
        self.assertEqual(mutants.span_text(text, Span(at(2, 5, "x"), at(3, 16, "x"))), before)
        several = Edit(at(2, 5, "x"), CONDITION, before, f"!({before})", "young")
        self.assertEqual(
            mutants.edited(text, several),
            "  applies := fun _ l =>\n    !(l.age < 18 ||\n      l.trainee)\n  outcome := x",
        )

    def test_a_span_ends_at_most_just_after_its_lines_last_character(self) -> None:
        self.assertEqual(mutants.span_text("ab\ncd", Span(at(2, 1, "x"), at(2, 3, "x"))), "cd")
        for end, reason in ((at(2, 4, "x"), "is not in the file"), (at(2, 1, "x"), "ends")):
            with self.subTest(reason), self.assertRaisesRegex(MutantError, reason):
                mutants.span_text("ab\ncd", Span(at(2, 1, "x"), end))
        with self.assertRaisesRegex(MutantError, "is not in the file"):
            mutants.offset("ab\ncd", at(2, 3, "x"))

    def test_a_literal_that_is_not_the_reports_is_refused(self) -> None:
        for edit, reason in (
            (Edit(at(78, 45), "money", "1300", "1301"), "does not write minor := 1300 once"),
            (Edit(at(78, 44), "money", "1250", "1251"), "not a structure literal's brace"),
            (Edit(at(999, 1), "money", "1250", "1251"), "is not in the file"),
            (Edit(at(91, 46), "number", "1300", "1301"), "is not at"),
            (
                Edit(at(52, 27), CONDITION, "l.trainee", "!(l.trainee)", "apprentice"),
                "the condition of apprentice is not at",
            ),
        ):
            with self.subTest(reason), self.assertRaisesRegex(MutantError, reason):
                mutants.edited(TEXT, edit)

    def test_a_field_written_twice_is_refused(self) -> None:
        edit = Edit(at(1, 1, "x"), "money", "1", "2")
        with self.assertRaisesRegex(MutantError, "once"):
            mutants.edited("{ minor := 1, minor := 1 }", edit)

    def test_braces_in_strings_and_comments_do_not_close_a_literal(self) -> None:
        text = '{ quote := "a } b", -- }\n  note := /- } /- } -/ -/ 1, minor := 7 } tail'
        self.assertEqual(text[: mutants.literal_end(text, 0)], text.removesuffix(" tail"))
        for broken in ('{ quote := "a }', "{ /- } ", "{ x := 1 "):
            with self.subTest(broken), self.assertRaises(MutantError):
                mutants.literal_end(broken, 0)


class Reading(unittest.TestCase):
    def test_a_change_took_only_where_the_report_reads_it(self) -> None:
        changes, _ = mutants.plan(example(), TEXT)
        before = lintreport.parse(read_back(TEXT))
        for change in changes:
            with self.subTest(change.shown()):
                new = mutants.changed(TEXT, change)
                after = lintreport.parse(read_back(new))
                self.assertTrue(mutants.took(after, FOLDER, change, new))
                self.assertFalse(mutants.took(before, FOLDER, change, TEXT))
                self.assertFalse(mutants.took(after, "OWL/World/ZZ/Cells/Other", change, new))

    def test_a_negated_condition_took_only_as_its_own_exceptions(self) -> None:
        [change] = [c for c in mutants.plan(example(), TEXT)[0] if c.edit.name == "apprentice"]
        new = mutants.changed(TEXT, change)

        def renamed(text: str) -> dict[str, Any]:
            data = read_back(text)
            owl_cells.cell_of(data)["branches"][0]["name"] = "trainee"
            return data

        self.assertFalse(mutants.took(lintreport.parse(renamed(new)), FOLDER, change, new))
        moved = lintreport.parse(read_back(new))
        self.assertFalse(mutants.took(moved, FOLDER, change, TEXT))

    def test_modules_are_named_as_lake_builds_them(self) -> None:
        self.assertEqual(mutants.module(REVIEW), f"{MODULE}.reviews.«1».Cases")
        self.assertEqual(mutants.module(ENCODING), f"{MODULE}.Encoding")


class Mutating(unittest.TestCase):
    """The loop, with a fake lint and a fake build in folders of a test's own."""

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.place = Path(self.folder.name)
        self.source = self.place / "source"
        files = {
            "lakefile.toml": 'name = "OpenWorldLaws"\n',
            "lean-toolchain": "leanprover/lean4:v4.36.0\n",
            ENCODING: TEXT,
            TOML: TOML_TEXT,
            CELLS: "-- the author's cases\n",
            REVIEW: "-- the review's cases\n",
            "tools/not-copied.py": "",
            ".lake/build/lib/lean/OWL/Core.olean": "compiled\n",
        }
        for name, text in files.items():
            path = self.source / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text, encoding="utf-8")
        self.work = self.place / "work"
        self.builds: list[tuple[str, tuple[str, ...]]] = []
        self.linted: list[str] = []
        self.tomls: dict[str, str] = {}
        self.fails: Callable[[Path, Sequence[str]], bool] = lambda folder, modules: (
            folder.name != "base" and modules != [f"{MODULE}.Encoding"]
        )
        self.lint_reads: Callable[[str], dict[str, Any]] = read_back

    def tearDown(self) -> None:
        self.folder.cleanup()

    def lint(self, folder: Path) -> lintreport.Report:
        self.linted.append(folder.name)
        self.tomls[folder.name] = (folder / TOML).read_text(encoding="utf-8")
        return lintreport.parse(self.lint_reads((folder / ENCODING).read_text(encoding="utf-8")))

    def build(self, folder: Path, modules: Sequence[str]) -> Built:
        self.assertTrue(folder.is_relative_to(self.work), folder)
        self.builds.append((folder.name, tuple(modules)))
        return Built(1, "a case does not hold") if self.fails(folder, modules) else Built(0)

    def mutate(self) -> mutants.Result:
        return mutants.mutate(self.source, FOLDER, self.work, lint=self.lint, build=self.build)

    def test_every_change_is_built_in_a_copy_of_its_own_with_every_case(self) -> None:
        result = self.mutate()
        self.assertEqual(result.word, mutants.CAUGHT)
        self.assertEqual([e.ending for e in result.endings], [mutants.CAUGHT] * 8)
        cases = (f"{MODULE}.Cases", f"{MODULE}.reviews.«1».Cases")
        self.assertEqual(self.builds[:2], [("base", (f"{MODULE}.Encoding",)), ("base", cases)])
        self.assertEqual(self.builds[2:4], [("1", (f"{MODULE}.Encoding",)), ("1", cases)])
        self.assertEqual(self.linted, ["base", "1", "2", "3", "4", "5", "6", "7", "8"])
        self.assertEqual((self.source / ENCODING).read_text(encoding="utf-8"), TEXT)
        self.assertEqual(sorted(p.name for p in self.work.iterdir()), ["base"])
        base = self.work / "base"
        self.assertFalse((base / "tools").exists())
        self.assertTrue((base / ".lake/build/lib/lean/OWL/Core.olean").is_file())
        self.assertEqual(result.lines()[-1], "  8 caught")
        self.assertIn(
            f"  caught    {ENCODING}:52:27: condition of apprentice, {APPRENTICE} → "
            f"!({APPRENTICE})",
            result.lines(),
        )

    def test_a_change_that_every_case_lets_through_survived(self) -> None:
        survivor = f"{ENCODING}:78:45: money minor 1250 → 1251"

        def fails(folder: Path, modules: Sequence[str]) -> bool:
            if folder.name == "base" or modules == [f"{MODULE}.Encoding"]:
                return False
            return (folder / ENCODING).read_text(encoding="utf-8").count("1251") == TEXT.count(
                "1251"
            )

        self.fails = fails
        result = self.mutate()
        self.assertEqual(result.word, mutants.SURVIVED)
        self.assertIn(f"  SURVIVED  {survivor}", result.lines())
        self.assertIn("  7 caught, 1 survived", result.lines())
        self.assertEqual(mutants.word([result, mutants.Result(FOLDER)]), mutants.SURVIVED)

    def test_the_copy_that_moves_the_cells_first_day_gives_it_in_cell_toml(self) -> None:
        result = self.mutate()
        self.assertEqual(result.word, mutants.CAUGHT)
        moved = {name: text for name, text in self.tomls.items() if text != TOML_TEXT}
        self.assertEqual(
            list(moved.values()), [TOML_TEXT.replace(FIRST_DAY, 'covers_from = "2026-01-02"')]
        )
        [name] = moved
        self.assertTrue(result.endings[int(name) - 1].change.moves_cell)
        self.assertEqual((self.source / TOML).read_text(encoding="utf-8"), TOML_TEXT)

    def test_a_cell_toml_that_does_not_give_the_first_day_leaves_that_change_unmade(
        self,
    ) -> None:
        (self.source / TOML).write_text(
            TOML_TEXT.replace(FIRST_DAY, 'covers_from = "2025-12-31"'), encoding="utf-8"
        )
        result = self.mutate()
        [unmade] = [e for e in result.endings if e.ending == mutants.NOT_MADE]
        self.assertTrue(unmade.change.moves_cell)
        self.assertEqual(unmade.reason, f"cell.toml does not give {FIRST_DAY} on one line")
        self.assertEqual(result.word, mutants.UNJUDGED)
        self.assertEqual(len(self.linted), 1 + 7)

    def test_a_change_the_lint_does_not_read_was_not_made(self) -> None:
        self.lint_reads = lambda text: read_back(TEXT)
        result = self.mutate()
        self.assertEqual({e.ending for e in result.endings}, {mutants.NOT_MADE})
        self.assertEqual(result.endings[0].reason, "the lint does not read the change at its place")
        self.assertEqual(result.word, mutants.UNJUDGED)
        self.assertEqual(len(self.builds), 2)

    def test_a_change_after_which_the_encoding_does_not_build_is_invalid(self) -> None:
        self.fails = lambda folder, modules: folder.name != "base"
        result = self.mutate()
        self.assertEqual({e.ending for e in result.endings}, {mutants.INVALID})
        self.assertEqual(result.endings[0].reason, "the encoding does not build with it")
        self.assertIn("  8 invalid", result.lines())
        self.assertEqual(result.word, mutants.NOTHING)
        self.assertEqual(len(self.builds), 2 + 8)

    def test_an_invalid_change_leaves_the_others_to_decide(self) -> None:
        def fails(folder: Path, modules: Sequence[str]) -> bool:
            text = (folder / ENCODING).read_text(encoding="utf-8")
            return folder.name != "base" and ("1249" in text or modules != [f"{MODULE}.Encoding"])

        self.fails = fails
        result = self.mutate()
        self.assertEqual([e.ending for e in result.endings].count(mutants.INVALID), 1)
        self.assertIn("  7 caught, 1 invalid", result.lines())
        self.assertEqual(result.word, mutants.CAUGHT)

    def test_cases_that_do_not_hold_as_they_are_judge_nothing(self) -> None:
        self.fails = lambda folder, modules: modules != [f"{MODULE}.Encoding"]
        result = self.mutate()
        self.assertEqual(result.word, mutants.UNJUDGED)
        self.assertEqual(
            result.lines(),
            [
                f"{FOLDER}: no change was judged: the cell and its cases do not all build as "
                "they are: a case does not hold"
            ],
        )

    def test_a_cell_the_lint_rejects_is_not_judged(self) -> None:
        def rejected(text: str) -> dict[str, Any]:
            data = read_back(text)
            data["passed"] = False
            data["problems"] = [
                {"file": CELLS, "line": 3, "column": 1, "rule": "command", "message": "no"}
            ]
            return data

        self.lint_reads = rejected
        result = self.mutate()
        self.assertEqual(result.word, mutants.UNJUDGED)
        self.assertIn(f"{CELLS}:3:1: [command] no", result.unjudged or "")
        self.assertEqual(self.builds, [])

    def test_a_lint_that_cannot_run_judges_nothing(self) -> None:
        def broken(folder: Path) -> lintreport.Report:
            raise MutantError(f"the lint stopped in {folder.name}")

        result = mutants.mutate(self.source, FOLDER, self.work, lint=broken, build=self.build)
        self.assertEqual(
            result.unjudged, "the lint could not read the cell: the lint stopped in base"
        )

    def test_a_condition_no_copy_can_negate_is_said_and_flags_nothing(self) -> None:
        def named(text: str) -> dict[str, Any]:
            data = read_back(text)
            unplace(owl_cells.cell_of(data), "agriculture")
            return data

        self.lint_reads = named
        result = self.mutate()
        self.assertEqual(result.word, mutants.CAUGHT)
        self.assertEqual(len(result.endings), 7)
        self.assertEqual(result.lines()[0], f"{FOLDER}: 5 places to change, 7 changes")
        self.assertEqual(
            result.lines()[-2:],
            [
                f"  skipped   {ENCODING}:58:3: the condition of agriculture is not written as a "
                "fun, so no copy negates it",
                "  7 caught",
            ],
        )

    def test_a_report_that_does_not_fit_the_encoding_judges_nothing(self) -> None:
        def outside(text: str) -> dict[str, Any]:
            data = read_back(text)
            span = owl_cells.cell_of(data)["branches"][0]["condition"]
            span["start"]["line"] = span["end"]["line"] = 999
            return data

        self.lint_reads = outside
        result = self.mutate()
        self.assertEqual(result.word, mutants.UNJUDGED)
        self.assertEqual(
            result.unjudged,
            f"the lint's report does not fit the cell's Encoding.lean: {ENCODING}:999:27 is "
            "not in the file",
        )
        self.assertEqual(self.builds, [])

    def test_a_cell_with_nothing_to_change_is_not_a_flag(self) -> None:
        def empty(text: str) -> dict[str, Any]:
            data = read_back(text)
            numbers(owl_cells.cell_of(data), [])
            return data

        self.lint_reads = empty
        result = self.mutate()
        self.assertEqual(result.word, mutants.NOTHING)
        self.assertEqual(self.builds, [])
        self.assertIn("nothing to change", result.lines()[0])
        said = " the condition of {} is not written as a fun, so no copy negates it"
        self.assertEqual(
            [line.split(":")[-1] for line in result.lines()[1:]],
            [said.format("apprentice"), said.format("agriculture")],
        )

    def test_the_work_folder_starts_empty(self) -> None:
        self.work.mkdir()
        (self.work / "left").write_text("", encoding="utf-8")
        with self.assertRaisesRegex(MutantError, "is not empty"):
            self.mutate()


class Words(unittest.TestCase):
    def test_the_word_of_several_cells(self) -> None:
        caught = mutants.Ending(Change(Edit(at(1, 1), "number", "1", "2")), mutants.CAUGHT)
        survived = mutants.Ending(caught.change, mutants.SURVIVED)
        unmade = mutants.Ending(caught.change, mutants.NOT_MADE, "why")
        invalid = mutants.Ending(caught.change, mutants.INVALID, "why")
        for results, expected in (
            ([], mutants.NOTHING),
            ([mutants.Result(FOLDER)], mutants.NOTHING),
            ([mutants.Result(FOLDER, 1, (invalid,))], mutants.NOTHING),
            ([mutants.Result(FOLDER, 1, (caught,))], mutants.CAUGHT),
            ([mutants.Result(FOLDER, 1, (caught, invalid))], mutants.CAUGHT),
            ([mutants.Result(FOLDER, 1, (caught, unmade))], mutants.UNJUDGED),
            ([mutants.Result(FOLDER, unjudged="why")], mutants.UNJUDGED),
            (
                [mutants.Result(FOLDER, 1, (unmade,)), mutants.Result(FOLDER, 1, (survived,))],
                mutants.SURVIVED,
            ),
        ):
            with self.subTest(expected):
                self.assertEqual(mutants.word(results), expected)
                self.assertIn(mutants.word(results), mutants.WORDS)


class Command(unittest.TestCase):
    """owl review --mutants, with the copies left to a stand-in."""

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = Path(self.folder.name)
        self.arguments = ["--root", str(self.root), "review", CELL_ID, "--assignment", "1"]

    def tearDown(self) -> None:
        self.folder.cleanup()

    def run_command(self, result: mutants.Result) -> tuple[int, str, mock.MagicMock]:
        output = io.StringIO()
        with (
            mock.patch.object(mutants, "mutate", return_value=result) as mutate,
            contextlib.redirect_stdout(output),
        ):
            status = cli.main([*self.arguments, "--mutants"])
        return status, output.getvalue(), mutate

    def test_it_lists_each_change_and_fails_on_a_survivor(self) -> None:
        (self.root / REVIEW).parent.mkdir(parents=True)
        (self.root / REVIEW).write_text("-- the review's cases\n", encoding="utf-8")
        change = Change(Edit(at(78, 45), "money", "1250", "1251"))
        for ending, expected in ((mutants.SURVIVED, cli.FAILED), (mutants.CAUGHT, 0)):
            with self.subTest(ending):
                result = mutants.Result(FOLDER, 1, (mutants.Ending(change, ending),))
                status, printed, mutate = self.run_command(result)
                self.assertEqual(status, expected)
                self.assertIn(change.shown(), printed)
                self.assertEqual(mutate.call_args.args[:2], (self.root, FOLDER))
                self.assertFalse(mutate.call_args.args[2].is_relative_to(self.root))

    def test_nothing_to_change_passes(self) -> None:
        (self.root / REVIEW).parent.mkdir(parents=True)
        (self.root / REVIEW).write_text("-- the review's cases\n", encoding="utf-8")
        status, printed, _ = self.run_command(mutants.Result(FOLDER))
        self.assertEqual(status, 0)
        self.assertIn("nothing to change", printed)

    def test_it_needs_the_reviews_cases(self) -> None:
        status, printed, mutate = self.run_command(mutants.Result(FOLDER))
        self.assertEqual(status, cli.FAILED)
        self.assertIn(f"{REVIEW} is missing", printed)
        mutate.assert_not_called()

    def test_it_does_not_score_at_once(self) -> None:
        with (
            contextlib.redirect_stderr(io.StringIO()),
            self.assertRaises(SystemExit),
        ):
            cli.main([*self.arguments, "--mutants", "--score"])


if __name__ == "__main__":
    unittest.main()
