"""owllib's git commands, and those of its tests, reach only the repository they name.

A git hook, and a command that `git rebase --exec` runs, inherit GIT_DIR,
GIT_WORK_TREE and GIT_INDEX_FILE, which name the repository being worked on, and a
git command run under them acts on that repository wherever it runs. These tests
point the three at a sentinel repository with a linked worktree, run the git helpers
of owllib and of its tests in scratch folders, and check that no file of the
sentinel's git folder changed.
"""

from __future__ import annotations

import os
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import gitdata, ledger, mirror
from owllib.tests import owl_testing


class Isolation(unittest.TestCase):
    def setUp(self) -> None:
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.scratch = Path(folder.name) / "scratch"
        self.sentinel = owl_testing.Sentinel(Path(folder.name) / "sentinel")
        self.before = self.sentinel.files()
        variables = mock.patch.dict(os.environ, self.sentinel.variables())
        variables.start()
        self.addCleanup(variables.stop)

    def assert_sentinel_unchanged(self) -> None:
        after = self.sentinel.files()
        changed = sorted(
            name
            for name in self.before.keys() | after.keys()
            if self.before.get(name) != after.get(name)
        )
        self.assertEqual(changed, [], "a git command reached the sentinel repository")

    def test_the_test_repositories_are_their_own(self) -> None:
        root = owl_testing.init(self.scratch / "repository")
        made = owl_testing.commit(root, {"file.txt": "text"}, "test: add a file")
        owl_testing.git(root, "config", "user.name", "Ada Example")
        self.assertEqual(owl_testing.git(root, "config", "user.name").strip(), "Ada Example")
        self.assertEqual(gitdata.Repository(root).resolve("HEAD"), made)
        self.assertEqual(ledger.tip(root, "main"), made)
        self.assert_sentinel_unchanged()

    def test_the_mirror_fetches_into_its_own_cache(self) -> None:
        remote = owl_testing.init(self.scratch / "remote")
        made = owl_testing.commit(remote, {"manifest.json": "{}"}, "test: add a manifest")
        cache = mirror.cache_repository(self.scratch / "cache", "example/texts")
        mirror.fetch(cache, remote.as_uri(), made)
        self.assertTrue(mirror.has_commit(cache, made))
        self.assert_sentinel_unchanged()

    def test_the_mirror_reads_mains_history_and_files_in_its_own_cache(self) -> None:
        remote = owl_testing.init(self.scratch / "remote")
        first = owl_testing.commit(remote, {"manifest.json": "{}"}, "test: add a manifest")
        second = owl_testing.commit(remote, {"notes.txt": "text"}, "test: add a file")
        history = mirror.history_repository(self.scratch / "cache", "example/texts")
        elsewhere = self.scratch / "objects"
        elsewhere.mkdir()
        with mock.patch.dict(os.environ, {"GIT_OBJECT_DIRECTORY": str(elsewhere)}):
            self.assertEqual(mirror.fetch_main(history, remote.as_uri()), second)
            self.assertTrue(mirror.on_main(history, first))
            self.assertFalse(mirror.is_ancestor(history, second, first))
            source = mirror.GitSource(history, second)
            source.read_ahead(["manifest.json", "notes.txt"])
            self.assertEqual(source.read("notes.txt"), b"text")
        self.assertEqual(list(elsewhere.iterdir()), [])
        self.assert_sentinel_unchanged()


if __name__ == "__main__":
    unittest.main()
