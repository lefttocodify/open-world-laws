"""Tests for the schema check, with the repository's contracts and the mirror fixture."""

from __future__ import annotations

import sys
import tempfile
import unittest
from collections.abc import Mapping
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib.checks import schema
from owllib.checks.base import Context, Outcome
from owllib.gitdata import Repository
from owllib.tests import owl_testing

ROOT = owl_testing.TOOLS.parent
EXAMPLES = owl_testing.TOOLS / "schemas" / "examples"
ZZ = (EXAMPLES / "jurisdiction.toml").read_text(encoding="utf-8")
HARBOUR = (EXAMPLES / "jurisdiction-harbour.toml").read_text(encoding="utf-8")
CELL = (EXAMPLES / "cell-toml.toml").read_text(encoding="utf-8")
CELL_PATH = "OWL/World/ZZ/Cells/LaborMinimumWage/cell.toml"
BASE = {
    "OWL/World/ZZ/jurisdiction.toml": ZZ,
    "OWL/Topics/Labor/MinimumWage/V1.lean": "-- topic\n",
}
QUOTE = "The minimum wage is 12.50 per hour."
RELATION = f"""
[[relations]]
relation = "part-of"
jurisdiction = "ZZ"

[[relations.basis]]
jurisdiction = "ZZ"
provision = "wage-act/3"
version = "2026-01-01"
language = "en"
quote = "{QUOTE}"
"""


def harbour(relation: str) -> str:
    """Return the Harbour City example with its relation replaced."""
    head, rest = HARBOUR.split("[[relations]]")
    return f"{head}{relation.lstrip()}\n[[publishers]]{rest.split('[[publishers]]')[1]}"


class SchemaTest(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.repo = owl_testing.init(Path(self.folder.name) / "laws")
        self.base = owl_testing.commit(self.repo, BASE, "base")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def check(
        self, files: Mapping[str, str | bytes | None], *, everything: bool = False
    ) -> Outcome:
        owl_testing.git(self.repo, "checkout", "--quiet", "--detach", self.base)
        head = owl_testing.commit(self.repo, files, "change")
        context = Context(
            ROOT,
            Repository(self.repo),
            self.base,
            head,
            mirror_folder=owl_testing.FIXTURE,
            pinned=owl_testing.FIXTURE_PIN,
            everything=everything,
        )
        return schema.check(context)

    def assert_problem(self, files: Mapping[str, str | bytes | None], why: str) -> None:
        result = self.check(files)
        self.assertFalse(result.passed)
        self.assertTrue(any(why in problem for problem in result.problems), result.problems)


class Cells(SchemaTest):
    def test_a_valid_cell(self) -> None:
        result = self.check({CELL_PATH: CELL})
        self.assertTrue(result.passed, result.problems)
        self.assertEqual(result.notes, ("1 declaration checked",))

    def test_a_cell_in_the_wrong_folder(self) -> None:
        self.assert_problem(
            {"OWL/World/ZZ/Cells/MinimumWage/cell.toml": CELL}, f"belongs at {CELL_PATH}"
        )

    def test_a_cell_whose_topic_is_not_its_ids(self) -> None:
        text = CELL.replace('topic = "labor.minimum-wage"', 'topic = "labor.working-time"')
        self.assert_problem({CELL_PATH: text}, "but the id names labor.minimum-wage")

    def test_a_cell_of_a_jurisdiction_not_registered(self) -> None:
        path = "OWL/World/ES/CT/Cells/LaborMinimumWage/cell.toml"
        self.assert_problem({path: CELL.replace('"ZZ:', '"ES-CT:')}, "ES-CT is not registered")

    def test_a_cell_of_a_place_without_law(self) -> None:
        files = {
            CELL_PATH: CELL,
            "OWL/World/ZZ/jurisdiction.toml": ZZ.replace("own_law = true", "own_law = false"),
        }
        self.assert_problem(files, "no law of its own")

    def test_a_blocked_topic(self) -> None:
        path = "OWL/World/ZZ/Harbour/Cells/CivicVotingAge/cell.toml"
        text = CELL.replace("labor.minimum-wage", "civic.voting-age").replace(
            '"ZZ:', '"ZZ/harbour:'
        )
        files = {path: text, "OWL/World/ZZ/Harbour/jurisdiction.toml": HARBOUR}
        self.assert_problem(files, "ZZ/harbour blocks civic.voting-age")

    def test_a_topic_version_without_its_module(self) -> None:
        text = CELL.replace("topic_version = 1", "topic_version = 2")
        self.assert_problem({CELL_PATH: text}, "has no module OWL/Topics/Labor/MinimumWage/V2.lean")

    def test_a_cell_that_needs_itself(self) -> None:
        text = CELL.replace("needs = []", 'needs = ["cell:ZZ:labor.minimum-wage"]')
        self.assert_problem({CELL_PATH: text}, "does not need itself")

    def test_a_cell_that_breaks_its_contract(self) -> None:
        cases = {
            "a date that does not exist": CELL.replace('"2026-01-01"', '"2026-02-30"'),
            "a TOML date": CELL.replace('"2026-01-01"', "2026-01-01"),
            "a level it may not set": CELL + 'level = "L3"\n',
            "not TOML": CELL + "level =\n",
        }
        for name, text in cases.items():
            with self.subTest(case=name):
                self.assertFalse(self.check({CELL_PATH: text}).passed)


class Registry(SchemaTest):
    def test_a_valid_entry_with_a_cited_relation(self) -> None:
        text = harbour(RELATION)
        result = self.check({"OWL/World/ZZ/Harbour/jurisdiction.toml": text})
        self.assertTrue(result.passed, result.problems)

    def test_an_entry_in_the_wrong_folder(self) -> None:
        self.assert_problem(
            {"OWL/World/ZZ/Port/jurisdiction.toml": HARBOUR}, "belongs at OWL/World/ZZ/Harbour"
        )

    def test_a_citation_the_mirror_does_not_hold(self) -> None:
        self.assert_problem(
            {"OWL/World/ZZ/Harbour/jurisdiction.toml": HARBOUR},
            "cites ZZ/cities-act/2@2026-01-01.en.md, which the pinned text mirror does not hold",
        )

    def test_a_quote_that_is_not_in_the_snapshot(self) -> None:
        text = harbour(RELATION.replace("12.50", "21.50"))
        self.assert_problem({"OWL/World/ZZ/Harbour/jurisdiction.toml": text}, "word for word")

    def test_a_relation_to_a_jurisdiction_not_registered(self) -> None:
        text = harbour(RELATION.replace('jurisdiction = "ZZ"\n\n', 'jurisdiction = "ES"\n\n', 1))
        self.assert_problem(
            {"OWL/World/ZZ/Harbour/jurisdiction.toml": text}, "ES is not registered"
        )

    def test_a_licence_the_mirror_does_not_accept(self) -> None:
        text = ZZ.replace('licence = "cc-by-4.0"', 'licence = "all-rights-reserved"')
        self.assert_problem(
            {"OWL/World/ZZ/jurisdiction.toml": text}, "all-rights-reserved is not one"
        )

    def test_every_declaration_with_all(self) -> None:
        result = self.check({"README.md": "x\n"}, everything=True)
        self.assertTrue(result.passed, result.problems)
        self.assertEqual(result.notes, ("1 declaration checked",))

    def test_nothing_to_check(self) -> None:
        result = self.check({"README.md": "x\n"})
        self.assertTrue(result.passed)
        self.assertEqual(result.notes, ("no cell.toml or jurisdiction.toml to check",))


if __name__ == "__main__":
    unittest.main()
