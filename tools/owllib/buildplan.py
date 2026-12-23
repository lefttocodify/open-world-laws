"""What a pull request's build compiles: the modules its change can affect.

A build of the whole package takes most of a Lean job's time, and most pull
requests change one cell or one topic. This module plans a build of what a change
can affect, from three things: the paths that differ between the base and the
head, the modules each Lean file of the head imports, as `owl-audit imports`
reads them from the headers, and the table of paths below.

- A path in FULL_FILES or FULL_FOLDERS, or one the table does not know, makes
  the build whole, as before: Lake's configuration, the toolchain, the image, the
  workflows, the tooling the jobs run, the audit program, and the files the
  export reads for every cell.
- texts-pin.toml, the pin of the text mirror, builds Core and the topics and
  marks no cell. No compiled file depends on it: the export reads the mirror only
  when it runs. What a move of the pin can change, the checks read instead: the
  check stage and the verdict read every quote, review, registry entry and
  snapshot entry at the new pin, and the hash check reads the move itself
  (owllib.pinmove).
- A Lean file under OWL/ is a module. A module is changed when its bytes differ
  between the base and the head, or when only one of them holds it. The affected
  modules are the changed ones and every module of the head that imports one,
  directly or through other modules, whether it imports a module the head still
  holds or one the change removed.
- A cell is marked when one of its modules is affected, when a file of its folder
  that the export reads for the cell's file changed (cell.toml, NOTES.md and each
  review's review.toml), or when the jurisdiction.toml of its place changed. A
  marked cell is built whole, Local, Encoding, Cases and every review's Cases, and
  the export writes its file.
- Every other path the table knows builds nothing: the documents, the brand, the
  templates, the skills, the probes, and the files of a place or a review that
  the export does not read for a cell's file.

The build compiles Core and the topics, always, and the targets: the affected
modules the head holds and the modules of every marked cell. The modules it must
compile are the targets, Core and the topics, and every module they import. The
re-check requires a compiled file for each of them and for no other module, the
audit's aside, so that it reads exactly what the plan meant to build. A listed
module outside OWL/Audit/ may not import an audit module, which the kernel replay
leaves out (`audit_imports`).

The plan is written to a folder as plan.json, with every list; modules.txt, the
modules the build must compile, one source path a line, which the audit
program's kernel, axioms and code commands read with --modules; and cells.txt,
the folders of the marked cells, which the export of given cells reads.
"""

from __future__ import annotations

import json
import re
import stat
from collections.abc import Iterable, Mapping, Sequence
from dataclasses import dataclass
from pathlib import Path

from owllib.checks.base import counted
from owllib.gitdata import REGULAR, Repository

SOURCES = "OWL"
AUDIT = "OWL/Audit/"
TOPICS = "OWL/Topics/"
CORE = "OWL/Core.lean"
IMPORTS_SCHEMA = "imports/1"
PLAN_SCHEMA = "build-plan/1"
PLAN_FILE = "plan.json"
IMPORTS_FILE = "imports.json"
MODULES_FILE = "modules.txt"
CELLS_FILE = "cells.txt"
SHOWN = 20
"""How many names the log and the run summary show of a list, before a count."""

# Each file whose change makes the build whole, and why.
FULL_FILES: Mapping[str, str] = {
    "lakefile.toml": "Lake's configuration",
    "lakefile.lean": "Lake's configuration",
    "lake-manifest.json": "Lake's list of packages",
    "lean-toolchain": "the Lean toolchain",
    "Dockerfile": "the build image",
    ".dockerignore": "the build image",
    "tools/currencies.toml": "the currencies, which the export reads for every cell",
    "tools/points.toml": "the formula of the points, which the whole export reads",
}
# Each folder whose files make the build whole when one changes, and why.
FULL_FOLDERS: Mapping[str, str] = {
    ".github/workflows/": "a workflow",
    AUDIT: "the audit program, which reads, checks and exports the build",
    "tools/ci/": "the CI tooling the jobs run",
    "tools/owllib/": "the CI tooling the jobs run",
    "tools/schemas/": "the contracts the export's files are checked against",
}
UNKNOWN = "a path the plan does not know"
PIN_FILE = "texts-pin.toml"
PIN_WHY = "the pin of the text mirror, which the checks read every quote at"
# Files and folders whose change builds nothing, and the suffix of documents,
# which build nothing either, unless a rule above takes them first.
NO_BUILD_FILES = frozenset(
    {
        "LICENSE",
        "LICENSE-DATA",
        "NOTICE",
        "CITATION.cff",
        ".github/CODEOWNERS",
        ".github/dependabot.yml",
        ".github/labels.yml",
    }
)
NO_BUILD_FOLDERS = (
    "docs/",
    "skills/",
    "brand/",
    "templates/",
    "probes/",
    ".github/ISSUE_TEMPLATE/",
    ".github/PULL_REQUEST_TEMPLATE/",
)
NO_BUILD_SUFFIX = ".md"

# A cell's folder: a place's folder under OWL/World/, then Cells/ and the cell's.
CELL_RE = re.compile(r"(?P<cell>OWL/World/(?:[^/]+/)+?Cells/[^/]+)/.+")
# The files of a cell's folder that the export reads for the cell's file.
CELL_DATA_RE = re.compile(
    r"(?P<cell>OWL/World/(?:[^/]+/)+?Cells/[^/]+)/"
    r"(?:cell\.toml|NOTES\.md|reviews/[^/]+/review\.toml)"
)
# A place's entry in the registry, which the export reads for each of its cells.
PLACE_DATA_RE = re.compile(r"(?P<place>OWL/World/(?:[^/]+/)*[^/]+)/jurisdiction\.toml")

FULL = "full"
MODULE = "module"
CELL = "cell"
PLACE = "place"
PIN = "pin"
NOTHING = "nothing"


class PlanError(Exception):
    """A plan could not be made or read, or it breaks one of its rules."""


@dataclass(frozen=True)
class Plan:
    """What a build compiles, and why. Every path is a source path from the package root."""

    full: tuple[str, ...] = ()
    """For a whole build, each path that asks for one, with why; empty otherwise."""
    changed: tuple[str, ...] = ()
    """The changed modules, those the head no longer holds included."""
    affected: tuple[str, ...] = ()
    """The changed modules and every module of the head that imports one."""
    targets: tuple[str, ...] = ()
    """What the build is given after Core and the topics."""
    modules: tuple[str, ...] = ()
    """Every module the build must compile, and the only ones it may compile."""
    cells: tuple[str, ...] = ()
    """The folders of the marked cells, which the export writes the files of."""

    @property
    def whole(self) -> bool:
        """Say whether the build is of the whole package."""
        return bool(self.full)


def classify(path: str) -> tuple[str, str]:
    """Say what a changed path asks of the build: its kind, with why or the folder it marks.

    FULL with why; MODULE; CELL with the cell's folder; PLACE with the place's
    folder; PIN with why, which builds no more than NOTHING does; or NOTHING.
    """
    folders = (why for folder, why in FULL_FOLDERS.items() if path.startswith(folder))
    if (why := FULL_FILES.get(path) or next(folders, None)) is not None:
        return FULL, why
    if path == PIN_FILE:
        return PIN, PIN_WHY
    if path.startswith(f"{SOURCES}/") and path.endswith(".lean"):
        return MODULE, ""
    for kind, pattern, group in ((CELL, CELL_DATA_RE, "cell"), (PLACE, PLACE_DATA_RE, "place")):
        if (found := pattern.fullmatch(path)) is not None:
            return kind, found[group]
    if (
        path in NO_BUILD_FILES
        or path.startswith(NO_BUILD_FOLDERS)
        or path.endswith(NO_BUILD_SUFFIX)
    ):
        return NOTHING, ""
    return FULL, UNKNOWN


def cell_of(path: str) -> str | None:
    """Return the folder of the cell that a path is in, or None."""
    found = CELL_RE.fullmatch(path)
    return None if found is None else found["cell"]


def place_of(cell: str) -> str:
    """Return the folder of a cell's place."""
    return cell[: cell.rindex("/Cells/")]


def is_source(path: str) -> bool:
    """Say whether a path is a Lean file under OWL/, with no part empty, `.` or `..`."""
    parts = path.split("/")
    return (
        len(parts) > 1
        and parts[0] == SOURCES
        and path.endswith(".lean")
        and not {"", ".", ".."} & set(parts)
    )


def closure(roots: Iterable[str], imports: Mapping[str, Sequence[str]]) -> set[str]:
    """Return the modules of the head among `roots` and every module of the head they import."""
    found: set[str] = set()
    waiting = [root for root in roots if root in imports]
    while waiting:
        module = waiting.pop()
        if module in found:
            continue
        found.add(module)
        waiting.extend(imported for imported in imports[module] if imported in imports)
    return found


def importers(changed: Iterable[str], imports: Mapping[str, Sequence[str]]) -> set[str]:
    """Return the changed modules and every module of the head that imports one.

    A module imports one directly or through other modules. An import of a module
    the head no longer holds counts, so its importers are affected although the
    removed module is not one of the head's.
    """
    importing: dict[str, list[str]] = {}
    for module, imported in imports.items():
        for target in imported:
            importing.setdefault(target, []).append(module)
    found: set[str] = set()
    waiting = list(changed)
    while waiting:
        module = waiting.pop()
        if module in found:
            continue
        found.add(module)
        waiting.extend(importing.get(module, ()))
    return found


def audit_imports(modules: Iterable[str], imports: Mapping[str, Sequence[str]]) -> list[str]:
    """Say which modules outside OWL/Audit/ import a module of the audit.

    Given modules closed under their imports, a module whose imports reach the
    audit's, through any number of others, is one of them or imports one of them.
    """
    return [
        f"{module} imports {imported}, a module of the audit, which the kernel replay leaves out"
        for module in sorted(modules)
        if not module.startswith(AUDIT)
        for imported in imports.get(module, ())
        if imported.startswith(AUDIT)
    ]


def full_reasons(paths: Iterable[str]) -> tuple[str, ...]:
    """Return each changed path that asks for a whole build, with why, sorted."""
    reasons: list[str] = []
    for path in sorted(set(paths)):
        kind, why = classify(path)
        if kind == FULL:
            reasons.append(f"{path}: {why}")
    return tuple(reasons)


def make_plan(paths: Iterable[str], imports: Mapping[str, Sequence[str]] | None) -> Plan:
    """Plan the build of a change, from the paths it changes and the head's imports.

    `imports` maps every Lean file under OWL/ in the head to the modules of the
    package it imports. It is read only when no path asks for a whole build, and
    may be None then.

    Raises:
        PlanError: the imports are needed and missing, or a listed module outside
            OWL/Audit/ imports one of the audit.
    """
    kinds = {path: classify(path) for path in sorted(set(paths))}
    if full := full_reasons(kinds):
        return Plan(full=full)
    if imports is None:
        raise PlanError("the plan of a partial build needs the imports of the head's modules")
    cells = {cell for module in imports if (cell := cell_of(module)) is not None}
    changed = sorted(path for path, (kind, _) in kinds.items() if kind == MODULE)
    affected = importers(changed, imports)
    marked = {cell for module in affected if (cell := cell_of(module)) in cells}
    marked |= {folder for kind, folder in kinds.values() if kind == CELL and folder in cells}
    places = {folder for kind, folder in kinds.values() if kind == PLACE}
    marked |= {cell for cell in cells if place_of(cell) in places}
    always = closure([CORE, *(module for module in imports if module.startswith(TOPICS))], imports)
    wanted = {module for module in affected if module in imports}
    wanted |= {module for module in imports if cell_of(module) in marked}
    modules = closure(always | wanted, imports)
    if problems := audit_imports(modules, imports):
        raise PlanError("; ".join(problems))
    return Plan(
        changed=tuple(changed),
        affected=tuple(sorted(affected)),
        targets=tuple(sorted(wanted - always)),
        modules=tuple(sorted(modules)),
        cells=tuple(sorted(marked)),
    )


def whole(why: str) -> Plan:
    """Return the plan of a build of the whole package, for a reason other than a path."""
    return Plan(full=(why,))


def read_imports(path: Path) -> dict[str, tuple[str, ...]]:
    """Read the file `owl-audit imports` writes, imports/1.

    Raises:
        PlanError: it cannot be read, or is not such a file.
    """
    try:
        value = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, UnicodeDecodeError, json.JSONDecodeError) as error:
        raise PlanError(f"{path} cannot be read: {error}") from error
    files = value.get("files") if isinstance(value, dict) else None
    if not isinstance(value, dict) or value.get("schema") != IMPORTS_SCHEMA:
        raise PlanError(f"{path} is not an {IMPORTS_SCHEMA} file")
    if not isinstance(files, dict):
        raise PlanError(f"{path} lists no files")
    found: dict[str, tuple[str, ...]] = {}
    for source, imported in files.items():
        if not is_source(source) or not isinstance(imported, list):
            raise PlanError(f"{path}: {source!r} is not a Lean file under {SOURCES}/ with a list")
        if not all(isinstance(target, str) and is_source(target) for target in imported):
            raise PlanError(f"{path}: {source} imports something that is not a module's path")
        found[source] = tuple(imported)
    return found


def folder_files(root: Path, top: str = SOURCES) -> dict[str, bytes | None]:
    """Return every file under `root/top`, by its path from `root`, with its bytes.

    Anything that is not a plain file or a folder, such as a link, which is not
    followed, is returned with None, so that it never compares equal.
    """
    found: dict[str, bytes | None] = {}

    def visit(path: Path, name: str) -> None:
        mode = path.lstat().st_mode
        if stat.S_ISDIR(mode):
            for child in sorted(path.iterdir()):
                visit(child, f"{name}/{child.name}")
        else:
            found[name] = path.read_bytes() if stat.S_ISREG(mode) else None

    start = root / top
    if start.exists() or start.is_symlink():
        visit(start, top)
    return found


def tree_files(repository: Repository, commit: str, top: str = SOURCES) -> dict[str, bytes | None]:
    """Return every file under `top` in a commit's tree, with its bytes.

    A file that is not a regular one, such as a link, is returned with None, so
    that it never compares equal.
    """
    entries = {
        path: entry
        for path, entry in repository.tree(commit).entries.items()
        if path.startswith(f"{top}/")
    }
    blobs = repository.blobs(entry.blob for entry in entries.values() if entry.mode == REGULAR)
    return {
        path: blobs[entry.blob] if entry.mode == REGULAR else None
        for path, entry in entries.items()
    }


def differing(base: Mapping[str, bytes | None], head: Mapping[str, bytes | None]) -> list[str]:
    """Return the paths whose bytes differ, held by one side only, or not plain files."""
    return sorted(
        path
        for path in base.keys() | head.keys()
        if base.get(path) is None or head.get(path) is None or base[path] != head[path]
    )


def write_plan(plan: Plan, folder: Path) -> None:
    """Write a plan to a folder: plan.json, and modules.txt and cells.txt for a partial one."""
    folder.mkdir(parents=True, exist_ok=True)
    value = {
        "schema": PLAN_SCHEMA,
        "full": list(plan.full),
        "changed": list(plan.changed),
        "affected": list(plan.affected),
        "targets": list(plan.targets),
        "modules": list(plan.modules),
        "cells": list(plan.cells),
    }
    (folder / PLAN_FILE).write_text(json.dumps(value, indent=2) + "\n", encoding="utf-8")
    if not plan.whole:
        (folder / MODULES_FILE).write_text(
            "".join(f"{m}\n" for m in plan.modules), encoding="utf-8"
        )
        (folder / CELLS_FILE).write_text("".join(f"{c}\n" for c in plan.cells), encoding="utf-8")


def read_plan(folder: Path) -> Plan:
    """Read the plan written to a folder.

    Raises:
        PlanError: there is none, or it is not a plan.
    """
    path = folder / PLAN_FILE
    try:
        value = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, UnicodeDecodeError, json.JSONDecodeError) as error:
        raise PlanError(f"{path} cannot be read: {error}") from error
    if not isinstance(value, dict) or value.get("schema") != PLAN_SCHEMA:
        raise PlanError(f"{path} is not a {PLAN_SCHEMA} file")
    lists: dict[str, tuple[str, ...]] = {}
    for key in ("full", "changed", "affected", "targets", "modules", "cells"):
        items = value.get(key)
        if not isinstance(items, list) or not all(isinstance(item, str) for item in items):
            raise PlanError(f"{path}: {key} is not a list of strings")
        lists[key] = tuple(items)
    plan = Plan(**lists)
    paths = (*plan.changed, *plan.affected, *plan.targets, *plan.modules)
    if not all(is_source(item) for item in paths):
        raise PlanError(f"{path} names a module by something that is not a source path")
    return plan


def shown(items: Sequence[str]) -> list[str]:
    """Return the first SHOWN items, and a line with how many more there are."""
    more = len(items) - SHOWN
    return [*items[:SHOWN], *([f"and {more} more"] if more > 0 else [])]


def describe(plan: Plan) -> str:
    """Say, in Markdown, whether the build is whole and why, or what it compiles."""
    if plan.whole:
        return "\n".join(["Full build, because of:", *(f"- {line}" for line in shown(plan.full))])
    modules = counted(len(plan.modules), "module", "modules")
    if plan.affected:
        affected = counted(len(plan.affected), "module", "modules")
        changed = (
            "the one that changed"
            if len(plan.affected) == len(plan.changed) == 1
            else f"{len(plan.changed)} of them changed"
        )
        targets = counted(len(plan.targets), "more target", "more targets")
        lines = [
            f"Partial build: {affected} affected, {changed}. It compiles Core, the topics and "
            f"{targets}, {modules} in all."
        ]
        lines += [f"- {line}" for line in shown(plan.affected)]
    elif plan.targets:
        targets = counted(len(plan.targets), "module", "modules")
        cells = "cell" if len(plan.cells) == 1 else "cells"
        lines = [
            f"Partial build: no module affected. It compiles Core, the topics and the {targets} "
            f"of the marked {cells}, {modules} in all."
        ]
    else:
        lines = [
            f"Partial build: no module affected. It compiles Core and the topics only, {modules}."
        ]
    if plan.cells:
        marked = counted(len(plan.cells), "cell", "cells")
        lines.append(f"{marked} marked, built whole and exported:")
        lines += [f"- {line}" for line in shown(plan.cells)]
    else:
        lines.append("No cell is marked, so the export writes no file.")
    return "\n".join(lines)
