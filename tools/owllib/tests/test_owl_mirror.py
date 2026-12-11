"""Tests for the mirror reader, against real files of the text mirror."""

from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import mirror
from owllib.mirror import FolderSource, Mirror, MirrorError, SnapshotKey
from owllib.tests import owl_testing
from owllib.tests.owl_testing import (
    AFTER_MARKER,
    BEFORE_LAST_MARKER,
    BEFORE_MARKER,
    FIRST_VERSIONS,
    FIRST_VERSIONS_MANIFEST_SHA256,
    FIRST_VERSIONS_SNAPSHOTS,
    FIXTURE,
    FIXTURE_MANIFEST_SHA256,
    LAST_MARKER,
    MARKER,
    MARKERS,
    MARKERS_MANIFEST_SHA256,
    MARKERS_SNAPSHOTS,
    SNAPSHOTS,
    TAKEN_DOWN,
    TAKEN_DOWN_ON,
)

WAGE = "ZZ/wage-act/3@2026-01-01.en.md"
# Its capture failed at import, and was made the next day.
FRENCH = "ZZ/wage-act/3@2026-01-01.fr.md"


def fixture_mirror(root: Path = FIXTURE) -> Mirror:
    return Mirror(FolderSource(root), FIXTURE_MANIFEST_SHA256)


def first_versions_mirror() -> Mirror:
    return Mirror(FolderSource(FIRST_VERSIONS), FIRST_VERSIONS_MANIFEST_SHA256)


def markers_mirror(root: Path = MARKERS) -> Mirror:
    return Mirror(FolderSource(root), MARKERS_MANIFEST_SHA256)


def entry_line(root: Path, path: str) -> dict[str, object]:
    """Return the manifest's line for a snapshot, as a JSON object."""
    provision = mirror.parse_snapshot_path(path).provision
    folder = path.split("/", maxsplit=1)[0]
    shard = root / "manifest" / folder / "snapshots" / f"{mirror.shard(provision)}.jsonl"
    values: list[dict[str, object]] = [json.loads(line) for line in shard.read_text().splitlines()]
    return next(value for value in values if value["path"] == path)


class Fixture(unittest.TestCase):
    def test_the_fixture_is_the_pinned_manifest(self) -> None:
        manifest = (FIXTURE / mirror.MANIFEST).read_bytes()
        self.assertEqual(mirror.sha256(manifest), FIXTURE_MANIFEST_SHA256)

    def test_the_whole_manifest_matches_its_hashes(self) -> None:
        # 30 snapshot entries, 9 norm entries and 1 capture entry.
        self.assertEqual(len(SNAPSHOTS), 30)
        self.assertEqual(fixture_mirror().verify(), 40)


class Manifest(unittest.TestCase):
    def test_licences(self) -> None:
        reader = fixture_mirror()
        self.assertEqual(
            [licence.licence for licence in reader.manifest().licences],
            ["cc-by-4.0", "es-boe-2024"],
        )
        licence = reader.licence("es-boe-2024")
        assert licence is not None
        self.assertEqual(licence.licence_class, "open")
        self.assertIsNone(reader.licence("public-domain"))

    def test_jurisdictions(self) -> None:
        parts = fixture_mirror().manifest().jurisdictions
        self.assertEqual(
            [(part.jurisdiction, part.folder, part.snapshots, part.norms) for part in parts],
            [("ZZ", "ZZ", 26, 9), ("ZZ/harbour", "ZZ--harbour", 4, 0)],
        )

    def test_a_jurisdiction_the_mirror_does_not_hold(self) -> None:
        reader = fixture_mirror()
        self.assertIsNone(reader.part("ES"))
        self.assertEqual(reader.snapshot_entries("ES", "art-1"), [])


class Lookup(unittest.TestCase):
    def test_every_snapshot_has_its_entry(self) -> None:
        reader = fixture_mirror()
        for path in SNAPSHOTS:
            with self.subTest(path=path):
                entry = reader.snapshot_entry(path)
                assert entry is not None
                self.assertEqual(entry.path, path)
                self.assertEqual(entry.licence_class, "open")

    def test_every_version_and_language_of_a_provision(self) -> None:
        entries = fixture_mirror().snapshot_entries("ZZ", "wage-act/3")
        self.assertEqual(
            sorted((entry.version, entry.language) for entry in entries),
            [("2026-01-01", "en"), ("2026-01-01", "fr"), ("2027-01-01", "en")],
        )

    def test_find_by_key(self) -> None:
        key = SnapshotKey("ZZ", "wage-act/3", "2026-01-01", "fr")
        entry = fixture_mirror().find(key)
        assert entry is not None
        self.assertEqual(entry.path, FRENCH)
        self.assertEqual(entry.fields["norm"], "ZZ-A-2025-7")

    def test_a_child_jurisdiction(self) -> None:
        entry = fixture_mirror().snapshot_entry("ZZ--harbour/wage-bylaw/2@2026-07-01.en.md")
        assert entry is not None
        self.assertEqual(entry.jurisdiction, "ZZ/harbour")

    def test_a_snapshot_the_mirror_does_not_hold(self) -> None:
        reader = fixture_mirror()
        self.assertIsNone(reader.snapshot_entry("ZZ/wage-act/3@2028-01-01.en.md"))
        self.assertIsNone(reader.snapshot_entry("ZZ/wage-act/9@2026-01-01.en.md"))

    def test_norm_entries_and_the_current_one(self) -> None:
        reader = fixture_mirror()
        entries = reader.norm_entries("ZZ", "ZZ-A-2025-7")
        self.assertEqual(
            [entry.fetched_at for entry in entries],
            ["2026-06-01T08:00:00Z", "2026-12-09T09:00:00Z"],
        )
        current = reader.current_norm("ZZ", "ZZ-A-2025-7")
        assert current is not None
        self.assertEqual(current.fields["updated"], "2026-06-15")
        self.assertIsNone(reader.current_norm("ZZ", "ZZ-A-1999-1"))

    def test_reading_a_snapshot(self) -> None:
        snapshot = fixture_mirror().read_snapshot(WAGE)
        self.assertIn(b"The minimum wage is 12.50 per hour.", snapshot.text)
        self.assertEqual(snapshot.front_matter["act"], "ZZ-A-2025-7")
        self.assertEqual(snapshot.front_matter["sha256"], snapshot.entry.text_sha256)
        self.assertIsNone(snapshot.entry.taken_down)

    def test_the_statuses_that_version_2_adds(self) -> None:
        reader = fixture_mirror()
        for path, status in (
            ("ZZ/archives-act/3@2024-07-01.en.md", "annulled"),
            ("ZZ/archives-act/5@2024-07-01.en.md", "spent"),
        ):
            with self.subTest(status=status):
                snapshot = reader.read_snapshot(path)
                self.assertEqual(snapshot.front_matter["status"], status)
                self.assertEqual(snapshot.entry.fields["status"], status)


class FirstVersions(unittest.TestCase):
    """Parts and entries of the first versions, which the reader reads beside the new."""

    def test_the_whole_manifest_matches_its_hashes(self) -> None:
        self.assertEqual(first_versions_mirror().verify(), 10)

    def test_a_part_of_each_version(self) -> None:
        first = first_versions_mirror().part("ZZ")
        second = fixture_mirror().part("ZZ")
        assert first is not None
        assert second is not None
        self.assertEqual((first.snapshot_version, first.capture_files), (1, ()))
        self.assertEqual(second.snapshot_version, 2)
        self.assertEqual(
            [item.path for item in second.capture_files], ["manifest/ZZ/captures/03.jsonl"]
        )

    def test_every_snapshot_of_the_first_versions(self) -> None:
        reader = first_versions_mirror()
        self.assertEqual(len(FIRST_VERSIONS_SNAPSHOTS), 6)
        for path in FIRST_VERSIONS_SNAPSHOTS:
            with self.subTest(path=path):
                snapshot = reader.read_snapshot(path)
                self.assertEqual(snapshot.entry.path, path)
                self.assertIsNone(snapshot.entry.taken_down)
                self.assertNotIn("taken_down", snapshot.entry.fields)

    def test_the_same_text_in_both(self) -> None:
        first = first_versions_mirror().read_snapshot(WAGE)
        second = fixture_mirror().read_snapshot(WAGE)
        self.assertEqual(first.text, second.text)
        self.assertIsNone(second.entry.fields["taken_down"])

    def test_a_part_of_a_version_the_reader_does_not_read(self) -> None:
        data = (MARKERS / "manifest/ZZ.json").read_bytes()
        later = data.replace(b"texts-manifest-jurisdiction/3", b"texts-manifest-jurisdiction/4")
        with self.assertRaisesRegex(MirrorError, "is not a texts-manifest-jurisdiction/1 or"):
            mirror.parse_part(later, "manifest/ZZ.json")

    def test_a_part_with_the_lists_of_the_other_version(self) -> None:
        second = json.loads((FIXTURE / "manifest/ZZ.json").read_bytes())
        first = json.loads((FIRST_VERSIONS / "manifest/ZZ.json").read_bytes())
        cases = {
            "version 2 without its captures": {
                key: value for key, value in second.items() if key != "capture_files"
            },
            "version 1 with captures": {**first, "capture_files": []},
        }
        for name, value in cases.items():
            with self.subTest(case=name), self.assertRaisesRegex(MirrorError, "the keys are not"):
                mirror.parse_part(json.dumps(value).encode(), "test")

    def test_an_entry_read_as_the_other_version(self) -> None:
        second = entry_line(FIXTURE, WAGE)
        first = entry_line(FIRST_VERSIONS, WAGE)
        self.assertEqual(mirror.parse_snapshot_entry(second, "test", version=2).path, WAGE)
        self.assertEqual(mirror.parse_snapshot_entry(first, "test", version=1).path, WAGE)
        for value, version in ((second, 1), (first, 2)):
            with self.subTest(version=version), self.assertRaises(MirrorError):
                mirror.parse_snapshot_entry(value, "test", version=version)
        with self.assertRaisesRegex(MirrorError, "not a version it reads"):
            mirror.parse_snapshot_entry(second, "test", version=4)


class TakenDown(unittest.TestCase):
    def test_a_snapshot_taken_down_is_link_only(self) -> None:
        reader = fixture_mirror()
        entry = reader.snapshot_entry(TAKEN_DOWN)
        assert entry is not None
        self.assertEqual(entry.taken_down, TAKEN_DOWN_ON)
        self.assertTrue(entry.url.startswith("https://"))
        data = (FIXTURE / TAKEN_DOWN).read_bytes()
        self.assertTrue(data.endswith(b"\n---\n"))
        self.assertEqual(reader.verify_file(TAKEN_DOWN, data), [])
        with self.assertRaisesRegex(mirror.TakenDownError, f"taken down on {TAKEN_DOWN_ON}"):
            reader.read_snapshot(TAKEN_DOWN)

    def test_its_front_matter_still_gives_the_hash_of_the_text_it_held(self) -> None:
        entry = fixture_mirror().snapshot_entry(TAKEN_DOWN)
        assert entry is not None
        parts = mirror.split((FIXTURE / TAKEN_DOWN).read_bytes())
        fields, problems = mirror.parse_front_matter(parts.front_matter)
        self.assertEqual(problems, [])
        self.assertEqual(parts.text, b"")
        self.assertEqual(fields["sha256"], entry.text_sha256)
        self.assertNotEqual(entry.text_sha256, mirror.sha256(b""))

    def test_a_file_that_still_holds_its_text(self) -> None:
        data = (FIXTURE / TAKEN_DOWN).read_bytes() + b"The text.\n"
        problems = fixture_mirror().verify_file(TAKEN_DOWN, data)
        self.assertTrue(any("still holds a text" in problem for problem in problems))

    def test_a_text_gone_without_a_takedown(self) -> None:
        parts = mirror.split((FIXTURE / WAGE).read_bytes())
        problems = fixture_mirror().verify_file(WAGE, b"---\n" + parts.front_matter + b"---\n")
        self.assertTrue(any("the text's SHA-256" in problem for problem in problems))
        self.assertIn("the text is empty", problems)

    def test_a_day_that_is_not_a_date(self) -> None:
        value = entry_line(FIXTURE, TAKEN_DOWN)
        self.assertEqual(
            mirror.parse_snapshot_entry(value, "test", version=2).taken_down, TAKEN_DOWN_ON
        )
        for day in ("2026-02-30", "10 December 2026", 20261210):
            with self.subTest(day=day), self.assertRaises(MirrorError):
                mirror.parse_snapshot_entry({**value, "taken_down": day}, "test", version=2)


class Markers(unittest.TestCase):
    """Snapshots whose status is not-held, in parts of version 3."""

    def test_the_whole_manifest_matches_its_hashes(self) -> None:
        # 35 snapshot entries, 9 norm entries and 1 capture entry.
        self.assertEqual(len(MARKERS_SNAPSHOTS), 35)
        self.assertEqual(markers_mirror().verify(), 45)

    def test_a_part_of_version_3(self) -> None:
        part = markers_mirror().part("ZZ")
        assert part is not None
        self.assertEqual(part.snapshot_version, 3)
        self.assertEqual(
            [item.path for item in part.capture_files], ["manifest/ZZ/captures/03.jsonl"]
        )

    def test_an_entry_of_version_3_has_the_fields_of_version_2(self) -> None:
        value = entry_line(MARKERS, MARKER)
        self.assertEqual(set(value), set(entry_line(FIXTURE, WAGE)))
        entry = mirror.parse_snapshot_entry(value, "test", version=3)
        self.assertTrue(entry.marker)
        self.assertIsNone(entry.taken_down)

    def test_every_snapshot_reads_but_a_marker_or_a_text_taken_down(self) -> None:
        reader = markers_mirror()
        for path in MARKERS_SNAPSHOTS:
            with self.subTest(path=path):
                if path in (MARKER, LAST_MARKER):
                    with self.assertRaises(mirror.MarkerError):
                        reader.read_snapshot(path)
                elif path == TAKEN_DOWN:
                    with self.assertRaises(mirror.TakenDownError):
                        reader.read_snapshot(path)
                else:
                    self.assertFalse(reader.read_snapshot(path).entry.marker)

    def test_a_marker_between_two_wordings(self) -> None:
        reader = markers_mirror()
        entries = reader.snapshot_entries("ZZ", "archives-act/6")
        self.assertEqual(
            sorted((entry.version, entry.marker) for entry in entries),
            [("2024-07-01", False), ("2025-07-01", True), ("2026-01-01", False)],
        )
        before = reader.snapshot_entry(BEFORE_MARKER)
        assert before is not None
        marker = reader.next_version(before)
        assert marker is not None
        self.assertEqual((marker.path, marker.marker), (MARKER, True))
        after = reader.next_version(marker)
        assert after is not None
        self.assertEqual(after.path, AFTER_MARKER)
        self.assertIsNone(reader.next_version(after))
        self.assertEqual(
            reader.days_not_held(marker), "from 2025-07-01 until its next version, of 2026-01-01"
        )
        self.assertIn(b"10 crowns", reader.read_snapshot(BEFORE_MARKER).text)
        self.assertIn(b"12 crowns", reader.read_snapshot(AFTER_MARKER).text)
        message = (
            f"{MARKER}: it is a marker, with no text: the mirror holds no wording of the "
            "provision from 2025-07-01 until its next version, of 2026-01-01"
        )
        with self.assertRaisesRegex(mirror.MarkerError, f"^{message}$"):
            reader.read_snapshot(MARKER)

    def test_a_marker_as_the_last_version(self) -> None:
        reader = markers_mirror()
        marker = reader.snapshot_entry(LAST_MARKER)
        assert marker is not None
        self.assertTrue(marker.marker)
        self.assertIsNone(reader.next_version(marker))
        before = reader.snapshot_entry(BEFORE_LAST_MARKER)
        assert before is not None
        self.assertEqual(reader.next_version(before), marker)
        self.assertEqual(reader.days_not_held(marker), "from 2026-07-01 on")
        with self.assertRaisesRegex(mirror.MarkerError, "from 2026-07-01 on$"):
            reader.read_snapshot(LAST_MARKER)

    def test_a_marker_holds_no_title_and_no_text(self) -> None:
        reader = markers_mirror()
        for path in (MARKER, LAST_MARKER):
            with self.subTest(path=path):
                entry = reader.snapshot_entry(path)
                assert entry is not None
                data = (MARKERS / path).read_bytes()
                self.assertEqual(mirror.split(data).text, b"")
                self.assertEqual(entry.text_sha256, mirror.sha256(b""))
                self.assertIsNone(entry.fields["title"])
                self.assertEqual(entry.fields["status"], mirror.NOT_HELD)
                self.assertEqual(reader.verify_file(path, data), [])

    def test_a_marker_that_holds_a_text(self) -> None:
        data = (MARKERS / MARKER).read_bytes() + b"6. Fees\n"
        problems = markers_mirror().verify_file(MARKER, data)
        self.assertIn(
            "its manifest entry says it is a marker, whose status is not-held, but the file "
            "holds a text",
            problems,
        )
        self.assertTrue(any("the text's SHA-256" in problem for problem in problems))

    def test_only_not_held_makes_a_marker(self) -> None:
        value = entry_line(MARKERS, BEFORE_MARKER)
        self.assertFalse(mirror.parse_snapshot_entry(value, "test", version=3).marker)
        for status in ("in-force", "repealed", "annulled", "spent", "not-yet-in-force"):
            with self.subTest(status=status):
                entry = mirror.parse_snapshot_entry({**value, "status": status}, "test", version=3)
                self.assertFalse(entry.marker)

    def test_a_wording_whose_text_is_gone_is_not_a_marker(self) -> None:
        parts = mirror.split((MARKERS / BEFORE_MARKER).read_bytes())
        data = b"---\n" + parts.front_matter + b"---\n"
        problems = markers_mirror().verify_file(BEFORE_MARKER, data)
        self.assertTrue(any("the text's SHA-256" in problem for problem in problems))
        self.assertIn("the text is empty", problems)


class Captures(unittest.TestCase):
    def test_a_capture_made_after_the_import(self) -> None:
        reader = fixture_mirror()
        entry = reader.snapshot_entry(FRENCH)
        assert entry is not None
        self.assertEqual(entry.fields["capture"], "failed")
        raw = entry.fields["raw_sha256"]
        assert isinstance(raw, str)
        captures = reader.captures("ZZ", raw)
        self.assertEqual([capture.captured_at for capture in captures], ["2026-12-10T06:00:00Z"])
        self.assertTrue(captures[0].capture_url.startswith("https://web.archive.org/"))
        self.assertEqual(captures[0].url, "https://laws.zz.example/acts/2025/7/fr")

    def test_no_capture(self) -> None:
        reader = fixture_mirror()
        self.assertEqual(reader.captures("ZZ", "0" * 64), [])
        self.assertEqual(reader.captures("ES", "0" * 64), [])
        entry = first_versions_mirror().snapshot_entry(FRENCH)
        assert entry is not None
        raw = entry.fields["raw_sha256"]
        assert isinstance(raw, str)
        self.assertEqual(first_versions_mirror().captures("ZZ", raw), [])

    def test_a_capture_entry_with_a_field_missing(self) -> None:
        line = (FIXTURE / "manifest/ZZ/captures/03.jsonl").read_text().splitlines()[0]
        value = json.loads(line)
        self.assertEqual(mirror.parse_capture_entry(value, "test").jurisdiction, "ZZ")
        del value["captured_at"]
        with self.assertRaises(MirrorError):
            mirror.parse_capture_entry(value, "test")


class Tampering(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = owl_testing.copy_fixture(Path(self.folder.name) / "texts")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def test_a_changed_snapshot_text(self) -> None:
        target = self.root / WAGE
        target.write_bytes(target.read_bytes().replace(b"12.50", b"21.50"))
        reader = fixture_mirror(self.root)
        problems = reader.verify_file(WAGE, target.read_bytes())
        self.assertTrue(any("the file's SHA-256" in problem for problem in problems))
        self.assertTrue(any("the text's SHA-256" in problem for problem in problems))
        with self.assertRaises(MirrorError):
            reader.read_snapshot(WAGE)

    def test_a_changed_front_matter_field(self) -> None:
        path = "ZZ/wage-act/4@2026-01-01.en.md"
        data = (self.root / path).read_bytes().replace(b"tier: official", b"tier: secondary")
        problems = fixture_mirror(self.root).verify_file(path, data)
        self.assertTrue(any("front matter 'tier'" in problem for problem in problems))

    def test_a_changed_manifest(self) -> None:
        target = self.root / mirror.MANIFEST
        target.write_bytes(target.read_bytes().replace(b'"snapshots": 26', b'"snapshots": 27'))
        with self.assertRaisesRegex(MirrorError, "not .* as the pin says"):
            fixture_mirror(self.root).manifest()

    def test_a_changed_part(self) -> None:
        target = self.root / "manifest/ZZ.json"
        target.write_bytes(target.read_bytes() + b"\n")
        with self.assertRaisesRegex(MirrorError, "as listed"):
            fixture_mirror(self.root).part("ZZ")

    def test_a_changed_file_of_entries(self) -> None:
        target = self.root / "manifest/ZZ/snapshots/9e.jsonl"
        target.write_bytes(target.read_bytes().replace(b"Minimum wage", b"Maximum wage"))
        with self.assertRaisesRegex(MirrorError, "as listed"):
            fixture_mirror(self.root).snapshot_entries("ZZ", "wage-act/3")

    def test_a_changed_file_of_captures(self) -> None:
        target = self.root / "manifest/ZZ/captures/03.jsonl"
        target.write_bytes(target.read_bytes().replace(b"06:00:00Z", b"07:00:00Z"))
        with self.assertRaisesRegex(MirrorError, "as listed"):
            fixture_mirror(self.root).verify()

    def test_a_missing_snapshot_file(self) -> None:
        path = "ZZ/wage-act/5@2026-07-01.en.md"
        (self.root / path).unlink()
        with self.assertRaisesRegex(MirrorError, "missing"):
            fixture_mirror(self.root).read_snapshot(path)

    def test_a_path_that_climbs_out(self) -> None:
        with self.assertRaises(MirrorError):
            FolderSource(self.root).read("../texts/manifest.json")
        with self.assertRaises(MirrorError):
            fixture_mirror(self.root).snapshot_entry("/etc/passwd")

    def test_a_symbolic_link_is_not_read(self) -> None:
        outside = Path(self.folder.name) / "outside.md"
        outside.write_bytes(b"---\n")
        link = self.root / "ZZ/wage-act/9@2026-01-01.en.md"
        link.symlink_to(outside)
        self.assertIsNone(FolderSource(self.root).read("ZZ/wage-act/9@2026-01-01.en.md"))


class Fetch(unittest.TestCase):
    """The mirror fetched into a cache, from a git repository that holds the fixture."""

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        base = Path(self.folder.name)
        self.remote = owl_testing.init(base / "remote")
        owl_testing.copy_fixture(base / "files")
        files = {
            path.relative_to(base / "files").as_posix(): path.read_bytes()
            for path in (base / "files").rglob("*")
            if path.is_file()
        }
        self.commit = owl_testing.commit(self.remote, files, "add the fixture")
        self.cache = base / "cache"

    def tearDown(self) -> None:
        self.folder.cleanup()

    def test_fetch_read_and_verify(self) -> None:
        git_dir = mirror.cache_repository(self.cache, "lefttocodify/open-world-texts")
        source = mirror.fetch(git_dir, self.remote.as_uri(), self.commit)
        reader = Mirror(source, FIXTURE_MANIFEST_SHA256)
        self.assertEqual(reader.verify(), 40)
        for path in SNAPSHOTS:
            with self.subTest(path=path):
                if path == TAKEN_DOWN:
                    with self.assertRaises(mirror.TakenDownError):
                        reader.read_snapshot(path)
                else:
                    self.assertEqual(reader.read_snapshot(path).entry.path, path)
        self.assertTrue(mirror.has_commit(git_dir, self.commit))
        again = mirror.fetch(git_dir, "file:///nowhere", self.commit)
        self.assertEqual(again.read(mirror.MANIFEST), (FIXTURE / mirror.MANIFEST).read_bytes())

    def test_a_commit_the_remote_does_not_have(self) -> None:
        git_dir = mirror.cache_repository(self.cache, "lefttocodify/open-world-texts")
        with self.assertRaises(MirrorError):
            mirror.fetch(git_dir, self.remote.as_uri(), "1" * 40)

    def test_a_pin_that_names_another_manifest(self) -> None:
        git_dir = mirror.cache_repository(self.cache, "lefttocodify/open-world-texts")
        source = mirror.fetch(git_dir, self.remote.as_uri(), self.commit)
        with self.assertRaisesRegex(MirrorError, "as the pin says"):
            Mirror(source, "0" * 64).manifest()


class SnapshotPaths(unittest.TestCase):
    def test_parse(self) -> None:
        self.assertEqual(
            mirror.parse_snapshot_path("ZZ--harbour/wage-bylaw/2@2026-07-01.en.md"),
            SnapshotKey("ZZ/harbour", "wage-bylaw/2", "2026-07-01", "en"),
        )
        self.assertEqual(
            mirror.snapshot_path(SnapshotKey("US-WA/seattle", "smc/14.19.030", "2026-01-01", "en")),
            "US-WA--seattle/smc/14.19.030@2026-01-01.en.md",
        )

    def test_refuse(self) -> None:
        for path in (
            "manifest.json",
            "zz/wage-act/3@2026-01-01.en.md",
            "ZZ/wage-act/3@2026-02-30.en.md",
            "ZZ/wage-act/3@2026-01-01.EN.md",
            "ZZ/3@2026-01-01.en.md",
            "ZZ/Wage-act/3@2026-01-01.en.md",
        ):
            with self.subTest(path=path), self.assertRaises(MirrorError):
                mirror.parse_snapshot_path(path)


class FrontMatter(unittest.TestCase):
    def setUp(self) -> None:
        data = (FIXTURE / WAGE).read_bytes()
        self.parts = mirror.split(data)

    def test_a_real_file(self) -> None:
        fields, problems = mirror.parse_front_matter(self.parts.front_matter)
        self.assertEqual(problems, [])
        self.assertEqual(fields["provision"], "wage-act/3")
        self.assertIs(fields["authentic"], True)
        self.assertEqual(fields["norm"], 1)
        self.assertEqual(self.parts.text_line, 26)

    def test_problems(self) -> None:
        front = self.parts.front_matter.decode()
        cases = {
            "missing": front.replace("rank: statute\n", ""),
            "out of place": front.replace("tier: official\nlicence: cc-by-4.0\n", "").replace(
                "verification: ", "licence: cc-by-4.0\ntier: official\nverification: "
            ),
            "twice": front.replace("rank: statute\n", "rank: statute\nrank: statute\n"),
            "quoted bare": front.replace("status: in-force", 'status: "in-force"'),
            "space and no value": front.replace("requested_by:\n", "requested_by: \n"),
            "not a boolean": front.replace("authentic: true", "authentic: yes"),
            "not standard": front.replace('"Minimum wage"', '"Minimum\\u0020wage"'),
            "not a number": front.replace("extract: 1", "extract: one"),
        }
        for name, text in cases.items():
            with self.subTest(case=name):
                self.assertNotEqual(text, front)
                _, problems = mirror.parse_front_matter(text.encode())
                self.assertNotEqual(problems, [])

    def test_text_form(self) -> None:
        good = "3. Minimum wage\n\nThe minimum wage is 12.50 per hour.\n"
        self.assertEqual(mirror.text_problems(good.encode(), 1), [])
        for bad in (
            good.replace("\n", "\r\n"),
            good.replace("wage\n", "wage \n"),
            "﻿" + good,
            good + "\n",
            good.rstrip("\n"),
            good.replace("12.50", "Café"),
            "",
        ):
            with self.subTest(text=bad):
                self.assertNotEqual(mirror.text_problems(bad.encode(), 1), [])
        self.assertNotEqual(mirror.text_problems(good.encode(), 2), [])


class Entries(unittest.TestCase):
    def test_an_entry_with_a_field_of_the_wrong_type(self) -> None:
        entry = entry_line(FIXTURE, "ZZ/wage-act/5@2026-07-01.en.md")
        self.assertEqual(
            mirror.parse_snapshot_entry(entry, "test", version=2).version, "2026-07-01"
        )
        entry["extract"] = True
        with self.assertRaises(MirrorError):
            mirror.parse_snapshot_entry(entry, "test", version=2)
        del entry["extract"]
        with self.assertRaises(MirrorError):
            mirror.parse_snapshot_entry(entry, "test", version=2)


class Matching(unittest.TestCase):
    def test_white_space_counts_as_one_space(self) -> None:
        text = "3. Minimum wage\n\nThe minimum wage is\t12.50\u00a0per\u3000hour.\n"
        self.assertEqual(
            mirror.matching_form(text), "3. Minimum wage The minimum wage is 12.50 per hour."
        )
        self.assertTrue(mirror.occurs("Minimum wage The minimum wage", text))
        self.assertTrue(mirror.occurs(" wage\r\nThe ", text))

    def test_a_quote_is_compared_in_normal_form_c(self) -> None:
        self.assertTrue(
            mirror.occurs("texte est invente\u0301 pour", "Ce texte est invent\u00e9 pour")
        )

    def test_nothing_else_is_folded(self) -> None:
        text = "The minimum wage is 12.50 per hour."
        for quote in ("the minimum wage", "12,50", "per hour!", "\ufb01ve"):
            with self.subTest(quote=quote):
                self.assertFalse(mirror.occurs(quote, text))
        self.assertFalse(mirror.occurs("wage\u200bis", "wage is"))

    def test_byte_order_marks_go_only_at_the_start(self) -> None:
        self.assertEqual(mirror.matching_form("\ufeff\ufeffa\ufeffb"), "a\ufeffb")

    def test_an_empty_quote_occurs_nowhere(self) -> None:
        for quote in ("", " \n\t"):
            with self.subTest(quote=quote):
                self.assertFalse(mirror.occurs(quote, "any text"))

    def test_a_surrogate_has_no_matching_form(self) -> None:
        self.assertIsNone(mirror.matching_form("a\ud800b"))
        self.assertFalse(mirror.occurs("a", "a\ud800b"))
        self.assertFalse(mirror.occurs("a\udfff", "a"))


if __name__ == "__main__":
    unittest.main()
