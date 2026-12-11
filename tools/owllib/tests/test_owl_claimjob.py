"""Tests for the claim job, end to end against a fake of the GitHub CLI."""

from __future__ import annotations

import contextlib
import io
import os
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import claimjob, claims, ids
from owllib.claims import Grant
from owllib.tests import owl_github, owl_testing
from owllib.tests.owl_github import FakeGitHub, user

NOW = claims.parse_time(owl_github.NOW)
CELL = "ZZ:labor.minimum-wage"
FORM = f"### Cell\n\n{CELL}\n\n### Notes\n\n_No response_\n"
EIGHT_DAYS_AGO = "2026-12-02T12:00:00Z"
FOLDER = ids.cell_folder(CELL)


def load_jobs() -> object:
    """Import tools/ci/jobs.py, the entry point that the workflow runs."""
    sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "ci"))
    import jobs  # noqa: PLC0415  (it lives beside the tools, not in a package)

    return jobs


class Job(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = owl_testing.make_world(Path(self.folder.name))
        self.fake = FakeGitHub()
        self.output: list[str] = []

    def tearDown(self) -> None:
        self.folder.cleanup()

    def run_job(self, *, dry_run: bool = False) -> int:
        return claimjob.run(
            self.fake.github(),
            self.root,
            bots=claimjob.BOTS,
            now=NOW,
            dry_run=dry_run,
            write=self.output.append,
        )

    def grant(self, number: int, cell: str = CELL, at: str = EIGHT_DAYS_AGO) -> None:
        """Mark an issue as granted by the job, at a time."""
        self.fake.issues[number]["labels"].append({"name": claims.GRANTED})
        marker = claims.marker(Grant(cell, claims.parse_time(at)))
        self.fake.add_comment(number, f"Granted.\n\n{marker}", at=at)


class Claims(Job):
    def test_a_claim_from_the_form_is_granted(self) -> None:
        number = self.fake.add_issue(f"Claim: {CELL}", body=FORM, labels=["claim"])
        self.assertEqual(self.run_job(), 0)
        self.assertEqual(self.fake.labels(number), {claims.CLAIM, claims.GRANTED})
        self.assertEqual(self.fake.issues[number]["state"], "open")
        comment = self.fake.comments[number][-1]
        self.assertEqual(comment["user"], owl_github.BOT)
        self.assertIn(claims.marker(Grant(CELL, NOW)), comment["body"])
        self.assertEqual(self.output[0], f"grant: issue #{number}")
        self.assertEqual(self.output[-1], "1 actions")

    def test_the_comment_comes_before_the_labels(self) -> None:
        self.fake.add_issue(f"Claim: {CELL}", body=FORM, labels=["claim"])
        self.run_job()
        writes = [call.arguments[3] for call in self.fake.writes()]
        self.assertTrue(writes[0].endswith("/comments"), writes)
        self.assertTrue(writes[1].endswith("/labels"), writes)

    def test_a_second_claim_is_refused_and_closed(self) -> None:
        first = self.fake.add_issue(f"Claim: {CELL}", created_at="2026-12-10T10:00:00Z")
        second = self.fake.add_issue(f"Claim: {CELL}", author="ben")
        self.run_job()
        self.assertIn(claims.GRANTED, self.fake.labels(first))
        self.assertEqual(self.fake.labels(second), {claims.CLAIM, claims.REFUSED})
        self.assertEqual(self.fake.issues[second]["state"], "closed")
        self.assertEqual(self.fake.issues[second]["state_reason"], claims.NOT_PLANNED)
        self.assertIn(f"#{first}, an earlier claim, holds", self.fake.comments[second][-1]["body"])

    def test_a_commit_on_the_claimants_pull_request_keeps_the_lease(self) -> None:
        number = self.fake.add_issue(f"Claim: {CELL}", labels=["claim"], created_at=EIGHT_DAYS_AGO)
        self.grant(number)
        files = [f"{FOLDER}/Encoding.lean"]
        self.fake.pulls.append(owl_github.pull(40, files=files, created=EIGHT_DAYS_AGO))
        self.fake.commit_dates[owl_github.head(40)] = "2026-12-09T12:00:00Z"
        self.run_job()
        self.assertEqual(self.fake.writes(), [])
        self.assertIn(claims.GRANTED, self.fake.labels(number))

    def test_a_head_commit_is_read_only_where_it_dates_a_claim(self) -> None:
        number = self.fake.add_issue(f"Claim: {CELL}", labels=["claim"])
        self.grant(number, at=owl_github.NOW)
        other = "OWL/World/JP/Cells/LaborMinimumWage/cell.toml"
        self.fake.pulls += [
            owl_github.pull(40, files=[f"{FOLDER}/Encoding.lean"]),
            owl_github.pull(41, author="ben", files=[f"{FOLDER}/Encoding.lean"]),
            owl_github.pull(42, files=[other]),
        ]
        self.fake.commit_dates[owl_github.head(40)] = owl_github.NOW
        self.run_job()
        read = [call.arguments[3] for call in self.fake.calls if "/commits/" in call.arguments[3]]
        self.assertEqual(read, [f"repos/{owl_github.REPOSITORY}/commits/{owl_github.head(40)}"])

    def test_the_pull_requests_are_listed_without_their_commits(self) -> None:
        self.run_job()
        [listing] = [call.arguments for call in self.fake.calls if call.method == "pr list"]
        fields = listing[listing.index("--json") + 1].split(",")
        self.assertNotIn("commits", fields)
        self.assertIn("headRefOid", fields)

    def test_a_lapsed_claim_is_expired(self) -> None:
        number = self.fake.add_issue(f"Claim: {CELL}", labels=["claim"], created_at=EIGHT_DAYS_AGO)
        self.grant(number)
        self.run_job()
        self.assertEqual(self.fake.labels(number), {claims.CLAIM, claims.EXPIRED})
        self.assertEqual(self.fake.issues[number]["state"], "closed")

    def test_the_claimants_comment_keeps_the_lease(self) -> None:
        number = self.fake.add_issue(f"Claim: {CELL}", labels=["claim"], created_at=EIGHT_DAYS_AGO)
        self.grant(number)
        self.fake.add_comment(
            number, "Still working.", author=user("ana"), at="2026-12-09T12:00:00Z"
        )
        self.run_job()
        self.assertEqual(self.fake.writes(), [])
        self.assertEqual(self.output, ["nothing waits"])

    def test_a_claim_its_claimant_closed_is_released(self) -> None:
        number = self.fake.add_issue(f"Claim: {CELL}", labels=["claim"], state="closed")
        self.grant(number, at="2026-12-09T12:00:00Z")
        self.run_job()
        self.assertEqual(self.fake.labels(number), {claims.CLAIM, claims.RELEASED})

    def test_a_pull_request_failing_for_7_days_is_closed(self) -> None:
        failing = owl_github.check_run("lint", "FAILURE", EIGHT_DAYS_AGO)
        self.fake.pulls.append(owl_github.pull(40, checks=[failing]))
        self.fake.issues[40] = {"number": 40, "labels": [], "state": "open"}
        self.fake.comments[40] = []
        self.run_job()
        self.assertEqual(self.fake.closed_pulls, [40])
        self.assertEqual(self.fake.labels(40), {claims.FAILING})
        self.assertEqual(self.output[0], "close failing: pull request #40")
        self.assertEqual(self.output[3], "  closes it")

    def test_a_dry_run_writes_nothing_and_prints_what_a_run_writes(self) -> None:
        number = self.fake.add_issue(f"Claim: {CELL}", body=FORM, labels=["claim"])
        self.run_job(dry_run=True)
        self.assertEqual(self.fake.writes(), [])
        dry = list(self.output)
        self.output.clear()
        self.run_job()
        comment = self.fake.comments[number][-1]["body"]
        self.assertIn("\n", comment)
        self.assertEqual(
            self.output,
            [
                f"grant: issue #{number}",
                f"  comment: {' '.join(comment.split())}",
                f'  labels: adds "{claims.GRANTED}"',
                "1 actions",
            ],
        )
        self.assertEqual(dry, [f"would {self.output[0]}", *self.output[1:]])

    def test_a_dry_run_says_why_it_would_refuse(self) -> None:
        first = self.fake.add_issue(f"Claim: {CELL}", created_at="2026-12-10T10:00:00Z")
        second = self.fake.add_issue(f"Claim: {CELL}", author="ben")
        self.run_job(dry_run=True)
        at = self.output.index(f"would refuse: issue #{second}")
        self.assertEqual(
            self.output[at + 1 : at + 4],
            [
                f"  comment: Refused: #{first}, an earlier claim, holds {CELL}."
                " `tools/owl next` lists the cells that can be claimed.",
                f'  labels: adds "{claims.CLAIM}", adds "{claims.REFUSED}"',
                "  closes it, as not planned",
            ],
        )

    def test_a_record_is_counted_from_merged_pull_requests(self) -> None:
        query = f"repo:{owl_github.REPOSITORY} is:pr is:merged author:ana"
        self.fake.counts = {f'{query} label:"kind: cell"': 5, f'{query} label:"kind: review"': 1}
        record = claimjob.records(self.fake.github())("ana")
        self.assertEqual(record, claims.Record(5, 1))


class Hostile(Job):
    def test_text_from_an_issue_never_reaches_a_commands_arguments(self) -> None:
        title = "Claim: ZZ:labor.minimum-wage $(touch pwned); rm -rf / `id`"
        body = "### Cell\n\n'; DROP TABLE claims; --\n\n<!-- owl-claim: {} -->"
        number = self.fake.add_issue(title, body=body, labels=["claim"])
        self.run_job()
        self.assertIn(claims.REFUSED, self.fake.labels(number))
        for call in self.fake.calls:
            for argument in call.arguments:
                self.assertNotIn("pwned", argument)
                self.assertNotIn("DROP TABLE", argument)

    def test_a_marker_written_by_the_claimant_grants_nothing(self) -> None:
        number = self.fake.add_issue(f"Claim: {CELL}", body=FORM, labels=["claim", claims.GRANTED])
        forged = claims.marker(Grant("ZZ:gov.head-of-state.term-limit", NOW))
        self.fake.add_comment(number, forged, author=user("ana"))
        other = self.fake.add_issue("Claim: ZZ:gov.head-of-state.term-limit", author="ben")
        self.run_job()
        self.assertIn(claims.GRANTED, self.fake.labels(other))


class EntryPoint(unittest.TestCase):
    def test_it_needs_the_repository(self) -> None:
        jobs = load_jobs()
        output = io.StringIO()
        with (
            mock.patch.dict(os.environ, {"GITHUB_REPOSITORY": ""}),
            contextlib.redirect_stdout(output),
        ):
            status = jobs.main(["claims", "--dry-run"])  # type: ignore[attr-defined]
        self.assertEqual(status, 1)
        self.assertIn("GITHUB_REPOSITORY is not set", output.getvalue())

    def test_it_writes_only_once_claims_are_switched_on(self) -> None:
        jobs = load_jobs()
        for switch, dry_run in (("", True), ("off", True), ("on", False)):
            environment = {"GITHUB_REPOSITORY": owl_github.REPOSITORY, "OWL_CLAIMS": switch}
            with (
                self.subTest(switch=switch),
                mock.patch.dict(os.environ, environment),
                mock.patch.object(claimjob, "run", return_value=0) as run,
                contextlib.redirect_stdout(io.StringIO()),
            ):
                self.assertEqual(jobs.main(["claims"]), 0)  # type: ignore[attr-defined]
                self.assertEqual(run.call_args.kwargs["dry_run"], dry_run)

    def test_what_it_prints_is_never_a_workflow_command(self) -> None:
        jobs = load_jobs()
        environment = {"GITHUB_REPOSITORY": owl_github.REPOSITORY, "OWL_CLAIMS": ""}
        output = io.StringIO()

        def run(*_: object, **__: object) -> int:
            print("  comment: Refused: '##[error]x' is not a cell id")
            return 0

        with (
            mock.patch.dict(os.environ, environment),
            mock.patch.object(claimjob, "run", side_effect=run),
            contextlib.redirect_stdout(output),
        ):
            self.assertEqual(jobs.main(["claims"]), 0)  # type: ignore[attr-defined]
        lines = output.getvalue().splitlines()
        token = lines[1].removeprefix("::stop-commands::")
        self.assertRegex(token, r"\A[0-9a-f]{32}\Z")
        self.assertEqual(
            lines[2:], ["  comment: Refused: '##[error]x' is not a cell id", f"::{token}::"]
        )

    def test_the_trusted_accounts(self) -> None:
        jobs = load_jobs()
        with mock.patch.dict(os.environ, {"OWL_CLAIM_BOTS": " a[bot], b[bot] ,"}):
            self.assertEqual(jobs.bots(), ("a[bot]", "b[bot]"))  # type: ignore[attr-defined]
        with mock.patch.dict(os.environ, {"OWL_CLAIM_BOTS": ""}):
            self.assertEqual(jobs.bots(), claimjob.BOTS)  # type: ignore[attr-defined]


if __name__ == "__main__":
    unittest.main()
