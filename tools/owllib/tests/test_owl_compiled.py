"""Tests for reading the compiled package as data: what is compared with main's build."""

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


class LibraryFolder(unittest.TestCase):
    """The library folder holds only the package's compiled files, which the replay checks."""

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = Path(self.folder.name) / "package"
        self.library = self.root / compiled.LIBRARY
        for name in ("OWL/Core.olean", "OWL/Core.trace", "OWL/World/ZZ/Cells/A/Encoding.olean"):
            write(self.library / name, b"compiled")
        self.outside = Path(self.folder.name) / "outside"
        write(self.outside / "Lemmas.olean", b"compiled elsewhere")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def problems(self) -> list[str]:
        return compiled.library_problems(self.root)

    def test_the_packages_own_files_pass(self) -> None:
        self.assertEqual(self.problems(), [])

    def test_anything_beside_the_package_at_the_top_is_named(self) -> None:
        write(self.library / "Init/Prelude.olean", b"a module named like Lean's own")
        write(self.library / "Evil.olean", b"a module the replay would not check")
        write(self.library / "OWL.olean", b"a module named like the package")
        (self.library / "Lemmas").symlink_to(self.outside, target_is_directory=True)
        library = compiled.LIBRARY
        self.assertEqual(
            self.problems(),
            [
                f"{library}/{name}: not the package's OWL folder, so the kernel replay would "
                "not check it"
                for name in ("Evil.olean", "Init", "Lemmas", "OWL.olean")
            ],
        )

    def test_a_link_or_a_pipe_in_the_package_is_named_not_followed(self) -> None:
        cells = self.library / "OWL/World/ZZ/Cells"
        (cells / "Linked").symlink_to(self.outside, target_is_directory=True)
        (cells / "A/Lemmas.olean").symlink_to(self.outside / "Lemmas.olean")
        os.mkfifo(cells / "A/Pipe.olean")
        self.assertEqual(
            self.problems(),
            [
                f"{compiled.LIBRARY}/OWL/World/ZZ/Cells/{name}: neither a plain file nor a folder"
                for name in ("A/Lemmas.olean", "A/Pipe.olean", "Linked")
            ],
        )

    def test_the_package_folder_itself_may_not_be_a_link(self) -> None:
        (self.library / "OWL").rename(self.outside / "OWL")
        (self.library / "OWL").symlink_to(self.outside / "OWL", target_is_directory=True)
        self.assertEqual(
            self.problems(), [f"{compiled.LIBRARY}/OWL: neither a plain file nor a folder"]
        )

    def test_a_library_folder_reached_through_a_link_is_refused(self) -> None:
        build = self.root / ".lake/build"
        build.rename(self.outside / "build")
        build.symlink_to(self.outside / "build", target_is_directory=True)
        self.assertEqual(self.problems(), [".lake/build: not a folder"])

    def test_a_missing_library_folder_is_named(self) -> None:
        empty = Path(self.folder.name) / "empty"
        empty.mkdir()
        self.assertEqual(compiled.library_problems(empty), [".lake: missing"])


class Planned(unittest.TestCase):
    """A build of part of the package must compile exactly what its plan lists."""

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = Path(self.folder.name)
        self.listed = ["OWL/Core.lean", "OWL/World/ES/Cells/A/reviews/97/Cases.lean"]
        for source in self.listed:
            write(self.root / compiled.compiled_file(source), b"compiled")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def test_a_compiled_file_is_named_after_its_source(self) -> None:
        self.assertEqual(
            compiled.compiled_file("OWL/World/ES/Cells/A/reviews/97/Cases.lean"),
            compiled.LIBRARY / "OWL/World/ES/Cells/A/reviews/97/Cases.olean",
        )

    def test_exactly_the_listed_modules_pass(self) -> None:
        write(self.root / compiled.LIBRARY / "OWL/Core.ilean", b"Lake's index")
        write(self.root / compiled.LIBRARY / "OWL/Core.olean.hash", b"Lake's hash")
        self.assertEqual(compiled.plan_problems(self.root, self.listed), [])

    def test_a_listed_module_with_no_compiled_file_is_named(self) -> None:
        listed = [*self.listed, "OWL/World/ZZ/Cells/B/Encoding.lean"]
        self.assertEqual(
            compiled.plan_problems(self.root, listed),
            [
                f"{compiled.LIBRARY}/OWL/World/ZZ/Cells/B/Encoding.olean: missing, so the build "
                "left out OWL/World/ZZ/Cells/B/Encoding.lean, which its plan lists"
            ],
        )

    def test_a_compiled_module_the_plan_does_not_list_is_named(self) -> None:
        write(self.root / compiled.LIBRARY / "OWL/World/ZZ/Cells/B/Local.olean", b"stray")
        self.assertEqual(
            compiled.plan_problems(self.root, self.listed),
            [
                f"{compiled.LIBRARY}/OWL/World/ZZ/Cells/B/Local.olean: compiled for "
                "OWL/World/ZZ/Cells/B/Local.lean, which the build's plan does not list"
            ],
        )

    def test_the_audits_compiled_modules_are_outside_the_rule(self) -> None:
        write(self.root / compiled.LIBRARY / "OWL/Audit/Lint.olean", b"the audit's")
        self.assertEqual(compiled.plan_problems(self.root, self.listed), [])
        listed = [*self.listed, "OWL/Audit/Main.lean"]
        self.assertEqual(len(compiled.plan_problems(self.root, listed)), 1)


if __name__ == "__main__":
    unittest.main()
