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
        self.root = owl_testing.make_world(Path(self.folder.name), guides=["ZZ", "ZZ/harbour"])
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

    def passed(self) -> list[dict[str, object]]:
        """Return every check that branch protection requires, passed, as the rollup gives."""
        runs = [
            owl_github.check_run(name, "SUCCESS", EIGHT_DAYS_AGO)
            for name in claims.REQUIRED
            if name != "verdict"
        ]
        return [*runs, owl_github.status("verdict", "SUCCESS", EIGHT_DAYS_AGO)]

    def test_a_ready_pull_request_with_its_checks_passed_keeps_the_claim(self) -> None:
        old = "2026-10-01T12:00:00Z"
        number = self.fake.add_issue(f"Claim: {CELL}", labels=["claim"], created_at=old)
        self.grant(number, at=old)
        files = [f"{FOLDER}/Encoding.lean"]
        self.fake.pulls.append(owl_github.pull(40, files=files, checks=self.passed()))
        self.fake.commit_dates[owl_github.head(40)] = old
        self.run_job()
        self.assertEqual(self.fake.writes(), [])
        self.assertIn(claims.GRANTED, self.fake.labels(number))

    def test_a_draft_is_read_for_when_it_went_back_to_draft(self) -> None:
        old = "2026-10-01T12:00:00Z"
        number = self.fake.add_issue(f"Claim: {CELL}", labels=["claim"], created_at=old)
        self.grant(number, at=old)
        files = [f"{FOLDER}/Encoding.lean"]
        self.fake.pulls += [
            owl_github.pull(40, files=files, checks=self.passed(), draft=True),
            owl_github.pull(41, author="ben", files=files, draft=True),
        ]
        self.fake.commit_dates[owl_github.head(40)] = old
        self.fake.events[40] = [
            owl_github.event("ready_for_review", "2026-11-01T12:00:00Z"),
            owl_github.event("convert_to_draft", "2026-11-20T12:00:00Z"),
            owl_github.event("convert_to_draft", "2026-12-07T12:00:00Z"),
            owl_github.event("labeled", "2026-12-09T12:00:00Z"),
        ]
        self.run_job()
        self.assertEqual(self.fake.writes(), [])
        events = [
            argument
            for call in self.fake.calls
            for argument in call.arguments
            if argument.endswith("/events")
        ]
        self.assertEqual(events, [f"repos/{owl_github.REPOSITORY}/issues/40/events"])
        self.fake.events[40] = self.fake.events[40][:2]
        self.run_job()
        self.assertEqual(self.fake.labels(number), {claims.CLAIM, claims.EXPIRED})
        comment = self.fake.comments[number][-1]["body"]
        self.assertIn("7 days have passed since 2026-11-20, when your pull request", comment)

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


class Rollup(unittest.TestCase):
    def test_a_check_run(self) -> None:
        cases = {
            "SUCCESS": (False, True),
            "NEUTRAL": (False, True),
            "SKIPPED": (False, True),
            "FAILURE": (True, False),
            "TIMED_OUT": (True, False),
            "STARTUP_FAILURE": (True, False),
            "CANCELLED": (False, False),
            "ACTION_REQUIRED": (False, False),
        }
        for conclusion, (failed, passed) in cases.items():
            with self.subTest(conclusion=conclusion):
                check = claimjob.check_from(
                    owl_github.check_run("lint", conclusion, EIGHT_DAYS_AGO)
                )
                self.assertEqual(
                    (check.failed, check.passed, check.running), (failed, passed, False)
                )
                self.assertEqual(check.completed_at, claims.parse_time(EIGHT_DAYS_AGO))

    def test_a_check_run_that_has_not_completed(self) -> None:
        check = claimjob.check_from(owl_github.running("build"))
        self.assertEqual((check.failed, check.passed, check.running), (False, False, True))
        self.assertIsNone(check.completed_at)

    def test_a_commit_status(self) -> None:
        cases = {
            "SUCCESS": (False, True, False),
            "FAILURE": (True, False, False),
            "ERROR": (True, False, False),
            "PENDING": (False, False, True),
            "EXPECTED": (False, False, True),
        }
        for state, expected in cases.items():
            with self.subTest(state=state):
                check = claimjob.check_from(owl_github.status("verdict", state, EIGHT_DAYS_AGO))
                self.assertEqual(check.name, "verdict")
                self.assertEqual((check.failed, check.passed, check.running), expected)

    def test_a_draft(self) -> None:
        self.assertTrue(claimjob.pull_from(owl_github.pull(40, draft=True)).draft)
        self.assertFalse(claimjob.pull_from(owl_github.pull(40)).draft)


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


class Invited(Job):
    def test_only_an_invited_account_is_granted(self) -> None:
        self.fake.account_ids.update({"ana": 11, "ben": 22})
        ana = self.fake.add_issue(f"Claim: {CELL}", body=FORM, labels=["claim"])
        ben = self.fake.add_issue("Claim: ZZ:gov.head-of-state.term-limit", author="ben")
        status = claimjob.run(
            self.fake.github(),
            self.root,
            bots=claimjob.BOTS,
            now=NOW,
            dry_run=False,
            invited=frozenset({11}),
            write=self.output.append,
        )
        self.assertEqual(status, 0)
        self.assertEqual(self.fake.labels(ana), {claims.CLAIM, claims.GRANTED})
        self.assertEqual(self.fake.labels(ben), {claims.CLAIM, claims.REFUSED})
        self.assertEqual(self.fake.issues[ben]["state"], "closed")
        self.assertIn("@ben is not one", self.fake.comments[ben][-1]["body"])

    def test_the_authors_id_is_read_from_the_issue(self) -> None:
        self.fake.account_ids["ana"] = 11
        number = self.fake.add_issue(f"Claim: {CELL}")
        self.assertEqual(claimjob.issue_from(self.fake.issues[number]).author_id, 11)
        for given in (None, "11", True, -3):
            with self.subTest(given=given):
                data = {**self.fake.issues[number], "user": {"login": "ana", "id": given}}
                self.assertEqual(claimjob.issue_from(data).author_id, 0)


class TrustedAccounts(Job):
    """OWL_CLAIM_BOTS: the bot accounts whose grant comments the job trusts."""

    APP = "owl-app[bot]"
    A_DAY_AGO = "2026-12-09T12:00:00Z"

    def granted_by_the_app(self) -> tuple[int, int]:
        """Open a claim that the App's account granted a day ago, then one on the same cell."""
        first = self.fake.add_issue(
            f"Claim: {CELL}", body=FORM, labels=[claims.CLAIM, claims.GRANTED]
        )
        marker = claims.marker(Grant(CELL, claims.parse_time(self.A_DAY_AGO)))
        self.fake.add_comment(
            first,
            f"Granted.\n\n{marker}",
            author={"login": self.APP, "type": "Bot"},
            at=self.A_DAY_AGO,
        )
        second = self.fake.add_issue(f"Claim: {CELL}", body=FORM, author="ben")
        return first, second

    def run_trusting(self, bots: tuple[str, ...]) -> None:
        status = claimjob.run(
            self.fake.github(),
            self.root,
            bots=bots,
            now=NOW,
            dry_run=False,
            write=self.output.append,
        )
        self.assertEqual(status, 0)

    def test_a_listed_bots_grant_holds_its_cell(self) -> None:
        first, second = self.granted_by_the_app()
        self.run_trusting((self.APP, *claimjob.BOTS))
        self.assertEqual(self.fake.labels(second), {claims.CLAIM, claims.REFUSED})
        self.assertIn(
            f"#{first}, an earlier claim, holds {CELL}", self.fake.comments[second][-1]["body"]
        )
        self.assertEqual(self.fake.labels(first), {claims.CLAIM, claims.GRANTED})

    def test_the_list_replaces_the_workflows_own_account(self) -> None:
        _, second = self.granted_by_the_app()
        self.run_trusting(claimjob.BOTS)
        self.assertEqual(self.fake.labels(second), {claims.CLAIM, claims.GRANTED})

    def test_a_listed_account_that_is_not_a_bot_is_not_trusted(self) -> None:
        first, second = self.granted_by_the_app()
        self.fake.comments[first][-1]["user"] = {"login": self.APP, "type": "User"}
        self.run_trusting((self.APP,))
        self.assertEqual(self.fake.labels(second), {claims.CLAIM, claims.GRANTED})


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
        for switch, dry_run in (("", True), ("off", True), ("on", False), ("invited", False)):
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

    def test_invited_opens_claims_to_the_listed_accounts_only(self) -> None:
        jobs = load_jobs()
        cases = (("invited", frozenset({11, 22})), ("on", None), ("", None))
        for switch, expected in cases:
            environment = {
                "GITHUB_REPOSITORY": owl_github.REPOSITORY,
                "OWL_CLAIMS": switch,
                "OWL_INVITED": "11, 22 x",
            }
            output = io.StringIO()
            with (
                self.subTest(switch=switch),
                mock.patch.dict(os.environ, environment),
                mock.patch.object(claimjob, "run", return_value=0) as run,
                contextlib.redirect_stdout(output),
            ):
                self.assertEqual(jobs.main(["claims"]), 0)  # type: ignore[attr-defined]
                self.assertEqual(run.call_args.kwargs["invited"], expected)
                said = "claims are open only to the 2 accounts that OWL_INVITED lists"
                self.assertEqual(said in output.getvalue(), expected is not None)

    def test_the_trusted_accounts(self) -> None:
        jobs = load_jobs()
        with mock.patch.dict(os.environ, {"OWL_CLAIM_BOTS": " a[bot], b[bot] ,"}):
            self.assertEqual(jobs.bots(), ("a[bot]", "b[bot]"))  # type: ignore[attr-defined]
        with mock.patch.dict(os.environ, {"OWL_CLAIM_BOTS": ""}):
            self.assertEqual(jobs.bots(), claimjob.BOTS)  # type: ignore[attr-defined]

    def test_the_claim_job_trusts_the_accounts_the_variable_lists(self) -> None:
        jobs = load_jobs()
        for listed, expected in (
            ("owl-app[bot], github-actions[bot]", ("owl-app[bot]", "github-actions[bot]")),
            ("", claimjob.BOTS),
        ):
            environment = {
                "GITHUB_REPOSITORY": owl_github.REPOSITORY,
                "OWL_CLAIMS": "on",
                "OWL_CLAIM_BOTS": listed,
            }
            with (
                self.subTest(listed=listed),
                mock.patch.dict(os.environ, environment),
                mock.patch.object(claimjob, "run", return_value=0) as run,
                contextlib.redirect_stdout(io.StringIO()),
            ):
                self.assertEqual(jobs.main(["claims"]), 0)  # type: ignore[attr-defined]
                self.assertEqual(run.call_args.kwargs["bots"], expected)


def workflow_step(command: str) -> str:
    """Return the text of the step of claims.yml that runs a command of jobs.py."""
    text = (owl_testing.TOOLS.parent / ".github" / "workflows" / "claims.yml").read_text(
        encoding="utf-8"
    )
    run = f"run: python3 tools/ci/jobs.py {command}"
    steps = [
        step
        for step in text.split("\n      - name: ")
        if run in (line.strip() for line in step.splitlines())
    ]
    if len(steps) != 1:
        raise AssertionError(f"claims.yml has {len(steps)} steps that run jobs.py {command}")
    return steps[0]


class Workflow(unittest.TestCase):
    def test_the_claim_step_is_given_the_invited_accounts(self) -> None:
        self.assertIn("OWL_INVITED: ${{ vars.OWL_INVITED }}", workflow_step("claims"))
        self.assertIn("OWL_CLAIMS: ${{ vars.OWL_CLAIMS }}", workflow_step("claims"))
        self.assertIn("OWL_INVITED: ${{ vars.OWL_INVITED }}", workflow_step("reviews"))

    def test_both_jobs_are_given_the_trusted_accounts(self) -> None:
        for command in ("claims", "reviews"):
            with self.subTest(command=command):
                self.assertIn("OWL_CLAIM_BOTS: ${{ vars.OWL_CLAIM_BOTS }}", workflow_step(command))


if __name__ == "__main__":
    unittest.main()
