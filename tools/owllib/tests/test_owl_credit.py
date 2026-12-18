"""Tests of the credit job: what each kind of merge records, a second run, and the backfill."""

from __future__ import annotations

import json
import sys
import tempfile
import unittest
from collections.abc import Mapping
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import credit, ledger
from owllib.credit import CreditError, Export, Placed, Pull, Reading
from owllib.gitdata import EMPTY_TREE, Commit, Repository
from owllib.ledger import Account, Credit, Merge
from owllib.mirror import SnapshotKey
from owllib.tests.owl_testing import commit, git, init

CELL = "AA:labor.minimum-wage"
OTHER = "AA:labor.annual-leave"
FOLDER = "OWL/World/AA/Cells/LaborMinimumWage"
OTHER_FOLDER = "OWL/World/AA/Cells/LaborAnnualLeave"
REVIEWS = f"{FOLDER}/reviews"
TEXTS = "82fc4de1e09ea3b97150933a5ac86d7c1c0a1284"
AUTHOR = Account(9000000001, "aa-author")
READER = Account(9000000002, "aa-reader")
ASKER = Account(9000000004, "aa-asker")
MAINTAINER = Account(9000000005, "aa-maintainer")
CODEOWNERS = ".github/CODEOWNERS"
# The code owners when the author is a maintainer: GitHub matches a login without regard to case.
OWNERS = "# The maintainers.\n*   @AA-Author @aa-maintainer\n"
PUBLISHER = "Office of Legislation"
WAGE_ACT = SnapshotKey("AA", "wage-act/3", "2026-01-01", "en")
LEAVE_ACT = SnapshotKey("AA", "leave-act/2", "2026-01-01", "en")
PIN = f"""schema = "texts-pin/1"
repo = "lefttocodify/open-world-texts"
commit = "{TEXTS}"
manifest_sha256 = "{"a" * 64}"
pinned_at = "2026-12-09T09:00:00Z"
"""
AMENDED = """# Amendment

## Cell

- Cell id: AA:labor.minimum-wage

## Correction

<!-- If a determined answer changes, this is a correction: give its reason. -->

The determined answer changes from 1 January 2026. Reason: section 3 names a higher rate.

## Model
"""


def cell_files(cell: str, encoding: str = "-- the rule\n") -> dict[str, str]:
    """Return the five files of a made-up cell."""
    folder = FOLDER if cell == CELL else OTHER_FOLDER
    return {
        f"{folder}/cell.toml": f'schema = "cell-toml/1"\nid = "{cell}"\nneeds = []\n',
        f"{folder}/Local.lean": "-- the facts\n",
        f"{folder}/Encoding.lean": encoding,
        f"{folder}/Cases.lean": "-- the cases\n",
        f"{folder}/NOTES.md": "# Notes\n",
    }


def review_files(name: str, kind: str) -> dict[str, str]:
    """Return the files of a made-up review of the cell."""
    return {
        f"{REVIEWS}/{name}/review.toml": f'schema = "review/1"\nkind = "{kind}"\n',
        f"{REVIEWS}/{name}/Cases.lean": "-- the blind cases\n",
        f"{REVIEWS}/{name}/NOTES.md": "# Notes\n",
    }


def listed(
    number: int, sha: str, kind: str | None, account: Account = AUTHOR, body: str = ""
) -> dict[str, Any]:
    """Return a merged pull request as GitHub's REST API lists it."""
    labels = [{"name": "review"}] + ([{"name": f"kind: {kind.replace('-', ' ')}"}] if kind else [])
    return {
        "number": number,
        "merge_commit_sha": sha,
        "merged_at": f"2027-01-{number:02d}T10:00:00Z",
        "user": {"id": account.account_id, "login": account.login},
        "labels": labels,
        "body": body,
    }


def snapshot(requested_by: str | None = None) -> dict[str, object]:
    """Return a snapshot's entry in the mirror, as far as the job reads it."""
    return {
        "publisher": PUBLISHER,
        "tier": "official",
        "fetched_at": "2026-12-09T09:00:00Z",
        "requested_by": requested_by,
    }


def source(key: SnapshotKey, **extra: object) -> dict[str, object]:
    """Return a source as the export's cell file lists it, as far as the job reads it."""
    return {
        "jurisdiction": key.jurisdiction,
        "provision": key.provision,
        "version": key.version,
        "language": key.language,
        **extra,
    }


class History(unittest.TestCase):
    """A made-up main, merged one pull request at a time, and its ledger branch."""

    def setUp(self) -> None:
        self.temporary = tempfile.TemporaryDirectory()
        self.root = init(Path(self.temporary.name) / "repo")
        self.pulls: list[dict[str, Any]] = []
        self.body = ""
        kit = {
            "texts-pin.toml": PIN,
            "OWL/World/AA/jurisdiction.toml": 'schema = "jurisdiction/1"\nid = "AA"\n',
            **cell_files(OTHER),
        }
        self.merge(1, None, kit, "chore: start")

    def tearDown(self) -> None:
        self.temporary.cleanup()

    def merge(
        self,
        number: int,
        kind: str | None,
        files: Mapping[str, str | None],
        message: str,
        account: Account = AUTHOR,
    ) -> str:
        """Commit a merge on main, and list its pull request, with the body `self.body`."""
        sha = commit(self.root, files, message)
        self.pulls.append(listed(number, sha, kind, account, self.body))
        return sha

    def merge_all(self) -> dict[str, str]:
        """Merge one pull request of each kind, and return each merge commit by name."""
        shas: dict[str, str] = {}
        commit(
            self.root,
            {**cell_files(CELL), f"{FOLDER}/Encoding.lean": "-- a draft\n"},
            "feat(AA:labor.minimum-wage): encode the rate\n\n"
            "Assisted-by: Example Agent (Example Model 1)\n",
        )
        shas["cell"] = self.merge(
            2,
            "cell",
            cell_files(CELL),
            "fix(AA:labor.minimum-wage): the rate\n\nCo-Authored-By: Other Model <m@example.org>\n",
        )
        shas["guide"] = self.merge(
            3,
            "source-guide",
            {"OWL/World/AA/SOURCES.md": "# Sources\n"},
            "docs(AA): the source guide\n\nCo-Authored-By: Example Model 2 <m@example.org>\n",
        )
        shas["dual"] = self.merge(
            4, "review", review_files("1", "dual-model"), "test: a dual-model reading"
        )
        shas["cross"] = self.merge(
            5,
            "review",
            review_files("2", "cross-read"),
            "test: a cross-read\n\nAssisted-by: Reader Agent (Reader Model)\n",
            READER,
        )
        self.body = AMENDED
        shas["amendment"] = self.merge(
            6,
            "amendment",
            {f"{FOLDER}/Encoding.lean": "-- the rule, amended\n"},
            "fix(AA:labor.minimum-wage): amend the rate",
        )
        self.body = ""
        shas["maintenance"] = self.merge(
            7, "maintenance", {f"{FOLDER}/NOTES.md": "# Notes, moved\n"}, "chore: notes"
        )
        shas["left"] = self.merge(
            8,
            "amendment",
            {f"{OTHER_FOLDER}/Encoding.lean": "-- amended\n"},
            "fix(AA:labor.annual-leave): amend",
        )
        shas["interaction"] = self.merge(
            9,
            "interaction",
            {"OWL/World/AA/Interactions.lean": "-- the records\n"},
            "feat(AA): an interaction record",
            READER,
        )
        return shas

    def merge_read(self, number: int, model: str = "Model Two") -> dict[str, str]:
        """Merge the cell, written with Model One, and then its dual-model reading by its
        author with the given model; return the two merge commits by name."""
        cell = self.merge(
            number,
            "cell",
            cell_files(CELL),
            "feat(AA:labor.minimum-wage): the rate\n\nAssisted-by: Example Agent (Model One)\n",
        )
        read = self.merge(
            number + 1,
            "review",
            review_files("1", "dual-model"),
            f"test(AA:labor.minimum-wage): a dual-model reading\n\nAssisted-by: Agent ({model})\n",
        )
        return {"cell": cell, "read": read}

    def start_ledger(self) -> str:
        """Create the ledger branch with no history and no file, and return its commit."""
        start = git(self.root, "commit-tree", EMPTY_TREE, "-m", "ledger: start").strip()
        git(self.root, "branch", ledger.BRANCH, start)
        return start

    def reading(
        self,
        cells: Mapping[str, Mapping[str, Any]] | None = None,
        snapshots: Mapping[SnapshotKey, Mapping[str, object]] | None = None,
        ledger_commit: str | None = None,
        board: Mapping[str, Any] | None = None,
    ) -> Reading:
        """Return what a run reads, with an export of main's newest commit."""
        repository = Repository(self.root)
        head = repository.resolve("HEAD")
        exported = cells or {
            CELL: {"sources": [source(WAGE_ACT)], "trust": {"settles": True}},
            OTHER: {"sources": [source(LEAVE_ACT)], "trust": {"settles": False}},
        }
        found = snapshots or {WAGE_ACT: snapshot("aa-asker"), LEAVE_ACT: snapshot()}
        accounts = {ASKER.login: ASKER}
        return Reading(
            repository,
            Export(head, ledger_commit, board or {}, exported),
            found.get,
            lambda login: accounts.get(str(login)),
        )

    def placed(self) -> list[Placed]:
        """Return the merges on main, in order."""
        repository = Repository(self.root)
        return credit.placed(
            credit.pulls(self.pulls), credit.history(repository, repository.resolve("HEAD"))
        )

    def files(self) -> dict[str, dict[str, Any]]:
        """Return every file of the ledger branch."""
        return ledger.read_branch(self.root) or {}


class TestEachKind(History):
    def test_the_backfill_records_each_kind_once_in_order(self) -> None:
        shas = self.merge_all()
        start = self.start_ledger()
        written = credit.write(self.root, self.placed(), self.reading())
        assert written is not None
        self.assertEqual(written.base, start)
        self.assertEqual([done.pull.number for done in written.result.recorded], [2, 3, 4, 5, 6, 9])
        self.assertEqual(written.result.failed, [])
        self.assertEqual(len(written.result.left), 1)
        self.assertIn("#8: AA:labor.annual-leave is not in the ledger", written.result.left[0])
        log = git(self.root, "log", "--format=%s", "--reverse", f"{start}..{ledger.BRANCH}")
        self.assertEqual(
            log.splitlines(),
            [
                "ledger: #2, the cell of AA:labor.minimum-wage",
                "ledger: #3, the source guide of AA",
                "ledger: #4, the review of AA:labor.minimum-wage",
                "ledger: #5, the review of AA:labor.minimum-wage",
                "ledger: #6, the amendment of AA:labor.minimum-wage",
                "ledger: #9, the interaction record of AA",
            ],
        )
        files = self.files()
        self.assertEqual(
            sorted(files), ["cells/AA/labor.minimum-wage.json", "jurisdictions/AA.json"]
        )
        record = files[ledger.path_for(CELL)]
        first, second = record["revisions"]
        self.assertEqual((first["commit"], first["change"]), (shas["cell"], "new"))
        self.assertEqual((second["commit"], second["change"]), (shas["amendment"], "amendment"))
        self.assertEqual(
            second["correction"],
            "The determined answer changes from 1 January 2026. Reason: section 3 names a "
            "higher rate.",
        )
        self.assertIsNone(first["correction"])
        # The cross-read raised revision 1; the amendment starts revision 2 at L1.
        self.assertEqual((first["level"], second["level"]), ("L2", "L1"))
        self.assertEqual((record["revision"], record["level"]), (2, "L1"))
        self.assertEqual(record["texts_commit"], TEXTS)
        self.assertEqual(record["last_checked"], "2027-01-06T10:00:00Z")
        credited = [
            (entry["role"], entry["account"]["account_id"], entry["revision"], entry["commit"])
            for entry in record["contributors"]
        ]
        self.assertEqual(
            credited,
            [
                ("author", AUTHOR.account_id, 1, shas["cell"]),
                ("second-model", AUTHOR.account_id, 1, shas["dual"]),
                ("reviewer", READER.account_id, 1, shas["cross"]),
                ("fixer", AUTHOR.account_id, 2, shas["amendment"]),
            ],
        )
        author = record["contributors"][0]
        # Two commits name a model once each: the first named counts.
        self.assertEqual((author["agent"], author["model"]), ("Example Agent", "Example Model 1"))
        self.assertEqual(author["date"], "2027-01-02")
        reader = record["contributors"][2]
        self.assertEqual((reader["agent"], reader["model"]), ("Reader Agent", "Reader Model"))
        work = files["jurisdictions/AA.json"]["work"]
        self.assertEqual(
            [(entry["kind"], entry["commit"], entry["account"]["login"]) for entry in work],
            [
                ("source-guide", shas["guide"], AUTHOR.login),
                ("interaction-record", shas["interaction"], READER.login),
            ],
        )
        self.assertEqual((work[0]["agent"], work[0]["model"]), (None, "Example Model 2"))

    def test_sources_come_from_the_export_and_the_mirror(self) -> None:
        shas = self.merge_all()
        self.start_ledger()
        written = credit.write(self.root, self.placed(), self.reading())
        assert written is not None
        record = self.files()[ledger.path_for(CELL)]
        first, second = record["revisions"]
        cited = {
            "jurisdiction": "AA",
            "provision": "wage-act/3",
            "version": "2026-01-01",
            "language": "en",
            "publisher": PUBLISHER,
            "tier": "official",
            "fetched_at": "2026-12-09T09:00:00Z",
            "requested_by": {"account_id": ASKER.account_id, "login": ASKER.login},
        }
        self.assertEqual(second["sources"], [cited])
        self.assertIs(second["settles"], True)
        # The amendment changed the cell before the run, so revision 1's sources were read at
        # the export's commit, and it says so; the amendment's own are its own.
        self.assertEqual(first["sources"], [cited])
        self.assertEqual(first["sources_commit"], self.reading().export.commit)
        self.assertIsNone(second["sources_commit"])
        self.assertEqual(
            written.result.notes,
            [
                f"#2: {CELL}'s revision is recorded with its sources read at "
                f"{self.reading().export.commit[:12]}, since a later merge changed it first"
            ],
        )
        self.assertNotEqual(shas["cell"], first["sources_commit"])

    def test_a_dual_model_reading_with_no_model_gives_no_level(self) -> None:
        self.merge(2, "maintenance", {CODEOWNERS: "* @aa-author\n"}, "chore: the owners")
        self.merge(3, "cell", cell_files(CELL), "feat: the cell")
        self.merge(4, "review", review_files("1", "dual-model"), "test: a dual-model reading")
        self.start_ledger()
        credit.write(self.root, self.placed(), self.reading())
        record = self.files()[ledger.path_for(CELL)]
        self.assertEqual(
            [entry["role"] for entry in record["contributors"]], ["author", "second-model"]
        )
        self.assertIs(record["contributors"][-1]["raises"], False)
        self.assertEqual((record["level"], record["revisions"][0]["level"]), ("L1", "L1"))

    def test_a_maintainers_dual_model_reading_with_another_model_reaches_l2(self) -> None:
        self.merge(2, "maintenance", {CODEOWNERS: OWNERS}, "chore: the owners")
        self.merge_read(3)
        self.start_ledger()
        credit.write(self.root, self.placed(), self.reading())
        record = self.files()[ledger.path_for(CELL)]
        reading = record["contributors"][-1]
        self.assertEqual(
            (reading["role"], reading["model"], reading["raises"]),
            ("second-model", "Model Two", True),
        )
        self.assertEqual((record["level"], record["revisions"][0]["level"]), ("L2", "L2"))

    def test_only_an_account_codeowners_names_before_the_reading_raises_it(self) -> None:
        cases = {
            "not named": ("* @aa-maintainer\n", None),
            "named after": (None, OWNERS),
            "named in a comment": ("# @aa-author\n* @aa-maintainer\n", None),
            "a same model": (OWNERS, None),
        }
        for name, (before, after) in cases.items():
            with self.subTest(name):
                # Each case starts from a main of its own.
                self.tearDown()
                self.setUp()
                if before is not None:
                    self.merge(2, "maintenance", {CODEOWNERS: before}, "chore: the owners")
                model = "Model One" if name == "a same model" else "Model Two"
                self.merge_read(3, model)
                if after is not None:
                    self.merge(9, "maintenance", {CODEOWNERS: after}, "chore: the owners")
                self.start_ledger()
                credit.write(self.root, self.placed(), self.reading())
                record = self.files()[ledger.path_for(CELL)]
                self.assertIs(record["contributors"][-1]["raises"], False)
                self.assertEqual(record["level"], "L1")

    def test_a_reading_recorded_before_the_rule_is_decided_once(self) -> None:
        self.merge(2, "maintenance", {CODEOWNERS: OWNERS}, "chore: the owners")
        shas = self.merge_read(3)
        self.start_ledger()
        credit.write(self.root, self.placed(), self.reading())
        path = ledger.path_for(CELL)
        old = self.files()[path]
        # As a run before the rule recorded it: the reading says nothing, and raises nothing.
        del old["contributors"][-1]["raises"]
        old["revisions"][0]["level"] = old["level"] = "L1"
        before = ledger.commit(self.root, {path: old}, "ledger: as recorded before")
        dry = credit.write(self.root, self.placed(), self.reading(), dry_run=True)
        assert dry is not None
        line = f"{CELL}, revision 1, read in {shas['read'][:12]}: raises it to L2"
        self.assertEqual(dry.readings, [line])
        self.assertEqual((dry.base, dry.tip), (before, before))
        self.assertIn(f"- Dual-model readings to decide: 1\n  - {line}\n", credit.summary(dry))
        written = credit.write(self.root, self.placed(), self.reading())
        assert written is not None
        self.assertEqual(written.readings, [line])
        self.assertEqual(written.result.recorded, [])
        last = git(self.root, "log", "-1", "--format=%s", ledger.BRANCH).strip()
        self.assertEqual(last, credit.DECIDED)
        record = self.files()[path]
        self.assertIs(record["contributors"][-1]["raises"], True)
        self.assertEqual((record["level"], record["revisions"][0]["level"]), ("L2", "L2"))
        again = credit.write(self.root, self.placed(), self.reading())
        assert again is not None
        self.assertEqual((again.readings, again.tip), ([], written.tip))

    def test_a_reading_whose_merge_main_does_not_list_stays_undecided(self) -> None:
        self.merge(2, "maintenance", {CODEOWNERS: OWNERS}, "chore: the owners")
        shas = self.merge_read(3)
        self.start_ledger()
        credit.write(self.root, self.placed(), self.reading())
        path = ledger.path_for(CELL)
        old = self.files()[path]
        del old["contributors"][-1]["raises"]
        old["revisions"][0]["level"] = old["level"] = "L1"
        before = ledger.commit(self.root, {path: old}, "ledger: as recorded before")
        self.pulls = [pull for pull in self.pulls if pull["merge_commit_sha"] != shas["read"]]
        written = credit.write(self.root, self.placed(), self.reading())
        assert written is not None
        self.assertEqual(
            written.readings,
            [
                f"{CELL}, revision 1, read in {shas['read'][:12]}: its merge is not among "
                "main's merges, so undecided"
            ],
        )
        self.assertEqual(written.tip, before)
        self.assertNotIn("raises", self.files()[path]["contributors"][-1])

    def test_a_cross_read_by_the_cells_author_gives_no_level(self) -> None:
        self.merge(2, "cell", cell_files(CELL), "feat: the cell")
        self.merge(3, "review", review_files("1", "cross-read"), "test: own reading")
        self.start_ledger()
        credit.write(self.root, self.placed(), self.reading())
        record = self.files()[ledger.path_for(CELL)]
        self.assertEqual(
            [entry["role"] for entry in record["contributors"]], ["author", "reviewer"]
        )
        self.assertEqual(record["level"], "L1")


class TestReviewFolders(History):
    """The folder under the cell's reviews/ that each review's entry names, by its number."""

    def test_each_review_names_the_folder_its_merge_added(self) -> None:
        self.merge_all()
        self.start_ledger()
        written = credit.write(self.root, self.placed(), self.reading())
        assert written is not None
        record = self.files()[ledger.path_for(CELL)]
        self.assertEqual(
            [(entry["role"], entry.get("review")) for entry in record["contributors"]],
            [("author", None), ("second-model", 1), ("reviewer", 2), ("fixer", None)],
        )
        self.assertEqual(written.reviews, [])

    def test_a_review_whose_folder_is_not_named_by_a_number_is_not_recorded(self) -> None:
        self.merge(2, "cell", cell_files(CELL), "feat: the cell")
        self.merge(3, "review", review_files("012", "cross-read"), "test: a cross-read", READER)
        self.start_ledger()
        written = credit.write(self.root, self.placed(), self.reading())
        assert written is not None
        self.assertEqual([done.pull.number for done in written.result.recorded], [2])
        self.assertEqual(
            written.result.failed, [f"#3: {REVIEWS}/012 is not named by a number above zero"]
        )

    def unnamed(self) -> tuple[str, str]:
        """Merge the cell and a cross-read of it in reviews/4, record both, and take the folder
        off the cross-read's entry, as a run before the key recorded it; return the cross-read's
        merge and the ledger's commit."""
        self.merge(2, "cell", cell_files(CELL), "feat: the cell")
        read = self.merge(3, "review", review_files("4", "cross-read"), "test: a read", READER)
        self.start_ledger()
        credit.write(self.root, self.placed(), self.reading())
        path = ledger.path_for(CELL)
        old = self.files()[path]
        del old["contributors"][-1]["review"]
        before = ledger.commit(self.root, {path: old}, "ledger: as recorded before")
        assert before is not None
        return read, before

    def test_a_review_recorded_without_its_folder_is_given_it_once(self) -> None:
        read, before = self.unnamed()
        dry = credit.write(self.root, self.placed(), self.reading(), dry_run=True)
        assert dry is not None
        line = f"{CELL}, the reviewer entry of {read[:12]}: reviews/4"
        self.assertEqual(dry.reviews, [line])
        self.assertEqual((dry.base, dry.tip), (before, before))
        self.assertIn(f"- Reviews whose folder to name: 1\n  - {line}\n", credit.summary(dry))
        written = credit.write(self.root, self.placed(), self.reading())
        assert written is not None
        self.assertEqual((written.reviews, written.result.recorded), ([line], []))
        log = git(self.root, "log", "--format=%s", f"{before}..{ledger.BRANCH}")
        self.assertEqual(log.splitlines(), [credit.NUMBERED])
        self.assertEqual(self.files()[ledger.path_for(CELL)]["contributors"][-1]["review"], 4)
        again = credit.write(self.root, self.placed(), self.reading())
        assert again is not None
        self.assertEqual((again.reviews, again.tip), ([], written.tip))

    def test_a_review_whose_merge_main_does_not_list_names_none(self) -> None:
        read, before = self.unnamed()
        self.pulls = [pull for pull in self.pulls if pull["merge_commit_sha"] != read]
        written = credit.write(self.root, self.placed(), self.reading())
        assert written is not None
        self.assertEqual(
            written.reviews,
            [
                f"{CELL}, the reviewer entry of {read[:12]}: its merge is not among main's "
                "merges, so it names none"
            ],
        )
        self.assertEqual(written.tip, before)
        self.assertNotIn("review", self.files()[ledger.path_for(CELL)]["contributors"][-1])

    def test_only_a_merge_that_changed_one_folder_named_by_a_number_gives_it(self) -> None:
        self.merge(2, "cell", cell_files(CELL), "feat: the cell")
        two = {**review_files("5", "cross-read"), **review_files("6", "dual-model")}
        merges = {
            "one": self.merge(3, "review", review_files("4", "cross-read"), "test: read", READER),
            "two": self.merge(4, "maintenance", two, "chore: two folders"),
            "padded": self.merge(5, "maintenance", review_files("012", "cross-read"), "chore: 012"),
            "outside": self.merge(6, "maintenance", {f"{FOLDER}/NOTES.md": "# Notes\n\n"}, "chore"),
        }
        repository = Repository(self.root)
        bases = {merge.pull.commit: merge.base for merge in self.placed()}
        found = {
            name: credit.numbered_review({"commit": sha}, FOLDER, bases, repository)
            for name, sha in merges.items()
        }
        self.assertEqual(
            found,
            {
                "one": 4,
                "two": f"the merge changes 2 folders under {REVIEWS}/: 5, 6",
                "padded": f"{REVIEWS}/012 is not named by a number above zero",
                "outside": f"the merge changes no folder under {REVIEWS}/",
            },
        )
        elsewhere = credit.numbered_review(
            {"commit": merges["one"]}, OTHER_FOLDER, bases, repository
        )
        self.assertEqual(elsewhere, f"the merge changes no folder under {OTHER_FOLDER}/reviews/")
        unknown = credit.numbered_review({"commit": "e" * 40}, FOLDER, bases, repository)
        self.assertEqual(unknown, "its merge is not among main's merges")

    def test_a_file_whose_folders_would_break_a_rule_is_left_as_it_is(self) -> None:
        self.unnamed()
        # A maintenance merge touched the cross-read's folder, and a made-up entry names it as
        # another account's review: both would name reviews/4.
        touched = self.merge(
            4, "maintenance", {f"{REVIEWS}/4/NOTES.md": "# Notes, moved\n"}, "chore: notes"
        )
        path = ledger.path_for(CELL)
        credited = (Credit("reviewer", MAINTAINER),)
        made_up = Merge(CELL, None, touched, "2027-01-04T10:00:00Z", TEXTS, credited, settles=True)
        before = ledger.commit(
            self.root, {path: ledger.record(self.files()[path], made_up)}, "ledger: made up"
        )
        written = credit.write(self.root, self.placed(), self.reading())
        assert written is not None
        [line] = written.reviews
        self.assertTrue(
            line.startswith(
                f"{CELL}: the folders its reviews' merges changed would break a rule, so none is "
                "named: "
            ),
            line,
        )
        self.assertIn("2 entries name reviews/4", line)
        self.assertEqual(written.tip, before)
        self.assertEqual(len(ledger.unnumbered_reviews(self.files()[path])), 2)


class TestRunsAgain(History):
    def test_a_second_run_over_the_same_merges_writes_nothing(self) -> None:
        self.merge_all()
        self.start_ledger()
        first = credit.write(self.root, self.placed(), self.reading())
        assert first is not None
        files = self.files()
        second = credit.write(self.root, self.placed(), self.reading())
        assert second is not None
        self.assertEqual(second.base, first.tip)
        self.assertEqual(second.tip, first.tip)
        self.assertEqual(second.result.recorded, [])
        self.assertEqual(second.result.failed, [])
        self.assertEqual(self.files(), files)

    def test_a_later_run_records_only_what_merged_since(self) -> None:
        self.merge(2, "cell", cell_files(CELL), "feat: the cell")
        self.start_ledger()
        credit.write(self.root, self.placed(), self.reading())
        self.merge(3, "review", review_files("1", "cross-read"), "test: a cross-read", READER)
        later = credit.write(self.root, self.placed(), self.reading())
        assert later is not None
        self.assertEqual([done.pull.number for done in later.result.recorded], [3])
        record = self.files()[ledger.path_for(CELL)]
        self.assertEqual(record["level"], "L2")
        # The export read the cell as #2 left it, so its sources were its own.
        self.assertIsNone(record["revisions"][0]["sources_commit"])

    def test_a_dry_run_commits_nothing(self) -> None:
        self.merge_all()
        start = self.start_ledger()
        written = credit.write(self.root, self.placed(), self.reading(), dry_run=True)
        assert written is not None
        self.assertEqual(len(written.result.recorded), 6)
        self.assertEqual((written.base, written.tip), (start, start))
        self.assertEqual(self.files(), {})

    def test_without_the_branch_nothing_is_written(self) -> None:
        self.merge_all()
        self.assertIsNone(credit.write(self.root, self.placed(), self.reading()))
        self.assertEqual(git(self.root, "branch", "--list", ledger.BRANCH), "")

    def test_a_merge_after_the_exported_commit_waits_for_its_own_run(self) -> None:
        self.merge(2, "cell", cell_files(CELL), "feat: the cell")
        reading = self.reading()
        self.merge(3, "review", review_files("1", "cross-read"), "test: a cross-read", READER)
        repository = Repository(self.root)
        merges = credit.placed(
            credit.pulls(self.pulls), credit.history(repository, reading.export.commit)
        )
        self.assertEqual([merge.pull.number for merge in merges], [1, 2])


class TestNotRecorded(History):
    def test_a_merge_that_does_not_fit_its_kind_fails_and_the_cells_next_waits(self) -> None:
        self.merge(2, "cell", cell_files(CELL), "feat: the cell")
        self.merge(
            3,
            "amendment",
            {f"{FOLDER}/Encoding.lean": "-- amended\n", "README.md": "stray\n"},
            "fix: amend, and more",
        )
        self.merge(4, "review", review_files("1", "cross-read"), "test: a cross-read", READER)
        self.merge(5, "source-guide", {"OWL/World/AA/SOURCES.md": "# Sources\n"}, "docs: guide")
        self.start_ledger()
        written = credit.write(self.root, self.placed(), self.reading())
        assert written is not None
        self.assertEqual([done.pull.number for done in written.result.recorded], [2, 5])
        self.assertEqual(len(written.result.failed), 1)
        self.assertIn("#3: its changes do not fit its kind, amendment", written.result.failed[0])
        self.assertEqual(written.result.left, ["#4 waits behind #3"])

    def test_a_cell_no_longer_on_main_records_nothing(self) -> None:
        self.merge(2, "cell", cell_files(CELL), "feat: the cell")
        self.start_ledger()
        cells = {OTHER: {"sources": [], "trust": {"settles": False}}}
        written = credit.write(self.root, self.placed(), self.reading(cells=cells))
        assert written is not None
        self.assertEqual(written.result.recorded, [])
        self.assertIn("is not on main at", written.result.left[0])

    def test_a_snapshot_the_mirror_lacks_fails_the_merge(self) -> None:
        self.merge(2, "cell", cell_files(CELL), "feat: the cell")
        self.start_ledger()
        reading = self.reading(snapshots={LEAVE_ACT: snapshot()})
        written = credit.write(self.root, self.placed(), reading)
        assert written is not None
        self.assertIn(
            "the text mirror holds no snapshot of AA wage-act/3", written.result.failed[0]
        )

    def test_a_requester_github_does_not_know_is_left_out_and_named(self) -> None:
        self.merge(2, "cell", cell_files(CELL), "feat: the cell")
        self.start_ledger()
        reading = self.reading(snapshots={WAGE_ACT: snapshot("gone-account")})
        written = credit.write(self.root, self.placed(), reading)
        assert written is not None
        record = self.files()[ledger.path_for(CELL)]
        self.assertIsNone(record["revisions"][0]["sources"][0]["requested_by"])
        self.assertIn("GitHub has no account gone-account", written.result.notes[0])

    def test_the_exports_requester_is_taken_without_a_lookup(self) -> None:
        self.merge(2, "cell", cell_files(CELL), "feat: the cell")
        self.start_ledger()
        given = {"account_id": 9000000009, "login": "renamed-asker"}
        cells = {
            CELL: {"sources": [source(WAGE_ACT, requested_by=given)], "trust": {"settles": True}}
        }
        reading = self.reading(cells=cells, snapshots={WAGE_ACT: snapshot("old-login")})

        def refuse(login: str) -> Account | None:
            raise AssertionError(f"looked up {login}")

        reading = Reading(reading.repository, reading.export, reading.snapshots, refuse)
        credit.write(self.root, self.placed(), reading)
        record = self.files()[ledger.path_for(CELL)]
        self.assertEqual(record["revisions"][0]["sources"][0]["requested_by"], given)

    def test_the_mirrors_requester_takes_precedence_even_if_the_login_changed_hands(self) -> None:
        entry = {**snapshot("old-login"), "requested_by_id": ASKER.account_id}
        reading = self.reading(snapshots={WAGE_ACT: entry})

        def refuse(login: str) -> Account | None:
            raise AssertionError(f"looked up {login}")

        reading = Reading(reading.repository, reading.export, reading.snapshots, refuse)
        different = {"account_id": 9000000009, "login": "old-login"}
        for exported in (source(WAGE_ACT), source(WAGE_ACT, requested_by=different)):
            with self.subTest(source=exported):
                cited = credit.cited(exported, reading, [])
                self.assertEqual(cited.requested_by, Account(ASKER.account_id, "old-login"))

    def test_an_invalid_id_cannot_fall_back_to_the_login(self) -> None:
        for bad in (None, True, 0, -1, "1"):
            entry = {**snapshot("aa-asker"), "requested_by_id": bad}
            reading = self.reading(snapshots={WAGE_ACT: entry})
            with self.subTest(bad=bad), self.assertRaisesRegex(CreditError, "requester"):
                credit.cited(source(WAGE_ACT), reading, [])

    def test_a_project_import_has_no_requester(self) -> None:
        reading = self.reading(snapshots={WAGE_ACT: snapshot()})
        exported = source(WAGE_ACT, requested_by=ASKER.record())
        notes: list[str] = []
        self.assertIsNone(credit.cited(exported, reading, notes).requested_by)
        self.assertEqual(notes, [])

    def test_a_new_cell_already_in_the_ledger_fails(self) -> None:
        self.merge(2, "cell", cell_files(CELL), "feat: the cell")
        self.start_ledger()
        credit.write(self.root, self.placed(), self.reading())
        self.merge(3, "maintenance", dict.fromkeys(cell_files(CELL)), "revert: the cell")
        self.merge(4, "cell", cell_files(CELL), "feat: the cell again")
        written = credit.write(self.root, self.placed(), self.reading())
        assert written is not None
        self.assertEqual(written.result.recorded, [])
        self.assertIn("#4:", written.result.failed[0])
        self.assertIn("already in the ledger", written.result.failed[0])


class TestFirsts(History):
    def board(self, since: str) -> dict[str, Any]:
        """Return a board that shows the cell done since a day."""
        return {
            "topics": [{"topic": "labor.minimum-wage", "launch": False}],
            "jurisdictions": [
                {
                    "jurisdiction": "AA",
                    "kind": "iso-3166-1",
                    "invented": False,
                    "cells": [
                        {
                            "cell": CELL,
                            "topic": "labor.minimum-wage",
                            "in_total": False,
                            "done": True,
                            "since": since,
                        }
                    ],
                }
            ],
        }

    def test_firsts_are_recorded_from_a_board_built_from_the_ledger_as_found(self) -> None:
        self.merge(2, "cell", cell_files(CELL), "feat: the cell")
        self.merge(3, "review", review_files("1", "cross-read"), "test: a cross-read", READER)
        self.start_ledger()
        first = credit.write(self.root, self.placed(), self.reading())
        assert first is not None
        self.assertIn("firsts wait for the next run", first.firsts)
        board = self.board("2027-01-03")
        later = credit.write(
            self.root, self.placed(), self.reading(ledger_commit=first.tip, board=board)
        )
        assert later is not None
        self.assertEqual(later.firsts, f"ledger: firsts: first-done {CELL}")
        record = self.files()[ledger.path_for(CELL)]
        self.assertEqual(
            record["firsts"], [{"first": "first-done", "revision": 1, "date": "2027-01-03"}]
        )
        again = credit.write(
            self.root, self.placed(), self.reading(ledger_commit=later.tip, board=board)
        )
        assert again is not None
        self.assertEqual(again.tip, later.tip)


class TestReading(unittest.TestCase):
    def test_merged_pull_requests_are_read_with_their_kind(self) -> None:
        sha = "b" * 40
        items = [
            listed(2, sha, "cell"),
            listed(3, "c" * 40, None),
            {**listed(4, "d" * 40, "cell"), "merged_at": None, "merge_commit_sha": None},
            {
                **listed(5, "e" * 40, "cell"),
                "labels": [{"name": "kind: cell"}, {"name": "kind: review"}],
            },
            listed(6, "f" * 40, "source-guide"),
        ]
        found = credit.pulls(items)
        self.assertEqual(
            [(pull.number, pull.kind) for pull in found],
            [(2, "cell"), (3, None), (5, None), (6, "source-guide")],
        )
        self.assertEqual(found[0], Pull(2, sha, "2027-01-02T10:00:00Z", AUTHOR, "cell", ""))
        for broken in (
            {**listed(7, "short", "cell")},
            {**listed(8, sha, "cell"), "user": None},
            {**listed(9, sha, "cell"), "merged_at": "yesterday"},
        ):
            with self.subTest(broken["number"]), self.assertRaises(CreditError):
                credit.pulls([broken])

    def test_merges_are_placed_in_mains_order_after_the_one_before(self) -> None:
        history = ["1" * 40, "2" * 40, "3" * 40, "4" * 40]
        pulls = credit.pulls(
            [listed(9, "4" * 40, "cell"), listed(8, "2" * 40, "cell"), listed(7, "5" * 40, "cell")]
        )
        found = credit.placed(pulls, history)
        self.assertEqual(
            [(merge.pull.number, merge.base) for merge in found],
            [(8, EMPTY_TREE), (9, "2" * 40)],
        )

    def test_the_agent_and_the_model_are_read_from_the_lines_that_name_them(self) -> None:
        def made(*messages: str) -> list[Commit]:
            return [Commit("a" * 40, (), "A", "a@example.org", message) for message in messages]

        cases = {
            "none": (made("feat: x\n"), (None, None)),
            "both": (
                made("x\n\nAssisted-by: Claude Code (Claude Opus 5.5)\n"),
                ("Claude Code", "Claude Opus 5.5"),
            ),
            "model": (
                made("x\n\nCo-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>\n"),
                (None, "Claude Fable 5.2"),
            ),
            "most": (
                made(
                    "x\n\nCo-Authored-By: Model A <a@example.org>\n",
                    "y\n\nCo-Authored-By: Model B <b@example.org>\n",
                    "z\n\nCo-Authored-By: Model B <b@example.org>\n",
                ),
                (None, "Model B"),
            ),
        }
        for name, (commits, expected) in cases.items():
            with self.subTest(name):
                self.assertEqual(credit.stated(commits), expected)

    def test_a_correction_is_the_text_under_its_heading(self) -> None:
        self.assertEqual(
            credit.correction(AMENDED),
            "The determined answer changes from 1 January 2026. Reason: section 3 names a "
            "higher rate.",
        )
        for body in (
            "# Amendment\n\n## Correction\n\nNone. No answer changes, on any day.\n",
            "# Amendment\n\n## Correction\n\n<!-- give its reason -->\n\n## Model\n",
            "# Amendment\n",
            "",
        ):
            with self.subTest(body):
                self.assertIsNone(credit.correction(body))

    def test_the_export_is_read_once_each_file_passes_its_contract(self) -> None:
        examples = Path(__file__).resolve().parents[2] / "schemas" / "examples"
        board = json.loads((examples / "board.json").read_text(encoding="utf-8"))
        cell = json.loads((examples / "cell.json").read_text(encoding="utf-8"))
        board.pop("fixture")
        cell.pop("fixture")
        with tempfile.TemporaryDirectory() as temporary:
            folder = Path(temporary)
            (folder / "board.json").write_text(json.dumps(board), encoding="utf-8")
            place, topic = str(cell["cell"]).split(":")
            path = folder / "cells" / place / f"{topic}.json"
            path.parent.mkdir(parents=True)
            path.write_text(json.dumps(cell), encoding="utf-8")
            export = credit.read_export(folder)
            self.assertEqual(export.commit, board["built_from"]["commit"])
            self.assertEqual(list(export.cells), [cell["cell"]])
            path.write_text(json.dumps({**cell, "schema": "cell/2"}), encoding="utf-8")
            with self.assertRaisesRegex(CreditError, "break their contracts"):
                credit.read_export(folder)
        with tempfile.TemporaryDirectory() as temporary, self.assertRaises(CreditError):
            credit.read_export(Path(temporary))


if __name__ == "__main__":
    unittest.main()
