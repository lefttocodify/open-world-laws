"""checks.py's git commands, and those of its tests, reach only the repository they name.

A git hook, and a command that `git rebase --exec` runs, inherit GIT_DIR,
GIT_WORK_TREE and GIT_INDEX_FILE, which name the repository being worked on, and a
git command run under them acts on that repository wherever it runs: `git init` in
a scratch folder turns it bare. These tests point the three at a sentinel
repository with a linked worktree, as the clone that workspaces share has, run the
git helpers of checks.py and of its tests, and check that no file of the sentinel's
git folder changed. tools/owllib/tests/test_owl_isolation.py does the same for
owllib and its tests.
"""

from __future__ import annotations

import contextlib
import io
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import checks
import test_checks
from owllib import gitdata


def git(*arguments: str) -> str:
    """Run git with no inherited GIT_ variable, to make and read the sentinel."""
    return subprocess.run(
        ["git", *arguments],
        check=True,
        capture_output=True,
        text=True,
        env=gitdata.clean_environment(),
    ).stdout


class Sentinel:
    """A repository with a linked worktree, which no test may change."""

    def __init__(self, folder: Path) -> None:
        self.main = folder / "main"
        self.tree = folder / "tree"
        git("init", "--quiet", str(self.main))
        for key, value in (
            ("maintenance.auto", "false"),
            ("gc.auto", "0"),
            ("user.name", "Sentinel"),
            ("user.email", "sentinel@example.org"),
            ("commit.gpgsign", "false"),
        ):
            git("-C", str(self.main), "config", key, value)
        git("-C", str(self.main), "commit", "--quiet", "--allow-empty", "--message", "sentinel")
        git("-C", str(self.main), "worktree", "add", "--quiet", "--detach", str(self.tree))
        self.git_dir = Path(git("-C", str(self.tree), "rev-parse", "--absolute-git-dir").strip())

    def variables(self) -> dict[str, str]:
        """Return what a git hook in the sentinel's worktree inherits."""
        return {
            "GIT_DIR": str(self.git_dir),
            "GIT_WORK_TREE": str(self.tree),
            "GIT_INDEX_FILE": str(self.git_dir / "index"),
        }

    def files(self) -> dict[str, bytes]:
        """Return every file of the sentinel's git folder, with its contents."""
        folder = self.main / ".git"
        return {
            path.relative_to(folder).as_posix(): path.read_bytes()
            for path in sorted(folder.rglob("*"))
            if path.is_file()
        }


class Isolation(unittest.TestCase):
    def setUp(self) -> None:
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.scratch = Path(folder.name) / "scratch"
        self.scratch.mkdir()
        self.sentinel = Sentinel(Path(folder.name) / "sentinel")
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

    def test_the_replay_tests_make_their_own_repository(self) -> None:
        suite = unittest.defaultTestLoader.loadTestsFromTestCase(test_checks.Replay)
        result = unittest.TestResult()
        with contextlib.redirect_stdout(io.StringIO()):
            suite.run(result)
        self.assertEqual([*result.errors, *result.failures], [])
        self.assertEqual(result.testsRun, suite.countTestCases())
        self.assert_sentinel_unchanged()

    def test_checks_runs_git_on_the_folder_it_names(self) -> None:
        checks.git(self.scratch, "init", "--quiet", "--initial-branch=main", str(self.scratch))
        checks.git(self.scratch, "config", "user.name", "Ada Example")
        self.assertEqual(git("-C", str(self.scratch), "config", "user.name").strip(), "Ada Example")
        self.assert_sentinel_unchanged()

    def test_checks_runs_commands_with_no_git_variable(self) -> None:
        inherits = "import os, sys; sys.exit(any(name.startswith('GIT_') for name in os.environ))"
        with contextlib.redirect_stdout(io.StringIO()):
            self.assertEqual(checks.run([sys.executable, "-c", inherits], self.scratch), 0)


if __name__ == "__main__":
    unittest.main()
