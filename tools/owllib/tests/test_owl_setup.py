"""Tests for owl setup, with a fake runner in place of Lean and the GitHub CLI."""

from __future__ import annotations

import contextlib
import io
import subprocess
import sys
import tempfile
import unittest
from collections.abc import Sequence
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import cli, environment, mirror, pin
from owllib.environment import Result
from owllib.tests import owl_testing

LEAN = "Lean (version 4.36.0, x86_64-unknown-linux-gnu, commit 611c117bfaf7, Release)\n"
LAKE = "Lake version 5.0.0-src+611c117 (Lean version 4.36.0)\n"
PIN = """schema = "texts-pin/1"
repo = "lefttocodify/open-world-texts"
commit = "{commit}"
manifest_sha256 = "{manifest}"
pinned_at = "2026-12-10T04:18:58Z"
"""


class FakeRunner:
    """Answers commands from a table, and records what was run."""

    def __init__(self, answers: dict[str, Result]) -> None:
        self.answers = answers
        self.commands: list[str] = []

    def __call__(self, command: Sequence[str], cwd: Path) -> Result:
        line = " ".join(command)
        self.commands.append(line)
        for start, result in self.answers.items():
            if line.startswith(start):
                return result
        return Result(environment.NOT_FOUND, f"{command[0]}: command not found")


def ready() -> dict[str, Result]:
    return {
        "lean --version": Result(0, LEAN),
        "lake --version": Result(0, LAKE),
        "gh auth status": Result(0, ""),
        "gh api user": Result(0, "someone\n"),
        "lake build": Result(0, "Build completed successfully.\n"),
    }


class Setup(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        base = Path(self.folder.name)
        self.root = base / "laws"
        self.root.mkdir()
        (self.root / "lean-toolchain").write_text("leanprover/lean4:v4.36.0\n")
        remote = owl_testing.init(base / "texts")
        files = {
            path.relative_to(owl_testing.FIXTURE).as_posix(): path.read_bytes()
            for path in owl_testing.FIXTURE.rglob("*")
            if path.is_file()
        }
        self.commit = owl_testing.commit(remote, files, "the fixture")
        self.url = remote.as_uri()
        self.cache = base / "cache"
        self.elan = base / "elan"
        self.pin(self.commit, owl_testing.FIXTURE_MANIFEST_SHA256)

    def tearDown(self) -> None:
        self.folder.cleanup()

    def pin(self, commit: str, manifest: str) -> None:
        text = PIN.format(commit=commit, manifest=manifest)
        (self.root / "texts-pin.toml").write_text(text)

    def steps(self, answers: dict[str, Result], **options: bool) -> dict[str, environment.Step]:
        runner = FakeRunner(answers)
        steps = environment.setup(
            self.root,
            self.cache,
            runner=runner,
            url=self.url,
            environ={"ELAN_HOME": str(self.elan)},
            **options,
        )
        return {step.name: step for step in steps}

    def test_everything_ready(self) -> None:
        steps = self.steps(ready())
        self.assertTrue(all(step.ok for step in steps.values()), steps)
        self.assertIn("someone", steps["GitHub"].detail)
        self.assertIn("40 entries", steps["text mirror"].detail)

    def test_mirror_prints_the_folder_that_setup_fetched_into(self) -> None:
        def owl_mirror() -> tuple[int, str, str]:
            output, errors = io.StringIO(), io.StringIO()
            arguments = ["--root", str(self.root), "mirror", "--cache", str(self.cache)]
            with contextlib.redirect_stdout(output), contextlib.redirect_stderr(errors):
                status = cli.main(arguments)
            return status, output.getvalue(), errors.getvalue()

        status, output, errors = owl_mirror()
        self.assertEqual((status, output), (cli.FAILED, ""))
        self.assertIn("run tools/owl setup", errors)
        self.steps(ready())
        status, output, errors = owl_mirror()
        self.assertEqual((status, errors), (0, ""))
        folder = mirror.cache_repository(self.cache, pin.read(self.root).repo)
        self.assertEqual(output, f"{folder}\n")
        self.assertTrue(mirror.has_commit(folder, self.commit))

    def test_the_wrong_lean(self) -> None:
        answers = ready() | {"lean --version": Result(0, LEAN.replace("4.36.0", "4.35.0"))}
        steps = self.steps(answers)
        self.assertFalse(steps["Lean"].ok)
        self.assertIn("pins 4.36.0", steps["Lean"].detail)
        self.assertFalse(steps["build"].ok)

    def test_no_lean_and_no_github_cli(self) -> None:
        answers = {key: value for key, value in ready().items() if not key.startswith(("le", "gh"))}
        steps = self.steps(answers)
        self.assertEqual(
            steps["Lean"].detail,
            f"lean is not on the PATH, nor in elan's bin folder {self.elan / 'bin'}: "
            "install elan, https://github.com/leanprover/elan",
        )
        self.assertIn("cli.github.com", steps["GitHub"].detail)

    def test_lean_off_the_path_names_elans_bin_folder(self) -> None:
        (self.elan / "bin").mkdir(parents=True)
        for program in ("lean", "lake"):
            (self.elan / "bin" / program).write_text("")
        answers = {key: value for key, value in ready().items() if not key.startswith("la")}
        answers.pop("lean --version")
        steps = self.steps(answers)
        for name, program in (("Lean", "lean"), ("Lake", "lake")):
            with self.subTest(program=program):
                self.assertFalse(steps[name].ok)
                self.assertEqual(
                    steps[name].detail,
                    f"{program} is not on the PATH, but elan's bin folder holds it: "
                    f"add {self.elan / 'bin'} to the PATH",
                )
        self.assertEqual(steps["build"].detail, "skipped: Lean or Lake is not ready")

    def test_elans_bin_folder_is_under_the_home_folder_by_default(self) -> None:
        self.assertEqual(environment.elan_bin({}), Path.home() / ".elan" / "bin")
        self.assertEqual(environment.elan_bin({"ELAN_HOME": "/opt/elan"}), Path("/opt/elan/bin"))

    def test_not_signed_in(self) -> None:
        steps = self.steps(ready() | {"gh auth status": Result(1, "not logged in")})
        self.assertFalse(steps["GitHub"].ok)

    def test_a_mirror_whose_parts_follow_version_5(self) -> None:
        remote = owl_testing.init(Path(self.folder.name) / "texts-markers")
        files = {
            path.relative_to(owl_testing.MARKERS).as_posix(): path.read_bytes()
            for path in owl_testing.MARKERS.rglob("*")
            if path.is_file()
        }
        commit = owl_testing.commit(
            remote, files, "the fixture with markers, cut entries and first-published wordings"
        )
        self.url = remote.as_uri()
        self.pin(commit, owl_testing.MARKERS_MANIFEST_SHA256)
        steps = self.steps(ready())
        self.assertTrue(steps["text mirror"].ok, steps["text mirror"].detail)
        self.assertIn("53 entries", steps["text mirror"].detail)

    def test_a_pin_whose_manifest_does_not_match(self) -> None:
        self.pin(self.commit, "1" * 64)
        steps = self.steps(ready())
        self.assertFalse(steps["text mirror"].ok)
        self.assertIn("as the pin says", steps["text mirror"].detail)

    def test_nothing_pinned(self) -> None:
        self.pin("0" * 40, "0" * 64)
        self.assertIn("pins no mirror commit", self.steps(ready())["text mirror"].detail)

    def test_the_cache_must_be_outside_the_repository(self) -> None:
        self.cache = self.root / "cache"
        steps = self.steps(ready())
        self.assertFalse(steps["text mirror"].ok)
        self.assertIn("inside the repository", steps["text mirror"].detail)

    def test_a_failed_build_shows_its_end(self) -> None:
        steps = self.steps(ready() | {"lake build": Result(1, "line\n" * 50 + "error: boom\n")})
        self.assertFalse(steps["build"].ok)
        self.assertTrue(steps["build"].detail.endswith("error: boom"))

    def test_no_build_when_asked(self) -> None:
        runner = FakeRunner(ready())
        environment.setup(self.root, self.cache, runner=runner, url=self.url, build_package=False)
        self.assertNotIn("lake build", runner.commands)


class CommandLine(unittest.TestCase):
    def run_owl(self, *arguments: str) -> tuple[int, str]:
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            status = cli.main(list(arguments))
        return status, output.getvalue()

    def test_commands_not_built_yet_say_what_they_wait_for(self) -> None:
        for name in cli.PENDING:
            with self.subTest(command=name):
                status, output = self.run_owl(name, "ZZ:labor.minimum-wage")
                self.assertEqual(status, cli.NOT_BUILT)
                self.assertIn("not built yet", output)
                self.assertIn("waits for", output)

    def test_setup_reports_each_step(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder) / "laws"
            root.mkdir()
            status, output = self.run_owl(
                "--root", str(root), "setup", "--no-build", "--cache", str(Path(folder) / "c")
            )
        self.assertEqual(status, cli.FAILED)
        self.assertIn("FAIL  Lean: lean-toolchain is missing", output)
        self.assertIn("setup failed", output)

    def test_the_entry_point_refuses_an_old_python(self) -> None:
        entry = owl_testing.TOOLS / "owl"
        self.assertTrue(entry.stat().st_mode & 0o111)
        self.assertIn("owllib.MINIMUM_PYTHON", entry.read_text())

    def test_the_entry_point_runs(self) -> None:
        result = subprocess.run(
            [sys.executable, str(owl_testing.TOOLS / "owl"), "refresh"],
            capture_output=True,
            text=True,
            check=False,
        )
        self.assertEqual(result.returncode, cli.NOT_BUILT)
        self.assertIn("owl refresh is not built yet", result.stdout)


if __name__ == "__main__":
    unittest.main()
