"""Tests for the review check, with the worked review of Zedland's minimum-wage cell.

The review's three files are read from OWL/World/ZZ/Cells/LaborMinimumWage/reviews/1/,
with its commit set to one of the test repository. The lint's report is the example
of lint-report/1, with the review's files and cases added as the lint writes them.
Zedland and its law are invented.
"""

from __future__ import annotations

import json
import re
import sys
import tempfile
import tomllib
import unittest
from collections.abc import Callable, Mapping
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import checks, jsonschema
from owllib.checks import review as reviewing
from owllib.checks.base import FAILED, FLAGGED, PASSED, Context, Outcome
from owllib.gitdata import Repository
from owllib.tests import owl_cells, owl_testing
from owllib.tests.owl_cells import FOLDER, cell_of, report

REVIEW = f"{FOLDER}/reviews/1"
WORKED = owl_cells.ROOT / REVIEW
RECORD = (WORKED / "review.toml").read_text(encoding="utf-8")
WORKED_COMMIT = "b30b3b8c70b66c32554bbdeb0a66df62ddc2395a"
# The cases of the worked review's Cases.lean, with the date each evaluates the cell on.
CASES = (
    ("rate_when_the_act_begins", "2026-01-01"),
    ("rate_in_april_2026", "2026-04-15"),
    ("rate_when_the_amendment_begins", "2027-01-01"),
    ("amended_rate_in_2028", "2028-06-30"),
    ("lower_apprentice_rate_needs_judgment", "2026-03-01"),
    ("apprentice_in_2027_still_needs_judgment", "2027-02-01"),
    ("board_sets_the_agricultural_rate", "2026-05-01"),
    ("board_sets_an_agricultural_apprentice_rate", "2027-03-15"),
)
# How each of those cases is proved, as its last line.
PROOF = "  and_intros <;> rfl"
WITHDRAWN = "new_rate_from_july_2026"
LATER = "amended_rate_in_2028"
LATER_STATEMENT = (
    "(cell.answer { year := 2028, month := 6, day := 30 } standardWorker).value? = some { rate "
    ':= { amount := { minor := 1300, currency := "ZZD" }, per := .hour } }'
)
# The withdrawn case as a theorem, for a review in which it ended fixed and stayed.
WITHDRAWN_CASE = """/-- From 1 July 2026 the standard worker gets 13.00 an hour. -/
theorem new_rate_from_july_2026 :
    (cell.answer { year := 2026, month := 7, day := 1 } standardWorker).value? =
      some { rate := { amount := { minor := 1300, currency := "ZZD" }, per := .hour } } := by
  decide"""
UNSEEN = (
    f"{REVIEW}: a person confirms what no check reads yet: that the account did not write "
    "the revision it reads"
)
ALLOWED = (
    "a change to a merged review only moves the cases that no longer hold from its Cases.lean "
    "to superseded, and adds each field that it adds to the cell's Local to the review's "
    "literals of Local, with the value that fromStandard gives it"
)
SUPERSEDING = (
    f"{REVIEW}: this pull request changes a merged review: a person confirms that each case it "
    "moves to superseded no longer holds because the pull request changes the cell, and that "
    "superseded names this pull request"
)
MAIN: dict[str, str | bytes | None] = {
    **owl_cells.BASE,
    **owl_cells.CELL,
    f"{FOLDER}/Local.lean": "-- the cell's local facts\n",
}


def review_case(theorem: str, date: str, line: int) -> dict[str, Any]:
    """Return a case of the review, as the lint's report writes one."""
    return {
        "theorem": theorem,
        "doc": None,
        "proof": "decide",
        "origin": "review",
        "review": "1",
        "strings": [],
        "evaluates": True,
        "dates": [date],
        "amounts": [],
        "at": owl_cells.place(line, f"{REVIEW}/Cases.lean"),
    }


def with_review(cases: tuple[tuple[str, str], ...] = CASES) -> dict[str, Any]:
    """Return the example report with the review's files and cases."""
    data = report()
    data["files"].extend(
        {"path": f"{REVIEW}/{name}", "role": role}
        for name, role in (
            ("Cases.lean", "review-cases"),
            ("NOTES.md", "review-notes"),
            ("review.toml", "review-toml"),
        )
    )
    cell = cell_of(data)
    cell["cases"].extend(
        review_case(theorem, date, 20 + 6 * index) for index, (theorem, date) in enumerate(cases)
    )
    return data


def record(commit: str, change: Callable[[dict[str, Any]], None] | None = None) -> str:
    """Return the worked review's record read at `commit`, changed by `change`."""
    text = RECORD.replace(WORKED_COMMIT, commit)
    if change is None:
        return text
    data = tomllib.loads(text)
    change(data)
    return toml(data)


def value(item: object) -> str:
    """Write a TOML value: a string, an integer or a list of strings."""
    if isinstance(item, bool):
        return "true" if item else "false"
    if isinstance(item, int):
        return str(item)
    return json.dumps(item, ensure_ascii=False)


def toml(data: Mapping[str, Any]) -> str:
    """Write a record that follows review/1 as TOML."""
    lines = [f"{key} = {value(item)}" for key, item in data.items() if not isinstance(item, list)]
    lines += [f"{key} = []" for key, item in data.items() if isinstance(item, list) and not item]
    for key in ("provisions", "unmatched", "mismatches", "superseded"):
        for table in data.get(key, []):
            lines += ["", f"[[{key}]]"]
            lines += [f"{k} = {value(v)}" for k, v in table.items() if not isinstance(v, dict)]
            for k, v in table.items():
                if isinstance(v, dict):
                    lines += ["", f"[{key}.{k}]"]
                    lines += [f"{name} = {value(item)}" for name, item in v.items()]
    return "\n".join(lines) + "\n"


def review_files(
    text: str, *, notes: bool = True, cases: str | None = None
) -> dict[str, str | bytes | None]:
    """Return the review's three files, with `text` as its record and `cases` as its cases."""
    files: dict[str, str | bytes | None] = {
        f"{REVIEW}/review.toml": text,
        f"{REVIEW}/Cases.lean": (
            (WORKED / "Cases.lean").read_text(encoding="utf-8") if cases is None else cases
        ),
    }
    if notes:
        files[f"{REVIEW}/NOTES.md"] = (WORKED / "NOTES.md").read_text(encoding="utf-8")
    return files


class Harness(unittest.TestCase):
    """A repository whose main holds Zedland and the cell, and a review on top.

    The check reads the mirror fixture `texts` at its pin, `pinned`.
    """

    texts = owl_testing.FIXTURE
    pinned = owl_testing.FIXTURE_PIN

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.repo = owl_testing.init(Path(self.folder.name) / "laws")
        self.read_at = owl_testing.commit(self.repo, MAIN, "main, as the reader read it")
        self.main = self.read_at

    def tearDown(self) -> None:
        self.folder.cleanup()

    def move_main(self, files: Mapping[str, str | bytes | None]) -> None:
        """Add a commit to main after the one the reader read."""
        owl_testing.git(self.repo, "checkout", "--quiet", "--detach", self.main)
        self.main = owl_testing.commit(self.repo, files, "main moves on")

    def run_check(
        self,
        files: Mapping[str, str | bytes | None] | None = None,
        data: Mapping[str, Any] | None = None,
        *,
        everything: bool = False,
        kind: str | None = None,
    ) -> Outcome:
        """Commit `files`, or the worked review, on main and run the review check."""
        owl_testing.git(self.repo, "checkout", "--quiet", "--detach", self.main)
        change = review_files(record(self.read_at)) if files is None else files
        head = owl_testing.commit(self.repo, change, "change")
        path = Path(self.folder.name) / "lint-report.json"
        path.write_text(json.dumps(with_review() if data is None else data), encoding="utf-8")
        context = Context(
            owl_cells.ROOT,
            Repository(self.repo),
            self.main,
            head,
            mirror_folder=self.texts,
            pinned=self.pinned,
            everything=everything,
            kind=kind,
            lint_report=path,
        )
        return checks.run(context, ["review"])[0]

    def changed(self, change: Callable[[dict[str, Any]], None]) -> Outcome:
        """Run the check on the worked review with its record changed."""
        return self.run_check(review_files(record(self.read_at, change)))

    def assert_problem(self, result: Outcome, problem: str) -> None:
        """Assert that the check failed, and names this problem of the review."""
        self.assertEqual(result.status, FAILED, result.flags)
        self.assertIn(f"{REVIEW}: {problem}", result.problems)


class Review(Harness):
    def test_the_cases_listed_are_the_worked_reviews(self) -> None:
        text = (WORKED / "Cases.lean").read_text(encoding="utf-8")
        declared = re.findall(r"^theorem ([A-Za-z0-9_']+)", text, flags=re.MULTILINE)
        self.assertEqual(declared, [theorem for theorem, _ in CASES])

    def test_the_worked_review_is_whole_and_flagged_for_what_needs_github(self) -> None:
        result = self.run_check()
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(result.flags, (UNSEEN,))
        self.assertEqual(result.notes, ("1 review checked",))

    def test_a_merged_review_checked_again_is_not_flagged(self) -> None:
        self.move_main(review_files(record(self.read_at)))
        result = self.run_check({"README.md": "a change elsewhere\n"}, everything=True)
        self.assertEqual(result.status, PASSED, result.problems + result.flags)
        self.assertEqual(result.notes, ("1 review checked",))

    def test_a_change_with_no_review(self) -> None:
        result = self.run_check({"README.md": "a change elsewhere\n"})
        self.assertEqual(result.status, PASSED)
        self.assertEqual(result.notes, ("no review to check",))

    def test_a_review_holds_its_three_files(self) -> None:
        result = self.run_check(review_files(record(self.read_at), notes=False))
        self.assert_problem(
            result, "holds no NOTES.md: a review holds review.toml, Cases.lean, NOTES.md"
        )

    def test_the_record_follows_its_contract(self) -> None:
        result = self.changed(lambda data: data.update(kind="second-reading"))
        self.assertEqual(result.status, FAILED)
        self.assertTrue(
            any(problem.startswith(f"{REVIEW}: review.toml: ") for problem in result.problems),
            result.problems,
        )

    def test_the_assignment_is_the_folders_name(self) -> None:
        result = self.changed(lambda data: data.update(assignment=2))
        self.assert_problem(
            result, f"the assignment is 2, so the review's folder is {FOLDER}/reviews/2"
        )

    def test_the_record_names_the_cell_that_holds_it(self) -> None:
        result = self.changed(lambda data: data.update(cell="ZZ/harbour:labor.minimum-wage"))
        self.assert_problem(
            result,
            "review.toml names the cell ZZ/harbour:labor.minimum-wage, whose folder is elsewhere",
        )

    def test_the_cell_is_on_main(self) -> None:
        self.read_at = self.main = owl_testing.commit(
            self.repo,
            dict.fromkeys(owl_cells.CELL) | {f"{FOLDER}/Local.lean": None},
            "main without the cell",
        )
        files = {**owl_cells.CELL, **review_files(record(self.read_at))}
        result = self.run_check(files)
        self.assert_problem(result, "the cell is not on main: a review reads a merged cell")

    def test_the_commit_read_is_on_main(self) -> None:
        aside = owl_testing.commit(self.repo, {"README.md": "a branch\n"}, "not main")
        owl_testing.git(self.repo, "checkout", "--quiet", "--detach", self.main)
        result = self.run_check(review_files(record(aside)))
        self.assert_problem(
            result, f"commit {aside} is not on main: the cell is read at a commit of main"
        )

    def test_the_commit_read_is_in_the_repository(self) -> None:
        result = self.run_check(review_files(record("2" * 40)))
        self.assert_problem(result, f"commit {'2' * 40} is not a commit of this repository")

    def test_a_provision_the_mirror_lacks(self) -> None:
        def add(data: dict[str, Any]) -> None:
            data["provisions"].append(
                {
                    "jurisdiction": "ZZ",
                    "provision": "wage-act/8",
                    "version": "2026-01-01",
                    "language": "en",
                }
            )

        result = self.changed(add)
        self.assert_problem(
            result, "provisions lists ZZ/wage-act/8@2026-01-01.en.md, which the pinned mirror lacks"
        )

    def test_a_provision_that_is_a_marker(self) -> None:
        self.texts, self.pinned = owl_testing.MARKERS, owl_testing.MARKERS_PIN
        result = self.run_check()
        self.assertEqual(result.status, FLAGGED, result.problems)
        for provision, version, days in (
            (
                "archives-act/6",
                "2025-07-01",
                "from 2025-07-01 until its next version, of 2026-01-01",
            ),
            ("archives-act/8", "2026-07-01", "from 2026-07-01 on"),
            (
                "lighthouses-act/2",
                "1976-03-01",
                "from 1976-03-01 on; the mirror's record of the norm ZZ-A-1976-5 lists the "
                "wording of lighthouses-act/2 taken from the gazette's first publication, from "
                "1976-03-01, as left out (corrected): ZZ-A-1976-9 (correction of errors): a "
                "correction of errors; its own record names section 2, which it marks from the "
                "norm's first day",
            ),
        ):
            listed = {"jurisdiction": "ZZ", "provision": provision, "version": version}

            def add(data: dict[str, Any], listed: dict[str, str] = listed) -> None:
                data["provisions"].append({**listed, "language": "en"})

            with self.subTest(provision=provision):
                self.assert_problem(
                    self.changed(add),
                    f"provisions lists ZZ/{provision}@{version}.en.md, a marker: the pinned "
                    f"mirror holds no wording of the provision {days}",
                )

    def test_a_provision_its_cut_left_out_whole(self) -> None:
        self.texts, self.pinned = owl_testing.MARKERS, owl_testing.MARKERS_PIN

        def add(data: dict[str, Any]) -> None:
            data["provisions"].append(
                {
                    "jurisdiction": "ZZ",
                    "provision": owl_testing.LEFT_OUT_WHOLE,
                    "version": "2024-07-01",
                    "language": "en",
                }
            )

        self.assert_problem(
            self.changed(add),
            "provisions lists ZZ/archives-act/7@2024-07-01.en.md, which the pinned mirror lacks; "
            "the mirror's record of the norm ZZ-A-2024-12 lists archives-act/7 as left out whole "
            "(before-made): s7 (Section 7): version 2014-07-01 comes before the norm was made; "
            "not cut",
        )

    def test_a_provision_listed_twice(self) -> None:
        result = self.changed(lambda data: data["provisions"].append(data["provisions"][0]))
        self.assert_problem(result, "provisions lists ZZ/wage-act/3@2026-01-01.en.md twice")

    def test_a_provision_the_reader_alone_found_is_explained(self) -> None:
        result = self.changed(lambda data: data["unmatched"].pop())
        self.assert_problem(
            result,
            "only the reader's list has ZZ wage-act/6@2026-01-01, and unmatched does not list it",
        )

    def test_a_provision_the_cell_alone_cites_is_explained(self) -> None:
        def drop_section_7(data: dict[str, Any]) -> None:
            data["provisions"] = [
                item for item in data["provisions"] if item["provision"] != "wage-act/7"
            ]

        result = self.changed(drop_section_7)
        self.assert_problem(
            result,
            "only the cell's Encoding.lean has ZZ wage-act/7@2026-01-01, and unmatched does not "
            "list it",
        )

        def explain_section_7(data: dict[str, Any]) -> None:
            drop_section_7(data)
            data["unmatched"].append(
                {
                    "jurisdiction": "ZZ",
                    "provision": "wage-act/7",
                    "version": "2026-01-01",
                    "found_by": "author",
                    "why": "The reader's search left out the agricultural sector.",
                }
            )

        result = self.changed(explain_section_7)
        self.assertEqual(result.status, FLAGGED, result.problems)

    def test_unmatched_names_the_side_that_has_it(self) -> None:
        result = self.changed(lambda data: data["unmatched"][0].update(found_by="author"))
        self.assert_problem(
            result,
            "unmatched says the author found ZZ wage-act/5@2026-07-01, but only the reviewer "
            "has it",
        )

    def test_unmatched_lists_only_what_one_side_has(self) -> None:
        def add(data: dict[str, Any]) -> None:
            data["unmatched"].append(
                {
                    "jurisdiction": "ZZ",
                    "provision": "wage-act/4",
                    "version": "2026-01-01",
                    "found_by": "reviewer",
                    "why": "Both sides have it.",
                }
            )

        result = self.changed(add)
        self.assert_problem(
            result, "unmatched lists ZZ wage-act/4@2026-01-01, which both sides have"
        )

    def test_a_citation_in_the_reviews_cases_is_not_the_cells(self) -> None:
        data = with_review()
        city = owl_cells.citation(
            "wage-act/6",
            "2026-01-01",
            "A city may set a minimum wage higher than the rate in section 3.",
        )
        city.update(name="cityRates", at=owl_cells.place(14, f"{REVIEW}/Cases.lean"))
        cell_of(data)["citations"].append(city)
        result = self.run_check(data=data)
        self.assertEqual(result.status, FLAGGED, result.problems)

    def test_a_reason_is_more_than_spaces(self) -> None:
        result = self.changed(lambda data: data["mismatches"][0].update(reason="   "))
        self.assert_problem(result, f"the mismatch of {WITHDRAWN} gives no reason")

    def test_a_review_has_enough_blind_cases(self) -> None:
        result = self.run_check(data=with_review(CASES[:6]))
        self.assert_problem(
            result, "7 blind cases: 6 in Cases.lean and 1 that left it; a review has at least 8"
        )

    def test_a_withdrawn_case_leaves_the_cases(self) -> None:
        result = self.run_check(data=with_review((*CASES, (WITHDRAWN, "2026-07-01"))))
        self.assert_problem(
            result, f"the case {WITHDRAWN} ended withdrawn, so it leaves Cases.lean"
        )

    def test_a_mismatch_relies_on_a_provision_the_reader_lists(self) -> None:
        result = self.changed(lambda data: data["mismatches"][0]["provision"].update(language="fr"))
        self.assert_problem(
            result,
            f"the case {WITHDRAWN} relies on ZZ/wage-act/3@2027-01-01.fr.md, which provisions "
            "does not list",
        )

    def test_a_fixed_case_stays_and_its_amendment_is_on_main(self) -> None:
        def fixed(data: dict[str, Any]) -> None:
            data["mismatches"][0].update(ending="fixed", pull_request=7)

        result = self.changed(fixed)
        self.assert_problem(
            result,
            f"the case {WITHDRAWN} ended fixed, so it stays in Cases.lean, where it holds once "
            "the amendment is merged",
        )
        self.assert_problem(
            result,
            f"the case {WITHDRAWN} ended fixed in pull request #7, but the cell is the same on "
            f"main as at commit {self.read_at[:12]}: merge the amendment first",
        )

    def test_an_amendment_on_main_accounts_for_the_change(self) -> None:
        self.move_main({owl_cells.ENCODING: "-- the encoding, amended\n"})
        text = record(
            self.read_at,
            lambda data: data["mismatches"][0].update(ending="fixed", pull_request=7),
        )
        result = self.run_check(
            review_files(text), with_review((*CASES, (WITHDRAWN, "2026-07-01")))
        )
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags, (f"{UNSEEN}, and that pull request #7 was merged and changed the cell",)
        )

    def test_a_cell_that_changed_after_the_reading_is_flagged(self) -> None:
        self.move_main({owl_cells.ENCODING: "-- the encoding, refreshed\n"})
        result = self.run_check()
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertIn(
            f"{REVIEW}: the cell changed on main after commit {self.read_at[:12]}, and no "
            "mismatch of this review changed it: a person sees whether the reading still holds "
            f"({owl_cells.ENCODING})",
            result.flags,
        )

    def test_a_review_has_no_superseded_until_a_later_change(self) -> None:
        self.assertNotIn("superseded", tomllib.loads(record(self.read_at)))
        absent, empty = self.run_check(), self.changed(lambda data: data.update(superseded=[]))
        self.assertEqual(empty.status, FLAGGED, empty.problems)
        self.assertEqual(
            (empty.flags, empty.notes, empty.problems),
            (absent.flags, absent.notes, absent.problems),
        )

    def test_a_new_review_supersedes_nothing(self) -> None:
        self.assert_problem(
            self.changed(supersede()),
            "a new review supersedes no case: superseded is written by a refresh or an amendment "
            "that makes a case of a merged review false",
        )

    def test_a_new_review_is_read_against_the_cell_on_main(self) -> None:
        data = with_review()
        for citation in cell_of(data)["citations"]:
            citation["version"] = "2030-01-01"
        self.assert_problem(
            self.run_check(None, data),
            "only the cell's Encoding.lean has ZZ wage-act/3@2030-01-01, and unmatched does not "
            "list it",
        )

    def test_a_dual_model_reading_names_the_authors_account(self) -> None:
        result = self.changed(lambda data: data.update(kind="dual-model"))
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags,
            (
                f"{REVIEW}: a person confirms what no check reads yet: that the record names "
                "the model that read it",
            ),
        )


def without(text: str, theorem: str) -> str:
    """Return a Cases.lean with one case, and its doc comment, taken out whole."""
    blocks = text.split("\n\n")
    kept = [block for block in blocks if f"theorem {theorem} :" not in block]
    if len(kept) != len(blocks) - 1:
        raise ValueError(f"{theorem} is not one block")
    return "\n\n".join(kept)


def supersede(
    case: str = LATER, statement: str = LATER_STATEMENT, pull_request: int = 12
) -> Callable[[dict[str, Any]], None]:
    """Return a change to a record that adds a case to superseded, which it may not have yet."""

    def change(data: dict[str, Any]) -> None:
        data.setdefault("superseded", []).append(
            {
                "case": case,
                "statement": statement,
                "reason": "A refresh gave section 3 a new rate, which this case does not expect.",
                "pull_request": pull_request,
            }
        )

    return change


class Superseding(Harness):
    """The worked review on main, and a refresh or an amendment that moves its cases."""

    def setUp(self) -> None:
        super().setUp()
        self.worked = (WORKED / "Cases.lean").read_text(encoding="utf-8")
        self.move_main(review_files(record(self.read_at)))

    def moved(
        self,
        change: Callable[[dict[str, Any]], None] | None = None,
        cases: str | None = None,
        *,
        kind: str | None = "refresh",
        more: Mapping[str, str | bytes | None] | None = None,
        lint: tuple[tuple[str, str], ...] | None = None,
    ) -> Outcome:
        """Run the check on a change to the merged review: by default, LATER superseded."""
        text = record(self.read_at, supersede() if change is None else change)
        files = review_files(text, cases=without(self.worked, LATER) if cases is None else cases)
        remaining = tuple(case for case in CASES if case[0] != LATER)
        return self.run_check(
            {**files, **(more or {})},
            with_review(remaining if lint is None else lint),
            kind=kind,
        )

    def test_a_refresh_moves_a_case_that_no_longer_holds(self) -> None:
        for kind in ("refresh", "amendment", None):
            with self.subTest(kind=kind):
                result = self.moved(kind=kind)
                self.assertEqual(result.status, FLAGGED, result.problems)
                self.assertEqual(result.flags, (SUPERSEDING,))

    def test_superseded_absent_or_empty_on_main_reads_alike(self) -> None:
        flags = self.moved().flags
        self.move_main(review_files(record(self.read_at, lambda data: data.update(superseded=[]))))
        result = self.moved()
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(result.flags, flags)

    def test_a_record_with_a_superseded_table_follows_its_contract(self) -> None:
        text = record(self.read_at, supersede())
        self.assertIn("\n[[superseded]]\n", text)
        contract = owl_testing.TOOLS / "schemas" / "review.schema.json"
        validator = jsonschema.Validator(jsonschema.load(contract))
        self.assertEqual(validator.errors(tomllib.loads(text)), [])
        self.assertEqual(validator.errors(tomllib.loads(record(self.read_at))), [])

    def test_a_case_that_leaves_is_superseded(self) -> None:
        result = self.moved(lambda data: None)
        self.assert_problem(
            result, f"the case {LATER} leaves Cases.lean, and superseded does not list it"
        )

    def test_superseded_keeps_the_statement_as_it_stood(self) -> None:
        reworded = LATER_STATEMENT.replace("1300", "1350")
        result = self.moved(supersede(statement=reworded))
        self.assert_problem(
            result,
            f"superseded gives the case {LATER} another statement than Cases.lean wrote: "
            f"{LATER_STATEMENT}",
        )
        spread = LATER_STATEMENT.replace(" = some", "\n      = some")
        self.assertEqual(self.moved(supersede(statement=spread)).status, FLAGGED)

    def test_a_comment_after_a_proof_ends_its_case(self) -> None:
        before = "theorem rate_when_the_amendment_begins :"
        start = self.worked.index(before)
        end = self.worked.index(PROOF, start) + len(PROOF)
        commented = f"{self.worked[:end]} -- the amended rate{self.worked[end:]}"
        self.move_main(review_files(record(self.read_at), cases=commented))
        result = self.moved(cases=without(commented, LATER))
        self.assertEqual(result.status, FLAGGED, result.problems)

    def test_a_case_in_each_form_the_lint_allows_is_read(self) -> None:
        start = self.worked.index(f"theorem {LATER} :")
        end = self.worked.index(PROOF, start) + len(PROOF)
        for proof in ("decide", "decide +kernel"):
            with self.subTest(proof=proof):
                cases = f"{self.worked[: end - len(PROOF)]}  {proof}{self.worked[end:]}"
                self.move_main(review_files(record(self.read_at), cases=cases))
                result = self.moved(cases=without(cases, LATER))
                self.assertEqual(result.status, FLAGGED, result.problems)
                self.assertEqual(result.flags, (SUPERSEDING,))

    def test_no_case_is_reworded_or_added(self) -> None:
        cases = without(self.worked, LATER)
        reworded = cases.replace("gets 12.50 an hour. -/", "gets 12.50. -/", 1)
        self.assert_problem(
            self.moved(cases=reworded),
            f"Cases.lean changes more than the cases that leave it: {ALLOWED}, and rewords none",
        )
        added = f"{cases}\n\n{WITHDRAWN_CASE.replace(WITHDRAWN, 'new_case')}\n"
        self.assert_problem(
            self.moved(cases=added), f"Cases.lean adds the case new_case: {ALLOWED}"
        )

    def test_nothing_else_in_the_review_changes(self) -> None:
        def changed(data: dict[str, Any]) -> None:
            supersede()(data)
            data["model"] = "Another model"

        result = self.moved(changed, more={f"{REVIEW}/NOTES.md": "# Notes, rewritten\n"})
        self.assert_problem(result, f"review.toml changes model: {ALLOWED}")
        self.assert_problem(result, f"NOTES.md changes: {ALLOWED}")

    def test_superseded_lists_only_cases_that_leave(self) -> None:
        result = self.moved(supersede(), cases=self.worked, lint=CASES)
        self.assert_problem(result, f"the case {LATER} is superseded, so it leaves Cases.lean")
        self.assert_problem(
            result,
            f"superseded lists the case {LATER}, which does not leave Cases.lean in this change",
        )

    def test_a_pull_request_not_yet_open_is_flagged(self) -> None:
        result = self.moved(supersede(pull_request=0))
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertIn(
            f"{REVIEW}: superseded names no pull request for the case {LATER}: write this pull "
            "request's number in it once the pull request is open",
            result.flags,
        )

    def test_the_blind_cases_still_count_those_superseded(self) -> None:
        result = self.moved(lint=CASES[:5])
        self.assert_problem(
            result,
            "7 blind cases: 5 in Cases.lean, 1 that left it and 1 superseded; a review has at "
            "least 8",
        )

    def test_a_fixed_case_that_a_later_change_supersedes_leaves_the_cases(self) -> None:
        fixed = record(
            self.read_at,
            lambda data: data["mismatches"][0].update(ending="fixed", pull_request=7),
        )
        with_case = f"{self.worked.rstrip()}\n\n{WITHDRAWN_CASE}\n"
        self.move_main(review_files(fixed, cases=with_case))

        def change(data: dict[str, Any]) -> None:
            data["mismatches"][0].update(ending="fixed", pull_request=7)
            supersede(WITHDRAWN, str(data["mismatches"][0]["statement"]))(data)

        result = self.moved(change, cases=self.worked, lint=CASES)
        self.assertEqual(result.status, FLAGGED, result.problems)

    def test_a_maintenance_pull_request_is_read_by_a_person(self) -> None:
        result = self.moved(kind="maintenance", more={f"{REVIEW}/NOTES.md": "# Notes\n"})
        self.assertEqual(result.status, PASSED, result.problems + result.flags)

    def test_a_merged_review_is_not_read_against_the_cell_as_it_is_now(self) -> None:
        self.move_main({owl_cells.ENCODING: "-- the encoding, refreshed\n"})
        data = with_review()
        for citation in cell_of(data)["citations"]:
            citation["version"] = "2030-01-01"
        result = self.run_check({"README.md": "elsewhere\n"}, data, everything=True)
        self.assertEqual(result.status, PASSED, result.problems + result.flags)


LOCAL = f"{FOLDER}/Local.lean"
ENCODING = f"{FOLDER}/Encoding.lean"
STANDARD = "fromStandard := fun _ _ => { apprentice := false, sector := .general }"
LITERAL_RE = re.compile(r"(sector := \.\w+)( })")
"""A literal of the cell's Local in the worked review, up to its closing brace."""
MOVED = "lower_apprentice_rate_needs_judgment"
"""A case of the worked review whose statement writes literals of Local."""


def with_field(local: str, field: str = "night") -> str:
    """Return the cell's Local.lean with a field of Bool added to its structure Local."""
    last = "  sector : Sector\n"
    if local.count(last) != 1:
        raise ValueError("the cell's Local.lean has changed")
    added = f"  /-- Whether the worker works at night. -/\n  {field} : Bool\n"
    return local.replace(last, f"{last}{added}")


def in_literals(text: str, given: str = "night := false", between: str = ", ") -> str:
    """Return a text with a field given in each literal of the cell's Local."""
    if not LITERAL_RE.search(text):
        raise ValueError("no literal of Local")
    return LITERAL_RE.sub(lambda found: f"{found[1]}{between}{given}{found[2]}", text)


class NewFields(Harness):
    """The worked review on main, and an amendment that adds a field to the cell's Local."""

    def setUp(self) -> None:
        super().setUp()
        cell = owl_cells.ROOT / FOLDER
        self.local = (cell / "Local.lean").read_text(encoding="utf-8")
        self.encoding = (cell / "Encoding.lean").read_text(encoding="utf-8")
        if self.encoding.count(STANDARD) != 1:
            raise ValueError("the cell's fromStandard has changed")
        self.worked = (WORKED / "Cases.lean").read_text(encoding="utf-8")
        self.move_main(
            {LOCAL: self.local, ENCODING: self.encoding, **review_files(record(self.read_at))}
        )

    def standard(self, given: str = "night := false") -> str:
        """Return the cell's Encoding.lean, whose fromStandard gives the new field."""
        return self.encoding.replace(STANDARD, STANDARD.replace(" }", f", {given} }}"))

    def amended(
        self,
        cases: str,
        *,
        text: str | None = None,
        local: str | None = None,
        encoding: str | None = None,
        kind: str | None = "amendment",
    ) -> Outcome:
        """Run the check on an amendment that adds `night` to Local, with the review's `cases`."""
        files = {
            **review_files(record(self.read_at) if text is None else text, cases=cases),
            LOCAL: with_field(self.local) if local is None else local,
            ENCODING: self.standard() if encoding is None else encoding,
        }
        lint = tuple(case for case in CASES if f"theorem {case[0]} :" in cases)
        return self.run_check(files, with_review(lint), kind=kind)

    def test_a_new_field_of_local_goes_into_each_literal(self) -> None:
        cases = in_literals(self.worked)
        self.assertEqual(cases.count("night := false"), 8)
        for kind in ("amendment", "refresh", None):
            with self.subTest(kind=kind):
                result = self.amended(cases, kind=kind)
                self.assertEqual(result.status, PASSED, result.problems + result.flags)

    def test_a_literal_may_take_more_lines(self) -> None:
        for between in (",\n        ", "\n        "):
            with self.subTest(between=between):
                result = self.amended(in_literals(self.worked, between=between))
                self.assertEqual(result.status, PASSED, result.problems + result.flags)

    def test_the_new_field_takes_the_value_of_the_standard_question(self) -> None:
        cases = in_literals(self.worked).replace("night := false", "night := true", 1)
        self.assert_problem(
            self.amended(cases),
            "Cases.lean gives the new field night the value true, and fromStandard gives it "
            "false: a literal of Local in a merged review takes a new field with the value the "
            "standard question has for it",
        )

    def test_nothing_else_changes_with_the_new_field(self) -> None:
        reworded = in_literals(self.worked).replace("gets 12.50 an hour. -/", "gets 12.50. -/", 1)
        restated = in_literals(self.worked).replace("apprentice := true", "apprentice := false", 1)
        for cases in (reworded, restated):
            with self.subTest(cases=cases):
                self.assert_problem(
                    self.amended(cases),
                    "Cases.lean changes more than the cases that leave it and the fields that "
                    f"Local gains (night): {ALLOWED}, and rewords none",
                )

    def test_a_field_that_local_does_not_gain(self) -> None:
        self.assert_problem(
            self.amended(in_literals(self.worked), local=self.local),
            f"Cases.lean changes more than the cases that leave it: {ALLOWED}, and rewords none",
        )

    def test_a_field_renamed_is_refused(self) -> None:
        local = self.local.replace("  sector : Sector", "  trade : Sector")
        cases = self.worked.replace("sector := .", "trade := .")
        self.assert_problem(
            self.amended(cases, local=local),
            "Cases.lean changes more than the cases that leave it and the fields that Local gains "
            f"(trade): {ALLOWED}, and rewords none",
        )

    def test_a_new_field_whose_name_the_review_gives_already(self) -> None:
        cases = in_literals(self.worked, "currency := false")
        self.assert_problem(
            self.amended(cases, local=with_field(self.local, "currency")),
            "Cases.lean gives a field currency before this change, and this pull request adds a "
            "field currency to Local: give the new field a name that Cases.lean does not give",
        )

    def test_a_value_that_fromstandard_takes_from_the_facts_is_flagged(self) -> None:
        encoding = self.encoding.replace(
            STANDARD,
            "fromStandard := fun facts _ => { apprentice := false, sector := .general, "
            "night := facts.night }",
        )
        result = self.amended(in_literals(self.worked), encoding=encoding)
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags,
            (
                f"{REVIEW}: a person confirms that Cases.lean gives the new field night the value "
                "the standard question has for it: fromStandard gives it no value that the check "
                "can compare",
            ),
        )

    def test_a_case_moved_out_is_superseded_with_or_without_the_new_field(self) -> None:
        cases = without(in_literals(self.worked), MOVED)
        written = {case.name: case.statement for case in reviewing.written_cases(self.worked)}
        for statement in (written[MOVED], in_literals(written[MOVED])):
            with self.subTest(statement=statement):
                text = record(self.read_at, supersede(MOVED, statement))
                result = self.amended(cases, text=text)
                self.assertEqual(result.status, FLAGGED, result.problems)
                self.assertEqual(result.flags, (SUPERSEDING,))
        text = record(self.read_at, supersede(MOVED, in_literals(written[MOVED], "night := true")))
        self.assert_problem(
            self.amended(cases, text=text),
            f"superseded, for the case {MOVED}, gives the new field night the value true, and "
            "fromStandard gives it false: a literal of Local in a merged review takes a new field "
            "with the value the standard question has for it",
        )

    def test_a_maintenance_pull_request_is_read_by_a_person(self) -> None:
        cases = in_literals(self.worked, "night := true")
        result = self.amended(cases, kind="maintenance")
        self.assertEqual(result.status, PASSED, result.problems + result.flags)


class Reading(unittest.TestCase):
    """How the check reads Lean as text, for the fields an amendment adds to Local."""

    def test_the_fields_of_local(self) -> None:
        text = (
            "/-- A sector. -/\ninductive Sector where\n  | general\n  deriving Repr\n\n"
            "/-- What the rule turns on, as name : type. -/\n"
            "structure Local where\n"
            "  /-- Whether the worker is an apprentice: so : not a field. -/\n"
            "  apprentice : Bool\n"
            "  -- two : fields on one line\n"
            "  night day : Bool\n\n"
            "  sector : Sector\n"
            "  deriving DecidableEq, Repr\n\n"
            "/-- Another. -/\nstructure Other where\n  other : Bool\n"
        )
        self.assertEqual(reviewing.local_fields(text), ["apprentice", "night", "day", "sector"])
        self.assertEqual(reviewing.local_fields("structure Local where\n  deriving Repr\n"), [])
        self.assertEqual(reviewing.local_fields("-- no structure\n"), [])

    def test_a_field_comes_out_with_one_comma(self) -> None:
        pairs = {
            "{ a := 1, night := false }": "{ a := 1 }",
            "{ night := false, a := 1 }": "{ a := 1 }",
            "{ a := 1, night := false, b := 2 }": "{ a := 1, b := 2 }",
            "{ a := 1, night := false, day := true }": "{ a := 1 }",
            "{ night := false }": "{}",
            "{ a := 1\n  night := false\n  b := 2 }": "{ a := 1\n  b := 2 }",
            "{ a := 1, night := false\n  b := 2 }": "{ a := 1\n  b := 2 }",
            '{ a := "x, }", night := false }': '{ a := "x, }" }',
            "{ a := 1, night := false -- by day\n}": "{ a := 1 -- by day\n}",
            "f {a := 1,night := false} {b := 2}": "f { a := 1 } { b := 2 }",
        }
        for new, old in pairs.items():
            with self.subTest(new=new):
                self.assertIsNotNone(reviewing.but_fields(new, old, {"night", "day"}))
        self.assertEqual(
            reviewing.but_fields("{ a := 1, night := (f x, y) }", "{ a := 1 }", {"night"}),
            [("night", ("(", "f", "x", ",", "y", ")"))],
        )

    def test_a_field_is_refused_with_anything_else(self) -> None:
        pairs = {
            "{ a := 2, night := false }": "{ a := 1 }",
            "{ a := 1, other := false }": "{ a := 1 }",
            "{ a := 1, night := false }": "{ a := 1, }",
            '{ a := "x  y", night := false }': '{ a := "x y" }',
            "{ a := 1, night := false } -- one\n": "{ a := 1 } -- two\n",
            "night := false": "",
        }
        for new, old in pairs.items():
            with self.subTest(new=new):
                self.assertIsNone(reviewing.but_fields(new, old, {"night"}))

    def test_the_values_fromstandard_gives(self) -> None:
        read = reviewing.standard_values
        self.assertEqual(
            read(f"  {STANDARD}\n    versions := [in2026] }}\n"),
            {"apprentice": ("false",), "sector": (".general",)},
        )
        self.assertEqual(
            read(
                "fromStandard := fun f _ =>\n  { age := f.age, night := false, "
                "at := { years := 18 } }\nversions := [one] }"
            ),
            {"night": ("false",), "at": ("{", "years", ":=", "18", "}")},
        )
        self.assertEqual(read("fromStandard := fun _ given => { ordinary := given.1 }"), {})
        self.assertEqual(read("fromStandard := standardLocal"), {})
        self.assertEqual(read("-- fromStandard := fun _ _ => { night := true }\n"), {})


if __name__ == "__main__":
    unittest.main()
