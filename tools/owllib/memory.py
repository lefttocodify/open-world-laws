"""The memory one module's build may take, and the peak each build measures.

CI's runners have 4 processors and 16 GB. Lean's kernel checks each case of a cell
once when the build compiles the module of cases, and once again in the re-check
(`owl-audit kernel`). Nearly all of its work in a case is comparing the long texts,
such as quotes, in the values the case compares, and a module of such cases can need
several gigabytes for it. Lake runs as many Lean processes at once as the machine has
processors, so a few such modules built together took more than a runner has, and
Linux's out-of-memory killer ended the build. So:

- Every container that the jobs and the replay of commits start gives Lake
  `LEAN_NUM_THREADS`, the number of Lean processes it runs at once: PROCESSES. The
  kernel replay runs in PROCESSES parts.
- `tools/ci/memory.toml` (FILE) holds the budget, the peak memory one module's build
  may take, so that PROCESSES of them fit in a runner's memory at once, the lower peak
  above which a build only warns (`early`), and the margin.
  It lists the modules on `main` that are over the budget, each with the peak measured
  on a runner.
- A listed module builds before the rest, in a Lake run of its own, and the kernel
  replays the listed modules first, one at a time (`Budget.alone`), so that none of
  them runs beside another module, whichever modules Lake would pair.
- Each build reads the peak memory of every Lean process that compiles a module from
  Linux's /proc while it runs (`Sampler`), and prints them (`lines`). A module the list
  does not name fails when it took more than the budget, and a listed one when it took
  more than its listed peak and the margin (`judge`). The list only shrinks, so a listed
  module that took no more than the budget must leave it (`within`): that fails where
  the list is the change's own, and only warns where the list is main's and the files
  are a pull request's, as in the verdict, since only the pull request can take the
  module off the list. A listed module whose source is gone, or that is listed at a peak
  within the budget, fails the unit tests (`stale`).

Every amount of memory here is in MiB, 1,048,576 bytes.
"""

from __future__ import annotations

import threading
import tomllib
from collections.abc import Iterable, Mapping
from dataclasses import dataclass
from pathlib import Path
from types import TracebackType
from typing import Any, TypeGuard

PROCESSES = 2
"""The Lean processes a build runs at once, and the parts the kernel replay runs in."""
FILE = "tools/ci/memory.toml"
"""The budget and the modules over it, from the repository root."""
DOCS = "docs/ci.md#the-memory-a-module-may-take"
"""Where the documents say what to do about a module over the budget."""
PROC = Path("/proc")
INTERVAL = 0.5
"""The seconds between two readings of the Lean processes' memory."""
KEYS = frozenset({"budget", "warning", "margin", "over"})
LISTED_KEYS = frozenset({"module", "peak"})
LEAN = "lean"
LIBRARY = "lib/lean/"
COMPILED = ".olean"
SOURCE = ".lean"


class BudgetError(Exception):
    """The budget cannot be read, or breaks one of its rules."""


@dataclass(frozen=True)
class Listed:
    """A module on `main` over the budget, by its source path, and its measured peak."""

    module: str
    peak: int


@dataclass(frozen=True)
class Budget:
    """The peak one module may take, the margin in percent, and the modules over it."""

    budget: int
    margin: int
    over: tuple[Listed, ...] = ()
    warning: int | None = None
    """The peak above which a build warns; None in a file written before there was one."""

    def listed(self, module: str) -> Listed | None:
        """Return the entry of a module the list names, or None."""
        return next((one for one in self.over if one.module == module), None)

    def limit(self, listed: Listed) -> int:
        """Return the most a listed module may take: its peak and the margin."""
        return listed.peak + listed.peak * self.margin // 100

    def alone(self, modules: Iterable[str] | None = None) -> tuple[str, ...]:
        """Return the listed modules a build compiles, which it builds one at a time.

        `modules` are the source paths of the modules a build of part of the package
        compiles; without them, the build is whole and compiles every listed module.
        """
        names = {one.module for one in self.over}
        if modules is not None:
            names &= set(modules)
        return tuple(sorted(names))


def is_count(value: object) -> TypeGuard[int]:
    """Say whether a value read from TOML is a whole number, 0 or more."""
    return isinstance(value, int) and not isinstance(value, bool) and value >= 0


def is_source(path: str) -> bool:
    """Say whether a path is the source of a module under OWL/, written from the root."""
    parts = path.split("/")
    return (
        parts[0] == "OWL"
        and len(parts) > 1
        and path.endswith(SOURCE)
        and all(part not in ("", ".", "..") for part in parts)
    )


def parse(data: Mapping[str, Any]) -> Budget:
    """Return the budget that the contents of FILE give.

    Raises:
        BudgetError: a key is missing or unknown, or a value is not of its form.
    """
    if unknown := sorted(set(data) - KEYS):
        raise BudgetError(f"{FILE}: unknown key {', '.join(unknown)}")
    budget, margin, over = data.get("budget"), data.get("margin"), data.get("over", [])
    if not is_count(budget) or budget == 0:
        raise BudgetError(f"{FILE}: budget must be a whole number of MiB above 0")
    if not is_count(margin):
        raise BudgetError(f"{FILE}: margin must be a whole number of percent, 0 or more")
    warning = data.get("warning")
    if warning is not None and (not is_count(warning) or not 0 < warning <= budget):
        raise BudgetError(
            f"{FILE}: warning must be a whole number of MiB above 0, and no more than the budget"
        )
    if not isinstance(over, list):
        raise BudgetError(f"{FILE}: over must be a list of tables, [[over]]")
    listed: list[Listed] = []
    for entry in over:
        if not isinstance(entry, dict) or set(entry) != LISTED_KEYS:
            raise BudgetError(
                f"{FILE}: each [[over]] holds a module and its peak, and nothing else"
            )
        module, peak = entry["module"], entry["peak"]
        if not isinstance(module, str) or not is_source(module):
            raise BudgetError(f"{FILE}: {module!r} is not the source path of a module under OWL/")
        if not is_count(peak):
            raise BudgetError(f"{FILE}: the peak of {module} must be a whole number of MiB")
        if any(one.module == module for one in listed):
            raise BudgetError(f"{FILE}: {module} is listed twice")
        listed.append(Listed(module, peak))
    return Budget(budget, margin, tuple(listed), warning)


def load(root: Path) -> Budget:
    """Read the budget of the repository at `root`.

    Raises:
        BudgetError: the file cannot be read, or breaks one of its rules.
    """
    try:
        data = tomllib.loads((root / FILE).read_text(encoding="utf-8"))
    except (OSError, UnicodeDecodeError, tomllib.TOMLDecodeError) as error:
        raise BudgetError(f"{FILE} cannot be read: {error}") from error
    return parse(data)


def stale(budget: Budget, root: Path) -> list[str]:
    """Say which entries must leave the list: those whose source is gone, or within the budget."""
    problems: list[str] = []
    for one in budget.over:
        if not (root / one.module).is_file():
            problems.append(f"{one.module} is listed in {FILE}, and has no source.")
        if one.peak <= budget.budget:
            problems.append(
                f"{one.module} is listed in {FILE} at {shown(one.peak)}, within the budget of "
                f"{shown(budget.budget)}."
            )
    return problems


def shown(peak: int) -> str:
    """Return an amount of memory in GiB, as a reader reads it."""
    return f"{peak / 1024:.2f} GiB"


def compiled_module(arguments: list[bytes]) -> str | None:
    """Return the source path of the module a Lean process compiles, from its arguments.

    Lake gives `lean` the compiled file it writes after `-o`, under the build's
    `lib/lean/` folder, so `.../lib/lean/OWL/Core.olean` is the module `OWL/Core.lean`.
    """
    try:
        written = arguments[arguments.index(b"-o") + 1].decode("utf-8")
    except (ValueError, IndexError, UnicodeDecodeError):
        return None
    _, mark, module = written.rpartition(LIBRARY)
    if not mark or not module.endswith(COMPILED):
        return None
    source = module.removesuffix(COMPILED) + SOURCE
    return source if is_source(source) else None


def high_water(status: str) -> int | None:
    """Return a process's peak resident memory so far, VmHWM, from its /proc status, in MiB."""
    for line in status.splitlines():
        name, _, value = line.partition(":")
        if name == "VmHWM":
            number, _, unit = value.strip().partition(" ")
            if unit == "kB" and number.isdigit():
                return (int(number) + 512) // 1024
    return None


def lean_peak(folder: Path) -> tuple[str, int] | None:
    """Return the module a process compiles and its peak so far, when it is a Lean compile."""
    try:
        if (folder / "comm").read_text(encoding="utf-8").strip() != LEAN:
            return None
        module = compiled_module((folder / "cmdline").read_bytes().split(b"\0"))
        peak = high_water((folder / "status").read_text(encoding="utf-8"))
    except (OSError, UnicodeDecodeError):
        return None
    return None if module is None or peak is None else (module, peak)


class Sampler:
    """The peak memory of each Lean process that compiles a module, read while a build runs.

    Used as a context manager around the build. A thread reads Linux's /proc every
    INTERVAL seconds: for each process named `lean`, the module it compiles
    (`compiled_module`) and its peak resident memory so far, VmHWM, which counts every
    page it held at once, the pages of the compiled files it imports among them. A module
    compiled more than once keeps its highest peak. What a process takes after the last
    reading before it ends is not seen. The sampler reads every Lean process of the
    machine, as a runner runs one job at a time. Where there is no /proc, as on macOS, it
    reads nothing (`available`).
    """

    def __init__(self, proc: Path = PROC, interval: float = INTERVAL) -> None:
        """Read the processes in `proc` every `interval` seconds."""
        self.proc = proc
        self.interval = interval
        self.peaks: dict[str, int] = {}
        self._stop = threading.Event()
        self._thread: threading.Thread | None = None

    @property
    def available(self) -> bool:
        """Say whether this machine gives processes' memory in /proc."""
        return (self.proc / "self" / "status").is_file()

    def read(self) -> None:
        """Read every Lean process's memory once, and keep each module's highest peak."""
        try:
            folders = [path for path in self.proc.iterdir() if path.name.isdigit()]
        except OSError:
            return
        for folder in folders:
            found = lean_peak(folder)
            if found is not None:
                module, peak = found
                self.peaks[module] = max(peak, self.peaks.get(module, 0))

    def _run(self) -> None:
        self.read()
        while not self._stop.wait(self.interval):
            self.read()

    def __enter__(self) -> Sampler:
        """Start reading, where the machine gives the memory."""
        if self.available:
            self._thread = threading.Thread(target=self._run, name="memory", daemon=True)
            self._thread.start()
        return self

    def __exit__(
        self,
        kind: type[BaseException] | None,
        error: BaseException | None,
        trace: TracebackType | None,
    ) -> None:
        """Stop reading."""
        self._stop.set()
        if self._thread is not None:
            self._thread.join()


def lines(peaks: Mapping[str, int], *, available: bool = True) -> list[str]:
    """Return the lines that give each module's peak, highest first, or say why there are none."""
    if not available:
        return ["The memory of each module was not measured: this machine has no /proc."]
    if not peaks:
        return ["No Lean process compiled a module, so no memory was measured."]
    ordered = sorted(peaks.items(), key=lambda item: (-item[1], item[0]))
    head = f"The peak memory of each of the {len(ordered)} modules the build compiled:"
    return [head, *(f"{shown(peak):>10}  {module}" for module, peak in ordered)]


CAUSE = (
    "The cost is Lean's kernel comparing the long texts, such as quotes, in the values that "
    "the module's cases compare. A module over the budget waits for a maintainer, unless "
    "its cases can move from `decide` to `and_intros <;> rfl`, which compares almost none of "
    f"those texts: {DOCS}."
)
"""What a module over the budget is told: why it costs, and what happens next."""


def judge(peaks: Mapping[str, int], budget: Budget) -> list[str]:
    """Say, for each module that took too much, why, and what happens next.

    A module the list does not name may take no more than the budget, and a listed one
    no more than its listed peak and the margin.
    """
    problems: list[str] = []
    for module, peak in sorted(peaks.items()):
        listed = budget.listed(module)
        if listed is None and peak > budget.budget:
            problems.append(
                f"{module} took {shown(peak)} at its peak, more than the budget of "
                f"{shown(budget.budget)} that one module may take, so that {PROCESSES} "
                f"build at once on CI's runner. {CAUSE}"
            )
        elif listed is not None and peak > budget.limit(listed):
            problems.append(
                f"{module} took {shown(peak)} at its peak, more than the {shown(listed.peak)} "
                f"that {FILE} lists for it and the margin of {budget.margin}%: a module over "
                f"the budget may not grow. {CAUSE}"
            )
    return problems


def early(peaks: Mapping[str, int], budget: Budget) -> list[str]:
    """Say which modules are within the budget but above its warning, and what to do.

    Nothing fails for it. A listed module is over the budget, or must leave the list, and
    `judge` and `within` speak of it.
    """
    if budget.warning is None:
        return []
    return [
        f"{module} took {shown(peak)} at its peak. That passes, since one module may take "
        f"{shown(budget.budget)}, but it is above {shown(budget.warning)}, where a build starts "
        "to warn. Prove each of its cases by `and_intros <;> rfl`, and give a part that this form "
        "cannot prove, such as a negation, a case of its own. Leave every quote, note and gap "
        "text as it is. If the module is still above the warning, say so in the pull request: "
        f"{DOCS}."
        for module, peak in sorted(peaks.items())
        if budget.listed(module) is None and budget.warning < peak <= budget.budget
    ]


def within(peaks: Mapping[str, int], budget: Budget, *, own: bool) -> list[str]:
    """Say which listed modules took no more than the budget: each must leave the list.

    With `own`, the list is the change's, which must take the module off it. Without, the
    list is main's and the files are a pull request's, which can take the module off only
    its own copy of the list.
    """
    said: list[str] = []
    for module, peak in sorted(peaks.items()):
        if budget.listed(module) is None or peak > budget.budget:
            continue
        took = f"took {shown(peak)} at its peak, within the budget of {shown(budget.budget)}"
        if own:
            said.append(f"{module} {took}: take it off the list in {FILE}, which only shrinks.")
        else:
            said.append(
                f"{module}, which main's {FILE} lists, {took}: the pull request must take it "
                "off the list in its own change, and its own build job fails until it does."
            )
    return said
