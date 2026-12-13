"""Tests for owl new-cell, owl review and owl new-guide, which fill in templates/."""

from __future__ import annotations

import contextlib
import io
import shutil
import sys
import tempfile
import tomllib
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import cli, ids, jsonschema, scaffold
from owllib.tests import owl_testing

REPOSITORY = owl_testing.TOOLS.parent
TEMPLATES = REPOSITORY / scaffold.TEMPLATES
CELL = "ZZ/harbour:labor.annual-leave"
FOLDER = "OWL/World/ZZ/Harbour/Cells/LaborAnnualLeave"
INVENTED = "Harbour City, Zedland and their law are invented."
LEAN_WIDTH = 100
ZEDLAND = """schema = "jurisdiction/1"
id = "ZZ"
name = "Zedland"
own_law = true
calendar = "gregory"
languages = [{ language = "en", authentic = true }, { language = "fr", authentic = true }]

[[publishers]]
name = "Zedland Office of Legislation"
tier = "official"
domains = ["laws.zz.example"]
licence = "cc-by-4.0"
"""
HARBOUR = """schema = "jurisdiction/1"
id = "ZZ/harbour"
name = "Harbour City"
own_law = true
calendar = "gregory"
languages = [{ language = "en", authentic = true }]

[[relations]]
relation = "part-of"
jurisdiction = "ZZ"

[[publishers]]
name = "Harbour City Council"
tier = "official"
domains = ["council.harbour.zz.example"]
licence = "cc-by-4.0"
"""
SPAIN = """schema = "jurisdiction/1"
id = "ES"
name = "Spain"
own_law = true
calendar = ""
languages = []
"""
BOE = """
[[publishers]]
name = "Boletín"
tier = "official"
domains = ["www.boe.es", "boe.es"]
licence = "es-boe-2024"
"""
SPAIN_OPENED = {
    ids.registry_path("ES"): SPAIN + BOE,
    "OWL/World/ES/SOURCES.md": "# Spain: source guide\n",
}
ANTARCTICA = """schema = "jurisdiction/1"
id = "AQ"
name = "Antarctica"
own_law = false
"""
ANNUAL_LEAVE = "/-!\n# Annual leave, version 1\n\nThe topic.\n-/\n"
REVIEWED = "ZZ/harbour:labor.minimum-wage"
REVIEWED_FOLDER = "OWL/World/ZZ/Harbour/Cells/LaborMinimumWage"
REVIEW_FOLDER = f"{REVIEWED_FOLDER}/reviews/41"
REVIEW_FILES = ("Cases.lean", "NOTES.md", "review.toml")
READ_AT = "1" * 40
MERGED_CELL = """schema = "cell-toml/1"
id = "ZZ/harbour:labor.minimum-wage"
topic = "labor.minimum-wage"
topic_version = 1
covers_from = "2026-01-01"
languages = ["en"]
needs = []
"""


class Rendering(unittest.TestCase):
    def test_placeholders_are_filled(self) -> None:
        text = scaffold.render("# {{place}}\n\n{{owner}} rule.\n", {"place": "A", "owner": "A's"})
        self.assertEqual(text, "# A\n\nA's rule.\n")

    def test_a_line_whose_placeholders_are_empty_is_left_out(self) -> None:
        template = "# Title\n\n{{invented}}\n\n## Section\n\nText {{x}}.\n{{tail}}\n"
        text = scaffold.render(template, {"invented": "", "x": "here", "tail": ""})
        self.assertEqual(text, "# Title\n\n## Section\n\nText here.\n")

    def test_a_placeholder_with_no_value_is_refused(self) -> None:
        with self.assertRaisesRegex(scaffold.ScaffoldError, "no value: \\['place'\\]"):
            scaffold.render("# {{place}}\n", {})

    def test_possessive(self) -> None:
        self.assertEqual(scaffold.possessive("Zedland"), "Zedland's")
        self.assertEqual(scaffold.possessive("Bahamas"), "Bahamas'")

    def test_places_above(self) -> None:
        cases = {
            "US-WA/seattle": ["US-WA", "US"],
            "ZZ/harbour": ["ZZ"],
            "JP-13": ["JP"],
            "ES": [],
            "INT-ohada": [],
        }
        for place, above in cases.items():
            with self.subTest(place=place):
                self.assertEqual(scaffold.places_above(place), above)


class World(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = Path(self.folder.name)
        shutil.copytree(TEMPLATES, self.root / scaffold.TEMPLATES)
        owl_testing.make_world(
            self.root,
            places={"ZZ": True, "ZZ/harbour": True, "ES": True, "AQ": False},
            topics=["labor.annual-leave", "labor.minimum-wage"],
            merged=["ZZ/harbour:labor.minimum-wage"],
        )
        owl_testing.write(
            self.root,
            {
                ids.registry_path("ZZ"): ZEDLAND,
                ids.registry_path("ZZ/harbour"): HARBOUR,
                ids.registry_path("ES"): SPAIN,
                ids.registry_path("AQ"): ANTARCTICA,
                ids.topic_module("labor.annual-leave", 1): ANNUAL_LEAVE,
                "OWL/World/ZZ/SOURCES.md": "# Zedland: source guide\n",
                "OWL/World/ZZ/Harbour/SOURCES.md": "# Harbour City: source guide\n",
            },
        )

    def tearDown(self) -> None:
        self.folder.cleanup()

    def read(self, path: str) -> str:
        return (self.root / path).read_text(encoding="utf-8")

    def owl(self, *arguments: str) -> tuple[int, str]:
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            status = cli.main(["--root", str(self.root), *arguments])
        return status, output.getvalue()


class NewCell(World):
    def test_the_five_files(self) -> None:
        written = scaffold.new_cell(self.root, CELL, "2026-01-01")
        names = ["Cases.lean", "Encoding.lean", "Local.lean", "NOTES.md", "cell.toml"]
        self.assertEqual(written, [f"{FOLDER}/{name}" for name in names])
        declared = tomllib.loads(self.read(f"{FOLDER}/cell.toml"))
        self.assertEqual(
            declared,
            {
                "schema": "cell-toml/1",
                "id": CELL,
                "topic": "labor.annual-leave",
                "topic_version": 1,
                "covers_from": "2026-01-01",
                "languages": ["en"],
                "needs": [],
            },
        )
        namespace = "OWL.World.ZZ.Harbour.Cells.LaborAnnualLeave"
        local = self.read(f"{FOLDER}/Local.lean")
        self.assertTrue(local.startswith("import OWL.Topics.Labor.AnnualLeave.V1\n"))
        self.assertIn("# Harbour City's annual leave: local facts", local)
        encoding = self.read(f"{FOLDER}/Encoding.lean")
        self.assertTrue(encoding.startswith(f"import {namespace}.Local\n"))
        self.assertIn(f"namespace {namespace}\n", encoding)
        self.assertIn("open OWL OWL.Topics.Labor.AnnualLeave.V1\n", encoding)
        self.assertIn("def since2026 : Rule Local Answer :=", encoding)
        self.assertIn("{ start := { year := 2026, month := 1, day := 1 } }", encoding)
        self.assertIn('{ jurisdiction := "ZZ/harbour"', encoding)
        self.assertIn("basis := [writeTheCitation]", encoding)
        self.assertIn("outcome := fun _ _ => writeTheOutcome", encoding)
        cases = self.read(f"{FOLDER}/Cases.lean")
        self.assertTrue(cases.startswith(f"import {namespace}.Encoding\n"))
        self.assertFalse([line for line in cases.splitlines() if line.startswith("theorem")])
        for name in names:
            with self.subTest(file=name):
                text = self.read(f"{FOLDER}/{name}")
                self.assertIn(INVENTED, text)
                self.assertNotIn("{{", text)
                self.assertTrue(text.endswith("\n") and not text.endswith("\n\n"))

    def test_a_real_place_says_nothing_is_invented(self) -> None:
        owl_testing.write(self.root, SPAIN_OPENED)
        written = scaffold.new_cell(self.root, "ES:labor.annual-leave", "2020-03-01", ["es", "ca"])
        for path in written:
            with self.subTest(path=path):
                self.assertNotIn("invented", self.read(path))
        declared = tomllib.loads(self.read("OWL/World/ES/Cells/LaborAnnualLeave/cell.toml"))
        self.assertEqual(declared["languages"], ["es", "ca"])
        self.assertIn("# Spain's annual leave cell.\nschema", self.read(written[-1]))

    def test_every_authentic_language_by_default(self) -> None:
        scaffold.new_cell(self.root, "ZZ:labor.annual-leave", "2001-01-01")
        declared = tomllib.loads(self.read("OWL/World/ZZ/Cells/LaborAnnualLeave/cell.toml"))
        self.assertEqual(declared["languages"], ["en", "fr"])
        notes = self.read("OWL/World/ZZ/Cells/LaborAnnualLeave/NOTES.md")
        self.assertIn("\n\nZedland and its law are invented.\n\n", notes)

    def test_refusals(self) -> None:
        cases = {
            ("ZZ/harbour-labor.annual-leave", "2026-01-01"): "is not a cell id",
            ("ZZ/harbour:labor.overtime", "2026-01-01"): "is not a topic defined",
            ("QQ:labor.annual-leave", "2026-01-01"): "QQ is not in the registry",
            ("AQ:labor.annual-leave", "2026-01-01"): "no law of its own",
            ("ZZ/harbour:labor.minimum-wage", "2026-01-01"): "is there already",
            ("ES:labor.annual-leave", "2026-01-01"): "owl new-guide ES",
            (CELL, "2026-02-30"): "is not a date",
            (CELL, "2026-1-1"): "is not a date",
        }
        for (cell, start), reason in cases.items():
            with (
                self.subTest(cell=cell, start=start),
                self.assertRaisesRegex(scaffold.ScaffoldError, reason),
            ):
                scaffold.new_cell(self.root, cell, start)
        self.assertFalse((self.root / FOLDER).exists())

    def test_a_place_that_waits_for_a_publisher(self) -> None:
        owl_testing.write(self.root, {"OWL/World/ES/SOURCES.md": "# Spain: source guide\n"})
        with self.assertRaisesRegex(
            scaffold.ScaffoldError,
            "^ES has a source guide but no publisher in OWL/World/ES/jurisdiction.toml yet",
        ):
            scaffold.new_cell(self.root, "ES:labor.annual-leave", "2026-01-01", ["es"])
        self.assertFalse((self.root / "OWL/World/ES/Cells").exists())

    def test_a_folder_that_is_there_already(self) -> None:
        owl_testing.write(self.root, {f"{FOLDER}/NOTES.md": "# Notes\n"})
        with self.assertRaisesRegex(scaffold.ScaffoldError, "is there already"):
            scaffold.new_cell(self.root, CELL, "2026-01-01")
        self.assertEqual(self.read(f"{FOLDER}/NOTES.md"), "# Notes\n")

    def test_languages(self) -> None:
        with self.assertRaisesRegex(scaffold.ScaffoldError, "not language tags"):
            scaffold.new_cell(self.root, CELL, "2026-01-01", ["English"])
        owl_testing.write(self.root, SPAIN_OPENED)
        with self.assertRaisesRegex(scaffold.ScaffoldError, "--language"):
            scaffold.new_cell(self.root, "ES:labor.annual-leave", "2026-01-01")

    def test_lean_lines_stay_within_the_style_width(self) -> None:
        # The longest name in the registry, and the longest title of a topic, on main.
        names = [
            str(tomllib.loads(path.read_text(encoding="utf-8")).get("name", ""))
            for path in (REPOSITORY / ids.WORLD).rglob(ids.REGISTRY_FILE)
        ]
        titles = [
            match["title"]
            for path in (REPOSITORY / ids.TOPICS).rglob("V*.lean")
            if (match := scaffold.TITLE_RE.search(path.read_text(encoding="utf-8")))
        ]
        owl_testing.write(
            self.root,
            {
                ids.registry_path("ZZ/harbour"): HARBOUR.replace(
                    "Harbour City", max(names, key=len)
                ),
                ids.topic_module("labor.annual-leave", 1): ANNUAL_LEAVE.replace(
                    "Annual leave", max(titles, key=len)
                ),
            },
        )
        written = scaffold.new_cell(self.root, CELL, "2026-01-01")
        for path in written:
            if path.endswith(".lean"):
                for number, line in enumerate(self.read(path).splitlines(), 1):
                    with self.subTest(path=path, line=number):
                        self.assertLessEqual(len(line), LEAN_WIDTH)

    def test_the_command(self) -> None:
        status, output = self.owl("new-cell", CELL, "--from", "2026-01-01")
        self.assertEqual(status, 0)
        self.assertIn(f"{FOLDER}/Encoding.lean", output)
        self.assertIn("lake exe owl-audit lint", output)
        status, output = self.owl("new-cell", CELL, "--from", "2026-01-01")
        self.assertEqual(status, cli.FAILED)
        self.assertEqual(output, f"owl new-cell: {FOLDER}/ is there already\n")


class NewReview(World):
    def setUp(self) -> None:
        super().setUp()
        owl_testing.write(self.root, {f"{REVIEWED_FOLDER}/cell.toml": MERGED_CELL})

    def record(self) -> dict[str, object]:
        return tomllib.loads(self.read(f"{REVIEW_FOLDER}/review.toml"))

    def test_the_three_files(self) -> None:
        written = scaffold.new_review(self.root, REVIEWED, 41, "Claude Opus 5.5", READ_AT)
        self.assertEqual(written, [f"{REVIEW_FOLDER}/{name}" for name in REVIEW_FILES])
        record = self.record()
        self.assertEqual(
            record,
            {
                "schema": "review/1",
                "cell": REVIEWED,
                "assignment": 41,
                "kind": "cross-read",
                "model": "Claude Opus 5.5",
                "commit": READ_AT,
                "provisions": [],
                "unmatched": [],
                "mismatches": [],
            },
        )
        contract = REPOSITORY / "tools" / "schemas" / "review.schema.json"
        self.assertEqual(jsonschema.Validator(jsonschema.load(contract)).errors(record), [])
        namespace = "OWL.World.ZZ.Harbour.Cells.LaborMinimumWage"
        cases = self.read(f"{REVIEW_FOLDER}/Cases.lean")
        self.assertTrue(cases.startswith(f"import {namespace}.Encoding\n"))
        self.assertIn(f"namespace {namespace}\n", cases)
        self.assertIn("open OWL OWL.Topics.Labor.MinimumWage.V1\n", cases)
        self.assertIn(f"    owl review {REVIEWED} --assignment 41 --score\n", cases)
        self.assertFalse([line for line in cases.splitlines() if line.startswith("theorem")])
        for name in REVIEW_FILES:
            with self.subTest(file=name):
                text = self.read(f"{REVIEW_FOLDER}/{name}")
                self.assertIn(INVENTED, text)
                self.assertNotIn("{{", text)
                self.assertTrue(text.endswith("\n") and not text.endswith("\n\n"))

    def test_a_dual_model_reading_by_a_model_whose_name_needs_escaping(self) -> None:
        scaffold.new_review(self.root, REVIEWED, 41, 'A "new" model\\', READ_AT, dual_model=True)
        record = self.record()
        self.assertEqual((record["kind"], record["model"]), ("dual-model", 'A "new" model\\'))

    def test_refusals(self) -> None:
        cases = {
            ("ZZ:labor.minimum-wage", 41, "M", READ_AT): "is not a merged cell",
            ("ZZ/harbour-labor.minimum-wage", 41, "M", READ_AT): "is not a cell id",
            (REVIEWED, 0, "M", READ_AT): "the number of an issue",
            (REVIEWED, 41, " ", READ_AT): "--model",
            (REVIEWED, 41, "M", "main"): "is not a commit",
        }
        for (cell, assignment, model, commit), reason in cases.items():
            with (
                self.subTest(cell=cell, assignment=assignment, model=model, commit=commit),
                self.assertRaisesRegex(scaffold.ScaffoldError, reason),
            ):
                scaffold.new_review(self.root, cell, assignment, model, commit)
        self.assertFalse((self.root / REVIEW_FOLDER).exists())

    def test_a_review_that_is_there_already(self) -> None:
        owl_testing.write(self.root, {f"{REVIEW_FOLDER}/NOTES.md": "# Notes\n"})
        with self.assertRaisesRegex(scaffold.ScaffoldError, "is there already"):
            scaffold.new_review(self.root, REVIEWED, 41, "M", READ_AT)
        self.assertEqual(self.read(f"{REVIEW_FOLDER}/NOTES.md"), "# Notes\n")

    def test_a_cell_whose_declaration_gives_no_topic_version(self) -> None:
        owl_testing.write(self.root, {f"{REVIEWED_FOLDER}/cell.toml": f'id = "{REVIEWED}"\n'})
        with self.assertRaisesRegex(scaffold.ScaffoldError, "gives no topic_version"):
            scaffold.new_review(self.root, REVIEWED, 41, "M", READ_AT)

    def test_the_command(self) -> None:
        owl_testing.init(self.root)
        read_at = owl_testing.commit(self.root, {}, "main")
        model = ("--model", "Claude Opus 5.5")
        status, output = self.owl("review", REVIEWED, "--assignment", "41", *model)
        self.assertEqual(status, 0, output)
        self.assertIn(f"{REVIEW_FOLDER}/review.toml", output)
        self.assertIn(f"The cell is read at {read_at[:12]}, where your branch left main.", output)
        self.assertEqual(self.record()["commit"], read_at)
        status, output = self.owl("review", REVIEWED, "--assignment", "41", *model)
        self.assertEqual(status, cli.FAILED)
        self.assertEqual(output, f"owl review: {REVIEW_FOLDER}/ is there already\n")
        status, output = self.owl("review", REVIEWED, "--assignment", "42")
        self.assertEqual(status, cli.FAILED)
        self.assertEqual(output, "owl review: name the model that does the reading, with --model\n")


class NewGuide(World):
    def test_a_place_below_another(self) -> None:
        (self.root / "OWL/World/ZZ/Harbour/SOURCES.md").unlink()
        written = scaffold.new_guide(self.root, "ZZ/harbour")
        self.assertEqual(written, ["OWL/World/ZZ/Harbour/SOURCES.md"])
        guide = self.read(written[0])
        self.assertTrue(guide.startswith(f"# Harbour City: source guide\n\n{INVENTED}\n\n"))
        self.assertIn("## Languages\n\n- `en`: authentic.\n", guide)
        self.assertIn("`jurisdiction.toml` records the calendar `gregory`.", guide)
        self.assertIn("## Relation to Zedland\n\nWrite which of Zedland's texts", guide)
        self.assertNotIn("{{", guide)

    def test_a_real_place_with_little_in_the_registry(self) -> None:
        owl_testing.write(self.root, {ids.registry_path("ES"): SPAIN + BOE})
        guide = self.read(scaffold.new_guide(self.root, "ES")[0])
        self.assertIn(
            "- Boletín, official, at `www.boe.es` and `boe.es`, under the licence `es-boe-2024`.\n",
            guide,
        )
        self.assertNotIn("invented", guide)
        self.assertNotIn("records the calendar", guide)
        self.assertNotIn("Relation to", guide)
        self.assertNotIn("\n\n\n", guide)
        self.assertIn("## Languages\n\nWrite the languages", guide)

    def test_refusals(self) -> None:
        cases = {
            "ZZ": "is there already",
            "AQ": "needs no source guide",
            "QQ": "not in the registry",
            "zz": "not a jurisdiction id",
        }
        for place, reason in cases.items():
            with (
                self.subTest(place=place),
                self.assertRaisesRegex(scaffold.ScaffoldError, reason),
            ):
                scaffold.new_guide(self.root, place)
        self.assertEqual(self.read("OWL/World/ZZ/SOURCES.md"), "# Zedland: source guide\n")

    def test_the_command(self) -> None:
        status, output = self.owl("new-guide", "ES")
        self.assertEqual(status, 0)
        self.assertIn("OWL/World/ES/SOURCES.md", output)
        self.assertEqual(self.owl("new-guide", "ES")[0], cli.FAILED)


if __name__ == "__main__":
    unittest.main()
