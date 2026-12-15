"""Tests for reading commits as data."""

from __future__ import annotations

import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib.gitdata import EXECUTABLE, REGULAR, SYMLINK, GitError, Repository
from owllib.tests import owl_testing


class Commits(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = owl_testing.init(Path(self.folder.name) / "repo")
        self.base = owl_testing.commit(
            self.root, {"a.txt": "a\n", "b.txt": "b\n", "c.txt": "c\n"}, "base"
        )
        owl_testing.write(self.root, {"a.txt": "changed\n", "b.txt": None, "d.txt": "new\n"})
        (self.root / "c.txt").chmod(0o755)
        (self.root / "link").symlink_to("a.txt")
        self.head = owl_testing.commit(self.root, {}, "feat: change\n\nSigned-off-by: A <a@b.c>")
        self.repository = Repository(self.root)

    def tearDown(self) -> None:
        self.folder.cleanup()

    def test_blobs_are_read_in_one_batch(self) -> None:
        tree = self.repository.tree(self.head)
        names = {path: tree.entries[path].blob for path in ("a.txt", "c.txt", "d.txt")}
        found = self.repository.blobs([*names.values(), names["a.txt"]])
        self.assertEqual(
            {path: found[name] for path, name in names.items()},
            {"a.txt": b"changed\n", "c.txt": b"c\n", "d.txt": b"new\n"},
        )
        self.assertEqual(self.repository.blobs([]), {})
        with self.assertRaises(GitError):
            self.repository.blobs([self.head])

    def test_changes(self) -> None:
        changes = {change.path: change for change in self.repository.changes(self.base, self.head)}
        self.assertEqual(
            {path: change.status for path, change in changes.items()},
            {"a.txt": "M", "b.txt": "D", "c.txt": "M", "d.txt": "A", "link": "A"},
        )
        self.assertEqual(changes["c.txt"].new_mode, EXECUTABLE)
        self.assertEqual(changes["link"].new_mode, SYMLINK)
        self.assertEqual(changes["d.txt"].new_mode, REGULAR)

    def test_commits(self) -> None:
        commits = self.repository.commits(self.base, self.head)
        self.assertEqual([commit.sha for commit in commits], [self.head])
        commit = commits[0]
        self.assertEqual(commit.parents, (self.base,))
        self.assertEqual(
            (commit.author_name, commit.author_email),
            (owl_testing.AUTHOR, owl_testing.AUTHOR_EMAIL),
        )
        self.assertIn("Signed-off-by: A <a@b.c>", commit.message)

    def test_trees(self) -> None:
        tree = self.repository.tree(self.head)
        self.assertEqual(tree.read("a.txt"), b"changed\n")
        self.assertIsNone(tree.read("b.txt"))
        self.assertIsNone(tree.read("link"))
        self.assertTrue(tree.exists("link"))
        self.assertEqual(tree.files(), ["a.txt", "c.txt", "d.txt", "link"])

    def test_revisions(self) -> None:
        self.assertEqual(self.repository.resolve("HEAD"), self.head)
        self.assertEqual(self.repository.merge_base(self.base, self.head), self.base)
        for revision in ("--output=/tmp/x", "no-such-branch", ""):
            with self.subTest(revision=revision), self.assertRaises(GitError):
                self.repository.resolve(revision)

    def test_uncommitted(self) -> None:
        self.assertFalse(self.repository.uncommitted())
        (self.root / "e.txt").write_text("e\n")
        self.assertTrue(self.repository.uncommitted())


if __name__ == "__main__":
    unittest.main()
