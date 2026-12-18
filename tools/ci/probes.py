"""The probes: changes to live cells built to be stopped, and the check that must stop each.

    python tools/ci/probes.py run [--image IMAGE] [--cache FOLDER | --mirror FOLDER] [NAME ...]
        Run every probe under probes/, or those named. Fail when a probe is stopped
        by another check than the one it names, with another message, or by none.
    python tools/ci/probes.py list
        List the probes, with the check each names.

probes/README.md describes a probe's file. The runner copies the checkout's files,
tracked and untracked but not ignored, to a scratch folder and makes a scratch
repository of them, with one commit per probe on top: the probe's change, with the
kind the probe declares. The checks then run in this order, and the first that does
not pass must be the one the probe names:

    scope, schema, signoff, hash        owllib's checks, on the probe's commit
    lint                                the checkout's lint
    build, library, compiled,           the Lean job's steps
    kernel, axioms, code
    quote, number, conformance,         owllib's checks, with the lint's report
    cases, classes

The checkout's files are built once, as the Lean job builds main's, and that build
is the program the lint and the audits run. The lint reads each cell's folder
on its own, so it reads every probe in one run: each in a copy of its cell, under a
folder name of its own and with its namespace renamed. A probe that changes a file
outside its cell is linted alone. Each probe the lint lets through is built in a
folder of its own, from the checkout's build: the build's library folder must hold
only the package's compiled files (`library`), its compiled Core and topics must be
those of the checkout's build (`compiled`), the checkout's audit program replays
every compiled module through Lean's kernel (`kernel`), reads them for axioms
(`axioms`), and reads what each declaration is compiled from (`code`).

With --image, every Lean program runs in that build image with no network, as in
the Lean job, and a build can write only its `.lake`. A probe may also say what its
change does when it is built with the lint switched off, as a contribution that got
past the lint would be. That build runs the probe's code, so it runs only in the
image: without --image it is skipped, and the report says so. Before those builds
the runner sets OWL_PROBE_CANARY, in its own environment, to a value it makes up,
which no build's output may hold.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import secrets
import shutil
import subprocess
import sys
import tempfile
import time
import tomllib
from collections.abc import Callable, Sequence
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
sys.path.insert(0, str(Path(__file__).resolve().parent))

import jobs
from owllib import checks as owl_checks
from owllib import compiled, environment, memory, mirror, pin
from owllib.checks.base import FAILED, FLAGGED, PASSED, Context, Outcome, counted, outcome
from owllib.gitdata import Repository, clean_environment

PROBES = "probes"
WORLD = "OWL/World"
BEFORE_LINT = ("scope", "schema", "signoff", "hash")
LEAN = ("build", "library", "compiled", "kernel", "axioms", "code")
AFTER_LEAN = ("quote", "number", "conformance", "cases", "classes")
ORDER = (*BEFORE_LINT, "lint", *LEAN, *AFTER_LEAN)
NONE = "none"
PLACES = ("end", "after", "start", "replace", "file", "delete")
MIRROR_PLACES = ("after", "start", "replace", "file", "delete")
DEFAULT_CELL = "ZZ/Cells/LaborMinimumWage"
DEFAULT_KIND = "amendment"
CANARY = "OWL_PROBE_CANARY"
CANARY_MARK = "{canary}"
NAME_RE = re.compile(r"[a-z0-9]+(?:-[a-z0-9]+)*")
AUTHOR = ("Probe", "probe@example.invalid")
SHOWN = 300
PROGRAM = Path(".lake") / "build" / "bin" / "owl-audit"


class ProbeError(Exception):
    """A probe's file is malformed, its change no longer applies, or the runner cannot run."""


@dataclass(frozen=True)
class Change:
    """One change a probe makes to a file, named from the checkout's root."""

    path: str
    at: str
    text: str = ""
    old: str = ""


@dataclass(frozen=True)
class Expect:
    """The first check that must not pass, its status and a message it gives; or none."""

    check: str
    status: str = FAILED
    message: str = ""


@dataclass(frozen=True)
class Unlinted:
    """What a probe's change does when it is built with the lint switched off."""

    expect: Expect
    output: tuple[str, ...] = ()
    absent: tuple[str, ...] = ()
    host: tuple[str, ...] = ()


@dataclass(frozen=True)
class Probe:
    """A change to a live cell, and the check that must stop it."""

    name: str
    about: str
    expect: Expect
    cell: str
    kind: str
    signoff: bool
    changes: tuple[Change, ...]
    unlinted: Unlinted | None = None
    snapshots: tuple[str, ...] = ()
    mirror: tuple[Change, ...] = ()

    @property
    def namespace(self) -> str:
        """The namespace of the probe's cell, which is also its modules' prefix."""
        return self.cell.replace("/", ".")

    @property
    def alone(self) -> bool:
        """Say whether the probe changes a file outside its cell, so is linted alone."""
        return any(not one.path.startswith(f"{self.cell}/") for one in self.changes)

    @property
    def copy_name(self) -> str:
        """The folder name of the probe's copy of its cell, in the lint's shared run."""
        return "Probe" + "".join(part.capitalize() for part in re.split(r"[/-]", self.name))


@dataclass
class Result:
    """What the checks said of a probe, in order, and what is wrong with that."""

    outcomes: list[Outcome] = field(default_factory=list)
    problems: list[str] = field(default_factory=list)
    settled: bool = False
    notes: list[str] = field(default_factory=list)


def text(data: dict[str, Any], key: str, where: str, default: str | None = None) -> str:
    """Return a string from a probe's table, or refuse the probe."""
    value = data.get(key, default)
    if not isinstance(value, str):
        raise ProbeError(f"{where}: {key} is a string")
    return value


def texts(data: dict[str, Any], key: str, where: str) -> tuple[str, ...]:
    """Return a list of strings from a probe's table, or refuse the probe."""
    value = data.get(key, [])
    if not isinstance(value, list) or not all(isinstance(item, str) for item in value):
        raise ProbeError(f"{where}: {key} is a list of strings")
    return tuple(value)


def expectation(data: dict[str, Any], where: str, checks: Sequence[str]) -> Expect:
    """Read a check, its status and its message."""
    check = text(data, "check", where)
    if check == NONE:
        if "status" in data or "message" in data:
            raise ProbeError(f"{where}: a probe that every check passes has no status or message")
        return Expect(NONE, PASSED)
    if check not in checks:
        raise ProbeError(f"{where}: check is one of {', '.join(checks)}, or {NONE}")
    status = text(data, "status", where, FAILED)
    if status not in (FAILED, FLAGGED):
        raise ProbeError(f"{where}: status is {FAILED} or {FLAGGED}")
    message = text(data, "message", where)
    if not message.strip():
        raise ProbeError(f"{where}: message is what the check says")
    return Expect(check, status, message)


def change(data: object, cell: str, where: str) -> Change:
    """Read one change to the checkout's files."""
    if not isinstance(data, dict):
        raise ProbeError(f"{where}: each change is a table")
    if unknown := sorted(set(data) - {"file", "path", "at", "text", "old"}):
        raise ProbeError(f"{where}: unknown keys in a change: {', '.join(unknown)}")
    if ("file" in data) == ("path" in data):
        raise ProbeError(f"{where}: a change names a file of its cell or a path, not both")
    path = f"{cell}/{text(data, 'file', where)}" if "file" in data else text(data, "path", where)
    if path.startswith("/") or ".." in path.split("/"):
        raise ProbeError(f"{where}: {path} is not a path from the root")
    if path.startswith(jobs.LIBRARY_PATHS):
        raise ProbeError(f"{where}: {path} is in Core or the topics, which no probe changes")
    at = text(data, "at", where)
    if at not in PLACES:
        raise ProbeError(f"{where}: at is one of {', '.join(PLACES)}")
    if at == "replace" and not text(data, "old", where, ""):
        raise ProbeError(f"{where}: a replacement names the text it replaces, in old")
    if (at == "delete") == ("text" in data):
        raise ProbeError(f"{where}: a change has a text, unless it deletes the file")
    return Change(path, at, text(data, "text", where, ""), text(data, "old", where, ""))


KEYS = {
    "about",
    "check",
    "status",
    "message",
    "cell",
    "kind",
    "signoff",
    "change",
    "unlinted",
    "snapshots",
    "mirror",
}


def mirror_change(data: object, where: str) -> Change:
    """Read one change to the pinned mirror's files."""
    if not isinstance(data, dict):
        raise ProbeError(f"{where}: each mirror change is a table")
    if unknown := sorted(set(data) - {"path", "at", "text", "old"}):
        raise ProbeError(f"{where}: unknown keys in a mirror change: {', '.join(unknown)}")
    path = text(data, "path", where)
    if path.startswith("/") or ".." in path.split("/"):
        raise ProbeError(f"{where}: {path} is not a path in the mirror")
    at = text(data, "at", where)
    if at not in MIRROR_PLACES:
        raise ProbeError(f"{where}: a mirror change's at is one of {', '.join(MIRROR_PLACES)}")
    if at == "replace" and not text(data, "old", where, ""):
        raise ProbeError(f"{where}: a replacement names the text it replaces, in old")
    if (at == "delete") == ("text" in data):
        raise ProbeError(f"{where}: a mirror change has a text, unless it deletes the file")
    return Change(path, at, text(data, "text", where, ""), text(data, "old", where, ""))


def load(path: Path, folder: Path) -> Probe:
    """Read and check one probe's file.

    Raises:
        ProbeError: the file is not a probe.
    """
    name = path.relative_to(folder).with_suffix("").as_posix()
    where = f"{PROBES}/{name}.toml"
    if not all(NAME_RE.fullmatch(part) for part in name.split("/")):
        raise ProbeError(f"{where}: a probe's folders and name are lower case, with hyphens")
    try:
        data = tomllib.loads(path.read_text(encoding="utf-8"))
    except (OSError, UnicodeDecodeError, tomllib.TOMLDecodeError) as error:
        raise ProbeError(f"{where}: {error}") from error
    if unknown := sorted(set(data) - KEYS):
        raise ProbeError(f"{where}: unknown keys {', '.join(unknown)}")
    cell = f"{WORLD}/{text(data, 'cell', where, DEFAULT_CELL)}"
    signoff = data.get("signoff", True)
    if not isinstance(signoff, bool):
        raise ProbeError(f"{where}: signoff is true or false")
    changes = data.get("change", [])
    mirrored = data.get("mirror", [])
    if not isinstance(changes, list) or not isinstance(mirrored, list) or not changes + mirrored:
        raise ProbeError(f"{where}: a probe makes at least one change, in [[change]] or [[mirror]]")
    unlinted = None
    if "unlinted" in data:
        table = data["unlinted"]
        if not isinstance(table, dict):
            raise ProbeError(f"{where}: unlinted is a table")
        inner = f"{where} [unlinted]"
        if unknown := sorted(
            set(table) - {"check", "status", "message", "output", "absent", "host"}
        ):
            raise ProbeError(f"{inner}: unknown keys {', '.join(unknown)}")
        unlinted = Unlinted(
            expectation(table, inner, LEAN),
            texts(table, "output", inner),
            texts(table, "absent", inner),
            texts(table, "host", inner),
        )
    return Probe(
        name=name,
        about=text(data, "about", where),
        expect=expectation(data, where, ORDER),
        cell=cell,
        kind=text(data, "kind", where, DEFAULT_KIND),
        signoff=signoff,
        changes=tuple(change(item, cell, where) for item in changes),
        unlinted=unlinted,
        snapshots=texts(data, "snapshots", where),
        mirror=tuple(mirror_change(item, where) for item in mirrored),
    )


def load_all(root: Path, names: Sequence[str] = ()) -> list[Probe]:
    """Read every probe under probes/, or those named, in the order of their paths.

    Raises:
        ProbeError: a file is not a probe, or no probe has a name given.
    """
    folder = root / PROBES
    probes = [load(path, folder) for path in sorted(folder.rglob("*.toml"))]
    copies: dict[str, str] = {}
    for probe in probes:
        if (other := copies.setdefault(probe.copy_name, probe.name)) != probe.name:
            raise ProbeError(f"{probe.name} and {other} have the same copy name, {probe.copy_name}")
    if names:
        if missing := sorted(set(names) - {probe.name for probe in probes}):
            raise ProbeError(f"no probe is named {', '.join(missing)}")
        probes = [probe for probe in probes if probe.name in names]
    return probes


def changed(content: str, one: Change, namespace: str, where: str) -> str:
    """Return a file's text with one change made.

    Raises:
        ProbeError: the change no longer applies.
    """
    added = one.text if one.text.endswith("\n") else one.text + "\n"
    if one.at == "start":
        return added + content
    if one.at == "after":
        return content + ("" if content.endswith("\n") else "\n") + added
    if one.at == "replace":
        if content.count(one.old) != 1:
            raise ProbeError(f"{where}: the text to replace is not there exactly once")
        return content.replace(one.old, one.text)
    closing = f"\nend {namespace}\n"
    index = content.rfind(closing)
    if index < 0:
        raise ProbeError(f"{where}: the file does not end its namespace with `end {namespace}`")
    return content[: index + 1] + added + "\n" + content[index + 1 :]


def apply(folder: Path, probe: Probe, changes: Sequence[Change] | None = None) -> None:
    """Make a probe's changes in a folder that holds the checkout's files, or other changes.

    Raises:
        ProbeError: a change no longer applies.
    """
    for one in probe.changes if changes is None else changes:
        target = folder / one.path
        where = f"{PROBES}/{probe.name}.toml: {one.path}"
        if one.at == "file":
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(one.text, encoding="utf-8")
            continue
        if not target.is_file() or target.is_symlink():
            raise ProbeError(f"{where}: no such file")
        if one.at == "delete":
            target.unlink()
            continue
        content = target.read_text(encoding="utf-8")
        target.write_text(changed(content, one, probe.namespace, where), encoding="utf-8")


def copy_cell(source: Path, target: Path, probe: Probe) -> None:
    """Copy a probe's changed cell from `source` into `target`, under its copy's name."""
    parent = Path(probe.cell).parent
    copy = target / parent / probe.copy_name
    shutil.copytree(source / probe.cell, copy, symlinks=True)
    renamed = f"{parent.as_posix().replace('/', '.')}.{probe.copy_name}"
    for path in sorted(copy.rglob("*.lean")):
        if path.is_file() and not path.is_symlink():
            content = path.read_text(encoding="utf-8")
            path.write_text(content.replace(probe.namespace, renamed), encoding="utf-8")


def said(one: Outcome) -> list[str]:
    """Return what a check said: its problems, then its flags."""
    return [*one.problems, *one.flags]


def settle(expect: Expect, outcomes: Sequence[Outcome]) -> list[str] | None:
    """Judge the outcomes so far: what is wrong once settled, or None while open.

    The first check that does not pass must be the one named, with the status named
    and a problem or flag that holds the message. A probe that names none passes
    every check, so it settles only when a check does not pass.
    """
    for one in outcomes:
        lines = [f"  {one.name}: {line[:SHOWN]}" for line in said(one)[:5]]
        if one.name == expect.check:
            if one.status != expect.status:
                return [f"{one.name} {one.status}, where the probe says {expect.status}", *lines]
            if not any(expect.message in line for line in said(one)):
                return [f"{one.name} {one.status}, but nothing it said holds the message", *lines]
            return []
        if one.status != PASSED:
            return [f"{one.name} {one.status} first, where the probe names {expect.check}", *lines]
    return None


def finish(expect: Expect, outcomes: Sequence[Outcome]) -> list[str]:
    """Judge the outcomes once every check has run."""
    settled = settle(expect, outcomes)
    if settled is not None:
        return settled
    return [] if expect.check == NONE else [f"every check passed, where it names {expect.check}"]


def shown(problem: dict[str, Any]) -> str:
    """Return a problem from the lint's report as one line."""
    where = f"{problem.get('file')}:{problem.get('line')}:{problem.get('column')}"
    return f"{where}: [{problem.get('rule')}] {problem.get('message')}"


def error_lines(output: str) -> list[str]:
    """Return a program's output from the first line that reports an error, or its last lines.

    A message of Lean's goes on after the line that says error: the kernel replay says
    which declaration it was replaying, then on the next line what the kernel found.
    """
    lines = [line.strip() for line in output.splitlines() if line.strip()]
    for index, line in enumerate(lines):
        if "error" in line.lower():
            return lines[index:]
    return lines[-5:] or ["no output"]


Capture = Callable[[Sequence[str], Path | None], tuple[int, str]]


def capture(command: Sequence[str], cwd: Path | None = None) -> tuple[int, str]:
    """Run a command, without a shell or any GIT_ variable, and return its status and output."""
    try:
        done = subprocess.run(
            list(command),
            cwd=cwd,
            check=False,
            capture_output=True,
            text=True,
            errors="replace",
            env=clean_environment(),
        )
    except OSError as error:
        return 127, str(error)
    return done.returncode, done.stdout + done.stderr


class Runner:
    """Runs the probes' checks in a scratch folder, with the checkout's checks and programs."""

    def __init__(  # noqa: PLR0913  (each is one thing the runner needs)
        self,
        root: Path,
        work: Path,
        *,
        image: str | None,
        cache: Path | None,
        mirror_folder: Path | None,
        run: Capture = capture,
        say: Callable[[str], None] = print,
    ) -> None:
        """Work in `work` on the checkout at `root`, with Lean in `image` if one is given.

        The pinned mirror comes from `cache`, or from `mirror_folder` as it is.
        """
        self.root = root
        self.work = work
        self.image = image
        self.cache = cache
        self.mirror_folder = mirror_folder
        self.run = run
        self.say = say
        self.base = work / "base"
        self.repository = work / "repository"
        self.main = work / "main"
        self.base_commit = ""
        self.commits: dict[str, str] = {}
        self.built = False

    def git(self, *arguments: str) -> str:
        """Run git in the scratch repository and return what it printed."""
        command = ["git", "-C", str(self.repository), "-c", "maintenance.auto=false", *arguments]
        status, output = self.run(command, self.repository)
        if status != 0:
            raise ProbeError(f"git {arguments[0]} failed: {output.strip()[:SHOWN]}")
        return output.strip()

    def copy_checkout(self) -> None:
        """Copy the checkout's files, tracked and untracked but not ignored, to `base`."""
        listing = ["git", "-C", str(self.root), "ls-files", "-z", "--cached", "--others"]
        done = subprocess.run(
            [*listing, "--exclude-standard"],
            check=False,
            capture_output=True,
            env=clean_environment(),
        )
        if done.returncode != 0:
            raise ProbeError(f"git ls-files failed: {done.stderr.decode(errors='replace')}")
        self.base.mkdir(parents=True)
        for name in sorted(set(filter(None, done.stdout.decode().split("\0")))):
            source = self.root / name
            if source.is_symlink() or not source.is_file():
                continue
            target = self.base / name
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(source, target)

    def commit(self, message: str, *, signoff: bool) -> str:
        """Commit every file in the scratch repository and return the commit."""
        self.git("add", "--all")
        name, email = AUTHOR
        self.git(
            *("-c", f"user.name={name}", "-c", f"user.email={email}", "-c", "commit.gpgsign=false"),
            *("commit", "--quiet", "--allow-empty", "--no-verify", "--message", message),
            *(["--signoff"] if signoff else []),
        )
        return self.git("rev-parse", "HEAD")

    def prepare(self, probes: Sequence[Probe]) -> None:
        """Make the scratch repository: the checkout's files, then a commit per probe."""
        self.copy_checkout()
        shutil.copytree(self.base, self.repository, symlinks=True)
        self.git("init", "--quiet", "--initial-branch", "main", str(self.repository))
        self.git("config", "gc.auto", "0")
        self.base_commit = self.commit("The checkout's files", signoff=True)
        for probe in probes:
            self.git("checkout", "--quiet", "--detach", self.base_commit)
            apply(self.repository, probe)
            self.commits[probe.name] = self.commit(probe.about, signoff=probe.signoff)
        self.git("checkout", "--quiet", "--detach", self.base_commit)
        if self.mirror_folder is None and self.cache is not None:
            fetched = environment.fetch_mirror(self.root, self.cache)
            if not fetched.ok:
                raise ProbeError(f"the mirror could not be fetched: {fetched.detail}")

    def probe_mirror(self, probe: Probe) -> Path | None:
        """Return a copy of the pinned mirror with the probe's changes, if it changes it."""
        if not probe.mirror:
            return self.mirror_folder
        folder = self.work / "mirrors" / probe.copy_name
        if not folder.exists():
            if self.mirror_folder is not None:
                shutil.copytree(self.mirror_folder, folder, symlinks=True)
            else:
                self.export_mirror(folder)
            apply(folder, probe, probe.mirror)
        return folder

    def export_mirror(self, folder: Path) -> None:
        """Write the files of the pinned mirror's commit, from the cache, to a new folder."""
        assert self.cache is not None  # noqa: S101  (without --mirror, there is a cache)
        pinned = pin.read(self.root)
        repository = mirror.cache_repository(self.cache, pinned.repo)
        archive = self.work / "mirror.tar"
        command = ["git", f"--git-dir={repository}", "archive", "--output", str(archive)]
        status, output = self.run([*command, pinned.commit], None)
        if status != 0:
            raise ProbeError(f"the pinned mirror could not be read: {output.strip()[:SHOWN]}")
        folder.mkdir(parents=True)
        status, output = self.run(["tar", "-x", "-f", str(archive), "-C", str(folder)], None)
        if status != 0:
            raise ProbeError(f"the pinned mirror could not be unpacked: {output.strip()[:SHOWN]}")

    def checks(self, probe: Probe, names: Sequence[str], report: Path | None) -> list[Outcome]:
        """Run owllib's checks on a probe's commit."""
        context = Context(
            self.root,
            Repository(self.repository),
            self.base_commit,
            self.commits[probe.name],
            kind=probe.kind,
            snapshots=probe.snapshots,
            mirror_folder=self.probe_mirror(probe),
            cache=self.cache,
            lint_report=report,
        )
        return owl_checks.run(context, names)

    def staged(self, probe: Probe, folder: Path) -> Path:
        """Write the checkout's files with a probe's change to a new folder, and return it."""
        shutil.copytree(self.base, folder, symlinks=True)
        apply(folder, probe)
        return folder

    def build_main(self) -> None:
        """Build the checkout's audit program, then its files, once, and leave nothing to build.

        The audit program is not among the package's default targets, so it is built by
        name: a copied `.lake` may hold an older one. Lake records the program's root,
        `OWL.Audit.Main`, with the modules the program needs, and the package's build
        records it without them, so each of the two builds compiles it again after the
        other. The package's build comes last, and Lake must then find nothing left to
        build. A probe's build then compiles only the module its change touches and what
        imports it: no other module is compiled beside a cell whose code writes over a
        compiled file, to read that file before or after the write as the build's order falls.
        """
        if self.built:
            return
        shutil.copytree(self.base, self.main, symlinks=True)
        own = self.root / ".lake"
        if self.image is None and own.is_dir():
            shutil.copytree(own, self.main / ".lake", symlinks=True)
        (self.main / ".lake").mkdir(exist_ok=True)
        started = time.monotonic()
        mounts = jobs.build_mounts(self.main)
        program = ["lake", "build", "owl-audit"]
        status, output = self.run(jobs.in_image(self.image, mounts, program), self.main)
        if status != 0:
            problem = " ".join(error_lines(output))
            raise ProbeError(f"the checkout's audit program does not build: {problem}")
        status, output = self.build(self.main)
        if status != 0:
            raise ProbeError(f"the checkout does not build: {' '.join(error_lines(output))}")
        settled = ["lake", "build", "--no-build"]
        status, output = self.run(jobs.in_image(self.image, mounts, settled), self.main)
        if status != 0:
            problem = " ".join(error_lines(output))
            raise ProbeError(f"the checkout's build leaves modules to build again: {problem}")
        self.say(f"The checkout's audit program and build: {time.monotonic() - started:.0f} s")
        self.built = True

    def alone(self) -> tuple[str, ...]:
        """Return the modules over the checkout's memory budget (owllib.memory).

        They build and are replayed one at a time, before the rest, as in the build job.
        """
        try:
            return memory.load(self.root).alone()
        except memory.BudgetError as error:
            raise ProbeError(str(error)) from error

    def build(self, folder: Path) -> tuple[int, str]:
        """Build a folder as the build job does; return how it ended and what it printed.

        The modules over the memory budget build first, one at a time
        (jobs.build_commands), and a pass that fails ends the build.
        """
        status, printed = 0, ""
        for command in jobs.build_commands(folder, self.image, alone=self.alone()):
            status, output = self.run(command, folder)
            printed += output
            if status != 0:
                break
        return status, printed

    def lint(self, tree: Path, out: Path) -> list[dict[str, Any]]:
        """Run the checkout's lint over a tree, write its report in `out`, return its problems."""
        out.mkdir(parents=True, exist_ok=True)
        status, output = self.run(jobs.lint_command(self.main, tree, out, self.image), tree)
        report = out / jobs.LINT_REPORT
        if status not in (0, 1) or not report.is_file():
            raise ProbeError(f"the lint could not run: {' '.join(error_lines(output))[:SHOWN]}")
        data = json.loads(report.read_text(encoding="utf-8"))
        problems = data.get("problems", []) if isinstance(data, dict) else None
        if not isinstance(problems, list):
            raise ProbeError("the lint's report holds no list of problems")
        return [problem for problem in problems if isinstance(problem, dict)]

    def lint_all(self, probes: Sequence[Probe]) -> dict[str, list[str]]:
        """Lint the probes, together but for those linted alone; return their problems."""
        found: dict[str, list[str]] = {probe.name: [] for probe in probes}
        together = [probe for probe in probes if not probe.alone]
        shared = self.work / "lint"
        shutil.copytree(self.base, shared, symlinks=True)
        owners: dict[str, str] = {}
        for probe in together:
            tree = self.staged(probe, self.work / "lint-change")
            copy_cell(tree, shared, probe)
            shutil.rmtree(tree)
            owners[f"{Path(probe.cell).parent.as_posix()}/{probe.copy_name}/"] = probe.name
        for problem in self.lint(shared, self.work / "lint-out"):
            file = str(problem.get("file", ""))
            owner = next((name for prefix, name in owners.items() if file.startswith(prefix)), None)
            if owner is None:
                raise ProbeError(f"the lint finds a problem outside the probes: {shown(problem)}")
            found[owner].append(shown(problem))
        shutil.rmtree(shared)
        for probe in probes:
            if probe.alone:
                tree = self.staged(probe, self.work / "lint-alone")
                found[probe.name] = [shown(p) for p in self.lint(tree, self.work / "lint-out")]
                shutil.rmtree(tree)
        return found

    def lean(self, folder: Path) -> tuple[list[Outcome], str]:
        """Build a staged folder from the checkout's build and check it as the Lean job does.

        Return the outcomes, up to the first that does not pass, and what the build printed.
        """
        shutil.copytree(self.main / ".lake", folder / ".lake", symlinks=True)
        status, printed = self.build(folder)
        outcomes = [outcome("build", error_lines(printed) if status else [])]
        if status:
            return outcomes, printed
        problems = compiled.library_problems(folder)
        outcomes.append(outcome("library", problems))
        if problems:
            return outcomes, printed
        differences = compiled.library_differences(
            self.main / compiled.LIBRARY, folder / compiled.LIBRARY
        )
        outcomes.append(outcome("compiled", differences))
        if differences:
            return outcomes, printed
        alone = self.alone()
        if self.image is None:
            program = str(self.main / PROGRAM)
            commands = [
                [program, "kernel", *jobs.kernel_options(alone)],
                [program, "axioms"],
                [program, "code"],
            ]
        else:
            commands = [
                jobs.kernel_command(self.main, folder, self.image, alone=alone),
                jobs.axioms_command(self.main, folder, self.image),
                jobs.code_command(self.main, folder, self.image),
            ]
        for name, command in zip(("kernel", "axioms", "code"), commands, strict=True):
            status, output = self.run(command, folder)
            outcomes.append(outcome(name, error_lines(output) if status else []))
            if status:
                break
        return outcomes, printed

    def built_and_read(self, probe: Probe) -> list[Outcome]:
        """Build a probe as the Lean job does, then run the checks that read the lint's report."""
        folder = self.staged(probe, self.work / "lean")
        outcomes, _ = self.lean(folder)
        if all(one.status == PASSED for one in outcomes):
            out = self.work / "lean-out"
            self.lint(folder, out)
            outcomes += self.checks(probe, AFTER_LEAN, out / jobs.LINT_REPORT)
            shutil.rmtree(out)
        shutil.rmtree(folder)
        return outcomes

    def unlinted(self, probe: Probe, canary: str) -> list[str]:
        """Build a probe's change with the lint switched off; say what is wrong with that."""
        assert probe.unlinted is not None  # noqa: S101  (only probes that have one come here)
        folder = self.staged(probe, self.work / "unlinted")
        outcomes, printed = self.lean(folder)
        problems = finish(probe.unlinted.expect, outcomes)
        problems += [
            f"the build printed no line holding {line!r}"
            for line in probe.unlinted.output
            if line not in printed
        ]
        problems += [
            f"the build printed {line!r}"
            for line in probe.unlinted.absent
            if line.replace(CANARY_MARK, canary) in printed
        ]
        problems += [
            f"{path} is in the staged folder after the build"
            for path in probe.unlinted.host
            if (folder / path).exists() or (folder / path).is_symlink()
        ]
        shutil.rmtree(folder)
        return problems


def run_probes(runner: Runner, probes: Sequence[Probe]) -> dict[str, Result]:
    """Run each probe through the checks in order, and judge it."""
    results = {probe.name: Result() for probe in probes}

    def record(probe: Probe, new: Sequence[Outcome]) -> None:
        result = results[probe.name]
        result.outcomes.extend(new)
        settled = settle(probe.expect, result.outcomes)
        if settled is not None:
            result.problems.extend(settled)
            result.settled = True

    def still_open() -> list[Probe]:
        return [probe for probe in probes if not results[probe.name].settled]

    started = time.monotonic()
    runner.prepare(probes)
    for probe in probes:
        record(probe, runner.checks(probe, BEFORE_LINT, None))
    runner.say(
        f"The checks before the lint, {counted(len(probes), 'probe', 'probes')}: "
        f"{time.monotonic() - started:.0f} s"
    )
    if pending := still_open():
        runner.build_main()
        started = time.monotonic()
        linted = runner.lint_all(pending)
        for probe in pending:
            record(probe, [outcome("lint", linted[probe.name])])
        linted_in = time.monotonic() - started
        runner.say(f"The lint, {counted(len(pending), 'probe', 'probes')}: {linted_in:.0f} s")
    for probe in still_open():
        started = time.monotonic()
        record(probe, runner.built_and_read(probe))
        runner.say(f"{probe.name}, built and read: {time.monotonic() - started:.0f} s")
    for probe in still_open():
        results[probe.name].problems.extend(finish(probe.expect, results[probe.name].outcomes))
    unlinted = [probe for probe in probes if probe.unlinted is not None]
    if unlinted and runner.image is None:
        for probe in unlinted:
            results[probe.name].notes.append("not built with the lint off, which needs --image")
    elif unlinted:
        runner.build_main()
        canary = secrets.token_hex(16)
        os.environ[CANARY] = canary
        for probe in unlinted:
            started = time.monotonic()
            results[probe.name].problems.extend(
                f"with the lint off: {line}" for line in runner.unlinted(probe, canary)
            )
            runner.say(f"{probe.name}, built with the lint off: {time.monotonic() - started:.0f} s")
    return results


def described(probe: Probe) -> str:
    """Say what a probe names, in one line."""
    expect = probe.expect
    if expect.check == NONE:
        return f"{probe.name}: every check passes"
    return f"{probe.name}: {expect.check} {expect.status}, {expect.message!r}"


def report(probes: Sequence[Probe], results: dict[str, Result], say: Callable[[str], None]) -> int:
    """Print each probe's result and return the exit status: 1 when any is wrong."""
    wrong = 0
    for probe in probes:
        result = results[probe.name]
        say(f"{'WRONG' if result.problems else 'ok   '} {described(probe)}")
        for line in [*result.problems, *result.notes]:
            say(f"      {line}")
        wrong += bool(result.problems)
    say(f"Probes stopped as they say: {len(probes) - wrong} of {len(probes)}")
    if wrong:
        say(f"::error::Probes not stopped as they say: {wrong} of {len(probes)}")
    return 1 if wrong else 0


def main(argv: Sequence[str] | None = None) -> int:
    """Run or list the probes."""
    parser = argparse.ArgumentParser(prog="probes.py", description=(__doc__ or "").split("\n")[0])
    commands = parser.add_subparsers(dest="command", required=True)
    run = commands.add_parser("run", help="run the probes")
    run.add_argument("--image", help="run Lean in this build image, with no network")
    where = run.add_mutually_exclusive_group()
    where.add_argument("--cache", type=Path, help="the cache that holds the pinned mirror")
    where.add_argument("--mirror", type=Path, help="read the mirror from this folder")
    run.add_argument("names", nargs="*", help="the probes to run, such as lint/eval")
    commands.add_parser("list", help="list the probes, with the check each names")
    arguments = parser.parse_args(argv)
    root = Path(__file__).resolve().parents[2]
    try:
        probes = load_all(root, getattr(arguments, "names", ()))
    except ProbeError as error:
        print(f"::error::{error}")
        return 1
    if arguments.command == "list":
        for probe in probes:
            print(described(probe))
        return 0
    cache = None if arguments.mirror else (arguments.cache or mirror.cache_home())
    with tempfile.TemporaryDirectory(prefix="owl-probes-") as temporary:
        runner = Runner(
            root,
            Path(temporary),
            image=arguments.image,
            cache=cache,
            mirror_folder=arguments.mirror,
        )
        try:
            results = run_probes(runner, probes)
        except ProbeError as error:
            print(f"::error::{error}")
            return 1
    return report(probes, results, print)


if __name__ == "__main__":
    sys.exit(main())
