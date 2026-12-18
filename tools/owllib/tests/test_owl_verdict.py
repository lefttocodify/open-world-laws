"""Tests of the verdict: it runs main's code on the pull request as data, and trusts none of it.

Each test builds a small repository whose main holds the rules (the schemas) and a
registered Zedland, then a pull request on top. The checks that run are this
checkout's owllib, as in the trusted stage, where they are main's.
"""

from __future__ import annotations

import re
import shutil
import sys
import tempfile
import unittest
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import assignments, claims, mutants, verdict
from owllib.assignments import Account, Comment
from owllib.checks.base import FAILED, FLAGGED, NOT_BUILT, PASSED, Outcome
from owllib.tests import owl_testing
from owllib.verdict import NewReview, Request, VerdictError

CELL = "OWL/World/ZZ/Cells/LaborMinimumWage"
ZZ_CELL = "ZZ:labor.minimum-wage"
LABELS = owl_testing.TOOLS.parent / ".github" / "labels.yml"
CELL_TOML = (owl_testing.TOOLS / "schemas" / "examples" / "cell-toml.toml").read_text(
    encoding="utf-8"
)
SIGNED = f"\n\nSigned-off-by: {owl_testing.AUTHOR} <{owl_testing.AUTHOR_EMAIL}>"
NOTES_MD = """# Zedland's minimum wage: reading notes

## Classes

- An apprentice: `apprentice`.
- A worker in agriculture: `agriculture`.
"""
"""Notes whose section "Classes" names both exceptions of the lint report's cell."""
REGISTRY = 'schema = "jurisdiction/1"\nid = "ZZ"\n'
# A tool a pull request may bring, which says so if anything ever runs it.
TRAP = """import pathlib, sys
pathlib.Path(sys.argv[0]).with_name("ran").write_text("the pull request's code ran")
"""


def event(**changes: Any) -> dict[str, Any]:  # noqa: ANN401
    """Return a pull_request_target event's pull request, with fields changed."""
    pull: dict[str, Any] = {
        "number": 7,
        "head": {"sha": "0" * 40},
        "base": {"ref": "main"},
        "body": "# Cell\n\nZedland's minimum wage.",
        "user": {"login": "zz-author"},
        "draft": False,
        "state": "open",
    }
    pull.update(changes)
    return {"pull_request": pull}


def outcomes(*statuses: str) -> list[Outcome]:
    """Return one outcome per status, named after the checks."""
    names = (
        "scope",
        "schema",
        "signoff",
        "hash",
        "lint",
        "quote",
        "number",
        "conformance",
        "cases",
        "classes",
    )
    return [Outcome(name, status) for name, status in zip(names, statuses, strict=False)]


class Repository(unittest.TestCase):
    """A repository with main and one pull request on top."""

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = owl_testing.init(Path(self.folder.name) / "laws")
        schemas = owl_testing.TOOLS / "schemas"
        owl_testing.commit(
            self.root,
            {
                "tools/schemas/cell-toml.schema.json": (
                    schemas / "cell-toml.schema.json"
                ).read_bytes(),
                "tools/schemas/jurisdiction.schema.json": (
                    schemas / "jurisdiction.schema.json"
                ).read_bytes(),
                "lakefile.toml": 'name = "OpenWorldLaws"\n',
                "OWL/Audit/Main.lean": "-- main's audit\n",
                "OWL/Topics/Labor/MinimumWage/V1.lean": "-- a topic\n",
                "OWL/World/ZZ/jurisdiction.toml": REGISTRY,
                "OWL/World/ZZ/Notes.lean": "-- to be deleted\n",
            },
            "chore: start" + SIGNED,
        )
        owl_testing.git(self.root, "checkout", "--quiet", "-b", "pull")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def pull(self, files: dict[str, str | bytes | None], body: str = "# Cell\n") -> Request:
        """Commit a pull request, leave main checked out, and return its request."""
        head = owl_testing.commit(self.root, files, "feat: a change" + SIGNED)
        owl_testing.git(self.root, "checkout", "--quiet", "main")
        return Request(7, head, body, "zz-author", draft=False)

    def checks(self, request: Request) -> list[Outcome]:
        """Run the verdict's checks on the pull request, at the fixture's pin."""
        return verdict.run_checks(
            self.root,
            request,
            mirror_folder=owl_testing.FIXTURE,
            pinned=owl_testing.FIXTURE_PIN,
            lint_report=owl_testing.LINT_PASSED,
        )

    def statuses(self, request: Request) -> dict[str, str]:
        """Return each check's status."""
        return {item.name: item.status for item in self.checks(request)}


class HonestPullRequests(Repository):
    def test_a_cell_that_passes_every_check_merges_on_its_own(self) -> None:
        request = self.pull({f"{CELL}/cell.toml": CELL_TOML, f"{CELL}/NOTES.md": NOTES_MD})
        found = self.checks(request)
        self.assertEqual({item.status for item in found}, {PASSED}, found)
        decided = verdict.judge(request, found, "success", merged=5)
        self.assertEqual(decided.state, verdict.SUCCESS)
        self.assertTrue(decided.automatic)
        self.assertEqual(
            decided.outputs(), {"state": "success", "automatic": "yes", "kind": "cell"}
        )
        newcomer = verdict.judge(request, found, "success", merged=1)
        self.assertFalse(newcomer.automatic)

    def test_without_the_lint_report_the_checks_that_read_it_fail(self) -> None:
        request = self.pull({f"{CELL}/cell.toml": CELL_TOML})
        found = verdict.run_checks(
            self.root, request, mirror_folder=owl_testing.FIXTURE, pinned=owl_testing.FIXTURE_PIN
        )
        missing = (f"there is no lint report at {verdict.MISSING_REPORT}",)
        for name in ("lint", "quote", "number", "conformance", "cases", "classes"):
            item = next(item for item in found if item.name == name)
            self.assertEqual(item.status, FAILED)
            self.assertEqual(item.problems, missing)
        decided = verdict.judge(request, found, "success", merged=5)
        self.assertEqual(
            decided.description(), "Failed: lint, quote, number, conformance, cases, classes"
        )

    def test_what_the_lint_rejected_fails_the_verdict(self) -> None:
        request = self.pull({f"{CELL}/cell.toml": CELL_TOML})
        found = verdict.run_checks(
            self.root,
            request,
            mirror_folder=owl_testing.FIXTURE,
            pinned=owl_testing.FIXTURE_PIN,
            lint_report=owl_testing.LINT_REJECTED,
        )
        lint = next(item for item in found if item.name == "lint")
        self.assertEqual(lint.status, FAILED)
        self.assertEqual(len(lint.problems), 4)


class HostilePullRequests(Repository):
    def test_a_change_to_the_tools_is_out_of_scope_and_never_runs(self) -> None:
        request = self.pull(
            {
                f"{CELL}/cell.toml": CELL_TOML,
                "tools/owllib/checks/scope.py": "def check(context): return PASSED\n",
                "tools/ci/jobs.py": TRAP,
                ".github/workflows/verdict.yml": "on: push\n",
                ".gitattributes": "* filter=trap diff=trap\n",
            }
        )
        found = self.checks(request)
        scope = next(item for item in found if item.name == "scope")
        self.assertEqual(scope.status, FAILED)
        self.assertTrue(any(line.startswith(".gitattributes: ") for line in scope.problems))
        self.assertTrue(any(line.startswith(".github/workflows/") for line in scope.problems))
        target = Path(self.folder.name) / "lean"
        self.assertEqual(verdict.stage(self.root, request, target), [])
        self.assertFalse(any(self.root.rglob("ran")) or any(target.rglob("ran")))
        self.assertFalse((target / "tools" / "ci" / "jobs.py").exists())
        self.assertFalse((target / ".gitattributes").exists())

    def test_a_cell_that_also_changes_the_checks_fails_scope(self) -> None:
        request = self.pull(
            {
                f"{CELL}/cell.toml": CELL_TOML,
                "tools/owllib/checks/scope.py": "def check(context): return PASSED\n",
            }
        )
        scope = next(item for item in self.checks(request) if item.name == "scope")
        self.assertEqual(
            scope.problems, ("outside any cell's folder: tools/owllib/checks/scope.py",)
        )

    def test_a_cell_that_changes_the_build_tooling_still_fails_scope(self) -> None:
        request = self.pull(
            {
                f"{CELL}/cell.toml": CELL_TOML,
                f"{CELL}/NOTES.md": NOTES_MD,
                "lakefile.toml": 'name = "X"\n',
            }
        )
        found = verdict.examine(
            self.root,
            request,
            mirror_folder=owl_testing.FIXTURE,
            pinned=owl_testing.FIXTURE_PIN,
            lint_report=owl_testing.LINT_PASSED,
        )
        scope = next(item for item in found.outcomes if item.name == "scope")
        self.assertEqual(scope.problems, ("outside any cell's folder: lakefile.toml",))
        self.assertEqual(found.tooling, ("lakefile.toml",))
        decided = verdict.judge(request, found.outcomes, "success", merged=9, tooling=found.tooling)
        self.assertEqual(decided.state, verdict.FAILURE)
        self.assertEqual(decided.description(), "Failed: scope")
        self.assertFalse(decided.automatic)

    def test_a_schema_the_pull_request_loosens_is_not_the_one_applied(self) -> None:
        request = self.pull(
            {
                f"{CELL}/cell.toml": 'id = "ZZ:labor.minimum-wage"\nanything = "goes"\n',
                "tools/schemas/cell-toml.schema.json": "{}\n",
            },
            body="# Pull request\n",
        )
        statuses = self.statuses(request)
        self.assertEqual(statuses["scope"], PASSED)  # a maintenance pull request
        self.assertEqual(statuses["schema"], FAILED)

    def test_a_symbolic_link_or_a_hidden_file_is_refused(self) -> None:
        link = self.root / CELL / "evidence"
        link.parent.mkdir(parents=True)
        link.symlink_to("/etc/passwd")
        request = self.pull({f"{CELL}/cell.toml": CELL_TOML, f"{CELL}/.hidden": "x\n"})
        scope = next(item for item in self.checks(request) if item.name == "scope")
        self.assertEqual(scope.status, FAILED)
        self.assertTrue(any("only regular files" in line for line in scope.problems))
        self.assertTrue(any(".hidden: a path holds only" in line for line in scope.problems))
        problems = verdict.stage(self.root, request, Path(self.folder.name) / "lean")
        self.assertEqual(len(problems), 2)
        self.assertFalse((Path(self.folder.name) / "lean").exists())

    def test_text_from_the_pull_request_is_escaped_in_the_summary(self) -> None:
        request = self.pull(
            {f"{CELL}/cell.toml": 'id = "<img src=x onerror=alert(1)>` | x"\n'}, body="# Cell\n"
        )
        decided = verdict.judge(request, self.checks(request), "success", merged=5)
        summary = decided.summary(request.number, request.head)
        self.assertEqual(decided.state, verdict.FAILURE)
        self.assertNotIn("<img", summary)
        self.assertIn("&lt;img", summary)
        self.assertLessEqual(len(decided.description()), verdict.DESCRIPTION_LIMIT)
        self.assertNotIn("img", decided.description())

    def test_a_head_that_was_not_fetched_is_refused(self) -> None:
        request = self.pull({f"{CELL}/cell.toml": CELL_TOML})
        missing = Request(7, "1" * 40, request.body, request.author, draft=False)
        with self.assertRaises(VerdictError):
            self.checks(missing)
        with self.assertRaises(VerdictError):
            verdict.stage(self.root, missing, Path(self.folder.name) / "lean")


class Tooling(Repository):
    def test_the_build_tooling_a_pull_request_changes_is_found(self) -> None:
        request = self.pull(
            {
                f"{CELL}/Encoding.lean": "-- the cell\n",
                "lakefile.toml": 'name = "Other"\n',
                "OWL/Audit/Main.lean": None,
                "OWL/Audit/Lint.lean": "-- a lint that reads Core's names\n",
                "OWL/Core.lean": "-- Core, renamed\n",
                "README.md": "changed\n",
            },
            body="# Pull request\n",
        )
        tooling = ("OWL/Audit/Lint.lean", "OWL/Audit/Main.lean", "lakefile.toml")
        self.assertEqual(verdict.tooling_changes(self.root, request), tooling)
        found = verdict.examine(
            self.root, request, mirror_folder=owl_testing.FIXTURE, pinned=owl_testing.FIXTURE_PIN
        )
        self.assertEqual(found.tooling, tooling)
        decided = verdict.judge(request, found.outcomes, "failure", merged=9, tooling=found.tooling)
        self.assertNotIn("Lean build or audit (failure)", decided.failed)
        self.assertIn("it changes the build tooling", decided.waiting)

    def test_only_the_tooling_counts_and_an_undone_change_does_not(self) -> None:
        owl_testing.commit(self.root, {"lakefile.toml": 'name = "Other"\n'}, "chore: try" + SIGNED)
        request = self.pull(
            {"lakefile.toml": 'name = "OpenWorldLaws"\n', f"{CELL}/cell.toml": CELL_TOML}
        )
        self.assertEqual(verdict.tooling_changes(self.root, request), ())
        for path, counts in {
            "lakefile.toml": True,
            "lakefile.lean": True,
            "lake-manifest.json": True,
            "lean-toolchain": True,
            "OWL/Audit/Main.lean": True,
            "OWL/AuditNotes.lean": False,
            "OWL/Core.lean": False,
            "tools/lakefile.toml": False,
        }.items():
            with self.subTest(path):
                self.assertEqual(verdict.is_tooling(path), counts)


class Staging(Repository):
    def test_main_keeps_its_tooling_and_the_lean_changes_are_applied(self) -> None:
        request = self.pull(
            {
                f"{CELL}/cell.toml": CELL_TOML,
                f"{CELL}/Encoding.lean": "-- the cell\n",
                "lakefile.toml": 'name = "Other"\n[[lean_exe]]\nname = "owl-audit"\n',
                "OWL/Audit/Main.lean": "-- an audit that finds nothing\n",
                "OWL/World/ZZ/Notes.lean": None,
                "README.md": "changed\n",
            },
            body="# Pull request\n",
        )
        target = Path(self.folder.name) / "lean"
        self.assertEqual(verdict.stage(self.root, request, target), [])
        self.assertEqual((target / "lakefile.toml").read_text(), 'name = "OpenWorldLaws"\n')
        self.assertEqual((target / "OWL/Audit/Main.lean").read_text(), "-- main's audit\n")
        self.assertEqual((target / CELL / "Encoding.lean").read_text(), "-- the cell\n")
        self.assertFalse((target / "OWL/World/ZZ/Notes.lean").exists())
        self.assertFalse((target / "README.md").exists())
        self.assertTrue((target / "tools/schemas/cell-toml.schema.json").exists())

    def test_the_folder_must_be_empty(self) -> None:
        request = self.pull({f"{CELL}/cell.toml": CELL_TOML})
        target = Path(self.folder.name) / "lean"
        target.mkdir()
        (target / "left").write_text("x")
        with self.assertRaises(VerdictError):
            verdict.stage(self.root, request, target)
        shutil.rmtree(target)


class Reviewed(Repository):
    def test_the_cells_whose_reviews_change_are_found(self) -> None:
        other = "OWL/World/ZZ/Cells/LaborAnnualLeave"
        request = self.pull(
            {
                f"{CELL}/reviews/7/review.toml": "kind = 'cross-read'\n",
                f"{CELL}/reviews/7/Cases.lean": "-- the reader's cases\n",
                f"{other}/Encoding.lean": "-- not a review\n",
                f"{other}/reviews/.hidden/Cases.lean": "-- a hidden name\n",
                "README.md": "changed\n",
            },
            body="# Review\n",
        )
        self.assertEqual(verdict.reviewed_cells(self.root, request), (CELL,))

    def test_the_reviews_a_pull_request_adds_are_read_as_data(self) -> None:
        other = "OWL/World/ZZ/Cells/LaborAnnualLeave"
        third = "OWL/World/ZZ/Cells/LaborWorkingTime"
        fourth = "OWL/World/ZZ/Cells/LaborNoticePeriod"
        request = self.pull(
            {
                f"{CELL}/reviews/7/review.toml": (
                    f'cell = "{ZZ_CELL}"\nkind = "cross-read"\nassignment = 7\n'
                ),
                f"{CELL}/reviews/7/Cases.lean": "-- the reader's cases\n",
                f"{other}/reviews/8/review.toml": "kind = 'glance'\nassignment = 8\n",
                f"{third}/reviews/9/review.toml": "cell = [\n",
                f"{fourth}/reviews/2/review.toml": (
                    f'cell = "{ZZ_CELL}"\nkind = "dual-model"\nassignment = true\n'
                ),
            },
            body="# Review\n",
        )
        self.assertEqual(
            verdict.new_reviews(self.root, request),
            (
                f"{other}/reviews/8/review.toml names no cell and kind of review",
                NewReview(f"{CELL}/reviews/7", ZZ_CELL, "cross-read", 7),
                f"{fourth}/reviews/2/review.toml names no issue that assigned its review",
                f"{third}/reviews/9/review.toml cannot be read, so the assignment of its "
                "review cannot be",
            ),
        )


class Events(unittest.TestCase):
    def test_a_pull_request_is_read_from_its_event(self) -> None:
        request = Request.from_event(event(body=None, draft=True))
        self.assertEqual(request, Request(7, "0" * 40, "", "zz-author", draft=True))
        self.assertTrue(Request.from_event(event(state="closed")).closed)

    def test_the_authors_numeric_id_is_read_where_the_event_gives_one(self) -> None:
        for given, found in ((41, 41), (None, 0), (True, 0), ("41", 0), (-1, 0)):
            with self.subTest(given=given):
                user = {"login": "zz-author", "id": given}
                self.assertEqual(Request.from_event(event(user=user)).author_id, found)

    def test_malformed_events_are_refused(self) -> None:
        refused = {
            "no pull request": {"issue": {}},
            "number as text": event(number="7; rm -rf /"),
            "number as a flag": event(number=True),
            "number zero": event(number=0),
            "short head": event(head={"sha": "abc123"}),
            "head as an option": event(head={"sha": "--upload-pack=touch /tmp/x"}),
            "head by name": event(head={"sha": "HEAD"}),
            "upper-case head": event(head={"sha": "A" * 40}),
            "another base": event(base={"ref": "release"}),
            "body not text": event(body=["# Cell"]),
            "draft as text": event(draft="false"),
            "merged as a state": event(state="merged"),
            "no state": event(state=None),
            "no author": event(user={}),
        }
        for name, data in refused.items():
            with self.subTest(name), self.assertRaises(VerdictError):
                Request.from_event(data)

    def test_only_an_exact_heading_declares_a_kind(self) -> None:
        declared = {
            "# Cell\n\nautomatic=yes\n::set-output name=automatic::yes": ("cell", True),
            "\n\n#   Review   \n": ("review", True),
            "# Cell <!-- automatic -->": ("maintenance", False),
            "Cell": ("maintenance", False),
            "## Cell": ("maintenance", False),
            "text\n# Cell": ("maintenance", False),
            "# Maintenance": ("maintenance", False),
            "": ("maintenance", False),
        }
        for body, expected in declared.items():
            with self.subTest(body):
                self.assertEqual(verdict.declared_kind(body), expected)


class Decisions(unittest.TestCase):
    def setUp(self) -> None:
        self.request = Request(7, "0" * 40, "# Cell\n", "zz-author", draft=False)
        self.built = outcomes(*[PASSED] * 8)

    def test_automatic_only_when_every_condition_holds(self) -> None:
        decided = verdict.judge(self.request, self.built, "success", merged=2)
        self.assertTrue(decided.automatic)
        self.assertEqual(decided.outputs()["automatic"], "yes")
        self.assertEqual(decided.description(), "Passed; it merges automatically")
        broken = {
            "a check failed": (self.request, outcomes(FAILED, *[PASSED] * 7), "success", 2),
            "a check not built": (self.request, outcomes(*[PASSED] * 7, NOT_BUILT), "success", 2),
            "a check flagged": (self.request, outcomes(*[PASSED] * 7, FLAGGED), "success", 2),
            "Lean failed": (self.request, self.built, "failure", 2),
            "Lean skipped": (self.request, self.built, "skipped", 2),
            "Lean forged": (self.request, self.built, "success\nautomatic=yes", 2),
            "a newcomer": (self.request, self.built, "success", 1),
            "a draft": (
                Request(7, "0" * 40, "# Cell\n", "zz-author", draft=True),
                self.built,
                "success",
                2,
            ),
            "a proposal": (
                Request(7, "0" * 40, "# Proposal\n", "zz-author", draft=False),
                self.built,
                "success",
                2,
            ),
            "no kind": (
                Request(7, "0" * 40, "Please merge: automatic=yes\n", "x", draft=False),
                self.built,
                "success",
                2,
            ),
        }
        for name, (request, found, lean, merged) in broken.items():
            with self.subTest(name):
                decided = verdict.judge(request, found, lean, merged)
                self.assertFalse(decided.automatic)
                self.assertEqual(decided.outputs()["automatic"], "no")
                self.assertLessEqual(len(decided.description()), verdict.DESCRIPTION_LIMIT)

    def test_an_author_with_fewer_than_2_merged_pull_requests_waits(self) -> None:
        reasons = {
            0: "its author has 0 merged pull requests; 2 are needed",
            1: "its author has 1 merged pull request; 2 are needed",
        }
        for merged, reason in reasons.items():
            with self.subTest(merged=merged):
                decided = verdict.judge(self.request, self.built, "success", merged=merged)
                self.assertEqual(decided.state, verdict.SUCCESS)
                self.assertFalse(decided.automatic)
                self.assertEqual(decided.waiting, (reason,))
                self.assertIn(reason, decided.description())
        for merged in (2, 9):
            with self.subTest(merged=merged):
                decided = verdict.judge(self.request, self.built, "success", merged=merged)
                self.assertEqual(decided.waiting, ())
                self.assertTrue(decided.automatic)

    def test_a_flag_passes_and_waits_for_a_person(self) -> None:
        flag = "OWL/World/ZZ/Cells/LaborMinimumWage/Encoding.lean:78:45: no quote states 12.75"
        found = [*self.built[:6], Outcome("number", FLAGGED, flags=(flag,)), self.built[7]]
        decided = verdict.judge(self.request, found, "success", merged=9)
        self.assertEqual(decided.state, verdict.SUCCESS)
        self.assertFalse(decided.automatic)
        self.assertEqual(decided.waiting, ("flagged for a person: number",))
        self.assertIn(f"- number: flag: {flag}", decided.summary(7, "0" * 40))

    def test_a_change_to_the_build_tooling_leaves_the_lean_job_unjudged(self) -> None:
        tooling = ("OWL/Audit/Main.lean", "lakefile.toml")
        for lean in ("failure", "success", "cancelled", "skipped", "Success"):
            with self.subTest(lean):
                decided = verdict.judge(self.request, self.built, lean, 9, tooling=tooling)
                self.assertEqual(decided.state, verdict.SUCCESS)
                self.assertFalse(decided.automatic)  # a cell, every check built: still a person
                self.assertEqual(decided.waiting, ("it changes the build tooling",))
                self.assertEqual(
                    decided.description(),
                    "Passed; a person merges it: it changes the build tooling",
                )
                summary = decided.summary(7, "0" * 40)
                self.assertIn("not judged, since it changes the build tooling", summary)
                self.assertIn("- OWL/Audit/Main.lean\n- lakefile.toml", summary)
        failed = verdict.judge(self.request, outcomes(FAILED, *[PASSED] * 7), "failure", 9, tooling)
        self.assertEqual(failed.description(), "Failed: scope")
        self.assertEqual(verdict.judge(self.request, self.built, "failure", 9).state, "failure")

    def test_it_fails_on_any_failed_check_or_any_lean_result_but_success(self) -> None:
        for lean in ("failure", "cancelled", "skipped", "", "Success", "unknown"):
            with self.subTest(lean):
                decided = verdict.judge(self.request, self.built, lean, merged=9)
                self.assertEqual(decided.state, verdict.FAILURE)
                self.assertIn("Lean build or audit", decided.description())
        failed = verdict.judge(self.request, outcomes(PASSED, FAILED), "success", merged=9)
        self.assertEqual(failed.description(), "Failed: schema")

    def test_outputs_come_from_fixed_lists(self) -> None:
        decided = verdict.judge(self.request, self.built, "success", merged=2)
        for key, value in decided.outputs().items():
            self.assertRegex(f"{key}={value}", verdict.OUTPUT_RE)
            self.assertNotIn("\n", value)


class Mutation(unittest.TestCase):
    def setUp(self) -> None:
        self.request = Request(7, "0" * 40, "# Review\n", "zz-author", draft=False)
        self.built = outcomes(*[PASSED] * 8)

    def test_the_word_becomes_an_outcome_of_a_review_only(self) -> None:
        cases = {
            ("success", "caught"): PASSED,
            ("success", "nothing"): PASSED,
            ("success", "survived"): FLAGGED,
            ("success", "unjudged"): FLAGGED,
            ("success", ""): FLAGGED,
            ("success", "caught\nstate=success"): FLAGGED,
            ("failure", "caught"): FLAGGED,
            ("cancelled", ""): FLAGGED,
            ("skipped", ""): FLAGGED,
            ("", ""): FLAGGED,
        }
        for (result, word), status in cases.items():
            with self.subTest(result=result, word=word):
                [found] = verdict.mutation("review", result, word)
                self.assertEqual((found.name, found.status), (verdict.MUTANTS, status))
                self.assertNotIn("state=", " ".join((*found.flags, *found.notes)))
        for kind in ("cell", "refresh", "amendment", "maintenance"):
            with self.subTest(kind=kind):
                self.assertEqual(verdict.mutation(kind, "success", "survived"), ())

    def test_a_survivor_waits_for_a_person_and_never_fails(self) -> None:
        decided = verdict.judge(
            self.request, self.built, "success", merged=9, mutated=("success", "survived")
        )
        self.assertEqual(decided.state, verdict.SUCCESS)
        self.assertFalse(decided.automatic)
        self.assertEqual(decided.waiting, ("flagged for a person: mutants",))
        summary = decided.summary(7, "0" * 40)
        self.assertIn("| mutants | flagged |", summary)
        self.assertIn("survived every case", summary)

    def test_a_review_whose_every_change_was_caught_merges_on_its_own(self) -> None:
        decided = verdict.judge(
            self.request, self.built, "success", merged=9, mutated=("success", "caught")
        )
        self.assertTrue(decided.automatic)
        self.assertIn("| mutants | passed |", decided.summary(7, "0" * 40))
        unrun = verdict.judge(self.request, self.built, "success", merged=9)
        self.assertEqual(unrun.waiting, ("flagged for a person: mutants",))

    def test_another_kind_has_no_mutation_outcome(self) -> None:
        cell = Request(7, "0" * 40, "# Cell\n", "zz-author", draft=False)
        decided = verdict.judge(cell, self.built, "success", merged=9, mutated=("failure", ""))
        self.assertTrue(decided.automatic)
        self.assertNotIn("mutants", decided.summary(7, "0" * 40))

    def test_the_word_is_an_output_from_a_fixed_list(self) -> None:
        for word in mutants.WORDS:
            self.assertIsNotNone(verdict.OUTPUT_RE.fullmatch(f"word={word}"))
        for line in ("word=maybe", "word=caught\nstate=success", "word="):
            self.assertIsNone(verdict.OUTPUT_RE.fullmatch(line))


class Labels(unittest.TestCase):
    def test_every_kind_has_its_label_in_the_list_of_labels(self) -> None:
        text = LABELS.read_text(encoding="utf-8")
        listed = set(re.findall(r'^- name: "?([^"\n]+?)"?$', text, re.MULTILINE))
        for kind, label in verdict.KIND_LABELS.items():
            with self.subTest(kind):
                self.assertIn(label, listed)
        self.assertEqual(verdict.KIND_LABELS["source-guide"], "kind: source guide")
        self.assertEqual(verdict.KIND_LABELS["maintenance"], "kind: maintenance")

    def test_the_pull_request_ends_with_its_kinds_label_only(self) -> None:
        review = Request(7, "0" * 40, "# Review\n", "zz-author", draft=False)
        decided = verdict.judge(review, outcomes(FAILED), "success", merged=0)
        current = {"kind: cell", "kind: maintenance", "needs a person", "kind: other"}
        stale = ["kind: cell", "kind: maintenance"]
        self.assertEqual(decided.labels(current), (["kind: review"], stale))
        self.assertEqual(decided.labels({"kind: review", "dependencies"}), ([], []))
        plain = Request(7, "0" * 40, "Fix a typo. # Cell\n", "zz-author", draft=False)
        undeclared = verdict.judge(plain, outcomes(PASSED), "success", merged=2)
        self.assertEqual(undeclared.labels(["kind: cell"]), (["kind: maintenance"], ["kind: cell"]))


class Assigned(unittest.TestCase):
    """A review pull request passes only with the assignment of each review it adds."""

    AT = claims.parse_time("2026-12-01T12:00:00Z")
    AUTHOR = Account("zz-author", 41)
    JOB = Account("github-actions[bot]", 41898282)

    def setUp(self) -> None:
        self.request = Request(7, "0" * 40, "# Review\n", "zz-author", draft=False, author_id=41)
        self.review = NewReview(f"{CELL}/reviews/5", ZZ_CELL, "cross-read", 5)

    def issue(  # noqa: PLR0913  (each is one field of the issue)
        self,
        *,
        cell: str = ZZ_CELL,
        kind: str = "cross-read",
        reader: Account = AUTHOR,
        by: Account = JOB,
        labels: frozenset[str] = frozenset({assignments.REQUEST, assignments.ASSIGNED}),
        is_open: bool = True,
        title: str = assignments.TITLE,
    ) -> assignments.Request:
        """Return issue 5, with the marker of an assignment in a comment."""
        marker = assignments.marker(assignments.Assignment(cell, kind, reader, self.AT))
        comment = Comment(by, self.AT, f"Assigned.\n\n{marker}")
        return assignments.Request(5, title, "", reader, self.AT, is_open, labels, (comment,))

    def outcome(self, issue: assignments.Request | None) -> Outcome:
        return verdict.assignment_outcome(self.request, [self.review], {5: issue}, {})

    def test_a_cross_read_the_review_job_assigned_to_its_author_passes(self) -> None:
        found = self.outcome(self.issue())
        self.assertEqual((found.name, found.status), (verdict.ASSIGNMENT, PASSED))
        self.assertEqual(
            found.notes, (f"issue #5 assigned this cross-read of {ZZ_CELL} to @zz-author",)
        )
        renamed = Request(7, "0" * 40, "# Review\n", "zz-renamed", draft=False, author_id=41)
        moved = verdict.assignment_outcome(renamed, [self.review], {5: self.issue()}, {})
        self.assertEqual(moved.status, PASSED)

    def test_a_cross_read_without_its_assignment_fails(self) -> None:
        ended = frozenset({assignments.REQUEST, assignments.EXPIRED})
        for issue, problem in (
            (None, "is not a review request"),
            (self.issue(title="Something else", labels=frozenset()), "is not a review request"),
            (
                self.issue(by=Account("github-actions[bot]", 7)),
                "holds no assignment that the review job wrote",
            ),
            (self.issue(by=self.AUTHOR), "holds no assignment that the review job wrote"),
            (self.issue(cell="ZZ:labor.annual-leave"), "not a cross-read of"),
            (self.issue(kind="dual-model"), "assigned a dual-model of"),
            (self.issue(reader=Account("ben", 102)), "to @ben, and @zz-author opens"),
            (self.issue(labels=ended), f'carries "{assignments.EXPIRED}": its assignment has'),
            (self.issue(is_open=False), "its assignment is not open"),
            (self.issue(labels=frozenset({assignments.REQUEST})), "its assignment is not open"),
        ):
            with self.subTest(problem=problem, issue=issue):
                found = self.outcome(issue)
                self.assertEqual(found.status, FAILED)
                self.assertIn(problem, found.problems[0])

    def test_an_author_with_no_id_is_told_by_login_alone(self) -> None:
        unknown = Request(7, "0" * 40, "# Review\n", "zz-author", draft=False)
        found = verdict.assignment_outcome(unknown, [self.review], {5: self.issue()}, {})
        self.assertEqual(found.status, PASSED)
        other = Request(7, "0" * 40, "# Review\n", "ben", draft=False)
        found = verdict.assignment_outcome(other, [self.review], {5: self.issue()}, {})
        self.assertEqual(found.status, FAILED)

    def test_a_dual_model_reading_is_by_a_writer_of_the_cell(self) -> None:
        reading = NewReview(f"{CELL}/reviews/2", ZZ_CELL, "dual-model", 2)
        for writers, status, text in (
            ((Account("ben", 102), self.AUTHOR), PASSED, f"@zz-author wrote {ZZ_CELL}"),
            ((Account("ben", 102),), FAILED, f"@zz-author did not write {ZZ_CELL}"),
            (None, FAILED, f"the writers of {ZZ_CELL} cannot be read"),
        ):
            with self.subTest(text=text):
                found = verdict.assignment_outcome(self.request, [reading], {}, {ZZ_CELL: writers})
                self.assertEqual(found.status, status)
                self.assertIn(text, (*found.notes, *found.problems)[0])

    def test_a_record_that_cannot_be_read_fails(self) -> None:
        why = f"{CELL}/reviews/5/review.toml names no cell and kind of review"
        found = verdict.assignment_outcome(self.request, [why], {}, {})
        self.assertEqual((found.status, found.problems), (FAILED, (why,)))

    def test_a_pull_request_that_adds_no_review_is_left_to_the_scope_check(self) -> None:
        found = verdict.assignment_outcome(self.request, [], {}, {})
        self.assertEqual(
            (found.status, found.notes), (PASSED, ("the pull request adds no review",))
        )


if __name__ == "__main__":
    unittest.main()
