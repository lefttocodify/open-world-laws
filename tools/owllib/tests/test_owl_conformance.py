"""Tests for the conformance check, with a lint report of Zedland's minimum-wage cell."""

from __future__ import annotations

import sys
import unittest
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib.checks.base import FAILED, PASSED, Outcome
from owllib.tests import owl_cells, owl_testing
from owllib.tests.owl_cells import CELL, CELL_TOML, EXAMPLES, FOLDER, cell_of, report

TOML = f"{FOLDER}/cell.toml"
WHERE = f"{owl_cells.ENCODING}:97:5"
HARBOUR = "OWL/World/ZZ/Harbour"
HARBOUR_REGISTRY = (EXAMPLES / "jurisdiction-harbour.toml").read_text(encoding="utf-8")
HARBOUR_CELL = (EXAMPLES / "cell-toml-harbour.toml").read_text(encoding="utf-8")
TOPIC_V2 = "OWL/Topics/Labor/MinimumWage/V2.lean"


def with_header(**changes: Any) -> dict[str, Any]:  # noqa: ANN401
    """Return the example report with fields of the cell's header changed."""
    data = report()
    cell_of(data)["header"].update(changes)
    return data


def declared(old: str, new: str) -> dict[str, str | bytes | None]:
    """Return the cell's files with a line of its cell.toml changed."""
    assert old in CELL_TOML
    return {**CELL, TOML: CELL_TOML.replace(old, new)}


def needing(need: str) -> dict[str, Any]:
    """Return the example report whose cell needs one other cell."""
    return with_header(needs=[{"cell": need, "own_facts": False}])


class Conformance(owl_cells.ReportTest):
    check_name = "conformance"

    def problems(self, result: Outcome) -> str:
        self.assertEqual(result.status, FAILED, result.notes)
        return "\n".join(result.problems)

    def test_the_example_cell_is_what_its_folder_and_cell_toml_say(self) -> None:
        result = self.run_check()
        self.assertEqual(result.status, PASSED, result.problems)
        self.assertEqual(result.notes, ("1 cell read against folder, cell.toml and main",))

    def test_a_cell_of_another_place_or_topic(self) -> None:
        data = with_header(id="ZZ:labor.annual-leave", topic="labor.annual-leave")
        found = self.problems(self.run_check(data))
        self.assertIn(
            f"{WHERE}: `cell` is ZZ:labor.annual-leave, whose folder is "
            "OWL/World/ZZ/Cells/LaborAnnualLeave",
            found,
        )
        self.assertIn(f"{TOML} says ZZ:labor.minimum-wage, of labor.minimum-wage version 1", found)
        self.assertIn(
            "the topic `cell` names is defined in OWL.Topics.Labor.MinimumWage.V1, where "
            "labor.annual-leave version 1 is OWL.Topics.Labor.AnnualLeave.V1",
            found,
        )

    def test_cell_toml_must_say_the_same(self) -> None:
        cases = {
            "topic_version = 1": (
                "topic_version = 2",
                "says ZZ:labor.minimum-wage, of labor.minimum-wage version 2",
            ),
            'covers_from = "2026-01-01"': (
                'covers_from = "2025-01-01"',
                f"covers dates from 2026-01-01; {TOML} says covers_from = 2025-01-01",
            ),
            "needs = []": (
                'needs = ["cell:ZZ/harbour:labor.minimum-wage"]',
                f"`cell` needs [], in that order; {TOML} says ['cell:ZZ/harbour:labor.minimum-",
            ),
        }
        for old, (new, why) in cases.items():
            with self.subTest(new):
                self.assertIn(why, self.problems(self.run_check(files=declared(old, new))))

    def test_a_topic_version_main_does_not_define(self) -> None:
        data = with_header(topic_version=2, topic_module="OWL.Topics.Labor.MinimumWage.V2")
        files = declared("topic_version = 1", "topic_version = 2")
        self.assertEqual(
            self.problems(self.run_check(data, files)),
            f"{WHERE}: main does not define labor.minimum-wage version 2, since {TOPIC_V2} is "
            "not in the tree the change starts from.",
        )

    def test_only_a_maintenance_change_may_add_the_topic_version_it_uses(self) -> None:
        data = with_header(topic_version=2, topic_module="OWL.Topics.Labor.MinimumWage.V2")
        files = {**declared("topic_version = 1", "topic_version = 2"), TOPIC_V2: "-- v2\n"}
        for kind in (None, "maintenance"):
            with self.subTest(kind=kind):
                result = self.run_check(data, files, kind=kind)
                self.assertEqual(result.status, PASSED, result.problems)
        self.assertIn(
            "The change adds it, and only a maintenance pull request may add a topic version.",
            self.problems(self.run_check(data, files, kind="cell")),
        )

    def test_a_need_names_a_cell_of_a_registered_place(self) -> None:
        cases = {
            "ZZ:labor.minimum-wage": "the need 'ZZ:labor.minimum-wage' names no cell",
            "cell:ZZ": "the need 'cell:ZZ' names no cell",
            "cell:AQ:labor.minimum-wage": (
                "the need cell:AQ:labor.minimum-wage names AQ, which is not registered: "
                "OWL/World/AQ/jurisdiction.toml is missing"
            ),
        }
        for need, why in cases.items():
            with self.subTest(need):
                files = declared("needs = []", f'needs = ["{need}"]')
                self.assertIn(
                    f"{WHERE}: {why}", self.problems(self.run_check(needing(need), files))
                )

    def merged_harbour(self, cell_toml: str) -> None:
        """Make main hold Harbour City and its merged minimum-wage cell."""
        owl_testing.git(self.repo, "checkout", "--quiet", "--detach", self.base)
        harbour = {
            f"{HARBOUR}/jurisdiction.toml": HARBOUR_REGISTRY,
            f"{HARBOUR}/Cells/LaborMinimumWage/cell.toml": cell_toml,
        }
        self.base = owl_testing.commit(self.repo, harbour, "Harbour City's cell")

    def test_needs_that_form_a_cycle(self) -> None:
        need = "cell:ZZ/harbour:labor.minimum-wage"
        files = declared("needs = []", f'needs = ["{need}"]')
        self.merged_harbour(HARBOUR_CELL)
        self.assertEqual(
            self.problems(self.run_check(needing(need), files)),
            "the needs of cells form a cycle, so none of them can be answered: "
            "ZZ/harbour:labor.minimum-wage needs ZZ:labor.minimum-wage, which needs "
            "ZZ/harbour:labor.minimum-wage",
        )

    def test_needs_without_a_cycle(self) -> None:
        need = "cell:ZZ/harbour:labor.minimum-wage"
        files = declared("needs = []", f'needs = ["{need}"]')
        self.merged_harbour(HARBOUR_CELL.replace('["cell:ZZ:labor.minimum-wage"]', "[]"))
        result = self.run_check(needing(need), files)
        self.assertEqual(result.status, PASSED, result.problems)

    def test_a_cell_whose_header_the_lint_could_not_read(self) -> None:
        data = report()
        cell_of(data)["header"] = None
        self.assertEqual(
            self.problems(self.run_check(data)),
            f"{FOLDER}: the lint read no `cell` definition, so nothing says what it is",
        )


if __name__ == "__main__":
    unittest.main()
