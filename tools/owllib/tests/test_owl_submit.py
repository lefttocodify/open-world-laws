"""Tests for owl submit, against a fake of the GitHub CLI and a remote on disk."""

from __future__ import annotations

import json
import sys
import tempfile
import unittest
from collections.abc import Mapping, Sequence
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import claims, lintreport, submission
from owllib.checks import base as check_base
from owllib.gitdata import Commit, Repository
from owllib.tests import owl_cells, owl_testing, test_owl_review
from owllib.tests.owl_github import REPOSITORY, FakeGitHub

TEMPLATES = owl_testing.TOOLS.parent / submission.TEMPLATES
CELL = "ZZ:labor.minimum-wage"
BRANCH = "cell/ZZ-labor.minimum-wage"
SUBJECT = "feat(ZZ:labor.minimum-wage): encode the national rate"
TRAILERS = "Assisted-by: Claude Opus 5.5\n\nSigned-off-by: Test Author <test@example.org>"
NOTES = (
    "# Zedland's minimum wage: reading notes\n\nZedland and its law are invented.\n\n"
    "## Choices\n\n- None.\n\n## Left to a person\n\nWhat counts as an apprenticeship.\n"
)
PASSING = [
    check_base.Outcome("scope", check_base.PASSED),
    check_base.Outcome("signoff", check_base.PASSED),
    check_base.Outcome("lint", check_base.PASSED),
    check_base.Outcome("number", check_base.FLAGGED, flags=("a figure no quote is seen to state",)),
]


class GitHubWithPulls(FakeGitHub):
    """The fake, with main's tree and the creation of pull requests."""

    def __init__(self, tools: str) -> None:
        super().__init__(login="ana")
        self.tools = tools
        self.created: list[dict[str, Any]] = []

    def route(
        self, method: str, path: str, values: Mapping[str, str], body: Mapping[str, Any]
    ) -> Any:  # noqa: ANN401
        prefix = f"repos/{REPOSITORY}/"
        if path == f"{prefix}git/trees/main" and method == "GET":
            return {"sha": "0" * 40, "tree": [{"path": "tools", "type": "tree", "sha": self.tools}]}
        if path == f"{prefix}pulls" and method == "POST":
            self.created.append(dict(body))
            return {"number": 9, "html_url": f"https://github.com/{REPOSITORY}/pull/9"}
        return super().route(method, path, values, body)


class Submit(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        top = Path(self.folder.name)
        self.repo = owl_testing.init(top / "laws")
        self.remote = top / "fork.git"
        owl_testing.git(top, "init", "--quiet", "--bare", str(self.remote))
        owl_testing.git(
            self.repo, "remote", "add", "origin", "https://github.com/ana/open-world-laws.git"
        )
        owl_testing.git(self.repo, "config", "remote.origin.pushurl", str(self.remote))
        self.base = owl_testing.commit(
            self.repo,
            {
                **owl_cells.BASE,
                **{
                    f"{submission.TEMPLATES}/{kind}.md": (TEMPLATES / f"{kind}.md").read_text(
                        encoding="utf-8"
                    )
                    for kind in ("cell", "review", "amendment", "refresh")
                },
                "tools/owl": "# the command\n",
            },
            "base",
        )
        owl_testing.git(self.repo, "switch", "--quiet", "-c", BRANCH)
        self.report = top / "lint-report.json"
        self.report.write_text(json.dumps(owl_cells.report()), encoding="utf-8")
        tools = owl_testing.git(self.repo, "rev-parse", "HEAD:tools").strip()
        self.fake = GitHubWithPulls(tools)

    def tearDown(self) -> None:
        self.folder.cleanup()

    def commit_cell(self, message: str = f"{SUBJECT}\n\n{TRAILERS}") -> None:
        files = {**owl_cells.CELL, f"{owl_cells.FOLDER}/NOTES.md": NOTES}
        owl_testing.write(self.repo, files)
        owl_testing.git(self.repo, "add", "--all")
        owl_testing.git(self.repo, "commit", "--quiet", "--no-verify", "-m", message)

    def grant(self, author: str = "ana") -> int:
        return self.fake.add_issue(
            f"Claim: {CELL}", author=author, labels=[claims.CLAIM, claims.GRANTED]
        )

    def submit(
        self,
        outcomes: Sequence[check_base.Outcome] = PASSING,
        *,
        kind: str | None = None,
        model: str | None = None,
        title: str | None = None,
        dry_run: bool = False,
    ) -> tuple[int, str]:
        repository = Repository(self.repo)
        head = repository.resolve("HEAD")
        context = check_base.Context(
            self.repo, repository, self.base, head, lint_report=self.report
        )
        lines: list[str] = []
        status = submission.submit(
            context,
            self.fake.github(),
            kind=kind,
            model=model,
            title=title,
            dry_run=dry_run,
            run_checks=lambda _: list(outcomes),
            write=lines.append,
        )
        return status, "\n".join(lines)

    def pushed(self) -> str:
        return owl_testing.git(self.remote, "branch", "--list").strip()

    def test_opens_a_draft_with_the_template_filled_in(self) -> None:
        self.commit_cell()
        claim = self.grant()
        status, output = self.submit()
        self.assertEqual(status, 0, output)
        self.assertIn(f"https://github.com/{REPOSITORY}/pull/9", output)
        self.assertEqual(self.pushed(), BRANCH)
        [created] = self.fake.created
        self.assertEqual(
            {key: created[key] for key in ("title", "head", "base", "draft")},
            {"title": SUBJECT, "head": f"ana:{BRANCH}", "base": "main", "draft": True},
        )
        body = created["body"]
        self.assertTrue(body.startswith("# Cell\n"))
        for line in (
            f"- Cell id: {CELL}",
            "- Topic version: 1",
            f"- Claim: #{claim}",
            "## Model\n\n- Claude Opus 5.5\n\n## Outcomes",
            "- `apprentice`, an exception in the versions from 2026-01-01 and 2027-01-01: "
            "undetermined, with a `human` blocker. The worker is an apprentice.",
            "- `agriculture`, an exception in the versions from 2026-01-01 and 2027-01-01: "
            "delegated. The worker works in agriculture.",
            "What counts as an apprenticeship.",
            "- number: a figure no quote is seen to state",
            "- [x] `tools/owl check` passes on this cell",
            "- [x] This pull request changes only this cell's folder",
            "- [x] Every commit carries the account owner's sign-off line",
            "- [ ] I, the account owner, read this pull request before marking it ready",
        ):
            with self.subTest(line=line):
                self.assertIn(line, body)
        self.assertNotIn("statutory-rate", body)
        self.assertNotIn("<!-- The agent", body)
        methods = [call.method for call in self.fake.writes()]
        self.assertEqual(methods, ["POST"])

    def test_a_review_is_filled_in_from_its_record(self) -> None:
        files = test_owl_review.review_files(test_owl_review.record(self.base))
        owl_testing.commit(
            self.repo,
            {**owl_cells.CELL, **files},
            f"feat(ZZ:labor.minimum-wage): review the cell\n\n{TRAILERS}",
        )
        self.report.write_text(json.dumps(test_owl_review.with_review()), encoding="utf-8")
        status, output = self.submit(kind="review", dry_run=True)
        self.assertEqual(status, 0, output)
        for line in (
            "# Review\n",
            f"- Cell id: {CELL}",
            "- Assignment: #1",
            "- Kind: cross-read",
            f"- Commit read: {self.base}",
            "## Model\n\n- Claude Opus 5.5\n\n## Provisions found\n\n"
            "- ZZ wage-act/3@2026-01-01, in en",
            "Found by one side only:\n\n"
            "- ZZ wage-act/5@2026-07-01, found by the reviewer: Section 5",
            "## Blind cases\n\n9: 8 in `Cases.lean`, and 1 that left it.\n",
            "## Mismatches\n\n- `new_rate_from_july_2026`, on 2026-07-01: withdrawn. The wording",
            f"From `{test_owl_review.REVIEW}/NOTES.md`, under Not checked:",
            "- number: a figure no quote is seen to state",
        ):
            with self.subTest(line=line):
                self.assertIn(line, output)
        self.assertNotIn("<!-- the issue that assigned", output)
        self.assertNotIn("Pull request #", output)
        self.assertEqual(self.fake.created, [])

    def test_an_amendment_lists_the_cases_it_supersedes(self) -> None:
        read = self.base
        worked = (test_owl_review.WORKED / "Cases.lean").read_text(encoding="utf-8")
        merged = test_owl_review.review_files(test_owl_review.record(read))
        self.base = owl_testing.commit(self.repo, {**owl_cells.CELL, **merged}, "the merged cell")
        moved = test_owl_review.record(read, test_owl_review.supersede())
        owl_testing.commit(
            self.repo,
            {
                **test_owl_review.review_files(
                    moved, cases=test_owl_review.without(worked, test_owl_review.LATER)
                ),
                owl_cells.ENCODING: "-- the encoding, amended\n",
            },
            f"fix(ZZ:labor.minimum-wage): amend the rate\n\n{TRAILERS}",
        )
        status, output = self.submit(kind="amendment", dry_run=True)
        self.assertEqual(status, 0, output)
        self.assertIn(
            "## Superseded cases\n\n- `amended_rate_in_2028`, of review 1: A refresh gave "
            "section 3 a new rate, which this case does not expect.\n",
            output,
        )

    def test_an_amendment_lists_the_new_fields_a_review_takes(self) -> None:
        read = self.base
        cell = owl_cells.ROOT / owl_cells.FOLDER
        local = (cell / "Local.lean").read_text(encoding="utf-8")
        worked = (test_owl_review.WORKED / "Cases.lean").read_text(encoding="utf-8")
        merged = test_owl_review.review_files(test_owl_review.record(read))
        self.base = owl_testing.commit(
            self.repo,
            {**owl_cells.CELL, **merged, test_owl_review.LOCAL: local},
            "the merged cell",
        )
        owl_testing.commit(
            self.repo,
            {
                **test_owl_review.review_files(
                    test_owl_review.record(read), cases=test_owl_review.in_literals(worked)
                ),
                test_owl_review.LOCAL: test_owl_review.with_field(local),
                owl_cells.ENCODING: "-- the encoding, amended\n",
            },
            f"fix(ZZ:labor.minimum-wage): answer for night workers\n\n{TRAILERS}",
        )
        status, output = self.submit(kind="amendment", dry_run=True)
        self.assertEqual(status, 0, output)
        self.assertIn(
            "## Superseded cases\n\n- `night`, a new field of `Local`, in the literals of review "
            "1, with the value that `fromStandard` gives it\n",
            output,
        )

    def test_a_cell_gives_its_choices(self) -> None:
        self.commit_cell()
        self.grant()
        status, output = self.submit(dry_run=True)
        self.assertEqual(status, 0, output)
        notes = f"`{owl_cells.FOLDER}/NOTES.md`"
        self.assertIn("## Outcomes that are not determined\n\n- `apprentice`, an exception", output)
        self.assertIn(
            f"## Choices\n\nFrom {notes}, under Choices:\n\n- None.\n\n"
            "## What could not be checked\n\n"
            f"From {notes}, under Left to a person:\n\nWhat counts as an apprenticeship.",
            output,
        )
        self.assertNotIn("<!-- Each decision the encoding makes", output)

    def test_a_cell_whose_notes_name_no_choice(self) -> None:
        self.commit_cell()
        owl_testing.commit(
            self.repo,
            {f"{owl_cells.FOLDER}/NOTES.md": NOTES.replace("- None.\n\n", "")},
            f"docs(ZZ:labor.minimum-wage): no choices\n\n{TRAILERS}",
        )
        self.grant()
        _, output = self.submit(dry_run=True)
        self.assertIn("## Choices\n\nNone: no NOTES.md names a choice.\n", output)

    def test_an_amendment_or_a_refresh_says_what_a_cell_does(self) -> None:
        self.base = owl_testing.commit(self.repo, {**owl_cells.CELL}, "the merged cell")
        notes = NOTES.replace("an apprenticeship", "an apprenticeship, after the change")
        owl_testing.commit(
            self.repo,
            {
                owl_cells.ENCODING: "-- the encoding, amended\n",
                f"{owl_cells.FOLDER}/NOTES.md": notes,
            },
            f"fix(ZZ:labor.minimum-wage): amend the rate\n\n{TRAILERS}",
        )
        for kind in ("amendment", "refresh"):
            with self.subTest(kind=kind):
                status, output = self.submit(kind=kind, dry_run=True)
                self.assertEqual(status, 0, output)
                self.assertIn(f"\n# {kind.capitalize()}\n", output)
                self.assertIn(
                    "## Outcomes that are not determined\n\n- `apprentice`, an exception in the "
                    "versions from 2026-01-01 and 2027-01-01: undetermined, with a `human` "
                    "blocker. The worker is an apprentice.",
                    output,
                )
                self.assertIn(
                    f"## What could not be checked\n\nFrom `{owl_cells.FOLDER}/NOTES.md`, under "
                    "Left to a person:\n\nWhat counts as an apprenticeship, after the change.\n\n"
                    "Flagged by the checks, for a person to read:\n\n"
                    "- number: a figure no quote is seen to state",
                    output,
                )
                self.assertIn("## Superseded cases\n\nNone.\n", output)
                self.assertNotIn("## Choices", output)
                self.assertNotIn("<!-- What NOTES.md leaves to a person", output)
                self.assertNotIn("- Claim:", output)
        self.assertEqual(self.fake.writes(), [])

    def test_an_amendment_of_the_notes_alone_gives_the_outcomes_too(self) -> None:
        self.base = owl_testing.commit(self.repo, {**owl_cells.CELL}, "the merged cell")
        owl_testing.commit(
            self.repo,
            {f"{owl_cells.FOLDER}/NOTES.md": NOTES},
            f"docs(ZZ:labor.minimum-wage): correct the notes\n\n{TRAILERS}",
        )
        status, output = self.submit(kind="amendment", dry_run=True)
        self.assertEqual(status, 0, output)
        self.assertIn("## Outcomes that are not determined\n\n- `apprentice`, an exception", output)

    def test_no_claim_no_pull_request(self) -> None:
        self.commit_cell()
        self.grant(author="ben")
        status, output = self.submit()
        self.assertEqual(status, 1)
        self.assertIn("no granted claim on ZZ:labor.minimum-wage", output)
        self.assertEqual(self.fake.writes(), [])
        self.assertEqual(self.pushed(), "")

    def test_a_dry_run_sends_nothing(self) -> None:
        self.commit_cell()
        claim = self.grant()
        status, output = self.submit(dry_run=True)
        self.assertEqual(status, 0, output)
        lines = output.splitlines()
        self.assertEqual(
            lines[0], f"owl submit: would push {BRANCH} to origin and open, as a draft:"
        )
        self.assertEqual(lines[1:3], [f"title: {SUBJECT}", f"head: ana:{BRANCH}"])
        self.assertIn(f"- Claim: #{claim}", lines)
        self.assertNotIn("refuse", output)
        self.assertEqual(self.fake.writes(), [])
        self.assertEqual(self.pushed(), "")

    def test_a_dry_run_says_that_a_real_submit_would_refuse(self) -> None:
        self.commit_cell()
        status, output = self.submit(dry_run=True)
        self.assertEqual(status, 1, output)
        lines = output.splitlines()
        self.assertTrue(lines[0].startswith("owl submit: a real submit would refuse"), lines[0])
        self.assertIn(f"head: ana:{BRANCH}", lines)
        self.assertIn("- Claim: <!-- the claim issue, such as #123 -->", lines)
        self.assertEqual(
            lines[-1],
            "owl submit: a real submit would refuse, and send nothing: you hold no granted "
            "claim on ZZ:labor.minimum-wage; claim it with owl claim, and while "
            "CONTRIBUTING.md says that cells cannot be claimed yet, do not submit",
        )
        self.assertEqual(self.fake.writes(), [])
        self.assertEqual(self.pushed(), "")

    def test_refusals(self) -> None:
        self.commit_cell()
        self.grant()
        failing = [*PASSING, check_base.Outcome("quote", check_base.FAILED, ("not found",))]
        cases: list[tuple[str | None, Sequence[check_base.Outcome], str]] = [
            (None, failing, "these checks failed: quote"),
            ("maintenance", PASSING, "has no template"),
        ]
        for kind, outcomes, reason in cases:
            with self.subTest(reason=reason):
                status, output = self.submit(outcomes, kind=kind)
                self.assertEqual(status, 1)
                self.assertIn(reason, output)
        self.fake.tools = "1" * 40
        status, output = self.submit()
        self.assertEqual(status, 1)
        self.assertIn("rebase the branch onto main", output)
        self.assertEqual(self.fake.created, [])

    def test_uncommitted_changes_and_main(self) -> None:
        self.commit_cell()
        self.grant()
        owl_testing.write(self.repo, {"scratch.txt": "notes\n"})
        self.assertIn("commit your changes first", self.submit()[1])
        (self.repo / "scratch.txt").unlink()
        owl_testing.git(self.repo, "switch", "--quiet", "main")
        self.assertIn("not on main", self.submit()[1])

    def test_a_model_is_named(self) -> None:
        self.commit_cell(f"{SUBJECT}\n\nSigned-off-by: Test Author <test@example.org>")
        self.grant()
        status, output = self.submit()
        self.assertEqual(status, 1)
        self.assertIn("--model", output)
        status, output = self.submit(model="Some agent, some model", title="A title")
        self.assertEqual(status, 0, output)
        self.assertIn("## Model\n\n- Some agent, some model\n", self.fake.created[0]["body"])
        self.assertEqual(self.fake.created[0]["title"], "A title")


class Parts(unittest.TestCase):
    def test_models(self) -> None:
        commits = [
            Commit("a", (), "A", "a@x", "s\n\nAssisted-by: Agent, Model 1\n"),
            Commit("b", (), "A", "a@x", "s\n\nCo-Authored-By: Model 1 <noreply@x.example>\n"),
            Commit("c", (), "A", "a@x", "s\n\nassisted-by: Agent, Model 1\n"),
        ]
        self.assertEqual(submission.models(commits), ["Agent, Model 1", "Model 1"])

    def test_remote_head(self) -> None:
        cases = {
            "https://github.com/ana/open-world-laws.git": "ana:topic",
            "git@github.com:ana/open-world-laws.git": "ana:topic",
            f"https://github.com/{REPOSITORY}": "topic",
        }
        for url, head in cases.items():
            with self.subTest(url=url):
                self.assertEqual(submission.remote_head(url, REPOSITORY, "topic"), head)
        with self.assertRaisesRegex(submission.SubmitError, "not a repository on GitHub"):
            submission.remote_head("https://example.org/ana/fork.git", REPOSITORY, "topic")

    def test_fill(self) -> None:
        template = (
            "# Cell\n\n## Cell\n\n- Cell id: <!-- such as JP:x.y -->\n- Claim:\n\n"
            "## Model\n\n<!-- The agent. -->\n\n## Checks\n\n- [ ] `tools/owl check` passes\n"
            "- [ ] I, the account owner, read it\n"
        )
        body = submission.fill(template, {"Cell id": "ZZ:a.b"}, {"Model": "- M"}, lambda text: True)
        self.assertEqual(
            body,
            "# Cell\n\n## Cell\n\n- Cell id: ZZ:a.b\n- Claim:\n\n## Model\n\n- M\n\n"
            "## Checks\n\n- [x] `tools/owl check` passes\n- [x] I, the account owner, read it\n",
        )
        ticked = submission.established(PASSING)
        self.assertTrue(ticked("`tools/owl check` passes on this cell"))
        self.assertFalse(ticked("I, the account owner, read this pull request"))
        self.assertFalse(ticked("`lake build --wfail` passes"))

    def test_outcome_lines(self) -> None:
        data = owl_cells.report()
        cell = owl_cells.cell_of(data)
        part = dict(cell["outcomes"][3], case="no-rule", searched=["laws.zz.example: wage"])
        cell["outcomes"].append(part)
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "lint-report.json"
            path.write_text(json.dumps(data), encoding="utf-8")
            found = lintreport.load(path).cell(owl_cells.FOLDER)
        assert found is not None
        lines = submission.outcome_lines([found])
        self.assertEqual(len(lines), 3)
        self.assertEqual(
            lines[2],
            "- `statutory-rate`, a branch in the version from 2026-01-01: determined and no "
            "rule. Any worker no exception covers. Searched: laws.zz.example: wage.",
        )

    def test_section(self) -> None:
        self.assertEqual(submission.section(NOTES, "Left to a person"), NOTES.split("\n")[-2])
        self.assertEqual(submission.section(NOTES, "Searches"), "")


if __name__ == "__main__":
    unittest.main()
