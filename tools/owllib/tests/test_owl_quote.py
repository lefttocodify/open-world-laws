"""Tests for the quote check, with the registry examples and the mirror fixture."""

from __future__ import annotations

import sys
import tempfile
import unittest
from collections.abc import Mapping
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import checks
from owllib.checks.base import FAILED, NOT_BUILT, PASSED, Context, Outcome
from owllib.gitdata import Repository
from owllib.tests import owl_testing
from owllib.tests.test_owl_schema import BASE, CELL, CELL_PATH, HARBOUR, RELATION, harbour

ROOT = owl_testing.TOOLS.parent
HARBOUR_PATH = "OWL/World/ZZ/Harbour/jurisdiction.toml"
# The Harbour City example, citing a section the mirror does not hold.
UNHELD = HARBOUR.replace('provision = "cities-act/2"', 'provision = "cities-act/9"')
# A relation that rests on the section whose text was taken down.
TAKEN_DOWN = RELATION.replace('"wage-act/3"', '"archives-act/4"').replace(
    '"2026-01-01"', '"2024-07-01"'
)


class Quote(unittest.TestCase):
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
        return checks.run(context, ["quote"])[0]

    def test_a_quote_found_in_its_snapshot(self) -> None:
        result = self.check({HARBOUR_PATH: harbour(RELATION)})
        self.assertEqual(result.status, PASSED, result.problems)
        self.assertEqual(result.notes, ("1 quote in the registry checked",))

    def test_the_harbour_example_quotes_its_snapshot(self) -> None:
        result = self.check({HARBOUR_PATH: HARBOUR})
        self.assertEqual(result.status, PASSED, result.problems)

    def test_a_citation_the_mirror_does_not_hold(self) -> None:
        result = self.check({HARBOUR_PATH: UNHELD})
        self.assertEqual(result.status, FAILED)
        self.assertIn(
            "cites ZZ/cities-act/9@2026-01-01.en.md, which the pinned text mirror does not hold",
            result.problems[0],
        )

    def test_a_quote_from_a_text_taken_down(self) -> None:
        result = self.check({HARBOUR_PATH: harbour(TAKEN_DOWN)})
        self.assertEqual(result.status, FAILED)
        self.assertEqual(len(result.problems), 1)
        self.assertIn(
            "cites ZZ/archives-act/4@2024-07-01.en.md, whose text was taken down on 2026-12-10",
            result.problems[0],
        )

    def test_a_quote_that_is_not_in_the_snapshot(self) -> None:
        result = self.check({HARBOUR_PATH: harbour(RELATION.replace("12.50", "21.50"))})
        self.assertEqual(result.status, FAILED)
        self.assertIn("word for word", result.problems[0])

    def test_a_cell_waits_for_the_export(self) -> None:
        result = self.check({CELL_PATH: CELL})
        self.assertEqual(result.status, NOT_BUILT)
        self.assertIn("the quotes in cells wait for the export", result.notes[1])

    def test_a_failing_registry_quote_fails_even_beside_a_cell(self) -> None:
        result = self.check({CELL_PATH: CELL, HARBOUR_PATH: UNHELD})
        self.assertEqual(result.status, FAILED)

    def test_every_entry_with_all(self) -> None:
        result = self.check({"README.md": "x\n"}, everything=True)
        self.assertEqual(result.status, PASSED)
        self.assertEqual(result.notes, ("0 quotes in the registry checked",))


if __name__ == "__main__":
    unittest.main()
