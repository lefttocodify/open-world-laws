"""Tests of the trusted jobs: what each reads, writes and refuses.

GitHub is the fake in owllib's tests, and the event, the step outputs and the
summary are files in a temporary folder, as on a runner.
"""

from __future__ import annotations

import argparse
import contextlib
import io
import json
import sys
import tempfile
import unittest
from collections.abc import Sequence
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

import jobs
from owllib.checks.base import FAILED, PASSED, Outcome
from owllib.github import GitHub, GitHubError
from owllib.tests import owl_testing
from owllib.tests.owl_github import REPOSITORY, FakeGitHub
from owllib.verdict import Request, VerdictError

HEAD = "ab" * 20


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


def quietly(job: Any, *arguments: Any, **options: Any) -> tuple[int, str]:  # noqa: ANN401
    """Run a job, and return its status and what it printed."""
    printed = io.StringIO()
    with contextlib.redirect_stdout(printed):
        status = job(*arguments, **options)
    return status, printed.getvalue()


class Verdict(Runner):
    def verdict(self, found: Sequence[Outcome], **extra: str) -> tuple[int, str]:
        """Run the verdict job with checks that find `found`."""
        arguments = argparse.Namespace(root=self.place, cache=str(self.place / "cache"))

        def checker(root: Path, request: Request, cache: Path) -> list[Outcome]:
            del root, cache
            self.assertEqual(request.head, HEAD)
            return list(found)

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

        arguments = argparse.Namespace(root=self.place, cache=str(self.place / "cache"))
        status, printed = quietly(
            jobs.command_verdict,
            arguments,
            self.environ(LEAN_RESULT="success"),
            github=broken,
            checker=lambda root, request, cache: [Outcome("scope", PASSED)],
        )
        self.assertEqual(status, jobs.FAILED)
        self.assertIn("HTTP 500", printed)
        self.assertEqual(self.outputs()[0], "state=failure")

    def test_outputs_outside_their_lists_are_refused(self) -> None:
        for values in ({"automatic": "yes\nstate=success"}, {"kind": "Cell"}, {"other": "x"}):
            with self.subTest(values=values), self.assertRaises(VerdictError):
                jobs.write_outputs(self.environ(), values)
        self.assertEqual(self.outputs(), [])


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


if __name__ == "__main__":
    unittest.main()
