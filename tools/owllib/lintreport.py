"""The lint's report, contract lint-report/1: what the lint read in the Lean files.

The lint, `lake exe owl-audit lint`, is the one program that reads Lean syntax. It
reads every Lean file under OWL/ without building it, rejects what its rules do
not allow, and writes what each cell says: its header, citations, amounts, dates,
branches, outcomes, versions and cases. The checks that need any of that read the
report through this module, and never parse Lean themselves.

A report is validated against tools/schemas/lint-report.schema.json, from the
tools that read it, and every index in it is checked to point into its list,
before anything uses it. In the verdict the report comes from the Lean job, which
ran main's lint before any contributed file was built; it is data all the same.

Locally, `owl check` writes the files under OWL/ of the commit it checks to a new
folder, and runs the lint of the repository it runs from over that folder, so
changes that are not committed are not read.
"""

from __future__ import annotations

import json
import os
import subprocess
import tempfile
from collections.abc import Mapping, Sequence
from dataclasses import dataclass
from pathlib import Path
from typing import Any

from owllib import jsonschema
from owllib.environment import INSTALL_ELAN
from owllib.gitdata import REGULAR, Tree

SCHEMA = Path(__file__).resolve().parents[1] / "schemas" / "lint-report.schema.json"
CONTRACT = "lint-report/1"
LAKE = "lake"
LINT = (LAKE, "exe", "owl-audit", "lint")
LEAN_FOLDER = "OWL/"
PASSED = 0
FOUND_PROBLEMS = 1


class LintReportError(Exception):
    """The report is missing, is not valid, or the lint could not run."""


@dataclass(frozen=True)
class Place:
    """Where something is written: line and column count from 1, and 0 means the whole file."""

    file: str
    line: int
    column: int

    def shown(self) -> str:
        """Write the place as file:line:column, or the file alone."""
        return f"{self.file}:{self.line}:{self.column}" if self.line else self.file


@dataclass(frozen=True)
class Span:
    """Where a piece of text is written: its first character, and the place just after its last."""

    start: Place
    end: Place


@dataclass(frozen=True)
class Problem:
    """Something the lint rejects."""

    place: Place
    rule: str
    message: str

    def shown(self) -> str:
        """Write the problem on one line, as the lint prints it."""
        return f"{self.place.shown()}: [{self.rule}] {self.message}"


@dataclass(frozen=True)
class Citation:
    """A citation, with Core's `source` written `jurisdiction`."""

    name: str | None
    jurisdiction: str
    provision: str
    version: str
    language: str
    quote: str
    at: Place


@dataclass(frozen=True)
class Unit:
    """The unit a duration is counted in: a constructor of Core's Period, such as year.

    For a working day, per_week is how many working days the law's week has. It is part of
    the unit, not a figure, so the number check does not look for it in a quote.
    """

    case: str
    per_week: int | None


@dataclass(frozen=True)
class Amount:
    """A literal amount: its form, and the fields of that form, such as minor and currency.

    A duration's unit is a Unit, or None when the lint could not read it.
    """

    form: str
    fields: Mapping[str, Any]
    at: Place


@dataclass(frozen=True)
class Dated:
    """A date written out, YYYY-MM-DD, and where."""

    date: str
    at: Place


@dataclass(frozen=True)
class Branch:
    """A branch or an exception of a rule.

    An exception's condition is where the body of its `applies` function is written,
    so that a copy of the cell can negate it; None for a general branch, and for an
    exception whose `applies` is not written as a `fun`.
    """

    name: str
    kind: str
    summary: str
    basis: tuple[int, ...]
    searched: tuple[str, ...]
    at: Place
    condition: Span | None


@dataclass(frozen=True)
class Precedence:
    """Which of two exceptions prevails."""

    prevails: str
    over: str
    basis: tuple[int, ...]
    at: Place


@dataclass(frozen=True)
class Outcome:
    """An outcome, or another constructor that carries citations or searches."""

    case: str
    branch: int | None
    basis: tuple[int, ...]
    amounts: tuple[int, ...]
    searched: tuple[str, ...]
    at: Place


@dataclass(frozen=True)
class Period:
    """A period of dates; None where it has no end or could not be read."""

    start: str | None
    stop: str | None

    def holds(self, date: str) -> bool:
        """Say whether a date, YYYY-MM-DD, is in the period."""
        return (self.start is None or self.start <= date) and (
            self.stop is None or date <= self.stop
        )


@dataclass(frozen=True)
class Version:
    """A dated version of a cell's rule."""

    name: str | None
    in_force: Period
    general: int | None
    exceptions: tuple[int, ...]
    precedence: tuple[int, ...]
    at: Place

    @property
    def branches(self) -> tuple[int, ...]:
        """Its general branch and its exceptions, by index."""
        return ((self.general,) if self.general is not None else ()) + self.exceptions


@dataclass(frozen=True)
class Case:
    """A case: a theorem the build proves."""

    theorem: str
    doc: str | None
    proof: str
    origin: str
    review: str | None
    strings: tuple[str, ...]
    evaluates: bool
    dates: tuple[str, ...]
    amounts: tuple[int, ...]
    at: Place


@dataclass(frozen=True)
class Need:
    """An answer a cell takes from another cell."""

    cell: str
    own_facts: bool


@dataclass(frozen=True)
class Header:
    """What a cell's `cell` definition says it is."""

    id: str
    jurisdiction: str
    topic: str
    topic_version: int
    topic_module: str
    covers: Period
    needs: tuple[Need, ...]
    at: Place


@dataclass(frozen=True)
class Cell:
    """What one cell's Lean files say. Indexes count in the cell's own lists."""

    folder: str
    namespace: str
    header: Header | None
    citations: tuple[Citation, ...]
    amounts: tuple[Amount, ...]
    dates: tuple[Dated, ...]
    branches: tuple[Branch, ...]
    precedence: tuple[Precedence, ...]
    outcomes: tuple[Outcome, ...]
    versions: tuple[Version, ...]
    cases: tuple[Case, ...]


@dataclass(frozen=True)
class Interaction:
    """How a jurisdiction's rule on a topic binds the tiers below it."""

    topic: str
    upper: str
    lower: str
    mode: str
    basis: tuple[int, ...]
    in_force: Period
    at: Place


@dataclass(frozen=True)
class InteractionsFile:
    """What one Interactions.lean says."""

    file: str
    namespace: str
    citations: tuple[Citation, ...]
    records: tuple[Interaction, ...]


@dataclass(frozen=True)
class Report:
    """The whole report."""

    passed: bool
    problems: tuple[Problem, ...]
    files: Mapping[str, str]
    """Each file under OWL/ the lint recognised, with its role."""
    cells: tuple[Cell, ...]
    interactions: tuple[InteractionsFile, ...]

    def cell(self, folder: str) -> Cell | None:
        """Return the cell whose folder is `folder`, if the report has it."""
        return next((cell for cell in self.cells if cell.folder == folder), None)


def place(data: Mapping[str, Any]) -> Place:
    """Read a place."""
    return Place(data["file"], data["line"], data["column"])


def span(data: Mapping[str, Any] | None) -> Span | None:
    """Read a span, or null."""
    return None if data is None else Span(place(data["start"]), place(data["end"]))


def period(data: Mapping[str, Any]) -> Period:
    """Read a period."""
    return Period(data["start"], data["stop"])


def citation(data: Mapping[str, Any]) -> Citation:
    """Read a citation."""
    return Citation(
        data["name"],
        data["jurisdiction"],
        data["provision"],
        data["version"],
        data["language"],
        data["quote"],
        place(data["at"]),
    )


def amount(data: Mapping[str, Any]) -> Amount:
    """Read an amount."""
    fields = {key: value for key, value in data.items() if key not in ("form", "at")}
    unit = fields.get("unit")
    if isinstance(unit, Mapping):
        fields["unit"] = Unit(unit["case"], unit["per_week"])
    return Amount(data["form"], fields, place(data["at"]))


def cell(data: Mapping[str, Any]) -> Cell:
    """Read what the report says about one cell."""
    header = data["header"]
    return Cell(
        folder=data["folder"],
        namespace=data["namespace"],
        header=None
        if header is None
        else Header(
            header["id"],
            header["jurisdiction"],
            header["topic"],
            header["topic_version"],
            header["topic_module"],
            period(header["covers"]),
            tuple(Need(need["cell"], need["own_facts"]) for need in header["needs"]),
            place(header["at"]),
        ),
        citations=tuple(citation(item) for item in data["citations"]),
        amounts=tuple(amount(item) for item in data["amounts"]),
        dates=tuple(Dated(item["date"], place(item["at"])) for item in data["dates"]),
        branches=tuple(
            Branch(
                item["name"],
                item["kind"],
                item["summary"],
                tuple(item["basis"]),
                tuple(item["searched"]),
                place(item["at"]),
                span(item["condition"]),
            )
            for item in data["branches"]
        ),
        precedence=tuple(
            Precedence(item["prevails"], item["over"], tuple(item["basis"]), place(item["at"]))
            for item in data["precedence"]
        ),
        outcomes=tuple(
            Outcome(
                item["case"],
                item["branch"],
                tuple(item["basis"]),
                tuple(item["amounts"]),
                tuple(item["searched"]),
                place(item["at"]),
            )
            for item in data["outcomes"]
        ),
        versions=tuple(
            Version(
                item["name"],
                period(item["in_force"]),
                item["general"],
                tuple(item["exceptions"]),
                tuple(item["precedence"]),
                place(item["at"]),
            )
            for item in data["versions"]
        ),
        cases=tuple(
            Case(
                item["theorem"],
                item["doc"],
                item["proof"],
                item["origin"],
                item["review"],
                tuple(item["strings"]),
                item["evaluates"],
                tuple(item["dates"]),
                tuple(item["amounts"]),
                place(item["at"]),
            )
            for item in data["cases"]
        ),
    )


def interactions_file(data: Mapping[str, Any]) -> InteractionsFile:
    """Read what the report says about one Interactions.lean."""
    return InteractionsFile(
        data["file"],
        data["namespace"],
        tuple(citation(item) for item in data["citations"]),
        tuple(
            Interaction(
                item["topic"],
                item["upper"],
                item["lower"],
                item["mode"],
                tuple(item["basis"]),
                period(item["in_force"]),
                place(item["at"]),
            )
            for item in data["records"]
        ),
    )


def index_problems(report: Report) -> list[str]:
    """Return every index that points outside its list."""
    problems: list[str] = []

    def check(where: str, indexes: Sequence[int | None], size: int, of: str) -> None:
        problems.extend(
            f"{where}: index {index} is not in its {of}, which has {size}"
            for index in indexes
            if index is not None and not 0 <= index < size
        )

    for item in report.cells:
        citations, amounts = len(item.citations), len(item.amounts)
        branches, precedence = len(item.branches), len(item.precedence)
        for branch in item.branches:
            check(branch.at.shown(), branch.basis, citations, "citations")
        for entry in item.precedence:
            check(entry.at.shown(), entry.basis, citations, "citations")
        for outcome in item.outcomes:
            check(outcome.at.shown(), outcome.basis, citations, "citations")
            check(outcome.at.shown(), outcome.amounts, amounts, "amounts")
            check(outcome.at.shown(), (outcome.branch,), branches, "branches")
        for version in item.versions:
            check(version.at.shown(), version.branches, branches, "branches")
            check(version.at.shown(), version.precedence, precedence, "precedence")
        for case in item.cases:
            check(case.at.shown(), case.amounts, amounts, "amounts")
    for file in report.interactions:
        for record in file.records:
            check(record.at.shown(), record.basis, len(file.citations), "citations")
    return problems


def condition_problems(report: Report) -> list[str]:
    """Return every condition placed outside its exception's file, or ending before it starts.

    The schema already refuses a condition on a general branch.
    """
    problems: list[str] = []
    for item in report.cells:
        for branch in item.branches:
            where = branch.condition
            if where is None:
                continue
            if where.start.file != branch.at.file or where.end.file != branch.at.file:
                problems.append(f"{branch.at.shown()}: its condition is in another file")
            elif (where.end.line, where.end.column) <= (where.start.line, where.start.column):
                problems.append(
                    f"{branch.at.shown()}: its condition ends where it starts or before"
                )
    return problems


def parse(data: object, validator: jsonschema.Validator | None = None) -> Report:
    """Read a report from its JSON value, once it is valid.

    Raises:
        LintReportError: the value breaks the contract, or an index points nowhere.
    """
    validator = validator or jsonschema.Validator(jsonschema.load(SCHEMA))
    errors = validator.errors(data)
    if errors:
        raise LintReportError(f"the lint's report breaks {CONTRACT}: {'; '.join(errors[:5])}")
    assert isinstance(data, dict)  # noqa: S101  (the schema says it is an object)
    report = Report(
        passed=data["passed"],
        problems=tuple(
            Problem(
                Place(item["file"], item["line"], item["column"]), item["rule"], item["message"]
            )
            for item in data["problems"]
        ),
        files={item["path"]: item["role"] for item in data["files"]},
        cells=tuple(cell(item) for item in data["cells"]),
        interactions=tuple(interactions_file(item) for item in data["interactions"]),
    )
    wrong = index_problems(report) + condition_problems(report)
    if wrong:
        raise LintReportError(f"the lint's report breaks {CONTRACT}: {'; '.join(wrong[:5])}")
    return report


def load(path: Path) -> Report:
    """Read and validate the report in a file.

    Raises:
        LintReportError: there is no such file, or it breaks the contract.
    """
    try:
        text = path.read_text(encoding="utf-8")
    except FileNotFoundError as error:
        raise LintReportError(f"there is no lint report at {path}") from error
    except (OSError, UnicodeDecodeError) as error:
        raise LintReportError(f"the lint report at {path} cannot be read: {error}") from error
    try:
        data = json.loads(text)
    except ValueError as error:
        raise LintReportError(f"the lint report at {path} is not JSON: {error}") from error
    return parse(data)


def write_lean_files(tree: Tree, target: Path) -> int:
    """Write the regular files under OWL/ of a commit to an empty folder; return how many.

    Links, submodules and anything else that is not a regular file are left out, so
    the lint, which rejects a link, finds none: the scope check reports them.
    """
    count = 0
    for path, entry in sorted(tree.entries.items()):
        if not path.startswith(LEAN_FOLDER) or entry.mode != REGULAR:
            continue
        content = tree.read(path)
        if content is None:
            continue
        destination = target / path
        if target.resolve() not in destination.resolve().parents:
            continue
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_bytes(content)
        count += 1
    return count


def elan_bin(environ: Mapping[str, str]) -> Path:
    """Return the folder where elan keeps lean and lake: bin under ELAN_HOME, or ~/.elan/bin."""
    home = environ.get("ELAN_HOME")
    return (Path(home) if home else Path.home() / ".elan") / "bin"


def not_started(program: Sequence[str], error: OSError, environ: Mapping[str, str]) -> str:
    """Say why the lint could not start: for lake missing from the PATH, where elan keeps it."""
    if program[0] != LAKE or not isinstance(error, FileNotFoundError):
        return f"{error}; install Lean with tools/owl setup"
    folder = elan_bin(environ)
    if any((folder / name).is_file() for name in (LAKE, f"{LAKE}.exe")):
        return f"lake is not on the PATH, but elan's bin folder holds it: add {folder} to the PATH"
    return f"lake is not on the PATH, nor in elan's bin folder {folder}: {INSTALL_ELAN}"


def run(root: Path, tree: Tree, program: Sequence[str] = LINT) -> Report:
    """Run the lint of `root` over the files under OWL/ of a commit, and read its report.

    Raises:
        LintReportError: the lint could not run, or wrote no valid report.
    """
    with tempfile.TemporaryDirectory(prefix="owl-lint-") as temporary:
        folder = Path(temporary) / "tree"
        folder.mkdir()
        write_lean_files(tree, folder)
        return lint_folder(root, folder, program)


def lint_folder(root: Path, folder: Path, program: Sequence[str] = LINT) -> Report:
    """Run the lint of `root` over the files under OWL/ in a folder, and read its report.

    Raises:
        LintReportError: the lint could not run, or wrote no valid report.
    """
    with tempfile.TemporaryDirectory(prefix="owl-lint-") as temporary:
        report = Path(temporary) / "report.json"
        command = [*program, "--root", str(folder), "--report", str(report)]
        try:
            done = subprocess.run(command, cwd=root, check=False, capture_output=True, text=True)
        except OSError as error:
            reason = not_started(program, error, os.environ)
            raise LintReportError(f"the lint could not start: {reason}") from error
        if done.returncode not in (PASSED, FOUND_PROBLEMS):
            detail = (done.stderr or done.stdout).strip().splitlines()[-3:]
            raise LintReportError(
                f"the lint stopped with status {done.returncode}: {' '.join(detail)}"
            )
        return load(report)
