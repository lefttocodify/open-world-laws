"""Tests for the CI checks: finding test folders, building, and replaying commits."""

from __future__ import annotations

import contextlib
import io
import subprocess
import sys
import tempfile
import unittest
from collections.abc import Callable, Sequence
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import checks

AUDIT_LAKEFILE = 'name = "X"\n\n[[lean_exe]]\nname = "owl-audit"\nroot = "OWL.Audit.Main"\n'


class Recorder:
    """A runner that records each command and fails the ones it is told to."""

    def __init__(self, failing: Sequence[str] = ()) -> None:
        self.commands: list[tuple[str, ...]] = []
        self.failing = tuple(failing)

    def __call__(self, command: Sequence[str], cwd: Path) -> int:
        self.commands.append(tuple(command))
        return 1 if any(word in command for word in self.failing) else 0


def write(path: Path, text: str = "") -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def quietly[**P, R](function: Callable[P, R], *arguments: P.args, **keywords: P.kwargs) -> R:
    with contextlib.redirect_stdout(io.StringIO()):
        return function(*arguments, **keywords)


class TestFolders(unittest.TestCase):
    def test_only_tests_folders_with_test_files_under_tools(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "tools/lint/tests/test_a.py")
            write(root / "tools/ci/tests/test_b.py")
            write(root / "tools/empty/tests/helper.py")
            write(root / "other/tests/test_c.py")
            found = [path.relative_to(root).as_posix() for path in checks.test_folders(root)]
        self.assertEqual(found, ["tools/ci/tests", "tools/lint/tests"])

    def test_failed_folders_are_reported(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "tools/lint/tests/test_a.py")
            write(root / "tools/ci/tests/test_b.py")
            runner = Recorder(failing=["tools/lint/tests"])
            failed = quietly(checks.run_tests, root, runner)
        self.assertEqual(failed, ["tools/lint/tests"])
        self.assertEqual(len(runner.commands), 2)
        self.assertEqual(runner.commands[0][1:5], ("-m", "unittest", "discover", "-s"))


class Build(unittest.TestCase):
    def test_lake_package(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            self.assertFalse(checks.has_lake_package(root))
            write(root / "lakefile.toml", 'name = "X"\n')
            self.assertTrue(checks.has_lake_package(root))

    def test_build_on_this_machine(self) -> None:
        self.assertEqual(checks.build_command(Path(), None), ("lake", "build", "--wfail"))

    def test_build_in_an_image_has_no_network(self) -> None:
        command = checks.build_command(Path("/repo"), "owl-build")
        self.assertEqual(command[:2], ("docker", "run"))
        self.assertIn("--network", command)
        self.assertEqual(command[command.index("--network") + 1], "none")
        self.assertEqual(command[-4:], ("owl-build", "lake", "build", "--wfail"))

    def test_audit_on_this_machine(self) -> None:
        command = checks.build_command(Path(), None, checks.AXIOM_AUDIT)
        self.assertEqual(command, ("lake", "exe", "owl-audit", "axioms"))

    def test_audit_in_an_image_has_no_network(self) -> None:
        command = checks.build_command(Path("/repo"), "owl-build", checks.AXIOM_AUDIT)
        self.assertEqual(command[command.index("--network") + 1], "none")
        self.assertEqual(command[-5:], ("owl-build", "lake", "exe", "owl-audit", "axioms"))

    def test_audit_is_declared_in_the_lakefile(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            self.assertFalse(checks.has_audit(root))
            write(root / "lakefile.lean", "-- a Lean configuration is not read\n")
            self.assertFalse(checks.has_audit(root))
            write(root / "lakefile.toml", 'name = "X"\n')
            self.assertFalse(checks.has_audit(root))
            write(root / "lakefile.toml", 'name = "X"\n[[lean_exe]]\nname = "other"\nroot = "M"\n')
            self.assertFalse(checks.has_audit(root))
            write(root / "lakefile.toml", "name = [\n")
            self.assertFalse(checks.has_audit(root))
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            self.assertTrue(checks.has_audit(root))


class CheckTree(unittest.TestCase):
    def test_no_lake_package_means_no_build(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            runner = Recorder()
            failed = quietly(checks.check_tree, Path(folder), None, runner)
        self.assertEqual(failed, [])
        self.assertEqual(runner.commands, [checks.LINT])

    def test_each_failure_is_named(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", 'name = "X"\n')
            write(root / "tools/lint/tests/test_a.py")
            runner = Recorder(failing=["pre-commit", "unittest", "lake"])
            failed = quietly(checks.check_tree, root, None, runner)
        self.assertEqual(failed, ["lint", "unit tests in tools/lint/tests", "build"])

    def test_the_audit_runs_after_the_build(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            runner = Recorder()
            failed = quietly(checks.check_tree, root, None, runner)
        self.assertEqual(failed, [])
        self.assertEqual(runner.commands, [checks.LINT, checks.LAKE_BUILD, checks.AXIOM_AUDIT])

    def test_a_failed_audit_is_named(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            failed = quietly(checks.check_tree, root, None, Recorder(failing=["owl-audit"]))
        self.assertEqual(failed, ["axiom audit"])

    def test_no_audit_after_a_failed_build(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            runner = Recorder(failing=["build"])
            failed = quietly(checks.check_tree, root, None, runner)
        self.assertEqual(failed, ["build"])
        self.assertNotIn(checks.AXIOM_AUDIT, runner.commands)

    def test_no_audit_where_the_package_does_not_declare_it(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", 'name = "X"\n')
            runner = Recorder()
            quietly(checks.check_tree, root, None, runner)
        self.assertEqual(runner.commands, [checks.LINT, checks.LAKE_BUILD])


class Replay(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = Path(self.folder.name)
        self.git("init", "--quiet", "--initial-branch=main")
        self.git("config", "user.name", "Ada Example")
        self.git("config", "user.email", "ada@example.org")
        self.git("config", "commit.gpgsign", "false")
        self.commits = [self.commit(f"file{index}") for index in range(3)]

    def tearDown(self) -> None:
        self.folder.cleanup()

    def git(self, *arguments: str) -> str:
        return subprocess.run(
            ["git", *arguments], cwd=self.root, check=True, capture_output=True, text=True
        ).stdout

    def commit(self, name: str) -> str:
        write(self.root / name, name)
        self.git("add", name)
        self.git("commit", "--quiet", "--message", f"chore: add {name}")
        return self.git("rev-parse", "HEAD").strip()

    def test_every_commit_is_checked_in_its_own_tree(self) -> None:
        seen: list[set[str]] = []

        def runner(command: Sequence[str], cwd: Path) -> int:
            if command == checks.LINT:
                seen.append({path.name for path in cwd.iterdir() if path.name != ".git"})
            return 0

        revisions = f"{self.commits[0]}..{self.commits[2]}"
        failures = quietly(checks.replay, self.root, revisions, None, runner)
        self.assertEqual(failures, 0)
        self.assertEqual(seen, [{"file0", "file1"}, {"file0", "file1", "file2"}])
        self.assertNotIn("replay-", self.git("worktree", "list"))

    def test_failures_are_counted(self) -> None:
        revisions = f"{self.commits[0]}..{self.commits[2]}"
        failures = quietly(checks.replay, self.root, revisions, None, Recorder(["pre-commit"]))
        self.assertEqual(failures, 2)

    def test_long_ranges_are_skipped_with_a_notice(self) -> None:
        for index in range(checks.REPLAY_LIMIT):
            self.commit(f"more{index}")
        output = io.StringIO()
        runner = Recorder()
        with contextlib.redirect_stdout(output):
            failures = checks.replay(self.root, f"{self.commits[0]}..HEAD", None, runner)
        self.assertEqual(failures, 0)
        self.assertEqual(runner.commands, [])
        self.assertIn("Replay skipped", output.getvalue())


if __name__ == "__main__":
    unittest.main()
