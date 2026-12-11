"""Tests for the review job, end to end against a fake of the GitHub CLI and a repository.

The repository is main: three merged cells whose cell.toml came on three days, each by
a pull request that the fake names, and .github/CODEOWNERS. Zedland and its law are
invented; JP and FR stand for cells of real places, with no law in them.
"""

from __future__ import annotations

import contextlib
import io
import os
import subprocess
import sys
import tempfile
import unittest
from collections.abc import Mapping
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import assignjob, assignments, claims, ids, world
from owllib.assignments import Account, Assignment
from owllib.gitdata import clean_environment
from owllib.tests import owl_github, owl_testing
from owllib.tests.owl_github import FakeGitHub, user

NOW = claims.parse_time(owl_github.NOW)
ZZ = "ZZ:labor.minimum-wage"
JP = "JP:labor.minimum-wage"
FR = "FR:labor.minimum-wage"
ADDED = (
    (ZZ, "2026-10-01T09:00:00Z", "keeper"),
    (JP, "2026-11-01T09:00:00Z", "ben"),
    (FR, "2026-11-15T09:00:00Z", "ana"),
)
IDS = {"ana": 101, "ben": 102, "cleo": 103, "keeper": 1}
FORM = (
    "### Before you ask\n\n- [X] I will.\n\n### Cell\n\n_No response_\n\n"
    "### Reader\n\n_No response_\n\n### Kind\n\n_No response_\n"
)
OWNERS = (
    "# Code owners.\n#\n# The maintainer: @named-in-a-comment\n\n"
    "*        @Keeper\n/tools/  @Keeper @lefttocodify/tooling\n"
)
EIGHT_DAYS_AGO = "2026-12-02T12:00:00Z"


def form(cell: str = "", reader: str = "", kind: str = "") -> str:
    """Return a request's body, as the review form writes it."""
    return (
        FORM.replace("### Cell\n\n_No response_", f"### Cell\n\n{cell or '_No response_'}")
        .replace("### Reader\n\n_No response_", f"### Reader\n\n{reader or '_No response_'}")
        .replace("### Kind\n\n_No response_", f"### Kind\n\n{kind or '_No response_'}")
    )


def commit_at(root: Path, files: Mapping[str, str | None], when: str) -> str:
    """Commit files with the author's and the committer's date set, and return the commit."""
    owl_testing.write(root, files)
    owl_testing.git(root, "add", "--all")
    dates = {"GIT_AUTHOR_DATE": when, "GIT_COMMITTER_DATE": when}
    owl_testing.git(root, "commit", "--quiet", "--no-verify", "-m", "merge", env=dates)
    return owl_testing.git(root, "rev-parse", "HEAD").strip()


def record_of(cell: str, number: int, kind: str = "cross-read") -> dict[str, str]:
    """Return the record of a review on main, as far as the job reads it."""
    path = f"{ids.cell_folder(cell)}/reviews/{number}/review.toml"
    return {path: f'cell = "{cell}"\nkind = "{kind}"\n'}


def load_jobs() -> object:
    """Import tools/ci/jobs.py, the entry point that the workflow runs."""
    sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "ci"))
    import jobs  # noqa: PLC0415  (it lives beside the tools, not in a package)

    return jobs


class Job(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = owl_testing.init(Path(self.folder.name) / "main")
        self.fake = FakeGitHub(account_ids=dict(IDS))
        commit_at(self.root, {".github/CODEOWNERS": OWNERS}, "2026-09-01T09:00:00Z")
        for number, (cell, when, author) in enumerate(ADDED, start=10):
            files = {f"{ids.cell_folder(cell)}/{ids.CELL_FILE}": f'id = "{cell}"\n'}
            sha = commit_at(self.root, files, when)
            merged = {
                "number": number,
                "merged_at": when,
                "user": user(author) | {"id": IDS[author]},
            }
            self.fake.commit_pulls[sha] = [merged]
        for login, number in IDS.items():
            self.fake.accounts[login] = {
                "login": login,
                "id": number,
                "created_at": "2024-01-01T00:00:00Z",
            }
        self.output: list[str] = []

    def tearDown(self) -> None:
        self.folder.cleanup()

    def run_job(self, *, invited: tuple[int, ...] = (101, 102, 103), dry_run: bool = False) -> int:
        return assignjob.run(
            self.fake.github(),
            self.root,
            bots=("github-actions[bot]",),
            invited=invited,
            now=NOW,
            dry_run=dry_run,
            write=self.output.append,
        )

    def request(self, author: str = "ana", body: str = FORM, **fields: str) -> int:
        """Open a review request from the form."""
        return self.fake.add_issue(
            assignments.TITLE, body=body, author=author, labels=["review"], **fields
        )

    def assign(self, number: int, cell: str, reader: str, at: str = EIGHT_DAYS_AGO) -> None:
        """Mark a request as assigned by the job, at a time."""
        self.fake.issues[number]["labels"].append({"name": assignments.ASSIGNED})
        made = Assignment(cell, "cross-read", Account(reader, IDS[reader]), claims.parse_time(at))
        self.fake.add_comment(number, f"Assigned.\n\n{assignments.marker(made)}", at=at)

    def marker(self, number: int) -> Assignment | None:
        """Return the assignment the job's last comment on an issue records."""
        match = assignments.MARKER_RE.search(self.fake.comments[number][-1]["body"])
        return assignments.read_marker(match[1]) if match else None


class Assigning(Job):
    def test_the_oldest_cell_of_real_law_goes_to_an_invited_reader(self) -> None:
        number = self.request("ana")
        self.assertEqual(self.run_job(), 0)
        self.assertEqual(self.fake.labels(number), {"review", assignments.ASSIGNED})
        self.assertEqual(self.fake.issues[number]["state"], "open")
        self.assertEqual(self.fake.comments[number][-1]["user"], owl_github.BOT)
        self.assertEqual(
            self.marker(number), Assignment(JP, "cross-read", Account("ana", 101), NOW)
        )
        self.assertEqual(self.output[0], f"assign: issue #{number}")
        self.assertEqual(self.output[-1], "1 actions")

    def test_the_comment_comes_before_the_labels(self) -> None:
        self.request("ana")
        self.run_job()
        paths = [call.arguments[3] for call in self.fake.writes()]
        self.assertTrue(paths[0].endswith("/comments"), paths)
        self.assertTrue(paths[1].endswith("/labels"), paths)

    def test_a_cell_the_reader_wrote_is_not_theirs_to_read(self) -> None:
        number = self.request("ben")
        self.run_job()
        self.assertEqual(self.marker(number).cell, FR)  # type: ignore[union-attr]

    def test_a_cell_the_reader_gave_up_is_not_given_again(self) -> None:
        old = self.request("cleo")
        self.assign(old, JP, "cleo", at="2026-11-20T12:00:00Z")
        self.fake.issues[old]["state"] = "closed"
        self.fake.issues[old]["labels"] = [{"name": "review"}, {"name": assignments.RELEASED}]
        number = self.request("cleo")
        self.run_job()
        self.assertEqual(self.marker(number).cell, FR)  # type: ignore[union-attr]

    def test_a_cell_with_a_cross_read_on_main_is_passed_over(self) -> None:
        commit_at(self.root, record_of(JP, 7), "2026-12-01T09:00:00Z")
        number = self.request("cleo")
        self.run_job()
        self.assertEqual(self.marker(number).cell, FR)  # type: ignore[union-attr]

    def test_with_every_cell_passed_over_the_reader_is_told_why(self) -> None:
        commit_at(self.root, record_of(JP, 7), "2026-12-01T09:00:00Z")
        number = self.request("ana")
        self.run_job()
        self.assertEqual(self.fake.labels(number), {"review", assignments.REFUSED})
        self.assertIn("no cell can be assigned to @ana now", self.fake.comments[number][-1]["body"])

    def test_a_maintainer_assigns_a_cell_of_zedland_by_hand(self) -> None:
        number = self.request("keeper", form(ZZ, "@ben"))
        self.run_job()
        self.assertEqual(
            self.marker(number), Assignment(ZZ, "cross-read", Account("ben", 102), NOW)
        )
        self.assertIn(
            "Assigned by @keeper: @ben cross-reads", self.fake.comments[number][-1]["body"]
        )

    def test_a_reader_who_is_not_invited_is_told_why(self) -> None:
        number = self.request("ana")
        query = f"repo:{owl_github.REPOSITORY} {assignjob.CELL_PULLS} author:ana"
        self.fake.searches[query] = [
            {"closed_at": when, "pull_request": {"merged_at": when}}
            for when in ("2026-10-01T09:00:00Z", "2026-11-01T09:00:00Z")
        ]
        self.run_job(invited=())
        self.assertEqual(self.fake.labels(number), {"review", assignments.REFUSED})
        self.assertEqual(self.fake.issues[number]["state_reason"], claims.NOT_PLANNED)
        comment = self.fake.comments[number][-1]["body"]
        self.assertIn("does not read yet which cells the export marks partial", comment)
        self.assertIn("for now, only invited accounts are", comment)

    def test_a_young_account_is_told_its_age(self) -> None:
        self.fake.accounts["ana"]["created_at"] = "2026-11-30T12:00:00Z"
        number = self.request("ana")
        self.run_job(invited=())
        self.assertIn("this one is 10 days old", self.fake.comments[number][-1]["body"])

    def test_a_dry_run_writes_nothing_and_prints_what_a_run_writes(self) -> None:
        number = self.request("ana")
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
                f"assign: issue #{number}",
                f"  comment: {' '.join(comment.split())}",
                f'  labels: adds "{assignments.ASSIGNED}"',
                "1 actions",
            ],
        )
        self.assertEqual(dry, [f"would {self.output[0]}", *self.output[1:]])

    def test_a_dry_run_says_why_it_would_refuse(self) -> None:
        commit_at(self.root, record_of(ZZ, 7), "2026-12-01T09:00:00Z")
        number = self.request("keeper", body=form(ZZ, "", "dual-model"))
        self.run_job(dry_run=True)
        self.assertEqual(
            self.output,
            [
                f"would refuse: issue #{number}",
                f"  comment: Refused: {ZZ} has a merged review already.",
                f'  labels: adds "{assignments.REFUSED}"',
                "  closes it, as not planned",
                "1 actions",
            ],
        )

    def test_nothing_waits(self) -> None:
        self.fake.add_issue("Something else", author="ana")
        self.assertEqual(self.run_job(), 0)
        self.assertEqual(self.output, ["nothing waits"])


class Lease(Job):
    def test_an_assignment_without_activity_lapses(self) -> None:
        number = self.request("ana", created_at=EIGHT_DAYS_AGO)
        self.assign(number, JP, "ana")
        self.run_job()
        self.assertEqual(self.fake.labels(number), {"review", assignments.EXPIRED})
        self.assertEqual(self.fake.issues[number]["state"], "closed")

    def test_a_commit_on_the_readers_pull_request_keeps_the_lease(self) -> None:
        number = self.request("ana", created_at=EIGHT_DAYS_AGO)
        self.assign(number, JP, "ana")
        files = [f"{ids.cell_folder(JP)}/reviews/{number}/review.toml"]
        self.fake.pulls.append(owl_github.pull(40, files=files, created=EIGHT_DAYS_AGO))
        self.fake.commit_dates[owl_github.head(40)] = "2026-12-09T12:00:00Z"
        self.run_job()
        self.assertEqual(self.fake.writes(), [])
        self.assertIn(assignments.ASSIGNED, self.fake.labels(number))

    def test_a_head_commit_is_read_only_where_it_dates_an_assignment(self) -> None:
        number = self.request("ana")
        self.assign(number, JP, "ana", at=owl_github.NOW)
        folder = f"{ids.cell_folder(JP)}/reviews/{number}"
        self.fake.pulls += [
            owl_github.pull(40, files=[f"{folder}/review.toml"]),
            owl_github.pull(41, author="ben", files=[f"{folder}/review.toml"]),
            owl_github.pull(42, files=[f"{ids.cell_folder(JP)}/Encoding.lean"]),
        ]
        self.fake.commit_dates[owl_github.head(40)] = owl_github.NOW
        self.run_job()
        read = [call.arguments[3] for call in self.fake.calls if "/commits/" in call.arguments[3]]
        self.assertEqual(read, [f"repos/{owl_github.REPOSITORY}/commits/{owl_github.head(40)}"])

    def test_without_an_assignment_no_pull_request_is_read(self) -> None:
        self.request("ana")
        self.fake.pulls.append(owl_github.pull(40))
        self.run_job()
        self.assertNotIn("pr list", [call.method for call in self.fake.calls])

    def test_one_whose_review_is_on_main_is_done(self) -> None:
        number = self.request("ana", created_at=EIGHT_DAYS_AGO)
        self.assign(number, JP, "ana")
        commit_at(self.root, record_of(JP, number), "2026-12-09T09:00:00Z")
        self.run_job()
        self.assertEqual(self.fake.issues[number]["state_reason"], claims.COMPLETED)

    def test_one_its_reader_closed_is_released(self) -> None:
        number = self.request("ana")
        self.assign(number, JP, "ana", at="2026-12-08T12:00:00Z")
        self.fake.issues[number]["state"] = "closed"
        self.run_job()
        self.assertEqual(self.fake.labels(number), {"review", assignments.RELEASED})


class Main(Job):
    def test_the_history_dates_each_cell(self) -> None:
        commit_at(self.root, record_of(JP, 7, "dual-model"), "2026-12-01T09:00:00Z")
        found = {cell.id: cell for cell in assignjob.merged_cells(self.root)}
        self.assertEqual(sorted(found), [FR, JP, ZZ])
        self.assertEqual(found[JP].added_at, claims.parse_time("2026-11-01T09:00:00Z"))
        self.assertEqual(found[JP].reviews, {"7": "dual-model"})
        self.assertIn(found[JP].commit, self.fake.commit_pulls)

    def test_a_shallow_checkout_is_refused(self) -> None:
        shallow = Path(self.folder.name) / "shallow"
        subprocess.run(
            ["git", "clone", "--quiet", "--depth", "1", self.root.as_uri(), str(shallow)],
            check=True,
            capture_output=True,
            env=clean_environment(),
        )
        with self.assertRaisesRegex(world.WorldError, "shallow"):
            assignjob.merged_cells(shallow)

    def test_the_maintainers_are_the_code_owners(self) -> None:
        self.assertEqual(assignjob.maintainers(self.root), frozenset({"keeper"}))
        self.assertEqual(assignjob.maintainers(Path(self.folder.name)), frozenset())


class Hostile(Job):
    def test_text_from_an_issue_never_reaches_a_commands_arguments(self) -> None:
        body = form("JP:labor.minimum-wage $(touch pwned)", "`id`; rm -rf /", "glance")
        number = self.request("keeper", body)
        self.run_job()
        self.assertIn(assignments.REFUSED, self.fake.labels(number))
        for call in self.fake.calls:
            for argument in call.arguments:
                self.assertNotIn("pwned", argument)
                self.assertNotIn("rm -rf", argument)

    def test_a_marker_written_by_the_reader_assigns_nothing(self) -> None:
        number = self.request("ana")
        self.fake.issues[number]["labels"].append({"name": assignments.ASSIGNED})
        forged = Assignment(FR, "cross-read", Account("ana", 101), NOW)
        self.fake.add_comment(number, assignments.marker(forged), author=user("ana"))
        other = self.request("ben")
        self.run_job()
        self.assertEqual(self.marker(other).cell, FR)  # type: ignore[union-attr]
        self.assertEqual(self.fake.labels(number), {"review", assignments.ASSIGNED})


class EntryPoint(unittest.TestCase):
    def test_it_needs_the_repository(self) -> None:
        jobs = load_jobs()
        output = io.StringIO()
        with (
            mock.patch.dict(os.environ, {"GITHUB_REPOSITORY": ""}),
            contextlib.redirect_stdout(output),
        ):
            status = jobs.main(["reviews", "--dry-run"])  # type: ignore[attr-defined]
        self.assertEqual(status, 1)
        self.assertIn("GITHUB_REPOSITORY is not set", output.getvalue())

    def test_it_writes_only_once_reviews_are_switched_on(self) -> None:
        jobs = load_jobs()
        for switch, dry_run in (("", True), ("off", True), ("on", False)):
            environment = {
                "GITHUB_REPOSITORY": owl_github.REPOSITORY,
                "OWL_REVIEWS": switch,
                "OWL_INVITED": "101, 102",
            }
            with (
                self.subTest(switch=switch),
                mock.patch.dict(os.environ, environment),
                mock.patch.object(assignjob, "run", return_value=0) as run,
                contextlib.redirect_stdout(io.StringIO()),
            ):
                self.assertEqual(jobs.main(["reviews"]), 0)  # type: ignore[attr-defined]
                self.assertEqual(run.call_args.kwargs["dry_run"], dry_run)
                self.assertEqual(run.call_args.kwargs["invited"], frozenset({101, 102}))

    def test_what_it_prints_is_never_a_workflow_command(self) -> None:
        jobs = load_jobs()
        environment = {"GITHUB_REPOSITORY": owl_github.REPOSITORY, "OWL_REVIEWS": ""}
        output = io.StringIO()

        def run(*_: object, **__: object) -> int:
            print("  comment: Refused: ::error::x")
            return 0

        with (
            mock.patch.dict(os.environ, environment),
            mock.patch.object(assignjob, "run", side_effect=run),
            contextlib.redirect_stdout(output),
        ):
            self.assertEqual(jobs.main(["reviews"]), 0)  # type: ignore[attr-defined]
        lines = output.getvalue().splitlines()
        token = lines[1].removeprefix("::stop-commands::")
        self.assertRegex(token, r"\A[0-9a-f]{32}\Z")
        self.assertEqual(lines[2:], ["  comment: Refused: ::error::x", f"::{token}::"])

    def test_it_trusts_the_accounts_the_variable_lists(self) -> None:
        jobs = load_jobs()
        environment = {
            "GITHUB_REPOSITORY": owl_github.REPOSITORY,
            "OWL_REVIEWS": "on",
            "OWL_CLAIM_BOTS": "owl-app[bot]",
        }
        with (
            mock.patch.dict(os.environ, environment),
            mock.patch.object(assignjob, "run", return_value=0) as run,
            contextlib.redirect_stdout(io.StringIO()),
        ):
            self.assertEqual(jobs.main(["reviews"]), 0)  # type: ignore[attr-defined]
        self.assertEqual(run.call_args.kwargs["bots"], ("owl-app[bot]",))

    def test_the_invited_accounts_are_numeric_ids(self) -> None:
        jobs = load_jobs()
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            found = jobs.invited({"OWL_INVITED": " 101,102\n ana 1.5 ٣ 7 "})  # type: ignore[attr-defined]
        self.assertEqual(found, frozenset({101, 102, 7}))
        for token in ("ana", "1.5", "٣"):
            self.assertIn(f"'{token}'", output.getvalue())


if __name__ == "__main__":
    unittest.main()
