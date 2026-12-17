"""Tests for owl next, claim, release and status, against a fake of the GitHub CLI."""

from __future__ import annotations

import contextlib
import io
import sys
import tempfile
import unittest
from collections.abc import Sequence
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import claiming, claimjob, claims, cli
from owllib.claims import Grant
from owllib.github import GitHub, Result
from owllib.tests import owl_github, owl_testing
from owllib.tests.owl_github import FakeGitHub

NOW = claims.parse_time(owl_github.NOW)
CELL = "ZZ:labor.minimum-wage"


class Commands(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = owl_testing.make_world(
            Path(self.folder.name),
            merged=["ZZ/harbour:gov.head-of-state.term-limit"],
            guides=["ZZ", "ZZ/harbour"],
        )
        self.fake = FakeGitHub(login="ana")
        self.fake.actor = owl_github.user("ana")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def owl(self, *arguments: str) -> tuple[int, str]:
        output = io.StringIO()
        with (
            mock.patch.object(cli, "github", self.fake.github),
            contextlib.redirect_stdout(output),
        ):
            status = cli.main(["--root", str(self.root), *arguments])
        return status, output.getvalue()


class Next(Commands):
    def test_open_cells(self) -> None:
        status, output = self.owl("next")
        self.assertEqual(status, 0)
        self.assertEqual(
            output.splitlines(),
            [
                "ZZ:gov.head-of-state.term-limit",
                "ZZ:labor.minimum-wage",
                "ZZ/harbour:labor.minimum-wage",
                "3 of 3 cells that can be claimed",
            ],
        )

    def test_claimed_cells_are_left_out(self) -> None:
        self.fake.add_issue(f"Claim: {CELL}", labels=["claim"])
        self.fake.add_issue(
            "Claim: ZZ/harbour:labor.minimum-wage", labels=["claim", claims.REFUSED], state="closed"
        )
        _, output = self.owl("next", "--jurisdiction", "ZZ", "--limit", "1")
        self.assertEqual(
            output.splitlines(),
            [
                "ZZ:gov.head-of-state.term-limit",
                "1 of 2 cells that can be claimed; add --limit 2 to list them all",
            ],
        )

    def test_a_place_to_open_first(self) -> None:
        (self.root / "OWL/World/ZZ/Harbour/SOURCES.md").unlink()
        status, output = self.owl("next", "--jurisdiction", "ZZ/harbour")
        self.assertEqual(status, 0)
        self.assertEqual(
            output.splitlines(),
            [
                "ZZ/harbour has no source guide yet, so nobody can write its cells: it must be "
                "opened first, as skills/open-country/SKILL.md says.",
                "0 of 0 cells that can be claimed",
            ],
        )
        _, output = self.owl("next", "--jurisdiction", "ZZ")
        self.assertEqual(
            output.splitlines(),
            [
                "1 place below ZZ with law of its own still lacks a source guide or a publisher; "
                "it must be opened first, as skills/open-country/SKILL.md says.",
                "ZZ:gov.head-of-state.term-limit",
                "ZZ:labor.minimum-wage",
                "2 of 2 cells that can be claimed",
            ],
        )

    def test_a_place_that_waits_for_a_publisher(self) -> None:
        owl_testing.make_world(self.root, guides=["ZZ", "ZZ/harbour"], publishers=["ZZ"])
        status, output = self.owl("next", "--jurisdiction", "ZZ/harbour")
        self.assertEqual(status, 0)
        self.assertEqual(
            output.splitlines(),
            [
                "ZZ/harbour has a source guide but no publisher in "
                "OWL/World/ZZ/Harbour/jurisdiction.toml yet, so nobody can write its cells: a "
                "maintainer records one once the guide is reviewed, as "
                "skills/open-country/SKILL.md says.",
                "0 of 0 cells that can be claimed",
            ],
        )
        _, output = self.owl("next", "--jurisdiction", "ZZ")
        self.assertIn("1 place below ZZ with law of its own still lacks a source guide", output)
        self.assertIn("2 of 2 cells that can be claimed", output)

    def test_places_to_open_first_are_counted(self) -> None:
        (self.root / "OWL/World/ZZ/Harbour/SOURCES.md").unlink()
        owl_testing.make_world(self.root, guides=["ZZ"], publishers=["ZZ/harbour"])
        _, output = self.owl("next")
        self.assertEqual(
            output.splitlines(),
            [
                "2 registered places with law of their own still lack a source guide or a "
                "publisher; each must be opened first, as skills/open-country/SKILL.md says.",
                "0 of 0 cells that can be claimed",
            ],
        )

    def test_filters_that_name_nothing(self) -> None:
        self.assertEqual(self.owl("next", "--jurisdiction", "QQ")[0], cli.FAILED)
        status, output = self.owl("next", "--topic", "labor.overtime")
        self.assertEqual(status, cli.FAILED)
        self.assertIn("not a topic defined", output)

    def test_no_topic_yet(self) -> None:
        for path in (self.root / "OWL" / "Topics").rglob("*.lean"):
            path.unlink()
        status, output = self.owl("next")
        self.assertEqual(status, 0)
        self.assertIn("No topic is defined", output)

    def test_github_out_of_reach(self) -> None:
        def offline(arguments: Sequence[str], stdin: str | None) -> Result:
            del arguments, stdin
            return Result(1, "", "no network")

        lines: list[str] = []
        claiming.next_cells(
            self.root,
            GitHub("o/r", offline),
            jurisdiction=None,
            topic=None,
            limit=5,
            write=lines.append,
        )
        self.assertIn("could not be read", lines[0])
        self.assertIn(CELL, lines)


class Claim(Commands):
    def test_a_claim_is_opened_as_the_form_writes_it(self) -> None:
        status, output = self.owl("claim", CELL, "--notes", "Article 7 is missing from the mirror.")
        self.assertEqual(status, 0)
        issue = self.fake.issues[1]
        self.assertEqual(issue["title"], f"Claim: {CELL}")
        self.assertIn("### Notes\n\nArticle 7 is missing from the mirror.", issue["body"])
        self.assertIn(
            "- [X] If I cannot finish, I will release the claim and say why.", issue["body"]
        )
        self.assertIn(issue["html_url"], output)
        parsed = claimjob.issue_from(issue)
        self.assertEqual(claims.requested_cell(parsed), (CELL, None))
        self.assertEqual([call.method for call in self.fake.writes()], ["POST"])

    def test_a_cell_that_cannot_be_claimed(self) -> None:
        status, output = self.owl("claim", "AQ:labor.minimum-wage")
        self.assertEqual(status, cli.FAILED)
        self.assertIn("no law of its own", output)
        self.assertEqual(self.fake.writes(), [])

    def test_a_place_to_open_first_points_to_the_skill(self) -> None:
        (self.root / "OWL/World/ZZ/Harbour/SOURCES.md").unlink()
        status, output = self.owl("claim", "ZZ/harbour:labor.minimum-wage")
        self.assertEqual(status, cli.FAILED)
        self.assertIn(
            "owl claim: ZZ/harbour has no source guide yet, so nobody can write its cells: it "
            "must be opened first, as skills/open-country/SKILL.md says",
            output,
        )
        self.assertEqual(self.fake.writes(), [])

    def test_a_place_that_waits_for_a_publisher_cannot_be_claimed(self) -> None:
        owl_testing.make_world(self.root, guides=["ZZ", "ZZ/harbour"], publishers=["ZZ"])
        status, output = self.owl("claim", "ZZ/harbour:labor.minimum-wage")
        self.assertEqual(status, cli.FAILED)
        self.assertIn(
            "owl claim: ZZ/harbour has a source guide but no publisher in "
            "OWL/World/ZZ/Harbour/jurisdiction.toml yet, so nobody can write its cells: a "
            "maintainer records one once the guide is reviewed, as skills/open-country/SKILL.md "
            "says",
            output,
        )
        self.assertEqual(self.fake.writes(), [])

    def test_a_cell_already_claimed(self) -> None:
        self.fake.add_issue(f"Claim: {CELL}", author="ben", labels=["claim"])
        status, output = self.owl("claim", CELL)
        self.assertEqual(status, cli.FAILED)
        self.assertIn("#1 already claims", output)
        self.assertEqual(self.fake.writes(), [])


class Release(Commands):
    def test_a_release_comments_and_closes(self) -> None:
        number = self.fake.add_issue(f"Claim: {CELL}", labels=["claim", claims.GRANTED])
        status, output = self.owl(
            "release", CELL, "--reason", "The act was repealed; see article 9."
        )
        self.assertEqual(status, 0)
        self.assertEqual(
            self.fake.comments[number][-1]["body"], "Released: The act was repealed; see article 9."
        )
        self.assertEqual(self.fake.issues[number]["state"], "closed")
        self.assertIn(f"Released #{number}", output)

    def test_only_your_own_claim(self) -> None:
        self.fake.add_issue(f"Claim: {CELL}", author="ben", labels=["claim", claims.GRANTED])
        status, output = self.owl("release", CELL, "--reason", "x")
        self.assertEqual(status, cli.FAILED)
        self.assertIn("no open claim on", output)

    def test_a_reason_is_needed(self) -> None:
        self.fake.add_issue(f"Claim: {CELL}", labels=["claim", claims.GRANTED])
        status, output = self.owl("release", CELL, "--reason", "  ")
        self.assertEqual(status, cli.FAILED)
        self.assertIn("say why", output)


class Status(Commands):
    def test_claims_and_pull_requests(self) -> None:
        granted = self.fake.add_issue(f"Claim: {CELL}", labels=["claim", claims.GRANTED])
        marker = claims.marker(Grant(CELL, claims.parse_time("2026-12-08T09:00:00Z")))
        self.fake.add_comment(granted, f"Granted.\n\n{marker}")
        self.fake.add_issue("Claim: ZZ:gov.head-of-state.term-limit", labels=["claim"])
        self.fake.add_issue(f"Claim: {CELL}", author="ben", labels=["claim"])
        failing = owl_github.check_run("lint", "FAILURE", "2026-12-09T12:00:00Z")
        self.fake.pulls.append(owl_github.pull(9, checks=[failing]))
        self.fake.pulls.append(owl_github.pull(10, author="ben"))
        with mock.patch.object(cli, "datetime") as clock:
            clock.now.return_value = NOW
            status, output = self.owl("status")
        self.assertEqual(status, 0)
        lines = output.splitlines()
        self.assertEqual(lines[0], "Claims of @ana:")
        self.assertIn(
            "granted on 2026-12-08, lapses on 2026-12-29 at the latest, or after 7 days without "
            "activity, but not while your pull request for it is ready with no required check "
            "failed",
            lines[1],
        )
        self.assertIn("ZZ:gov.head-of-state.term-limit: waiting for the claim workflow", lines[2])
        self.assertEqual(lines[3], "Open pull requests of @ana:")
        self.assertIn("#9 Pull request 9: checks failing since 2026-12-09", lines[4])
        self.assertEqual(len(lines), 5)

    def test_what_is_said_of_a_pull_requests_checks(self) -> None:
        passed = owl_github.check_run("lint", "SUCCESS", "2026-12-09T12:00:00Z")
        running = owl_github.running("build", "2026-12-09T12:00:00Z")
        for checks, draft, said in (
            ([], False, "#9 Pull request 9: no checks yet"),
            ([passed], False, "#9 Pull request 9: checks passing"),
            ([passed, running], True, "#9 Pull request 9: draft, checks running"),
        ):
            with self.subTest(said=said):
                self.fake.pulls = [owl_github.pull(9, checks=checks, draft=draft)]
                _, output = self.owl("status")
                self.assertEqual(output.splitlines()[-1].strip(), said)

    def test_nothing_open(self) -> None:
        _, output = self.owl("status")
        self.assertIn("@ana holds no open claim.", output)
        self.assertIn("@ana has no open pull request.", output)


if __name__ == "__main__":
    unittest.main()
