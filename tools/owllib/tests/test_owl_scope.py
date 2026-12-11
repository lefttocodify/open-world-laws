"""Tests for the scope check, on real commits in a small repository."""

from __future__ import annotations

import sys
import tempfile
import unittest
from collections.abc import Mapping
from pathlib import Path
from typing import ClassVar

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib.checks import scope
from owllib.checks.base import Context, Outcome
from owllib.gitdata import Repository
from owllib.tests import owl_testing

CELL = "OWL/World/ZZ/Cells/LaborMinimumWage"
NEW_CELL = "OWL/World/ES/Cells/LaborMinimumWage"
REGISTRY_ES = """schema = "jurisdiction/1"
id = "ES"
name = "Spain"
publishers = []
"""
NEW_CELL_FILES: dict[str, str | bytes | None] = {
    f"{NEW_CELL}/cell.toml": "x\n",
    f"{NEW_CELL}/Encoding.lean": "-- e\n",
}
BASE: dict[str, str] = {
    "README.md": "# Open World Laws\n",
    "tools/owl": "print('owl')\n",
    ".github/workflows/ci.yml": "name: CI\n",
    "OWL/World/ES/jurisdiction.toml": REGISTRY_ES,
    "OWL/World/ZZ/jurisdiction.toml": 'schema = "jurisdiction/1"\nid = "ZZ"\n',
    f"{CELL}/cell.toml": 'id = "ZZ:labor.minimum-wage"\n',
    f"{CELL}/Encoding.lean": "-- encoding\n",
    f"{CELL}/reviews/first/REVIEW.md": "# Review\n",
    f"{CELL}/reviews/first/review.toml": 'schema = "review/1"\n',
    f"{CELL}/reviews/first/Cases.lean": "-- the reader's cases\n",
}


class ScopeTest(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = owl_testing.init(Path(self.folder.name) / "laws")
        self.base = owl_testing.commit(self.root, BASE, "the base")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def change(self, files: Mapping[str, str | bytes | None]) -> Context:
        owl_testing.git(self.root, "checkout", "--quiet", "--detach", self.base)
        head = owl_testing.commit(self.root, files, "the change")
        return Context(self.root, Repository(self.root), self.base, head)

    def scope(self, files: Mapping[str, str | bytes | None], kind: str | None) -> Outcome:
        context = self.change(files)
        context.kind = kind
        return scope.check(context)

    def assert_fits(self, files: Mapping[str, str | bytes | None], kind: str) -> None:
        result = self.scope(files, kind)
        self.assertTrue(result.passed, result.problems)

    def assert_refused(self, files: Mapping[str, str | bytes | None], kind: str, why: str) -> None:
        result = self.scope(files, kind)
        self.assertFalse(result.passed)
        self.assertTrue(any(why in problem for problem in result.problems), result.problems)


class Cells(ScopeTest):
    files: ClassVar[dict[str, str | bytes | None]] = NEW_CELL_FILES

    def test_a_new_cell(self) -> None:
        self.assert_fits(self.files, "cell")
        context = self.change(self.files)
        self.assertEqual(
            scope.fitting(context.changes, context.base_tree, context.head_tree), ["cell"]
        )

    def test_a_cell_that_strays_outside_its_folder(self) -> None:
        self.assert_refused(
            self.files | {"tools/owl": "evil\n"}, "cell", "outside any cell's folder"
        )
        self.assert_refused(
            self.files | {".github/workflows/ci.yml": "evil\n"},
            "cell",
            "each name in it starts with a letter or a digit",
        )
        self.assert_refused(
            self.files | {"OWL/World/ES/jurisdiction.toml": "x\n"}, "cell", "outside any cell"
        )

    def test_two_cells_at_once(self) -> None:
        other = {"OWL/World/ES/Cells/GovHeadOfStateTermLimit/cell.toml": "x\n"}
        self.assert_refused(self.files | other, "cell", "more than one cell")

    def test_a_cell_that_is_merged_already(self) -> None:
        self.assert_refused({f"{CELL}/Encoding.lean": "-- new\n"}, "cell", "on main already")

    def test_a_cell_without_its_declaration(self) -> None:
        self.assert_refused({f"{NEW_CELL}/Encoding.lean": "-- e\n"}, "cell", "cell.toml is missing")

    def test_a_cell_that_reviews_itself(self) -> None:
        files = self.files | {f"{NEW_CELL}/reviews/mine/REVIEW.md": "fine\n"}
        self.assert_refused(files, "cell", "only in a review")

    def test_files_no_contributor_may_add(self) -> None:
        cases: dict[str, Mapping[str, str | bytes | None]] = {
            "a hidden file": self.files | {f"{NEW_CELL}/.gitattributes": "* -text\n"},
            "a space": self.files | {f"{NEW_CELL}/My Notes.md": "x\n"},
            "not ASCII": self.files | {f"{NEW_CELL}/Notés.md": "x\n"},
        }
        for name, files in cases.items():
            with self.subTest(case=name):
                self.assert_refused(files, "cell", "a path holds only")

    def test_a_symbolic_link(self) -> None:
        owl_testing.git(self.root, "checkout", "--quiet", "--detach", self.base)
        owl_testing.write(self.root, self.files)
        (self.root / NEW_CELL / "Local.lean").symlink_to("../../../../../tools/owl")
        owl_testing.git(self.root, "add", "--all")
        owl_testing.git(self.root, "commit", "--quiet", "--no-verify", "-m", "a link")
        head = owl_testing.git(self.root, "rev-parse", "HEAD").strip()
        context = Context(self.root, Repository(self.root), self.base, head, kind="cell")
        result = scope.check(context)
        self.assertTrue(any("symbolic link" in problem for problem in result.problems))

    def test_an_executable(self) -> None:
        owl_testing.git(self.root, "checkout", "--quiet", "--detach", self.base)
        owl_testing.write(self.root, self.files)
        (self.root / NEW_CELL / "Encoding.lean").chmod(0o755)
        owl_testing.git(self.root, "add", "--all")
        owl_testing.git(self.root, "commit", "--quiet", "--no-verify", "-m", "executable")
        head = owl_testing.git(self.root, "rev-parse", "HEAD").strip()
        context = Context(self.root, Repository(self.root), self.base, head, kind="cell")
        self.assertTrue(any("executable" in p for p in scope.check(context).problems))


class MergedCells(ScopeTest):
    def test_an_amendment_and_a_refresh(self) -> None:
        for kind in ("amendment", "refresh"):
            with self.subTest(kind=kind):
                self.assert_fits({f"{CELL}/Encoding.lean": "-- fixed\n"}, kind)

    def test_an_amendment_of_a_cell_that_is_not_merged(self) -> None:
        self.assert_refused({f"{NEW_CELL}/cell.toml": "x\n"}, "amendment", "not a merged cell")

    def test_an_amendment_that_touches_reviews(self) -> None:
        files = {f"{CELL}/Encoding.lean": "-- e\n", f"{CELL}/reviews/first/REVIEW.md": "edited\n"}
        self.assert_refused(files, "amendment", "changes a merged review only to move a case")

    def test_an_amendment_or_a_refresh_moves_a_case_to_superseded(self) -> None:
        files = {
            f"{CELL}/Encoding.lean": "-- fixed\n",
            f"{CELL}/reviews/first/Cases.lean": "-- a case less\n",
            f"{CELL}/reviews/first/review.toml": 'schema = "review/1"\n# superseded\n',
        }
        for kind in ("amendment", "refresh"):
            with self.subTest(kind=kind):
                self.assert_fits(files, kind)

    def test_superseding_changes_the_files_of_a_merged_review_only(self) -> None:
        why = "changes a merged review only to move a case"
        for files in (
            {f"{CELL}/reviews/first/NOTES.md": "added\n"},
            {f"{CELL}/reviews/first/Cases.lean": None},
            {f"{CELL}/reviews/second/Cases.lean": "-- a new review\n"},
            {f"{CELL}/reviews/first/extra/Cases.lean": "-- deeper\n"},
        ):
            with self.subTest(files=files):
                self.assert_refused({f"{CELL}/Encoding.lean": "-- e\n", **files}, "refresh", why)

    def test_an_amendment_cannot_delete_the_cell(self) -> None:
        self.assert_refused({f"{CELL}/cell.toml": None}, "amendment", "cell.toml is missing")


class Reviews(ScopeTest):
    def test_a_review(self) -> None:
        self.assert_fits({f"{CELL}/reviews/second/REVIEW.md": "agree\n"}, "review")

    def test_editing_someone_elses_review(self) -> None:
        files = {f"{CELL}/reviews/first/REVIEW.md": "changed\n"}
        self.assert_refused(files, "review", "only adds files")

    def test_a_review_of_a_cell_that_is_not_merged(self) -> None:
        files = {f"{NEW_CELL}/reviews/second/REVIEW.md": "agree\n"}
        self.assert_refused(files, "review", "not a merged cell")

    def test_a_review_that_also_changes_the_encoding(self) -> None:
        files = {f"{CELL}/reviews/second/REVIEW.md": "x\n", f"{CELL}/Encoding.lean": "y\n"}
        self.assert_refused(files, "review", "outside a folder in a cell's reviews/")


class Jurisdictions(ScopeTest):
    def test_a_source_guide(self) -> None:
        publishers = REGISTRY_ES.replace(
            "publishers = []\n",
            '[[publishers]]\nname = "BOE"\ntier = "official"\ndomains = ["www.boe.es"]\n'
            'licence = "es-boe-2024"\n',
        )
        files = {
            "OWL/World/ES/SOURCES.md": "# Spain\n",
            "OWL/World/ES/jurisdiction.toml": publishers,
        }
        self.assert_fits(files, "source-guide")

    def test_a_source_guide_that_renames_the_jurisdiction(self) -> None:
        files = {"OWL/World/ES/jurisdiction.toml": REGISTRY_ES.replace("Spain", "Espanya")}
        self.assert_refused(files, "source-guide", "changes only publishers, not name")

    def test_a_source_guide_for_two_jurisdictions(self) -> None:
        files = {"OWL/World/ES/SOURCES.md": "x\n", "OWL/World/ZZ/SOURCES.md": "y\n"}
        self.assert_refused(files, "source-guide", "more than one jurisdiction")

    def test_an_interaction_record(self) -> None:
        self.assert_fits({"OWL/World/ES/Interactions.lean": "-- record\n"}, "interaction")

    def test_a_new_jurisdiction_below_one_that_exists(self) -> None:
        files = {"OWL/World/ES/CT/jurisdiction.toml": 'id = "ES-CT"\n'}
        self.assert_fits(files, "jurisdiction")

    def test_a_new_top_level_jurisdiction_needs_a_proposal(self) -> None:
        for path in ("OWL/World/XK/jurisdiction.toml", "OWL/World/INT/Ohada/jurisdiction.toml"):
            with self.subTest(path=path):
                self.assert_refused({path: "x\n"}, "jurisdiction", "not below a registered")

    def test_a_jurisdiction_entry_that_edits_an_existing_one(self) -> None:
        files = {"OWL/World/ES/jurisdiction.toml": REGISTRY_ES + "# more\n"}
        self.assert_refused(files, "jurisdiction", "exists already")


class OtherKinds(ScopeTest):
    def test_a_proposal(self) -> None:
        self.assert_fits({"rfcs/minimum-wage-v2.md": "# Proposal\n"}, "proposal")
        files = {"rfcs/a.md": "x\n", "rfcs/b.md": "y\n"}
        self.assert_refused(files, "proposal", "one new file")

    def test_a_query_and_a_finding(self) -> None:
        for kind in ("query", "finding"):
            with self.subTest(kind=kind):
                self.assert_fits({"OWL/Queries/WageFloor.lean": "-- query\n"}, kind)
        self.assert_refused({"OWL/Topics/X.lean": "x\n"}, "query", "outside OWL/Queries/")

    def test_maintenance_may_change_anything(self) -> None:
        self.assert_fits({"tools/owl": "changed\n", f"{CELL}/cell.toml": None}, "maintenance")

    def test_a_change_that_fits_no_kind(self) -> None:
        result = self.scope({"tools/owl": "changed\n"}, None)
        self.assertFalse(result.passed)
        self.assertIn("fits no kind", result.problems[0])

    def test_an_unknown_kind(self) -> None:
        self.assertFalse(self.scope({"README.md": "x\n"}, "everything").passed)

    def test_nothing_changed(self) -> None:
        self.assert_refused({}, "cell", "changes nothing")


class Declared(unittest.TestCase):
    def test_the_first_heading_declares_the_kind(self) -> None:
        cases = {
            "# Cell\n\n<!-- One cell's folder -->\n": "cell",
            "\n\n# Source guide\n": "source-guide",
            "# Interaction record\r\n": "interaction",
            "# Pull request\n": "maintenance",
            "# Cell\n# Pull request\n": "cell",
        }
        for body, kind in cases.items():
            with self.subTest(body=body):
                self.assertEqual(scope.kind_from_body(body), kind)

    def test_anything_else_declares_nothing(self) -> None:
        for body in ("", "Fixes a typo.\n# Cell\n", "#Cell\n", "# Maintenance\n", "## Cell\n"):
            with self.subTest(body=body):
                self.assertIsNone(scope.kind_from_body(body))

    def test_every_template_heading_is_a_kind(self) -> None:
        templates = owl_testing.TOOLS.parent / ".github" / "PULL_REQUEST_TEMPLATE"
        for template in sorted(templates.glob("*.md")):
            with self.subTest(template=template.name):
                kind = scope.kind_from_body(template.read_text(encoding="utf-8"))
                self.assertEqual(kind, template.stem)
        default = owl_testing.TOOLS.parent / ".github" / "pull_request_template.md"
        self.assertEqual(scope.kind_from_body(default.read_text(encoding="utf-8")), "maintenance")


if __name__ == "__main__":
    unittest.main()
