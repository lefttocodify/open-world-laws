"""Tests for owl check: the registry of checks, and its command line."""

from __future__ import annotations

import contextlib
import io
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import checks, cli
from owllib.checks.base import FAILED, FLAGGED, PASSED, Context, Outcome, Spec, outcome
from owllib.gitdata import Repository
from owllib.tests import owl_testing

CELL = "OWL/World/ZZ/Cells/LaborMinimumWage"
# A stand-in for the lint: it lists the files of the folder it is given, next to the
# folder the test works in, and copies a report where it is told to.
LIST_AND_REPORT = """
import shutil, sys
from pathlib import Path
report, arguments = sys.argv[1], sys.argv[2:]
root = Path(arguments[arguments.index("--root") + 1])
out = Path(arguments[arguments.index("--report") + 1])
files = sorted(p.relative_to(root).as_posix() for p in root.rglob("*") if p.is_file())
Path.cwd().parent.joinpath("seen.txt").write_text("\\n".join(files), encoding="utf-8")
shutil.copy(report, out)
"""


class Registry(unittest.TestCase):
    def test_every_check_runs_or_says_what_it_waits_for(self) -> None:
        for name, spec in checks.CHECKS.items():
            with self.subTest(check=name):
                self.assertEqual(spec.name, name)
                self.assertTrue(spec.summary)
                self.assertTrue(spec.run is not None or spec.waits_for)

    def test_every_check_is_built(self) -> None:
        for name, spec in checks.CHECKS.items():
            with self.subTest(check=name):
                self.assertIsNotNone(spec.run)


class Outcomes(unittest.TestCase):
    def report(self, *outcomes: Outcome) -> tuple[int, str]:
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            status = cli.report(outcomes)
        return status, output.getvalue()

    def test_a_flag_is_shown_and_does_not_fail(self) -> None:
        flagged = outcome("number", [], ["2 figures looked for"], ["Encoding.lean:78:45: 12.75"])
        self.assertEqual(flagged.status, FLAGGED)
        self.assertFalse(flagged.passed)
        status, output = self.report(flagged, outcome("scope", []))
        self.assertEqual(status, 0)
        self.assertIn("flagged    number\n", output)
        self.assertIn("flag: Encoding.lean:78:45: 12.75", output)
        self.assertIn("1 passed, 1 flagged for a person, 0 failed, 0 not built yet", output)

    def test_a_problem_fails_whatever_is_flagged(self) -> None:
        both = outcome("number", ["a problem"], flags=["a flag"])
        self.assertEqual(both.status, FAILED)
        status, output = self.report(both)
        self.assertEqual(status, cli.FAILED)
        self.assertIn("0 passed, 0 flagged for a person, 1 failed", output)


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
        later = Spec("later", "a check still to come", None, waits_for="its design")
        with mock.patch.dict(checks.CHECKS, {"later": later}):
            status, output = self.owl("check", "later")
        self.assertEqual(status, 0)
        self.assertIn("not built  later: waits for its design", output)
        self.assertIn("0 passed, 0 flagged for a person, 0 failed, 1 not built yet", output)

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
        missing = Path(self.folder.name) / "no-report.json"
        context = Context(
            self.root, Repository(self.root), self.base, head, snapshots=["x"], lint_report=missing
        )
        outcome = checks.run(context, ["scope"])[0]
        self.assertTrue(outcome.passed)
        lint = checks.run(context, ["lint"])[0]
        self.assertEqual(lint.status, FAILED)
        self.assertEqual(lint.problems, (f"there is no lint report at {missing}",))

    def test_the_lint_check_reports_what_the_lint_found(self) -> None:
        owl_testing.commit(self.root, {f"{CELL}/cell.toml": "x\n"}, "cell")
        status, output = self.owl("check", "lint", "--lint-report", str(owl_testing.LINT_PASSED))
        self.assertEqual(status, 0, output)
        self.assertIn("6 Lean files and 1 cell read", output)
        status, output = self.owl("check", "lint", "--lint-report", str(owl_testing.LINT_REJECTED))
        self.assertEqual(status, cli.FAILED)
        rejected = owl_testing.LINT_REJECTED_CELL
        self.assertIn(f"{rejected}/Cases.lean:12:1: [command] a cell's file holds only", output)
        self.assertIn(f"{rejected}/Cases.lean:21:3: [tactic] `rfl` (tacticRfl) is not", output)
        self.assertIn(f"{rejected}/Encoding.lean:31:34: [literal] `unit` of a duration", output)
        self.assertIn(f"{rejected}/cell.toml: [toml] cell.toml says", output)

    def test_the_lint_runs_over_the_committed_files_only(self) -> None:
        head = owl_testing.commit(
            self.root,
            {f"{CELL}/cell.toml": "x\n", f"{CELL}/Encoding.lean": "-- the cell\n"},
            "cell",
        )
        (self.root / CELL / "Cases.lean").write_text("-- not committed\n", encoding="utf-8")
        program = [sys.executable, "-c", LIST_AND_REPORT, str(owl_testing.LINT_PASSED)]

        context = Context(self.root, Repository(self.root), self.base, head, lint_program=program)
        outcome = checks.run(context, ["lint"])[0]
        self.assertEqual(outcome.status, PASSED, outcome.problems)
        seen = (Path(self.folder.name) / "seen.txt").read_text(encoding="utf-8").split()
        self.assertEqual(
            seen,
            [
                "OWL/World/ZZ/Cells/LaborMinimumWage/Encoding.lean",
                "OWL/World/ZZ/Cells/LaborMinimumWage/cell.toml",
                "OWL/World/ZZ/jurisdiction.toml",
            ],
        )

    def test_a_lint_that_cannot_run_fails_the_check(self) -> None:
        head = owl_testing.commit(self.root, {f"{CELL}/cell.toml": "x\n"}, "cell")
        for program, reason in (
            (["/nonexistent/lake"], "the lint could not start"),
            ([sys.executable, "-c", "import sys; sys.exit(2)"], "the lint stopped with status 2"),
        ):
            with self.subTest(reason):
                context = Context(
                    self.root, Repository(self.root), self.base, head, lint_program=program
                )
                outcome = checks.run(context, ["lint"])[0]
                self.assertEqual(outcome.status, FAILED)
                self.assertTrue(outcome.problems[0].startswith(reason), outcome.problems)


PROJECT_URL = "https://github.com/lefttocodify/open-world-laws.git"
FORK_URL = "https://github.com/someone/open-world-laws.git"


class ProjectMain(unittest.TestCase):
    """Where a branch left the project's main, in a clone of the project and of a fork."""

    def setUp(self) -> None:
        environment = mock.patch.dict("os.environ", {"OWL_REPOSITORY": ""})
        environment.start()
        self.addCleanup(environment.stop)
        self.folder = tempfile.TemporaryDirectory()
        self.root = owl_testing.init(Path(self.folder.name) / "laws")
        self.forked = owl_testing.commit(
            self.root, {"OWL/World/ZZ/jurisdiction.toml": 'id = "ZZ"\n'}, "the main a fork copied"
        )
        self.newer = owl_testing.commit(
            self.root, {"tools/owl": "# a newer owl\n"}, "the project's main, later"
        )
        owl_testing.git(self.root, "checkout", "--quiet", "-b", "work")
        self.head = owl_testing.commit(self.root, {f"{CELL}/cell.toml": "x\n"}, "cell")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def remote(self, name: str, url: str, main: str) -> None:
        """Add a remote, with the main its last fetch brought."""
        owl_testing.git(self.root, "remote", "add", name, url)
        owl_testing.git(self.root, "update-ref", f"refs/remotes/{name}/main", main)

    def owl(self, *arguments: str) -> tuple[int, str]:
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            status = cli.main(["--root", str(self.root), *arguments])
        return status, output.getvalue()

    def test_a_fork_compares_with_the_projects_main_not_its_own(self) -> None:
        self.remote("origin", FORK_URL, self.forked)
        self.remote("upstream", PROJECT_URL, self.newer)
        repository = Repository(self.root)
        self.assertEqual(cli.main_candidates(repository), ["upstream/main", "origin/main", "main"])
        self.assertEqual(cli.default_base(repository, self.head), self.newer)
        status, output = self.owl("check", "scope", "--kind", "cell")
        self.assertEqual(status, 0, output)
        self.assertIn(f"the commits from {self.newer[:12]} to {self.head[:12]}", output)

    def test_the_forks_own_main_would_count_the_projects_commits(self) -> None:
        self.remote("origin", FORK_URL, self.forked)
        status, output = self.owl("check", "scope", "--kind", "cell")
        self.assertEqual(status, cli.FAILED)
        self.assertIn("outside any cell's folder: tools/owl", output)

    def test_a_clone_of_the_project_compares_with_origin(self) -> None:
        self.remote("origin", PROJECT_URL, self.newer)
        repository = Repository(self.root)
        self.assertEqual(cli.main_candidates(repository), ["origin/main", "main"])
        self.assertEqual(cli.default_base(repository, self.head), self.newer)

    def test_the_project_is_found_by_its_address_whatever_the_remotes_name(self) -> None:
        self.remote("origin", FORK_URL, self.forked)
        self.remote("project", "git@github.com:LeftToCodify/open-world-laws", self.newer)
        self.remote("other", "https://example.org/lefttocodify/open-world-laws.git", self.newer)
        repository = Repository(self.root)
        self.assertEqual(cli.main_candidates(repository), ["project/main", "origin/main", "main"])
        self.assertEqual(
            cli.main_candidates(repository, "someone/open-world-laws"), ["origin/main", "main"]
        )

    def test_a_remote_not_fetched_yet_is_passed_over(self) -> None:
        self.remote("origin", FORK_URL, self.forked)
        owl_testing.git(self.root, "remote", "add", "upstream", PROJECT_URL)
        self.assertEqual(cli.default_base(Repository(self.root), self.head), self.forked)

    def test_with_no_remote_a_local_main_is_the_base(self) -> None:
        repository = Repository(self.root)
        self.assertEqual(cli.main_candidates(repository), ["origin/main", "main"])
        self.assertEqual(cli.default_base(repository, self.head), self.newer)


if __name__ == "__main__":
    unittest.main()
