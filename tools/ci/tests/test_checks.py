"""Tests for the CI checks: finding test folders, building, and replaying commits."""

from __future__ import annotations

import contextlib
import io
import json
import os
import sys
import tempfile
import unittest
from collections.abc import Callable, Sequence
from pathlib import Path
from typing import ClassVar
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import checks
from owllib import checks as owl_checks
from owllib import compiled, memory, pin
from owllib.checks.base import Context, Outcome
from owllib.tests import owl_cells, owl_testing, owl_texts

AUDIT_LAKEFILE = 'name = "X"\n\n[[lean_exe]]\nname = "owl-audit"\nroot = "OWL.Audit.Main"\n'
# The kernel replay as the replay of commits runs it, in its parts.
REPLAY = (*checks.KERNEL_CHECK, "--parts", str(memory.PROCESSES))
# A module of cases over the budget, and a budget that lists it.
HEAVY = "OWL/World/ZZ/Cells/A/Cases.lean"
BUDGET = f'budget = 5120\nmargin = 10\n\n[[over]]\nmodule = "{HEAVY}"\npeak = 9000\n'


class Recorder:
    """A runner that records each command and fails the ones it is told to.

    A build that passes writes the package's library folder, as Lake would.
    """

    def __init__(self, failing: Sequence[str] = ()) -> None:
        self.commands: list[tuple[str, ...]] = []
        self.failing = tuple(failing)

    def __call__(self, command: Sequence[str], cwd: Path) -> int:
        self.commands.append(tuple(command))
        if any(word in command for word in self.failing):
            return 1
        if tuple(command) == checks.LAKE_BUILD:
            (cwd / compiled.LIBRARY / "OWL").mkdir(parents=True, exist_ok=True)
        return 0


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

    def test_the_kernel_and_the_audit_run_after_the_build(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            runner = Recorder()
            failed = quietly(checks.check_tree, root, None, runner)
        self.assertEqual(failed, [])
        self.assertEqual(
            runner.commands,
            [
                checks.LINT,
                checks.LAKE_BUILD,
                REPLAY,
                checks.AXIOM_AUDIT,
                checks.CODE_AUDIT,
            ],
        )

    def test_a_failed_audit_is_named(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            failed = quietly(checks.check_tree, root, None, Recorder(failing=["axioms"]))
        self.assertEqual(failed, ["axiom audit"])

    def test_a_failed_code_audit_is_named(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            runner = Recorder(failing=["code"])
            failed = quietly(checks.check_tree, root, None, runner)
        self.assertEqual(failed, ["compiled-code audit"])
        self.assertEqual(runner.commands[-1], checks.CODE_AUDIT)

    def test_no_audit_after_a_failed_build(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            runner = Recorder(failing=["build"])
            failed = quietly(checks.check_tree, root, None, runner)
        self.assertEqual(failed, ["build"])
        self.assertNotIn(checks.AXIOM_AUDIT, runner.commands)

    def test_the_lean_lint_runs_before_the_build(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            write(root / checks.LINT_SOURCE, "-- the lint\n")
            runner = Recorder()
            failed = quietly(checks.check_tree, root, None, runner)
        self.assertEqual(failed, [])
        self.assertEqual(
            runner.commands,
            [
                checks.LINT,
                checks.LEAN_LINT,
                checks.LAKE_BUILD,
                REPLAY,
                checks.AXIOM_AUDIT,
                checks.CODE_AUDIT,
            ],
        )

    def test_nothing_the_lean_lint_rejected_is_built(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            write(root / checks.LINT_SOURCE, "-- the lint\n")
            runner = Recorder(failing=["lint"])
            failed = quietly(checks.check_tree, root, None, runner)
        self.assertEqual(failed, ["Lean lint"])
        self.assertEqual(runner.commands, [checks.LINT, checks.LEAN_LINT])

    def test_the_lean_lint_in_an_image_has_no_network(self) -> None:
        command = checks.build_command(Path("/repo"), "owl-build", checks.LEAN_LINT)
        self.assertEqual(command[:5], ("docker", "run", "--rm", "--network", "none"))
        self.assertEqual(command[-5:], ("owl-build", "lake", "exe", "owl-audit", "lint"))

    def test_the_kernel_replays_the_compiled_modules_before_the_audit(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            write(root / "OWL/Core.lean", "-- Core\n")
            write(root / "OWL/World/ZZ/Cells/A/Encoding.lean", "-- a cell\n")
            write(root / "OWL/Audit/Main.lean", "-- the audit\n")
            runner = Recorder()
            failed = quietly(checks.check_tree, root, None, runner)
        self.assertEqual(failed, [])
        self.assertEqual(
            runner.commands,
            [
                checks.LINT,
                checks.LAKE_BUILD,
                REPLAY,
                checks.AXIOM_AUDIT,
                checks.CODE_AUDIT,
            ],
        )

    def test_no_audit_after_the_kernel_rejects_a_declaration(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            write(root / "OWL/Core.lean", "-- Core\n")
            runner = Recorder(failing=["kernel"])
            failed = quietly(checks.check_tree, root, None, runner)
        self.assertEqual(failed, ["kernel check"])
        self.assertNotIn(checks.AXIOM_AUDIT, runner.commands)
        self.assertNotIn(checks.CODE_AUDIT, runner.commands)

    def test_a_library_folder_with_more_than_the_package_stops_the_replay(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            write(root / compiled.LIBRARY / "Init/Prelude.olean", "named like Lean's own\n")
            runner = Recorder()
            output = io.StringIO()
            with contextlib.redirect_stdout(output):
                failed = checks.check_tree(root, None, runner)
        self.assertEqual(failed, ["library folder"])
        self.assertEqual(runner.commands, [checks.LINT, checks.LAKE_BUILD])
        self.assertIn(f"::error::{compiled.LIBRARY}/Init: not the package's OWL", output.getvalue())

    def test_the_kernel_check_in_an_image_has_no_network(self) -> None:
        command = checks.build_command(Path("/repo"), "owl-build", checks.KERNEL_CHECK)
        self.assertEqual(command[:5], ("docker", "run", "--rm", "--network", "none"))
        self.assertEqual(command[-5:], ("owl-build", "lake", "exe", "owl-audit", "kernel"))

    def test_a_build_in_an_image_runs_two_lean_processes_at_once(self) -> None:
        command = checks.build_command(Path("/repo"), "owl-build")
        user = command.index("--user")
        self.assertEqual(command[user + 2 : user + 4], ("--env", "LEAN_NUM_THREADS=2"))
        self.assertEqual(command[-4:], ("owl-build", "lake", "build", "--wfail"))

    def test_each_module_over_the_commits_budget_builds_first_and_replays_alone(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            write(root / memory.FILE, BUDGET)
            runner = Recorder()
            failed = quietly(checks.check_tree, root, None, runner)
        self.assertEqual(failed, [])
        self.assertEqual(
            runner.commands,
            [
                checks.LINT,
                (*checks.LAKE_BUILD, HEAVY),
                checks.LAKE_BUILD,
                (*REPLAY, "--alone", HEAVY),
                checks.AXIOM_AUDIT,
                checks.CODE_AUDIT,
            ],
        )

    def test_a_module_over_the_budget_fails_the_commit_before_the_audit(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            write(root / memory.FILE, BUDGET)
            proc = owl_testing.fake_proc(root / "proc", {"OWL/World/ZZ/Cells/B/Cases.lean": 6000})
            runner = Recorder()
            output = io.StringIO()
            with (
                mock.patch.object(checks, "SAMPLER", lambda: memory.Sampler(proc)),
                contextlib.redirect_stdout(output),
            ):
                failed = checks.check_tree(root, None, runner)
        self.assertEqual(failed, ["memory budget"])
        self.assertEqual(runner.commands[-1], checks.LAKE_BUILD)
        self.assertIn("  5.86 GiB  OWL/World/ZZ/Cells/B/Cases.lean", output.getvalue())
        self.assertIn(
            "::error::OWL/World/ZZ/Cells/B/Cases.lean took 5.86 GiB at its peak, more than the "
            "budget of 5.00 GiB",
            output.getvalue(),
        )

    def test_a_module_above_the_warning_warns_and_the_commit_passes(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", 'name = "X"\n')
            write(root / memory.FILE, "budget = 5120\nwarning = 2560\nmargin = 10\n")
            proc = owl_testing.fake_proc(root / "proc", {HEAVY: 4000})
            output = io.StringIO()
            with (
                mock.patch.object(checks, "SAMPLER", lambda: memory.Sampler(proc)),
                contextlib.redirect_stdout(output),
            ):
                failed = checks.check_tree(root, None, Recorder())
        self.assertEqual(failed, [])
        self.assertIn(f"::warning::{HEAVY} took 3.91 GiB at its peak.", output.getvalue())

    def test_a_listed_module_within_the_budget_fails_the_commit_that_keeps_it(self) -> None:
        # The replay reads each commit's own list, so the commit itself must take it off.
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            write(root / memory.FILE, BUDGET)
            proc = owl_testing.fake_proc(root / "proc", {HEAVY: 900})
            output = io.StringIO()
            with (
                mock.patch.object(checks, "SAMPLER", lambda: memory.Sampler(proc)),
                contextlib.redirect_stdout(output),
            ):
                failed = checks.check_tree(root, None, Recorder())
        self.assertEqual(failed, ["memory budget"])
        self.assertIn(
            f"::error::{HEAVY} took 0.88 GiB at its peak, within the budget of 5.00 GiB: take it "
            "off the list in tools/ci/memory.toml",
            output.getvalue(),
        )

    def test_a_budget_that_cannot_be_read_fails_the_commit_unbuilt(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            write(root / memory.FILE, "budget = 0\nmargin = 10\n")
            runner = Recorder()
            failed = quietly(checks.check_tree, root, None, runner)
        self.assertEqual(failed, ["memory budget"])
        self.assertEqual(runner.commands, [checks.LINT])

    def test_a_commit_without_a_budget_builds_with_none_and_says_so(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            write(root / "lakefile.toml", AUDIT_LAKEFILE)
            output = io.StringIO()
            with contextlib.redirect_stdout(output):
                failed = checks.check_tree(root, None, Recorder())
        self.assertEqual(failed, [])
        self.assertIn("::notice::No tools/ci/memory.toml at this commit", output.getvalue())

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
        self.git("init", "--quiet", "--initial-branch=main", str(self.root))
        self.git("config", "user.name", "Ada Example")
        self.git("config", "user.email", "ada@example.org")
        self.git("config", "commit.gpgsign", "false")
        self.commits = [self.commit(f"file{index}") for index in range(3)]

    def tearDown(self) -> None:
        self.folder.cleanup()

    def git(self, *arguments: str) -> str:
        return checks.git(self.root, *arguments)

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


CELL = "OWL/World/ZZ/Cells/LaborMinimumWage"
NOTES = """# Zedland's minimum wage: reading notes

## Classes

- An apprentice: `apprentice`.
- A worker in agriculture: `agriculture`.
"""
"""Notes whose section "Classes" names both exceptions of the lint report's cell."""


class PlannedReplay(unittest.TestCase):
    """Each commit is built as its plan says, from where the range left its base."""

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = Path(self.folder.name) / "repo"
        self.root.mkdir()
        self.git("init", "--quiet", "--initial-branch=main", str(self.root))
        self.git("config", "user.name", "Ada Example")
        self.git("config", "user.email", "ada@example.org")
        self.git("config", "commit.gpgsign", "false")
        self.base = self.commit(
            {
                "lakefile.toml": AUDIT_LAKEFILE,
                checks.LINT_SOURCE: "-- the lint\n",
                checks.IMPORTS_SOURCE: "-- the imports\n",
                "OWL/Core.lean": "-- Core\n",
                f"{CELL}/Encoding.lean": "import OWL.Core\n",
                f"{CELL}/Cases.lean": f"import {CELL.replace('/', '.')}.Encoding\n",
                "OWL/World/ZZ/Cells/Other/Encoding.lean": "import OWL.Core\n",
            }
        )
        self.imports = {
            "OWL/Core.lean": [],
            f"{CELL}/Encoding.lean": ["OWL/Core.lean"],
            f"{CELL}/Cases.lean": [f"{CELL}/Encoding.lean"],
            "OWL/World/ZZ/Cells/Other/Encoding.lean": ["OWL/Core.lean"],
            checks.LINT_SOURCE: [],
            checks.IMPORTS_SOURCE: [],
        }
        self.commands: list[tuple[str, ...]] = []
        self.plan_folder: Path | None = None
        self.summary = Path(self.folder.name) / "summary"

    def tearDown(self) -> None:
        self.folder.cleanup()

    def git(self, *arguments: str) -> str:
        return checks.git(self.root, *arguments)

    def commit(self, files: dict[str, str]) -> str:
        for name, text in files.items():
            write(self.root / name, text)
        self.git("add", "--all")
        self.git("commit", "--quiet", "--message", "chore: change")
        return self.git("rev-parse", "HEAD").strip()

    def runner(self, command: Sequence[str], cwd: Path) -> int:
        """Stand in for the tools: the audit reads the imports, the build compiles the plan."""
        self.commands.append(tuple(command))
        if tuple(command[:4]) == checks.IMPORTS:
            out = Path(command[command.index("--out") + 1])
            self.plan_folder = out.parent
            out.write_text(json.dumps({"schema": "imports/1", "files": self.imports}))
        elif tuple(command[:3]) == checks.LAKE_BUILD:
            listed = (self.plan_folder or cwd) / "modules.txt"
            modules = listed.read_text().split() if listed.exists() else ["OWL/Core.lean"]
            for module in modules:
                write(cwd / compiled.compiled_file(module), "compiled")
        return 0

    def check(self) -> list[str]:
        with mock.patch.dict(os.environ, {"GITHUB_STEP_SUMMARY": str(self.summary)}):
            return quietly(checks.check_tree, self.root, None, self.runner, self.base)

    def test_a_cell_edited_builds_that_cell_and_reads_the_plans_list(self) -> None:
        self.commit({f"{CELL}/Encoding.lean": "import OWL.Core\n-- changed\n"})
        self.assertEqual(self.check(), [])
        assert self.plan_folder is not None
        listed = f"{self.plan_folder}/modules.txt"
        self.assertEqual(
            self.commands[2:],
            [
                (*checks.IMPORTS, "--root", ".", "--out", f"{self.plan_folder}/imports.json"),
                (
                    *checks.LAKE_BUILD,
                    "Core",
                    "Topics",
                    f"{CELL}/Cases.lean",
                    f"{CELL}/Encoding.lean",
                ),
                (*REPLAY, "--modules", listed),
                (*checks.AXIOM_AUDIT, "--modules", listed),
                (*checks.CODE_AUDIT, "--modules", listed),
            ],
        )
        self.assertIn("2 modules affected, 1 of them changed", self.summary.read_text())

    def test_a_compiled_module_outside_the_plan_fails_the_commit(self) -> None:
        self.commit({f"{CELL}/Encoding.lean": "import OWL.Core\n-- changed\n"})
        stray = "OWL/World/ZZ/Cells/Other/Encoding.lean"
        write(self.root / compiled.compiled_file(stray), "compiled before")
        self.assertEqual(self.check(), ["library folder"])
        self.assertNotIn(checks.KERNEL_CHECK, [command[:4] for command in self.commands])

    def test_a_change_to_the_tooling_builds_the_whole_package(self) -> None:
        self.commit({"lakefile.toml": AUDIT_LAKEFILE + "\n"})
        self.assertEqual(self.check(), [])
        self.assertEqual(
            self.commands[2:],
            [checks.LAKE_BUILD, REPLAY, checks.AXIOM_AUDIT, checks.CODE_AUDIT],
        )
        self.assertIn("lakefile.toml: Lake's configuration", self.summary.read_text())

    def test_a_commit_whose_audit_cannot_read_imports_builds_the_whole_package(self) -> None:
        self.git("rm", "--quiet", checks.IMPORTS_SOURCE)
        self.git("commit", "--quiet", "--message", "chore: an older audit")
        self.assertEqual(self.check(), [])
        self.assertIn(checks.LAKE_BUILD, self.commands)
        self.assertIn("cannot read the imports", self.summary.read_text())

    def test_the_range_is_planned_from_where_it_left_its_base(self) -> None:
        head = self.commit({f"{CELL}/Encoding.lean": "-- changed\n"})
        self.git("checkout", "--quiet", "-b", "later", self.base)
        later = self.commit({"OWL/Core.lean": "-- Core, changed on main\n"})
        self.assertEqual(checks.range_base(self.root, f"{later}..{head}"), self.base)
        self.assertIsNone(checks.range_base(self.root, head))
        self.assertIsNone(checks.range_base(self.root, f"{later}..."))


if __name__ == "__main__":
    unittest.main()


class Pull(unittest.TestCase):
    """The check stage: owl check on the pull request of the event, for its kind."""

    def setUp(self) -> None:
        sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
        from owllib.tests import owl_testing  # noqa: PLC0415  (owllib is not on the path above)

        self.testing = owl_testing
        self.folder = tempfile.TemporaryDirectory()
        self.root = owl_testing.init(Path(self.folder.name) / "laws")
        schemas = owl_testing.TOOLS / "schemas"
        self.base = owl_testing.commit(
            self.root,
            {
                "tools/schemas/cell-toml.schema.json": (
                    schemas / "cell-toml.schema.json"
                ).read_bytes(),
                "tools/schemas/jurisdiction.schema.json": (
                    schemas / "jurisdiction.schema.json"
                ).read_bytes(),
                "OWL/Topics/Labor/MinimumWage/V1.lean": "-- a topic\n",
                **owl_testing.FIXTURE_REGISTRY,
                "texts-pin.toml": (
                    'schema = "texts-pin/1"\nrepo = "lefttocodify/open-world-texts"\n'
                    f'commit = "{owl_testing.FIXTURE_COMMIT}"\n'
                    f'manifest_sha256 = "{owl_testing.FIXTURE_MANIFEST_SHA256}"\n'
                    'pinned_at = "2026-12-10T04:18:58Z"\n'
                ),
            },
            "chore: start",
        )
        self.cell = (schemas / "examples" / "cell-toml.toml").read_text(encoding="utf-8")
        self.event = Path(self.folder.name) / "event.json"

    def tearDown(self) -> None:
        self.folder.cleanup()

    def check(self, files: dict[str, str], body: str = "# Cell\n") -> tuple[int, str]:
        signed = f"\n\nSigned-off-by: {self.testing.AUTHOR} <{self.testing.AUTHOR_EMAIL}>"
        head = self.testing.commit(self.root, files, "feat: a change" + signed)
        pull = {"body": body, "base": {"sha": self.base}, "head": {"sha": head}}
        self.event.write_text(json.dumps({"pull_request": pull}), encoding="utf-8")
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            status = checks.check_pull(
                self.root,
                {"GITHUB_EVENT_PATH": str(self.event)},
                Path(self.folder.name) / "cache",
                self.testing.FIXTURE,
                self.testing.LINT_PASSED,
            )
        return status, output.getvalue()

    def test_a_cell_is_checked_as_a_cell(self) -> None:
        status, output = self.check({f"{CELL}/cell.toml": self.cell, f"{CELL}/NOTES.md": NOTES})
        self.assertEqual(status, 0, output)
        self.assertIn("Kind: cell", output)
        self.assertIn("fits a cell pull request", output)

    def test_a_cell_that_strays_fails(self) -> None:
        status, output = self.check(
            {"OWL/World/ZZ/Cells/LaborMinimumWage/cell.toml": self.cell, "tools/owl": "x\n"}
        )
        self.assertEqual(status, 1)
        self.assertIn("outside any cell's folder: tools/owl", output)

    def test_no_kind_declared_is_maintenance(self) -> None:
        status, output = self.check({"tools/owl": "x\n"}, body="Fixes the tools.")
        self.assertEqual(status, 0, output)
        self.assertIn("Kind: maintenance, since the description declares none", output)

    def test_an_event_without_a_pull_request_fails(self) -> None:
        self.event.write_text(json.dumps({"issue": {}}), encoding="utf-8")
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            status = checks.check_pull(
                self.root, {"GITHUB_EVENT_PATH": str(self.event)}, Path(self.folder.name)
            )
        self.assertEqual(status, 1)
        self.assertIn("names no pull request", output.getvalue())


class PinMove(unittest.TestCase):
    """A commit that moves the pin: the checks that read the mirror run at its pin.

    The project holds Zedland, the example cell and a review of it, and pins the first
    commit of a mirror's history; a commit moves the pin along it. The mirror is
    fetched from that history, as OWL_TEXTS_URL names it. The tools stand in for Lean.
    """

    mirrors: ClassVar[tempfile.TemporaryDirectory[str]]
    remote: ClassVar[owl_texts.MirrorRepository]
    pins: ClassVar[dict[str, pin.Pin]]

    @classmethod
    def setUpClass(cls) -> None:
        cls.mirrors = tempfile.TemporaryDirectory()
        made = owl_texts.history(Path(cls.mirrors.name))
        cls.remote, cls.pins = made.remote, made.pins

    @classmethod
    def tearDownClass(cls) -> None:
        cls.mirrors.cleanup()

    def setUp(self) -> None:
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.place = Path(folder.name)
        self.cache = self.place / "cache"
        self.root = owl_testing.init(self.place / "laws")
        schemas = owl_testing.TOOLS / "schemas"
        files: dict[str, str | bytes | None] = {
            f"tools/schemas/{path.name}": path.read_bytes() for path in schemas.glob("*.json")
        }
        record = (schemas / "examples" / "review.toml").read_text(encoding="utf-8")
        harbour = (schemas / "examples" / "jurisdiction-harbour.toml").read_bytes()
        files |= {
            "lakefile.toml": AUDIT_LAKEFILE,
            checks.LINT_SOURCE: "-- the lint\n",
            checks.IMPORTS_SOURCE: "-- the imports\n",
            "OWL/Core.lean": "-- Core\n",
            **owl_cells.BASE,
            **owl_cells.CELL,
            "OWL/World/ZZ/Harbour/jurisdiction.toml": harbour,
            f"{owl_cells.FOLDER}/reviews/41/review.toml": record,
            "texts-pin.toml": owl_texts.pin_text(self.pins["old"]),
        }
        self.base = owl_testing.commit(self.root, files, "chore: start")
        self.commands: list[tuple[str, ...]] = []
        self.report = owl_cells.report()
        self.environment = mock.patch.dict(os.environ, {"OWL_TEXTS_URL": self.remote.url})
        self.environment.start()
        self.addCleanup(self.environment.stop)

    def commit_change(self, files: dict[str, str | bytes | None]) -> str:
        return owl_testing.commit(self.root, files, "chore: a change")

    def move(self, name: str) -> str:
        pinned = owl_texts.pin_text(self.pins[name])
        return owl_testing.commit(self.root, {"texts-pin.toml": pinned}, "chore: move the pin")

    def runner(self, command: Sequence[str], cwd: Path) -> int:
        """Stand in for the tools: the lint writes `report`, the build compiles."""
        self.commands.append(tuple(command))
        if tuple(command[:4]) == checks.LEAN_LINT and "--report" in command:
            report = Path(command[command.index("--report") + 1])
            report.write_text(json.dumps(self.report), encoding="utf-8")
        elif tuple(command[:4]) == checks.IMPORTS:
            out = Path(command[command.index("--out") + 1])
            imports: dict[str, list[str]] = {
                "OWL/Core.lean": [],
                checks.LINT_SOURCE: [],
                checks.IMPORTS_SOURCE: [],
            }
            out.write_text(json.dumps({"schema": "imports/1", "files": imports}))
        elif tuple(command[:3]) == checks.LAKE_BUILD:
            write(cwd / compiled.compiled_file("OWL/Core.lean"), "compiled")
        return 0

    def check(self, cache: Path | None) -> tuple[list[str], str]:
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            failed = checks.check_tree(
                self.root, None, self.runner, self.base, cache=cache, kind="maintenance"
            )
        return failed, output.getvalue()

    def lint_commands(self) -> list[tuple[str, ...]]:
        return [command for command in self.commands if command[:4] == checks.LEAN_LINT]

    def test_a_commit_that_moves_the_pin_is_checked_at_its_pin(self) -> None:
        self.move("grown")
        self.assertTrue(checks.moves_pin(self.root, self.base))
        kinds: list[str | None] = []
        run = owl_checks.run

        def spy(context: Context, names: Sequence[str]) -> list[Outcome]:
            kinds.append(context.kind)
            return run(context, names)

        with mock.patch.object(owl_checks, "run", spy):
            failed, output = self.check(self.cache)
        self.assertEqual(failed, [], output)
        self.assertEqual(kinds, ["maintenance"])
        [lint] = self.lint_commands()
        self.assertEqual(lint[4], "--report")
        self.assertTrue(lint[5].endswith(f"/{checks.LINT_REPORT}"), lint)
        old, new = self.pins["old"].commit[:12], self.pins["grown"].commit[:12]
        self.assertIn(f"the pin moves from {old} to {new}", output)
        self.assertIn("6 in cells and 1 in interaction records checked, every one", output)
        self.assertIn("the provisions of 1 review on main read at the new pin", output)
        self.assertIn("Partial build: no module affected", output)

    def test_a_commit_that_moves_the_pin_builds_and_replays_no_listed_module(self) -> None:
        heavy = f"{owl_cells.FOLDER}/Encoding.lean"
        self.base = self.commit_change({memory.FILE: BUDGET.replace(HEAVY, heavy)})
        self.assertTrue((self.root / heavy).is_file())
        self.move("grown")
        proc = owl_testing.fake_proc(self.place / "proc", {"OWL/Core.lean": 900})
        with mock.patch.object(checks, "SAMPLER", lambda: memory.Sampler(proc)):
            failed, output = self.check(self.cache)
        self.assertEqual(failed, [], output)
        builds = [command for command in self.commands if command[:3] == checks.LAKE_BUILD]
        self.assertEqual(builds, [(*checks.LAKE_BUILD, "Core", "Topics")])
        [replay] = [command for command in self.commands if command[:4] == checks.KERNEL_CHECK]
        self.assertNotIn("--alone", replay)
        self.assertNotIn(heavy, [part for command in self.commands for part in command])
        self.assertIn("0.88 GiB  OWL/Core.lean", output)
        self.assertNotIn("::error::", output)
        self.assertNotIn("::warning::", output)

    def test_in_an_image_the_lint_writes_its_report_to_a_mounted_folder(self) -> None:
        lints: list[tuple[str, ...]] = []

        def runner(command: Sequence[str], cwd: Path) -> int:
            if command[0] == "docker" and "lint" in command:
                lints.append(tuple(command))
                return 1
            return self.runner(command, cwd)

        for moved in (False, True):
            if moved:
                self.move("grown")
            with self.subTest(moved=moved), contextlib.redirect_stdout(io.StringIO()):
                failed = checks.check_tree(
                    self.root, "owl-build", runner, self.base, cache=self.cache, kind="maintenance"
                )
                self.assertEqual(failed, ["Lean lint"])
        before, after = lints
        written = f"{checks.PLAN_MOUNT}/{checks.LINT_REPORT}"
        self.assertNotIn(written, before)
        self.assertFalse(any(part.endswith(f":{checks.PLAN_MOUNT}") for part in before))
        self.assertEqual(after[after.index("--report") + 1], written)
        self.assertTrue(any(part.endswith(f":{checks.PLAN_MOUNT}") for part in after))

    def test_a_move_that_drops_a_cited_snapshot_fails_the_commit(self) -> None:
        self.move("missing")
        failed, output = self.check(self.cache)
        self.assertEqual(failed, ["checks at the pin"])
        self.assertIn(f"{owl_texts.SECTION_7}: the old pin lists it in manifest/ZZ/", output)

    def test_a_takedown_fails_the_commit_until_it_amends_the_cells_that_cite_the_text(
        self,
    ) -> None:
        self.move("taken down")
        failed, output = self.check(self.cache)
        self.assertEqual(failed, ["checks at the pin"])
        self.assertIn(f"cites {owl_texts.WAGE}, whose text was taken down", output)
        for citation in owl_cells.cell_of(self.report)["citations"]:
            cited = (citation["provision"], citation["version"], citation["language"])
            if cited == ("wage-act/3", "2026-01-01", "en"):
                citation.update(version="2027-01-01", quote="The minimum wage is 13.00 per hour.")
        failed, output = self.check(self.cache)
        self.assertEqual(failed, [], output)

    def test_a_pin_file_that_cannot_be_read_fails_the_commit(self) -> None:
        self.commit_change({"texts-pin.toml": "commit = 1\n"})
        failed, output = self.check(self.cache)
        self.assertEqual(failed, ["checks at the pin"])
        self.assertNotIn("the pin moves", output)
        self.assertIn("texts-pin.toml must have exactly the keys", output)

    def test_a_commit_that_leaves_the_pin_reads_no_mirror(self) -> None:
        owl_testing.commit(self.root, {"README.md": "A change.\n"}, "docs: a change")
        self.assertFalse(checks.moves_pin(self.root, self.base))
        failed, output = self.check(self.cache)
        self.assertEqual(failed, [], output)
        self.assertEqual(self.lint_commands(), [checks.LEAN_LINT])
        self.assertFalse(self.cache.exists())

    def test_without_a_cache_or_a_base_no_mirror_is_read(self) -> None:
        self.move("missing")
        self.assertFalse(checks.moves_pin(self.root, None))
        failed, output = self.check(None)
        self.assertEqual(failed, [], output)
        self.assertEqual(self.lint_commands(), [checks.LEAN_LINT])

    def test_the_replay_shares_one_cache_and_gives_the_kind(self) -> None:
        self.move("grown")
        self.move("taken down")
        seen: list[tuple[Path | None, str | None]] = []

        def check_tree(*_: object, cache: Path | None = None, kind: str | None = None) -> list[str]:
            seen.append((cache, kind))
            return []

        with mock.patch.object(checks, "check_tree", check_tree):
            failures = quietly(checks.replay, self.root, f"{self.base}..HEAD", None, kind="cell")
        self.assertEqual(failures, 0)
        self.assertEqual(len(seen), 2)
        self.assertEqual(seen[0], seen[1])
        cache, kind = seen[0]
        self.assertEqual(kind, "cell")
        assert cache is not None
        self.assertEqual(cache.name, checks.CACHE)

    def event(self, body: object) -> dict[str, str]:
        path = self.place / "event.json"
        pull = {"body": body, "base": {"sha": self.base}, "head": {"sha": "HEAD"}}
        path.write_text(json.dumps({"pull_request": pull}), encoding="utf-8")
        return {"GITHUB_EVENT_PATH": str(path)}

    def test_the_kind_the_events_description_declares(self) -> None:
        self.assertEqual(checks.event_kind(self.event("# Cell\n")), "cell")
        self.assertEqual(checks.event_kind(self.event(None)), "maintenance")
        self.assertIsNone(checks.event_kind({}))
        (self.place / "event.json").write_text('{"issue": {}}', encoding="utf-8")
        self.assertIsNone(checks.event_kind({"GITHUB_EVENT_PATH": str(self.place / "event.json")}))

    def test_the_replay_takes_the_kind_from_the_event(self) -> None:
        root = Path(checks.git(Path.cwd(), "rev-parse", "--show-toplevel").strip())
        for failures, status in ((0, 0), (2, 1)):
            with (
                self.subTest(failures=failures),
                mock.patch.dict(os.environ, self.event("# Review\n")),
                mock.patch.object(checks, "replay", return_value=failures) as replay,
            ):
                self.assertEqual(checks.main(["replay", "--range", "a..b", "--image", "x"]), status)
            replay.assert_called_once_with(root, "a..b", "x", kind="review")

    def pull(self, head: str) -> str:
        """Run the check stage on a pull request from the base to `head`; return what it printed."""
        path = self.place / "event.json"
        pull = {"body": "A change.", "base": {"sha": self.base}, "head": {"sha": head}}
        path.write_text(json.dumps({"pull_request": pull}), encoding="utf-8")
        report = self.place / "lint-report.json"
        report.write_text(json.dumps(owl_cells.report()), encoding="utf-8")
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            checks.check_pull(self.root, {"GITHUB_EVENT_PATH": str(path)}, self.cache, None, report)
        return output.getvalue()

    def test_the_check_stage_fetches_no_move_for_a_change_that_leaves_the_pin(self) -> None:
        printed = self.pull(self.commit_change({"README.md": "A change.\n"}))
        self.assertIn(f"{self.pins['old'].commit[:12]}, every manifest file matches", printed)
        self.assertNotIn("the pin moves", printed)
        self.assertFalse((self.cache / "texts-history").exists())

    def test_the_check_stage_fetches_the_move_before_the_checks(self) -> None:
        head = self.move("grown")
        path = self.place / "event.json"
        pull = {"body": "Moves the pin.", "base": {"sha": self.base}, "head": {"sha": head}}
        path.write_text(json.dumps({"pull_request": pull}), encoding="utf-8")
        report = self.place / "lint-report.json"
        report.write_text(json.dumps(owl_cells.report()), encoding="utf-8")
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            checks.check_pull(self.root, {"GITHUB_EVENT_PATH": str(path)}, self.cache, None, report)
        old, new = self.pins["old"].commit[:12], self.pins["grown"].commit[:12]
        printed = output.getvalue()
        self.assertIn(f"the pin moves from {old} to {new} of {owl_texts.REPO}: both", printed)
        self.assertIn("which only grew between them", printed)
        self.assertIn("every one, since the change moves the pin", printed)
        for name in checks.MIRROR_CHECKS:
            with self.subTest(check=name):
                self.assertIn(f"{'passed':<9}  {name}\n", printed)
