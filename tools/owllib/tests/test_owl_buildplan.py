"""Tests for the plan of a build: what a change can affect, and what the build compiles."""

from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import buildplan
from owllib.buildplan import Plan, PlanError
from owllib.gitdata import Repository
from owllib.tests import owl_testing

CORE = ["OWL/Core.lean"]
MINIMUM_WAGE = "OWL/Topics/Labor/MinimumWage/V1.lean"
AGE = "OWL/Topics/Civic/AgeOfMajority/V1.lean"
ZZ_WAGE = "OWL/World/ZZ/Cells/LaborMinimumWage"
ZZ_AGE = "OWL/World/ZZ/Cells/CivicAgeOfMajority"
HARBOUR_WAGE = "OWL/World/ZZ/Harbour/Cells/LaborMinimumWage"
ES_WAGE = "OWL/World/ES/Cells/LaborMinimumWage"
INTERACTIONS = "OWL/World/ZZ/Interactions.lean"
QUERY = "OWL/Queries/ZZ/MinimumWage.lean"
LINT_TESTS = "OWL/Audit/Lint/Tests.lean"
AUDIT_MODULES = "OWL/Audit/Modules.lean"


def cell(folder: str, topic: str, reviews: tuple[str, ...] = ()) -> dict[str, list[str]]:
    """Return the imports of a cell's modules, as the lint allows them."""
    graph = {
        f"{folder}/Local.lean": [*CORE, topic],
        f"{folder}/Encoding.lean": [*CORE, topic, f"{folder}/Local.lean"],
        f"{folder}/Cases.lean": [*CORE, topic, f"{folder}/Local.lean", f"{folder}/Encoding.lean"],
    }
    for review in reviews:
        graph[f"{folder}/reviews/{review}/Cases.lean"] = [*CORE, topic, f"{folder}/Encoding.lean"]
    return graph


def package() -> dict[str, list[str]]:
    """Return a small package's imports: Core, two topics, four cells, a jurisdiction's
    interaction records, a query of two cells and two modules of the audit."""
    return {
        "OWL/Core.lean": ["OWL/Core/Date.lean"],
        "OWL/Core/Date.lean": [],
        MINIMUM_WAGE: CORE,
        AGE: CORE,
        **cell(ZZ_WAGE, MINIMUM_WAGE, ("1",)),
        **cell(ZZ_AGE, AGE),
        **cell(HARBOUR_WAGE, MINIMUM_WAGE),
        **cell(ES_WAGE, MINIMUM_WAGE, ("158",)),
        INTERACTIONS: [*CORE, MINIMUM_WAGE],
        QUERY: [f"{ZZ_WAGE}/Encoding.lean", f"{HARBOUR_WAGE}/Encoding.lean", INTERACTIONS],
        AUDIT_MODULES: [],
        LINT_TESTS: [*CORE, AUDIT_MODULES],
    }


ALWAYS = ["OWL/Core.lean", "OWL/Core/Date.lean", AGE, MINIMUM_WAGE]


def modules_of(*folders: str) -> list[str]:
    """Return the modules of cells in the package, sorted."""
    return sorted(m for m in package() if any(m.startswith(f"{f}/") for f in folders))


class Paths(unittest.TestCase):
    def test_each_full_build_file_asks_for_a_whole_build(self) -> None:
        # Listed here, not read from the table, so that an entry the table loses fails.
        paths = [
            "lakefile.toml",
            "lakefile.lean",
            "lake-manifest.json",
            "lean-toolchain",
            "Dockerfile",
            ".dockerignore",
            "tools/currencies.toml",
            "tools/points.toml",
            ".github/workflows/ci.yml",
            "OWL/Audit/Lint.lean",
            "OWL/Audit/README.md",
            "tools/ci/jobs.py",
            "tools/owllib/buildplan.py",
            "tools/schemas/cell.schema.json",
            "tools/schemas/README.md",
        ]
        for path in paths:
            with self.subTest(path=path):
                plan = buildplan.make_plan([path, f"{ZZ_AGE}/Encoding.lean"], None)
                self.assertTrue(plan.whole)
                self.assertEqual(len(plan.full), 1)
                self.assertTrue(plan.full[0].startswith(f"{path}: "))
                self.assertNotEqual(plan.full[0], f"{path}: {buildplan.UNKNOWN}")
                self.assertEqual((plan.targets, plan.modules, plan.cells), ((), (), ()))

    def test_an_unknown_path_asks_for_a_whole_build(self) -> None:
        for path in (
            ".gitattributes",
            "tools/lint/commit_msg.py",
            "OWL/World/ZZ/notes.txt",
            "site/index.html",
        ):
            with self.subTest(path=path):
                plan = buildplan.make_plan([path], package())
                self.assertEqual(plan.full, (f"{path}: {buildplan.UNKNOWN}",))

    def test_documents_only_build_core_and_the_topics(self) -> None:
        paths = [
            "docs/ci.md",
            "README.md",
            "skills/start-here/SKILL.md",
            ".github/PULL_REQUEST_TEMPLATE/cell.md",
            "OWL/World/ZZ/SOURCES.md",
            f"{ES_WAGE}/reviews/158/NOTES.md",
        ]
        plan = buildplan.make_plan(paths, package())
        self.assertFalse(plan.whole)
        self.assertEqual((plan.changed, plan.affected, plan.targets, plan.cells), ((), (), (), ()))
        self.assertEqual(list(plan.modules), ALWAYS)

    def test_a_move_of_the_pin_builds_core_and_the_topics_and_marks_no_cell(self) -> None:
        self.assertEqual(buildplan.classify("texts-pin.toml"), (buildplan.PIN, buildplan.PIN_WHY))
        self.assertEqual(buildplan.full_reasons(["texts-pin.toml"]), ())
        plan = buildplan.make_plan(["texts-pin.toml"], package())
        self.assertFalse(plan.whole)
        self.assertEqual((plan.changed, plan.affected, plan.targets, plan.cells), ((), (), (), ()))
        self.assertEqual(list(plan.modules), ALWAYS)
        with_cell = buildplan.make_plan(["texts-pin.toml", f"{ZZ_AGE}/Encoding.lean"], package())
        self.assertEqual(with_cell.cells, (ZZ_AGE,))

    def test_the_whole_build_needs_no_imports_and_a_partial_one_does(self) -> None:
        self.assertTrue(buildplan.make_plan(["lean-toolchain"], None).whole)
        with self.assertRaises(PlanError):
            buildplan.make_plan(["docs/ci.md"], None)

    def test_a_reason_other_than_a_path(self) -> None:
        self.assertEqual(
            buildplan.whole("the daily check of main").full, ("the daily check of main",)
        )


class Affected(unittest.TestCase):
    def test_a_cell_edited(self) -> None:
        plan = buildplan.make_plan([f"{ZZ_AGE}/Encoding.lean"], package())
        self.assertEqual(plan.changed, (f"{ZZ_AGE}/Encoding.lean",))
        self.assertEqual(plan.affected, (f"{ZZ_AGE}/Cases.lean", f"{ZZ_AGE}/Encoding.lean"))
        self.assertEqual(list(plan.targets), modules_of(ZZ_AGE))
        self.assertEqual(list(plan.modules), sorted(ALWAYS + modules_of(ZZ_AGE)))
        self.assertEqual(plan.cells, (ZZ_AGE,))

    def test_a_cell_added(self) -> None:
        added = "OWL/World/ZZ/Cells/CivicVotingAge"
        imports = {**package(), **cell(added, AGE)}
        paths = [*cell(added, AGE), f"{added}/cell.toml", f"{added}/NOTES.md"]
        plan = buildplan.make_plan(paths, imports)
        self.assertEqual(plan.affected, tuple(sorted(cell(added, AGE))))
        self.assertEqual(plan.targets, plan.affected)
        self.assertEqual(plan.cells, (added,))

    def test_a_module_removed_that_another_still_imports(self) -> None:
        imports = package()
        del imports[f"{ZZ_WAGE}/Local.lean"]
        plan = buildplan.make_plan([f"{ZZ_WAGE}/Local.lean"], imports)
        self.assertEqual(plan.changed, (f"{ZZ_WAGE}/Local.lean",))
        self.assertEqual(
            plan.affected,
            (
                QUERY,
                f"{ZZ_WAGE}/Cases.lean",
                f"{ZZ_WAGE}/Encoding.lean",
                f"{ZZ_WAGE}/Local.lean",
                f"{ZZ_WAGE}/reviews/1/Cases.lean",
            ),
        )
        self.assertNotIn(f"{ZZ_WAGE}/Local.lean", plan.targets)
        self.assertNotIn(f"{ZZ_WAGE}/Local.lean", plan.modules)
        self.assertIn(f"{ZZ_WAGE}/Encoding.lean", plan.targets)
        self.assertEqual(plan.cells, (ZZ_WAGE,))

    def test_a_topic_edited(self) -> None:
        plan = buildplan.make_plan([MINIMUM_WAGE], package())
        cells = (ES_WAGE, ZZ_WAGE, HARBOUR_WAGE)
        self.assertEqual(
            set(plan.affected),
            {MINIMUM_WAGE, INTERACTIONS, QUERY, *modules_of(*cells)},
        )
        self.assertEqual(set(plan.targets), {INTERACTIONS, QUERY, *modules_of(*cells)})
        self.assertEqual(plan.cells, tuple(sorted(cells)))
        self.assertFalse(any(m.startswith(ZZ_AGE) for m in plan.modules))

    def test_a_core_file_edited(self) -> None:
        plan = buildplan.make_plan(["OWL/Core/Date.lean"], package())
        self.assertEqual(set(plan.affected), set(package()) - {AUDIT_MODULES})
        self.assertIn(LINT_TESTS, plan.targets)
        self.assertEqual(set(plan.modules), set(package()))
        self.assertEqual(len(plan.cells), 4)

    def test_a_jurisdictions_shared_module_edited(self) -> None:
        plan = buildplan.make_plan([INTERACTIONS], package())
        self.assertEqual(plan.affected, (QUERY, INTERACTIONS))
        self.assertEqual(plan.targets, (QUERY, INTERACTIONS))
        self.assertEqual(plan.cells, ())

    def test_a_query_that_imports_a_cell(self) -> None:
        plan = buildplan.make_plan([f"{HARBOUR_WAGE}/Encoding.lean"], package())
        self.assertIn(QUERY, plan.affected)
        self.assertIn(QUERY, plan.targets)
        self.assertIn(f"{ZZ_WAGE}/Encoding.lean", plan.modules)
        self.assertNotIn(f"{ZZ_WAGE}/Cases.lean", plan.modules)
        self.assertEqual(plan.cells, (HARBOUR_WAGE,))

    def test_the_modules_are_closed_under_their_imports(self) -> None:
        imports = package()
        for path in (f"{ZZ_WAGE}/Local.lean", QUERY, MINIMUM_WAGE, "docs/ci.md"):
            with self.subTest(path=path):
                plan = buildplan.make_plan([path], imports)
                for module in plan.modules:
                    self.assertLessEqual(set(imports[module]), set(plan.modules))


class Marked(unittest.TestCase):
    def test_each_file_the_export_reads_marks_its_cell(self) -> None:
        for name in ("cell.toml", "NOTES.md", "reviews/158/review.toml"):
            with self.subTest(name=name):
                plan = buildplan.make_plan([f"{ES_WAGE}/{name}"], package())
                self.assertEqual(plan.affected, ())
                self.assertEqual(plan.cells, (ES_WAGE,))
                self.assertEqual(list(plan.targets), modules_of(ES_WAGE))
                self.assertIn(f"{ES_WAGE}/reviews/158/Cases.lean", plan.targets)

    def test_a_reviews_notes_mark_nothing(self) -> None:
        plan = buildplan.make_plan([f"{ES_WAGE}/reviews/158/NOTES.md"], package())
        self.assertEqual((plan.cells, plan.targets), ((), ()))

    def test_a_places_entry_marks_its_cells_and_no_other_places(self) -> None:
        plan = buildplan.make_plan(["OWL/World/ZZ/jurisdiction.toml"], package())
        self.assertEqual(plan.cells, (ZZ_AGE, ZZ_WAGE))
        harbour = buildplan.make_plan(["OWL/World/ZZ/Harbour/jurisdiction.toml"], package())
        self.assertEqual(harbour.cells, (HARBOUR_WAGE,))
        empty = buildplan.make_plan(["OWL/World/FR/jurisdiction.toml"], package())
        self.assertEqual((empty.cells, empty.targets), ((), ()))

    def test_a_cell_the_head_does_not_hold_is_not_marked(self) -> None:
        plan = buildplan.make_plan(["OWL/World/ZZ/Cells/Gone/cell.toml"], package())
        self.assertEqual(plan.cells, ())


class AuditImports(unittest.TestCase):
    def test_a_listed_module_that_imports_the_audit_fails_the_plan(self) -> None:
        imports = package()
        imports[f"{ZZ_AGE}/Encoding.lean"] = [*imports[f"{ZZ_AGE}/Encoding.lean"], AUDIT_MODULES]
        with self.assertRaises(PlanError) as raised:
            buildplan.make_plan([f"{ZZ_AGE}/Cases.lean"], imports)
        self.assertIn(f"{ZZ_AGE}/Encoding.lean imports {AUDIT_MODULES}", str(raised.exception))

    def test_through_another_module(self) -> None:
        imports = package()
        imports[f"{ZZ_AGE}/Local.lean"] = [*imports[f"{ZZ_AGE}/Local.lean"], LINT_TESTS]
        with self.assertRaises(PlanError) as raised:
            buildplan.make_plan([f"{ZZ_AGE}/Encoding.lean"], imports)
        self.assertIn(f"{ZZ_AGE}/Local.lean imports {LINT_TESTS}", str(raised.exception))

    def test_through_a_module_the_targets_import_and_are_not(self) -> None:
        imports = package()
        imports[AGE] = [*imports[AGE], AUDIT_MODULES]
        with self.assertRaises(PlanError) as raised:
            buildplan.make_plan([f"{ZZ_WAGE}/Encoding.lean"], imports)
        self.assertIn(f"{AGE} imports {AUDIT_MODULES}", str(raised.exception))

    def test_a_module_the_plan_does_not_list_is_not_read(self) -> None:
        imports = package()
        imports[f"{ZZ_AGE}/Encoding.lean"] = [*imports[f"{ZZ_AGE}/Encoding.lean"], AUDIT_MODULES]
        plan = buildplan.make_plan([f"{ES_WAGE}/Encoding.lean"], imports)
        self.assertNotIn(f"{ZZ_AGE}/Encoding.lean", plan.modules)

    def test_the_audit_may_import_the_audit(self) -> None:
        plan = buildplan.make_plan(["OWL/Core/Date.lean"], package())
        self.assertIn(LINT_TESTS, plan.modules)


class Files(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.place = Path(self.folder.name)

    def tearDown(self) -> None:
        self.folder.cleanup()

    def test_main_and_the_staged_folder_are_compared_byte_for_byte(self) -> None:
        root = owl_testing.init(self.place / "repo")
        files = {
            "OWL/Core.lean": "import OWL.Core.Date\n",
            "OWL/Core/Date.lean": "-- a date\n",
            "OWL/World/ZZ/Cells/A/Encoding.lean": "-- a\n",
            "OWL/World/ZZ/Cells/A/cell.toml": "id = 'ZZ:a.b'\n",
            "docs/ci.md": "# CI\n",
        }
        main = owl_testing.commit(root, files, "base")
        staged = self.place / "staged"
        for path, text in files.items():
            if path != "OWL/World/ZZ/Cells/A/cell.toml":
                (staged / path).parent.mkdir(parents=True, exist_ok=True)
                (staged / path).write_text(text, encoding="utf-8")
        (staged / "OWL/Core/Date.lean").write_text("-- a date \n", encoding="utf-8")
        (staged / "OWL/World/ZZ/Cells/B.lean").write_text("", encoding="utf-8")
        (staged / "OWL/World/ZZ/link.lean").symlink_to(staged / "OWL/Core.lean")
        # A link to the same bytes as main's file at its path still differs.
        (self.place / "same.lean").write_text("-- a\n", encoding="utf-8")
        (staged / "OWL/World/ZZ/Cells/A/Encoding.lean").unlink()
        (staged / "OWL/World/ZZ/Cells/A/Encoding.lean").symlink_to(self.place / "same.lean")
        base = buildplan.tree_files(Repository(root), main)
        self.assertNotIn("docs/ci.md", base)
        self.assertEqual(
            buildplan.differing(base, buildplan.folder_files(staged)),
            [
                "OWL/Core/Date.lean",
                "OWL/World/ZZ/Cells/A/Encoding.lean",
                "OWL/World/ZZ/Cells/A/cell.toml",
                "OWL/World/ZZ/Cells/B.lean",
                "OWL/World/ZZ/link.lean",
            ],
        )

    def test_the_imports_are_read_only_from_a_file_of_the_command(self) -> None:
        path = self.place / "imports.json"
        path.write_text(json.dumps({"schema": "imports/1", "files": package()}), encoding="utf-8")
        self.assertEqual(buildplan.read_imports(path)[QUERY][2], INTERACTIONS)
        for value in (
            {"schema": "imports/2", "files": {}},
            {"schema": "imports/1"},
            {"schema": "imports/1", "files": {"OWL/../x.lean": []}},
            {"schema": "imports/1", "files": {"OWL/x.lean": ["Lean.lean"]}},
            {"schema": "imports/1", "files": {"OWL/x.lean": "OWL/y.lean"}},
        ):
            with self.subTest(value=value):
                path.write_text(json.dumps(value), encoding="utf-8")
                with self.assertRaises(PlanError):
                    buildplan.read_imports(path)

    def test_a_plan_is_written_and_read_back(self) -> None:
        plan = buildplan.make_plan([f"{ZZ_WAGE}/Encoding.lean"], package())
        buildplan.write_plan(plan, self.place / "plan")
        self.assertEqual(buildplan.read_plan(self.place / "plan"), plan)
        listed = (self.place / "plan" / buildplan.MODULES_FILE).read_text(encoding="utf-8")
        self.assertEqual(listed.splitlines(), list(plan.modules))
        cells = (self.place / "plan" / buildplan.CELLS_FILE).read_text(encoding="utf-8")
        self.assertEqual(cells, f"{ZZ_WAGE}\n")

    def test_a_whole_plan_writes_no_list(self) -> None:
        buildplan.write_plan(buildplan.whole("the daily check of main"), self.place / "plan")
        self.assertFalse((self.place / "plan" / buildplan.MODULES_FILE).exists())
        self.assertTrue(buildplan.read_plan(self.place / "plan").whole)

    def test_a_plan_that_names_a_module_by_another_path_is_refused(self) -> None:
        folder = self.place / "plan"
        buildplan.write_plan(Plan(modules=("OWL/Core.lean",)), folder)
        value = json.loads((folder / buildplan.PLAN_FILE).read_text(encoding="utf-8"))
        value["modules"] = ["/etc/passwd"]
        (folder / buildplan.PLAN_FILE).write_text(json.dumps(value), encoding="utf-8")
        with self.assertRaises(PlanError):
            buildplan.read_plan(folder)


class Described(unittest.TestCase):
    def test_a_whole_build_says_why(self) -> None:
        text = buildplan.describe(buildplan.make_plan(["lakefile.toml", "docs/ci.md"], None))
        self.assertIn("Full build", text)
        self.assertIn("lakefile.toml: Lake's configuration", text)
        self.assertNotIn("docs/ci.md", text)

    def test_a_partial_build_counts_and_names_at_most_twenty(self) -> None:
        affected = tuple(f"OWL/World/ZZ/Cells/C{n:02}/Encoding.lean" for n in range(25))
        text = buildplan.describe(Plan(changed=affected[:1], affected=affected))
        self.assertIn("25 modules affected, 1 of them changed", text)
        self.assertIn(affected[19], text)
        self.assertNotIn(affected[20], text)
        self.assertIn("and 5 more", text)
        self.assertIn("No cell is marked", text)

    def test_documents_only(self) -> None:
        text = buildplan.describe(buildplan.make_plan(["docs/ci.md"], package()))
        self.assertIn("no module affected", text)
        self.assertIn("Core and the topics only, 4 modules", text)

    def test_one_module_affected_is_the_one_that_changed(self) -> None:
        plan = buildplan.make_plan([QUERY], package())
        [first, *rest] = buildplan.describe(plan).splitlines()
        self.assertEqual(
            first,
            "Partial build: 1 module affected, the one that changed. It compiles Core, the "
            f"topics and 1 more target, {len(plan.modules)} modules in all.",
        )
        self.assertEqual(rest, [f"- {QUERY}", "No cell is marked, so the export writes no file."])

    def test_one_cell_marked(self) -> None:
        plan = buildplan.make_plan([f"{ZZ_AGE}/Cases.lean"], package())
        lines = buildplan.describe(plan).splitlines()
        self.assertIn("1 module affected, the one that changed", lines[0])
        self.assertIn("the topics and 3 more targets", lines[0])
        self.assertEqual(lines[2:], ["1 cell marked, built whole and exported:", f"- {ZZ_AGE}"])

    def test_the_modules_of_one_marked_cell_or_of_several(self) -> None:
        one = buildplan.describe(buildplan.make_plan([f"{ZZ_AGE}/cell.toml"], package()))
        self.assertIn("the 3 modules of the marked cell, 7 modules in all.", one)
        self.assertIn("1 cell marked", one)
        paths = [f"{ZZ_AGE}/cell.toml", f"{ES_WAGE}/cell.toml"]
        two = buildplan.describe(buildplan.make_plan(paths, package()))
        self.assertIn("the 7 modules of the marked cells, 11 modules in all.", two)
        self.assertIn("2 cells marked", two)


if __name__ == "__main__":
    unittest.main()
