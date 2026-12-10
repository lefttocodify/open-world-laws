"""The package's compiled files, read as data after a build that may have run code.

The Lean job re-checks what the build wrote with programs the build could not
reach. This module gives it two things, from files alone:

- the modules Lean's kernel replays: every module under OWL/ except the audit's
  own, named by the folders and files directly under OWL/, as `leanchecker`
  takes them. They come from the sources, so a cell added to a folder is
  replayed with no list to change.
- whether the compiled files of Core and the topics are byte for byte those of
  another build, `main`'s, for a pull request that does not change them.

It never follows a link and never opens anything but a plain file. A link, a
pipe or a device where a compiled file should be is reported, not read.
"""

from __future__ import annotations

import hashlib
import os
import stat
from pathlib import Path

SOURCES = "OWL"
AUDIT = "Audit"
# Where Lake writes the compiled files, from the package root.
LIBRARY = Path(".lake") / "build" / "lib" / "lean"
# The compiled files of Core and the topics, as paths under LIBRARY.
LIBRARY_PREFIXES = ("OWL/Core.", "OWL/Core/", "OWL/Topics/")
LIBRARY_FOLDERS = ("OWL/Core", "OWL/Topics")
# What Lake writes beside a compiled file for its own use: the record of a build,
# a file's hash, and the index the editor reads. Lean never reads them when it
# loads a module, and the record of a build names the folder it ran in.
BOOKKEEPING = (".trace", ".hash", ".ilean")


def checked_roots(root: Path) -> list[str]:
    """Return the module names whose modules Lean's kernel replays, from the sources.

    Each is a folder or a `.lean` file directly under OWL/, other than the audit's,
    such as `OWL.Core` or `OWL.World`; `leanchecker` replays every compiled module
    whose name starts with one of them. Links are not followed.
    """
    folder = root / SOURCES
    if not folder.is_dir() or folder.is_symlink():
        return []
    found: set[str] = set()
    for entry in os.scandir(folder):
        name = entry.name.removesuffix(".lean")
        if name == AUDIT:
            continue
        folder_of_modules = entry.is_dir(follow_symlinks=False) and any(
            Path(entry.path).rglob("*.lean")
        )
        module = entry.is_file(follow_symlinks=False) and entry.name.endswith(".lean")
        if folder_of_modules or module:
            found.add(f"{SOURCES}.{name}")
    return sorted(found)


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
