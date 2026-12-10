"""Tests for the sign-off check."""

from __future__ import annotations

import importlib.util
import re
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib.checks import signoff
from owllib.checks.base import Context
from owllib.gitdata import Repository
from owllib.tests import owl_testing

SIGNED = f"feat: a change\n\nSigned-off-by: {owl_testing.AUTHOR} <{owl_testing.AUTHOR_EMAIL}>\n"


def kit_sign_off() -> re.Pattern[str]:
    """Load the commit-message lint of the style kit, to compare its rule with ours."""
    path = owl_testing.TOOLS / "lint" / "commit_msg.py"
    spec = importlib.util.spec_from_file_location("kit_commit_msg", path)
    assert spec is not None and spec.loader is not None
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    pattern = module.SIGN_OFF
    assert isinstance(pattern, re.Pattern)
    return pattern


class SignOff(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = owl_testing.init(Path(self.folder.name) / "laws")
        self.base = owl_testing.commit(self.root, {"README.md": "x\n"}, "base")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def check(self, head: str) -> list[str]:
        context = Context(self.root, Repository(self.root), self.base, head)
        return list(signoff.check(context).problems)

    def test_signed_off_by_the_author(self) -> None:
        head = owl_testing.commit(self.root, {"a": "a\n"}, SIGNED)
        self.assertEqual(self.check(head), [])

    def test_no_sign_off(self) -> None:
        head = owl_testing.commit(self.root, {"a": "a\n"}, "feat: a change\n")
        self.assertIn("no Signed-off-by line", self.check(head)[0])

    def test_signed_off_by_someone_else(self) -> None:
        message = "feat: x\n\nSigned-off-by: Someone Else <else@example.org>\n"
        head = owl_testing.commit(self.root, {"a": "a\n"}, message)
        self.assertIn("the author signs off", self.check(head)[0])

    def test_a_sign_off_that_is_not_well_formed(self) -> None:
        message = f"feat: x\n\nSigned-off-by: {owl_testing.AUTHOR_EMAIL}\n"
        head = owl_testing.commit(self.root, {"a": "a\n"}, message)
        self.assertIn("no Signed-off-by line", self.check(head)[0])

    def test_one_bad_commit_among_good_ones(self) -> None:
        owl_testing.commit(self.root, {"a": "a\n"}, SIGNED)
        bad = owl_testing.commit(self.root, {"b": "b\n"}, "fix: unsigned\n")
        owl_testing.commit(self.root, {"c": "c\n"}, SIGNED)
        head = owl_testing.git(self.root, "rev-parse", "HEAD").strip()
        problems = self.check(head)
        self.assertEqual(len(problems), 1)
        self.assertTrue(problems[0].startswith(bad[:12]))

    def test_a_merge_commit(self) -> None:
        owl_testing.git(self.root, "checkout", "--quiet", "-b", "side")
        owl_testing.commit(self.root, {"side": "s\n"}, SIGNED)
        owl_testing.git(self.root, "checkout", "--quiet", "main")
        owl_testing.commit(self.root, {"main": "m\n"}, SIGNED)
        owl_testing.git(self.root, "merge", "--quiet", "--no-ff", "-m", SIGNED, "side")
        head = owl_testing.git(self.root, "rev-parse", "HEAD").strip()
        self.assertTrue(any("merge commit" in problem for problem in self.check(head)))

    def test_the_rule_is_the_commit_lints(self) -> None:
        kit = kit_sign_off()
        lines = [
            "Signed-off-by: Ana <ana@example.org>",
            "Signed-off-by: Ana Ruiz <123+ana@users.noreply.github.com>",
            "Signed-off-by: Ana <ana at example.org>",
            "Signed-off-by: <ana@example.org>",
            "Signed-off-by:Ana <ana@example.org>",
            "signed-off-by: Ana <ana@example.org>",
            "Signed-off-by: Ana <ana@example.org> ",
        ]
        for line in lines:
            with self.subTest(line=line):
                self.assertEqual(
                    signoff.SIGN_OFF_RE.match(line) is not None,
                    kit.match(line) is not None,
                )


if __name__ == "__main__":
    unittest.main()
