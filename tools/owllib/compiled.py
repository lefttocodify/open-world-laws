"""The package's compiled files, read as data after a build that may have run code.

The Lean job re-checks what the build wrote with programs the build could not
reach. This module tells it, from files alone, whether the build's library
folder holds only the package's own compiled files, which the kernel replay
checks, and whether the compiled files of Core and the topics are byte for byte
those of another build, `main`'s, for a pull request that does not change them.

After a build of part of the package, it also tells whether the build compiled
exactly the modules its plan lists (owllib.buildplan): a compiled file for each,
and none for a module the plan does not list, the audit's aside (`plan_problems`).

It never follows a link and never opens anything but a plain file. A link, a
pipe or a device where a compiled file should be is reported, not read.
"""

from __future__ import annotations

import hashlib
import stat
from collections.abc import Sequence
from pathlib import Path

# The folder of the package's sources and, under LIBRARY, of its compiled files.
SOURCES = "OWL"
# Where Lake writes the compiled files, from the package root.
LIBRARY = Path(".lake") / "build" / "lib" / "lean"
# The compiled files of Core and the topics, as paths under LIBRARY.
LIBRARY_PREFIXES = ("OWL/Core.", "OWL/Core/", "OWL/Topics/")
LIBRARY_FOLDERS = ("OWL/Core", "OWL/Topics")
# What Lake writes beside a compiled file for its own use: the record of a build,
# a file's hash, and the index the editor reads. Lean never reads them when it
# loads a module, and the record of a build names the folder it ran in.
BOOKKEEPING = (".trace", ".hash", ".ilean")


def in_library(name: str) -> bool:
    """Say whether a path under LIBRARY belongs to Core or the topics."""
    return name in LIBRARY_FOLDERS or name.startswith(LIBRARY_PREFIXES)


def library_digests(library: Path) -> tuple[dict[str, str], list[str]]:
    """Return the SHA-256 of every compiled file of Core and the topics under `library`.

    Paths are relative to `library`. Lake's own files beside them are left out.
    The second list names what is neither a plain file nor a folder there.
    """
    digests: dict[str, str] = {}
    strange: list[str] = []

    def visit(path: Path, name: str) -> None:
        mode = path.lstat().st_mode
        if stat.S_ISDIR(mode):
            for child in sorted(path.iterdir()):
                visit(child, f"{name}/{child.name}")
        elif not stat.S_ISREG(mode):
            strange.append(name)
        elif not name.endswith(BOOKKEEPING):
            digests[name] = hashlib.sha256(path.read_bytes()).hexdigest()

    top = library / SOURCES
    try:
        top_mode = top.lstat().st_mode
    except FileNotFoundError:
        return digests, strange
    if not stat.S_ISDIR(top_mode):
        return digests, [SOURCES]
    for child in sorted(top.iterdir()):
        name = f"{SOURCES}/{child.name}"
        if in_library(name):
            visit(child, name)
    return digests, strange


def library_problems(root: Path) -> list[str]:
    """Say what in the library folder of the package at `root` is not the package's own.

    LIBRARY under `root`, and each folder on the way to it, must be a folder, not a
    link. At its top it may hold only SOURCES, a folder. Anything else there, such
    as a folder `Init` or a compiled file, is a module that the kernel replay would
    not check. Below, everything must be a plain file or a folder: a link, a pipe
    or a device is named and not followed. Each problem names a path under `root`.
    """
    problems: list[str] = []

    def visit(path: Path) -> None:
        mode = path.lstat().st_mode
        if stat.S_ISDIR(mode):
            for child in sorted(path.iterdir()):
                visit(child)
        elif not stat.S_ISREG(mode):
            problems.append(f"{path.relative_to(root)}: neither a plain file nor a folder")

    library = root
    for part in LIBRARY.parts:
        library /= part
        try:
            mode = library.lstat().st_mode
        except FileNotFoundError:
            return [f"{library.relative_to(root)}: missing"]
        if not stat.S_ISDIR(mode):
            return [f"{library.relative_to(root)}: not a folder"]
    for child in sorted(library.iterdir()):
        if child.name == SOURCES:
            visit(child)
        else:
            problems.append(
                f"{child.relative_to(root)}: not the package's {SOURCES} folder, so the kernel "
                "replay would not check it"
            )
    return problems


def library_differences(main: Path, staged: Path) -> list[str]:
    """Say where the compiled Core and topics under `staged` are not those under `main`.

    Both are LIBRARY folders. Each problem names a path under LIBRARY.
    """
    ours, _ = library_digests(main)
    theirs, strange = library_digests(staged)
    problems = [f"{LIBRARY / name}: not a plain file" for name in strange]
    for name in sorted(ours.keys() | theirs.keys()):
        path = LIBRARY / name
        if name not in theirs:
            problems.append(f"{path}: in main's build, missing from the pull request's")
        elif name not in ours:
            problems.append(f"{path}: written by the pull request's build, not in main's")
        elif ours[name] != theirs[name]:
            problems.append(f"{path}: differs from main's build")
    return problems


# The audit's own modules: compiled for its program, and never replayed or listed.
AUDIT_SOURCES = f"{SOURCES}/Audit/"
COMPILED = ".olean"


def compiled_file(source: str) -> Path:
    """Return a module's compiled file under LIBRARY, from its source path."""
    return LIBRARY / f"{source.removesuffix('.lean')}{COMPILED}"


def compiled_sources(root: Path) -> list[str]:
    """Return the source path of every module compiled under `root`, the audit's aside, sorted.

    A module is compiled when LIBRARY holds its `.olean` file. Links to folders
    are not followed.
    """
    found: list[str] = []
    library = root / LIBRARY

    def visit(path: Path) -> None:
        mode = path.lstat().st_mode
        if stat.S_ISDIR(mode):
            for child in sorted(path.iterdir()):
                visit(child)
        elif path.name.endswith(COMPILED):
            name = path.relative_to(library).as_posix()
            found.append(f"{name.removesuffix(COMPILED)}.lean")

    top = library / SOURCES
    if top.is_dir() and not top.is_symlink():
        visit(top)
    return sorted(source for source in found if not source.startswith(AUDIT_SOURCES))


def plan_problems(root: Path, modules: Sequence[str]) -> list[str]:
    """Say where the modules compiled under `root` are not exactly those a plan lists.

    Each listed module must have its compiled file, the audit's too; and every
    compiled module outside the audit must be listed. Each problem names a path
    under `root`.
    """
    listed = set(modules)
    problems = [
        f"{compiled_file(source)}: missing, so the build left out {source}, which its plan lists"
        for source in sorted(listed)
        if not (root / compiled_file(source)).is_file()
    ]
    problems += [
        f"{compiled_file(source)}: compiled for {source}, which the build's plan does not list"
        for source in compiled_sources(root)
        if source not in listed
    ]
    return problems
