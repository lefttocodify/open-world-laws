"""Tests of the trusted jobs: what each reads, writes and refuses.

GitHub is the fake in owllib's tests, and the event, the step outputs and the
summary are files in a temporary folder, as on a runner.
"""

from __future__ import annotations

import argparse
import contextlib
import io
import json
import os
import shutil
import sys
import tarfile
import tempfile
import unittest
from collections.abc import Mapping, Sequence
from pathlib import Path
from typing import Any
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

import jobs
from owllib import (
    assignjob,
    assignments,
    buildplan,
    claims,
    compiled,
    exported,
    ledger,
    ledgerjob,
    ledgerpush,
    memory,
    mirror,
    mutants,
    pin,
    verdict,
)
from owllib.checks.base import FAILED, PASSED, Outcome
from owllib.gitdata import Repository
from owllib.github import GitHub, GitHubError
from owllib.lintreport import Place
from owllib.mirror import SnapshotKey
from owllib.tests import owl_testing, owl_texts
from owllib.tests.owl_github import BOT, REPOSITORY, FakeGitHub
from owllib.verdict import Examined, NewReview, Request, VerdictError

HEAD = "ab" * 20
ZZ_CELL = "ZZ:labor.minimum-wage"
REVIEWED = "OWL/World/ZZ/Cells/LaborMinimumWage/reviews"
AUTHOR = assignments.Account("zz-author", 41)
ASSIGNED_AT = claims.parse_time("2026-12-01T12:00:00Z")
EXAMPLES = owl_testing.TOOLS / "schemas" / "examples"
ACCOUNT = "0123456789abcdef0123456789abcdef"
# A made-up storage secret, built so that it is plainly not a real one.
SECRET = "-".join(("made", "up", "secret"))
# A budget that lists no module, and one that lists a module of cases.
NO_BUDGET = memory.Budget(5120, 10)
HEAVY = "OWL/World/ZZ/Cells/LaborMinimumWage/Cases.lean"
HEAVY_BUDGET = memory.Budget(5120, 10, (memory.Listed(HEAVY, 9000),))


def unmeasured() -> memory.Sampler:
    """Return a sampler on a machine with no /proc, which reads nothing."""
    return memory.Sampler(Path(tempfile.gettempdir()) / "no-proc-here")


def pull_event(**changes: Any) -> dict[str, Any]:  # noqa: ANN401
    """Return a pull_request_target event, with fields of its pull request changed."""
    pull: dict[str, Any] = {
        "number": 12,
        "head": {"sha": HEAD},
        "base": {"ref": "main"},
        "body": "# Cell\n",
        "user": {"login": "zz-author"},
        "draft": False,
        "state": "open",
    }
    pull.update(changes)
    return {"action": "synchronize", "pull_request": pull}


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


class Runner(unittest.TestCase):
    """A runner's files: the event, the step outputs and the summary."""

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.place = Path(self.folder.name)
        self.github = FakeGitHub()
        self.github.counts[f"repo:{REPOSITORY} is:pr is:merged author:zz-author"] = 3
        # The pull request, as the issues API sees it, for its labels.
        self.github.issues[12] = {"number": 12, "title": "A cell", "state": "open", "labels": []}
        self.event(pull_event())

    def tearDown(self) -> None:
        self.folder.cleanup()

    def event(self, data: object) -> None:
        """Write the event file."""
        (self.place / "event.json").write_text(json.dumps(data), encoding="utf-8")

    def environ(self, **extra: str) -> dict[str, str]:
        """Return the environment of a step."""
        return {
            "GITHUB_REPOSITORY": REPOSITORY,
            "GITHUB_EVENT_PATH": str(self.place / "event.json"),
            "GITHUB_OUTPUT": str(self.place / "output"),
            "GITHUB_STEP_SUMMARY": str(self.place / "summary"),
            "GITHUB_SERVER_URL": "https://github.com",
            "GITHUB_RUN_ID": "99",
            **extra,
        }

    def outputs(self) -> list[str]:
        """Return the lines of the step outputs."""
        path = self.place / "output"
        return path.read_text(encoding="utf-8").splitlines() if path.exists() else []

    def calls(self, _: str) -> GitHub:
        """Return the fake's calls, for any repository."""
        return self.github.github()


def volumes(command: Sequence[str]) -> list[str]:
    """Return the folders a container command mounts, as `--volume` gives them."""
    return [command[i + 1] for i, part in enumerate(command) if part == "--volume"]


def quietly(job: Any, *arguments: Any, **options: Any) -> tuple[int, str]:  # noqa: ANN401
    """Run a job, and return its status and what it printed."""
    printed = io.StringIO()
    with contextlib.redirect_stdout(printed):
        status = job(*arguments, **options)
    return status, printed.getvalue()


class Verdict(Runner):
    def verdict(
        self,
        found: Sequence[Outcome],
        tooling: Sequence[str] = (),
        reviews: Sequence[NewReview | str] = (),
        **extra: str,
    ) -> tuple[int, str]:
        """Run the verdict job with checks that find `found`, on a change to `tooling`.

        `reviews` are the reviews the checks found that the pull request adds.
        """
        report = self.place / "lint-report.json"
        arguments = argparse.Namespace(
            root=self.place, cache=str(self.place / "cache"), lint_report=report
        )

        def checker(
            root: Path, request: Request, cache: Path, lint_report: Path | None
        ) -> Examined:
            del root, cache
            self.assertEqual(request.head, HEAD)
            self.assertEqual(lint_report, report)
            return Examined(tuple(found), tuple(tooling), tuple(reviews))

        return quietly(
            jobs.command_verdict,
            arguments,
            self.environ(**extra),
            github=self.calls,
            checker=checker,
        )

    def test_a_passing_pull_request_gets_a_success_status_on_its_head(self) -> None:
        status, _ = self.verdict([Outcome("scope", PASSED)], LEAN_RESULT="success")
        self.assertEqual(status, 0)
        self.assertEqual(len(self.github.statuses), 1)
        posted = self.github.statuses[0]
        self.assertEqual((posted["sha"], posted["state"]), (HEAD, "success"))
        self.assertEqual(posted["context"], "verdict")
        self.assertEqual(posted["target_url"], f"https://github.com/{REPOSITORY}/actions/runs/99")
        self.assertEqual(self.outputs(), ["state=success", "automatic=yes", "kind=cell"])
        self.assertIn("Verdict on pull request #12", (self.place / "summary").read_text())

    def test_a_reviews_mutation_word_can_make_it_wait_and_never_fail(self) -> None:
        self.event(pull_event(body="# Review\n"))
        status, _ = self.verdict(
            [Outcome("scope", PASSED)],
            LEAN_RESULT="success",
            MUTANTS_RESULT="success",
            MUTANTS_WORD="survived",
        )
        self.assertEqual(status, 0)
        self.assertEqual(self.github.statuses[-1]["state"], "success")
        self.assertEqual(self.outputs(), ["state=success", "automatic=no", "kind=review"])
        self.assertIn("| mutants | flagged |", (self.place / "summary").read_text())

    def test_the_pull_request_carries_its_kinds_label_before_the_status(self) -> None:
        self.github.issues[12]["labels"] = [
            {"name": "kind: maintenance"},
            {"name": "needs a person"},
        ]
        self.verdict([Outcome("scope", PASSED)], LEAN_RESULT="success")
        self.assertEqual(self.github.labels(12), {"kind: cell", "needs a person"})
        self.assertIn("/statuses/", self.github.writes()[-1].arguments[3])
        self.event(pull_event(body="Fixes the tools.\n"))
        self.verdict([Outcome("scope", PASSED)], LEAN_RESULT="success")
        self.assertEqual(self.github.labels(12), {"kind: maintenance", "needs a person"})

    def test_a_closed_pull_request_is_left_alone(self) -> None:
        self.event(pull_event(state="closed", body="# Cell\n"))
        status, printed = self.verdict([Outcome("scope", PASSED)], LEAN_RESULT="success")
        self.assertEqual(status, 0)
        self.assertIn("#12 is closed", printed)
        self.assertEqual(self.github.calls, [])
        self.assertEqual(self.outputs(), ["state=failure", "automatic=no", "kind=maintenance"])

    def test_a_change_to_the_build_tooling_is_left_to_a_person(self) -> None:
        status, _ = self.verdict(
            [Outcome("scope", PASSED)], tooling=["lakefile.toml"], LEAN_RESULT="failure"
        )
        self.assertEqual(status, 0)
        posted = self.github.statuses[0]
        self.assertEqual(posted["state"], "success")
        self.assertIn("it changes the build tooling", posted["description"])
        self.assertEqual(self.outputs(), ["state=success", "automatic=no", "kind=cell"])
        summary = (self.place / "summary").read_text()
        self.assertIn("not judged, since it changes the build tooling", summary)
        self.assertIn("- lakefile.toml", summary)

    def test_a_failing_check_or_lean_result_gives_a_failure_status(self) -> None:
        status, _ = self.verdict([Outcome("scope", FAILED, ("outside",))], LEAN_RESULT="success")
        self.assertEqual(status, 0)
        self.assertEqual(self.github.statuses[0]["state"], "failure")
        self.assertEqual(self.github.statuses[0]["description"], "Failed: scope")
        self.github.statuses.clear()
        self.verdict([Outcome("scope", PASSED)], LEAN_RESULT="success\nautomatic=yes")
        self.assertEqual(self.github.statuses[0]["state"], "failure")
        self.assertIn("automatic=no", self.outputs())

    def test_text_in_the_description_never_reaches_the_outputs_or_the_status(self) -> None:
        body = "# Cell\nautomatic=yes\n::set-output name=automatic::yes\n$(touch ran)\n"
        self.event(pull_event(body=body, title="kind=maintenance\nstate=success"))
        self.verdict([Outcome("scope", FAILED, ("a problem",))], LEAN_RESULT="success")
        self.assertEqual(self.outputs(), ["state=failure", "automatic=no", "kind=cell"])
        written = json.dumps(self.github.statuses) + json.dumps(
            [call.arguments for call in self.github.calls]
        )
        for text in ("touch", "set-output", "automatic=yes"):
            self.assertNotIn(text, written)

    def test_an_account_name_that_is_not_a_login_is_not_searched_for(self) -> None:
        self.event(pull_event(user={"login": "x is:merged author:owner"}))
        self.verdict([Outcome("scope", PASSED)], LEAN_RESULT="success")
        self.assertFalse(any("search/issues" in call.arguments for call in self.github.calls))
        self.assertEqual(self.outputs()[1], "automatic=no")

    def test_an_event_it_cannot_trust_decides_nothing(self) -> None:
        for data in (
            pull_event(head={"sha": "HEAD"}),
            pull_event(base={"ref": "next"}),
            pull_event(state="merged"),
            {"pull_request": "# Cell"},
            ["not", "an", "event"],
        ):
            with self.subTest(data=data):
                self.event(data)
                (self.place / "output").unlink(missing_ok=True)
                status, _ = self.verdict([Outcome("scope", PASSED)], LEAN_RESULT="success")
                self.assertEqual(status, jobs.FAILED)
                self.assertEqual(self.github.statuses, [])
                self.assertEqual(
                    self.outputs(), ["state=failure", "automatic=no", "kind=maintenance"]
                )

    def test_a_failure_to_post_is_a_failed_job(self) -> None:
        def broken(_: str) -> GitHub:
            def runner(arguments: Sequence[str], stdin: str | None) -> Any:  # noqa: ANN401
                del arguments, stdin
                raise GitHubError("gh: HTTP 500")

            return GitHub(REPOSITORY, runner)

        arguments = argparse.Namespace(
            root=self.place, cache=str(self.place / "cache"), lint_report=None
        )
        status, printed = quietly(
            jobs.command_verdict,
            arguments,
            self.environ(LEAN_RESULT="success"),
            github=broken,
            checker=lambda root, request, cache, report: Examined((Outcome("scope", PASSED),)),
        )
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("HTTP 500", printed)
        self.assertEqual(self.outputs()[0], "state=failure")

    def assigned(self, cell: str = ZZ_CELL, reader: assignments.Account = AUTHOR) -> int:
        """Open a review request that the review job assigned, and return its number."""
        number = self.github.add_issue(
            assignments.TITLE, author="zz-author", labels=["review", assignments.ASSIGNED]
        )
        made = assignments.Assignment(cell, "cross-read", reader, ASSIGNED_AT)
        self.github.add_comment(number, f"Assigned.\n\n{assignments.marker(made)}")
        return number

    def review(self, *reviews: NewReview | str) -> tuple[int, str]:
        """Run the verdict job on a review pull request by @zz-author that adds `reviews`."""
        self.event(pull_event(body="# Review\n", user={"login": "zz-author", "id": 41}))
        return self.verdict(
            [Outcome("scope", PASSED)],
            reviews=reviews,
            LEAN_RESULT="success",
            MUTANTS_RESULT="success",
            MUTANTS_WORD="caught",
        )

    def test_a_cross_read_the_review_job_assigned_to_its_author_passes(self) -> None:
        number = self.assigned()
        status, _ = self.review(NewReview(f"{REVIEWED}/{number}", ZZ_CELL, "cross-read", number))
        self.assertEqual(status, 0)
        self.assertEqual(self.github.statuses[-1]["state"], "success")
        summary = (self.place / "summary").read_text()
        self.assertIn(
            f"issue #{number} assigned this cross-read of {ZZ_CELL} to @zz-author", summary
        )

    def test_a_cross_read_without_an_assignment_the_job_granted_cannot_pass(self) -> None:
        forged = self.assigned()
        self.github.comments[forged][0]["user"] = {"login": BOT["login"], "id": 7, "type": "Bot"}
        unmarked = self.assigned()
        self.github.comments[unmarked].clear()
        pull = self.assigned()
        self.github.issues[pull]["pull_request"] = {"url": "a pull request"}
        lapsed = self.assigned()
        self.github.issues[lapsed] |= {
            "state": "closed",
            "labels": [{"name": "review"}, {"name": assignments.EXPIRED}],
        }
        others = self.assigned(reader=assignments.Account("ben", 102))
        elsewhere = self.assigned(cell="ZZ:labor.annual-leave")
        missing = 40
        for number in (forged, unmarked, pull, lapsed, others, elsewhere, missing):
            with self.subTest(issue=number):
                status, _ = self.review(
                    NewReview(f"{REVIEWED}/{number}", ZZ_CELL, "cross-read", number)
                )
                self.assertEqual(status, 0)
                posted = self.github.statuses[-1]
                self.assertEqual(posted["state"], "failure")
                self.assertEqual(posted["description"], "Failed: assignment")

    def test_a_dual_model_reading_passes_only_from_a_writer_of_the_cell(self) -> None:
        reading = NewReview(f"{REVIEWED}/2", ZZ_CELL, "dual-model", 2)
        for writers, state in (
            ((assignments.Account("ben", 102), AUTHOR), "success"),
            ((assignments.Account("ben", 102),), "failure"),
            (None, "failure"),
        ):
            with (
                self.subTest(writers=writers),
                mock.patch.object(jobs, "fetch_ledger", return_value=None) as fetched,
                mock.patch.object(assignjob, "cell_writers", return_value=writers) as asked,
            ):
                self.review(reading, NewReview(f"{REVIEWED}/3", ZZ_CELL, "dual-model", 3))
                self.assertEqual(self.github.statuses[-1]["state"], state)
                fetched.assert_called_once()
                self.assertIsNone(asked.call_args.args[3])

    def test_a_review_record_that_cannot_be_read_cannot_pass(self) -> None:
        self.review(f"{REVIEWED}/5/review.toml names no cell and kind of review")
        self.assertEqual(self.github.statuses[-1]["description"], "Failed: assignment")

    def test_another_kind_of_pull_request_reads_no_assignment(self) -> None:
        self.verdict([Outcome("scope", PASSED)], LEAN_RESULT="success")
        self.assertEqual(self.github.statuses[-1]["state"], "success")
        self.assertNotIn("assignment", (self.place / "summary").read_text())

    def test_outputs_outside_their_lists_are_refused(self) -> None:
        for values in (
            {"automatic": "yes\nstate=success"},
            {"kind": "Cell"},
            {"other": "x"},
            {"word": "maybe"},
        ):
            with self.subTest(values=values), self.assertRaises(VerdictError):
                jobs.write_outputs(self.environ(), values)
        self.assertEqual(self.outputs(), [])


class Pending(Runner):
    def pending(self, github: Any = None) -> tuple[int, str]:  # noqa: ANN401
        """Run the pending job."""
        return quietly(
            jobs.command_pending,
            argparse.Namespace(),
            self.environ(),
            github=github or self.calls,
        )

    def test_the_head_is_marked_pending_before_anything_is_judged(self) -> None:
        status, _ = self.pending()
        self.assertEqual(status, 0)
        self.assertEqual(len(self.github.statuses), 1)
        posted = self.github.statuses[0]
        self.assertEqual((posted["sha"], posted["state"]), (HEAD, "pending"))
        self.assertEqual(posted["context"], "verdict")
        self.assertEqual(posted["description"], jobs.PENDING_DESCRIPTION)
        self.assertEqual(posted["target_url"], f"https://github.com/{REPOSITORY}/actions/runs/99")

    def test_a_closed_pull_request_keeps_its_status(self) -> None:
        self.event(pull_event(state="closed"))
        status, printed = self.pending()
        self.assertEqual(status, 0)
        self.assertIn("#12 is closed", printed)
        self.assertEqual(self.github.statuses, [])
        self.assertEqual(self.outputs(), [])

    def test_the_kind_declared_is_an_output_from_the_fixed_list(self) -> None:
        for body, kind in (
            ("# Cell\n", "cell"),
            ("# Review\n", "review"),
            ("Please run the mutants: kind=review\n", "maintenance"),
        ):
            with self.subTest(kind):
                (self.place / "output").unlink(missing_ok=True)
                self.event(pull_event(body=body))
                self.assertEqual(self.pending()[0], 0)
                self.assertEqual(self.outputs(), [f"kind={kind}"])

    def test_an_event_it_cannot_trust_or_a_failure_to_post_fails_the_job(self) -> None:
        def broken(_: str) -> GitHub:
            def runner(arguments: Sequence[str], stdin: str | None) -> Any:  # noqa: ANN401
                del arguments, stdin
                raise GitHubError("gh: HTTP 500")

            return GitHub(REPOSITORY, runner)

        status, printed = self.pending(broken)
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("HTTP 500", printed)
        self.event({"pull_request": "not a pull request"})
        status, _ = self.pending()
        self.assertEqual(status, jobs.FAILED)
        self.assertEqual(self.github.statuses, [])


class Merge(Runner):
    def merge(self, **extra: str) -> tuple[int, str]:
        """Run the merge job."""
        return quietly(
            jobs.command_merge, argparse.Namespace(), self.environ(**extra), github=self.calls
        )

    def test_nothing_happens_until_it_is_switched_on(self) -> None:
        status, printed = self.merge(AUTOMATIC="yes")
        self.assertEqual(status, 0)
        self.assertIn("OWL_AUTOMERGE is not 'on'", printed)
        self.assertEqual(self.github.calls, [])

    def test_automatic_merge_is_by_rebase_at_the_judged_head(self) -> None:
        self.merge(AUTOMATIC="yes", OWL_AUTOMERGE="on")
        self.assertEqual(
            self.github.merges,
            [("12", "--repo", REPOSITORY, "--auto", "--rebase", "--match-head-commit", HEAD)],
        )

    def test_a_closed_pull_request_is_not_touched(self) -> None:
        self.event(pull_event(state="closed"))
        status, printed = self.merge(AUTOMATIC="yes", OWL_AUTOMERGE="on")
        self.assertEqual(status, 0)
        self.assertIn("#12 is closed", printed)
        self.assertEqual(self.github.calls, [])

    def test_anything_but_yes_stops_automatic_merge(self) -> None:
        for automatic in ("no", "", "YES", "yes\n", "true"):
            with self.subTest(automatic=automatic):
                self.github.merges.clear()
                self.merge(AUTOMATIC=automatic, OWL_AUTOMERGE="on")
                self.assertEqual(
                    self.github.merges, [("12", "--repo", REPOSITORY, "--disable-auto")]
                )


class Mutants(Runner):
    """The mutation job, with stand-ins for the copies, the containers and lake."""

    def setUp(self) -> None:
        super().setUp()
        self.root = owl_testing.init(self.place / "laws")
        owl_testing.commit(self.root, {"lakefile.toml": "main\n", "OWL/A.lean": "-- a\n"}, "start")
        owl_testing.git(self.root, "checkout", "--quiet", "-b", "pull")
        self.cell = "OWL/World/ZZ/Cells/LaborMinimumWage"
        files = {
            f"{self.cell}/reviews/12/Cases.lean": "-- the reader's cases\n",
            "OWL/World/ZZ/Cells/LaborAnnualLeave/Encoding.lean": "-- not a review\n",
        }
        self.head = owl_testing.commit(self.root, files, "review")
        owl_testing.git(self.root, "checkout", "--quiet", "main")
        self.event(pull_event(head={"sha": self.head}, body="# Review\n"))
        self.arguments = argparse.Namespace(
            main=self.root, staged=self.place / "lean", work=self.place / "mutants", image="owl"
        )

    def mutants(self, result: mutants.Result) -> tuple[int, str, mock.MagicMock]:
        with mock.patch.object(mutants, "mutate", return_value=result) as mutate:
            status, printed = quietly(jobs.command_mutants, self.arguments, self.environ())
        return status, printed, mutate

    def test_each_reviewed_cell_is_changed_and_the_word_is_an_output(self) -> None:
        change = mutants.Change(
            mutants.Edit(Place(f"{self.cell}/Encoding.lean", 78, 45), "money", "1", "2")
        )
        result = mutants.Result(self.cell, 1, (mutants.Ending(change, mutants.SURVIVED),))
        status, printed, mutate = self.mutants(result)
        self.assertEqual(status, 0)
        self.assertEqual(self.outputs(), ["word=survived"])
        mutate.assert_called_once()
        self.assertEqual(
            mutate.call_args.args, (self.place / "lean", self.cell, self.place / "mutants" / "1")
        )
        lines = printed.splitlines()
        token = lines[0].removeprefix("::stop-commands::")
        self.assertRegex(token, r"\A[0-9a-f]{32}\Z")
        self.assertIn(f"::{token}::", lines)
        stopped = lines[1 : lines.index(f"::{token}::")]
        self.assertIn(f"  SURVIVED  {change.shown()}", stopped)
        self.assertEqual(lines[-1], "The mutation check's word for the verdict: survived")

    def test_a_closed_pull_request_changes_nothing(self) -> None:
        self.event(pull_event(head={"sha": self.head}, body="# Review\n", state="closed"))
        status, _, mutate = self.mutants(mutants.Result(self.cell))
        self.assertEqual(status, 0)
        mutate.assert_not_called()
        self.assertEqual(self.outputs(), ["word=nothing"])

    def test_a_head_that_was_not_fetched_fails_and_writes_no_word(self) -> None:
        self.event(pull_event(head={"sha": "cd" * 20}, body="# Review\n"))
        status, printed, mutate = self.mutants(mutants.Result(self.cell))
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("was not fetched", printed)
        mutate.assert_not_called()
        self.assertEqual(self.outputs(), [])

    def test_the_lint_reads_a_copy_with_mains_program_read_only(self) -> None:
        copy = self.place / "copy"
        commands: list[list[str]] = []

        def runner(command: Sequence[str], extra: Mapping[str, str]) -> int:
            del extra
            commands.append(list(command))
            out = next(part.split(":")[0] for part in volumes(command) if part.endswith(":/out"))
            shutil.copy(owl_testing.LINT_PASSED, Path(out) / jobs.LINT_REPORT)
            return 0

        report = jobs.copy_lint(self.root, "owl", runner)(copy)
        self.assertTrue(report.cells)
        [command] = commands
        self.assertEqual(command[:5], ["docker", "run", "--rm", "--network", "none"])
        self.assertIn(f"{self.root}:/main:ro", volumes(command))
        self.assertIn(f"{copy}:/work:ro", volumes(command))
        self.assertEqual(command[command.index("owl") + 1 :][:2], [jobs.MAIN_AUDIT, "lint"])

    def test_a_lint_that_cannot_run_or_writes_no_report_is_the_copys_error(self) -> None:
        for status in (2, 0):

            def runner(
                command: Sequence[str], extra: Mapping[str, str], ended: int = status
            ) -> int:
                del command, extra
                return ended

            with self.subTest(status=status), self.assertRaises(mutants.MutantError):
                jobs.copy_lint(self.root, "owl", runner)(self.place)

    def test_a_copy_is_built_in_the_image_with_no_network(self) -> None:
        commands: list[list[str]] = []

        def capturer(command: Sequence[str]) -> mutants.Built:
            commands.append(list(command))
            return mutants.Built(1, "error: the end")

        built = jobs.copy_build("owl", capturer)(self.place / "copy", ["A.B", "A.C"])
        self.assertEqual(built, mutants.Built(1, "error: the end"))
        [command] = commands
        self.assertEqual(command[:5], ["docker", "run", "--rm", "--network", "none"])
        self.assertEqual(volumes(command), [f"{self.place / 'copy'}:/work"])
        self.assertEqual(command[-5:], ["lake", "build", "--wfail", "A.B", "A.C"])

    def test_a_program_that_cannot_start_is_a_failed_build(self) -> None:
        built = jobs.capture([str(self.place / "no-such-program")])
        self.assertEqual(built.status, jobs.FAILED)
        self.assertIn("could not start", built.said)


class Lint(Runner):
    """Main's lint over the staged files, with a stand-in for the containers."""

    def setUp(self) -> None:
        super().setUp()
        self.main = self.place / "main"
        self.staged = self.place / "lean"
        self.out = self.place / "lint"
        for folder in (self.main, self.staged):
            write(folder / "OWL/Core.lean", "-- Core\n")
            write(folder / "OWL/Topics/Labor/MinimumWage/V1.lean", "-- a topic\n")
            write(folder / "OWL/World/ZZ/Cells/LaborMinimumWage/Encoding.lean", "-- a cell\n")
        self.commands: list[list[str]] = []
        self.statuses: list[int] = []
        self.reports: list[Path] = []

    def runner(self, command: Sequence[str], extra: Mapping[str, str]) -> int:
        """Record the command; for a lint, copy the next report where it is told to write."""
        del extra
        self.commands.append(list(command))
        if "lint" in command:
            report = command[command.index("--report") + 1]
            shutil.copy(self.reports.pop(0), Path(report.replace("/out", str(self.out), 1)))
        return self.statuses.pop(0)

    def lint(self, statuses: list[int], reports: list[Path]) -> tuple[int, str]:
        self.statuses, self.reports = statuses, reports
        arguments = argparse.Namespace(
            main=self.main, staged=self.staged, out=self.out, image="owl-build"
        )
        return quietly(jobs.command_lint, arguments, self.environ(), runner=self.runner)

    def test_without_a_change_to_core_the_lint_runs_once_and_read_only(self) -> None:
        status, _ = self.lint([0], [owl_testing.LINT_PASSED])
        self.assertEqual(status, 0)
        self.assertEqual(len(self.commands), 1)
        command = self.commands[0]
        self.assertEqual(command[:5], ["docker", "run", "--rm", "--network", "none"])
        self.assertIn(f"{self.main}:/main:ro", command)
        self.assertIn(f"{self.staged}:/work:ro", command)
        self.assertEqual(command[command.index("owl-build") + 1], jobs.MAIN_AUDIT)
        self.assertNotIn("--names", command)
        status, _ = self.lint([1], [owl_testing.LINT_REJECTED])
        self.assertEqual(status, 1)

    def test_a_lint_that_cannot_run_fails(self) -> None:
        status, printed = self.lint([2], [owl_testing.LINT_PASSED])
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("could not run (status 2)", printed)

    def test_a_changed_core_is_built_once_it_passes_and_read_with_its_names(self) -> None:
        write(self.staged / "OWL/Topics/Labor/MinimumWage/V2.lean", "-- version 2\n")
        status, _ = self.lint([1, 0, 0], [owl_testing.LINT_REJECTED, owl_testing.LINT_PASSED])
        self.assertEqual(status, 0)
        first, build, second = self.commands
        self.assertNotIn("--names", first)
        self.assertEqual(build[-4:], ["lake", "build", "Core", "Topics"])
        self.assertEqual(
            volumes(build), [f"{self.staged}:/work:ro", f"{self.staged}/.lake:/work/.lake"]
        )
        self.assertTrue((self.staged / ".lake").is_dir())
        self.assertEqual(second[second.index("--names") + 1], jobs.STAGED_LIBRARY)
        self.assertIn(f"{self.staged}:/work:ro", second)

    def test_a_changed_core_the_lint_rejected_is_never_built(self) -> None:
        write(self.staged / "OWL/Core.lean", "-- Core, changed\n")
        rejected = json.loads(owl_testing.LINT_REJECTED.read_text(encoding="utf-8"))
        rejected["problems"][0]["file"] = "OWL/Core.lean"
        rejected["files"].append({"path": "OWL/Core.lean", "role": "library"})
        report = self.place / "core-rejected.json"
        report.write_text(json.dumps(rejected), encoding="utf-8")
        status, printed = self.lint([1], [report])
        self.assertEqual(status, jobs.FAILED)
        self.assertEqual(len(self.commands), 1)
        self.assertIn("so nothing is built", printed)


class Image(Runner):
    """The build image: main's published one, when built from the same files, or a new build."""

    def setUp(self) -> None:
        super().setUp()
        self.root = self.place / "laws"
        write(self.root / "Dockerfile", "FROM scratch\n")
        write(self.root / "lean-toolchain", "leanprover/lean4:v4.36.0\n")
        self.published = f"ghcr.io/{REPOSITORY}-build:main"
        self.commands: list[list[str]] = []
        self.pulls = True
        self.label: str | None = None

    def runner(self, command: Sequence[str], extra: Mapping[str, str]) -> int:
        """Stand in for docker: a pull works when told to, everything else works."""
        self.assertEqual(extra, {})
        self.commands.append(list(command))
        return 0 if self.pulls or list(command[:2]) != ["docker", "pull"] else 1

    def reader(self, command: Sequence[str]) -> str | None:
        """Stand in for docker image inspect: print the label it was given."""
        self.commands.append(list(command))
        return self.label

    def image(self) -> tuple[int, str]:
        arguments = argparse.Namespace(root=self.root, tag="owl-build")
        return quietly(
            jobs.command_image, arguments, self.environ(), runner=self.runner, reader=self.reader
        )

    def built(self) -> bool:
        return ["docker", "build", "--tag", "owl-build", str(self.root)] in self.commands

    def test_an_image_main_published_from_the_same_files_is_pulled(self) -> None:
        self.label = f"{jobs.image_inputs(self.root)}\n"
        status, printed = self.image()
        self.assertEqual(status, 0)
        self.assertEqual(self.commands[0], ["docker", "pull", "--quiet", self.published])
        self.assertEqual(self.commands[-1], ["docker", "tag", self.published, "owl-build"])
        self.assertFalse(self.built())
        self.assertIn("Pulled", printed)

    def test_the_pull_holds_no_credential(self) -> None:
        self.label = jobs.image_inputs(self.root)
        self.image()
        self.assertFalse(any("login" in command for command in self.commands))

    def test_an_image_that_cannot_be_pulled_is_built(self) -> None:
        self.pulls = False
        status, printed = self.image()
        self.assertEqual(status, 0)
        self.assertTrue(self.built())
        self.assertIn("could not be pulled without a credential", printed)

    def test_an_image_built_from_other_files_is_built_again(self) -> None:
        for label in ("0" * 64, "<no value>", None):
            with self.subTest(label=label):
                self.commands, self.label = [], label
                status, _ = self.image()
                self.assertEqual(status, 0)
                self.assertTrue(self.built())
                self.assertNotIn(["docker", "tag", self.published, "owl-build"], self.commands)

    def test_each_file_the_image_is_built_from_changes_the_digest(self) -> None:
        before = jobs.image_inputs(self.root)
        write(self.root / "lean-toolchain", "leanprover/lean4:v4.37.0\n")
        after_toolchain = jobs.image_inputs(self.root)
        write(self.root / "Dockerfile", "FROM scratch\nRUN true\n")
        self.assertEqual(len({before, after_toolchain, jobs.image_inputs(self.root)}), 3)

    def test_a_failed_build_fails(self) -> None:
        self.pulls = False
        arguments = argparse.Namespace(root=self.root, tag="owl-build")
        status, _ = quietly(
            jobs.command_image,
            arguments,
            self.environ(),
            runner=lambda command, extra: 1,
            reader=self.reader,
        )
        self.assertEqual(status, jobs.FAILED)

    def test_the_label_the_image_workflow_writes(self) -> None:
        arguments = argparse.Namespace(root=self.root)
        status, printed = quietly(jobs.command_image_label, arguments, self.environ())
        self.assertEqual(status, 0)
        self.assertEqual(printed, f"owl.build-inputs={jobs.image_inputs(self.root)}\n")


class Build(Runner):
    def build(
        self,
        budget: memory.Budget = NO_BUDGET,
        peaks: Mapping[str, int] | None = None,
        status: int = 0,
        *,
        own: bool = True,
    ) -> tuple[int, str, list[list[str]]]:
        """Run the build job on a staged folder; return its status, what it printed, its commands.

        Its Lean processes take `peaks`, read from a stand-in for /proc. With `own`, the
        staged folder is the checkout the job runs from, as in ci.yml's build and the
        image; without, it holds a pull request's files on main's, as in the verdict.
        """
        staged = self.place / "lean"
        staged.mkdir(exist_ok=True)
        checkout = staged.resolve() if own else self.place / "main"
        commands: list[list[str]] = []

        def runner(command: Sequence[str], extra: Mapping[str, str]) -> int:
            del extra
            commands.append(list(command))
            return status

        proc = owl_testing.fake_proc(Path(tempfile.mkdtemp(dir=self.place)) / "proc", peaks or {})
        arguments = argparse.Namespace(staged=staged, image="owl-build")
        with mock.patch.object(jobs, "ROOT", checkout):
            ended, printed = quietly(
                jobs.command_build,
                arguments,
                self.environ(),
                runner=runner,
                budget=budget,
                measure=lambda: memory.Sampler(proc),
            )
        return ended, printed, commands

    def test_the_build_can_write_only_lake(self) -> None:
        status, _, commands = self.build()
        self.assertEqual(status, 0)
        [command] = commands
        staged = self.place / "lean"
        self.assertEqual(command[:5], ["docker", "run", "--rm", "--network", "none"])
        self.assertEqual(volumes(command), [f"{staged}:/work:ro", f"{staged}/.lake:/work/.lake"])
        self.assertEqual(command[-3:], ["lake", "build", "--wfail"])
        self.assertTrue((staged / ".lake").is_dir())

    def test_lake_runs_two_lean_processes_at_once_in_the_image(self) -> None:
        _, _, [command] = self.build()
        user = command.index("--user")
        self.assertEqual(command[user + 2 : user + 4], ["--env", "LEAN_NUM_THREADS=2"])

    def test_each_module_over_the_budget_builds_first_in_a_run_of_its_own(self) -> None:
        other = "OWL/World/ZZ/Cells/LaborAnnualLeave/Cases.lean"
        budget = memory.Budget(5120, 10, (memory.Listed(other, 6000), memory.Listed(HEAVY, 9000)))
        status, printed, commands = self.build(budget)
        self.assertEqual(status, 0, printed)
        self.assertEqual(
            [command[command.index("owl-build") + 1 :] for command in commands],
            [
                ["lake", "build", "--wfail", other],
                ["lake", "build", "--wfail", HEAVY],
                ["lake", "build", "--wfail"],
            ],
        )
        self.assertIn(
            f"First the 2 modules over the memory budget, one at a time: {other}", printed
        )

    def test_the_build_prints_the_peak_of_each_module(self) -> None:
        status, printed, _ = self.build(peaks={HEAVY: 4000, CELL_FOLDER + "/Encoding.lean": 600})
        self.assertEqual(status, 0, printed)
        self.assertIn(
            "The peak memory of each of the 2 modules the build compiled:\n"
            f"  3.91 GiB  {HEAVY}\n"
            f"  0.59 GiB  {CELL_FOLDER}/Encoding.lean\n",
            printed,
        )

    def test_a_module_over_the_budget_fails_a_build_that_passed(self) -> None:
        status, printed, _ = self.build(peaks={HEAVY: 6144})
        self.assertEqual(status, jobs.FAILED)
        self.assertIn(
            f"::error::{HEAVY} took 6.00 GiB at its peak, more than the budget of 5.00 GiB",
            printed,
        )

    def test_a_module_above_the_warning_warns_and_passes(self) -> None:
        budget = memory.Budget(5120, 10, (), 2560)
        for own in (True, False):
            with self.subTest(own=own):
                status, printed, _ = self.build(budget, peaks={HEAVY: 4000}, own=own)
                self.assertEqual(status, 0, printed)
                self.assertIn(f"::warning::{HEAVY} took 3.91 GiB at its peak. That", printed)
                self.assertNotIn("::error::", printed)
        status, printed, _ = self.build(budget, peaks={HEAVY: 2560})
        self.assertEqual(status, 0, printed)
        self.assertNotIn("::warning::", printed)

    def test_a_listed_module_that_grew_fails_and_one_within_the_budget_must_leave(self) -> None:
        status, printed, _ = self.build(HEAVY_BUDGET, peaks={HEAVY: 9901})
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("a module over the budget may not grow", printed)
        status, printed, _ = self.build(HEAVY_BUDGET, peaks={HEAVY: 5000})
        self.assertEqual(status, jobs.FAILED)
        self.assertIn(f"::error::{HEAVY} took 4.88 GiB at its peak, within the budget", printed)
        self.assertIn("take it off the list in tools/ci/memory.toml", printed)
        status, printed, _ = self.build(HEAVY_BUDGET, peaks={HEAVY: 9900})
        self.assertEqual(status, 0, printed)

    def test_in_the_verdict_a_listed_module_within_the_budget_only_warns(self) -> None:
        # A conversion takes its module off the list in its own change, which main's
        # list, the one the verdict reads, does not hold yet.
        status, printed, _ = self.build(HEAVY_BUDGET, peaks={HEAVY: 900}, own=False)
        self.assertEqual(status, 0, printed)
        self.assertIn(f"::warning::{HEAVY}, which main's tools/ci/memory.toml lists, took", printed)
        self.assertIn("the pull request must take it off the list in its own change", printed)
        self.assertNotIn("::error::", printed)

    def test_in_the_verdict_a_module_that_takes_too_much_still_fails(self) -> None:
        status, printed, _ = self.build(peaks={HEAVY: 6144}, own=False)
        self.assertEqual(status, jobs.FAILED)
        self.assertIn(f"::error::{HEAVY} took 6.00 GiB at its peak, more than the budget", printed)
        status, printed, _ = self.build(HEAVY_BUDGET, peaks={HEAVY: 9901}, own=False)
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("a module over the budget may not grow", printed)

    def test_a_failed_build_fails_and_still_says_what_it_measured(self) -> None:
        status, printed, commands = self.build(HEAVY_BUDGET, peaks={HEAVY: 15000}, status=137)
        self.assertEqual(status, jobs.FAILED)
        self.assertEqual(len(commands), 1)
        self.assertIn(f" 14.65 GiB  {HEAVY}", printed)
        self.assertIn("a module over the budget may not grow", printed)

    def test_a_budget_that_cannot_be_read_builds_nothing(self) -> None:
        commands: list[Sequence[str]] = []

        def runner(command: Sequence[str], extra: Mapping[str, str]) -> int:
            commands.append(command)
            return 0

        arguments = argparse.Namespace(staged=self.place, image="owl-build")
        with mock.patch.object(jobs, "ROOT", self.place):
            status, printed = quietly(jobs.command_build, arguments, self.environ(), runner=runner)
        self.assertEqual(status, jobs.FAILED)
        self.assertEqual(commands, [])
        self.assertIn("::error::tools/ci/memory.toml cannot be read", printed)


class Recheck(Runner):
    """The re-check of what the build wrote, with a stand-in for the containers."""

    def setUp(self) -> None:
        super().setUp()
        self.main = self.place / "main"
        self.staged = self.place / "lean"
        for folder in (self.main, self.staged):
            write(folder / "OWL/Core.lean", "-- Core\n")
            write(folder / "OWL/Topics/Labor/MinimumWage/V1.lean", "-- a topic\n")
            write(folder / "OWL/World/ZZ/Cells/LaborMinimumWage/Encoding.lean", "-- a cell\n")
            write(folder / "OWL/Audit/Main.lean", "-- the audit\n")
            for name in ("OWL/Core.olean", "OWL/Topics/Labor/MinimumWage/V1.olean"):
                write(folder / compiled.LIBRARY / name, f"compiled {name}\n")
        cell = "OWL/World/ZZ/Cells/LaborMinimumWage/Encoding.olean"
        write(self.staged / compiled.LIBRARY / cell, "a cell, compiled\n")
        self.commands: list[list[str]] = []
        self.failing = ""
        self.ending = jobs.Ended(1, 3.0, "")

    def reporter(self, command: Sequence[str]) -> jobs.Ended:
        """Record a command; end the one that holds the failing word as `self.ending` says."""
        self.commands.append(list(command))
        if self.failing and self.failing in command:
            return self.ending
        return jobs.Ended(0, 2.0, "")

    def recheck(self, *, main: bool = True, budget: memory.Budget = NO_BUDGET) -> tuple[int, str]:
        arguments = argparse.Namespace(
            main=self.main if main else None, staged=self.staged, image="owl-build"
        )
        return quietly(
            jobs.command_recheck,
            arguments,
            self.environ(),
            reporter=self.reporter,
            budget=budget,
        )

    def test_mains_kernel_replay_then_its_audits_read_the_build_read_only(self) -> None:
        status, printed = self.recheck()
        self.assertEqual(status, 0, printed)
        self.assertIn("compiled files are main's, byte for byte", printed)
        self.assertIn("Lean's kernel replayed every compiled declaration in 2 s.", printed)
        self.assertIn("The compiled-code audit read the compiled package in 2 s.", printed)
        expected = (
            [jobs.MAIN_AUDIT, "kernel", "--parts", "2"],
            [jobs.MAIN_AUDIT, "axioms"],
            [jobs.MAIN_AUDIT, "code"],
        )
        for command, program in zip(self.commands, expected, strict=True):
            self.assertEqual(command[:5], ["docker", "run", "--rm", "--network", "none"])
            self.assertEqual(volumes(command), [f"{self.main}:/main:ro", f"{self.staged}:/work:ro"])
            self.assertEqual(command[command.index("owl-build") + 1 :], program)

    def test_the_kernel_replays_the_modules_over_the_budget_first_alone(self) -> None:
        status, printed = self.recheck(budget=HEAVY_BUDGET)
        self.assertEqual(status, 0, printed)
        kernel = self.commands[0]
        self.assertEqual(
            kernel[kernel.index("owl-build") + 1 :],
            [jobs.MAIN_AUDIT, "kernel", "--parts", "2", "--alone", HEAVY],
        )
        for command in self.commands[1:]:
            self.assertNotIn("--alone", command)

    def test_a_compiled_core_that_is_not_mains_fails_before_anything_runs(self) -> None:
        library = self.staged / compiled.LIBRARY
        write(library / "OWL/Core.olean", "compiled by a build that ran code\n")
        write(library / "OWL/Core/Extra.olean", "a module no source names\n")
        status, printed = self.recheck()
        self.assertEqual(status, jobs.FAILED)
        self.assertEqual(self.commands, [])
        self.assertIn(
            f"::error::{compiled.LIBRARY}/OWL/Core.olean: differs from main's build", printed
        )
        self.assertIn(
            f"::error::{compiled.LIBRARY}/OWL/Core/Extra.olean: written by the pull request's",
            printed,
        )

    def test_a_library_folder_with_more_than_the_package_fails_before_anything_runs(self) -> None:
        library = self.staged / compiled.LIBRARY
        write(library / "Init/Prelude.olean", "named like Lean's own\n")
        write(library / "Evil\n::notice::forged.olean", "named to forge a command\n")
        status, printed = self.recheck()
        self.assertEqual(status, jobs.FAILED)
        self.assertEqual(self.commands, [])
        self.assertIn(f"::error::{compiled.LIBRARY}/Init: not the package's OWL folder", printed)
        self.assertIn(f"::error::{compiled.LIBRARY}/Evil%0A::notice::forged.olean: not", printed)
        self.assertNotIn("\n::notice::", printed)
        self.assertIn("holds more than the package's own compiled files", printed)

    def test_a_changed_core_is_left_to_the_kernel_and_the_audit(self) -> None:
        write(self.staged / "OWL/Core.lean", "-- Core, changed\n")
        write(self.staged / compiled.LIBRARY / "OWL/Core.olean", "Core, changed, compiled\n")
        status, _ = self.recheck()
        self.assertEqual(status, 0)
        self.assertEqual(len(self.commands), 3)

    def test_without_main_the_checkouts_own_program_runs_read_only(self) -> None:
        write(self.staged / compiled.LIBRARY / "OWL/Core.olean", "the checkout's own\n")
        status, _ = self.recheck(main=False)
        self.assertEqual(status, 0)
        for command, word in zip(self.commands, ("kernel", "axioms", "code"), strict=True):
            self.assertEqual(volumes(command), [f"{self.staged}:/work:ro"])
            start = command.index("owl-build") + 1
            self.assertEqual(command[start : start + 2], [jobs.OWN_AUDIT, word])

    def test_a_declaration_the_kernel_rejects_fails_before_the_audit(self) -> None:
        self.failing = "kernel"
        self.ending = jobs.Ended(1, 9.0, "error: OWL.World.ZZ.Bad: (kernel) type mismatch")
        status, printed = self.recheck()
        self.assertEqual(status, jobs.FAILED)
        self.assertEqual(len(self.commands), 1)
        self.assertIn(
            "::error::The kernel replay failed: Lean's kernel did not accept a compiled "
            "declaration, a module has no compiled file, a compiled module is not one the plan "
            "lists, or a module imports one that the replay does not check. It ended with exit "
            "status 1, after 9 s. The end of its error output:%0Aerror: OWL.World.ZZ.Bad: "
            "(kernel) type mismatch",
            printed,
        )

    def test_a_replay_that_dies_says_of_what_and_how(self) -> None:
        self.failing = "kernel"
        self.ending = jobs.Ended(139, 31.0, "")
        status, printed = self.recheck()
        self.assertEqual(status, jobs.FAILED)
        self.assertEqual(len(self.commands), 1)
        self.assertIn(
            "::error::The kernel replay could not run to its end. It ended with exit status "
            "139: killed by SIGSEGV, after 31 s. It wrote nothing to its error output.",
            printed,
        )

    def test_a_failed_audit_fails(self) -> None:
        self.failing = "axioms"
        self.ending = jobs.Ended(1, 1.0, "error: x depends on [sorryAx]")
        status, printed = self.recheck()
        self.assertEqual(status, jobs.FAILED)
        self.assertIn(
            "::error::The axiom audit failed: a declaration rests on another axiom, a module "
            "has no compiled file, or a compiled module is not one the plan lists. It ended "
            "with exit status 1, after 1 s. The end of its error output:%0Aerror: x depends on "
            "[sorryAx]",
            printed,
        )

    def test_an_audit_that_could_not_run_says_so(self) -> None:
        self.failing = "axioms"
        self.ending = jobs.Ended(2, 1.0, "owl-audit axioms: could not run: no file")
        status, printed = self.recheck()
        self.assertEqual(status, jobs.FAILED)
        self.assertIn(
            "The axiom audit could not run to its end. It ended with exit status 2", printed
        )

    def test_a_failed_axiom_audit_stops_before_the_code_audit(self) -> None:
        self.failing = "axioms"
        status, _ = self.recheck()
        self.assertEqual(status, jobs.FAILED)
        self.assertEqual(len(self.commands), 2)

    def test_code_compiled_from_something_else_fails(self) -> None:
        self.failing = "code"
        self.ending = jobs.Ended(1, 1.0, "error: OWL.World.ZZ.X: x is compiled as y")
        status, printed = self.recheck()
        self.assertEqual(status, jobs.FAILED)
        self.assertIn(
            "::error::The compiled-code audit failed: a declaration is compiled from something "
            "other than the definition the kernel checked, a module has no compiled file, or a "
            "compiled module is not one the plan lists. It ended with exit status 1, after 1 s. "
            "The end of its error output:%0Aerror: OWL.World.ZZ.X: x is compiled as y",
            printed,
        )

    def test_a_code_audit_that_could_not_run_says_so(self) -> None:
        self.failing = "code"
        self.ending = jobs.Ended(2, 1.0, "usage: lake exe owl-audit <command>")
        status, printed = self.recheck()
        self.assertEqual(status, jobs.FAILED)
        self.assertIn(
            "The compiled-code audit could not run to its end. It ended with exit status 2",
            printed,
        )


class Ending(unittest.TestCase):
    """How a program ended, said from its exit status."""

    def test_statuses(self) -> None:
        for status, said in (
            (0, "exit status 0"),
            (2, "exit status 2"),
            (125, "exit status 125: docker could not run the container"),
            (127, "exit status 127: the program was not found"),
            (134, "exit status 134: killed by SIGABRT"),
            (
                137,
                "exit status 137: killed by SIGKILL, the signal the kernel's out-of-memory "
                "killer sends",
            ),
            (139, "exit status 139: killed by SIGSEGV"),
            (-11, "exit status -11: killed by SIGSEGV"),
            (200, "exit status 200: killed by signal 72"),
        ):
            with self.subTest(status=status):
                self.assertEqual(jobs.ending(status), said)

    def test_a_message_keeps_its_lines(self) -> None:
        self.assertEqual(jobs.annotation("100% done\r\nnext"), "100%25 done%0D%0Anext")

    def test_a_program_run_here_is_reported_with_the_end_of_its_error_output(self) -> None:
        lines = "".join(f"line {n}\\n" for n in range(20))
        script = f"import sys; sys.stderr.write('{lines}'); sys.exit(3)"
        shown = io.StringIO()
        with contextlib.redirect_stderr(shown):
            ended = jobs.run_reporting([sys.executable, "-I", "-c", script])
        self.assertEqual(ended.status, 3)
        self.assertEqual(ended.errors.splitlines(), [f"line {n}" for n in range(8, 20)])
        self.assertIn("line 0\nline 1\n", shown.getvalue())

    def test_a_program_a_signal_killed_is_reported_by_the_signal(self) -> None:
        script = "import os, signal; os.kill(os.getpid(), signal.SIGKILL)"
        ended = jobs.run_reporting([sys.executable, "-I", "-c", script])
        self.assertEqual(ended.status, -9)
        self.assertEqual(
            jobs.ending(ended.status),
            "exit status -9: killed by SIGKILL, the signal the kernel's out-of-memory killer sends",
        )


class Stage(Runner):
    def test_a_pull_request_is_staged_over_main(self) -> None:
        root = owl_testing.init(self.place / "laws")
        owl_testing.commit(root, {"lakefile.toml": "main\n", "OWL/A.lean": "-- a\n"}, "start")
        owl_testing.git(root, "checkout", "--quiet", "-b", "pull")
        head = owl_testing.commit(root, {"OWL/B.lean": "-- b\n", "lakefile.toml": "pr\n"}, "pr")
        owl_testing.git(root, "checkout", "--quiet", "main")
        self.event(pull_event(head={"sha": head}))
        into = self.place / "lean"
        arguments = argparse.Namespace(root=root, into=into)
        status, _ = quietly(jobs.command_stage, arguments, self.environ())
        self.assertEqual(status, 0)
        self.assertEqual((into / "lakefile.toml").read_text(), "main\n")
        self.assertEqual((into / "OWL/B.lean").read_text(), "-- b\n")
        status, printed = quietly(jobs.command_stage, arguments, self.environ())
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("is not empty", printed)


def write_examples(folder: Path, *, keep_fixture: bool = False) -> None:
    """Write the three export examples where the export would, without their fixture."""
    for name, path in (
        ("board.json", "board.json"),
        ("cell.json", "cells/ZZ/labor.minimum-wage.json"),
        ("matrix.json", "matrix/labor.minimum-wage/1.json"),
    ):
        data = json.loads((EXAMPLES / name).read_text(encoding="utf-8"))
        if not keep_fixture:
            data.pop("fixture", None)
        target = folder / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(json.dumps(data), encoding="utf-8")


class Data(Runner):
    def setUp(self) -> None:
        super().setUp()
        self.root = self.place / "laws"
        self.root.mkdir()
        self.out = self.place / "data"
        self.commands: list[tuple[Sequence[str], Mapping[str, str]]] = []
        self.inputs = jobs.ExportInputs(self.place / "inputs" / "texts", REPOSITORY, HEAD)
        self.prepared: list[Path] = []
        self.sync_status = 0

    def runner(self, command: Sequence[str], extra: Mapping[str, str]) -> int:
        """Stand in for a command: the export writes the examples, the sync gives its status."""
        self.commands.append((list(command), dict(extra)))
        if any(part.endswith(jobs.EXPORT_PROGRAM) for part in command):
            write_examples(self.out)
        return self.sync_status if command[0] == "aws" else 0

    def prepare(
        self, root: Path, into: Path, cache: Path, environ: Mapping[str, str]
    ) -> jobs.ExportInputs:
        """Stand in for fetching the mirror and the ledger: give the inputs of the test."""
        del root, environ
        self.prepared.extend((into, cache))
        return self.inputs

    def data(
        self,
        cache: str = "cache",
        library: Path | None = None,
        built: Path | None = None,
        budget: memory.Budget = NO_BUDGET,
    ) -> tuple[int, str]:
        """Run the data job in the image."""
        arguments = argparse.Namespace(
            root=self.root,
            out=self.out,
            inputs=self.place / "inputs",
            cache=str(self.place / cache) if cache else "",
            image="owl-build",
            library=library,
            built=built,
        )
        return quietly(
            jobs.command_data,
            arguments,
            self.environ(),
            runner=self.runner,
            prepare=self.prepare,
            budget=budget,
            measure=unmeasured,
        )

    def export(self) -> list[str]:
        """Return the command that ran the export."""
        return next(
            list(command)
            for command, _ in self.commands
            if any(part.endswith(jobs.EXPORT_PROGRAM) for part in command)
        )

    def upload(self, **extra: str) -> tuple[int, str]:
        """Run the upload job."""
        arguments = argparse.Namespace(source=self.out)
        return quietly(jobs.command_upload, arguments, self.environ(**extra), runner=self.runner)

    def test_without_the_export_there_is_nothing_to_build(self) -> None:
        (self.root / "lakefile.toml").write_text('name = "OpenWorldLaws"\n')
        status, printed = self.data()
        self.assertEqual(status, 0)
        self.assertIn("Export not built yet", printed)
        self.assertEqual(self.commands, [])
        self.assertEqual(self.outputs(), ["files=0"])

    def test_the_export_runs_with_no_network_and_its_files_are_checked(self) -> None:
        (self.root / "lakefile.toml").write_text('[[lean_exe]]\nname = "owl-export"\n')
        status, printed = self.data()
        self.assertEqual(status, 0, printed)
        self.assertEqual(self.prepared, [self.place / "inputs", self.place / "cache"])
        command = self.export()
        self.assertEqual(command[:2], ["docker", "run"])
        self.assertIn("--network", command)
        self.assertEqual(command[command.index("--network") + 1], "none")
        self.assertIn(f"{self.place / 'inputs' / 'texts'}:/texts:ro", command)
        tail = command[command.index("owl-export") :]
        self.assertEqual(
            tail,
            ["owl-export", "/out", "--texts", "/texts", "--repo", REPOSITORY, "--commit", HEAD],
        )
        self.assertIn("no ledger, since the repository has no ledger branch yet", printed)
        self.assertIn("3 data files checked, 0 problems", printed)
        self.assertEqual(self.outputs(), ["files=3"])

    def test_the_ledger_and_its_points_are_read_only_to_the_export(self) -> None:
        (self.root / "lakefile.toml").write_text('[[lean_exe]]\nname = "owl-export"\n')
        ledger = self.place / "inputs" / "ledger"
        scores = self.place / "inputs" / "points" / "points.json"
        self.inputs = jobs.ExportInputs(
            self.inputs.texts, REPOSITORY, HEAD, ledger, "cd" * 20, scores
        )
        status, printed = self.data()
        self.assertEqual(status, 0, printed)
        command = self.export()
        self.assertIn(f"{ledger}:/ledger:ro", command)
        self.assertIn(f"{scores.parent}:/points:ro", command)
        self.assertEqual(
            command[-6:],
            [
                "--ledger",
                "/ledger",
                "--ledger-commit",
                "cd" * 20,
                "--points",
                "/points/points.json",
            ],
        )
        self.assertIn(f"the ledger at {'cd' * 20}, with the points computed from it", printed)

    def test_the_whole_package_builds_before_the_export_the_listed_modules_first(self) -> None:
        (self.root / "lakefile.toml").write_text('[[lean_exe]]\nname = "owl-export"\n')
        status, printed = self.data(budget=HEAVY_BUDGET)
        self.assertEqual(status, 0, printed)
        builds = [command for command, _ in self.commands if "build" in command]
        self.assertEqual(
            [command[command.index("owl-build") + 1 :] for command in builds],
            [["lake", "build", "--wfail", HEAVY], ["lake", "build", "--wfail"]],
        )
        self.assertEqual(self.commands[2][0], self.export())
        self.assertTrue((self.root / ".lake").is_dir())
        self.assertIn("this machine has no /proc", printed)
        export = self.export()
        self.assertEqual(export[export.index("--env") + 1], "LEAN_NUM_THREADS=2")

    def test_a_package_that_does_not_build_runs_no_export(self) -> None:
        (self.root / "lakefile.toml").write_text('[[lean_exe]]\nname = "owl-export"\n')
        self.sync_status = 0

        def runner(command: Sequence[str], extra: Mapping[str, str]) -> int:
            self.commands.append((list(command), dict(extra)))
            return 1 if "build" in command else 0

        self.runner = runner  # type: ignore[method-assign]
        status, printed = self.data()
        self.assertEqual(status, jobs.FAILED)
        self.assertEqual(len(self.commands), 1)
        self.assertIn("::error::The package does not build, so the export does not run.", printed)
        self.assertEqual(self.outputs(), ["files=0"])

    def test_a_kept_build_is_not_built_again(self) -> None:
        (self.root / "lakefile.toml").write_text('[[lean_exe]]\nname = "owl-export"\n')
        library = self.place / "library.tar"
        with tarfile.open(library, "w"):
            pass
        status, printed = self.data(built=library)
        self.assertEqual(status, 0, printed)
        self.assertFalse(any("build" in command for command, _ in self.commands))

    def test_without_the_image_the_export_reads_the_points_where_they_are(self) -> None:
        ledger = self.place / "inputs" / "ledger"
        scores = self.place / "inputs" / "points" / "points.json"
        inputs = jobs.ExportInputs(self.inputs.texts, REPOSITORY, HEAD, ledger, "cd" * 20, scores)
        command = jobs.export_command(self.root, self.out, None, inputs)
        self.assertEqual(
            command[-6:],
            ["--ledger", str(ledger), "--ledger-commit", "cd" * 20, "--points", str(scores)],
        )

    def test_without_the_export_s_inputs_nothing_runs(self) -> None:
        (self.root / "lakefile.toml").write_text('[[lean_exe]]\nname = "owl-export"\n')

        def refuse(*_: object) -> jobs.ExportInputs:
            raise jobs.InputError("the text mirror: texts-pin.toml pins no mirror commit yet")

        arguments = argparse.Namespace(
            root=self.root,
            out=self.out,
            inputs=self.place / "inputs",
            cache=str(self.place / "cache"),
            image="owl-build",
            library=None,
            built=None,
        )
        status, printed = quietly(
            jobs.command_data, arguments, self.environ(), runner=self.runner, prepare=refuse
        )
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("::error::the text mirror: texts-pin.toml pins no mirror commit yet", printed)
        self.assertEqual(self.commands, [])
        self.assertEqual(self.outputs(), ["files=0"])

    def build_library(self) -> None:
        """Leave in the checkout's .lake what a build leaves: a compiled module and the program."""
        write(self.root / ".lake/build/lib/lean/OWL/Core.olean", "compiled\n")
        write(self.root / ".lake/build/bin/owl-export", "program\n")
        write(self.root / ".lake/build/ir/OWL/Core.c", "not kept\n")

    def test_the_compiled_library_is_kept_once_every_file_passed(self) -> None:
        (self.root / "lakefile.toml").write_text('[[lean_exe]]\nname = "owl-export"\n')
        self.build_library()
        library = self.place / "library" / "library.tar"
        status, printed = self.data(library=library)
        self.assertEqual(status, 0, printed)
        with tarfile.open(library) as archive:
            names = sorted(member.name for member in archive.getmembers() if member.isfile())
        self.assertEqual(
            names, [".lake/build/bin/owl-export", ".lake/build/lib/lean/OWL/Core.olean"]
        )
        self.assertEqual(self.outputs(), ["files=3"])

    def test_a_build_that_left_no_library_publishes_nothing(self) -> None:
        (self.root / "lakefile.toml").write_text('[[lean_exe]]\nname = "owl-export"\n')
        status, printed = self.data(library=self.place / "library.tar")
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("::error::the compiled library could not be kept", printed)
        self.assertEqual(self.outputs(), ["files=0"])

    def test_the_second_export_runs_the_kept_program_with_no_build(self) -> None:
        (self.root / "lakefile.toml").write_text('[[lean_exe]]\nname = "owl-export"\n')
        self.build_library()
        library = self.place / "library.tar"
        jobs.write_library(self.root, library)
        shutil.rmtree(self.root / ".lake")
        status, printed = self.data(built=library)
        self.assertEqual(status, 0, printed)
        self.assertEqual((self.root / ".lake/build/bin/owl-export").read_text(), "program\n")
        self.assertFalse((self.root / ".lake/build/ir").exists())
        command = self.commands[0][0]
        self.assertEqual(
            command[command.index("owl-build") + 1 :][:4],
            ["lake", "env", ".lake/build/bin/owl-export", "/out"],
        )
        self.assertEqual(self.outputs(), ["files=3"])

    def test_a_kept_library_that_holds_anything_else_is_never_unpacked(self) -> None:
        (self.root / "lakefile.toml").write_text('[[lean_exe]]\nname = "owl-export"\n')
        for name, kind in (
            ("lakefile.toml", tarfile.REGTYPE),
            (".lake/build/lib/lean/../../../../lakefile.toml", tarfile.REGTYPE),
            (".lake/build/bin/owl-export", tarfile.SYMTYPE),
        ):
            with self.subTest(name):
                library = self.place / "stray.tar"
                with tarfile.open(library, "w") as archive:
                    member = tarfile.TarInfo(name)
                    member.type = kind
                    member.linkname = "/bin/sh" if kind == tarfile.SYMTYPE else ""
                    archive.addfile(member, io.BytesIO(b"") if kind == tarfile.REGTYPE else None)
                self.commands.clear()
                status, printed = self.data(built=library)
                self.assertEqual(status, jobs.FAILED)
                self.assertIn("holds more than the build", printed)
                self.assertEqual(self.commands, [])
                self.assertEqual(
                    (self.root / "lakefile.toml").read_text(), '[[lean_exe]]\nname = "owl-export"\n'
                )

    def test_the_mirror_needs_a_cache(self) -> None:
        (self.root / "lakefile.toml").write_text('[[lean_exe]]\nname = "owl-export"\n')
        status, printed = self.data(cache="")
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("name the mirror's cache", printed)
        self.assertEqual((self.commands, self.prepared), ([], []))

    def test_files_that_break_their_contract_fail(self) -> None:
        write_examples(self.out, keep_fixture=True)
        (self.out / "notes.txt").write_text("x")
        cell = self.out / "cells/ZZ/labor.minimum-wage.json"
        cell.rename(self.out / "cells/ZZ/gov.parties.pluralism.json")
        status, printed = self.upload()
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("a made-up file", printed)
        self.assertIn("notes.txt: not a file the export writes", printed)
        self.assertEqual(self.commands, [])

    def test_nothing_is_uploaded_until_the_settings_exist(self) -> None:
        write_examples(self.out)
        status, printed = self.upload(CLOUDFLARE_ACCOUNT_ID=ACCOUNT)
        self.assertEqual(status, 0)
        self.assertIn("Nothing uploaded", printed)
        self.assertIn(
            "not set yet: R2_ACCESS_KEY_ID, R2_SECRET_ACCESS_KEY, OWL_DATA_BUCKET.", printed
        )
        self.assertEqual(self.commands, [])

    def test_the_notice_names_the_secrets_that_arrive_empty(self) -> None:
        write_examples(self.out)
        status, printed = self.upload(
            CLOUDFLARE_ACCOUNT_ID="",
            R2_ACCESS_KEY_ID="",
            R2_SECRET_ACCESS_KEY="",
            OWL_DATA_BUCKET="owl-data",
        )
        self.assertEqual(status, 0)
        missing = "CLOUDFLARE_ACCOUNT_ID, R2_ACCESS_KEY_ID, R2_SECRET_ACCESS_KEY"
        self.assertIn(f"The storage settings are not set yet: {missing}.", printed)
        self.assertEqual(self.commands, [])

    def test_with_the_settings_the_files_go_to_the_bucket(self) -> None:
        write_examples(self.out)
        status, printed = self.upload(
            CLOUDFLARE_ACCOUNT_ID=ACCOUNT,
            R2_ACCESS_KEY_ID="key",
            R2_SECRET_ACCESS_KEY=SECRET,
            OWL_DATA_BUCKET="owl-data",
        )
        self.assertEqual(status, 0)
        files = exported.check(self.out).files
        self.assertGreater(files, 1)
        self.assertEqual(
            printed.splitlines()[-1], f"{files} data files synced to the bucket owl-data"
        )
        command, extra = self.commands[0]
        self.assertEqual(list(command[:3]), ["aws", "s3", "sync"])
        self.assertIn("s3://owl-data/", command)
        self.assertIn(f"https://{ACCOUNT}.r2.cloudflarestorage.com", command)
        self.assertEqual(extra["AWS_SECRET_ACCESS_KEY"], SECRET)
        self.assertNotIn(SECRET, " ".join(command))

    def test_a_sync_that_fails_says_so(self) -> None:
        write_examples(self.out)
        self.sync_status = 2
        status, printed = self.upload(
            CLOUDFLARE_ACCOUNT_ID=ACCOUNT,
            R2_ACCESS_KEY_ID="key",
            R2_SECRET_ACCESS_KEY=SECRET,
            OWL_DATA_BUCKET="owl-data",
        )
        self.assertEqual(status, jobs.FAILED)
        self.assertEqual(
            printed.splitlines()[-1],
            "::error::the sync to the bucket owl-data failed, with exit status 2",
        )
        self.assertNotIn("synced", printed)

    def test_a_malformed_setting_fails(self) -> None:
        write_examples(self.out)
        status, printed = self.upload(
            CLOUDFLARE_ACCOUNT_ID="not-an-account",
            R2_ACCESS_KEY_ID="key",
            R2_SECRET_ACCESS_KEY=SECRET,
            OWL_DATA_BUCKET="owl-data",
        )
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("CLOUDFLARE_ACCOUNT_ID", printed)
        self.assertEqual(self.commands, [])


LEDGER_FILE = "cells/ZZ/labor.minimum-wage.json"


class VerdictPinMove(unittest.TestCase):
    """The verdict on a pull request that moves the pin: main's code, the request's pin as data.

    Main pins the first commit of a mirror's history, and the pull request pins another.
    The checks themselves are left out: the test sees which pin they would read.
    """

    mirrors: tempfile.TemporaryDirectory[str]
    remote: owl_texts.MirrorRepository
    pins: dict[str, pin.Pin]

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
        self.cache = Path(folder.name) / "cache"
        self.main = owl_testing.init(Path(folder.name) / "main")
        self.base = owl_testing.commit(
            self.main, {"texts-pin.toml": owl_texts.pin_text(self.pins["old"])}, "main"
        )

    def judge(self, files: Mapping[str, str]) -> tuple[pin.Pin | None, str]:
        """Commit a pull request on main, fetch it as the verdict does, and see the pin it reads."""
        head = owl_testing.commit(self.main, files, "the pull request")
        owl_testing.git(self.main, "checkout", "--quiet", "--detach", self.base)
        request = Request(12, head, "chore: move the pin\n", "zz-author", draft=False)
        report = self.cache.parent / "lint-report.json"
        output = io.StringIO()
        with (
            mock.patch.dict(os.environ, {"OWL_TEXTS_URL": self.remote.url}),
            mock.patch.object(verdict, "examine", return_value=Examined(())) as examine,
            contextlib.redirect_stdout(output),
        ):
            jobs.check_pull(self.main, request, self.cache, report)
        examine.assert_called_once_with(
            self.main, request, cache=self.cache, pinned=mock.ANY, lint_report=report
        )
        return examine.call_args.kwargs["pinned"], output.getvalue()

    def moved(self, pinned: pin.Pin) -> tuple[pin.Pin | None, str]:
        return self.judge({"texts-pin.toml": owl_texts.pin_text(pinned)})

    def cached(self, name: str) -> bool:
        return mirror.has_commit(
            mirror.cache_repository(self.cache, owl_texts.REPO), self.pins[name].commit
        )

    def test_a_move_along_main_is_read_at_the_pull_requests_pin(self) -> None:
        pinned, output = self.moved(self.pins["grown"])
        self.assertEqual(pinned, self.pins["grown"])
        old, new = self.pins["old"].commit[:12], self.pins["grown"].commit[:12]
        self.assertIn(f"the pin moves from {old} to {new} of {owl_texts.REPO}: both", output)

    def test_a_commit_off_mains_history_is_neither_fetched_nor_read(self) -> None:
        pinned, output = self.moved(self.pins["fork"])
        self.assertIsNone(pinned)
        self.assertFalse(self.cached("fork"))
        self.assertIn("is not on the main branch of", output)

    def test_a_pin_of_another_repository_is_neither_fetched_nor_read(self) -> None:
        other = pin.Pin("someone/open-world-texts", *list(vars(self.pins["grown"]).values())[1:])
        pinned, output = self.moved(other)
        self.assertIsNone(pinned)
        self.assertFalse(self.cache.joinpath("texts", "someone--open-world-texts.git").exists())
        self.assertIn("the pin names the repository someone/open-world-texts", output)

    def test_a_change_that_leaves_the_pin_reads_mains(self) -> None:
        pinned, output = self.judge({"README.md": "A change.\n"})
        self.assertIsNone(pinned)
        self.assertNotIn("the pin moves", output)
        self.assertFalse(mirror.history_repository(self.cache, owl_texts.REPO).exists())

    def test_a_pin_file_that_cannot_be_read_moves_nothing_here(self) -> None:
        pinned, _ = self.judge({"texts-pin.toml": "commit = 1\n"})
        self.assertIsNone(pinned)
        self.assertFalse(mirror.history_repository(self.cache, owl_texts.REPO).exists())

    def test_nothing_is_fetched_for_a_move_off_mains_own_repository(self) -> None:
        other = pin.Pin("someone/open-world-texts", *list(vars(self.pins["old"]).values())[1:])
        for mains in ("not a pin\n", owl_texts.pin_text(other)):
            with self.subTest(mains=mains):
                head = owl_testing.commit(
                    self.main, {"texts-pin.toml": owl_texts.pin_text(self.pins["grown"])}, "move"
                )
                owl_testing.git(self.main, "checkout", "--quiet", "--detach", self.base)
                (self.main / "texts-pin.toml").write_text(mains, encoding="utf-8")
                request = Request(12, head, "chore: move the pin\n", "zz-author", draft=False)
                with (
                    mock.patch.dict(os.environ, {"OWL_TEXTS_URL": self.remote.url}),
                    mock.patch.object(verdict, "examine", return_value=Examined(())) as examine,
                    contextlib.redirect_stdout(io.StringIO()),
                ):
                    jobs.check_pull(self.main, request, self.cache, None)
                self.assertIsNone(examine.call_args.kwargs["pinned"])
                self.assertFalse(mirror.history_repository(self.cache, owl_texts.REPO).exists())
                owl_testing.git(self.main, "checkout", "--quiet", "--", "texts-pin.toml")


class Inputs(unittest.TestCase):
    """What the data job makes ready for the export, from git repositories on disk."""

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        base = Path(self.folder.name)
        texts = owl_testing.init(base / "texts")
        fixture = {
            path.relative_to(owl_testing.FIXTURE).as_posix(): path.read_bytes()
            for path in owl_testing.FIXTURE.rglob("*")
            if path.is_file()
        }
        self.texts_commit = owl_testing.commit(texts, fixture, "the fixture")
        self.environ = {"GITHUB_REPOSITORY": REPOSITORY, "OWL_TEXTS_URL": texts.as_uri()}
        self.origin = base / "origin.git"
        owl_testing.git(base, "init", "--bare", "--quiet", str(self.origin))
        self.root = owl_testing.init(base / "laws")
        self.head = self.pin(owl_testing.FIXTURE_MANIFEST_SHA256)
        owl_testing.git(self.root, "remote", "add", "origin", str(self.origin))
        self.into = base / "inputs"
        self.cache = base / "cache"
        self.base = base

    def tearDown(self) -> None:
        self.folder.cleanup()

    def pin(self, manifest: str) -> str:
        """Commit a pin of the fixture's commit, with the manifest hash given."""
        text = (
            'schema = "texts-pin/1"\nrepo = "lefttocodify/open-world-texts"\n'
            f'commit = "{self.texts_commit}"\nmanifest_sha256 = "{manifest}"\n'
            'pinned_at = "2026-12-10T04:18:58Z"\n'
        )
        return owl_testing.commit(self.root, {"texts-pin.toml": text}, "pin the mirror")

    def prepare(self) -> tuple[jobs.ExportInputs, str]:
        printed = io.StringIO()
        with contextlib.redirect_stdout(printed):
            inputs = jobs.prepare_inputs(self.root, self.into, self.cache, self.environ)
        return inputs, printed.getvalue()

    def test_the_mirror_at_the_pin_and_no_ledger(self) -> None:
        inputs, printed = self.prepare()
        self.assertIn("every manifest file matches the pin", printed)
        self.assertEqual(
            inputs, jobs.ExportInputs(self.into / "texts", REPOSITORY, self.head, None, None)
        )
        written = {
            path.relative_to(inputs.texts).as_posix(): path.read_bytes()
            for path in inputs.texts.rglob("*")
            if path.is_file()
        }
        self.assertEqual(
            written,
            {
                path.relative_to(owl_testing.FIXTURE).as_posix(): path.read_bytes()
                for path in owl_testing.FIXTURE.rglob("*")
                if path.is_file()
            },
        )

    def test_the_ledger_branch_when_there_is_one(self) -> None:
        ledger = owl_testing.init(self.base / "ledger")
        entry = (EXAMPLES / "ledger.json").read_text(encoding="utf-8")
        ledger_commit = owl_testing.commit(ledger, {LEDGER_FILE: entry}, "a ledger entry")
        owl_testing.git(ledger, "push", "--quiet", str(self.origin), "HEAD:refs/heads/ledger")
        inputs, _ = self.prepare()
        self.assertEqual(inputs.ledger, self.into / "ledger")
        self.assertEqual(inputs.ledger_commit, ledger_commit)
        self.assertEqual((self.into / "ledger" / LEDGER_FILE).read_text(encoding="utf-8"), entry)
        self.assertEqual(inputs.points, self.into / "points" / "points.json")
        assert inputs.points is not None
        computed = json.loads(inputs.points.read_text(encoding="utf-8"))
        self.assertEqual(computed["schema"], "points/1")
        self.assertEqual(computed["ledger_commit"], ledger_commit)
        self.assertEqual(computed["accounts"], [], "Zedland's law is invented: no points")

    def test_a_ledger_branch_with_no_file_is_read_as_no_files(self) -> None:
        # The branch starts as one commit with no parent and the empty tree, which the build
        # job, the data job and the credit job all read before the first entry is written.
        ledger = owl_testing.init(self.base / "ledger")
        tree = owl_testing.git(ledger, "hash-object", "-w", "-t", "tree", "/dev/null").strip()
        commit = owl_testing.git(ledger, "commit-tree", tree, "-m", "ledger: start").strip()
        owl_testing.git(ledger, "push", "--quiet", str(self.origin), f"{commit}:refs/heads/ledger")
        inputs, _ = self.prepare()
        self.assertEqual((inputs.ledger, inputs.ledger_commit), (self.into / "ledger", commit))
        self.assertIn(f"the ledger at {commit}", inputs.describe())
        self.assertEqual(list((self.into / "ledger").iterdir()), [])
        assert inputs.points is not None
        computed = json.loads(inputs.points.read_text(encoding="utf-8"))
        self.assertEqual((computed["ledger_commit"], computed["accounts"]), (commit, []))

    def test_reading_the_ledger_leaves_the_checkout_its_whole_history(self) -> None:
        # The review job and the verdict read the ledger, then who wrote a cell in main's
        # history, which they refuse to read in a checkout that is shallow.
        cell = f"{CELL_FOLDER}/cell.toml"
        added = owl_testing.commit(self.root, {cell: "a cell"}, "feat: a cell")
        book = owl_testing.init(self.base / "ledger")
        entry = (EXAMPLES / "ledger.json").read_text(encoding="utf-8")
        owl_testing.commit(book, {"README.md": "a first commit"}, "ledger: start")
        owl_testing.commit(book, {LEDGER_FILE: entry}, "ledger: a cell")
        owl_testing.git(book, "push", "--quiet", str(self.origin), "HEAD:refs/heads/ledger")
        fetched = jobs.fetch_ledger(self.root, self.into)
        assert fetched is not None
        self.assertEqual(list(assignjob.ledger_files(fetched[0]) or {}), [LEDGER_FILE])
        self.assertEqual(
            owl_testing.git(self.root, "rev-parse", "--is-shallow-repository").strip(), "false"
        )
        commit, _ = assignjob.added_cells(Repository(self.root))[cell]
        self.assertEqual(commit, added)

    def test_a_ledger_whose_points_cannot_be_computed(self) -> None:
        ledger = owl_testing.init(self.base / "ledger")
        entry = (EXAMPLES / "ledger.json").read_text(encoding="utf-8")
        wrong = "cells/ZZ/labor.annual-leave.json"
        owl_testing.commit(ledger, {wrong: entry}, "an entry at the wrong path")
        owl_testing.git(ledger, "push", "--quiet", str(self.origin), "HEAD:refs/heads/ledger")
        with self.assertRaisesRegex(jobs.InputError, "the points could not be computed"):
            self.prepare()

    def test_a_pin_the_mirror_does_not_match(self) -> None:
        self.pin("1" * 64)
        with self.assertRaisesRegex(jobs.InputError, "the text mirror"):
            self.prepare()
        self.assertFalse((self.into / "texts").exists())

    def test_a_folder_that_is_not_empty(self) -> None:
        self.into.mkdir()
        (self.into / "left-over").write_text("x")
        with self.assertRaisesRegex(jobs.InputError, "is not empty"):
            self.prepare()

    def test_a_remote_that_cannot_be_asked(self) -> None:
        owl_testing.git(self.root, "remote", "set-url", "origin", str(self.base / "nowhere"))
        with self.assertRaisesRegex(jobs.InputError, "could not list the ledger branch"):
            self.prepare()


class LedgerJobs(unittest.TestCase):
    """The ledger jobs' command lines, on a repository with the ledger branch or without it."""

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = owl_testing.init(Path(self.folder.name) / "laws")
        owl_testing.commit(self.root, {"README.md": "main\n"}, "chore: start")
        self.entry = json.loads((EXAMPLES / "ledger.json").read_text(encoding="utf-8"))
        del self.entry["fixture"]

    def tearDown(self) -> None:
        self.folder.cleanup()

    def job(self, *arguments: str) -> tuple[int, str]:
        """Run a ledger job on the repository, and return its status and what it printed."""
        return quietly(jobs.main, ["--root", str(self.root), *arguments], {})

    def start(self) -> None:
        """Create the ledger branch, with the example's cell file on it."""
        owl_testing.git(self.root, "branch", "ledger")
        ledger.commit(self.root, {LEDGER_FILE: self.entry}, "ledger: start")

    def test_without_the_branch_each_job_writes_nothing(self) -> None:
        status, printed = self.job(
            "ledger-withdraw", "--merged", "a" * 40, "--reverted", "b" * 40, "--reason", "other"
        )
        self.assertEqual(status, 0)
        self.assertIn("no ledger branch yet", printed)

    def test_a_dispute_recorded_and_decided_from_the_command_line(self) -> None:
        self.start()
        status, printed = self.job(
            "ledger-dispute", "ZZ:labor.minimum-wage", "--issue", "42", "--account",
            "9000000004", "--login", "zz-reader", "--revision", "1", "--checked", "2027-02-03",
        )  # fmt: skip
        self.assertEqual(status, 0, printed)
        self.assertIn("ledger commit", printed)
        status, printed = self.job(
            "ledger-decide", "ZZ:labor.minimum-wage", "--issue", "42", "--outcome", "upheld",
            "--date", "2027-02-10",
        )  # fmt: skip
        self.assertEqual(status, 0, printed)
        record = ledger.read(owl_testing.git(self.root, "show", f"ledger:{LEDGER_FILE}"))
        self.assertEqual(record["disputes"][-1]["outcome"], "upheld")
        status, printed = self.job(
            "ledger-decide", "ZZ:labor.minimum-wage", "--issue", "42", "--outcome", "rejected"
        )
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("::error::", printed)

    def test_a_revert_and_an_importer_from_the_command_line(self) -> None:
        self.start()
        merged = self.entry["contributors"][-1]["commit"]
        status, printed = self.job(
            "ledger-withdraw", "--merged", merged, "--reverted", "e" * 40, "--reason",
            "hidden-gap", "--date", "2027-02-01",
        )  # fmt: skip
        self.assertEqual(status, 0, printed)
        record = ledger.read(owl_testing.git(self.root, "show", f"ledger:{LEDGER_FILE}"))
        self.assertEqual(record["level"], "L1")
        status, printed = self.job(
            "ledger-work", "ZZ", "--kind", "importer", "--publisher",
            "Zedland Office of Legislation", "--account", "9000000005", "--login", "zz-importer",
            "--merged", "7" * 40, "--merged-at", "2026-12-02T08:45:00Z",
        )  # fmt: skip
        self.assertEqual(status, 0, printed)
        work = ledger.read_jurisdiction(
            owl_testing.git(self.root, "show", "ledger:jurisdictions/ZZ.json")
        )
        self.assertEqual(work["work"][0]["publisher"], "Zedland Office of Legislation")

    def test_the_firsts_of_a_board_from_the_command_line(self) -> None:
        self.start()
        board = json.loads((EXAMPLES / "board.json").read_text(encoding="utf-8"))
        del board["fixture"]
        path = Path(self.folder.name) / "board.json"
        path.write_text(json.dumps(board), encoding="utf-8")
        status, printed = self.job("ledger-firsts", "--board", str(path))
        # Zedland is invented, so its cells reach no first.
        self.assertEqual(status, 0, printed)
        self.assertIn("no first", printed)
        status, printed = self.job("ledger-firsts", "--board", str(path.with_name("none.json")))
        self.assertEqual(status, jobs.FAILED)


CELL_FOLDER = "OWL/World/ZZ/Cells/LaborMinimumWage"
PIN = owl_testing.FIXTURE_PIN
PIN_TEXT = (
    f'schema = "texts-pin/1"\nrepo = "{PIN.repo}"\ncommit = "{PIN.commit}"\n'
    f'manifest_sha256 = "{PIN.manifest_sha256}"\npinned_at = "{PIN.pinned_at}"\n'
)
ASKER: dict[str, Any] = {"login": "zz-asker", "id": 9000000004}


def snapshot(key: SnapshotKey) -> dict[str, object]:
    """Give section 3 the requester's id. Section 4 has only a login."""
    fields: dict[str, object] = {
        "publisher": "Zedland Office of Legislation",
        "tier": "official",
        "fetched_at": "2026-12-09T09:00:00Z",
        "requested_by": ASKER["login"],
    }
    if key.provision == "wage-act/3":
        fields["requested_by_id"] = ASKER["id"]
    return fields


class Credit(Runner):
    """The credit job on a main where one cell merged, with its export and a ledger branch."""

    def setUp(self) -> None:
        super().setUp()
        self.root = owl_testing.init(self.place / "laws")
        kit = {"texts-pin.toml": PIN_TEXT, "OWL/World/ZZ/jurisdiction.toml": 'id = "ZZ"\n'}
        first = owl_testing.commit(self.root, kit, "chore: start")
        cell = {
            f"{CELL_FOLDER}/cell.toml": 'id = "ZZ:labor.minimum-wage"\n',
            **{
                f"{CELL_FOLDER}/{name}": "-- invented\n" for name in ("Local.lean", "Encoding.lean")
            },
            **{f"{CELL_FOLDER}/{name}": "-- invented\n" for name in ("Cases.lean", "NOTES.md")},
        }
        message = "feat(ZZ:labor.minimum-wage): encode\n\nAssisted-by: Agent (Model 1)\n"
        self.merged = owl_testing.commit(self.root, cell, message)
        # Another account owns the login now.
        self.github.accounts[ASKER["login"]] = {**ASKER, "id": 9000000005}
        self.github.listed_pulls = [
            self.pull(1, first, []),
            self.pull(2, self.merged, ["kind: cell"]),
            {**self.pull(3, "c" * 40, ["kind: cell"]), "merged_at": None},
        ]
        self.remote = self.place / "remote.git"
        owl_testing.git(self.place, "init", "--quiet", "--bare", str(self.remote))
        owl_testing.git(self.root, "remote", "add", "origin", str(self.remote))
        empty = owl_testing.git(self.root, "hash-object", "-t", "tree", "/dev/null").strip()
        self.start = owl_testing.git(self.root, "commit-tree", empty, "-m", "ledger: start").strip()
        owl_testing.git(self.root, "push", "--quiet", "origin", f"{self.start}:refs/heads/ledger")
        self.export(self.merged, self.start)

    def pull(self, number: int, sha: str, labels: list[str]) -> dict[str, Any]:
        """Return a merged pull request as the REST API lists it."""
        return {
            "number": number,
            "merge_commit_sha": sha,
            "merged_at": f"2026-12-0{number}T10:00:00Z",
            "user": {"login": "zz-author", "id": 9000000001},
            "labels": [{"name": label} for label in labels],
            "body": "",
        }

    def export(self, commit: str, ledger_commit: str | None) -> None:
        """Write the export's examples, as the export of a commit with a ledger commit."""
        folder = self.place / "export"
        shutil.rmtree(folder, ignore_errors=True)
        write_examples(folder)
        board = json.loads((folder / "board.json").read_text(encoding="utf-8"))
        board["built_from"].update(commit=commit, ledger_commit=ledger_commit)
        (folder / "board.json").write_text(json.dumps(board), encoding="utf-8")

    def credit(self, *, dry_run: bool = False) -> tuple[int, str]:
        """Run the credit job, with the mirror's entries made up."""
        arguments = argparse.Namespace(
            root=self.root,
            export=self.place / "export",
            cache=str(self.place / "cache"),
            no_fetch=False,
            dry_run=dry_run,
        )
        with mock.patch.object(jobs, "snapshot_fields", return_value=snapshot):
            return quietly(
                jobs.command_credit, arguments, self.environ(), github=self.github.github()
            )

    def test_a_merge_is_recorded_once_on_the_branch_as_fetched(self) -> None:
        status, printed = self.credit()
        self.assertEqual(status, 0, printed)
        tip = ledger.tip(self.root)
        assert tip is not None
        self.assertEqual(
            self.outputs(), [f"base={self.start}", f"tip={tip}", "recorded=1", "failed=0"]
        )
        summary = (self.place / "summary").read_text(encoding="utf-8")
        self.assertIn("#2, the cell of ZZ:labor.minimum-wage", summary)
        record = ledger.read(owl_testing.git(self.root, "show", f"ledger:{LEDGER_FILE}"))
        author = record["contributors"][0]
        self.assertEqual(
            (author["account"]["account_id"], author["agent"], author["model"]),
            (9000000001, "Agent", "Model 1"),
        )
        cited = record["revisions"][0]["sources"]
        self.assertEqual([source["provision"] for source in cited], ["wage-act/3", "wage-act/4"])
        self.assertEqual(cited[0]["requested_by"], {"account_id": 9000000004, "login": "zz-asker"})
        self.assertEqual(cited[1]["requested_by"], {"account_id": 9000000005, "login": "zz-asker"})
        # The push step moves the remote; the next run fetches it and writes nothing.
        owl_testing.git(self.root, "push", "--quiet", "origin", "ledger")
        (self.place / "output").unlink()
        status, printed = self.credit()
        self.assertEqual(status, 0, printed)
        self.assertEqual(self.outputs(), [f"base={tip}", f"tip={tip}", "recorded=0", "failed=0"])
        self.assertIn(f"The ledger branch stays at `{tip[:12]}`.", printed)

    def test_a_dry_run_commits_nothing(self) -> None:
        status, printed = self.credit(dry_run=True)
        self.assertEqual(status, 0, printed)
        self.assertEqual(ledger.tip(self.root), self.start)
        self.assertIn("recorded=1", self.outputs())

    def test_a_merge_that_cannot_be_recorded_fails_the_job_after_the_others(self) -> None:
        stray = {f"{CELL_FOLDER}/Encoding.lean": "-- amended\n", "README.md": "stray\n"}
        amended = owl_testing.commit(self.root, stray, "fix: amend, and more")
        self.github.listed_pulls.append(self.pull(4, amended, ["kind: amendment"]))
        self.export(amended, self.start)
        status, printed = self.credit()
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("recorded=1", self.outputs())
        self.assertIn("failed=1", self.outputs())
        self.assertIn("#4: its changes do not fit its kind", printed)

    def test_an_export_of_another_commit_is_refused(self) -> None:
        self.export("d" * 40, self.start)
        status, printed = self.credit()
        self.assertEqual(status, jobs.FAILED)
        self.assertIn(f"::error::the export read {'d' * 40}", printed)
        self.assertEqual(self.outputs(), [])

    def test_an_export_that_breaks_its_contract_is_never_read(self) -> None:
        (self.place / "export" / "cells" / "ZZ" / "notes.txt").write_text("x", encoding="utf-8")
        status, printed = self.credit()
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("break their contracts", printed)
        self.assertEqual(ledger.tip(self.root), None)

    def test_without_the_branch_on_github_nothing_is_written(self) -> None:
        owl_testing.git(self.root, "push", "--quiet", "origin", "--delete", "ledger")
        status, printed = self.credit()
        self.assertEqual(status, 0, printed)
        self.assertIn(ledgerjob.NO_BRANCH, printed)
        self.assertEqual(self.outputs(), [])


class Batches(Runner):
    """The batches job, on a ledger branch and a made-up main of the audits' repository."""

    def setUp(self) -> None:
        super().setUp()
        self.root = owl_testing.init(self.place / "laws")
        owl_testing.commit(self.root, {"README.md": "laws\n"}, "chore: start")
        owl_testing.git(self.root, "branch", "ledger")
        self.start = ledger.tip(self.root)
        self.audits = owl_testing.init(self.place / "audits")
        self.merge({"README.md": "audits\n"})

    def merge(self, files: Mapping[str, str]) -> None:
        """Merge a pull request into the audits' main."""
        sha = owl_testing.commit(self.audits, files, "a merge")
        number = len(self.github.listed_pulls) + 1
        user = {"login": "zz-reader", "id": 9000000002}
        merged = {"merge_commit_sha": sha, "merged_at": f"2027-01-0{number}T10:00:00Z"}
        self.github.listed_pulls.append({"number": number, "user": user, **merged})

    def batches(self, *, dry_run: bool = False) -> tuple[int, str]:
        """Run the batches job."""
        arguments = argparse.Namespace(root=self.root, no_fetch=True, dry_run=dry_run)
        environ = {**self.environ(), "OWL_AUDITS_URL": str(self.audits)}
        return quietly(jobs.command_batches, arguments, environ, github=self.github.github())

    def test_with_no_batch_merged_a_run_writes_nothing(self) -> None:
        status, printed = self.batches()
        self.assertEqual((status, ledger.tip(self.root)), (0, self.start), printed)
        self.assertEqual(self.outputs(), [f"tip={self.start}"])

    def test_a_bad_batch_is_a_warning_and_the_good_one_is_committed(self) -> None:
        data = {
            "schema": "finding-batch/1",
            "claim": 7,
            "jurisdiction": "ZZ",
            "release": "ZZ-2026-12-07-1",
            "account": {"account_id": 9000000002, "login": "zz-reader"},
            "agent": None,
            "model": None,
            "read_at": "2026-12-08T15:20:00Z",
            "findings": [
                {"id": f"ZZ:reference-to-repealed:{7:016x}", "answer": "unsure", "quote": None}
                | {"note": "Section 2 may name another act."}
            ],
        }
        self.merge({"reviews/ZZ/6.json": "{}"})
        self.merge({"reviews/ZZ/7.json": json.dumps(data)})
        self.assertEqual(self.batches(dry_run=True)[0], 0)
        self.assertEqual(ledger.tip(self.root), self.start)
        (self.place / "output").unlink()
        status, printed = self.batches()
        self.assertEqual(status, 0, printed)
        self.assertIn("::warning::1 batches were refused", printed)
        self.assertEqual(self.outputs(), [f"tip={ledger.tip(self.root)}"])
        files = ledger.read_branch(self.root) or {}
        self.assertEqual(files["jurisdictions/ZZ.json"]["work"][0]["batch"]["claim"], 7)

    def test_a_repository_that_cannot_be_read_fails_the_step_and_writes_nothing(self) -> None:
        self.audits = self.place / "missing"
        status, printed = self.batches()
        self.assertEqual((status, ledger.tip(self.root)), (jobs.FAILED, self.start), printed)


class LedgerPush(Runner):
    def test_the_branch_is_pushed_to_the_repository_on_github(self) -> None:
        seen: list[tuple[object, ...]] = []

        def push(root: Path, base: str, remote: str, environ: Mapping[str, str]) -> str:
            seen.append((root, base, remote, environ["GITHUB_REPOSITORY"]))
            return "The ledger branch moved."

        arguments = argparse.Namespace(root=self.place, base="a" * 40)
        with mock.patch.object(ledgerpush, "push", push):
            status, printed = quietly(jobs.command_ledger_push, arguments, self.environ())
        self.assertEqual(status, 0, printed)
        remote = f"https://github.com/{REPOSITORY}.git"
        self.assertEqual(seen, [(self.place, "a" * 40, remote, REPOSITORY)])
        self.assertIn("The ledger branch moved.", printed)

    def test_a_refused_push_fails_the_step(self) -> None:
        def refuse(*_: object) -> str:
            raise ledgerpush.PushError("the ledger branch no longer stands at aaaa")

        arguments = argparse.Namespace(root=self.place, base="a" * 40)
        with mock.patch.object(ledgerpush, "push", refuse):
            status, printed = quietly(jobs.command_ledger_push, arguments, self.environ())
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("::error::the ledger branch no longer stands at aaaa", printed)

    def test_the_command_lines(self) -> None:
        parser = jobs.build_parser()
        parsed = parser.parse_args(["credit", "--export", "x", "--cache", "c", "--dry-run"])
        self.assertEqual((parsed.export, parsed.no_fetch, parsed.dry_run), (Path("x"), False, True))
        self.assertEqual(parser.parse_args(["ledger-push", "--base", "b" * 40]).base, "b" * 40)
        with contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit):
            parser.parse_args(["data", "--out", "o", "--library", "a", "--built", "b"])


CELL = "OWL/World/ZZ/Cells/LaborMinimumWage"
TOPIC = "OWL/Topics/Labor/MinimumWage/V1.lean"


def imports_of(*cells: str) -> dict[str, list[str]]:
    """Return the imports of a package of Core, one topic and the given cells."""
    files: dict[str, list[str]] = {"OWL/Core.lean": [], TOPIC: ["OWL/Core.lean"]}
    for cell in cells:
        files[f"{cell}/Local.lean"] = ["OWL/Core.lean", TOPIC]
        files[f"{cell}/Encoding.lean"] = ["OWL/Core.lean", TOPIC, f"{cell}/Local.lean"]
        files[f"{cell}/Cases.lean"] = [f"{cell}/Encoding.lean"]
    return files


class Plan(Runner):
    """The plan of a build, with a stand-in for the audit program that reads the imports."""

    def setUp(self) -> None:
        super().setUp()
        self.main = owl_testing.init(self.place / "main")
        self.files = {
            "OWL/Core.lean": "-- Core\n",
            TOPIC: "import OWL.Core\n",
            f"{CELL}/Local.lean": "-- Local\n",
            f"{CELL}/Encoding.lean": "-- Encoding\n",
            f"{CELL}/Cases.lean": "-- Cases\n",
            f"{CELL}/cell.toml": "id = 'ZZ:labor.minimum-wage'\n",
            "docs/ci.md": "# CI\n",
        }
        self.base = owl_testing.commit(self.main, self.files, "base")
        self.out = self.place / "plan"
        self.commands: list[list[str]] = []

    def runner(self, command: Sequence[str], extra: Mapping[str, str]) -> int:
        """Stand in for the audit program: write the imports where the plan's folder is."""
        del extra
        self.commands.append(list(command))
        write(
            self.out / "imports.json",
            json.dumps({"schema": "imports/1", "files": imports_of(CELL)}),
        )
        return 0

    def plan(self, **options: Any) -> tuple[int, str]:  # noqa: ANN401
        arguments = argparse.Namespace(
            out=self.out,
            image="owl-build",
            main=None,
            staged=None,
            base=None,
            checkout=self.main,
            full=None,
        )
        for key, value in options.items():
            setattr(arguments, key, value)
        return quietly(jobs.command_plan, arguments, self.environ(), runner=self.runner)

    def stage(self, changes: Mapping[str, str | None]) -> Path:
        """Write main's files under OWL/ to a staged folder, with changes."""
        staged = self.place / "staged"
        for path, text in {**self.files, **changes}.items():
            if path.startswith("OWL/") and text is not None:
                write(staged / path, text)
        return staged

    def test_the_verdict_compares_mains_tree_with_the_staged_folder(self) -> None:
        staged = self.stage({f"{CELL}/Encoding.lean": "-- Encoding, changed\n"})
        status, printed = self.plan(main=self.main, staged=staged)
        self.assertEqual(status, 0, printed)
        [command] = self.commands
        self.assertEqual(command[:5], ["docker", "run", "--rm", "--network", "none"])
        self.assertEqual(
            volumes(command), [f"{self.main}:/main:ro", f"{staged}:/work:ro", f"{self.out}:/plan"]
        )
        self.assertEqual(
            command[command.index("owl-build") + 1 :],
            [jobs.MAIN_AUDIT, "imports", "--root", "/work", "--out", "/plan/imports.json"],
        )
        plan = buildplan.read_plan(self.out)
        self.assertEqual(plan.changed, (f"{CELL}/Encoding.lean",))
        self.assertEqual(plan.cells, (CELL,))
        summary = (self.place / "summary").read_text(encoding="utf-8")
        self.assertIn("2 modules affected, 1 of them changed", summary)
        self.assertIn(f"- {CELL}/Encoding.lean", summary)

    def test_the_staged_folder_holding_main_s_files_builds_core_and_the_topics(self) -> None:
        status, printed = self.plan(main=self.main, staged=self.stage({}))
        self.assertEqual(status, 0, printed)
        plan = buildplan.read_plan(self.out)
        self.assertEqual((plan.affected, plan.targets, plan.cells), ((), (), ()))
        self.assertEqual(plan.modules, ("OWL/Core.lean", TOPIC))

    def test_the_check_stage_compares_its_commit_with_the_base(self) -> None:
        owl_testing.commit(self.main, {f"{CELL}/cell.toml": "id = 'ZZ:labor.minimum-wage' \n"}, "c")
        status, printed = self.plan(base=self.base)
        self.assertEqual(status, 0, printed)
        [command] = self.commands
        self.assertEqual(volumes(command), [f"{self.main}:/work:ro", f"{self.out}:/plan"])
        self.assertEqual(command[command.index("owl-build") + 1], jobs.OWN_AUDIT)
        plan = buildplan.read_plan(self.out)
        self.assertEqual(plan.affected, ())
        self.assertEqual(plan.cells, (CELL,))
        self.assertEqual(len(plan.targets), 3)

    def test_a_path_that_asks_for_a_whole_build_reads_no_imports(self) -> None:
        owl_testing.commit(self.main, {"lean-toolchain": "leanprover/lean4:v4.36.0\n"}, "c")
        status, printed = self.plan(base=self.base)
        self.assertEqual(status, 0, printed)
        self.assertEqual(self.commands, [])
        self.assertTrue(buildplan.read_plan(self.out).whole)
        self.assertIn("lean-toolchain: the Lean toolchain", printed)
        self.assertFalse((self.out / buildplan.MODULES_FILE).exists())

    def test_a_plan_made_with_full_is_whole_for_the_reason_given(self) -> None:
        status, printed = self.plan(full="the daily check of main")
        self.assertEqual(status, 0, printed)
        self.assertEqual(self.commands, [])
        self.assertEqual(buildplan.read_plan(self.out).full, ("the daily check of main",))

    def test_a_program_that_cannot_read_the_imports_fails_the_plan(self) -> None:
        staged = self.stage({f"{CELL}/Encoding.lean": "-- changed\n"})
        arguments = argparse.Namespace(
            out=self.out,
            image="owl-build",
            main=self.main,
            staged=staged,
            base=None,
            checkout=self.main,
            full=None,
        )
        status, printed = quietly(
            jobs.command_plan, arguments, self.environ(), runner=lambda command, extra: 2
        )
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("could not read the imports", printed)
        self.assertFalse((self.out / buildplan.PLAN_FILE).exists())

    def test_options_that_name_no_change_fail(self) -> None:
        status, printed = self.plan()
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("give --main with --staged, --base, or --full", printed)


class PlannedBuild(Runner):
    """The build, re-check and export after a plan of part of the package."""

    def setUp(self) -> None:
        super().setUp()
        self.staged = self.place / "lean"
        self.planned = self.place / "plan"
        self.plan = buildplan.make_plan(
            [f"{CELL}/Encoding.lean"], imports_of(CELL, "OWL/World/ZZ/Cells/B")
        )
        buildplan.write_plan(self.plan, self.planned)
        for module in self.plan.modules:
            write(self.staged / compiled.compiled_file(module), f"compiled {module}\n")
        self.commands: list[list[str]] = []

    def reporter(self, command: Sequence[str]) -> jobs.Ended:
        self.commands.append(list(command))
        return jobs.Ended(0, 2.0, "")

    def recheck(self, plan: Path | None, budget: memory.Budget = NO_BUDGET) -> tuple[int, str]:
        arguments = argparse.Namespace(main=None, staged=self.staged, image="owl-build", plan=plan)
        return quietly(
            jobs.command_recheck,
            arguments,
            self.environ(),
            reporter=self.reporter,
            budget=budget,
        )

    def build(self, budget: memory.Budget = NO_BUDGET) -> tuple[int, str, list[list[str]]]:
        """Run the build job with the plan; return its status, what it printed, its commands."""
        commands: list[list[str]] = []

        def runner(command: Sequence[str], extra: Mapping[str, str]) -> int:
            del extra
            commands.append(list(command))
            return 0

        arguments = argparse.Namespace(staged=self.staged, image="owl-build", plan=self.planned)
        status, printed = quietly(
            jobs.command_build,
            arguments,
            self.environ(),
            runner=runner,
            budget=budget,
            measure=unmeasured,
        )
        return status, printed, commands

    def test_the_build_is_given_core_the_topics_and_the_targets(self) -> None:
        status, printed, commands = self.build()
        self.assertEqual(status, 0, printed)
        [command] = commands
        self.assertEqual(
            volumes(command), [f"{self.staged}:/work:ro", f"{self.staged}/.lake:/work/.lake"]
        )
        self.assertEqual(
            command[command.index("owl-build") + 1 :],
            ["lake", "build", "--wfail", "Core", "Topics", *self.plan.targets],
        )
        self.assertIn("the plan's 3 targets: 5 modules in all", printed)

    def test_one_target_and_one_module_take_the_singular(self) -> None:
        query = "OWL/Queries/ZZ/MinimumWage.lean"
        plan = buildplan.Plan(
            changed=(query,), affected=(query,), targets=(query,), modules=(query,)
        )
        buildplan.write_plan(plan, self.planned)
        status, printed, _ = self.build()
        self.assertEqual(status, 0, printed)
        self.assertIn("the plan's 1 target: 1 module in all.", printed)

    def test_a_whole_plan_builds_the_whole_package(self) -> None:
        buildplan.write_plan(buildplan.whole("the daily check of main"), self.planned)
        _, _, commands = self.build()
        self.assertEqual(commands[0][-3:], ["lake", "build", "--wfail"])

    def test_a_whole_plan_builds_every_listed_module_alone_first(self) -> None:
        buildplan.write_plan(buildplan.whole("the daily check of main"), self.planned)
        _, _, commands = self.build(HEAVY_BUDGET)
        self.assertEqual(
            [command[-4:] for command in commands],
            [["lake", "build", "--wfail", HEAVY], ["owl-build", "lake", "build", "--wfail"]],
        )

    def test_a_partial_plan_builds_alone_only_the_listed_modules_it_compiles(self) -> None:
        elsewhere = "OWL/World/ES/Cells/TaxCorporateIncomeRate/Cases.lean"
        listed = (memory.Listed(f"{CELL}/Cases.lean", 9000), memory.Listed(elsewhere, 11000))
        status, printed, commands = self.build(memory.Budget(5120, 10, listed))
        self.assertEqual(status, 0, printed)
        self.assertEqual(len(commands), 2)
        self.assertEqual(commands[0][-4:], ["lake", "build", "--wfail", f"{CELL}/Cases.lean"])
        self.assertNotIn(elsewhere, [part for command in commands for part in command])
        self.assertIn(
            f"the plan's 3 targets: 5 modules in all.\nFirst the 1 module over the memory "
            f"budget, one at a time: {CELL}/Cases.lean.",
            printed,
        )

    def test_each_reader_is_given_the_plans_list_read_only(self) -> None:
        status, printed = self.recheck(self.planned)
        self.assertEqual(status, 0, printed)
        self.assertIn("The build compiled the 5 modules its plan lists, and no other.", printed)
        for command, word in zip(self.commands, ("kernel", "axioms", "code"), strict=True):
            self.assertEqual(
                volumes(command), [f"{self.staged}:/work:ro", f"{self.planned}:/plan:ro"]
            )
            parts = ["--parts", "2"] if word == "kernel" else []
            self.assertEqual(
                command[command.index("owl-build") + 1 :],
                [jobs.OWN_AUDIT, word, "--modules", "/plan/modules.txt", *parts],
            )

    def test_the_kernel_replays_alone_the_listed_modules_the_plan_compiled(self) -> None:
        elsewhere = "OWL/World/ES/Cells/TaxCorporateIncomeRate/Cases.lean"
        listed = (memory.Listed(f"{CELL}/Cases.lean", 9000), memory.Listed(elsewhere, 11000))
        status, printed = self.recheck(self.planned, memory.Budget(5120, 10, listed))
        self.assertEqual(status, 0, printed)
        self.assertEqual(self.commands[0][-4:], ["--parts", "2", "--alone", f"{CELL}/Cases.lean"])

    def test_a_move_of_the_pin_builds_and_replays_no_listed_module(self) -> None:
        shutil.rmtree(self.staged)
        plan = buildplan.make_plan([pin.PIN_FILE], imports_of(CELL))
        buildplan.write_plan(plan, self.planned)
        for module in plan.modules:
            write(self.staged / compiled.compiled_file(module), f"compiled {module}\n")
        budget = memory.Budget(5120, 10, (memory.Listed(f"{CELL}/Cases.lean", 9000),))
        status, built, commands = self.build(budget)
        self.assertEqual(status, 0, built)
        [command] = commands
        self.assertEqual(
            command[command.index("owl-build") + 1 :],
            ["lake", "build", "--wfail", "Core", "Topics"],
        )
        status, replayed = self.recheck(self.planned, budget)
        self.assertEqual(status, 0, replayed)
        self.assertEqual(self.commands[0][-2:], ["--parts", "2"])
        for printed in (built, replayed):
            self.assertNotIn("::", printed)
            self.assertNotIn("over the memory budget", printed)

    def test_a_listed_module_with_no_compiled_file_fails_before_anything_reads(self) -> None:
        (self.staged / compiled.compiled_file(f"{CELL}/Cases.lean")).unlink()
        status, printed = self.recheck(self.planned)
        self.assertEqual(status, jobs.FAILED)
        self.assertEqual(self.commands, [])
        self.assertIn(f"Cases.olean: missing, so the build left out {CELL}/Cases.lean", printed)

    def test_a_compiled_file_the_plan_does_not_list_fails_before_anything_reads(self) -> None:
        stray = "OWL/World/ZZ/Cells/B/Encoding.lean"
        write(self.staged / compiled.compiled_file(stray), "compiled, and not planned\n")
        audit = "OWL/Audit/Lint.lean"
        write(self.staged / compiled.compiled_file(audit), "the audit's, outside the rule\n")
        status, printed = self.recheck(self.planned)
        self.assertEqual(status, jobs.FAILED)
        self.assertEqual(self.commands, [])
        self.assertIn(f"compiled for {stray}, which the build's plan does not list", printed)
        self.assertNotIn(audit, printed)

    def test_without_a_plan_the_readers_read_every_module(self) -> None:
        write(self.staged / compiled.compiled_file("OWL/World/ZZ/Cells/B/Encoding.lean"), "x\n")
        status, _ = self.recheck(None)
        self.assertEqual(status, 0)
        for command in self.commands:
            self.assertNotIn("--modules", command)


class PlannedData(Runner):
    """The export of the cells a plan marks."""

    def setUp(self) -> None:
        super().setUp()
        self.root = self.place / "laws"
        write(
            self.root / "lakefile.toml",
            '[[lean_exe]]\nname = "owl-export"\n\n[[lean_exe]]\nname = "owl-export-cells"\n',
        )
        self.out = self.place / "data"
        self.planned = self.place / "plan"
        self.commands: list[list[str]] = []
        self.inputs = jobs.ExportInputs(self.place / "inputs" / "texts", REPOSITORY, HEAD)
        self.written = {"needs": [], "scope_known": True}

    def runner(self, command: Sequence[str], extra: Mapping[str, str]) -> int:
        """Stand in for the export of given cells: write the cell example, changed."""
        del extra
        self.commands.append(list(command))
        data = json.loads((EXAMPLES / "cell.json").read_text(encoding="utf-8"))
        data.pop("fixture", None)
        data.update(self.written)
        write(self.out / "cells/ZZ/labor.minimum-wage.json", json.dumps(data))
        return 0

    def data(self, plan: buildplan.Plan, library: Path | None = None) -> tuple[int, str]:
        buildplan.write_plan(plan, self.planned)
        arguments = argparse.Namespace(
            root=self.root,
            out=self.out,
            inputs=self.place / "inputs",
            cache=str(self.place / "cache"),
            image="owl-build",
            library=library,
            built=None,
            plan=self.planned,
        )
        return quietly(
            jobs.command_data,
            arguments,
            self.environ(),
            runner=self.runner,
            prepare=lambda root, into, cache, environ: self.inputs,
        )

    def marked(self) -> buildplan.Plan:
        return buildplan.make_plan([f"{CELL}/cell.toml"], imports_of(CELL))

    def test_the_marked_cells_alone_are_exported_and_checked(self) -> None:
        status, printed = self.data(self.marked())
        self.assertEqual(status, 0, printed)
        [command] = self.commands
        self.assertEqual(command[:5], ["docker", "run", "--rm", "--network", "none"])
        self.assertIn(f"{self.planned}:/plan:ro", volumes(command))
        self.assertEqual(
            command[command.index("owl-build") + 1 :],
            [
                "lake",
                "exe",
                "owl-export-cells",
                "/out",
                "--texts",
                "/texts",
                "--cells",
                "/plan/cells.txt",
                "--repo",
                REPOSITORY,
                "--commit",
                HEAD,
            ],
        )
        self.assertIn("1 data file checked, 0 problems", printed)
        self.assertEqual(self.outputs(), ["files=1"])
        summary = (self.place / "summary").read_text(encoding="utf-8")
        self.assertIn(
            "The export ran the 1 cell the plan marks, and wrote no board or matrix:", summary
        )
        self.assertIn(f"- {CELL}", summary)
        self.assertIn("No file reads a need as missing", summary)

    def test_a_need_and_a_scope_this_export_could_not_know_are_said(self) -> None:
        self.written = {"needs": ["ZZ:gov.judiciary.apex-court"], "scope_known": False}
        status, printed = self.data(self.marked())
        self.assertEqual(status, 0, printed)
        summary = (self.place / "summary").read_text(encoding="utf-8")
        self.assertIn(
            "ZZ:labor.minimum-wage needs ZZ:gov.judiciary.apex-court, "
            "which this export did not run",
            summary,
        )
        self.assertIn("ZZ:labor.minimum-wage: its scope reads as unknown here", summary)

    def test_no_cell_marked_runs_no_export(self) -> None:
        status, printed = self.data(buildplan.make_plan(["docs/ci.md"], imports_of(CELL)))
        self.assertEqual(status, 0, printed)
        self.assertEqual(self.commands, [])
        self.assertEqual(self.outputs(), ["files=0"])
        self.assertIn("No cell is marked", (self.place / "summary").read_text(encoding="utf-8"))

    def test_a_board_from_the_export_of_cells_fails(self) -> None:
        def runner(command: Sequence[str], extra: Mapping[str, str]) -> int:
            self.runner(command, extra)
            write_examples(self.out)
            return 0

        buildplan.write_plan(self.marked(), self.planned)
        arguments = argparse.Namespace(
            root=self.root,
            out=self.out,
            inputs=self.place / "inputs",
            cache=str(self.place / "cache"),
            image="owl-build",
            library=None,
            built=None,
            plan=self.planned,
        )
        status, printed = quietly(
            jobs.command_data,
            arguments,
            self.environ(),
            runner=runner,
            prepare=lambda root, into, cache, environ: self.inputs,
        )
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("board.json: not a cell's file", printed)

    def test_a_partial_build_keeps_no_library(self) -> None:
        status, printed = self.data(self.marked(), library=self.place / "library.tar")
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("keeps no library", printed)
        self.assertEqual(self.commands, [])

    def test_a_whole_plan_runs_the_whole_export(self) -> None:
        status, printed = self.data(buildplan.whole("lakefile.toml: Lake's configuration"))
        # The stand-in writes a cell's file and no board, which the whole export must write.
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("board.json is missing", printed)
        self.assertIn("owl-export", self.commands[0])
        self.assertNotIn("owl-export-cells", self.commands[0])


if __name__ == "__main__":
    unittest.main()
