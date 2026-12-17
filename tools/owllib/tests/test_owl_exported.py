"""Tests of the check of the export's data files, and of the upload's settings."""

from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import exported
from owllib.tests import owl_testing

EXAMPLES = owl_testing.TOOLS / "schemas" / "examples"
PLACES = {
    "board.json": "board.json",
    "cell.json": "cells/ZZ/labor.minimum-wage.json",
    "matrix.json": "matrix/labor.minimum-wage/1.json",
}


def example(name: str) -> dict[str, Any]:
    """Return an example of the export, as the export would write it: with no fixture."""
    data: dict[str, Any] = json.loads((EXAMPLES / name).read_text(encoding="utf-8"))
    data.pop("fixture", None)
    return data


class Paths(unittest.TestCase):
    def test_each_file_has_its_contract(self) -> None:
        expected = {
            "board.json": "board",
            "cells/ZZ/labor.minimum-wage.json": "cell",
            "cells/US-WA/seattle/labor.minimum-wage.json": "cell",
            "matrix/labor.minimum-wage/1.json": "matrix",
            "matrix/labor.minimum-wage/0.json": None,
            "cells/ZZ/labor.minimum-wage.toml": None,
            "cells/../labor.minimum-wage.json": None,
            "index.html": None,
        }
        for path, contract in expected.items():
            with self.subTest(path):
                self.assertEqual(exported.contract_of(path), contract)


class Folders(unittest.TestCase):
    def setUp(self) -> None:
        self.temporary = tempfile.TemporaryDirectory()
        self.folder = Path(self.temporary.name)

    def tearDown(self) -> None:
        self.temporary.cleanup()

    def write(self, path: str, data: object) -> None:
        """Write one file of the export."""
        target = self.folder / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(json.dumps(data), encoding="utf-8")

    def test_the_examples_pass_where_the_export_writes_them(self) -> None:
        for name, path in PLACES.items():
            self.write(path, example(name))
        report = exported.check(self.folder)
        self.assertEqual((report.files, report.problems), (3, ()))

    def test_an_empty_folder_holds_nothing_wrong(self) -> None:
        self.assertTrue(exported.check(self.folder).passed)

    def test_files_that_break_their_contract_are_named(self) -> None:
        cell = example("cell.json")
        matrix = example("matrix.json")
        self.write("cells/ZZ/gov.parties.pluralism.json", cell)
        self.write("matrix/labor.minimum-wage/2.json", matrix)
        self.write("cells/ZZ/labor.minimum-wage.json", {**cell, "schema": "cell/2"})
        self.write("matrix/gov.parties.pluralism/1.json", [matrix])
        (self.folder / "cells/ZZ/notes.json").write_text("{", encoding="utf-8")
        (self.folder / "link.json").symlink_to(self.folder / "cells/ZZ/notes.json")
        problems = "\n".join(exported.check(self.folder).problems)
        for expected in (
            "cells/ZZ/gov.parties.pluralism.json: holds ZZ:labor.minimum-wage",
            "matrix/labor.minimum-wage/2.json: holds another topic or version",
            "cells/ZZ/labor.minimum-wage.json: ",
            "matrix/gov.parties.pluralism/1.json: does not hold one JSON object",
            "cells/ZZ/notes.json: not a file the export writes",
            "link.json: not a plain file",
            "board.json is missing",
        ):
            with self.subTest(expected):
                self.assertIn(expected, problems)

    def test_the_export_of_cells_writes_cells_alone_and_no_board(self) -> None:
        self.write("cells/ZZ/labor.minimum-wage.json", example("cell.json"))
        report = exported.check(self.folder, cells_only=True)
        self.assertEqual((report.files, report.problems), (1, ()))
        self.assertIn("board.json is missing", exported.check(self.folder).problems)

    def test_the_export_of_cells_may_write_no_board_or_matrix(self) -> None:
        for name, path in PLACES.items():
            self.write(path, example(name))
        problems = exported.check(self.folder, cells_only=True).problems
        self.assertEqual(
            sorted(problems),
            [
                "board.json: not a cell's file, the only kind the export of cells writes",
                "matrix/labor.minimum-wage/1.json: not a cell's file, the only kind the export "
                "of cells writes",
            ],
        )

    def test_a_cell_that_breaks_its_contract_fails_the_export_of_cells(self) -> None:
        self.write("cells/ZZ/labor.minimum-wage.json", {**example("cell.json"), "schema": "x"})
        self.assertFalse(exported.check(self.folder, cells_only=True).passed)


class BeforeTheLedger(unittest.TestCase):
    """What the export writes where the ledger or the mirror is silent, or a cell cites nothing."""

    def setUp(self) -> None:
        self.temporary = tempfile.TemporaryDirectory()
        self.folder = Path(self.temporary.name)
        self.board, self.cell, self.matrix = (
            example("board.json"),
            example("cell.json"),
            example("matrix.json"),
        )

    def tearDown(self) -> None:
        self.temporary.cleanup()

    def problems(self) -> str:
        """Write the three files where the export writes them, and return the problems."""
        files = {"board.json": self.board, "cell.json": self.cell, "matrix.json": self.matrix}
        for name, data in files.items():
            path = self.folder / PLACES[name]
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(json.dumps(data), encoding="utf-8")
        return "\n".join(exported.check(self.folder).problems)

    def test_a_cell_the_ledger_has_not_recorded_is_merged_and_its_trust_unknown(self) -> None:
        unknown = {
            "level": None,
            "revision": None,
            "texts_commit": None,
            "last_checked": None,
            "review_due": None,
        }
        for data in (self.board, self.cell, self.matrix):
            data["built_from"]["ledger_commit"] = None
        self.cell["trust"].update(unknown)
        self.matrix["rows"][0]["trust"].update(unknown)
        self.cell["contributors"], self.cell["revisions"] = [], []
        self.board["jurisdictions"][0]["cells"][0].update(state="merged", since=None)
        totals = self.board["totals"]
        totals["levels"]["unrecorded"] = 1
        totals["claimed"] = None
        totals["today"]["landed"] = None
        self.assertEqual(self.problems(), "")

    def test_a_cell_that_cites_nothing_has_no_source_tier(self) -> None:
        self.cell["sources"] = []
        self.cell["trust"]["source_tier"] = None
        self.matrix["rows"][0]["trust"]["source_tier"] = None
        self.assertEqual(self.problems(), "")

    def test_a_provision_with_no_heading_has_no_title(self) -> None:
        self.cell["sources"][0]["title"] = None
        self.assertEqual(self.problems(), "")

    def test_a_title_is_never_empty(self) -> None:
        self.cell["sources"][0]["title"] = ""
        self.assertIn(f"{PLACES['cell.json']}: sources[0].title", self.problems())

    def test_a_first_published_wording_says_so(self) -> None:
        self.assertNotIn("first_published", self.cell["sources"][0])
        self.cell["sources"][0]["first_published"] = True
        self.assertEqual(self.problems(), "")

    def test_first_published_is_never_false(self) -> None:
        for value in (False, None, "true"):
            with self.subTest(value=value):
                self.cell["sources"][0]["first_published"] = value
                self.assertIn(f"{PLACES['cell.json']}: sources[0].first_published", self.problems())

    def test_a_source_can_omit_the_requester_or_give_an_account(self) -> None:
        source = self.cell["sources"][0]
        self.assertEqual(
            source["requested_by"], self.cell["revisions"][0]["sources"][0]["requested_by"]
        )
        self.assertEqual(self.problems(), "")
        del source["requested_by"]
        self.assertEqual(self.problems(), "")
        for bad in (
            None,
            "zz-asker",
            {"login": "zz-asker"},
            {"login": "zz-asker", "account_id": 0},
        ):
            with self.subTest(bad=bad):
                source["requested_by"] = bad
                self.assertIn(f"{PLACES['cell.json']}: sources[0].requested_by", self.problems())


class MergedCells(unittest.TestCase):
    """The board's counts of merged cells, which board/1 gained within its version."""

    def setUp(self) -> None:
        self.temporary = tempfile.TemporaryDirectory()
        self.folder = Path(self.temporary.name)
        self.board = example("board.json")

    def tearDown(self) -> None:
        self.temporary.cleanup()

    def problems(self) -> str:
        """Write the board where the export writes it, and return the problems."""
        (self.folder / PLACES["board.json"]).write_text(json.dumps(self.board), encoding="utf-8")
        return "\n".join(exported.check(self.folder).problems)

    def test_the_example_counts_them(self) -> None:
        self.assertEqual(self.board["totals"]["merged_cells"], 0)
        self.assertEqual(self.board["totals"]["jurisdictions"]["with_merged_cells"], 0)
        counts = {j["jurisdiction"]: j["merged_cells"] for j in self.board["jurisdictions"]}
        self.assertEqual(counts, {"ZZ": 5, "ZZ/harbour": 1})
        self.assertEqual(self.problems(), "")

    def test_a_board_written_before_them_still_passes(self) -> None:
        del self.board["totals"]["merged_cells"]
        del self.board["totals"]["jurisdictions"]["with_merged_cells"]
        for jurisdiction in self.board["jurisdictions"]:
            del jurisdiction["merged_cells"]
        self.assertEqual(self.problems(), "")

    def test_each_is_a_count(self) -> None:
        self.board["totals"]["merged_cells"] = -1
        self.board["totals"]["jurisdictions"]["with_merged_cells"] = "0"
        self.board["jurisdictions"][0]["merged_cells"] = 5.5
        found = self.problems()
        self.assertIn("totals.merged_cells: must be at least 0", found)
        self.assertIn("totals.jurisdictions.with_merged_cells: must be integer", found)
        self.assertIn("jurisdictions[0].merged_cells: must be integer", found)


class Outcomes(unittest.TestCase):
    """Outcomes as a cell file and a matrix row write them: targets, and lists never empty."""

    def setUp(self) -> None:
        self.temporary = tempfile.TemporaryDirectory()
        self.folder = Path(self.temporary.name)
        self.basis = example("cell.json")["answer"]["outcome"]["basis"]

    def tearDown(self) -> None:
        self.temporary.cleanup()

    def problems(self, target: object) -> str:
        """Write the examples with their answer delegated to target, and return the problems."""
        return self.problems_of({"case": "delegated", "to": target, "basis": self.basis})

    def problems_of(self, outcome: object) -> str:
        """Write the examples with outcome as their answer, and return the problems."""
        cell, matrix = example("cell.json"), example("matrix.json")
        cell["answer"]["outcome"] = outcome
        matrix["rows"][0]["outcome"] = outcome
        files = {"board.json": example("board.json"), "cell.json": cell, "matrix.json": matrix}
        for name, data in files.items():
            path = self.folder / PLACES[name]
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(json.dumps(data), encoding="utf-8")
        return "\n".join(exported.check(self.folder).problems)

    def test_a_target_is_a_tier_a_body_or_every_tier_below(self) -> None:
        for target in (
            {"case": "tier", "jurisdiction": "ZZ/harbour"},
            {"case": "body", "actor": {"case": "legislature"}},
            {"case": "body", "actor": {"case": "other", "name": "Agricultural Wages Board"}},
            {"case": "body", "actor": {"case": "independent-body", "name": "Judicial Council"}},
            {"case": "below"},
        ):
            with self.subTest(target):
                self.assertEqual(self.problems(target), "")

    def test_a_body_is_an_actor_the_contract_knows(self) -> None:
        for target in (
            {"case": "body", "name": "Agricultural Wages Board"},
            {"case": "body", "actor": "legislature"},
            {"case": "body", "actor": {"case": "wage-board"}},
            {"case": "body", "actor": {"case": "other"}},
            {"case": "body", "actor": {"case": "other", "name": ""}},
            {"case": "body", "actor": {"case": "legislature", "name": "Assembly"}},
            {"case": "below", "jurisdiction": "ZZ"},
        ):
            with self.subTest(target):
                problems = self.problems(target)
                self.assertIn(PLACES["cell.json"], problems)
                self.assertIn(PLACES["matrix.json"], problems)

    def test_what_core_never_leaves_empty_is_never_empty(self) -> None:
        searched = ["Official Gazette index, 2020 to 2026: parental leave"]
        tier = {"case": "tier", "jurisdiction": "ZZ/harbour"}
        for outcome, empty in (
            ({"case": "not-applicable", "why": "No senate.", "basis": self.basis}, "basis"),
            ({"case": "no-rule", "searched": searched, "evidence": []}, "searched"),
            ({"case": "delegated", "to": tier, "basis": self.basis}, "basis"),
        ):
            with self.subTest(outcome["case"]):
                self.assertEqual(self.problems_of(outcome), "")
                problems = self.problems_of({**outcome, empty: []})
                self.assertIn(PLACES["cell.json"], problems)
                self.assertIn(PLACES["matrix.json"], problems)


class Upload(unittest.TestCase):
    def setUp(self) -> None:
        self.settings = {
            "CLOUDFLARE_ACCOUNT_ID": "0123456789abcdef0123456789abcdef",
            "R2_ACCESS_KEY_ID": "key",
            "R2_SECRET_ACCESS_KEY": "-".join(("made", "up")),
            "OWL_DATA_BUCKET": "owl-data",
        }

    def test_no_upload_until_every_setting_exists(self) -> None:
        for missing in self.settings:
            with self.subTest(missing):
                partial = {key: value for key, value in self.settings.items() if key != missing}
                self.assertIsNone(exported.upload_plan(Path("data"), partial))

    def test_an_empty_setting_is_missing_as_an_unset_secret_arrives(self) -> None:
        self.assertEqual(exported.missing_settings(self.settings), ())
        empty = {**self.settings, "R2_ACCESS_KEY_ID": "", "R2_SECRET_ACCESS_KEY": ""}
        self.assertEqual(
            exported.missing_settings(empty), ("R2_ACCESS_KEY_ID", "R2_SECRET_ACCESS_KEY")
        )
        self.assertIsNone(exported.upload_plan(Path("data"), empty))
        nothing = dict.fromkeys(self.settings, "")
        self.assertEqual(exported.missing_settings(nothing), tuple(self.settings))

    def test_the_upload_syncs_the_folder_to_the_bucket(self) -> None:
        plan = exported.upload_plan(Path("data"), self.settings)
        assert plan is not None
        self.assertEqual(plan.command[:5], ("aws", "s3", "sync", "data", "s3://owl-data/"))
        self.assertEqual(plan.environment["AWS_DEFAULT_REGION"], "auto")
        self.assertEqual(plan.bucket, "owl-data")

    def test_malformed_settings_are_refused(self) -> None:
        for key, value in (
            ("CLOUDFLARE_ACCOUNT_ID", "x; rm -rf /"),
            ("OWL_DATA_BUCKET", "../other"),
            ("OWL_DATA_BUCKET", "Owl Data"),
        ):
            with self.subTest(key=key, value=value), self.assertRaises(exported.UploadError):
                exported.upload_plan(Path("data"), {**self.settings, key: value})


if __name__ == "__main__":
    unittest.main()
