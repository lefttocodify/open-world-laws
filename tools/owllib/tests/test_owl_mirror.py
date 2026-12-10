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
from owllib.tests.owl_testing import FIXTURE, FIXTURE_MANIFEST_SHA256, SNAPSHOTS


def fixture_mirror(root: Path = FIXTURE) -> Mirror:
    return Mirror(FolderSource(root), FIXTURE_MANIFEST_SHA256)


class Fixture(unittest.TestCase):
    def test_the_fixture_is_the_pinned_manifest(self) -> None:
        manifest = (FIXTURE / mirror.MANIFEST).read_bytes()
        self.assertEqual(mirror.sha256(manifest), FIXTURE_MANIFEST_SHA256)

    def test_the_whole_manifest_matches_its_hashes(self) -> None:
        self.assertEqual(fixture_mirror().verify(), 10)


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
            [("ZZ", "ZZ", 5, 4), ("ZZ/harbour", "ZZ--harbour", 1, 0)],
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
        self.assertEqual(entry.path, "ZZ/wage-act/3@2026-01-01.fr.md")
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
        snapshot = fixture_mirror().read_snapshot("ZZ/wage-act/3@2026-01-01.en.md")
        self.assertIn(b"The minimum wage is 12.50 per hour.", snapshot.text)
        self.assertEqual(snapshot.front_matter["act"], "ZZ-A-2025-7")
        self.assertEqual(snapshot.front_matter["sha256"], snapshot.entry.text_sha256)


class Tampering(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = owl_testing.copy_fixture(Path(self.folder.name) / "texts")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def test_a_changed_snapshot_text(self) -> None:
        path = "ZZ/wage-act/3@2026-01-01.en.md"
        target = self.root / path
        target.write_bytes(target.read_bytes().replace(b"12.50", b"21.50"))
        reader = fixture_mirror(self.root)
        problems = reader.verify_file(path, target.read_bytes())
        self.assertTrue(any("the file's SHA-256" in problem for problem in problems))
        self.assertTrue(any("the text's SHA-256" in problem for problem in problems))
        with self.assertRaises(MirrorError):
            reader.read_snapshot(path)

    def test_a_changed_front_matter_field(self) -> None:
        path = "ZZ/wage-act/4@2026-01-01.en.md"
        data = (self.root / path).read_bytes().replace(b"tier: official", b"tier: secondary")
        problems = fixture_mirror(self.root).verify_file(path, data)
        self.assertTrue(any("front matter 'tier'" in problem for problem in problems))

    def test_a_changed_manifest(self) -> None:
        target = self.root / mirror.MANIFEST
        target.write_bytes(target.read_bytes().replace(b'"snapshots": 5', b'"snapshots": 6'))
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
        link = self.root / "ZZ/wage-act/6@2026-01-01.en.md"
        link.symlink_to(outside)
        self.assertIsNone(FolderSource(self.root).read("ZZ/wage-act/6@2026-01-01.en.md"))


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
        self.assertEqual(reader.verify(), 10)
        for path in SNAPSHOTS:
            with self.subTest(path=path):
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
        data = (FIXTURE / SNAPSHOTS[0]).read_bytes()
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
        line = (FIXTURE / "manifest/ZZ/snapshots/91.jsonl").read_text().splitlines()[0]
        entry = json.loads(line)
        entry["extract"] = True
        with self.assertRaises(MirrorError):
            mirror.parse_snapshot_entry(entry, "test")
        del entry["extract"]
        with self.assertRaises(MirrorError):
            mirror.parse_snapshot_entry(entry, "test")


if __name__ == "__main__":
    unittest.main()
