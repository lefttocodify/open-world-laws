"""ci.yml and daily.yml, read as text: main is built once per merge, and checked whole each day.

The daily check runs the build job's commands on main, since a push to main no longer
does (docs/ci.md). Nothing else would say so if a step were added to one of the two
workflows and not to the other.
"""

from __future__ import annotations

import re
import unittest
from pathlib import Path

WORKFLOWS = Path(__file__).resolve().parents[3] / ".github" / "workflows"
RUN_RE = re.compile(r"^        run: (?:>-\n)?((?:.+\n)(?: {10}.+\n)*)", re.MULTILINE)
JOBS = "python3 tools/ci/jobs.py "


def jobs_of(name: str) -> dict[str, str]:
    """Return the text of each job of a workflow, by its key, without the comments."""
    whole = (WORKFLOWS / name).read_text(encoding="utf-8")
    text = "".join(
        line for line in whole.splitlines(keepends=True) if not line.lstrip().startswith("#")
    )
    _, _, body = text.partition("\njobs:\n")
    parts = re.split(r"^  ([a-z]+):\n", body, flags=re.MULTILINE)
    return dict(zip(parts[1::2], parts[2::2], strict=True))


def commands(job: str) -> list[str]:
    """Return the commands of jobs.py that a job runs, each on one line, in order."""
    found = [" ".join(match[1].split()) for match in RUN_RE.finditer(job)]
    return [command for command in found if command.startswith(JOBS)]


class DailyCheck(unittest.TestCase):
    def setUp(self) -> None:
        self.build = jobs_of("ci.yml")["build"]
        self.daily = jobs_of("daily.yml")

    def test_a_push_to_main_does_not_run_the_build_job(self) -> None:
        self.assertIn("\n    if: github.event_name != 'push'\n", self.build)

    def test_the_daily_check_runs_the_build_jobs_commands_on_a_whole_plan(self) -> None:
        plan = f"{JOBS}plan "
        daily = commands(self.daily["whole"])
        built = commands(self.build)
        self.assertEqual(
            [command for command in daily if not command.startswith(plan)],
            [command for command in built if not command.startswith(plan)],
        )
        self.assertEqual(
            [command.removeprefix(JOBS).split()[0] for command in daily],
            ["image", "plan", "build", "recheck", "data"],
        )
        self.assertIn(
            f'{plan}--out "$RUNNER_TEMP/plan" --full "the daily check of main"',
            daily,
        )
        for job in (self.build, self.daily["whole"]):
            self.assertIn("owl-build lake exe owl-audit lint", job)

    def test_no_job_of_the_daily_check_has_a_required_checks_name(self) -> None:
        required = {*jobs_of("ci.yml"), *jobs_of("image.yml"), "verdict"}
        self.assertTrue({"lint", "test", "build", "commits", "check", "image"} <= required)
        self.assertEqual(set(self.daily) & required, set())
        for key, job in self.daily.items():
            self.assertIn(f"    name: {key}\n", job)


if __name__ == "__main__":
    unittest.main()
