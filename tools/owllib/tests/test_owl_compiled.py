"""Tests for reading the compiled package as data: what the kernel replays, what is compared."""

from __future__ import annotations

import os
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))


from owllib import compiled


def write(path: Path, data: bytes = b"") -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)


class Roots(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = Path(self.folder.name)

    def tearDown(self) -> None:
        self.folder.cleanup()

    def test_every_module_but_the_audit_is_under_one_root(self) -> None:
        for name in (
            "OWL/Core.lean",
            "OWL/Core/Date.lean",
            "OWL/Topics/Labor/MinimumWage/V1.lean",
            "OWL/World/ZZ/Cells/LaborMinimumWage/Encoding.lean",
            "OWL/Queries/AgeOfMajority.lean",
            "OWL/Audit/Main.lean",
            "OWL/Audit.lean",
        ):
            write(self.root / name)
        self.assertEqual(
            compiled.checked_roots(self.root),
            ["OWL.Core", "OWL.Queries", "OWL.Topics", "OWL.World"],
        )

    def test_a_folder_without_lean_files_is_no_root(self) -> None:
        write(self.root / "OWL/Core.lean")
        write(self.root / "OWL/Notes/README.md")
        self.assertEqual(compiled.checked_roots(self.root), ["OWL.Core"])

    def test_links_are_not_followed(self) -> None:
        write(self.root / "elsewhere/Evil.lean")
        write(self.root / "OWL/Core.lean")
        (self.root / "OWL/Linked").symlink_to(self.root / "elsewhere")
        (self.root / "OWL/Evil.lean").symlink_to(self.root / "elsewhere/Evil.lean")
        self.assertEqual(compiled.checked_roots(self.root), ["OWL.Core"])

    def test_no_sources_no_roots(self) -> None:
        self.assertEqual(compiled.checked_roots(self.root), [])


class Library(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        place = Path(self.folder.name)
        self.main, self.staged = place / "main", place / "staged"
        for library in (self.main, self.staged):
            for name in (
                "OWL/Core.olean",
                "OWL/Core/Date.olean",
                "OWL/Topics/Labor/MinimumWage/V1.olean",
            ):
                write(library / name, f"compiled {name}".encode())
            write(library / "OWL/World/ZZ/Cells/A/Encoding.olean", b"a cell")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def test_core_and_the_topics_are_read_and_nothing_else(self) -> None:
        digests, strange = compiled.library_digests(self.main)
        self.assertEqual(
            sorted(digests),
            ["OWL/Core.olean", "OWL/Core/Date.olean", "OWL/Topics/Labor/MinimumWage/V1.olean"],
        )
        self.assertEqual(strange, [])

    def test_the_same_build_has_no_differences(self) -> None:
        write(self.staged / "OWL/World/ZZ/Cells/A/Encoding.olean", b"another cell")
        self.assertEqual(compiled.library_differences(self.main, self.staged), [])

    def test_lakes_own_files_are_not_compared(self) -> None:
        for name in ("OWL/Core.trace", "OWL/Core.olean.hash", "OWL/Core.ilean"):
            write(self.main / name, b"main")
            write(self.staged / name, b"the pull request")
        self.assertEqual(compiled.library_differences(self.main, self.staged), [])

    def test_every_part_lean_can_load_is_compared(self) -> None:
        for name in ("OWL/Core/Date.olean.private", "OWL/Core/Date.ir"):
            write(self.staged / name, b"added")
        write(self.staged / "OWL/Core/Date.olean", b"changed")
        (self.staged / "OWL/Topics/Labor/MinimumWage/V1.olean").unlink()
        library = compiled.LIBRARY
        self.assertEqual(
            compiled.library_differences(self.main, self.staged),
            [
                f"{library}/OWL/Core/Date.ir: written by the pull request's build, not in main's",
                f"{library}/OWL/Core/Date.olean: differs from main's build",
                f"{library}/OWL/Core/Date.olean.private: written by the pull request's build, "
                "not in main's",
                f"{library}/OWL/Topics/Labor/MinimumWage/V1.olean: in main's build, missing from "
                "the pull request's",
            ],
        )

    def test_a_link_is_reported_not_read(self) -> None:
        target = self.staged / "OWL/Core/Date.olean"
        target.unlink()
        target.symlink_to(self.main / "OWL/Core/Date.olean")
        problems = compiled.library_differences(self.main, self.staged)
        self.assertIn(f"{compiled.LIBRARY}/OWL/Core/Date.olean: not a plain file", problems)
        os.mkfifo(self.staged / "OWL/Core/Pipe.olean")
        self.assertIn(
            f"{compiled.LIBRARY}/OWL/Core/Pipe.olean: not a plain file",
            compiled.library_differences(self.main, self.staged),
        )


if __name__ == "__main__":
    unittest.main()
