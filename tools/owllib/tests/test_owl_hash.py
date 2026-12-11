"""Tests for the hash check, against the mirror fixture and changed copies of it."""

from __future__ import annotations

import hashlib
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import checks
from owllib.checks import hashes
from owllib.checks.base import FAILED, Context, Outcome
from owllib.gitdata import Repository
from owllib.tests import owl_testing

ROOT = owl_testing.TOOLS.parent
SNAPSHOT = "ZZ/wage-act/3@2026-01-01.en.md"


class HashTest(unittest.TestCase):
    """A copy of a mirror fixture, `texts`, read at its pin, `pinned`."""

    texts = owl_testing.FIXTURE
    pinned = owl_testing.FIXTURE_PIN

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.mirror = owl_testing.copy_fixture(Path(self.folder.name) / "texts", self.texts)

    def tearDown(self) -> None:
        self.folder.cleanup()

    def check(self, *snapshots: str) -> Outcome:
        head = Repository(ROOT).resolve("HEAD")
        context = Context(
            ROOT,
            Repository(ROOT),
            head,
            head,
            snapshots=snapshots,
            mirror_folder=self.mirror,
            pinned=self.pinned,
        )
        return checks.run(context, ["hash"])[0]


class Hash(HashTest):
    def test_every_snapshot_of_the_fixture(self) -> None:
        result = self.check(*owl_testing.SNAPSHOTS)
        self.assertTrue(result.passed, result.problems)
        self.assertEqual(result.notes, ("30 snapshots match the pinned mirror's manifest",))

    def test_a_snapshot_taken_down_matches_without_its_text(self) -> None:
        self.assertTrue(self.check(owl_testing.TAKEN_DOWN).passed)
        target = self.mirror / owl_testing.TAKEN_DOWN
        target.write_bytes(target.read_bytes() + b"The text, put back.\n")
        result = self.check(owl_testing.TAKEN_DOWN)
        self.assertEqual(result.status, FAILED)
        self.assertTrue(any("still holds a text" in problem for problem in result.problems))

    def test_no_snapshot_named(self) -> None:
        result = self.check()
        self.assertTrue(result.passed)
        self.assertIn("manifest matches the pin", result.notes[0])

    def test_a_changed_snapshot_is_rejected(self) -> None:
        target = self.mirror / SNAPSHOT
        target.write_bytes(target.read_bytes().replace(b"12.50", b"13.50"))
        result = self.check(SNAPSHOT)
        self.assertEqual(result.status, FAILED)
        self.assertTrue(any("the file's SHA-256" in problem for problem in result.problems))
        self.assertTrue(any("the text's SHA-256" in problem for problem in result.problems))

    def test_a_snapshot_with_its_hash_changed_to_match(self) -> None:
        target = self.mirror / SNAPSHOT
        data = target.read_bytes().replace(b"12.50", b"13.50")
        text = data.split(b"\n---\n", 1)[1]
        old = hashlib.sha256((owl_testing.FIXTURE / SNAPSHOT).read_bytes().split(b"\n---\n", 1)[1])
        target.write_bytes(
            data.replace(old.hexdigest().encode(), hashlib.sha256(text).hexdigest().encode())
        )
        result = self.check(SNAPSHOT)
        self.assertEqual(result.status, FAILED)
        self.assertTrue(any("manifest entry gives" in problem for problem in result.problems))

    def test_a_snapshot_the_mirror_does_not_hold(self) -> None:
        result = self.check("ZZ/wage-act/3@2030-01-01.en.md")
        self.assertIn("not in the pinned mirror's manifest", result.problems[0])

    def test_a_path_that_is_not_a_snapshot(self) -> None:
        for path in ("../etc/passwd", "manifest.json", "ZZ/wage-act/3.md"):
            with self.subTest(path=path):
                self.assertEqual(self.check(path).status, FAILED)

    def test_a_snapshot_missing_from_the_source(self) -> None:
        (self.mirror / SNAPSHOT).unlink()
        self.assertIn("missing from", self.check(SNAPSHOT).problems[0])

    def test_a_manifest_that_is_not_the_pinned_one(self) -> None:
        target = self.mirror / "manifest.json"
        target.write_bytes(target.read_bytes() + b" ")
        result = self.check()
        self.assertEqual(result.status, FAILED)
        self.assertIn("as the pin says", result.problems[0])

    def test_the_check_is_registered(self) -> None:
        self.assertIs(checks.CHECKS["hash"].run, hashes.check)


class Markers(HashTest):
    texts = owl_testing.MARKERS
    pinned = owl_testing.MARKERS_PIN

    def test_every_snapshot_of_the_fixture_with_markers(self) -> None:
        result = self.check(*owl_testing.MARKERS_SNAPSHOTS)
        self.assertTrue(result.passed, result.problems)
        self.assertEqual(result.notes, ("40 snapshots match the pinned mirror's manifest",))

    def test_a_marker_matches_without_a_text(self) -> None:
        for path in (owl_testing.MARKER, owl_testing.LAST_MARKER):
            with self.subTest(path=path):
                self.assertTrue(self.check(path).passed)
        target = self.mirror / owl_testing.MARKER
        target.write_bytes(target.read_bytes() + b"6. Fees\n")
        result = self.check(owl_testing.MARKER)
        self.assertEqual(result.status, FAILED)
        self.assertTrue(any("but the file holds a text" in problem for problem in result.problems))


if __name__ == "__main__":
    unittest.main()
