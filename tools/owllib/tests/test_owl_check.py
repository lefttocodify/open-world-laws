"""Tests for owl check: the registry of checks, and its command line."""

from __future__ import annotations

import contextlib
import io
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import checks, cli
from owllib.checks.base import NOT_BUILT, Context
from owllib.gitdata import Repository
from owllib.tests import owl_testing

CELL = "OWL/World/ZZ/Cells/LaborMinimumWage"


class Registry(unittest.TestCase):
    def test_every_check_runs_or_says_what_it_waits_for(self) -> None:
        for name, spec in checks.CHECKS.items():
            with self.subTest(check=name):
                self.assertEqual(spec.name, name)
                self.assertTrue(spec.summary)
                self.assertTrue(spec.run is not None or spec.waits_for)

    def test_the_checks_still_to_come_are_listed(self) -> None:
        for name in ("lint", "quote", "number", "conformance"):
            with self.subTest(check=name):
                self.assertIsNone(checks.CHECKS[name].run)


class CommandLine(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = owl_testing.init(Path(self.folder.name) / "laws")
        self.base = owl_testing.commit(
            self.root, {"OWL/World/ZZ/jurisdiction.toml": 'id = "ZZ"\n'}, "base"
        )
        owl_testing.git(self.root, "checkout", "--quiet", "-b", "work")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def owl(self, *arguments: str) -> tuple[int, str]:
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            status = cli.main(["--root", str(self.root), *arguments])
        return status, output.getvalue()

    def test_a_cell_passes_scope(self) -> None:
        owl_testing.commit(self.root, {f"{CELL}/cell.toml": "x\n"}, "cell")
        status, output = self.owl("check", "scope", "--kind", "cell")
        self.assertEqual(status, 0, output)
        self.assertIn("fits a cell pull request", output)

    def test_a_cell_that_strays_fails_scope(self) -> None:
        owl_testing.commit(self.root, {f"{CELL}/cell.toml": "x\n", "tools/owl": "x\n"}, "cell")
        status, output = self.owl("check", "scope", "--kind", "cell", "--base", "main")
        self.assertEqual(status, cli.FAILED)
        self.assertIn("outside any cell's folder: tools/owl", output)

    def test_a_check_not_built_yet_does_not_fail(self) -> None:
        status, output = self.owl("check", "quote")
        self.assertEqual(status, 0)
        self.assertIn("not built  quote: waits for", output)

    def test_only_the_hash_check_takes_paths(self) -> None:
        status, output = self.owl("check", "scope", "ZZ/wage-act/3@2026-01-01.en.md")
        self.assertEqual(status, cli.FAILED)
        self.assertIn("only the hash check", output)

    def test_a_base_that_does_not_exist(self) -> None:
        status, output = self.owl("check", "--base", "nowhere")
        self.assertEqual(status, cli.FAILED)
        self.assertIn("names no commit", output)

    def test_a_check_that_cannot_read_its_input_fails(self) -> None:
        head = owl_testing.commit(self.root, {f"{CELL}/cell.toml": "x\n"}, "cell")
        context = Context(self.root, Repository(self.root), self.base, head, snapshots=["x"])
        outcome = checks.run(context, ["scope"])[0]
        self.assertTrue(outcome.passed)
        self.assertEqual(checks.run(context, ["lint"])[0].status, NOT_BUILT)


if __name__ == "__main__":
    unittest.main()
