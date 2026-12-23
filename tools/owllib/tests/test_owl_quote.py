"""Tests for the quote check, with the registry examples, a lint report and the mirror fixture."""

from __future__ import annotations

import json
import sys
import tempfile
import unittest
from collections.abc import Mapping
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import checks, mirror
from owllib.checks import quote
from owllib.checks.base import FAILED, FLAGGED, PASSED, Context, Outcome
from owllib.gitdata import Repository
from owllib.pin import Pin
from owllib.tests import owl_cells, owl_testing
from owllib.tests.owl_cells import cell_of, citation, report
from owllib.tests.test_owl_schema import (
    BASE,
    CELL,
    CELL_PATH,
    HARBOUR,
    QUOTE,
    RELATION,
    harbour,
)

ROOT = owl_testing.TOOLS.parent
HARBOUR_PATH = "OWL/World/ZZ/Harbour/jurisdiction.toml"
# The Harbour City example, citing a section the mirror does not hold.
UNHELD = HARBOUR.replace('provision = "cities-act/2"', 'provision = "cities-act/9"')
# A relation that rests on the section whose text was taken down.
TAKEN_DOWN = RELATION.replace('"wage-act/3"', '"archives-act/4"').replace(
    '"2026-01-01"', '"2024-07-01"'
)
# The versions of the example cell's rule, and their general branches, by index.
IN_2026, FROM_2027 = 0, 1
STATUTORY_2026, STATUTORY_2027 = 2, 3
# The example cell's citations of section 3, by index: 2026's wording, and 2027's.
WAGE_2026, WAGE_2027 = 0, 2
# A section of Zedland's Archives Act that a court annulled, one whose effect is spent,
# and a section of the Wage Act that was repealed.
ANNULLED = citation("archives-act/3", "2024-07-01", "A fee of 5 is charged for each copy")
SPENT = citation("archives-act/5", "2024-07-01", "Records transferred to the archives office")
REPEALED = citation("wage-act/5", "2026-07-01", "Repealed by the Wage Amendment Act 2026.")
# In the fixture with markers: the wordings of Zedland's Archives Act, section 6, on either
# side of a marker from 2025-07-01, and the wording of section 8 before the marker from
# 2026-07-01 that is its last version.
BEFORE_MARKER = citation(
    "archives-act/6", "2024-07-01", "may charge a fee of 10 crowns for each copy"
)
AFTER_MARKER = citation(
    "archives-act/6", "2026-01-01", "may charge a fee of 12 crowns for each copy"
)
BEFORE_LAST_MARKER = citation(
    "archives-act/8", "2024-07-01", "keeps a reading room where any person may read the records"
)
# A relation that rests on the marker of section 6.
MARKED = RELATION.replace('"wage-act/3"', '"archives-act/6"').replace(
    '"2026-01-01"', '"2025-07-01"'
)
MARKER_PROBLEM = (
    "cites ZZ/archives-act/6@2025-07-01.en.md, a marker: the pinned text mirror holds no "
    "wording of the provision from 2025-07-01 until its next version, of 2026-01-01, so there "
    "is nothing to quote"
)
# The days on which the marker of section 6 says the mirror holds no wording of it.
SECTION_6_DAYS = "from 2025-07-01 until its next version, of 2026-01-01"
# What the record of the Archives Act's cut, in the fixture with markers, says of the
# section it left out whole.
LEFT_OUT_WHOLE_PROBLEM = (
    "cites ZZ/archives-act/7@2024-07-01.en.md, which the pinned text mirror does not hold; "
    "the mirror's record of the norm ZZ-A-2024-12 lists archives-act/7 as left out whole "
    "(before-made): s7 (Section 7): version 2014-07-01 comes before the norm was made; not cut"
)


class Quote(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.repo = owl_testing.init(Path(self.folder.name) / "laws")
        self.base = owl_testing.commit(self.repo, BASE, "base")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def check(
        self,
        files: Mapping[str, str | bytes | None],
        *,
        everything: bool = False,
        texts: Path = owl_testing.FIXTURE,
        pinned: Pin = owl_testing.FIXTURE_PIN,
    ) -> Outcome:
        owl_testing.git(self.repo, "checkout", "--quiet", "--detach", self.base)
        head = owl_testing.commit(self.repo, files, "change")
        context = Context(
            ROOT,
            Repository(self.repo),
            self.base,
            head,
            mirror_folder=texts,
            pinned=pinned,
            everything=everything,
            lint_report=owl_testing.LINT_PASSED,
        )
        return checks.run(context, ["quote"])[0]

    def test_a_quote_found_in_its_snapshot(self) -> None:
        result = self.check({HARBOUR_PATH: harbour(RELATION)})
        self.assertEqual(result.status, PASSED, result.problems)
        self.assertEqual(
            result.notes,
            ("1 quote in the registry, 0 in cells and 0 in interaction records checked",),
        )

    def test_the_harbour_example_quotes_its_snapshot(self) -> None:
        result = self.check({HARBOUR_PATH: HARBOUR})
        self.assertEqual(result.status, PASSED, result.problems)

    def test_a_citation_the_mirror_does_not_hold(self) -> None:
        result = self.check({HARBOUR_PATH: UNHELD})
        self.assertEqual(result.status, FAILED)
        self.assertIn(
            "cites ZZ/cities-act/9@2026-01-01.en.md, which the pinned text mirror does not hold",
            result.problems[0],
        )

    def test_a_quote_from_a_text_taken_down(self) -> None:
        result = self.check({HARBOUR_PATH: harbour(TAKEN_DOWN)})
        self.assertEqual(result.status, FAILED)
        self.assertEqual(len(result.problems), 1)
        self.assertIn(
            "cites ZZ/archives-act/4@2024-07-01.en.md, whose text was taken down on 2026-12-10",
            result.problems[0],
        )

    def test_a_quote_from_a_marker(self) -> None:
        def check(relation: str) -> Outcome:
            files = {HARBOUR_PATH: harbour(relation)}
            return self.check(files, texts=owl_testing.MARKERS, pinned=owl_testing.MARKERS_PIN)

        self.assertEqual(check(RELATION).status, PASSED)
        result = check(MARKED)
        self.assertEqual(result.status, FAILED)
        self.assertEqual(result.problems, (f"{HARBOUR_PATH}: {MARKER_PROBLEM}",))

    def test_a_quote_that_is_not_in_the_snapshot(self) -> None:
        result = self.check({HARBOUR_PATH: harbour(RELATION.replace("12.50", "21.50"))})
        self.assertEqual(result.status, FAILED)
        self.assertIn("word for word", result.problems[0])

    def test_a_quote_too_short(self) -> None:
        short = RELATION.replace(QUOTE, "12.50 per hour.")
        result = self.check({HARBOUR_PATH: harbour(short)})
        self.assertEqual(result.status, FAILED)
        self.assertIn("the quote has 15 characters; a quote has at least 20", result.problems[0])

    def test_a_failing_registry_quote_fails_beside_a_cell_that_passes(self) -> None:
        result = self.check({CELL_PATH: CELL, HARBOUR_PATH: UNHELD})
        self.assertEqual(result.status, FAILED)
        self.assertEqual(len(result.problems), 1)
        self.assertIn("1 quote in the registry, 6 in cells", result.notes[0])

    def test_every_entry_with_all(self) -> None:
        result = self.check({"README.md": "x\n"}, everything=True)
        self.assertEqual(result.status, PASSED)
        self.assertEqual(
            result.notes,
            ("0 quotes in the registry, 0 in cells and 0 in interaction records checked",),
        )


class CellQuotes(owl_cells.ReportTest):
    check_name = "quote"

    def test_the_example_cell_quotes_its_snapshots(self) -> None:
        result = self.run_check()
        self.assertEqual(result.status, PASSED, (result.problems, result.flags))
        self.assertEqual(
            result.notes,
            ("0 quotes in the registry, 6 in cells and 0 in interaction records checked",),
        )

    def test_a_quote_that_is_not_in_its_snapshot(self) -> None:
        data = report()
        cell_of(data)["citations"][WAGE_2026]["quote"] = "The minimum wage is 21.50 per hour."
        result = self.run_check(data)
        self.assertEqual(result.status, FAILED)
        self.assertEqual(
            result.problems,
            (
                f"{owl_cells.ENCODING}:19:3: the quote it gives from "
                "ZZ/wage-act/3@2026-01-01.en.md is not in that snapshot, word for word, even "
                "with each run of white space read as one space",
            ),
        )

    def test_white_space_and_normal_form_do_not_count(self) -> None:
        data = report()
        citations = cell_of(data)["citations"]
        citations[WAGE_2026]["quote"] = "3. Minimum wage\nThe minimum wage is 12.50  per hour."
        citations[1]["quote"] = "Le salaire minimum est de 12,50\u00a0par heure."
        citations[3]["quote"] = "Ce texte est invente\u0301 pour Open World Laws."
        citations[3]["language"] = "fr"
        citations[3]["provision"] = "wage-act/3"
        result = self.run_check(data)
        self.assertEqual(result.status, PASSED, (result.problems, result.flags))

    def test_a_quote_too_short(self) -> None:
        data = report()
        cell_of(data)["citations"][WAGE_2026]["quote"] = " 12.50   per hour "
        result = self.run_check(data)
        self.assertEqual(result.status, FAILED)
        self.assertIn("the quote has 14 characters; a quote has at least 20", result.problems[0])

    def test_a_snapshot_the_mirror_does_not_hold(self) -> None:
        data = report()
        cell_of(data)["citations"][WAGE_2026]["provision"] = "wage-act/9"
        result = self.run_check(data)
        self.assertEqual(result.status, FAILED)
        self.assertIn(
            "cites ZZ/wage-act/9@2026-01-01.en.md, which the pinned text mirror does not hold",
            result.problems[0],
        )

    def test_a_text_taken_down(self) -> None:
        data = report()
        cell_of(data)["citations"][WAGE_2026].update(
            provision="archives-act/4", version="2024-07-01"
        )
        result = self.run_check(data)
        self.assertEqual(result.status, FAILED)
        self.assertIn("whose text was taken down on 2026-12-10", result.problems[0])

    def test_a_wording_that_comes_after_the_version_is_flagged(self) -> None:
        data = report()
        cell = cell_of(data)
        cell["branches"][STATUTORY_2026]["basis"] = [WAGE_2027]
        result = self.run_check(data)
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags,
            (
                f"{owl_cells.ENCODING}:29:3: cites ZZ/wage-act/3@2027-01-01.en.md, a wording in "
                "force from 2027-01-01, after the version of the rule it supports ends on "
                "2026-12-31",
            ),
        )

    def test_a_wording_replaced_before_the_version_starts_is_flagged(self) -> None:
        data = report()
        cell = cell_of(data)
        cell["branches"][STATUTORY_2027]["basis"] = [WAGE_2026]
        result = self.run_check(data)
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags,
            (
                f"{owl_cells.ENCODING}:19:3: cites ZZ/wage-act/3@2026-01-01.en.md, a wording "
                "that a later one replaced on 2027-01-01, by the time the version of the rule "
                "it supports starts on 2027-01-01",
            ),
        )

    def test_a_provision_no_longer_in_force_is_flagged_while_the_rule_holds(self) -> None:
        for cited, status in ((ANNULLED, "annulled"), (SPENT, "spent"), (REPEALED, "repealed")):
            with self.subTest(status=status):
                data = report()
                cell = cell_of(data)
                cell["citations"].append(cited)
                cell["branches"][STATUTORY_2027]["basis"].append(len(cell["citations"]) - 1)
                result = self.run_check(data)
                self.assertEqual(result.status, FLAGGED, result.problems)
                self.assertEqual(len(result.flags), 1)
                self.assertIn(f"which its publisher marked {status} when", result.flags[0])
                self.assertIn("retrieved on 2026-12-09, while the version", result.flags[0])

    def test_a_provision_no_longer_in_force_is_not_flagged_for_a_version_before(self) -> None:
        data = report()
        cell = cell_of(data)
        cell["citations"].append(ANNULLED)
        cell["branches"][STATUTORY_2026]["basis"].append(len(cell["citations"]) - 1)
        cell["versions"][IN_2026]["in_force"]["stop"] = "2026-06-30"
        result = self.run_check(data)
        self.assertEqual(result.status, PASSED, (result.problems, result.flags))

    def test_evidence_of_no_rule_is_not_held_to_dates(self) -> None:
        searched = report()
        branch = cell_of(searched)["branches"][STATUTORY_2027]
        branch.update(basis=[WAGE_2026], searched=["the index of the Zedland Gazette"])
        no_rule = report()
        cell = cell_of(no_rule)
        cell["citations"].append(ANNULLED)
        cell["outcomes"].append(
            {
                "case": "no-rule",
                "branch": STATUTORY_2027,
                "basis": [len(cell["citations"]) - 1],
                "amounts": [],
                "searched": [],
                "at": owl_cells.place(120),
            }
        )
        for name, data in (("searched", searched), ("no rule", no_rule)):
            with self.subTest(name):
                result = self.run_check(data)
                self.assertEqual(result.status, PASSED, (result.problems, result.flags))

    def test_a_cell_the_report_leaves_out_fails(self) -> None:
        data = report()
        data["cells"] = []
        result = self.run_check(data)
        self.assertEqual(result.status, FAILED)
        self.assertEqual(
            result.problems,
            (f"{owl_cells.FOLDER}: the lint's report says nothing about this cell",),
        )

    def test_a_cell_folder_removed_is_not_read(self) -> None:
        owl_testing.git(self.repo, "checkout", "--quiet", "--detach", self.base)
        self.base = owl_testing.commit(self.repo, owl_cells.CELL, "a merged cell")
        gone = dict.fromkeys(owl_cells.CELL)
        data = report()
        data["cells"] = []
        result = self.run_check(data, gone)
        self.assertEqual(result.status, PASSED, result.problems)

    def test_the_records_of_an_interactions_file(self) -> None:
        files = {owl_cells.INTERACTIONS: "-- records\n"}
        result = self.run_check(report(), files)
        self.assertEqual(result.status, PASSED, (result.problems, result.flags))
        self.assertEqual(
            result.notes,
            ("0 quotes in the registry, 0 in cells and 1 in interaction records checked",),
        )
        data = report()
        data["interactions"][0]["records"][0]["in_force"] = {
            "start": "2025-01-01",
            "stop": "2025-12-31",
        }
        result = self.run_check(data, files)
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertIn("after the record it supports ends on 2025-12-31", result.flags[0])
        data["interactions"] = []
        result = self.run_check(data, files)
        self.assertEqual(result.status, FAILED)
        self.assertEqual(
            result.problems,
            (f"{owl_cells.INTERACTIONS}: the lint's report says nothing about this file",),
        )

    def test_not_held_is_no_status_of_a_provision(self) -> None:
        self.assertNotIn(mirror.NOT_HELD, quote.NOT_IN_FORCE)

    def test_without_a_report_the_check_fails(self) -> None:
        owl_testing.git(self.repo, "checkout", "--quiet", "--detach", self.base)
        head = owl_testing.commit(self.repo, owl_cells.CELL, "change")
        missing = Path(self.folder.name) / "no-report.json"
        context = Context(
            ROOT,
            Repository(self.repo),
            self.base,
            head,
            mirror_folder=owl_testing.FIXTURE,
            pinned=owl_testing.FIXTURE_PIN,
            lint_report=missing,
        )
        result = checks.run(context, ["quote"])[0]
        self.assertEqual(result.status, FAILED)
        self.assertEqual(result.problems, (f"there is no lint report at {missing}",))


class MarkerQuotes(owl_cells.ReportTest):
    """The example cell read against the fixture with markers, in which it still passes."""

    check_name = "quote"
    texts = owl_testing.MARKERS
    pinned = owl_testing.MARKERS_PIN

    def rests_on(self, cited: dict[str, object], branch: int, start: str | None = None) -> Outcome:
        """Run the check with `cited` added to a general branch, and its version's start moved."""
        data = report()
        cell = cell_of(data)
        cell["citations"].append(cited)
        cell["branches"][branch]["basis"].append(len(cell["citations"]) - 1)
        if start is not None:
            version = IN_2026 if branch == STATUTORY_2026 else FROM_2027
            cell["versions"][version]["in_force"]["start"] = start
        return self.run_check(data)

    def test_the_example_cell_quotes_its_snapshots(self) -> None:
        result = self.run_check()
        self.assertEqual(result.status, PASSED, (result.problems, result.flags))

    def test_a_citation_of_a_marker_between_two_wordings(self) -> None:
        data = report()
        cell_of(data)["citations"][WAGE_2026].update(
            provision="archives-act/6", version="2025-07-01"
        )
        result = self.run_check(data)
        self.assertEqual(result.status, FAILED)
        self.assertEqual(result.problems, (f"{owl_cells.ENCODING}:19:3: {MARKER_PROBLEM}",))
        self.assertEqual(result.flags, ())

    def test_a_citation_of_a_marker_that_is_the_last_version(self) -> None:
        data = report()
        cell_of(data)["citations"][WAGE_2027].update(
            provision="archives-act/8", version="2026-07-01"
        )
        result = self.run_check(data)
        self.assertEqual(result.status, FAILED)
        self.assertEqual(
            result.problems,
            (
                f"{owl_cells.ENCODING}:29:3: cites ZZ/archives-act/8@2026-07-01.en.md, a marker: "
                "the pinned text mirror holds no wording of the provision from 2026-07-01 on, so "
                "there is nothing to quote",
            ),
        )
        self.assertEqual(result.flags, ())

    def test_the_wording_before_a_marker_on_a_day_the_marker_covers(self) -> None:
        result = self.rests_on(BEFORE_MARKER, STATUTORY_2026, start="2025-09-01")
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags,
            (
                f"{owl_cells.ENCODING}:200:3: cites ZZ/archives-act/6@2024-07-01.en.md, a wording "
                "that a marker ends on 2025-07-01: the pinned text mirror holds no wording of the "
                "provision from 2025-07-01 until its next version, of 2026-01-01, and the version "
                "of the rule it supports starts on 2025-09-01",
            ),
        )

    def test_the_wording_before_a_marker_on_the_marker_s_own_day(self) -> None:
        result = self.rests_on(BEFORE_MARKER, STATUTORY_2026, start="2025-07-01")
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertIn("a wording that a marker ends on 2025-07-01", result.flags[0])

    def test_the_wording_before_a_marker_after_the_next_wording_came_in(self) -> None:
        result = self.rests_on(BEFORE_MARKER, STATUTORY_2027)
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags,
            (
                f"{owl_cells.ENCODING}:200:3: cites ZZ/archives-act/6@2024-07-01.en.md, a wording "
                "that a marker ends on 2025-07-01: the pinned text mirror holds no wording of the "
                "provision from 2025-07-01 until its next version, of 2026-01-01, and the version "
                "of the rule it supports starts on 2027-01-01",
            ),
        )

    def test_the_wording_before_a_marker_that_is_the_last_version(self) -> None:
        result = self.rests_on(BEFORE_LAST_MARKER, STATUTORY_2027)
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags,
            (
                f"{owl_cells.ENCODING}:200:3: cites ZZ/archives-act/8@2024-07-01.en.md, a wording "
                "that a marker ends on 2026-07-01: the pinned text mirror holds no wording of the "
                "provision from 2026-07-01 on, and the version of the rule it supports starts on "
                "2027-01-01",
            ),
        )

    def test_a_version_that_runs_on_past_a_marker_s_day(self) -> None:
        # The version of 2026, moved to start on 2025-01-01, runs to 2026-12-31: past the
        # marker of section 6 of 2025-07-01, and that of section 8 of 2026-07-01.
        for cited, days, day, before in (
            (BEFORE_MARKER, SECTION_6_DAYS, "2025-07-01", "2025-06-30"),
            (BEFORE_LAST_MARKER, "from 2026-07-01 on", "2026-07-01", "2026-06-30"),
        ):
            with self.subTest(provision=cited["provision"]):
                result = self.rests_on(cited, STATUTORY_2026, start="2025-01-01")
                self.assertEqual(result.status, FLAGGED, result.problems)
                self.assertEqual(
                    result.flags,
                    (
                        f"{owl_cells.ENCODING}:200:3: cites ZZ/{cited['provision']}@"
                        f"{cited['version']}.en.md, of a provision with a marker of {day}: the "
                        f"pinned text mirror holds no wording of the provision {days}, and the "
                        f"version of the rule it supports holds on {day}; it should end on "
                        f"{before}, the day before the marker's",
                    ),
                )

    def test_a_version_that_ends_the_day_before_a_marker(self) -> None:
        # The version's other citations, of wordings from 2026, are flagged as coming in
        # after it ends; none of its flags is of the marker.
        for stop in ("2025-06-30", "2024-12-31"):
            with self.subTest(stop=stop):
                data = report()
                cell = cell_of(data)
                cell["citations"].append(BEFORE_MARKER)
                cell["branches"][STATUTORY_2026]["basis"].append(len(cell["citations"]) - 1)
                cell["versions"][IN_2026]["in_force"] = {"start": "2024-07-01", "stop": stop}
                result = self.run_check(data)
                self.assertEqual(result.problems, ())
                self.assertEqual([flag for flag in result.flags if "marker" in flag], [])

    def test_the_wording_after_a_marker_in_a_version_that_runs_over_it(self) -> None:
        result = self.rests_on(AFTER_MARKER, STATUTORY_2026, start="2025-01-01")
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags,
            (
                f"{owl_cells.ENCODING}:200:3: cites ZZ/archives-act/6@2026-01-01.en.md, of a "
                "provision with a marker of 2025-07-01: the pinned text mirror holds no wording "
                f"of the provision {SECTION_6_DAYS}, and the version of the rule it supports "
                "holds on 2025-07-01; it should end on 2025-06-30, the day before the marker's",
            ),
        )

    def test_a_marker_is_flagged_once_for_each_version(self) -> None:
        data = report()
        cell = cell_of(data)
        cell["citations"] += [BEFORE_MARKER, {**AFTER_MARKER, "at": owl_cells.place(201)}]
        count = len(cell["citations"])
        cell["branches"][STATUTORY_2026]["basis"] += [count - 2, count - 1]
        cell["versions"][IN_2026]["in_force"]["start"] = "2025-01-01"
        result = self.run_check(data)
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(len(result.flags), 1, result.flags)
        self.assertTrue(
            result.flags[0].startswith(
                f"{owl_cells.ENCODING}:200:3: cites ZZ/archives-act/6@2024-07-01.en.md, of a "
                "provision with a marker of 2025-07-01"
            ),
            result.flags[0],
        )

    def test_a_citation_of_a_marker_in_a_version_that_runs_over_it(self) -> None:
        marker = citation("archives-act/6", "2025-07-01", "may charge a fee for each copy")
        result = self.rests_on(marker, STATUTORY_2026, start="2025-01-01")
        self.assertEqual(result.status, FAILED)
        self.assertEqual(result.problems, (f"{owl_cells.ENCODING}:200:3: {MARKER_PROBLEM}",))
        self.assertEqual(result.flags, ())

    def test_evidence_of_no_rule_is_not_held_to_a_marker(self) -> None:
        data = report()
        cell = cell_of(data)
        cell["citations"].append(BEFORE_MARKER)
        cell["outcomes"].append(
            {
                "case": "no-rule",
                "branch": STATUTORY_2026,
                "basis": [len(cell["citations"]) - 1],
                "amounts": [],
                "searched": [],
                "at": owl_cells.place(120),
            }
        )
        cell["versions"][IN_2026]["in_force"]["start"] = "2025-01-01"
        result = self.run_check(data)
        self.assertEqual(result.status, PASSED, (result.problems, result.flags))

    def test_a_record_that_runs_on_past_a_marker_s_day(self) -> None:
        files = {owl_cells.INTERACTIONS: "-- records\n"}
        data = report()
        item = data["interactions"][0]
        item["citations"][0].update(
            provision="archives-act/6", version="2024-07-01", quote=BEFORE_MARKER["quote"]
        )
        item["records"][0]["in_force"] = {"start": "2024-07-01", "stop": None}
        result = self.run_check(data, files)
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags,
            (
                f"{owl_cells.INTERACTIONS}:16:3: cites ZZ/archives-act/6@2024-07-01.en.md, of a "
                "provision with a marker of 2025-07-01: the pinned text mirror holds no wording "
                f"of the provision {SECTION_6_DAYS}, and the record it supports holds on "
                "2025-07-01; it should end on 2025-06-30, the day before the marker's",
            ),
        )

    def test_the_wording_after_a_marker(self) -> None:
        result = self.rests_on(AFTER_MARKER, STATUTORY_2027)
        self.assertEqual(result.status, PASSED, (result.problems, result.flags))


class RecordQuotes(owl_cells.ReportTest):
    """Citations that do not resolve, read against the record of a norm's cut."""

    check_name = "quote"
    texts = owl_testing.MARKERS
    pinned = owl_testing.MARKERS_PIN

    def cite(self, provision: str, version: str) -> Outcome:
        """Run the check with the example cell's citation of 2027's wording moved."""
        data = report()
        cell_of(data)["citations"][WAGE_2027].update(provision=provision, version=version)
        return self.run_check(data)

    def test_a_provision_its_cut_left_out_whole(self) -> None:
        for texts, pinned, problem in (
            (
                owl_testing.MARKERS,
                owl_testing.MARKERS_PIN,
                LEFT_OUT_WHOLE_PROBLEM,
            ),
            (
                owl_testing.FIXTURE,
                owl_testing.FIXTURE_PIN,
                "cites ZZ/archives-act/7@2024-07-01.en.md, which the pinned text mirror does "
                "not hold",
            ),
        ):
            with self.subTest(texts=texts.name):
                self.texts, self.pinned = texts, pinned
                result = self.cite(owl_testing.LEFT_OUT_WHOLE, "2024-07-01")
                self.assertEqual(result.status, FAILED)
                self.assertEqual(result.problems, (f"{owl_cells.ENCODING}:29:3: {problem}",))

    def test_a_quote_of_another_version_from_the_same_day(self) -> None:
        line = (owl_testing.MARKERS / "manifest/ZZ/cuts/34.jsonl").read_text().splitlines()[0]
        remark = json.loads(line)["left_out"][0]["remark"]
        result = self.cite("archives-act/6", "2026-01-01")
        self.assertEqual(result.status, FAILED)
        self.assertEqual(
            result.problems,
            (
                f"{owl_cells.ENCODING}:29:3: the quote it gives from "
                "ZZ/archives-act/6@2026-01-01.en.md is not in that snapshot, word for word, "
                "even with each run of white space read as one space; the mirror's record of "
                "the norm ZZ-A-2024-12 lists another version of archives-act/6 of 2026-01-01 as "
                f"left out (out-of-order): {remark}",
            ),
        )

    def test_a_version_the_record_does_not_list(self) -> None:
        for provision, version in (
            ("archives-act/6", "2025-09-01"),
            ("archives-act/9", "2024-07-01"),
        ):
            with self.subTest(provision=provision):
                result = self.cite(provision, version)
                self.assertEqual(result.status, FAILED)
                self.assertEqual(
                    result.problems,
                    (
                        f"{owl_cells.ENCODING}:29:3: cites ZZ/{provision}@{version}.en.md, which "
                        "the pinned text mirror does not hold",
                    ),
                )

    def test_a_quote_found_in_a_snapshot_of_a_day_the_record_lists(self) -> None:
        data = report()
        cell_of(data)["citations"].append(AFTER_MARKER)
        result = self.run_check(data)
        self.assertEqual(result.status, PASSED, (result.problems, result.flags))


# In the fixture with markers, the Lighthouses Act, held as its gazette first published it:
# the wording of section 1 until the marker from 1982-05-10, and that of section 3, which
# its publisher marked repealed, until the marker from 1990-01-01. Section 2 has only a
# marker from the first day, 1976-03-01.
KEEPERS = citation(
    "lighthouses-act/1", "1976-03-01", "Each lighthouse has a keeper, whom the harbour authority"
)
FOG_SIGNALS = citation(
    "lighthouses-act/3", "1976-03-01", "sounds its fog signal whenever its light cannot be seen"
)
KEEPERS_SHOWN = f"ZZ/lighthouses-act/1@1976-03-01.en.md ({mirror.FIRST_PUBLISHED})"
FOG_SIGNALS_SHOWN = f"ZZ/lighthouses-act/3@1976-03-01.en.md ({mirror.FIRST_PUBLISHED})"
ASKED = (
    "which does not show a change by a norm that does not name the provision: say in "
    "NOTES.md what the wording shows and what it does not"
)


def lighthouses_remarks() -> list[str]:
    """Return the remarks of the Lighthouses Act's record, in its order."""
    line = (owl_testing.MARKERS / "manifest/ZZ/cuts/79.jsonl").read_text().splitlines()[0]
    return [str(item["remark"]) for item in json.loads(line)["left_out"]]


class FirstPublishedQuotes(owl_cells.ReportTest):
    """Citations of a first-published wording, which no message calls in force."""

    check_name = "quote"
    texts = owl_testing.MARKERS
    pinned = owl_testing.MARKERS_PIN

    def rests_on(
        self, cited: list[dict[str, object]], start: str, stop: str | None = "2026-12-31"
    ) -> Outcome:
        """Run the check with `cited` added to 2026's general branch, held from `start`."""
        data = report()
        cell = cell_of(data)
        for item in cited:
            cell["citations"].append(item)
            cell["branches"][STATUTORY_2026]["basis"].append(len(cell["citations"]) - 1)
        cell["versions"][IN_2026]["in_force"].update(start=start, stop=stop)
        return self.run_check(data)

    def test_a_first_published_wording_is_noted_and_fails_nothing(self) -> None:
        # The version ends the day before the marker of section 1. The example cell's own
        # citations, of wordings from 2026, are flagged as coming in after it ends.
        result = self.rests_on([KEEPERS], "1976-03-01", stop="1982-05-09")
        self.assertEqual(result.problems, ())
        self.assertEqual([flag for flag in result.flags if "lighthouses-act" in flag], [])
        self.assertEqual(
            result.notes,
            (
                "0 quotes in the registry, 7 in cells and 0 in interaction records checked",
                f"{owl_cells.ENCODING}:200:3: cites {KEEPERS_SHOWN}, {ASKED}",
            ),
        )

    def test_each_first_published_wording_is_noted_once(self) -> None:
        later = {**KEEPERS, "at": owl_cells.place(210)}
        fog = {**FOG_SIGNALS, "at": owl_cells.place(220)}
        result = self.rests_on([KEEPERS, later, fog], "1976-03-01")
        self.assertEqual(
            result.notes[1:],
            (
                f"{owl_cells.ENCODING}:200:3: cites {KEEPERS_SHOWN}, {ASKED}",
                f"{owl_cells.ENCODING}:220:3: cites {FOG_SIGNALS_SHOWN}, {ASKED}",
            ),
        )

    def test_a_consolidated_wording_is_not_noted(self) -> None:
        result = self.rests_on([AFTER_MARKER], "2026-01-01")
        self.assertEqual(result.status, PASSED, (result.problems, result.flags))
        self.assertEqual(len(result.notes), 1)

    def test_the_wording_before_its_marker_is_flagged_with_its_label(self) -> None:
        changed = lighthouses_remarks()[0]
        result = self.rests_on([KEEPERS], "2026-01-01")
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags,
            (
                f"{owl_cells.ENCODING}:200:3: cites {KEEPERS_SHOWN}, a wording that a marker "
                "ends on 1982-05-10: the pinned text mirror holds no wording of the provision "
                "from 1982-05-10 on, and the version of the rule it supports starts on "
                "2026-01-01; the mirror's record of the norm ZZ-A-1976-5 lists the wording of "
                "lighthouses-act/1 taken from the gazette's first publication, from 1982-05-10, "
                f"as left out (changed): {changed}",
            ),
        )

    def test_a_version_that_runs_on_past_the_marker_is_flagged_with_its_label(self) -> None:
        changed = lighthouses_remarks()[0]
        result = self.rests_on([KEEPERS], "1976-03-01")
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags,
            (
                f"{owl_cells.ENCODING}:200:3: cites {KEEPERS_SHOWN}, of a provision with a "
                "marker of 1982-05-10: the pinned text mirror holds no wording of the provision "
                "from 1982-05-10 on, and the version of the rule it supports holds on "
                "1982-05-10; it should end on 1982-05-09, the day before the marker's; the "
                "mirror's record of the norm ZZ-A-1976-5 lists the wording of lighthouses-act/1 "
                "taken from the gazette's first publication, from 1982-05-10, as left out "
                f"(changed): {changed}",
            ),
        )

    def test_a_wording_after_the_version_ends_is_not_called_in_force(self) -> None:
        result = self.rests_on([KEEPERS], "1970-01-01", stop="1975-12-31")
        self.assertEqual(result.status, FLAGGED, result.problems)
        # The example cell's own citations, of wordings from 2026, are flagged too.
        self.assertEqual(
            tuple(flag for flag in result.flags if "lighthouses-act" in flag),
            (
                f"{owl_cells.ENCODING}:200:3: cites {KEEPERS_SHOWN}, a wording that the mirror "
                "holds from 1976-03-01, after the version of the rule it supports ends on "
                "1975-12-31",
            ),
        )

    def test_a_wording_its_publisher_marked_repealed(self) -> None:
        # A version that still holds when the text was retrieved runs on past the marker
        # of section 3, too.
        repealed = lighthouses_remarks()[2]
        result = self.rests_on([FOG_SIGNALS], "1976-03-01")
        self.assertEqual(result.status, FLAGGED, result.problems)
        self.assertEqual(
            result.flags,
            (
                f"{owl_cells.ENCODING}:200:3: cites {FOG_SIGNALS_SHOWN}, which its publisher "
                "marked repealed when the text was retrieved on 2026-12-10, while the version of "
                "the rule it supports still holds on that day or later",
                f"{owl_cells.ENCODING}:200:3: cites {FOG_SIGNALS_SHOWN}, of a provision with a "
                "marker of 1990-01-01: the pinned text mirror holds no wording of the provision "
                "from 1990-01-01 on, and the version of the rule it supports holds on "
                "1990-01-01; it should end on 1989-12-31, the day before the marker's; the "
                "mirror's record of the norm ZZ-A-1976-5 lists the wording of lighthouses-act/3 "
                "taken from the gazette's first publication, from 1990-01-01, as left out "
                f"(changed): {repealed}",
            ),
        )

    def test_no_message_calls_a_first_published_wording_in_force(self) -> None:
        # Two notes, a flag for each wording, and from 1976 or in 2026 the repeal of
        # section 3.
        for start, stop, count in (
            ("1970-01-01", "1975-12-31", 4),
            ("1976-03-01", "2026-12-31", 5),
            ("2026-01-01", "2026-12-31", 5),
        ):
            with self.subTest(start=start):
                result = self.rests_on([KEEPERS, FOG_SIGNALS], start, stop)
                lines = [
                    line
                    for line in (*result.problems, *result.flags, *result.notes)
                    if "lighthouses-act" in line
                ]
                self.assertEqual(len(lines), count, lines)
                for line in lines:
                    self.assertNotIn("in force", line)

    def test_a_quote_not_in_a_first_published_wording(self) -> None:
        wrong = {**KEEPERS, "quote": "Each lighthouse has two keepers."}
        result = self.rests_on([wrong], "1976-03-01")
        self.assertEqual(result.status, FAILED)
        self.assertEqual(
            result.problems,
            (
                f"{owl_cells.ENCODING}:200:3: the quote it gives from {KEEPERS_SHOWN} is not in "
                "that snapshot, word for word, even with each run of white space read as one "
                "space",
            ),
        )

    def test_a_marker_from_the_first_day_says_what_it_stands_for(self) -> None:
        corrected = lighthouses_remarks()[1]
        marker = citation(
            "lighthouses-act/2", "1976-03-01", "The keeper keeps a log of every ship that passes"
        )
        result = self.rests_on([marker], "1976-03-01")
        self.assertEqual(result.status, FAILED)
        self.assertEqual(
            result.problems,
            (
                f"{owl_cells.ENCODING}:200:3: cites ZZ/lighthouses-act/2@1976-03-01.en.md, a "
                "marker: the pinned text mirror holds no wording of the provision from "
                "1976-03-01 on, so there is nothing to quote; the mirror's record of the norm "
                "ZZ-A-1976-5 lists the wording of lighthouses-act/2 taken from the gazette's "
                f"first publication, from 1976-03-01, as left out (corrected): {corrected}",
            ),
        )
        self.assertEqual(len(result.notes), 1)


if __name__ == "__main__":
    unittest.main()
