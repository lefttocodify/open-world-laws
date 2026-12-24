"""Tests for a move of the text mirror's pin: its pins, main's history, and that the mirror grew.

The growth tests read copies of the mirror fixtures from folders, changed as a commit
of the mirror would or as none may. The history tests and the checks read a git
repository of such copies, with a main branch and a fork, fetched into a cache as the
jobs fetch the mirror. Every change made here is to an invented Zedland text.
"""

from __future__ import annotations

import contextlib
import copy
import hashlib
import io
import json
import os
import shutil
import subprocess
import sys
import tempfile
import unittest
from collections.abc import Callable, Mapping
from pathlib import Path
from typing import Any, ClassVar
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import checks, cli, environment, mirror, pin, pinmove, verdict
from owllib.checks.base import FAILED, PASSED, Context, Outcome
from owllib.gitdata import Repository, Tree
from owllib.mirror import FolderSource, Mirror, MirrorError
from owllib.tests import owl_cells, owl_testing, owl_texts
from owllib.verdict import Request

ROOT = owl_testing.TOOLS.parent
WAGE = owl_texts.WAGE
LATER_WAGE = "ZZ/wage-act/3@2027-01-01.en.md"
SECTION_7 = owl_texts.SECTION_7
BEFORE_MARKER = owl_testing.BEFORE_MARKER
MARKER = owl_testing.MARKER
# The files of entries that list WAGE and SECTION_7.
WAGE_FILE = "manifest/ZZ/snapshots/9e.jsonl"
SECTION_7_FILE = "manifest/ZZ/snapshots/d0.jsonl"
DAY = owl_texts.TAKEN_DOWN_ON
OTHER_REPO = "someone/open-world-texts"
REVIEW = f"{owl_cells.FOLDER}/reviews/41/review.toml"
RECORD = (owl_testing.TOOLS / "schemas" / "examples" / "review.toml").read_text(encoding="utf-8")
NOT_TAKEN_DOWN = (
    "takedowns.json records its takedown, but the new pin does not hold the old file with its "
    "text cut out, its front matter kept byte for byte, and an entry that changes in its hash "
    "and in the day the list gives alone"
)
UNSET = (
    "texts-pin.toml names no mirror commit before the change or after it: a move goes from one "
    "commit to another"
)
UNSET_PIN = pin.Pin(owl_texts.REPO, pin.UNPINNED_COMMIT, "0" * 64, owl_texts.PINNED_AT)
# A cell that main gained after the change left it: the lint's report holds it, and
# the head does not.
MERGED = "OWL/World/ZZ/Cells/LaborMerged"
Spoil = Callable[[Path], None]
"""A change to a copy of the mirror that no commit of the mirror may make."""


def write_snapshot(root: Path, path: str, front: bytes, text: bytes, **fields: object) -> None:
    """Write a snapshot file, with its entry's hashes and the fields given."""
    (root / path).write_bytes(front + text)
    owl_texts.edit_entry(
        root,
        path,
        file_sha256=owl_texts.sha256(front + text),
        text_sha256=owl_texts.sha256(text),
        **fields,
    )


def fill_marker(root: Path) -> None:
    """Put a wording in the place of a marker, as a manual import of the mirror may."""
    text = b"6. Fees\n\nThe archives office may charge a fee of 11 crowns.\n"
    front = (root / MARKER).read_bytes().replace(b"not-held", b"in-force")
    front = front.replace(owl_texts.sha256(b"").encode(), owl_texts.sha256(text).encode())
    write_snapshot(root, MARKER, front, text, status="in-force")


def of_another_repository(pinned: pin.Pin) -> pin.Pin:
    """Return the pin of the same commit, in another repository."""
    return pin.Pin(OTHER_REPO, pinned.commit, pinned.manifest_sha256, pinned.pinned_at)


class Pins(unittest.TestCase):
    """The two texts-pin.toml files of a change, read as data from git's trees."""

    old = owl_texts.pin_text(owl_texts.pin_of("1" * 40, "a" * 64))
    new = owl_texts.pin_text(owl_texts.pin_of("2" * 40, "b" * 64))

    def setUp(self) -> None:
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.root = owl_testing.init(Path(folder.name) / "laws")

    def tree(self, pinned: str | bytes | None) -> Tree:
        """Commit texts-pin.toml with these bytes, or none, and return the commit's tree."""
        files: dict[str, str | bytes | None] = {"README.md": f"{pinned!r}\n"}
        if pinned is not None or (self.root / "texts-pin.toml").exists():
            files["texts-pin.toml"] = pinned
        return Repository(self.root).tree(owl_testing.commit(self.root, files, "a change"))

    def test_a_change_of_the_file_moves_the_pin(self) -> None:
        move = pinmove.read_move(self.tree(self.old), self.tree(self.new))
        self.assertEqual(move, pinmove.Move(pin.parse(self.old), pin.parse(self.new)))
        assert move is not None
        self.assertEqual(move.shown, f"from {'1' * 12} to {'2' * 12} of {owl_texts.REPO}")

    def test_the_same_file_or_none_moves_nothing(self) -> None:
        self.assertIsNone(pinmove.read_move(self.tree(None), self.tree(None)))
        self.assertIsNone(pinmove.read_move(self.tree(self.old), self.tree(self.old)))

    def test_a_file_that_is_added_removed_or_cannot_be_read(self) -> None:
        for before, after, said in (
            (
                None,
                self.new,
                "the change starts from a commit with no texts-pin.toml, so there is no old pin "
                "to check the new one against",
            ),
            (self.old, None, "the change removes texts-pin.toml"),
            (b"\xff", self.new, "texts-pin.toml is not UTF-8"),
            (self.old, b"\xff", "texts-pin.toml is not UTF-8"),
            (self.old, self.new.replace("2" * 40, "main"), "is not well formed"),
        ):
            with self.subTest(said=said, before=before):
                base = self.tree(before)
                with self.assertRaisesRegex(pin.PinError, said):
                    pinmove.read_move(base, self.tree(after))


class Growth(unittest.TestCase):
    """Copies of a fixture, read from folders: the mirror at the old pin and at the new one."""

    def setUp(self) -> None:
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.folder = Path(folder.name)

    def copy(self, name: str, source: Path = owl_testing.FIXTURE) -> Path:
        return owl_testing.copy_fixture(self.folder / name, source)

    def grown(self, old: Path, new: Path) -> list[str]:
        """Seal both copies, and say how the new one fails to hold what the old one held."""
        before = Mirror(FolderSource(old), owl_texts.seal(old))
        after = Mirror(FolderSource(new), owl_texts.seal(new))
        return pinmove.growth_problems(before, after)

    def changed(
        self, change: Callable[[Path], object], source: Path = owl_testing.FIXTURE
    ) -> list[str]:
        """Change a copy of a fixture, and say how it fails to hold what the fixture held."""
        name = getattr(change, "__name__", "change")
        new = self.copy(f"new-{name}", source)
        change(new)
        return self.grown(self.copy(f"old-{name}", source), new)

    def test_the_mirror_grown_by_snapshots_and_entries_passes(self) -> None:
        self.assertEqual(self.grown(self.copy("old"), self.copy("new", owl_testing.MARKERS)), [])

    def test_a_snapshot_missing_at_the_new_pin(self) -> None:
        def missing(root: Path) -> None:
            owl_texts.remove_snapshot(root, SECTION_7)

        self.assertEqual(
            self.changed(missing),
            [f"{SECTION_7}: the old pin lists it in {SECTION_7_FILE}, and the new one does not"],
        )

    def test_a_snapshot_changed_with_no_takedown_recorded(self) -> None:
        def changed(root: Path) -> None:
            owl_texts.change_text(root, WAGE, b"12.50", b"13.50")

        self.assertEqual(
            self.changed(changed),
            [
                f"{WAGE}: the new pin changes 'file_sha256' and 'text_sha256', and no takedown "
                "allows that"
            ],
        )

    def test_a_field_of_an_entry_changed(self) -> None:
        for field, value in (
            ("licence_class", "restricted"),
            ("url", "https://laws.zz.example/acts/2025/7/other"),
            ("title", "Wages"),
        ):
            with self.subTest(field=field):
                new = self.copy(f"new-{field}")
                owl_texts.edit_entry(new, WAGE, **{field: value})
                self.assertEqual(
                    self.grown(self.copy(f"old-{field}"), new),
                    [f"{WAGE}: the new pin changes '{field}', and no takedown allows that"],
                )

    def test_an_optional_field_given_or_left_out(self) -> None:
        def given(root: Path) -> None:
            owl_texts.edit_entry(root, WAGE, first_published=True)

        def left_out(root: Path) -> None:
            owl_texts.without_fields(root, owl_testing.KEEPERS, "first_published")

        for path, change in ((WAGE, given), (owl_testing.KEEPERS, left_out)):
            with self.subTest(path=path):
                self.assertEqual(
                    self.changed(change, owl_testing.MARKERS),
                    [f"{path}: the new pin changes 'first_published', and no takedown allows that"],
                )

    def test_an_entry_listed_more_times_than_before(self) -> None:
        def twice(root: Path) -> None:
            values = owl_texts.read_lines(root / WAGE_FILE)
            entry = next(value for value in values if value["path"] == WAGE)
            owl_texts.write_lines(root / WAGE_FILE, [{**entry, "title": "Wages"}, *values])

        self.assertEqual(
            self.changed(twice),
            [f"{WAGE}: the old pin lists it once in {WAGE_FILE}, the new one 2 times"],
        )

    def test_an_entry_where_no_reader_looks_for_it(self) -> None:
        harbour, zedland = "manifest/ZZ--harbour.json", "manifest/ZZ.json"
        moved_file = "manifest/ZZ--harbour/snapshots/0d.jsonl"

        def another_file(root: Path) -> None:
            owl_texts.move_entry(root, WAGE, SECTION_7_FILE)

        def another_part(root: Path) -> None:
            parts = {name: json.loads((root / name).read_text()) for name in (harbour, zedland)}
            snapshot_files = parts[harbour]["snapshot_files"]
            listed = next(item for item in snapshot_files if item["path"] == moved_file)
            snapshot_files.remove(listed)
            parts[zedland]["snapshot_files"].append(listed)
            for name, part in parts.items():
                (root / name).write_text(json.dumps(part, indent=2) + "\n", encoding="utf-8")

        [moved] = owl_texts.read_lines(owl_testing.FIXTURE / moved_file)
        for change, path, file in (
            (another_file, WAGE, WAGE_FILE),
            (another_part, moved["path"], moved_file),
        ):
            with self.subTest(change=change.__name__):
                self.assertEqual(
                    self.changed(change),
                    [f"{path}: the old pin lists it in {file}, and the new one does not"],
                )

    def test_a_wording_in_the_place_of_a_marker_passes(self) -> None:
        def filled(root: Path) -> None:
            fill_marker(root)

        self.assertEqual(self.changed(filled, owl_testing.MARKERS), [])

    def test_any_other_change_of_a_marker_or_a_wording_fails(self) -> None:
        def wording_to_wording(root: Path) -> None:
            owl_texts.change_text(root, BEFORE_MARKER, b"10 crowns", b"11 crowns")

        def wording_to_marker(root: Path) -> None:
            data = (root / BEFORE_MARKER).read_bytes()
            text = mirror.split(data).text
            front = data[: len(data) - len(text)].replace(b"in-force", b"not-held")
            front = front.replace(b'title: "Fees"', b"title:")
            front = front.replace(owl_texts.sha256(text).encode(), owl_texts.sha256(b"").encode())
            write_snapshot(root, BEFORE_MARKER, front, b"", status="not-held", title=None)

        def marker_to_marker(root: Path) -> None:
            url = "https://laws.zz.example/acts/2025/4/en"
            front = (root / MARKER).read_bytes()
            front = front.replace(b"https://laws.zz.example/acts/2025/3/en", url.encode())
            write_snapshot(root, MARKER, front, b"", gazette=url)

        for change, path, fields in (
            (wording_to_wording, BEFORE_MARKER, "'file_sha256' and 'text_sha256'"),
            (
                wording_to_marker,
                BEFORE_MARKER,
                "'file_sha256', 'status', 'text_sha256' and 'title'",
            ),
            (marker_to_marker, MARKER, "'file_sha256' and 'gazette'"),
        ):
            with self.subTest(change=change.__name__):
                self.assertEqual(
                    self.changed(change, owl_testing.MARKERS),
                    [f"{path}: the new pin changes {fields}, and no takedown allows that"],
                )

    def test_a_marker_that_is_gone_or_moves_fails(self) -> None:
        def removed(root: Path) -> None:
            owl_texts.remove_snapshot(root, MARKER)

        def moved_to(version: str, language: str) -> Callable[[Path], None]:
            def moved(root: Path) -> None:
                fill_marker(root)
                data = (root / MARKER).read_bytes()
                data = data.replace(b"version: 2025-07-01", f"version: {version}".encode())
                data = data.replace(b"language: en", f"language: {language}".encode())
                path = f"ZZ/archives-act/6@{version}.{language}.md"
                (root / MARKER).unlink()
                (root / path).write_bytes(data)
                file = root / "manifest/ZZ/snapshots/d4.jsonl"
                values = owl_texts.read_lines(file)
                [entry] = [value for value in values if value["path"] == MARKER]
                entry.update(path=path, version=version, language=language)
                entry["file_sha256"] = owl_texts.sha256(data)
                owl_texts.write_lines(file, values)

            return moved

        file = "manifest/ZZ/snapshots/d4.jsonl"
        for name, change in (
            ("removed", removed),
            ("another version", moved_to("2025-08-01", "en")),
            ("another language", moved_to("2025-07-01", "fr")),
        ):
            with self.subTest(name=name):
                new = self.copy(f"new {name}", owl_testing.MARKERS)
                change(new)
                self.assertEqual(
                    self.grown(self.copy(f"old {name}", owl_testing.MARKERS), new),
                    [f"{MARKER}: the old pin lists it in {file}, and the new one does not"],
                )

    def test_a_marker_filled_by_an_entry_or_a_file_that_does_not_fit_fails(self) -> None:
        def another_day(root: Path) -> None:
            fill_marker(root)
            owl_texts.edit_entry(root, MARKER, version="2025-08-01")

        def another_language(root: Path) -> None:
            fill_marker(root)
            owl_texts.edit_entry(root, MARKER, language="fr")

        def another_provision(root: Path) -> None:
            fill_marker(root)
            owl_texts.edit_entry(root, MARKER, provision="archives-act/7")

        def another_file(root: Path) -> None:
            fill_marker(root)
            (root / MARKER).write_bytes((root / MARKER).read_bytes() + b"More words.\n")

        def no_file(root: Path) -> None:
            fill_marker(root)
            (root / MARKER).unlink()

        def no_text(root: Path) -> None:
            front = (root / MARKER).read_bytes().replace(b"not-held", b"in-force")
            write_snapshot(root, MARKER, front, b"", status="in-force")

        def listed_twice(root: Path) -> None:
            fill_marker(root)
            file = root / "manifest/ZZ/snapshots/d4.jsonl"
            values = owl_texts.read_lines(file)
            again = [value for value in values if value["path"] == MARKER]
            owl_texts.write_lines(file, [*values, *again])

        for change in (
            another_day,
            another_language,
            another_provision,
            another_file,
            no_file,
            no_text,
            listed_twice,
        ):
            with self.subTest(change=change.__name__):
                [problem] = self.changed(change, owl_testing.MARKERS)
                self.assertTrue(problem.startswith(f"{MARKER}: "), problem)

    def test_a_takedown_that_the_list_records_passes(self) -> None:
        def taken_down(root: Path) -> None:
            owl_texts.take_down(root, WAGE, DAY)

        self.assertEqual(self.changed(taken_down), [])

    def test_a_text_cut_out_with_no_record(self) -> None:
        def cut(root: Path) -> None:
            owl_texts.take_down(root, WAGE, DAY)
            (root / mirror.TAKEDOWNS).unlink()

        self.assertEqual(
            self.changed(cut),
            [
                f"{WAGE}: the new pin changes 'file_sha256' and 'taken_down', and no takedown "
                "allows that"
            ],
        )

    def test_a_takedown_recorded_and_not_carried_out_as_the_contract_says(self) -> None:
        def recorded_alone(root: Path) -> None:
            owl_texts.record_takedown(root, WAGE, DAY)

        def text_kept(root: Path) -> None:
            owl_texts.record_takedown(root, WAGE, DAY)
            owl_texts.edit_entry(root, WAGE, taken_down=DAY)

        def another_day(root: Path) -> None:
            owl_texts.take_down(root, WAGE, DAY)
            owl_texts.edit_entry(root, WAGE, taken_down="2026-12-13")

        def another_field(root: Path) -> None:
            owl_texts.take_down(root, WAGE, DAY)
            owl_texts.edit_entry(root, WAGE, url="https://laws.zz.example/acts/2025/7/other")

        def front_matter_changed(root: Path) -> None:
            owl_texts.take_down(root, WAGE, DAY)
            changed_front_matter(root, WAGE)

        def front_matter_reordered(root: Path) -> None:
            owl_texts.take_down(root, WAGE, DAY)
            lines = (root / WAGE).read_bytes().split(b"\n")
            first, second = (
                next(number for number, line in enumerate(lines) if line.startswith(key))
                for key in (b"title: ", b"publisher: ")
            )
            lines[first], lines[second] = lines[second], lines[first]
            data = b"\n".join(lines)
            (root / WAGE).write_bytes(data)
            owl_texts.edit_entry(root, WAGE, file_sha256=owl_texts.sha256(data))

        def listed_twice(root: Path) -> None:
            owl_texts.take_down(root, WAGE, DAY)
            values = owl_texts.read_lines(root / WAGE_FILE)
            again = [value for value in values if value["path"] == WAGE]
            owl_texts.write_lines(root / WAGE_FILE, [*values, *again])

        def entry_not_matching(root: Path) -> None:
            owl_texts.take_down(root, WAGE, DAY)
            owl_texts.edit_entry(root, WAGE, file_sha256="0" * 64)

        def file_missing(root: Path) -> None:
            owl_texts.take_down(root, WAGE, DAY)
            (root / WAGE).unlink()

        for change in (
            recorded_alone,
            text_kept,
            another_day,
            another_field,
            front_matter_changed,
            front_matter_reordered,
            listed_twice,
            entry_not_matching,
            file_missing,
        ):
            with self.subTest(change=change.__name__):
                self.assertEqual(self.changed(change), [f"{WAGE}: {NOT_TAKEN_DOWN}"])

    def test_a_takedown_of_what_the_old_pin_did_not_hold_as_a_text(self) -> None:
        def again(root: Path) -> None:
            owl_texts.record_takedown(root, owl_testing.TAKEN_DOWN, DAY)
            owl_texts.edit_entry(root, owl_testing.TAKEN_DOWN, taken_down=DAY)

        self.assertEqual(self.changed(again), [f"{owl_testing.TAKEN_DOWN}: {NOT_TAKEN_DOWN}"])

        def file_missing(root: Path) -> None:
            (root / WAGE).unlink()

        def file_not_matching(root: Path) -> None:
            (root / WAGE).write_bytes((root / WAGE).read_bytes() + b"More words.\n")

        def where_no_reader_looks(root: Path) -> None:
            owl_texts.move_entry(root, WAGE, SECTION_7_FILE)

        def where_the_reader_looks_too(root: Path) -> None:
            values = owl_texts.read_lines(root / SECTION_7_FILE)
            again = [value for value in values if value["path"] == WAGE]
            owl_texts.write_lines(
                root / WAGE_FILE, [*owl_texts.read_lines(root / WAGE_FILE), *again]
            )

        cases: dict[str, tuple[list[Spoil], list[Spoil], list[Spoil]]] = {
            "the old file missing": ([file_missing], [], []),
            "the old file not matching its entry": ([file_not_matching], [], []),
            "listed where no reader looks": ([where_no_reader_looks], [where_no_reader_looks], []),
            "found by the new pin's reader alone": (
                [where_no_reader_looks],
                [where_no_reader_looks],
                [where_the_reader_looks_too],
            ),
        }
        for name, (to_old, to_new, after_takedown) in cases.items():
            with self.subTest(name=name):
                old, new = self.copy(f"old-{name}"), self.copy(f"new-{name}")
                for spoil in to_old:
                    spoil(old)
                for spoil in to_new:
                    spoil(new)
                owl_texts.take_down(new, WAGE, DAY)
                for spoil in after_takedown:
                    spoil(new)
                self.assertEqual(self.grown(old, new), [f"{WAGE}: {NOT_TAKEN_DOWN}"])

    def test_the_list_of_takedowns_only_grows(self) -> None:
        old, new = self.copy("old"), self.copy("new")
        said = [
            "takedowns.json changes or removes a takedown that the old pin records: takedowns "
            "are only added, at the end"
        ]
        owl_texts.record_takedown(old, owl_testing.TAKEN_DOWN, owl_testing.TAKEN_DOWN_ON)
        self.assertEqual(self.grown(old, new), said)
        owl_texts.record_takedown(new, owl_testing.TAKEN_DOWN, owl_testing.TAKEN_DOWN_ON)
        self.assertEqual(self.grown(old, new), [])
        listed = new / mirror.TAKEDOWNS
        listed.write_text(
            listed.read_text(encoding="utf-8").replace("An invented example.", "Another reason."),
            encoding="utf-8",
        )
        self.assertEqual(self.grown(old, new), said)

    def test_an_entry_of_each_other_kind_removed_or_changed(self) -> None:
        def label(kind: str, value: dict[str, Any]) -> str:
            fields, name = pinmove.KINDS[kind]
            return name.format("ZZ", *(value[field] for field in fields))

        def other_remark(value: dict[str, Any]) -> dict[str, Any]:
            first, *rest = value["left_out"]
            return {**value, "left_out": [{**first, "remark": "Another remark."}, *rest]}

        def other_title(value: dict[str, Any]) -> dict[str, Any]:
            return {**value, "title": "Another title"}

        def other_url(value: dict[str, Any]) -> dict[str, Any]:
            return {**value, "url": "https://laws.zz.example/acts/2025/7/other"}

        for kind, field, change in (
            ("norms", "title", other_title),
            ("captures", "url", other_url),
            ("cuts", "left_out", other_remark),
        ):
            for how in ("removed", "changed"):
                with self.subTest(kind=kind, how=how):
                    new = self.copy(f"new-{kind}-{how}", owl_testing.MARKERS)
                    file = owl_texts.entries_of(new, kind)[0]
                    first, *rest = owl_texts.read_lines(file)
                    if how == "changed":
                        owl_texts.write_lines(file, [change(first), *rest])
                        said = f"the new pin changes '{field}', and no takedown allows that"
                    else:
                        owl_texts.write_lines(file, rest)
                        if not rest:
                            file.unlink()
                        listed = file.relative_to(new).as_posix()
                        said = f"the old pin lists it in {listed}, and the new one does not"
                    old = self.copy(f"old-{kind}-{how}", owl_testing.MARKERS)
                    self.assertEqual(self.grown(old, new), [f"{label(kind, first)}: {said}"])

    def test_an_entry_the_reader_cannot_read_at_the_new_pin(self) -> None:
        for kind in ("snapshots", "norms", "captures", "cuts"):
            with self.subTest(kind=kind):
                new = self.copy(f"new-{kind}", owl_testing.MARKERS)
                file = owl_texts.entries_of(new, kind)[0]
                first, *rest = owl_texts.read_lines(file)
                owl_texts.write_lines(file, [{**first, "jurisdiction": 7}, *rest])
                old = self.copy(f"old-{kind}", owl_testing.MARKERS)
                with self.assertRaisesRegex(
                    MirrorError, "'jurisdiction' does not have the type its contract gives"
                ):
                    self.grown(old, new)

    def test_a_long_list_of_problems_is_cut_short(self) -> None:
        shown = pinmove.SHOWN
        problems = [f"problem {number}" for number in range(shown + 3)]
        self.assertEqual(pinmove.capped(problems), [*problems[:shown], "and 3 more entries"])
        self.assertEqual(
            pinmove.capped(problems[: shown + 1]), [*problems[:shown], "and 1 more entry"]
        )
        self.assertEqual(pinmove.capped(problems[:shown]), problems[:shown])

        def two_missing(root: Path) -> None:
            for path in (WAGE, SECTION_7):
                owl_texts.remove_snapshot(root, path)

        with mock.patch.object(pinmove, "SHOWN", 1):
            found = self.changed(two_missing)
        self.assertEqual(len(found), 2)
        self.assertEqual(found[1], "and 1 more entry")


def changed_front_matter(root: Path, path: str) -> None:
    """Change a field of a snapshot's front matter and its entry together."""
    target = root / path
    data = target.read_bytes().replace(b'title: "Minimum wage"', b'title: "Wages"')
    target.write_bytes(data)
    owl_texts.edit_entry(root, path, title="Wages", file_sha256=owl_texts.sha256(data))


def merged(data: dict[str, Any]) -> dict[str, Any]:
    """Return the report's cell as a copy of it that merged on main at MERGED describes it."""
    cell = copy.deepcopy(owl_cells.cell_of(data))
    cell["folder"] = MERGED
    for citation in cell["citations"]:
        citation["at"] = {**citation["at"], "file": f"{MERGED}/Encoding.lean"}
    return cell


def without_words(value: dict[str, Any]) -> dict[str, Any]:
    """Return a note entry whose notes give no words."""
    return {**value, "notes": [{**note, "text": None} for note in value["notes"]]}


class Notes(unittest.TestCase):
    """The fixture with notes, which keeps the words of the notes on wage-act/3."""

    def setUp(self) -> None:
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.folder = Path(folder.name)

    def copy(self, name: str) -> Path:
        root = owl_testing.copy_fixture(self.folder / name, owl_testing.NOTES)
        (root / WAGE).parent.mkdir(parents=True, exist_ok=True)
        (root / WAGE).write_bytes((owl_testing.MARKERS / WAGE).read_bytes())
        return root

    def grown(self, old: Path, new: Path) -> list[str]:
        before = Mirror(FolderSource(old), owl_texts.seal(old))
        after = Mirror(FolderSource(new), owl_texts.seal(new))
        return pinmove.growth_problems(before, after)

    def rewrite(self, root: Path, change: Callable[[dict[str, Any]], dict[str, Any]]) -> None:
        """Change every note entry of a copy."""
        files = owl_texts.entries_of(root, "notes")
        self.assertTrue(files)
        for file in files:
            owl_texts.write_lines(file, [change(value) for value in owl_texts.read_lines(file)])

    def test_a_takedown_takes_the_words_of_the_notes_of_its_provision(self) -> None:
        new = self.copy("new")
        owl_texts.take_down(new, WAGE, DAY)
        notes = [owl_texts.read_lines(file) for file in owl_texts.entries_of(new, "notes")]
        self.assertTrue(all(n["text"] is None for v in notes for e in v for n in e["notes"]))
        self.assertEqual(self.grown(self.copy("old"), new), [])
        reader = Mirror(FolderSource(new), owl_texts.seal(new))
        self.assertEqual([item.value["path"] for item in reader.every_entry("notes")], [LATER_WAGE])

    def test_a_note_changed_otherwise_or_with_no_takedown(self) -> None:
        def other_class(value: dict[str, Any]) -> dict[str, Any]:
            return {**value, "notes": [{**n, "class": "other"} for n in value["notes"]]}

        for name, takes_down, change in (
            ("a class changed", True, other_class),
            ("words gone with no takedown", False, without_words),
        ):
            with self.subTest(name=name):
                new = self.copy(f"new-{name}")
                if takes_down:
                    owl_texts.take_down(new, WAGE, DAY)
                self.rewrite(new, change)
                self.assertEqual(
                    self.grown(self.copy(f"old-{name}"), new),
                    [
                        f"note entry of {LATER_WAGE}, read at 2026-12-12T09:00:00Z: the new pin "
                        "changes 'notes', and no takedown allows that"
                    ],
                )

    def test_a_takedown_takes_no_words_of_the_notes_of_another_provision(self) -> None:
        other = "ZZ/wage-act/4@2026-01-01.en.md"

        def of_section_4(value: dict[str, Any]) -> dict[str, Any]:
            return {**value, "path": other, "provision": "wage-act/4", "version": "2026-01-01"}

        old, new = self.copy("old"), self.copy("new")
        for root in (old, new):
            self.rewrite(root, of_section_4)
        owl_texts.take_down(new, WAGE, DAY)
        self.assertEqual(self.grown(old, new), [])
        self.rewrite(new, without_words)
        self.assertEqual(
            self.grown(old, new),
            [
                f"note entry of {other}, read at 2026-12-12T09:00:00Z: the new pin changes "
                "'notes', and no takedown allows that"
            ],
        )

    def test_a_note_entry_the_reader_cannot_read_at_the_new_pin(self) -> None:
        new = self.copy("new")
        self.rewrite(new, lambda value: {**value, "notes": "words"})
        with self.assertRaisesRegex(MirrorError, "notes"):
            self.grown(self.copy("old"), new)


class MirrorHistory(unittest.TestCase):
    """A git repository of the mirror: main runs from the fixture to its copies, and a fork.

    With `warm`, each test's cache starts with main's history and each commit of main in
    it, as a job's cache holds them once it fetched a move; otherwise, empty.
    """

    warm: ClassVar[bool] = False
    remote: ClassVar[owl_texts.MirrorRepository]
    pins: ClassVar[dict[str, pin.Pin]]
    copies: ClassVar[dict[str, Path]]
    folder: ClassVar[tempfile.TemporaryDirectory[str]]

    @classmethod
    def setUpClass(cls) -> None:
        cls.folder = tempfile.TemporaryDirectory()
        made = owl_texts.history(Path(cls.folder.name))
        cls.remote, cls.pins, cls.copies = made.remote, made.pins, made.copies
        if cls.warm:
            ready = Path(cls.folder.name) / "warm"
            mirror.fetch_main(mirror.history_repository(ready, owl_texts.REPO), cls.remote.url)
            for name, pinned in cls.pins.items():
                if name != "fork":
                    mirror.open_pinned(pinned, cache=ready, url=cls.remote.url, fetch_missing=True)

    @classmethod
    def tearDownClass(cls) -> None:
        cls.folder.cleanup()

    def setUp(self) -> None:
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.cache = Path(folder.name) / "cache"
        if self.warm:
            shutil.copytree(Path(self.folder.name) / "warm", self.cache)

    def fetch(
        self, old: str | pin.Pin, new: str | pin.Pin
    ) -> tuple[pinmove.Move, environment.Step]:
        """Fetch what the move from one pin to another needs into the cache, as a job does."""
        move = pinmove.Move(
            self.pins[old] if isinstance(old, str) else old,
            self.pins[new] if isinstance(new, str) else new,
        )
        return move, environment.fetch_move(move, self.cache, url=self.remote.url)

    def fetch_pin(self, pinned: pin.Pin) -> None:
        """Fetch a pin's commit into the cache, as a job fetches the head's pin to read it."""
        mirror.open_pinned(pinned, cache=self.cache, url=self.remote.url, fetch_missing=True)

    def cached(self, name: str) -> bool:
        """Say whether the cache holds the commit of a pin, as a pinned commit."""
        return mirror.has_commit(
            mirror.cache_repository(self.cache, owl_texts.REPO), self.pins[name].commit
        )


class History(MirrorHistory):
    """What a move fetches into an empty cache, and where its new commit stands on main."""

    def history(self, old: str | pin.Pin, new: str) -> list[str]:
        move, _ = self.fetch(old, new)
        return pinmove.history_problems(move, mirror.history_repository(self.cache, owl_texts.REPO))

    def test_a_commit_of_main_after_the_old_one(self) -> None:
        self.assertEqual(self.history("old", "grown"), [])
        self.assertEqual(self.history("old", "taken down"), [])
        self.assertEqual(self.history("old", "old"), [])

    def test_a_commit_that_only_a_fork_holds(self) -> None:
        self.assertEqual(
            self.history("old", "fork"),
            [
                f"the new pin's commit {self.pins['fork'].commit} is not on the main branch of "
                f"{owl_texts.REPO}: a pin names a commit of the mirror's main"
            ],
        )

    def test_a_commit_that_does_not_descend_from_the_old_one(self) -> None:
        unknown = owl_texts.pin_of("3" * 40, "c" * 64)
        for old, new in (("grown", "old"), (unknown, "grown")):
            before = self.pins[old] if isinstance(old, str) else old
            with self.subTest(old=before.commit):
                self.assertEqual(
                    self.history(old, new),
                    [
                        f"the new pin's commit {self.pins[new].commit} does not descend from the "
                        f"old one, {before.commit}: a pin only moves forward along the mirror's "
                        "main"
                    ],
                )

    def test_a_commit_that_a_rewrite_of_main_left_behind(self) -> None:
        remote = owl_texts.MirrorRepository(self.cache.parent / "rewritten")
        old = remote.commit(self.copies["old"], "the mirror, old")
        left = remote.commit(self.copies["grown"], "the mirror, grown")
        history = mirror.history_repository(self.cache, owl_texts.REPO)
        mirror.fetch_main(history, remote.url)
        remote.commit(self.copies["grown"], "the mirror, grown again", parent=old)
        mirror.fetch_main(history, remote.url)
        self.assertTrue(mirror.has_commit(history, left))
        move = pinmove.Move(owl_texts.pin_of(old, "a" * 64), owl_texts.pin_of(left, "b" * 64))
        self.assertEqual(
            pinmove.history_problems(move, history),
            [
                f"the new pin's commit {left} is not on the main branch of {owl_texts.REPO}: a "
                "pin names a commit of the mirror's main"
            ],
        )

    def test_main_that_was_not_fetched(self) -> None:
        with self.assertRaisesRegex(MirrorError, "main branch was not fetched"):
            mirror.on_main(self.cache / "nothing.git", self.pins["old"].commit)

    def test_an_ancestor_that_git_cannot_tell(self) -> None:
        self.fetch("old", "grown")
        history = mirror.history_repository(self.cache, owl_texts.REPO)
        with self.assertRaisesRegex(MirrorError, "git merge-base failed: "):
            mirror.is_ancestor(history, "1" * 40, mirror.MAIN)

    def test_another_repository_or_no_commit(self) -> None:
        grown = self.pins["grown"]
        self.assertEqual(
            pinmove.pin_problems(pinmove.Move(self.pins["old"], of_another_repository(grown))),
            [
                f"the pin names the repository {OTHER_REPO}, not {owl_texts.REPO}: a move keeps "
                "the mirror's repository"
            ],
        )
        for old, new in ((self.pins["old"], UNSET_PIN), (UNSET_PIN, grown), (UNSET_PIN, UNSET_PIN)):
            with self.subTest(old=old.commit, new=new.commit):
                self.assertEqual(pinmove.pin_problems(pinmove.Move(old, new)), [UNSET])
        self.assertEqual(pinmove.pin_problems(pinmove.Move(self.pins["old"], grown)), [])

    def test_a_move_along_main_fetches_both_commits_and_mains_history(self) -> None:
        _, step = self.fetch("old", "grown")
        self.assertTrue(step.ok, step.detail)
        main = self.pins["taken down"].commit
        old, new = self.pins["old"].commit[:12], self.pins["grown"].commit[:12]
        self.assertEqual(
            step.detail,
            f"the pin moves from {old} to {new} of {owl_texts.REPO}: both commits and main's "
            f"history, at {main[:12]}, fetched into {self.cache}",
        )
        self.assertTrue(self.cached("old") and self.cached("grown"))
        self.assertFalse(self.cached("missing"))
        history = mirror.history_repository(self.cache, owl_texts.REPO)
        self.assertTrue(mirror.on_main(history, self.pins["missing"].commit))

    def test_a_pin_of_another_repository_or_of_no_commit_fetches_nothing(self) -> None:
        other = of_another_repository(self.pins["grown"])
        for old, new, said in (
            (self.pins["old"], other, f"the pin names the repository {OTHER_REPO}"),
            (self.pins["old"], UNSET_PIN, UNSET),
            (UNSET_PIN, self.pins["grown"], UNSET),
        ):
            with self.subTest(old=old.commit, new=new.repo):
                _, step = self.fetch(old, new)
                self.assertFalse(step.ok)
                self.assertTrue(step.detail.startswith(said), step.detail)
                self.assertTrue(step.detail.endswith("; nothing is fetched for it"), step.detail)
                self.assertFalse(self.cache.exists())

    def off_main(self, old: str, new: str, said: str) -> None:
        """Fetch a move whose new commit is off main's history, and see that neither is fetched."""
        _, step = self.fetch(old, new)
        self.assertFalse(step.ok)
        self.assertIn(said, step.detail)
        self.assertTrue(step.detail.endswith("; it is not fetched"), step.detail)
        self.assertTrue(mirror.history_repository(self.cache, owl_texts.REPO).exists())
        self.assertFalse(self.cached(old))
        self.assertFalse(self.cached(new))

    def test_a_commit_that_only_a_fork_holds_is_never_fetched(self) -> None:
        self.off_main("old", "fork", "is not on the main branch of")

    def test_a_commit_before_the_old_one_is_not_fetched(self) -> None:
        self.off_main("grown", "old", "does not descend from the old one")

    def test_a_commit_whose_manifest_is_not_the_one_its_pin_names(self) -> None:
        old, grown = self.pins["old"], self.pins["grown"]
        wrong_old = pin.Pin(old.repo, old.commit, grown.manifest_sha256, old.pinned_at)
        wrong_new = pin.Pin(old.repo, grown.commit, old.manifest_sha256, old.pinned_at)
        for name, move in (("old", (wrong_old, grown)), ("new", (old, wrong_new))):
            with self.subTest(wrong=name):
                _, step = self.fetch(*move)
                self.assertFalse(step.ok)
                self.assertTrue(step.detail.startswith("manifest.json in commit"), step.detail)
                self.assertTrue(step.detail.endswith("as the pin says"), step.detail)

    def test_a_move_is_fetched_from_the_old_pins_repository(self) -> None:
        asked: list[tuple[Path, str]] = []

        def fetch_main(git_dir: Path, url: str) -> str:
            asked.append((git_dir, url))
            raise MirrorError("not fetched in this test")

        move = pinmove.Move(self.pins["old"], self.pins["grown"])
        for address in (None, "file:///elsewhere"):
            with (
                self.subTest(address=address),
                mock.patch.dict(os.environ, clear=False) as environ,
                mock.patch.object(mirror, "fetch_main", fetch_main),
            ):
                environ.pop("OWL_TEXTS_URL", None)
                if address is not None:
                    environ["OWL_TEXTS_URL"] = address
                step = environment.fetch_move(move, self.cache)
                self.assertEqual((step.ok, step.detail), (False, "not fetched in this test"))
        history = mirror.history_repository(self.cache, owl_texts.REPO)
        self.assertEqual(
            asked,
            [(history, f"https://github.com/{owl_texts.REPO}.git"), (history, "file:///elsewhere")],
        )

    def test_a_mirror_that_cannot_be_reached(self) -> None:
        move = pinmove.Move(self.pins["old"], self.pins["grown"])
        nowhere = (self.cache.parent / "nowhere").as_uri()
        step = environment.fetch_move(move, self.cache, url=nowhere)
        self.assertFalse(step.ok)
        self.assertTrue(step.detail.startswith("git fetch failed: "), step.detail)

    def test_every_fetch_of_the_mirror_leaves_out_credentials_and_upkeep(self) -> None:
        command = mirror.git_command(Path("/cache"), "fetch", "--quiet")
        self.assertEqual(
            command,
            [
                "git",
                "-c",
                "credential.helper=",
                "-c",
                "maintenance.auto=false",
                "-c",
                "gc.auto=0",
                "--git-dir=/cache",
                "fetch",
                "--quiet",
            ],
        )
        self.assertEqual(mirror.git_command(None, "init")[-2:], ["gc.auto=0", "init"])


class Reading(MirrorHistory):
    """What a move reads of the mirror: every entry, the takedowns, many files at once."""

    warm = True

    def opened(self, name: str) -> Mirror:
        return mirror.open_pinned(self.pins[name], cache=self.cache)

    def test_the_takedowns_a_commit_records(self) -> None:
        self.assertEqual(self.opened("old").takedowns(), ())
        self.assertEqual(
            self.opened("taken down").takedowns(),
            (mirror.Takedown(WAGE, DAY, "An invented example."),),
        )

    def test_a_list_of_takedowns_that_is_not_one(self) -> None:
        def listed(schema: str = "texts-takedowns/1", **item: str) -> bytes:
            entry = {"path": WAGE, "date": DAY, "reason": "A reason.", **item}
            return json.dumps({"schema": schema, "takedowns": [entry]}).encode()

        for data, said in (
            (listed("texts-takedowns/2"), "is not a texts-takedowns/1 document"),
            (b'{"schema": "texts-takedowns/1", "takedowns": [], "more": 1}', "is not a texts"),
            (listed(date="2026-02-30"), "'2026-02-30' is not a real date"),
            (listed(more="x"), "a takedown: the keys are not those its contract lists"),
            (listed(path="ZZ/wage-act/3.md"), "is not a snapshot file name"),
        ):
            with self.subTest(said=said), self.assertRaisesRegex(MirrorError, said):
                mirror.parse_takedowns(data)
        self.assertEqual(
            mirror.parse_takedowns(listed()), (mirror.Takedown(WAGE, DAY, "A reason."),)
        )

    def test_every_entry_of_each_kind(self) -> None:
        grown = self.opened("grown")
        snapshots = list(grown.every_entry("snapshots"))
        self.assertEqual(
            sorted(str(item.value["path"]) for item in snapshots),
            sorted(owl_testing.MARKERS_SNAPSHOTS),
        )
        self.assertEqual({item.jurisdiction for item in snapshots}, {"ZZ", "ZZ/harbour"})
        for kind, field in (("norms", "norm"), ("cuts", "cut_at"), ("captures", "capture_url")):
            with self.subTest(kind=kind):
                found = list(grown.every_entry(kind))
                self.assertTrue(found)
                self.assertTrue(all(field in item.value for item in found))
                self.assertTrue(all(item.file.startswith(f"manifest/ZZ/{kind}/") for item in found))
                self.assertEqual({item.jurisdiction for item in found}, {"ZZ"})

    def test_a_part_that_cannot_be_read(self) -> None:
        reader = self.opened("old")
        with (
            mock.patch.object(Mirror, "part", return_value=None),
            self.assertRaisesRegex(MirrorError, "manifest/ZZ.json could not be read"),
        ):
            list(reader.parts())

    def source(self) -> mirror.GitSource:
        repository = mirror.cache_repository(self.cache, owl_texts.REPO)
        return mirror.GitSource(repository, self.pins["old"].commit)

    def test_many_files_read_at_once_are_the_files(self) -> None:
        alone = self.source()
        ahead = self.source()
        ahead.read_ahead([WAGE, SECTION_7, "ZZ/none@2026-01-01.en.md"])
        with mock.patch.object(subprocess, "run") as run:
            self.assertEqual(ahead.read(WAGE), (owl_testing.FIXTURE / WAGE).read_bytes())
            self.assertEqual(ahead.read(SECTION_7), (owl_testing.FIXTURE / SECTION_7).read_bytes())
        run.assert_not_called()
        self.assertEqual(alone.read(WAGE), (owl_testing.FIXTURE / WAGE).read_bytes())

    def test_files_the_commit_does_not_hold_are_not_asked_for(self) -> None:
        source = self.source()
        self.assertIsNone(source.read("ZZ/none@2026-01-01.en.md"))
        with mock.patch.object(subprocess, "run") as run:
            source.read_ahead(["ZZ/none@2026-01-01.en.md"])
        run.assert_not_called()

    def test_git_that_fails_or_gives_other_than_the_blobs_asked_for(self) -> None:
        data = (owl_testing.FIXTURE / WAGE).read_bytes()
        blob = hashlib.sha1(b"blob %d\0" % len(data) + data, usedforsecurity=False).hexdigest()
        for given, said in (
            (
                subprocess.CompletedProcess([], 128, b"", b"fatal: broken"),
                "git cat-file failed: fatal: broken",
            ),
            (
                subprocess.CompletedProcess([], 0, b"nothing\n", b""),
                "git cat-file did not give the blob",
            ),
            (subprocess.CompletedProcess([], 0, b"", b""), "git cat-file did not give the blob"),
            (
                subprocess.CompletedProcess([], 0, f"{'0' * 40} blob 4\ntext\n".encode(), b""),
                "git cat-file did not give the blob",
            ),
            (
                subprocess.CompletedProcess([], 0, f"{blob} blob 4!".encode(), b""),
                "git cat-file did not give the blob",
            ),
        ):
            with self.subTest(said=said):
                source = self.source()
                self.assertIsNotNone(source.read(WAGE))
                with (
                    mock.patch.object(subprocess, "run", return_value=given),
                    self.assertRaisesRegex(MirrorError, said),
                ):
                    source.read_ahead([WAGE])


class MovedPin(MirrorHistory):
    """A repository of the project whose main pins the fixture, and a change that moves the pin.

    Main holds Zedland, the topic, the minimum-wage cell and a review of it on main.
    """

    warm = True

    def setUp(self) -> None:
        super().setUp()
        self.laws = owl_testing.init(self.cache.parent / "laws")
        self.report = self.cache.parent / "lint-report.json"
        self.write_report(owl_cells.report())

    def write_report(self, data: Mapping[str, Any]) -> None:
        """Have the lint's report say this, as the job that ran the lint wrote it."""
        self.report.write_text(json.dumps(data), encoding="utf-8")

    def base(self, pinned: str, more: Mapping[str, str] | None = None) -> str:
        files = {
            **owl_cells.BASE,
            **owl_cells.CELL,
            REVIEW: RECORD,
            "texts-pin.toml": owl_texts.pin_text(self.pins[pinned]),
            **(more or {}),
        }
        return owl_testing.commit(self.laws, files, "main")

    def run_checks(  # noqa: PLR0913  (each is one way a test varies the move)
        self,
        new: str | pin.Pin,
        *,
        old: str = "old",
        read: pin.Pin | None = None,
        folder: Path | None = None,
        files: Mapping[str, str | bytes | None] | None = None,
        default: bool = False,
        before: Mapping[str, str] | None = None,
        everything: bool = False,
    ) -> dict[str, Outcome]:
        """Move the pin from `old` to `new` in one commit, and run the checks that read the mirror.

        The move is fetched as the verdict fetches it. The checks read the mirror at
        `read`, or where the verdict reads it: at the new pin once its commit was
        fetched, and otherwise at main's, the old one. With `default`, they are given no
        cache, as owl check gives none, and read the one owl keeps by default. Main also
        holds `before`. With `everything`, they read every one, as with --all.
        """
        target = self.pins[new] if isinstance(new, str) else new
        base = self.base(old, before)
        _, step = self.fetch(old, target)
        head = owl_testing.commit(
            self.laws, files or {"texts-pin.toml": owl_texts.pin_text(target)}, "move the pin"
        )
        context = Context(
            ROOT,
            Repository(self.laws),
            base,
            head,
            cache=None if default else self.cache,
            mirror_folder=folder,
            pinned=read or (target if step.ok else self.pins[old]),
            lint_report=self.report,
            everything=everything,
        )
        outcomes = checks.run(context, ["hash", "quote", "review", "schema"])
        return {item.name: item for item in outcomes}

    def test_a_move_along_main_where_the_mirror_only_grew(self) -> None:
        found = self.run_checks("grown")
        for name, item in found.items():
            with self.subTest(check=name):
                self.assertEqual(item.status, PASSED, (item.problems, item.flags))
        old, new = self.pins["old"].commit[:12], self.pins["grown"].commit[:12]
        self.assertIn(
            f"the pin moves from {old} to {new} of {owl_texts.REPO}, along the mirror's main, "
            "which only grew between them",
            found["hash"].notes,
        )
        self.assertEqual(
            found["quote"].notes[0],
            "0 quotes in the registry, 6 in cells and 1 in interaction records checked, every "
            "one, since the change moves the pin",
        )
        self.assertIn(
            "the provisions of 1 review on main read at the new pin", found["review"].notes
        )
        self.assertEqual(found["schema"].notes, ("1 declaration checked",))

    def test_a_move_read_in_the_cache_owl_keeps_by_default(self) -> None:
        with mock.patch.dict(os.environ, {"OWL_CACHE": str(self.cache)}):
            found = self.run_checks("grown", default=True)
        for name, item in found.items():
            with self.subTest(check=name):
                self.assertEqual(item.status, PASSED, (item.problems, item.flags))

    def test_an_entry_missing_at_the_new_pin(self) -> None:
        found = self.run_checks("missing")
        self.assertEqual({item.status for item in found.values()} - {PASSED}, {FAILED})
        self.assertEqual(
            found["hash"].problems,
            (f"{SECTION_7}: the old pin lists it in {SECTION_7_FILE}, and the new one does not",),
        )
        self.assertTrue(
            any("which the pinned text mirror does not hold" in p for p in found["quote"].problems)
        )
        self.assertIn(
            f"{REVIEW.rsplit('/', 1)[0]}: provisions lists {SECTION_7}, which the pinned mirror "
            "lacks",
            found["review"].problems,
        )

    def test_an_entry_changed_with_no_takedown_recorded_and_a_quote_it_no_longer_holds(
        self,
    ) -> None:
        found = self.run_checks("changed")
        self.assertEqual(
            found["hash"].problems,
            (
                f"{WAGE}: the new pin changes 'file_sha256' and 'text_sha256', and no takedown "
                "allows that",
            ),
        )
        self.assertEqual(found["quote"].status, FAILED)
        self.assertTrue(
            any(f"from {WAGE} is not in that snapshot" in p for p in found["quote"].problems)
        )

    def test_a_takedown_recorded_for_a_text_a_cell_cites(self) -> None:
        found = self.run_checks("taken down")
        self.assertEqual(found["hash"].status, PASSED, found["hash"].problems)
        self.assertEqual(
            found["quote"].problems,
            (
                f"{owl_cells.ENCODING}:19:3: cites {WAGE}, whose text was taken down on {DAY}: "
                "the pinned text mirror keeps only its link and its hashes, so the quote cannot "
                "be checked",
            ),
        )

    def test_a_takedown_passes_with_the_cells_that_cite_the_text_amended(self) -> None:
        data = owl_cells.report()
        for citation in owl_cells.cell_of(data)["citations"]:
            cited = (citation["provision"], citation["version"], citation["language"])
            if cited == ("wage-act/3", "2026-01-01", "en"):
                citation.update(version="2027-01-01", quote="The minimum wage is 13.00 per hour.")
        self.write_report(data)
        found = self.run_checks(
            "taken down",
            files={
                "texts-pin.toml": owl_texts.pin_text(self.pins["taken down"]),
                owl_cells.ENCODING: "-- the encoding, which cites the wording of 2027 instead\n",
            },
        )
        for name, item in found.items():
            with self.subTest(check=name):
                self.assertNotEqual(item.status, FAILED, item.problems)

    def test_cells_merged_on_main_since_the_change_left_it_are_read_at_the_new_pin(self) -> None:
        data = owl_cells.report()
        data["cells"].append(merged(data))
        self.write_report(data)
        found = self.run_checks("missing")
        self.assertEqual(
            found["quote"].notes[0],
            "0 quotes in the registry, 12 in cells and 1 in interaction records checked, every "
            "one, since the change moves the pin",
        )
        problems = [p for p in found["quote"].problems if p.startswith(f"{MERGED}/Encoding.lean:")]
        self.assertTrue(problems, found["quote"].problems)
        self.assertTrue(all(SECTION_7 in problem for problem in problems), problems)
        found = self.run_checks("old", files={"README.md": "A change.\n"})
        self.assertEqual(found["quote"].status, PASSED, found["quote"].problems)

    def test_cells_that_the_report_alone_describes_are_read_with_none_in_the_tree(self) -> None:
        data = owl_cells.report()
        data["cells"] = [merged(data)]
        self.write_report(data)
        gone = dict.fromkeys([*owl_cells.CELL, REVIEW])
        found = self.run_checks(
            "grown", files={"texts-pin.toml": owl_texts.pin_text(self.pins["grown"]), **gone}
        )
        self.assertEqual(
            found["quote"].notes[0],
            "0 quotes in the registry, 6 in cells and 1 in interaction records checked, every "
            "one, since the change moves the pin",
        )

    def test_a_cell_or_a_record_that_the_report_leaves_out_fails_a_move(self) -> None:
        data = owl_cells.report()
        data["cells"], data["interactions"] = [], []
        self.write_report(data)
        found = self.run_checks(
            "grown", before={owl_cells.INTERACTIONS: "-- records the report leaves out\n"}
        )
        self.assertEqual(
            found["quote"].problems,
            (
                f"{owl_cells.FOLDER}: the lint's report says nothing about this cell",
                f"{owl_cells.INTERACTIONS}: the lint's report says nothing about this file",
            ),
        )

    def test_a_review_on_main_whose_record_cannot_be_read_at_the_new_pin(self) -> None:
        folder = REVIEW.removesuffix("/review.toml")
        for record, said in (
            ("schema = [", "review.toml is not a valid TOML file in UTF-8"),
            (RECORD.replace("assignment = 41", 'assignment = "41"'), "review.toml: "),
        ):
            with self.subTest(said=said):
                found = self.run_checks("grown", before={REVIEW: record})
                problems = found["review"].problems
                self.assertTrue(problems, found["review"].notes)
                self.assertTrue(all(p.startswith(f"{folder}: {said}") for p in problems), problems)
                self.assertIn(
                    "the provisions of 0 reviews on main read at the new pin", found["review"].notes
                )

    def test_a_review_whose_record_the_move_removes(self) -> None:
        folder = REVIEW.removesuffix("/review.toml")
        found = self.run_checks(
            "grown",
            before={f"{folder}/NOTES.md": "# Notes\n"},
            files={"texts-pin.toml": owl_texts.pin_text(self.pins["grown"]), REVIEW: None},
        )
        self.assertEqual(len(found["review"].problems), 1, found["review"].problems)
        self.assertTrue(found["review"].problems[0].startswith(f"{folder}: holds no review.toml"))

    def test_a_pin_commit_not_on_the_mirrors_main(self) -> None:
        problem = (
            f"the new pin's commit {self.pins['fork'].commit} is not on the main branch of "
            f"{owl_texts.REPO}: a pin names a commit of the mirror's main"
        )
        found = self.run_checks("fork")
        self.assertEqual(found["hash"].problems, (problem,))
        self.assertFalse(self.cached("fork"))
        self.fetch_pin(self.pins["fork"])
        found = self.run_checks("fork", read=self.pins["fork"])
        self.assertEqual(found["hash"].problems, (problem,))

    def test_a_pin_that_does_not_descend_from_the_old_one(self) -> None:
        problem = (
            f"the new pin's commit {self.pins['old'].commit} does not descend from the old one, "
            f"{self.pins['grown'].commit}: a pin only moves forward along the mirror's main"
        )
        for read in (None, self.pins["old"]):
            with self.subTest(read=read):
                found = self.run_checks("old", old="grown", read=read)
                self.assertEqual(found["hash"].problems, (problem,))

    def test_another_repository_or_no_commit(self) -> None:
        for new, said in (
            (
                of_another_repository(self.pins["grown"]),
                f"the pin names the repository {OTHER_REPO}, not {owl_texts.REPO}: a move keeps "
                "the mirror's repository",
            ),
            (UNSET_PIN, UNSET),
        ):
            with self.subTest(new=new.commit):
                found = self.run_checks(new)
                self.assertEqual(found["hash"].problems, (said,))

    def test_the_checks_read_the_mirror_at_the_heads_pin(self) -> None:
        grown = self.pins["grown"]
        other_hash = pin.Pin(grown.repo, grown.commit, "0" * 64, grown.pinned_at)
        for read in (self.pins["old"], other_hash):
            with self.subTest(read=read):
                found = self.run_checks("grown", read=read)
                self.assertEqual(
                    found["hash"].problems,
                    (
                        f"the change moves the pin to {grown.commit}, but the checks read the "
                        f"mirror at {read.commit}: they read it at the head's pin",
                    ),
                )

    def test_a_move_is_not_read_from_a_folder(self) -> None:
        found = self.run_checks("grown", folder=self.copies["grown"])
        self.assertEqual(
            found["hash"].problems,
            ("a move of the pin is checked against the mirror's commits, and a folder holds none",),
        )

    def test_a_pin_file_that_cannot_be_read(self) -> None:
        text = owl_texts.pin_text(self.pins["grown"]).replace(self.pins["grown"].commit, "main")
        found = self.run_checks("grown", files={"texts-pin.toml": text})
        self.assertEqual(found["hash"].status, FAILED)
        self.assertEqual(
            found["hash"].problems, ("texts-pin.toml: commit = 'main' is not well formed",)
        )

    def test_a_change_that_leaves_the_pin_reads_only_what_it_touches(self) -> None:
        self.report.unlink()
        found = self.run_checks("old", files={"README.md": "A change.\n"})
        self.assertEqual({item.status for item in found.values()}, {PASSED})
        self.assertEqual(
            found["quote"].notes,
            ("0 quotes in the registry, 0 in cells and 0 in interaction records checked",),
        )
        self.assertEqual(found["review"].notes, ("no review to check",))
        self.assertEqual(
            found["hash"].notes, ("no snapshot named; the mirror's manifest matches the pin",)
        )
        self.assertEqual(found["schema"].notes, ("no cell.toml or jurisdiction.toml to check",))

    def test_all_reads_every_cell_and_record_in_the_tree(self) -> None:
        found = self.run_checks(
            "old",
            files={"README.md": "A change.\n"},
            before={owl_cells.INTERACTIONS: "-- the records the report describes\n"},
            everything=True,
        )
        self.assertEqual(
            found["quote"].notes[0],
            "0 quotes in the registry, 6 in cells and 1 in interaction records checked",
        )

    def test_a_new_review_is_read_whole_and_not_again(self) -> None:
        added = RECORD.replace("assignment = 41", "assignment = 42")
        self.assertNotEqual(added, RECORD)
        found = self.run_checks(
            "grown",
            files={
                "texts-pin.toml": owl_texts.pin_text(self.pins["grown"]),
                REVIEW.replace("/41/", "/42/"): added,
            },
        )
        self.assertIn(
            "the provisions of 1 review on main read at the new pin", found["review"].notes
        )

    def test_a_merged_review_the_change_breaks_is_said_once(self) -> None:
        folder = REVIEW.rsplit("/", 1)[0]
        others = {f"{folder}/Cases.lean": "-- the cases\n", f"{folder}/NOTES.md": "Notes.\n"}
        for record, said in (
            ("not = [toml\n", f"{folder}: review.toml is not a valid TOML file in UTF-8"),
            ('schema = "review/1"\n', f"{folder}: review.toml: "),
        ):
            with self.subTest(record=record):
                files = {
                    "texts-pin.toml": owl_texts.pin_text(self.pins["grown"]),
                    REVIEW: record,
                    **others,
                }
                problems = self.run_checks("grown", files=files)["review"].problems
                self.assertTrue(problems)
                self.assertTrue(all(problem.startswith(said) for problem in problems), problems)
                self.assertEqual(len(problems), len(set(problems)))

    def test_the_move_is_fetched_only_when_the_change_moves_the_pin(self) -> None:
        cache = self.cache.parent / "empty"
        base = self.base("old")
        repository = Repository(self.laws)
        with mock.patch.dict(os.environ, {"OWL_TEXTS_URL": self.remote.url}):
            same = owl_testing.commit(self.laws, {"README.md": "A change.\n"}, "a change")
            self.assertIsNone(environment.fetch_for_move(repository, base, same, cache))
            broken = owl_testing.commit(self.laws, {"texts-pin.toml": "commit = 1\n"}, "break")
            self.assertIsNone(environment.fetch_for_move(repository, base, broken, cache))
            self.assertFalse(cache.exists())
            moved = owl_testing.commit(
                self.laws, {"texts-pin.toml": owl_texts.pin_text(self.pins["grown"])}, "move"
            )
            step = environment.fetch_for_move(repository, base, moved, cache)
        assert step is not None
        self.assertTrue(step.ok, step.detail)
        pinned = mirror.cache_repository(cache, owl_texts.REPO)
        self.assertTrue(mirror.has_commit(pinned, self.pins["grown"].commit))

    def owl_check(self, new: str) -> tuple[int, str]:
        """Move the pin to `new` and run owl check's hash check, as a contributor would."""
        base = self.base("old")
        owl_testing.commit(
            self.laws, {"texts-pin.toml": owl_texts.pin_text(self.pins[new])}, "move"
        )
        arguments = ["--root", str(self.laws), "check", "hash", "--base", base]
        output = io.StringIO()
        with (
            mock.patch.dict(os.environ, {"OWL_TEXTS_URL": self.remote.url}),
            contextlib.redirect_stdout(output),
        ):
            status = cli.main([*arguments, "--cache", str(self.cache)])
        return status, output.getvalue()

    def test_owl_check_fetches_the_move_before_the_checks(self) -> None:
        status, output = self.owl_check("grown")
        self.assertEqual(status, 0, output)
        old, new = self.pins["old"].commit[:12], self.pins["grown"].commit[:12]
        self.assertIn(f"note: the pin moves from {old} to {new} of {owl_texts.REPO}: both", output)
        self.assertIn("which only grew between them", output)

    def test_owl_check_fetches_the_move_into_the_cache_it_reads(self) -> None:
        base = self.base("old")
        owl_testing.commit(
            self.laws, {"texts-pin.toml": owl_texts.pin_text(self.pins["grown"])}, "move"
        )
        arguments = ["--root", str(self.laws), "check", "hash", "--base", base]
        given, unused, default = (self.cache.parent / name for name in ("given", "unused", "own"))
        for extra, owl_cache, used in (
            (["--cache", str(given)], unused, given),
            ([], default, default),
        ):
            with self.subTest(extra=extra):
                output = io.StringIO()
                place = {"OWL_TEXTS_URL": self.remote.url, "OWL_CACHE": str(owl_cache)}
                with mock.patch.dict(os.environ, place), contextlib.redirect_stdout(output):
                    status = cli.main([*arguments, *extra])
                self.assertEqual(status, 0, output.getvalue())
                self.assertIn("which only grew between them", output.getvalue())
                self.assertTrue(mirror.history_repository(used, owl_texts.REPO).exists())
        self.assertFalse(unused.exists())

    def test_owl_check_reads_no_move_from_a_folder(self) -> None:
        cache = self.cache.parent / "empty"
        base = self.base("old")
        owl_testing.commit(
            self.laws, {"texts-pin.toml": owl_texts.pin_text(self.pins["grown"])}, "move"
        )
        arguments = ["--root", str(self.laws), "check", "hash", "--base", base]
        output = io.StringIO()
        place = {"OWL_TEXTS_URL": self.remote.url, "OWL_CACHE": str(cache)}
        with mock.patch.dict(os.environ, place), contextlib.redirect_stdout(output):
            status = cli.main([*arguments, "--mirror", str(self.copies["grown"])])
        self.assertEqual(status, cli.FAILED, output.getvalue())
        self.assertIn("a folder holds none", output.getvalue())
        self.assertFalse(cache.exists())

    def test_owl_check_says_why_it_did_not_fetch_a_move(self) -> None:
        status, output = self.owl_check("fork")
        self.assertEqual(status, cli.FAILED, output)
        self.assertIn(
            f"owl check: the new pin's commit {self.pins['fork'].commit} is not on the main "
            f"branch of {owl_texts.REPO}: a pin names a commit of the mirror's main; it is not "
            "fetched",
            output,
        )

    def test_the_verdict_reads_the_move_as_data(self) -> None:
        base = self.base("old")
        owl_testing.git(self.laws, "branch", "--quiet", "-M", "main")
        head = owl_testing.commit(
            self.laws, {"texts-pin.toml": owl_texts.pin_text(self.pins["grown"])}, "move"
        )
        owl_testing.git(self.laws, "checkout", "--quiet", "--detach", base)
        request = Request(7, head, "chore: move the pin\n", "zz-author", draft=False)
        move = verdict.pin_move(self.laws, request)
        self.assertEqual(move, pinmove.Move(self.pins["old"], self.pins["grown"]))
        broken = owl_testing.commit(self.laws, {"texts-pin.toml": "commit = 1\n"}, "break")
        owl_testing.git(self.laws, "checkout", "--quiet", "--detach", base)
        self.assertIsNone(verdict.pin_move(self.laws, Request(7, broken, "", "zz", draft=False)))


if __name__ == "__main__":
    unittest.main()
