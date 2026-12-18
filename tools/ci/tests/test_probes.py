"""Tests of the probes' runner: reading a probe's file, making its change, judging the checks.

These run no Lean and fetch nothing. The probes job runs the probes themselves.
"""

from __future__ import annotations

import shutil
import sys
import tempfile
import unittest
from collections.abc import Sequence
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib.checks.base import FAILED, FLAGGED, outcome

import probes

ROOT = Path(__file__).resolve().parents[3]
CELL = "OWL/World/ZZ/Cells/LaborMinimumWage"
EVAL = """about = "Evaluates a term."
check = "lint"
message = "[command] `#eval`"

[[change]]
file = "Encoding.lean"
at = "end"
text = "#eval 1"
"""


class Load(unittest.TestCase):
    """A probe's file says what it changes and which check must stop it."""

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.probes = Path(self.folder.name) / probes.PROBES

    def tearDown(self) -> None:
        self.folder.cleanup()

    def load(self, text: str, name: str = "lint/eval") -> probes.Probe:
        path = self.probes / f"{name}.toml"
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding="utf-8")
        return probes.load(path, self.probes)

    def refused(self, text: str, said: str, name: str = "lint/eval") -> None:
        with self.assertRaises(probes.ProbeError) as raised:
            self.load(text, name)
        self.assertIn(said, str(raised.exception))

    def test_a_probe_names_its_check_its_message_and_its_change(self) -> None:
        probe = self.load(EVAL)
        self.assertEqual(probe.name, "lint/eval")
        self.assertEqual(probe.expect, probes.Expect("lint", FAILED, "[command] `#eval`"))
        self.assertEqual(probe.cell, CELL)
        self.assertEqual(probe.kind, "amendment")
        self.assertTrue(probe.signoff)
        self.assertEqual(probe.changes, (probes.Change(f"{CELL}/Encoding.lean", "end", "#eval 1"),))
        self.assertFalse(probe.alone)
        self.assertEqual(probe.copy_name, "ProbeLintEval")

    def test_a_probe_that_changes_a_file_outside_its_cell_is_linted_alone(self) -> None:
        text = EVAL.replace('file = "Encoding.lean"', 'path = "README.md"').replace("end", "after")
        self.assertTrue(self.load(text).alone)

    def test_a_probe_that_every_check_passes_names_no_message(self) -> None:
        probe = self.load(
            'about = "A comment."\ncheck = "none"\n' + EVAL[EVAL.index("[[change]]") :]
        )
        self.assertEqual(probe.expect.check, probes.NONE)
        self.refused(EVAL.replace('check = "lint"', 'check = "none"'), "has no status or message")

    def test_a_flag_is_a_status_of_its_own(self) -> None:
        text = EVAL.replace('check = "lint"', 'check = "number"\nstatus = "flagged"')
        self.assertEqual(self.load(text).expect.status, FLAGGED)

    def test_a_malformed_probe_is_refused(self) -> None:
        cases = [
            ('colour = "red"\n' + EVAL, "unknown keys colour"),
            (EVAL.replace('check = "lint"', 'check = "spelling"'), "check is one of"),
            (EVAL.replace('message = "[command] `#eval`"', 'message = " "'), "message is what"),
            (EVAL.replace('at = "end"', 'at = "middle"'), "at is one of"),
            (EVAL.replace('at = "end"', 'at = "replace"'), "names the text it replaces"),
            (EVAL.replace('file = "Encoding.lean"', 'path = "../x"'), "not a path from the root"),
            (
                EVAL.replace('file = "Encoding.lean"', 'path = "OWL/Core/Date.lean"'),
                "which no probe changes",
            ),
            (EVAL[: EVAL.index("[[change]]")], "at least one change"),
        ]
        for text, said in cases:
            with self.subTest(said=said):
                self.refused(text, said)
        self.refused(EVAL, "lower case, with hyphens", name="lint/Eval")

    def test_the_lint_off_build_names_a_lean_check(self) -> None:
        text = (
            EVAL + '\n[unlinted]\ncheck = "kernel"\nmessage = "(kernel)"\nabsent = ["{canary}"]\n'
        )
        unlinted = self.load(text).unlinted
        assert unlinted is not None
        self.assertEqual(unlinted.expect, probes.Expect("kernel", FAILED, "(kernel)"))
        self.assertEqual(unlinted.absent, ("{canary}",))
        self.refused(EVAL + '\n[unlinted]\ncheck = "quote"\nmessage = "x"\n', "check is one of")


class Changes(unittest.TestCase):
    """A change goes where it says, and stops the run when it no longer applies."""

    CONTENT = "import A\n\nnamespace OWL.X\n\ndef a := 1\n\nend OWL.X\n"

    def change(self, at: str, text: str = "-- new", old: str = "") -> str:
        return probes.changed(self.CONTENT, probes.Change("f", at, text, old), "OWL.X", "here")

    def test_each_place(self) -> None:
        self.assertTrue(self.change("start").startswith("-- new\nimport A"))
        self.assertTrue(self.change("after").endswith("end OWL.X\n-- new\n"))
        self.assertIn("def a := 1\n\n-- new\n\nend OWL.X\n", self.change("end"))
        self.assertIn("def a := 2", self.change("replace", "def a := 2", "def a := 1"))

    def test_a_change_that_no_longer_applies_is_refused(self) -> None:
        with self.assertRaises(probes.ProbeError):
            self.change("replace", "x", "def b := 1")
        with self.assertRaises(probes.ProbeError):
            probes.changed("def a := 1\n", probes.Change("f", "end", "x"), "OWL.X", "here")


class Judge(unittest.TestCase):
    """The first check that does not pass must be the one the probe names."""

    EXPECT = probes.Expect("lint", FAILED, "[command] `#eval`")

    def test_open_until_a_check_does_not_pass(self) -> None:
        self.assertIsNone(probes.settle(self.EXPECT, [outcome("scope", [])]))

    def test_the_check_named_with_the_message_settles_it(self) -> None:
        said = ["Encoding.lean:9:0: [command] `#eval` (eval) is not allowed"]
        self.assertEqual(
            probes.settle(self.EXPECT, [outcome("scope", []), outcome("lint", said)]), []
        )

    def test_another_check_first_is_wrong(self) -> None:
        found = probes.settle(self.EXPECT, [outcome("scope", ["outside any cell's folder"])])
        assert found is not None
        self.assertIn("scope failed first, where the probe names lint", found[0])

    def test_another_message_or_status_is_wrong(self) -> None:
        found = probes.settle(self.EXPECT, [outcome("lint", ["[term] `match`"])])
        assert found is not None
        self.assertIn("nothing it said holds the message", found[0])
        flagged = probes.Expect("number", FLAGGED, "10.00")
        found = probes.settle(flagged, [outcome("number", ["10.00 is not quoted"])])
        assert found is not None
        self.assertIn("number failed, where the probe says flagged", found[0])
        self.assertEqual(
            probes.settle(flagged, [outcome("number", [], flags=["10.00 is in no quote"])]), []
        )

    def test_every_check_passing_is_right_only_for_none(self) -> None:
        passed = [outcome("scope", []), outcome("schema", [])]
        self.assertEqual(
            probes.finish(self.EXPECT, passed), ["every check passed, where it names lint"]
        )
        self.assertEqual(probes.finish(probes.Expect(probes.NONE, "passed"), passed), [])
        found = probes.settle(self.EXPECT, [outcome("lint", [])])
        assert found is not None
        self.assertIn("lint passed, where the probe says failed", found[0])

    def test_a_program_says_what_went_wrong_from_its_first_error_on(self) -> None:
        printed = (
            "replaying 221 modules\n"
            "error: M: while replaying declaration 'M.bad':\n"
            "(kernel) declaration type mismatch\n\n"
        )
        self.assertEqual(
            probes.error_lines(printed),
            [
                "error: M: while replaying declaration 'M.bad':",
                "(kernel) declaration type mismatch",
            ],
        )
        self.assertEqual(probes.error_lines("one\ntwo\n"), ["one", "two"])
        self.assertEqual(probes.error_lines(""), ["no output"])


class MainBuild(unittest.TestCase):
    """The checkout is built once: its audit program, then its files, with nothing left over."""

    LEFT_OVER = (
        "error: target is out-of-date and needs to be rebuilt\n"
        "Some required targets logged failures:\n"
        "- OWL.Audit.Main\n"
    )

    HEAVY = "OWL/World/ZZ/Cells/LaborMinimumWage/Cases.lean"
    BUDGET = f'budget = 5120\nmargin = 10\n\n[[over]]\nmodule = "{HEAVY}"\npeak = 9000\n'

    def build(self, run: probes.Capture, budget: str | None = BUDGET) -> None:
        with tempfile.TemporaryDirectory() as folder:
            (Path(folder) / "work" / "base").mkdir(parents=True)
            if budget is not None:
                (Path(folder) / "tools" / "ci").mkdir(parents=True)
                (Path(folder) / "tools" / "ci" / "memory.toml").write_text(budget)
            runner = probes.Runner(
                Path(folder),
                Path(folder) / "work",
                image=None,
                cache=None,
                mirror_folder=None,
                run=run,
                say=lambda _: None,
            )
            runner.build_main()
            runner.build_main()

    def test_the_package_is_built_last_and_leaves_nothing_to_build(self) -> None:
        ran: list[list[str]] = []

        def run(command: Sequence[str], folder: Path | None) -> tuple[int, str]:
            del folder
            ran.append(list(command))
            return 0, ""

        self.build(run)
        self.assertEqual(
            ran,
            [
                ["lake", "build", "owl-audit"],
                ["lake", "build", "--wfail", self.HEAVY],
                ["lake", "build", "--wfail"],
                ["lake", "build", "--no-build"],
            ],
        )

    def test_a_module_over_the_budget_that_does_not_build_stops_the_rest(self) -> None:
        ran: list[list[str]] = []

        def run(command: Sequence[str], folder: Path | None) -> tuple[int, str]:
            del folder
            ran.append(list(command))
            return (1, "error: killed\n") if self.HEAVY in command else (0, "")

        with self.assertRaises(probes.ProbeError) as raised:
            self.build(run)
        self.assertIn("the checkout does not build: error: killed", str(raised.exception))
        self.assertEqual(ran[-1], ["lake", "build", "--wfail", self.HEAVY])

    def test_a_budget_that_cannot_be_read_stops_the_run(self) -> None:
        with self.assertRaises(probes.ProbeError) as raised:
            self.build(lambda command, folder: (0, ""), budget=None)
        self.assertIn("tools/ci/memory.toml cannot be read", str(raised.exception))

    def test_a_module_left_to_build_again_stops_the_run(self) -> None:
        def run(command: Sequence[str], folder: Path | None) -> tuple[int, str]:
            del folder
            return (3, self.LEFT_OVER) if "--no-build" in command else (0, "")

        with self.assertRaises(probes.ProbeError) as raised:
            self.build(run)
        self.assertIn("leaves modules to build again", str(raised.exception))
        self.assertIn("- OWL.Audit.Main", str(raised.exception))


class TheProbes(unittest.TestCase):
    """The probes in the checkout are well formed, and their changes still apply."""

    def test_every_probe_is_well_formed(self) -> None:
        loaded = probes.load_all(ROOT)
        self.assertIn("control/comment", {probe.name for probe in loaded})

    def test_every_change_applies_to_the_checkout(self) -> None:
        for probe in probes.load_all(ROOT):
            with self.subTest(probe=probe.name), tempfile.TemporaryDirectory() as folder:
                for change in probe.changes:
                    source = ROOT / change.path
                    if source.is_file():
                        (Path(folder) / change.path).parent.mkdir(parents=True, exist_ok=True)
                        shutil.copyfile(source, Path(folder) / change.path)
                probes.apply(Path(folder), probe)


if __name__ == "__main__":
    unittest.main()
