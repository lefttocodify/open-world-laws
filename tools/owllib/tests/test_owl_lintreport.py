"""Tests for the lint's report: reading it, refusing a broken one, and running the lint."""

from __future__ import annotations

import copy
import json
import os
import sys
import tempfile
import unittest
from pathlib import Path
from typing import Any
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import lintreport
from owllib.gitdata import Repository
from owllib.lintreport import LintReportError
from owllib.tests import owl_testing

CELL = "OWL/World/ZZ/Cells/LaborMinimumWage"


def example() -> dict[str, Any]:
    """Return the example report that passed, as JSON."""
    data = json.loads(owl_testing.LINT_PASSED.read_text(encoding="utf-8"))
    assert isinstance(data, dict)
    return data


class Reading(unittest.TestCase):
    def test_the_examples_are_read(self) -> None:
        report = lintreport.load(owl_testing.LINT_PASSED)
        self.assertTrue(report.passed)
        self.assertEqual(report.problems, ())
        self.assertEqual(report.files[f"{CELL}/Encoding.lean"], "encoding")
        rejected = lintreport.load(owl_testing.LINT_REJECTED)
        self.assertFalse(rejected.passed)
        self.assertEqual(
            [problem.rule for problem in rejected.problems],
            ["command", "tactic", "literal", "toml"],
        )
        self.assertEqual(
            rejected.problems[3].shown().split(": ")[0],
            f"{owl_testing.LINT_REJECTED_CELL}/cell.toml",
        )

    def test_a_case_gives_its_proof_or_none_for_a_proof_the_lint_refuses(self) -> None:
        cell = lintreport.load(owl_testing.LINT_PASSED).cell(CELL)
        assert cell is not None
        self.assertEqual({case.proof for case in cell.cases}, {"and_intros <;> rfl"})
        for proof in ("decide", "decide +kernel"):
            data = example()
            data["cells"][0]["cases"][0]["proof"] = proof
            read = lintreport.parse(data).cell(CELL)
            assert read is not None
            self.assertEqual(read.cases[0].proof, proof)
        rejected = lintreport.load(owl_testing.LINT_REJECTED).cell(owl_testing.LINT_REJECTED_CELL)
        assert rejected is not None
        self.assertEqual([case.proof for case in rejected.cases], ["and_intros <;> rfl", None])

    def test_a_cell_is_read_with_its_indexes(self) -> None:
        cell = lintreport.load(owl_testing.LINT_PASSED).cell(CELL)
        assert cell is not None
        assert cell.header is not None
        self.assertEqual(cell.header.id, "ZZ:labor.minimum-wage")
        self.assertEqual(cell.header.topic_module, "OWL.Topics.Labor.MinimumWage.V1")
        self.assertEqual(cell.citations[0].quote, "The minimum wage is 12.50 per hour.")
        determined = [outcome for outcome in cell.outcomes if outcome.case == "determined"]
        figures = {
            (cell.amounts[i].fields["minor"], cell.amounts[i].fields["currency"])
            for outcome in determined
            for i in outcome.amounts
        }
        self.assertEqual(figures, {(1250, "ZZD"), (1300, "ZZD")})
        names = {cell.branches[i].name for version in cell.versions for i in version.branches}
        self.assertEqual(names, {"statutory-rate", "apprentice", "agriculture"})
        encoding = f"{CELL}/Encoding.lean"
        conditions = {branch.name: branch.condition for branch in cell.branches}
        self.assertEqual(
            conditions["apprentice"],
            lintreport.Span(lintreport.Place(encoding, 52, 27), lintreport.Place(encoding, 52, 39)),
        )
        self.assertIsNone(conditions["statutory-rate"])
        self.assertTrue(cell.versions[0].in_force.holds("2026-06-01"))
        self.assertFalse(cell.versions[0].in_force.holds("2027-01-01"))
        self.assertIsNone(lintreport.load(owl_testing.LINT_PASSED).cell("OWL/elsewhere"))

    def test_a_unit_keeps_the_working_days_of_its_week(self) -> None:
        cell = lintreport.load(owl_testing.LINT_REJECTED).cell(owl_testing.LINT_REJECTED_CELL)
        assert cell is not None
        units = [(amount.fields["count"], amount.fields["unit"]) for amount in cell.amounts]
        self.assertEqual(
            units,
            [
                (24, lintreport.Unit("working-day", 6)),
                (22, None),
                (30, lintreport.Unit("unqualified-day", None)),
            ],
        )
        rejected = json.loads(owl_testing.LINT_REJECTED.read_text(encoding="utf-8"))
        for unit in (
            {"case": "working-day", "per_week": None},
            {"case": "week", "per_week": 5},
            {"case": "unqualified-day", "per_week": 5},
            {"case": "working-day", "per_week": 8},
            {"case": "Working day", "per_week": None},
        ):
            with self.subTest(unit):
                broken = copy.deepcopy(rejected)
                broken["cells"][0]["amounts"][0]["unit"] = unit
                with self.assertRaisesRegex(LintReportError, "breaks lint-report/1"):
                    lintreport.parse(broken)

    def test_a_report_that_breaks_the_contract_is_refused(self) -> None:
        broken = example()
        broken["cells"][0]["citations"][0]["source"] = "ZZ"
        with self.assertRaisesRegex(LintReportError, "breaks lint-report/1"):
            lintreport.parse(broken)
        for proof in ("rfl", "and_intros <;> decide", "native_decide", ""):
            with self.subTest(proof=proof):
                unnamed = example()
                unnamed["cells"][0]["cases"][0]["proof"] = proof
                with self.assertRaisesRegex(LintReportError, "breaks lint-report/1"):
                    lintreport.parse(unnamed)
        failing = example()
        failing["passed"] = False
        with self.assertRaisesRegex(LintReportError, "breaks lint-report/1"):
            lintreport.parse(failing)

    def test_an_index_that_points_nowhere_is_refused(self) -> None:
        for where, field, index in (
            ("branches", "basis", 99),
            ("outcomes", "amounts", 99),
            ("outcomes", "branch", 99),
            ("versions", "general", 99),
            ("versions", "precedence", 99),
            ("cases", "amounts", 99),
        ):
            with self.subTest(f"{where}.{field}"):
                broken = copy.deepcopy(example())
                entry = broken["cells"][0][where][0]
                entry[field] = [index] if isinstance(entry[field], list) else index
                with self.assertRaisesRegex(LintReportError, f"index {index} is not in its"):
                    lintreport.parse(broken)
        broken = example()
        broken["interactions"][0]["records"][0]["basis"] = [5]
        with self.assertRaisesRegex(LintReportError, "index 5 is not in its citations"):
            lintreport.parse(broken)

    def test_a_condition_out_of_place_is_refused(self) -> None:
        general = example()
        branches = general["cells"][0]["branches"]
        self.assertEqual(branches[2]["kind"], "general")
        branches[2]["condition"] = branches[0]["condition"]
        with self.assertRaisesRegex(LintReportError, "breaks lint-report/1"):
            lintreport.parse(general)
        elsewhere = example()
        elsewhere["cells"][0]["branches"][0]["condition"]["end"]["file"] = "OWL/elsewhere.lean"
        with self.assertRaisesRegex(LintReportError, "its condition is in another file"):
            lintreport.parse(elsewhere)
        backwards = example()
        condition = backwards["cells"][0]["branches"][0]["condition"]
        condition["start"], condition["end"] = condition["end"], condition["start"]
        with self.assertRaisesRegex(LintReportError, "its condition ends where it starts"):
            lintreport.parse(backwards)

    def test_a_missing_or_unreadable_file_is_refused(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            missing = Path(folder) / "report.json"
            with self.assertRaisesRegex(LintReportError, "there is no lint report"):
                lintreport.load(missing)
            missing.write_text("{", encoding="utf-8")
            with self.assertRaisesRegex(LintReportError, "is not JSON"):
                lintreport.load(missing)


class Files(unittest.TestCase):
    def test_only_regular_files_under_owl_are_written(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = owl_testing.init(Path(folder) / "laws")
            head = owl_testing.commit(
                root,
                {
                    f"{CELL}/Encoding.lean": "-- the cell\n",
                    "tools/owl": "#!/bin/sh\n",
                    "README.md": "x\n",
                },
                "start",
            )
            (root / "OWL" / "link").symlink_to("/etc/passwd")
            owl_testing.git(root, "add", "OWL/link")
            owl_testing.git(root, "commit", "--quiet", "--message", "link")
            head = owl_testing.git(root, "rev-parse", "HEAD").strip()
            target = Path(folder) / "tree"
            target.mkdir()
            count = lintreport.write_lean_files(Repository(root).tree(head), target)
            written = sorted(p.relative_to(target).as_posix() for p in target.rglob("*"))
        self.assertEqual(count, 1)
        self.assertEqual(
            written,
            [
                "OWL",
                "OWL/World",
                "OWL/World/ZZ",
                "OWL/World/ZZ/Cells",
                CELL,
                f"{CELL}/Encoding.lean",
            ],
        )


class Starting(unittest.TestCase):
    """A lint that cannot start says why; when lake is not on the PATH, where elan keeps it."""

    def message(self, elan_home: Path, error: OSError) -> str:
        with tempfile.TemporaryDirectory() as folder:
            root = owl_testing.init(Path(folder) / "laws")
            head = owl_testing.commit(root, {f"{CELL}/Encoding.lean": "-- the cell\n"}, "start")
            tree = Repository(root).tree(head)
            with (
                mock.patch.dict(os.environ, {"ELAN_HOME": str(elan_home)}),
                mock.patch.object(lintreport, "subprocess") as process,
                self.assertRaises(LintReportError) as caught,
            ):
                process.run.side_effect = error
                lintreport.run(root, tree)
        return str(caught.exception)

    def test_lake_off_the_path_names_elans_bin_folder_that_holds_it(self) -> None:
        with tempfile.TemporaryDirectory() as home:
            folder = Path(home) / "bin"
            folder.mkdir()
            (folder / "lake").write_text("", encoding="utf-8")
            missing = FileNotFoundError(2, "No such file or directory", "lake")
            self.assertEqual(
                self.message(Path(home), missing),
                f"the lint could not start: lake is not on the PATH, but elan's bin folder "
                f"holds it: add {folder} to the PATH",
            )

    def test_lake_nowhere_says_to_install_elan(self) -> None:
        with tempfile.TemporaryDirectory() as home:
            missing = FileNotFoundError(2, "No such file or directory", "lake")
            message = self.message(Path(home), missing)
        self.assertIn(f"nor in elan's bin folder {Path(home) / 'bin'}", message)
        self.assertIn("install elan, https://github.com/leanprover/elan", message)

    def test_another_failure_to_start_is_shown_as_it_is(self) -> None:
        with tempfile.TemporaryDirectory() as home:
            denied = PermissionError(13, "Permission denied", "lake")
            message = self.message(Path(home), denied)
        self.assertEqual(
            message,
            "the lint could not start: [Errno 13] Permission denied: 'lake'; "
            "install Lean with tools/owl setup",
        )


if __name__ == "__main__":
    unittest.main()
