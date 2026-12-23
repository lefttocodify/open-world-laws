"""Tests for the memory budget: its file, the sampler of a build's peaks, and the guard."""

from __future__ import annotations

import sys
import tempfile
import tomllib
import unittest
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))


from owllib import memory
from owllib.tests import owl_testing

ROOT = owl_testing.TOOLS.parent
TAX = "OWL/World/ES/Cells/TaxCorporateIncomeRate/Cases.lean"
DUAL = "OWL/World/ES/Cells/CivicCitizenshipDual/Cases.lean"
LIGHT = "OWL/World/ZZ/Cells/LaborMinimumWage/Cases.lean"
BUDGET = memory.Budget(5120, 10, (memory.Listed(TAX, 11000), memory.Listed(DUAL, 8000)))
WARNING = memory.Budget(5120, 10, BUDGET.over, 2560)


def data(**changes: Any) -> dict[str, Any]:  # noqa: ANN401  (any value a TOML file can hold)
    """Return the contents of a budget file, with `changes`."""
    return {
        "budget": 5120,
        "margin": 10,
        "over": [{"module": TAX, "peak": 11000}, {"module": DUAL, "peak": 8000}],
        **changes,
    }


class TheFile(unittest.TestCase):
    def test_a_budget_reads_its_numbers_and_its_list(self) -> None:
        self.assertEqual(memory.parse(data()), BUDGET)

    def test_a_budget_may_list_no_module(self) -> None:
        self.assertEqual(memory.parse({"budget": 6144, "margin": 0}), memory.Budget(6144, 0))

    def test_a_budget_may_give_the_peak_that_warns(self) -> None:
        self.assertEqual(memory.parse(data(warning=2560)).warning, 2560)
        self.assertIsNone(memory.parse(data()).warning)

    def test_each_form_it_refuses(self) -> None:
        refused = [
            ("unknown key note", data(note="x")),
            ("budget must be", data(budget=0)),
            ("budget must be", data(budget=True)),
            ("budget must be", data(budget=5.5)),
            ("margin must be", data(margin=-1)),
            ("margin must be", {"budget": 5120}),
            ("warning must be", data(warning=0)),
            ("warning must be", data(warning="3 GiB")),
            ("warning must be", data(warning=5121)),
            ("over must be", data(over={"module": TAX})),
            ("and nothing else", data(over=[{"module": TAX}])),
            ("and nothing else", data(over=[{"module": TAX, "peak": 1, "note": "x"}])),
            ("not the source path", data(over=[{"module": "OWL/World/../X.lean", "peak": 1}])),
            ("not the source path", data(over=[{"module": "Init/Prelude.lean", "peak": 1}])),
            ("not the source path", data(over=[{"module": "OWL/X.olean", "peak": 1}])),
            ("whole number of MiB", data(over=[{"module": TAX, "peak": "11 GB"}])),
            ("listed twice", data(over=[{"module": TAX, "peak": 1}, {"module": TAX, "peak": 2}])),
        ]
        for said, value in refused:
            with self.subTest(value=value), self.assertRaises(memory.BudgetError) as raised:
                memory.parse(value)
            self.assertIn(said, str(raised.exception))

    def test_a_missing_or_broken_file_cannot_be_read(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            with self.assertRaises(memory.BudgetError) as raised:
                memory.load(root)
            self.assertIn("tools/ci/memory.toml cannot be read", str(raised.exception))
            (root / "tools" / "ci").mkdir(parents=True)
            (root / memory.FILE).write_text("budget = \n", encoding="utf-8")
            with self.assertRaises(memory.BudgetError):
                memory.load(root)

    def test_a_listed_module_that_is_gone_or_within_the_budget_is_stale(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            (root / TAX).parent.mkdir(parents=True)
            (root / TAX).write_text("-- cases\n", encoding="utf-8")
            budget = memory.Budget(5120, 10, (memory.Listed(TAX, 5120), memory.Listed(DUAL, 8000)))
            self.assertEqual(
                memory.stale(budget, root),
                [
                    f"{TAX} is listed in tools/ci/memory.toml at 5.00 GiB, within the budget of "
                    "5.00 GiB.",
                    f"{DUAL} is listed in tools/ci/memory.toml, and has no source.",
                ],
            )


class TheRepositorysBudget(unittest.TestCase):
    """The list only shrinks: each module on it is still there, and still over the budget."""

    def test_it_reads(self) -> None:
        budget = memory.load(ROOT)
        self.assertGreater(budget.budget, 0)

    def test_it_warns_at_half_the_budget(self) -> None:
        budget = memory.load(ROOT)
        self.assertEqual(budget.warning, budget.budget // 2)

    def test_each_listed_module_has_its_source_and_is_listed_over_the_budget(self) -> None:
        self.assertEqual(memory.stale(memory.load(ROOT), ROOT), [])

    def test_the_documents_hold_the_section_the_guard_points_to(self) -> None:
        page, _, anchor = memory.DOCS.partition("#")
        headings = [
            line.lstrip("#").strip().lower().replace(" ", "-")
            for line in (ROOT / page).read_text(encoding="utf-8").splitlines()
            if line.startswith("#")
        ]
        self.assertIn(anchor, headings)

    def test_the_file_is_toml_with_only_its_keys(self) -> None:
        raw = tomllib.loads((ROOT / memory.FILE).read_text(encoding="utf-8"))
        self.assertLessEqual(set(raw), memory.KEYS)


class Alone(unittest.TestCase):
    def test_a_whole_build_builds_every_listed_module_alone(self) -> None:
        self.assertEqual(BUDGET.alone(), (DUAL, TAX))

    def test_a_partial_build_builds_alone_only_the_listed_modules_it_compiles(self) -> None:
        self.assertEqual(BUDGET.alone([LIGHT, TAX]), (TAX,))
        self.assertEqual(BUDGET.alone([LIGHT]), ())

    def test_the_limit_is_the_listed_peak_and_the_margin(self) -> None:
        self.assertEqual(BUDGET.limit(memory.Listed(TAX, 11000)), 12100)


class Sampler(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.place = Path(self.folder.name)

    def tearDown(self) -> None:
        self.folder.cleanup()

    def test_each_lean_process_gives_its_module_and_peak(self) -> None:
        proc = owl_testing.fake_proc(self.place / "proc", {TAX: 11000, LIGHT: 700})
        with memory.Sampler(proc) as sampler:
            pass
        self.assertTrue(sampler.available)
        self.assertEqual(sampler.peaks, {TAX: 11000, LIGHT: 700})

    def test_a_module_keeps_its_highest_peak(self) -> None:
        proc = owl_testing.fake_proc(self.place / "proc", {TAX: 9000})
        sampler = memory.Sampler(proc)
        sampler.read()
        status = next(proc.glob("1*/status"))
        status.write_text("VmHWM:\t 11264000 kB\n")
        sampler.read()
        status.write_text("VmHWM:\t 1024 kB\n")
        sampler.read()
        self.assertEqual(sampler.peaks, {TAX: 11000})

    def test_other_processes_and_folders_are_left_alone(self) -> None:
        proc = owl_testing.fake_proc(self.place / "proc", {TAX: 9000})
        lake = proc / "7"
        lake.mkdir()
        (lake / "comm").write_text("lake\n")
        (lake / "cmdline").write_bytes(b"lake\0build\0-o\0/w/.lake/build/lib/lean/OWL/A.olean\0")
        (lake / "status").write_text("VmHWM:\t 99999999 kB\n")
        server = proc / "8"
        server.mkdir()
        (server / "comm").write_text("lean\n")
        (server / "cmdline").write_bytes(b"lean\0--server\0")
        (server / "status").write_text("VmHWM:\t 99999999 kB\n")
        (proc / "9").mkdir()
        (proc / "net").mkdir()
        sampler = memory.Sampler(proc)
        sampler.read()
        self.assertEqual(sampler.peaks, {TAX: 9000})

    def test_without_proc_nothing_is_read(self) -> None:
        with memory.Sampler(self.place / "nothing") as sampler:
            pass
        self.assertFalse(sampler.available)
        self.assertEqual(sampler.peaks, {})

    def test_the_module_comes_from_the_compiled_file_lake_writes(self) -> None:
        def module(*arguments: str) -> str | None:
            return memory.compiled_module([part.encode() for part in arguments])

        written = "/work/.lake/build/lib/lean/OWL/Core/Date.olean"
        self.assertEqual(module("lean", "x.lean", "-o", written), "OWL/Core/Date.lean")
        relative = "./.lake/build/lib/lean/OWL/Core.olean"
        self.assertEqual(module("lean", "-o", relative, "-c", "x.c"), "OWL/Core.lean")
        self.assertIsNone(module("lean", "x.lean"))
        self.assertIsNone(module("lean", "x.lean", "-o"))
        self.assertIsNone(module("lean", "-o", "/work/out/OWL/Core.olean"))
        self.assertIsNone(module("lean", "-o", "/work/.lake/build/lib/lean/OWL/Core.ilean"))
        self.assertIsNone(module("lean", "-o", "/t/.lake/build/lib/lean/Init/Prelude.olean"))

    def test_the_peak_is_vmhwm_in_mib(self) -> None:
        self.assertEqual(memory.high_water("Name:\tlean\nVmHWM:\t 1048576 kB\n"), 1024)
        self.assertEqual(memory.high_water("VmHWM:\t 1536 kB\n"), 2)
        self.assertIsNone(memory.high_water("VmRSS:\t 1048576 kB\n"))
        self.assertIsNone(memory.high_water("VmHWM:\t 1048576 MB\n"))


class Lines(unittest.TestCase):
    def test_the_peaks_come_highest_first(self) -> None:
        self.assertEqual(
            memory.lines({LIGHT: 700, TAX: 11000, DUAL: 700}),
            [
                "The peak memory of each of the 3 modules the build compiled:",
                f" 10.74 GiB  {TAX}",
                f"  0.68 GiB  {DUAL}",
                f"  0.68 GiB  {LIGHT}",
            ],
        )

    def test_none_measured_says_why(self) -> None:
        self.assertIn("this machine has no /proc", memory.lines({}, available=False)[0])
        self.assertIn("No Lean process compiled a module", memory.lines({})[0])


class Judge(unittest.TestCase):
    def test_peaks_within_the_rules_pass(self) -> None:
        peaks = {LIGHT: 5120, TAX: 12100, DUAL: 5121}
        self.assertEqual(memory.judge(peaks, BUDGET), [])
        for own in (True, False):
            self.assertEqual(memory.within(peaks, BUDGET, own=own), [])

    def test_a_module_not_listed_over_the_budget_fails(self) -> None:
        [problem] = memory.judge({LIGHT: 6144}, BUDGET)
        self.assertTrue(
            problem.startswith(
                f"{LIGHT} took 6.00 GiB at its peak, more than the budget of 5.00 GiB that one "
                "module may take, so that 2 build at once on CI's runner. The cost is Lean's "
                "kernel comparing the long texts, such as quotes, in the values that the "
                "module's cases compare. A module over the budget waits for a maintainer"
            ),
            problem,
        )
        self.assertIn(memory.DOCS, problem)

    def test_a_listed_module_may_not_grow_past_its_peak_and_the_margin(self) -> None:
        [problem] = memory.judge({TAX: 12101}, BUDGET)
        self.assertIn(
            "more than the 10.74 GiB that tools/ci/memory.toml lists for it and the margin of "
            "10%: a module over the budget may not grow.",
            problem,
        )

    def test_a_listed_module_within_the_budget_must_leave_the_changes_own_list(self) -> None:
        peaks = {DUAL: 5120, TAX: 12000, LIGHT: 10}
        self.assertEqual(memory.judge(peaks, BUDGET), [])
        [said] = memory.within(peaks, BUDGET, own=True)
        self.assertEqual(
            said,
            f"{DUAL} took 5.00 GiB at its peak, within the budget of 5.00 GiB: take it off the "
            "list in tools/ci/memory.toml, which only shrinks.",
        )

    def test_only_the_pull_request_can_take_a_module_off_mains_list(self) -> None:
        [said] = memory.within({DUAL: 900}, BUDGET, own=False)
        self.assertEqual(
            said,
            f"{DUAL}, which main's tools/ci/memory.toml lists, took 0.88 GiB at its peak, within "
            "the budget of 5.00 GiB: the pull request must take it off the list in its own "
            "change, and its own build job fails until it does.",
        )

    def test_a_module_above_the_warning_is_named_with_its_peak_and_what_to_do(self) -> None:
        [said] = memory.early({LIGHT: 2561, "OWL/Core.lean": 2560}, WARNING)
        self.assertTrue(
            said.startswith(
                f"{LIGHT} took 2.50 GiB at its peak. That passes, since one module may take "
                "5.00 GiB, but it is above 2.50 GiB, where a build starts to warn. Prove each of "
                "its cases by `and_intros <;> rfl`"
            ),
            said,
        )
        self.assertIn("Leave every quote, note and gap text as it is.", said)
        self.assertIn("say so in the pull request", said)
        self.assertIn(memory.DOCS, said)
        self.assertEqual(memory.judge({LIGHT: 2561}, WARNING), [])

    def test_only_an_unlisted_module_within_the_budget_gets_the_early_warning(self) -> None:
        self.assertEqual(memory.early({LIGHT: 5121, TAX: 11000, DUAL: 3000}, WARNING), [])
        [said] = memory.early({LIGHT: 5120}, WARNING)
        self.assertIn(LIGHT, said)
        self.assertEqual(memory.early({LIGHT: 5120}, BUDGET), [])

    def test_the_guard_never_asks_to_cut_a_text(self) -> None:
        peaks = {LIGHT: 9000, TAX: 20000, DUAL: 900}
        said = " ".join(
            [
                *memory.judge(peaks, BUDGET),
                *memory.within(peaks, BUDGET, own=True),
                *memory.within(peaks, BUDGET, own=False),
                *memory.early({LIGHT: 4000}, WARNING),
            ]
        ).lower()
        for word in ("shorten", "cut", "fewer", "smaller", "remove", "delete", "trim"):
            self.assertNotIn(word, said)


if __name__ == "__main__":
    unittest.main()
