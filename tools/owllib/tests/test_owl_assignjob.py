"""Tests for the review job, end to end against a fake of the GitHub CLI and a repository.

The repository is main: three merged cells whose cell.toml came on three days, each by
a pull request that the fake names, and .github/CODEOWNERS. Zedland and its law are
invented; JP and FR stand for cells of real places, with no law in them. Where a test
gives the job a ledger, it is the ledger's files as the trusted stage writes them.
"""

from __future__ import annotations

import contextlib
import io
import itertools
import os
import subprocess
import sys
import tempfile
import unittest
from collections.abc import Mapping
from pathlib import Path
from typing import Any
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import assignjob, assignments, claims, ids, ledger, world
from owllib.assignments import Account, Assignment
from owllib.gitdata import clean_environment
from owllib.tests import owl_github, owl_testing
from owllib.tests.owl_github import FakeGitHub, user

NOW = claims.parse_time(owl_github.NOW)
ZZ = "ZZ:labor.minimum-wage"
JP = "JP:labor.minimum-wage"
FR = "FR:labor.minimum-wage"
DE = "DE:labor.minimum-wage"
IT = "IT:labor.minimum-wage"
ADDED = (
    (ZZ, "2026-10-01T09:00:00Z", "keeper"),
    (JP, "2026-11-01T09:00:00Z", "ben"),
    (FR, "2026-11-15T09:00:00Z", "ana"),
)
IDS = {"ana": 101, "ben": 102, "cleo": 103, "dora": 104, "keeper": 1}
FORM = (
    "### Before you ask\n\n- [X] I will.\n\n### Cell\n\n_No response_\n\n"
    "### Reader\n\n_No response_\n\n### Kind\n\n_No response_\n"
)
OWNERS = (
    "# Code owners.\n#\n# The maintainer: @named-in-a-comment\n\n"
    "*        @Keeper\n/tools/  @Keeper @lefttocodify/tooling\n"
)
EIGHT_DAYS_AGO = "2026-12-02T12:00:00Z"
YESTERDAY = "2026-12-09T12:00:00Z"
TEXTS = "82fc4de1e09ea3b97150933a5ac86d7c1c0a1284"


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


def load_jobs() -> Any:  # noqa: ANN401  (a module the tests import by path)
    """Import tools/ci/jobs.py, the entry point that the workflow runs."""
    sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "ci"))
    import jobs  # noqa: PLC0415  (it lives beside the tools, not in a package)

    return jobs


class Ledger:
    """The ledger's files of cells, built merge by merge as the trusted stage records them."""

    def __init__(self) -> None:
        self.files: dict[str, dict[str, Any]] = {}
        self.commits = itertools.count(1)

    def merge(  # noqa: PLR0913  (each is one field of the credit)
        self,
        cell: str,
        change: str | None,
        when: str,
        role: str,
        login: str,
        *,
        model: str | None = None,
        maintainer: bool = False,
    ) -> str:
        """Record a merge of a cell that credits one account, and return its commit."""
        commit = f"{next(self.commits):040x}"
        account = ledger.Account(IDS[login], login)
        credit = ledger.Credit(role, account, None, model, maintainer)
        done = ledger.Merge(cell, change, commit, when, TEXTS, (credit,), settles=True)
        path = ledger.path_for(cell)
        self.files[path] = ledger.record(self.files.get(path), done)
        return commit

    def main(self) -> Ledger:
        """Record main's three cells, each new by the account that opened its pull request."""
        for cell, when, author in ADDED:
            self.merge(cell, ledger.NEW, when, "author", author)
        return self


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

    def run_job(
        self,
        *,
        invited: tuple[int, ...] = (),
        dry_run: bool = False,
        files: Mapping[str, Mapping[str, Any]] | None = None,
    ) -> int:
        return assignjob.run(
            self.fake.github(),
            self.root,
            invited=invited,
            now=NOW,
            dry_run=dry_run,
            files=files,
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

    def assigned(self, cell: str = JP, reader: str = "ana", at: str = EIGHT_DAYS_AGO) -> int:
        """Open a request that the job assigned at a time, and return its number."""
        number = self.request(reader, created_at=at)
        self.assign(number, cell, reader, at)
        return number

    def marker(self, number: int) -> Assignment | None:
        """Return the assignment the job's last comment on an issue records."""
        match = assignments.MARKER_RE.search(self.fake.comments[number][-1]["body"])
        return assignments.read_marker(match[1]) if match else None

    def last(self, number: int) -> str:
        """Return the last comment on an issue."""
        return str(self.fake.comments[number][-1]["body"])


class Assigning(Job):
    def test_the_oldest_cell_of_real_law_goes_to_an_account_that_qualifies(self) -> None:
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

    def test_a_cell_with_an_open_assignment_is_passed_over(self) -> None:
        self.assigned(JP, "cleo", at=YESTERDAY)
        number = self.request("dora")
        self.run_job()
        self.assertEqual(self.marker(number).cell, FR)  # type: ignore[union-attr]

    def test_with_every_cell_passed_over_the_reader_is_told_why(self) -> None:
        commit_at(self.root, record_of(JP, 7), "2026-12-01T09:00:00Z")
        number = self.request("ana")
        self.run_job()
        self.assertEqual(self.fake.labels(number), {"review", assignments.REFUSED})
        self.assertIn("no cell can be assigned to @ana now", self.last(number))

    def test_a_maintainer_assigns_a_cell_of_zedland_by_hand(self) -> None:
        number = self.request("keeper", form(ZZ, "@ben"))
        self.run_job()
        self.assertEqual(
            self.marker(number), Assignment(ZZ, "cross-read", Account("ben", 102), NOW)
        )
        self.assertIn("Assigned by @keeper: @ben cross-reads", self.last(number))

    def test_a_maintainer_reads_a_cell_with_a_cross_read_with_a_second_model(self) -> None:
        commit_at(self.root, record_of(ZZ, 7), "2026-12-01T09:00:00Z")
        number = self.request("keeper", form(ZZ, "", "dual-model"))
        self.run_job()
        keeper = Account("keeper", 1)
        self.assertEqual(self.marker(number), Assignment(ZZ, "dual-model", keeper, NOW))

    def test_a_maintainer_holding_two_is_given_a_dual_model_reading(self) -> None:
        held = [self.assigned(JP, "keeper", YESTERDAY), self.assigned(FR, "keeper", YESTERDAY)]
        own = self.request("keeper", form(ZZ, "", "dual-model"))
        other = self.request("keeper")
        self.run_job()
        keeper = Account("keeper", 1)
        self.assertEqual(self.marker(own), Assignment(ZZ, "dual-model", keeper, NOW))
        self.assertIn(
            f"@keeper holds 2 open assignments, #{held[0]} and #{held[1]}", self.last(other)
        )

    def test_a_dry_run_writes_nothing_and_prints_what_a_run_writes(self) -> None:
        number = self.request("ana")
        self.run_job(dry_run=True)
        self.assertEqual(self.fake.writes(), [])
        dry = list(self.output)
        self.output.clear()
        self.run_job()
        comment = self.last(number)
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
        commit_at(self.root, record_of(ZZ, 7, "dual-model"), "2026-12-01T09:00:00Z")
        number = self.request("keeper", body=form(ZZ, "", "dual-model"))
        self.run_job(dry_run=True)
        self.assertEqual(
            self.output,
            [
                f"would refuse: issue #{number}",
                f"  comment: Refused: {ZZ} has a merged dual-model reading of the revision it "
                "stands at, in reviews/7.",
                f'  labels: adds "{assignments.REFUSED}"',
                "  closes it, as not planned",
                "1 actions",
            ],
        )

    def test_nothing_waits(self) -> None:
        self.fake.add_issue("Something else", author="ana")
        self.assertEqual(self.run_job(), 0)
        self.assertEqual(self.output, ["nothing waits"])


class Qualifying(Job):
    """While OWL_INVITED lists no account, who is assigned a cross-read and who is refused."""

    def refused(self, number: int) -> str:
        self.assertEqual(self.fake.labels(number), {"review", assignments.REFUSED})
        self.assertEqual(self.fake.issues[number]["state_reason"], claims.NOT_PLANNED)
        return self.last(number)

    def test_an_account_60_days_old_is_assigned(self) -> None:
        self.fake.accounts["ana"]["created_at"] = "2026-10-11T12:00:00Z"
        number = self.request("ana")
        self.run_job()
        self.assertEqual(self.marker(number).cell, JP)  # type: ignore[union-attr]

    def test_a_younger_account_is_told_its_age(self) -> None:
        self.fake.accounts["ana"]["created_at"] = "2026-11-30T12:00:00Z"
        number = self.request("ana")
        self.run_job()
        self.assertIn(
            "@ana's account is 10 days old, and the review workflow assigns a cross-read to "
            "an account at least 60 days old, or to one that holds the Reviewer role",
            self.refused(number),
        )

    def test_an_account_whose_age_cannot_be_read(self) -> None:
        del self.fake.accounts["ana"]["created_at"]
        number = self.request("ana")
        self.run_job()
        self.assertIn("the age of @ana's account could not be read", self.refused(number))

    def test_an_account_holds_two_assignments_at_most(self) -> None:
        held = [self.assigned(JP, "cleo", at=YESTERDAY), self.assigned(FR, "cleo", at=YESTERDAY)]
        number = self.request("cleo")
        self.run_job()
        self.assertIn(
            f"@cleo holds 2 open assignments, #{held[0]} and #{held[1]}, and an account holds "
            "at most 2 at a time",
            self.refused(number),
        )
        for each in held:
            self.assertIn(assignments.ASSIGNED, self.fake.labels(each))

    def test_a_second_assignment_is_given_while_one_is_held(self) -> None:
        self.assigned(JP, "cleo", at=YESTERDAY)
        number = self.request("cleo")
        self.run_job()
        self.assertEqual(self.marker(number).cell, FR)  # type: ignore[union-attr]


class Invited(Job):
    """While OWL_INVITED lists accounts: only they, and accounts that hold the Reviewer role."""

    def test_an_invited_account_is_assigned_whatever_its_age(self) -> None:
        self.fake.accounts["ana"]["created_at"] = "2026-11-30T12:00:00Z"
        number = self.request("ana")
        self.run_job(invited=(101,))
        self.assertEqual(self.marker(number).cell, JP)  # type: ignore[union-attr]

    def test_an_account_that_is_not_invited_is_told_why(self) -> None:
        number = self.request("ana")
        query = f"repo:{owl_github.REPOSITORY} {assignjob.CELL_PULLS} author:ana"
        self.fake.searches[query] = [
            {"closed_at": when, "pull_request": {"merged_at": when}}
            for when in ("2026-10-01T09:00:00Z", "2026-11-01T09:00:00Z")
        ]
        self.run_job(invited=(102, 103))
        self.assertEqual(self.fake.labels(number), {"review", assignments.REFUSED})
        self.assertEqual(self.fake.issues[number]["state_reason"], claims.NOT_PLANNED)
        comment = self.last(number)
        self.assertIn("does not read yet which cells the export marks partial", comment)
        self.assertIn(
            "While the repository variable OWL_INVITED lists accounts, the review workflow "
            "assigns only those accounts and Reviewers",
            comment,
        )

    def test_a_reviewer_by_the_ledger_is_assigned(self) -> None:
        book = Ledger().main()
        for cell in (DE, IT):
            book.merge(cell, ledger.NEW, "2026-10-01T09:00:00Z", "author", "ben")
            book.merge(cell, None, "2026-10-20T09:00:00Z", ledger.REVIEWER, "dora")
        number = self.request("dora")
        self.run_job(invited=(102,), files=book.files)
        self.assertEqual(self.marker(number).cell, JP)  # type: ignore[union-attr]


class Ledgers(Job):
    """With the ledger: the revision each cell stands at, who wrote it, and who read it."""

    def test_a_revision_a_cross_read_raised_is_passed_over(self) -> None:
        book = Ledger().main()
        book.merge(JP, None, "2026-11-20T09:00:00Z", ledger.REVIEWER, "cleo")
        number = self.request("dora")
        self.run_job(files=book.files)
        self.assertEqual(self.marker(number).cell, FR)  # type: ignore[union-attr]

    def test_a_revision_a_dual_model_reading_raised_is_still_offered_for_a_cross_read(
        self,
    ) -> None:
        book = Ledger()
        for cell, when, author in ADDED:
            book.merge(cell, ledger.NEW, when, "author", author, model="Model One")
        # Its author's second model, recorded as a maintainer's reading that raises it.
        book.merge(
            JP, None, "2026-11-20T09:00:00Z", ledger.SECOND_MODEL, "ben", model="Model Two",
            maintainer=True,
        )  # fmt: skip
        self.assertEqual(book.files[ledger.path_for(JP)]["level"], "L2")
        writer = self.request("ben")
        number = self.request("dora")
        self.run_job(files=book.files)
        self.assertEqual(self.marker(number).cell, JP)  # type: ignore[union-attr]
        self.assertEqual(self.marker(writer).cell, FR)  # type: ignore[union-attr]

    def test_a_new_revision_is_read_again_by_any_account_that_did_not_write_it(self) -> None:
        book = Ledger().main()
        book.merge(JP, None, "2026-11-20T09:00:00Z", ledger.REVIEWER, "cleo")
        book.merge(JP, "refresh", "2026-12-01T09:00:00Z", "refresher", "ana")
        refresher = self.request("ana")
        author = self.request("ben")
        self.run_job(files=book.files)
        self.assertIn("no cell can be assigned to @ana now", self.last(refresher))
        self.assertEqual(self.marker(author).cell, JP)  # type: ignore[union-attr]

    def test_a_cross_read_on_main_reads_the_revision_before_the_ledger_records_it(self) -> None:
        book = Ledger().main()
        commit_at(self.root, record_of(JP, 7), "2026-12-01T09:00:00Z")
        number = self.request("dora")
        self.run_job(files=book.files)
        self.assertEqual(self.marker(number).cell, FR)  # type: ignore[union-attr]

    def test_a_cross_read_on_main_of_an_older_revision_does_not_read_the_new_one(self) -> None:
        book = Ledger().main()
        commit_at(self.root, record_of(JP, 7), "2026-11-20T09:00:00Z")
        book.merge(JP, None, "2026-11-20T09:00:00Z", ledger.REVIEWER, "cleo")
        book.merge(JP, "amendment", "2026-12-01T09:00:00Z", "fixer", "cleo")
        number = self.request("dora")
        self.run_job(files=book.files)
        self.assertEqual(self.marker(number).cell, JP)  # type: ignore[union-attr]

    def read_and_amended(self) -> Ledger:
        """Return the ledger, with Zedland's cell read twice by hand, then amended.

        Its maintainer wrote it, @ben cross-read it, and the maintainer read it with a
        second model; then the maintainer amended it, and the new revision is at L1.
        """
        book = Ledger()
        for cell, when, author in ADDED:
            book.merge(cell, ledger.NEW, when, "author", author, model="Model One")
        commit_at(self.root, record_of(ZZ, 5), "2026-11-16T09:00:00Z")
        book.merge(ZZ, None, "2026-11-16T09:00:00Z", ledger.REVIEWER, "ben")
        commit_at(self.root, record_of(ZZ, 7, "dual-model"), "2026-11-20T09:00:00Z")
        book.merge(
            ZZ, None, "2026-11-20T09:00:00Z", ledger.SECOND_MODEL, "keeper", model="Model Two",
            maintainer=True,
        )  # fmt: skip
        self.assertEqual(book.files[ledger.path_for(ZZ)]["level"], "L2")
        book.merge(ZZ, "amendment", "2026-12-01T09:00:00Z", "fixer", "keeper", model="Model One")
        self.assertEqual(book.files[ledger.path_for(ZZ)]["level"], "L1")
        return book

    def test_a_maintainer_reads_an_amended_cell_again_with_a_second_model(self) -> None:
        book = self.read_and_amended()
        number = self.request("keeper", form(ZZ, "", "dual-model"))
        self.run_job(files=book.files)
        keeper = Account("keeper", 1)
        self.assertEqual(self.marker(number), Assignment(ZZ, "dual-model", keeper, NOW))

    def test_a_dual_model_reading_on_main_reads_the_revision_before_the_ledger_has_it(
        self,
    ) -> None:
        book = self.read_and_amended()
        commit_at(self.root, record_of(ZZ, 8, "dual-model"), "2026-12-05T09:00:00Z")
        number = self.request("keeper", form(ZZ, "", "dual-model"))
        self.run_job(files=book.files)
        self.assertIn(
            f"Refused: {ZZ} has a merged dual-model reading of the revision it stands at.",
            self.last(number),
        )

    def test_the_ledger_or_main_says_whether_the_revision_has_a_dual_model_reading(
        self,
    ) -> None:
        book = self.read_and_amended()
        before, after = (claims.parse_time(f"2026-{day}T09:00:00Z") for day in ("11-20", "12-05"))
        self.assertFalse(assignjob.revision_of(book.files[ledger.path_for(ZZ)], [], []).dual_read)
        self.assertFalse(
            assignjob.revision_of(book.files[ledger.path_for(ZZ)], [after], [before]).dual_read
        )
        self.assertTrue(
            assignjob.revision_of(book.files[ledger.path_for(ZZ)], [], [after]).dual_read
        )
        book.merge(
            ZZ, None, "2026-12-05T09:00:00Z", ledger.SECOND_MODEL, "keeper", model="Model Two",
            maintainer=True,
        )  # fmt: skip
        self.assertTrue(assignjob.revision_of(book.files[ledger.path_for(ZZ)], [], []).dual_read)

    def test_a_cell_the_ledger_does_not_hold_is_not_assigned(self) -> None:
        book = Ledger()
        book.merge(FR, ledger.NEW, "2026-11-15T09:00:00Z", "author", "ana")
        number = self.request("dora")
        self.run_job(files=book.files)
        self.assertEqual(self.marker(number).cell, FR)  # type: ignore[union-attr]

    def test_two_cross_reads_that_stand_give_a_young_account_the_role(self) -> None:
        self.fake.accounts["dora"]["created_at"] = "2026-10-15T12:00:00Z"
        book = Ledger().main()
        book.merge(DE, ledger.NEW, "2026-10-01T09:00:00Z", "author", "ben")
        book.merge(DE, None, "2026-10-20T09:00:00Z", ledger.REVIEWER, "dora")
        first = self.request("dora")
        self.run_job(files=book.files)
        self.assertIn("@dora's account is 56 days old", self.last(first))
        book.merge(IT, ledger.NEW, "2026-10-01T09:00:00Z", "author", "ben")
        book.merge(IT, None, "2026-10-25T09:00:00Z", ledger.REVIEWER, "dora")
        second = self.request("dora")
        self.run_job(files=book.files)
        self.assertEqual(self.marker(second).cell, JP)  # type: ignore[union-attr]

    def test_only_cross_reads_that_stand_count_for_the_role(self) -> None:
        book = Ledger().main()
        ana = Account("ana", 101)
        read = book.merge(JP, None, "2026-11-20T09:00:00Z", ledger.REVIEWER, "ana")
        self.assertEqual(assignjob.standing_reviews(book.files, ana), 1)
        self.assertEqual(assignjob.standing_reviews(book.files, Account("ana-renamed", 101)), 1)
        book.merge(ZZ, None, "2026-11-20T09:00:00Z", ledger.REVIEWER, "ana")
        book.merge(FR, None, "2026-11-20T09:00:00Z", ledger.REVIEWER, "ana")
        book.merge(FR, None, "2026-11-21T09:00:00Z", ledger.SECOND_MODEL, "ana")
        self.assertEqual(assignjob.standing_reviews(book.files, ana), 1)
        path = ledger.path_for(JP)
        book.files[path] = ledger.withdrawn(book.files[path], read, "f" * 40, "2026-12-01", "other")
        self.assertEqual(assignjob.standing_reviews(book.files, ana), 0)

    def test_the_ledgers_files_are_read_from_its_folder(self) -> None:
        book = Ledger().main()
        folder = Path(self.folder.name) / "ledger"
        for path, record in book.files.items():
            (folder / path).parent.mkdir(parents=True, exist_ok=True)
            (folder / path).write_text(ledger.dumps(record), encoding="utf-8")
        self.assertEqual(assignjob.ledger_files(folder), book.files)
        self.assertIsNone(assignjob.ledger_files(None))
        # The branch starts with no file. Read as a ledger, it would leave no cell to assign.
        empty = Path(self.folder.name) / "empty"
        empty.mkdir()
        self.assertIsNone(assignjob.ledger_files(empty))
        elsewhere = folder / ledger.path_for(DE)
        elsewhere.parent.mkdir()
        (folder / ledger.path_for(JP)).rename(elsewhere)
        with self.assertRaisesRegex(ledger.LedgerError, "cells/DE/labor.minimum-wage.json"):
            assignjob.ledger_files(folder)


class Lease(Job):
    def test_an_assignment_without_activity_lapses(self) -> None:
        number = self.assigned()
        self.run_job()
        self.assertEqual(self.fake.labels(number), {"review", assignments.EXPIRED})
        self.assertEqual(self.fake.issues[number]["state"], "closed")

    def test_a_commit_on_the_readers_draft_keeps_the_lease(self) -> None:
        number = self.assigned()
        files = [f"{ids.cell_folder(JP)}/reviews/{number}/review.toml"]
        draft = owl_github.pull(40, files=files, created=EIGHT_DAYS_AGO) | {"isDraft": True}
        self.fake.pulls.append(draft)
        self.fake.commit_dates[owl_github.head(40)] = YESTERDAY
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

    def test_without_an_assignment_no_pull_request_or_dispute_is_read(self) -> None:
        self.request("ana")
        self.fake.pulls.append(owl_github.pull(40))
        self.run_job()
        self.assertNotIn("pr list", [call.method for call in self.fake.calls])
        lists = [call.arguments for call in self.fake.calls if "labels=dispute" in call.arguments]
        self.assertEqual(lists, [])

    def test_one_whose_review_is_on_main_is_done(self) -> None:
        number = self.assigned()
        commit_at(self.root, record_of(JP, number), "2026-12-09T09:00:00Z")
        self.run_job()
        self.assertEqual(self.fake.issues[number]["state_reason"], claims.COMPLETED)

    def test_one_its_reader_closed_is_released(self) -> None:
        number = self.request("ana")
        self.assign(number, JP, "ana", at="2026-12-08T12:00:00Z")
        self.fake.issues[number]["state"] = "closed"
        self.run_job()
        self.assertEqual(self.fake.labels(number), {"review", assignments.RELEASED})


class DisputeHold(Job):
    """A dispute that the reader opened on the cell holds the assignment while it is open."""

    def dispute(self, author: str = "ana", cell: str = JP, closed: str | None = None) -> int:
        """Open a dispute from the dispute form, closed at a time if one is given."""
        body = f"### Cell\n\n{cell}\n\n### The passage\n\nArticle 1.\n"
        number = self.fake.add_issue(
            f"Dispute: {cell}",
            body=body,
            author=author,
            labels=["dispute"],
            created_at="2026-11-25T12:00:00Z",
        )
        if closed is not None:
            self.fake.issues[number] |= {"state": "closed", "closed_at": closed}
            self.fake.issues[number]["updated_at"] = closed
        return number

    def test_an_open_dispute_holds_it(self) -> None:
        number = self.assigned(at="2026-11-01T12:00:00Z")
        self.dispute()
        self.run_job()
        self.assertEqual(self.fake.writes(), [])
        self.assertIn(assignments.ASSIGNED, self.fake.labels(number))

    def test_a_dispute_of_another_cell_or_by_another_account_holds_nothing(self) -> None:
        number = self.assigned()
        self.dispute("ben")
        self.dispute("ana", FR)
        self.run_job()
        self.assertEqual(self.fake.labels(number), {"review", assignments.EXPIRED})

    def test_once_it_closes_7_days_are_left(self) -> None:
        number = self.assigned(at="2026-11-01T12:00:00Z")
        self.dispute(closed="2026-12-04T12:00:00Z")
        self.run_job()
        self.assertEqual(self.fake.writes(), [])
        self.assertIn(assignments.ASSIGNED, self.fake.labels(number))

    def test_a_dispute_that_is_not_one_holds_nothing(self) -> None:
        number = self.assigned()
        self.fake.issues[self.dispute()]["labels"] = []
        self.run_job()
        self.assertEqual(self.fake.labels(number), {"review", assignments.EXPIRED})

    def test_7_days_after_it_closed_it_lapses(self) -> None:
        number = self.assigned(at="2026-11-01T12:00:00Z")
        dispute = self.dispute(closed="2026-12-03T12:00:00Z")
        self.run_job()
        self.assertEqual(self.fake.labels(number), {"review", assignments.EXPIRED})
        self.assertIn(
            "it was made on 2026-11-01, more than 21 days ago, and 7 days have passed since "
            f"dispute #{dispute}, which its reader opened on {JP}, closed on 2026-12-03",
            self.last(number),
        )

    def test_within_21_days_the_7_days_count_from_the_close(self) -> None:
        number = self.assigned(at="2026-11-25T12:00:00Z")
        self.dispute(closed="2026-12-05T12:00:00Z")
        self.run_job()
        self.assertEqual(self.fake.writes(), [])
        self.assertIn(assignments.ASSIGNED, self.fake.labels(number))


class ReadyPullRequest(Job):
    """A pull request for the review, not a draft and with no required check failed, holds it."""

    def pull(self, number: int, **fields: Any) -> dict[str, Any]:  # noqa: ANN401
        """Open the reader's pull request for the review of an assignment."""
        files = [f"{ids.cell_folder(JP)}/reviews/{number}/review.toml"]
        found = owl_github.pull(40, files=files, created="2026-11-10T12:00:00Z") | fields
        self.fake.pulls.append(found)
        self.fake.commit_dates[owl_github.head(40)] = "2026-11-10T12:00:00Z"
        return found

    def test_it_holds_the_assignment_past_21_days(self) -> None:
        number = self.assigned(at="2026-11-01T12:00:00Z")
        checks = [owl_github.check_run("build", "SUCCESS", "2026-11-10T13:00:00Z")]
        self.pull(number, statusCheckRollup=checks)
        self.run_job()
        self.assertEqual(self.fake.writes(), [])

    def test_a_failed_required_check_leaves_7_days(self) -> None:
        number = self.assigned(at="2026-11-01T12:00:00Z")
        checks = [owl_github.check_run("build", "FAILURE", "2026-12-03T12:00:00Z")]
        self.pull(number, statusCheckRollup=checks)
        self.run_job()
        self.assertEqual(self.fake.labels(number), {"review", assignments.EXPIRED})
        self.assertIn(
            "7 days have passed since a required check of pull request #40 failed on 2026-12-03",
            self.last(number),
        )

    def test_a_failed_verdict_is_a_failed_required_check(self) -> None:
        number = self.assigned(at="2026-11-01T12:00:00Z")
        verdict = {
            "__typename": "StatusContext",
            "context": "verdict",
            "state": "FAILURE",
            "startedAt": "2026-12-06T12:00:00Z",
        }
        self.pull(number, statusCheckRollup=[verdict])
        self.run_job()
        self.assertEqual(self.fake.writes(), [])
        verdict["startedAt"] = "2026-12-02T12:00:00Z"
        self.run_job()
        self.assertEqual(self.fake.labels(number), {"review", assignments.EXPIRED})

    def test_a_check_that_is_not_required_ends_no_hold(self) -> None:
        number = self.assigned(at="2026-11-01T12:00:00Z")
        checks = [owl_github.check_run("style", "FAILURE", "2026-11-10T13:00:00Z")]
        self.pull(number, statusCheckRollup=checks)
        self.run_job()
        self.assertEqual(self.fake.writes(), [])

    def test_back_to_draft_leaves_7_days(self) -> None:
        number = self.assigned(at="2026-11-01T12:00:00Z")
        self.pull(number, isDraft=True)
        self.fake.timelines[40] = [
            {"event": "ready_for_review", "created_at": "2026-11-12T12:00:00Z"},
            {"event": "convert_to_draft", "created_at": "2026-12-05T12:00:00Z"},
        ]
        self.run_job()
        self.assertEqual(self.fake.writes(), [])
        self.fake.timelines[40][-1]["created_at"] = "2026-12-02T12:00:00Z"
        self.run_job()
        self.assertIn("since pull request #40 went back to draft on 2026-12-02", self.last(number))

    def test_a_draft_that_was_never_ready_holds_nothing(self) -> None:
        number = self.assigned(at="2026-11-01T12:00:00Z")
        self.pull(number, isDraft=True)
        self.run_job()
        self.assertIn("21 days is the longest an assignment can be held", self.last(number))

    def test_a_timeline_is_read_only_for_a_readers_draft_on_the_review(self) -> None:
        number = self.assigned(at=YESTERDAY)
        mine = self.pull(number)
        self.fake.pulls += [
            owl_github.pull(41, author="ben", files=[f"{ids.cell_folder(JP)}/x"], draft=True)
        ]
        self.run_job()
        self.assertEqual(self.fake.timelines_read(), [])
        mine["isDraft"] = True
        self.run_job()
        self.assertEqual(
            self.fake.timelines_read(), [f"repos/{owl_github.REPOSITORY}/issues/40/timeline"]
        )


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

    def test_the_job_is_told_by_its_accounts_id_not_its_login(self) -> None:
        number = self.request("ana")
        self.fake.issues[number]["labels"].append({"name": assignments.ASSIGNED})
        forged = Assignment(FR, "cross-read", Account("ana", 101), NOW)
        named = {"login": "github-actions[bot]", "id": 41898283, "type": "Bot"}
        self.fake.add_comment(number, assignments.marker(forged), author=named)
        other = self.request("ben")
        self.run_job()
        self.assertEqual(self.marker(other).cell, FR)  # type: ignore[union-attr]


class Main(Job):
    def test_the_history_dates_each_cell(self) -> None:
        commit_at(self.root, record_of(JP, 7, "dual-model"), "2026-12-01T09:00:00Z")
        found = {cell.id: cell for cell in assignjob.merged_cells(self.root)}
        self.assertEqual(sorted(found), [FR, JP, ZZ])
        self.assertEqual(found[JP].added_at, claims.parse_time("2026-11-01T09:00:00Z"))
        self.assertEqual(found[JP].reviews, {"7": "dual-model"})
        self.assertIn(found[JP].commit, self.fake.commit_pulls)
        self.assertIsNone(found[JP].revision)

    def test_with_the_ledger_each_cell_it_holds_comes_with_its_revision(self) -> None:
        book = Ledger().main()
        book.merge(JP, "refresh", "2026-12-01T09:00:00Z", "refresher", "ana")
        found = {cell.id: cell for cell in assignjob.merged_cells(self.root, book.files)}
        self.assertEqual(
            found[JP].revision,
            assignments.Revision(
                2, (Account("ana", 101),), False, (Account("ben", 102), Account("ana", 101))
            ),
        )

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
        self.assertEqual(assignjob.maintainer_logins(self.root), frozenset({"keeper"}))
        self.assertEqual(assignjob.maintainer_logins(Path(self.folder.name)), frozenset())

    def test_a_cells_writers_come_from_the_ledger_or_else_from_main(self) -> None:
        github = self.fake.github()
        book = Ledger().main()
        book.merge(JP, "refresh", "2026-12-01T09:00:00Z", "refresher", "ana")
        self.assertEqual(
            assignjob.cell_writers(self.root, github, JP, book.files),
            (Account("ben", 102), Account("ana", 101)),
        )
        self.assertEqual(
            assignjob.cell_writers(self.root, github, JP, None), (Account("ben", 102),)
        )
        self.assertIsNone(assignjob.cell_writers(self.root, github, DE, None))


class EntryPoint(unittest.TestCase):
    ENVIRONMENT: Mapping[str, str] = {"GITHUB_REPOSITORY": owl_github.REPOSITORY}

    def test_it_needs_the_repository(self) -> None:
        jobs = load_jobs()
        output = io.StringIO()
        with (
            mock.patch.dict(os.environ, {"GITHUB_REPOSITORY": ""}),
            contextlib.redirect_stdout(output),
        ):
            status = jobs.main(["reviews", "--dry-run"])
        self.assertEqual(status, 1)
        self.assertIn("GITHUB_REPOSITORY is not set", output.getvalue())

    def test_it_writes_only_once_reviews_are_switched_on(self) -> None:
        jobs = load_jobs()
        for switch, dry_run in (("", True), ("off", True), ("on", False)):
            environment = {**self.ENVIRONMENT, "OWL_REVIEWS": switch, "OWL_INVITED": "101, 102"}
            output = io.StringIO()
            with (
                self.subTest(switch=switch),
                mock.patch.dict(os.environ, environment),
                mock.patch.object(jobs, "fetch_ledger", return_value=None),
                mock.patch.object(assignjob, "run", return_value=0) as run,
                contextlib.redirect_stdout(output),
            ):
                self.assertEqual(jobs.main(["reviews"]), 0)
                self.assertEqual(run.call_args.kwargs["dry_run"], dry_run)
                self.assertEqual(run.call_args.kwargs["invited"], frozenset({101, 102}))
                self.assertIn(
                    "OWL_INVITED lists 2 accounts, so only they and Reviewers are assigned",
                    output.getvalue(),
                )

    def test_while_owl_invited_lists_none_every_account_that_qualifies_is_open(self) -> None:
        jobs = load_jobs()
        output = io.StringIO()
        environment = {**self.ENVIRONMENT, "OWL_REVIEWS": "on", "OWL_INVITED": ""}
        with (
            mock.patch.dict(os.environ, environment),
            mock.patch.object(jobs, "fetch_ledger", return_value=None),
            mock.patch.object(assignjob, "run", return_value=0) as run,
            contextlib.redirect_stdout(output),
        ):
            self.assertEqual(jobs.main(["reviews"]), 0)
        self.assertEqual(run.call_args.kwargs["invited"], frozenset())
        self.assertNotIn("OWL_INVITED lists", output.getvalue())

    def test_it_reads_the_ledger_where_there_is_a_ledger_branch(self) -> None:
        jobs = load_jobs()
        book = Ledger().main()
        with tempfile.TemporaryDirectory() as scratch:
            folder, empty = Path(scratch) / "ledger", Path(scratch) / "empty"
            empty.mkdir()
            for path, record in book.files.items():
                (folder / path).parent.mkdir(parents=True, exist_ok=True)
                (folder / path).write_text(ledger.dumps(record), encoding="utf-8")
            for fetched, files, said in (
                (None, None, "There is no ledger branch, so the review job reads main alone"),
                (
                    (empty, "d" * 40),
                    None,
                    f"The ledger at {'d' * 40} holds no cell yet, so the review job reads main "
                    "alone",
                ),
                ((folder, "c" * 40), book.files, f"The review job reads the ledger at {'c' * 40}"),
            ):
                output = io.StringIO()
                with (
                    self.subTest(said=said),
                    mock.patch.dict(os.environ, {**self.ENVIRONMENT, "OWL_REVIEWS": "on"}),
                    mock.patch.object(jobs, "fetch_ledger", return_value=fetched),
                    mock.patch.object(assignjob, "run", return_value=0) as run,
                    contextlib.redirect_stdout(output),
                ):
                    self.assertEqual(jobs.main(["reviews"]), 0)
                    self.assertEqual(run.call_args.kwargs["files"], files)
                    self.assertIn(said, output.getvalue())

    def test_a_ledger_that_breaks_a_rule_stops_the_job(self) -> None:
        jobs = load_jobs()
        with tempfile.TemporaryDirectory() as scratch:
            folder = Path(scratch)
            path = folder / ledger.path_for(JP)
            path.parent.mkdir(parents=True)
            path.write_text("{}\n", encoding="utf-8")
            output = io.StringIO()
            with (
                mock.patch.dict(os.environ, {**self.ENVIRONMENT, "OWL_REVIEWS": "on"}),
                mock.patch.object(jobs, "fetch_ledger", return_value=(folder, "c" * 40)),
                mock.patch.object(assignjob, "run", return_value=0) as run,
                contextlib.redirect_stdout(output),
            ):
                self.assertEqual(jobs.main(["reviews"]), 1)
        run.assert_not_called()
        self.assertIn("jobs.py reviews: ", output.getvalue())

    def test_what_it_prints_is_never_a_workflow_command(self) -> None:
        jobs = load_jobs()
        environment = {**self.ENVIRONMENT, "OWL_REVIEWS": ""}
        output = io.StringIO()

        def run(*_: object, **__: object) -> int:
            print("  comment: Refused: ::error::x")
            return 0

        with (
            mock.patch.dict(os.environ, environment),
            mock.patch.object(jobs, "fetch_ledger", return_value=None),
            mock.patch.object(assignjob, "run", side_effect=run),
            contextlib.redirect_stdout(output),
        ):
            self.assertEqual(jobs.main(["reviews"]), 0)
        lines = output.getvalue().splitlines()
        token = lines[1].removeprefix("::stop-commands::")
        self.assertRegex(token, r"\A[0-9a-f]{32}\Z")
        self.assertEqual(lines[-2:], ["  comment: Refused: ::error::x", f"::{token}::"])

    def test_the_claim_jobs_trusted_accounts_do_not_reach_the_review_job(self) -> None:
        jobs = load_jobs()
        environment = {**self.ENVIRONMENT, "OWL_REVIEWS": "on", "OWL_CLAIM_BOTS": "owl-app[bot]"}
        with (
            mock.patch.dict(os.environ, environment),
            mock.patch.object(jobs, "fetch_ledger", return_value=None),
            mock.patch.object(assignjob, "run", return_value=0) as run,
            contextlib.redirect_stdout(io.StringIO()),
        ):
            self.assertEqual(jobs.main(["reviews"]), 0)
        self.assertNotIn("bots", run.call_args.kwargs)
        self.assertNotIn("trusted", run.call_args.kwargs)

    def test_the_invited_accounts_are_numeric_ids(self) -> None:
        jobs = load_jobs()
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            found = jobs.invited({"OWL_INVITED": " 101,102\n ana 1.5 ٣ 7 "})
        self.assertEqual(found, frozenset({101, 102, 7}))
        for token in ("ana", "1.5", "٣"):
            self.assertIn(f"'{token}'", output.getvalue())


if __name__ == "__main__":
    unittest.main()
