"""The mutation check: whether the cases of a reviewed cell notice small changes to it.

A review's cases are worth what they catch. `owl review <cell> --assignment <n> --mutants`
makes copies of a cell, each with one change to the cell's `Encoding.lean`, and builds each
copy with the cell's own cases and the cases of every review of the cell, the reader's
included. A change after which a case no longer holds is caught. One that every case lets
through survived: the cases do not pin what it changed, and a person decides whether a
case is missing. On a review pull request, the job `mutants` of the verdict workflow makes
the same copies of each cell whose reviews the pull request changes, with the new review's
cases among them, and gives the verdict one word (`word`). The verdict turns a survivor
into a flag for a person, never into a failure.

The places come from the lint's report, so nothing here reads Lean beyond the one literal
at a place the report gives:

- each amount written in the cell's `Encoding.lean`, one unit up and one unit down: money
  by its minor unit, a ratio by its numerator, a duration by its count, an age by its years
  and a number by itself, never below 0;
- the first day of each version, where the version writes it, one day later. Core holds a
  cell's versions to follow one another with no gap, from the cell's first day, so the
  day that joins it moves with it: the last day of the version before, or, for the first
  version, the cell's own first day, which the copy's cell.toml then gives as its
  `covers_from` too, since the lint holds the two to each other. A first version that
  begins before the cell's first day is left as it is, since no case can see it;
- the condition of each exception, negated: the report gives where the body of the `fun`
  that its `applies` is written, and the copy writes `!(` before it and `)` after it. An
  exception whose `applies` is written otherwise, such as the name of a definition, has no
  condition to negate, and the log says so.

Each place is changed once before any is changed twice, in the order the file writes them,
and a cell is changed at most 8 times. A cell with fewer places has each of them changed,
and the log says how many it had. A cell with none ends as "nothing to change", which is
not a flag.

The copies are made apart from the checkout, from the package's Lean files only: the
lakefile, its manifest, the toolchain and `OWL/`. A base copy, built once, holds the
compiled files each change starts from. The lint reads every changed copy again, and its
report must show the change at its place, so a change that did not take is never counted
as caught: it was not made, and the run is unjudged. A change after which the encoding itself
no longer builds, such as a vote's share of nothing, which Core refuses, is invalid: no cell
can hold it, so it is neither caught nor a gap in the cases.
"""

from __future__ import annotations

import re
import shutil
import subprocess
from collections.abc import Callable, Sequence
from dataclasses import dataclass
from datetime import date, timedelta
from pathlib import Path

from owllib.checks.base import counted
from owllib.ids import CELL_FILE
from owllib.lintreport import (
    LAKE,
    Branch,
    Cell,
    LintReportError,
    Place,
    Report,
    Span,
    lint_folder,
)

MOST = 8
"""The most changes made to one cell."""
SOURCES = ("lakefile.toml", "lake-manifest.json", "lean-toolchain", "OWL")
"""What a copy holds of the package: what lake and the lint read."""
COMPILED = Path(".lake") / "build" / "lib"
"""The compiled files a base copy starts from, where the source has them."""
ENCODING = "Encoding.lean"
CASES = "Cases.lean"
REVIEWS = "reviews"
BUILD = (LAKE, "build", "--wfail")
LAST_LINES = 12

DATE = "date"
STEP = {"money": "minor", "ratio": "num", "duration": "count", "age": "years", "number": "value"}
"""The field that one unit of each form of amount changes."""
DATE_FIELDS = ("year", "month", "day")
CONDITION = "condition"
EXCEPTION = "exception"
NEGATED = ("!(", ")")
"""What a copy writes before an exception's condition and after it, to negate it."""

CAUGHT = "caught"
SURVIVED = "survived"
INVALID = "invalid"
NOT_MADE = "not made"
NOTHING = "nothing"
UNJUDGED = "unjudged"
WORDS = (CAUGHT, SURVIVED, NOTHING, UNJUDGED)
"""What a run gives the verdict, in one word: every change caught, one survived, nothing to
change, or something that could not be judged."""

COVERS_FROM_RE = r'^(covers_from[ \t]*=[ \t]*"){}("[ \t]*)$'
"""A line of cell.toml that gives the cell's first day, the day in braces."""

NUMERAL_RE = re.compile(r"[0-9]+(?![\w.'])")
IDENTIFIER_RE = re.compile(r"[A-Za-z_][A-Za-z0-9_']*")


class MutantError(Exception):
    """A change cannot be made, or a copy cannot be read."""


@dataclass(frozen=True)
class Edit:
    """One piece of Encoding.lean changed at a place the report gives.

    A literal, with its form and its value before and after; or an exception's condition, as
    it is written and negated.
    """

    place: Place
    form: str
    """The amount's form, such as money; `date`; or `condition`."""
    before: str
    after: str
    name: str = ""
    """For a condition, the name of its exception."""


@dataclass(frozen=True)
class Change:
    """A change to a cell: its edit at the place it changes, and any edit that keeps it whole."""

    edit: Edit
    joined: Edit | None = None
    """For a first day, the day that moves with it: the last day before it, or the cell's first."""

    @property
    def edits(self) -> tuple[Edit, ...]:
        """Return every edit the change makes."""
        return (self.edit,) if self.joined is None else (self.edit, self.joined)

    @property
    def moves_cell(self) -> bool:
        """Whether the change moves the cell's own first day, which cell.toml gives too."""
        joined = self.joined
        return self.edit.form == DATE and joined is not None and joined.before == self.edit.before

    def shown(self) -> str:
        """Write the change on one line, with its place."""
        edit = self.edit
        if edit.form == CONDITION:
            return (
                f"{edit.place.shown()}: condition of {edit.name}, {flat(edit.before)} → "
                f"{flat(edit.after)}"
            )
        if edit.form != DATE:
            return (
                f"{edit.place.shown()}: {edit.form} {STEP[edit.form]} {edit.before} → {edit.after}"
            )
        moved = (
            "the cell's first day with it"
            if self.moves_cell
            else "the version before it ending a day later"
        )
        return f"{edit.place.shown()}: first day {edit.before} → {edit.after}, {moved}"


@dataclass(frozen=True)
class Ending:
    """How one change ended: caught, survived, invalid or not made, and why if not judged."""

    change: Change
    ending: str
    reason: str = ""


@dataclass(frozen=True)
class Result:
    """What the copies of one cell showed."""

    folder: str
    places: int = 0
    endings: tuple[Ending, ...] = ()
    unjudged: str | None = None
    """Why no change of the cell could be judged, when none could."""
    unnegated: tuple[Branch, ...] = ()
    """The exceptions whose condition no copy can negate, since the report does not place it."""

    @property
    def word(self) -> str:
        """Return the one word the verdict reads."""
        found = {ending.ending for ending in self.endings}
        if SURVIVED in found:
            return SURVIVED
        if self.unjudged is not None or NOT_MADE in found:
            return UNJUDGED
        return CAUGHT if CAUGHT in found else NOTHING

    def lines(self) -> list[str]:
        """Return the log: the cell, then each change and how it ended."""
        if self.unjudged is not None:
            return [f"{self.folder}: no change was judged: {self.unjudged}"]
        skipped = [
            f"  {'skipped':<9} {branch.at.shown()}: the condition of {branch.name} is not "
            "written as a fun, so no copy negates it"
            for branch in self.unnegated
        ]
        if not self.endings:
            return [
                f"{self.folder}: its {ENCODING} writes no amount, no first day of a version and "
                "no condition of an exception that a copy can negate: nothing to change",
                *skipped,
            ]
        lines = [
            f"{self.folder}: {counted(self.places, 'place', 'places')} to change, "
            f"{counted(len(self.endings), 'change', 'changes')}"
        ]
        for ending in self.endings:
            reason = f": {ending.reason}" if ending.reason else ""
            label = ending.ending.upper() if ending.ending == SURVIVED else ending.ending
            lines.append(f"  {label:<9} {ending.change.shown()}{reason}")
        lines += skipped
        tally = ", ".join(
            f"{sum(ending.ending == name for ending in self.endings)} {name}"
            for name in (CAUGHT, SURVIVED, INVALID, NOT_MADE)
            if any(ending.ending == name for ending in self.endings)
        )
        lines.append(f"  {tally}")
        if self.word == SURVIVED:
            lines.append(
                "  A change that survived is one no case notices: a person decides whether a "
                "case is missing."
            )
        return lines


def word(results: Sequence[Result]) -> str:
    """Return the word for several cells: the first of survived, unjudged and caught found."""
    found = {result.word for result in results}
    return next((name for name in (SURVIVED, UNJUDGED, CAUGHT) if name in found), NOTHING)


def flat(text: str) -> str:
    """Return a text on one line, each run of spaces and line breaks made one space."""
    return " ".join(text.split())


def offset(text: str, place: Place, *, end: bool = False) -> int:
    """Return where a place, line and column from 1, is in a text.

    With `end`, the place may also be just after the last character of its line, as the
    end of a span is.

    Raises:
        MutantError: the text has no such place.
    """
    lines = text.split("\n")
    width = len(lines[place.line - 1]) + (1 if end else 0) if 1 <= place.line <= len(lines) else 0
    if not 1 <= place.column <= width:
        raise MutantError(f"{place.shown()} is not in the file")
    return sum(len(line) + 1 for line in lines[: place.line - 1]) + place.column - 1


def span_text(text: str, span: Span) -> str:
    """Return the text that a span covers.

    Raises:
        MutantError: the span is not in the text, or ends where it starts or before.
    """
    start, end = offset(text, span.start), offset(text, span.end, end=True)
    if end <= start:
        raise MutantError(f"{span.start.shown()}: the span ends where it starts or before")
    return text[start:end]


def string_end(text: str, start: int) -> int:
    """Return where the string literal that opens at `start` ends, past its closing quote.

    Raises:
        MutantError: it never closes.
    """
    index = start + 1
    while index < len(text):
        if text[index] == "\\":
            index += 2
            continue
        if text[index] == '"':
            return index + 1
        index += 1
    raise MutantError("a string literal does not close")


def comment_end(text: str, start: int) -> int:
    """Return where the block comment that opens at `start` ends; block comments nest.

    Raises:
        MutantError: it never closes.
    """
    depth, index = 0, start
    while index < len(text):
        if text.startswith("/-", index):
            depth += 1
            index += 2
        elif text.startswith("-/", index):
            depth -= 1
            index += 2
            if depth == 0:
                return index
        else:
            index += 1
    raise MutantError("a block comment does not close")


def literal_end(text: str, start: int) -> int:
    """Return where the structure literal whose brace is at `start` ends, past its brace.

    Strings and comments are skipped, so a brace in either does not count.

    Raises:
        MutantError: there is no brace at `start`, or it never closes.
    """
    if text[start : start + 1] != "{":
        raise MutantError("the report's place is not a structure literal's brace")
    depth, index = 0, start
    while index < len(text):
        if text.startswith("--", index):
            index = text.find("\n", index)
            if index < 0:
                break
        elif text.startswith("/-", index):
            index = comment_end(text, index)
        elif text[index] == '"':
            index = string_end(text, index)
        else:
            if text[index] == "{":
                depth += 1
            elif text[index] == "}":
                depth -= 1
                if depth == 0:
                    return index + 1
            index += 1
    raise MutantError("a structure literal does not close")


def day_after(day: str) -> str | None:
    """Return the day after a day, YYYY-MM-DD, or None after the last day there is."""
    try:
        return (date.fromisoformat(day) + timedelta(days=1)).isoformat()
    except (ValueError, OverflowError):
        return None


def written(cell: Cell, text: str, day: str, begin: int, end: int | None = None) -> Place | None:
    """Return where the report first gives a day written in Encoding.lean from `begin` to `end`.

    Raises:
        MutantError: a place the report gives is not in the file.
    """
    encoding = f"{cell.folder}/{ENCODING}"
    found = sorted(
        (dated.at for dated in cell.dates if dated.at.file == encoding and dated.date == day),
        key=lambda place: (place.line, place.column),
    )
    return next(
        (
            place
            for place in found
            if begin <= offset(text, place) and (end is None or offset(text, place) < end)
        ),
        None,
    )


def inside(cell: Cell, text: str, day: str, literal: Place) -> Place | None:
    """Return where a day is first written inside the structure literal at a place.

    Raises:
        MutantError: the place is not a literal's brace, or not in the file.
    """
    begin = offset(text, literal)
    return written(cell, text, day, begin, literal_end(text, begin))


def joined_day(cell: Cell, text: str, index: int, start: str, later: str) -> Edit | None:
    """Return the edit that moves the day joining a version's first day, or None.

    For the first version, that is the cell's own first day, written in `cell` after the
    report's place of the header; for another, the last day of the version before it.

    Raises:
        MutantError: a place the report gives is not in the file, or not a literal.
    """
    if index == 0:
        header = cell.header
        if header is None or header.covers.start != start:
            return None
        place = written(cell, text, start, offset(text, header.at))
        return None if place is None else Edit(place, DATE, start, later)
    before = cell.versions[index - 1]
    stop = before.in_force.stop
    if stop is None or day_after(stop) != start:
        return None
    place = inside(cell, text, stop, before.at)
    return None if place is None else Edit(place, DATE, stop, start)


def first_days(cell: Cell, text: str) -> list[Change]:
    """Return a change for each version's first day: one day later, with the day that joins it.

    The day is the first date the report gives inside the version's literal that is the
    version's first day. A version whose first day, or the day that joins it, is written
    elsewhere, by a name, gives no change; so does a first version that begins before the
    cell's first day.
    """
    encoding = f"{cell.folder}/{ENCODING}"
    changes: list[Change] = []
    for index, version in enumerate(cell.versions):
        start = version.in_force.start
        later = day_after(start) if start is not None else None
        if start is None or later is None or version.at.file != encoding:
            continue
        try:
            place = inside(cell, text, start, version.at)
            joined = joined_day(cell, text, index, start, later)
        except MutantError:
            continue
        if place is not None and joined is not None:
            changes.append(Change(Edit(place, DATE, start, later), joined))
    return changes


def conditions(cell: Cell, text: str) -> list[Change]:
    """Return a change for each exception's condition that the report places: negated.

    Raises:
        MutantError: the report places a condition outside the file.
    """
    encoding = f"{cell.folder}/{ENCODING}"
    opening, closing = NEGATED
    changes: list[Change] = []
    for branch in cell.branches:
        span = branch.condition
        if branch.kind != EXCEPTION or span is None or span.start.file != encoding:
            continue
        before = span_text(text, span)
        negated = f"{opening}{before}{closing}"
        changes.append(Change(Edit(span.start, CONDITION, before, negated, branch.name)))
    return changes


def unnegated(cell: Cell) -> tuple[Branch, ...]:
    """Return the exceptions of Encoding.lean whose condition the report does not place.

    Their `applies` is not written `fun … => …`: it names a definition, say. No copy can
    negate such a condition.
    """
    encoding = f"{cell.folder}/{ENCODING}"
    return tuple(
        branch
        for branch in cell.branches
        if branch.kind == EXCEPTION and branch.condition is None and branch.at.file == encoding
    )


def plan(cell: Cell, text: str) -> tuple[list[Change], int]:
    """Return the changes to make to a cell, at most 8, and how many places it has.

    `text` is the cell's Encoding.lean. Each place is changed once, in the order the file
    writes them, before any is changed a second time.

    Raises:
        MutantError: the report places a condition outside the file.
    """
    encoding = f"{cell.folder}/{ENCODING}"
    places: list[tuple[Place, list[Change]]] = []
    for amount in cell.amounts:
        name = STEP.get(amount.form)
        value = amount.fields.get(name) if name else None
        if amount.at.file != encoding or not isinstance(value, int) or isinstance(value, bool):
            continue
        steps = [Change(Edit(amount.at, amount.form, str(value), str(value + 1)))]
        if value > 0:
            steps.append(Change(Edit(amount.at, amount.form, str(value), str(value - 1))))
        places.append((amount.at, steps))
    places += [(change.edit.place, [change]) for change in first_days(cell, text)]
    places += [(change.edit.place, [change]) for change in conditions(cell, text)]
    places.sort(key=lambda item: (item[0].line, item[0].column))
    rounds = max((len(steps) for _, steps in places), default=0)
    ordered = [steps[i] for i in range(rounds) for _, steps in places if i < len(steps)]
    return ordered[:MOST], len(places)


def set_field(literal: str, name: str, before: int, after: int) -> str:
    """Return a structure literal with one numeral field changed from `before` to `after`.

    Raises:
        MutantError: the literal does not write the field once, as a numeral that is `before`.
    """
    pattern = re.compile(rf"(?<![\w.']){name}\s*:=\s*([0-9]+)(?![\w.'])")
    found = list(pattern.finditer(literal))
    if len(found) != 1 or int(found[0][1]) != before:
        raise MutantError(f"the literal does not write {name} := {before} once")
    return literal[: found[0].start(1)] + str(after) + literal[found[0].end(1) :]


def edited(text: str, edit: Edit) -> str:
    """Return a text with one literal changed at its place.

    Raises:
        MutantError: the literal at the place is not the one the report describes.
    """
    start = offset(text, edit.place)
    if edit.form == CONDITION:
        end = start + len(edit.before)
        if text[start:end] != edit.before:
            raise MutantError(f"the condition of {edit.name} is not at {edit.place.shown()}")
        return text[:start] + edit.after + text[end:]
    if edit.form == "number":
        match = NUMERAL_RE.match(text, start)
        if match is None or int(match[0]) != int(edit.before):
            raise MutantError(f"the numeral {edit.before} is not at {edit.place.shown()}")
        return text[:start] + edit.after + text[match.end() :]
    end = literal_end(text, start)
    literal = text[start:end]
    if edit.form == DATE:
        parts = zip(DATE_FIELDS, edit.before.split("-"), edit.after.split("-"), strict=True)
        for name, before, after in parts:
            literal = set_field(literal, name, int(before), int(after))
    else:
        literal = set_field(literal, STEP[edit.form], int(edit.before), int(edit.after))
    return text[:start] + literal + text[end:]


def changed(text: str, change: Change) -> str:
    """Return the text of Encoding.lean with a change made: its edits, the last written first.

    An edit can make a literal longer or shorter, which moves what follows it on its line,
    so the edits are made from the end of the file back.

    Raises:
        MutantError: a literal at a place is not the one the report describes.
    """
    for edit in sorted(change.edits, key=lambda e: (e.place.line, e.place.column), reverse=True):
        text = edited(text, edit)
    return text


def covered(text: str, change: Change) -> str:
    """Return a cell.toml's text with `covers_from` moved as the change moves the first day.

    The lint holds `covers_from` to the first day of the cell's `covers` (its rule `toml`), so
    a copy that moves the one moves the other, and the lint reads the copy as a whole cell.

    Raises:
        MutantError: cell.toml does not give `covers_from` as the day the change moves, on
            one line.
    """
    before, after = change.edit.before, change.edit.after
    pattern = re.compile(COVERS_FROM_RE.format(re.escape(before)), re.MULTILINE)
    written, count = pattern.subn(rf"\g<1>{after}\g<2>", text)
    if count != 1:
        raise MutantError(f'{CELL_FILE} does not give covers_from = "{before}" on one line')
    return written


def took(report: Report, folder: str, change: Change, text: str) -> bool:
    """Say whether the report of a changed copy shows each edit of the change at its place.

    `text` is the copy's Encoding.lean, where a negated condition is read at the span that
    the report gives it.
    """
    cell = report.cell(folder)
    if cell is None:
        return False

    def reads(span: Span) -> str | None:
        try:
            return span_text(text, span)
        except MutantError:
            return None

    def shows(edit: Edit) -> bool:
        if edit.form == CONDITION:
            return any(
                branch.name == edit.name
                and branch.condition is not None
                and branch.condition.start == edit.place
                and reads(branch.condition) == edit.after
                for branch in cell.branches
            )
        if edit.form == DATE:
            return any(dated.at == edit.place and dated.date == edit.after for dated in cell.dates)
        return any(
            amount.at == edit.place
            and amount.form == edit.form
            and str(amount.fields.get(STEP[edit.form])) == edit.after
            for amount in cell.amounts
        )

    return all(shows(edit) for edit in change.edits)


def module(path: str) -> str:
    """Return the name of the module a Lean file under OWL/ is, as lake builds it."""
    parts = path.removesuffix(".lean").split("/")
    return ".".join(part if IDENTIFIER_RE.fullmatch(part) else f"«{part}»" for part in parts)


def case_files(copy: Path, folder: str) -> list[str]:
    """Return the cell's Cases.lean and the Cases.lean of each of its reviews, in a copy."""
    reviews = sorted(
        path.relative_to(copy).as_posix()
        for path in (copy / folder / REVIEWS).glob(f"*/{CASES}")
        if path.is_file()
    )
    return [f"{folder}/{CASES}", *reviews]


@dataclass(frozen=True)
class Built:
    """How a build ended: its exit status, and the end of what it wrote."""

    status: int
    said: str = ""


Linter = Callable[[Path], Report]
"""Run the lint over a copy and return its report; raise MutantError when it cannot run."""
Builder = Callable[[Path, Sequence[str]], Built]
"""Build modules in a copy, with warnings as errors."""


def copy_sources(source: Path, target: Path) -> None:
    """Copy the package's Lean files, and any compiled files of the source, to a new folder."""
    target.mkdir(parents=True)
    for name in SOURCES:
        path = source / name
        if path.is_dir():
            shutil.copytree(path, target / name, symlinks=True)
        elif path.is_file():
            shutil.copy2(path, target / name)
    if (source / COMPILED).is_dir():
        shutil.copytree(source / COMPILED, target / COMPILED, symlinks=True)


def judge(  # noqa: PLR0913  (each is one input of the judgement)
    base: Path,
    copy: Path,
    folder: str,
    change: Change,
    *,
    text: str,
    modules: tuple[list[str], list[str]],
    lint: Linter,
    build: Builder,
) -> Ending:
    """Make one change in a copy of the base, read it, build it with the cases, and remove it.

    A change that moves the cell's own first day also moves `covers_from` in the copy's
    cell.toml.
    """
    toml = base / folder / CELL_FILE
    try:
        written = changed(text, change)
        stated = covered(toml.read_text(encoding="utf-8"), change) if change.moves_cell else None
    except OSError:
        return Ending(change, NOT_MADE, f"{CELL_FILE} cannot be read")
    except MutantError as error:
        return Ending(change, NOT_MADE, str(error))
    shutil.copytree(base, copy, symlinks=True)
    try:
        (copy / folder / ENCODING).write_text(written, encoding="utf-8")
        if stated is not None:
            (copy / folder / CELL_FILE).write_text(stated, encoding="utf-8")
        try:
            report = lint(copy)
        except MutantError as error:
            return Ending(change, NOT_MADE, str(error))
        if not took(report, folder, change, written):
            return Ending(change, NOT_MADE, "the lint does not read the change at its place")
        encoding, cases = modules
        if build(copy, encoding).status != 0:
            return Ending(change, INVALID, "the encoding does not build with it")
        return Ending(change, CAUGHT if build(copy, cases).status != 0 else SURVIVED)
    finally:
        shutil.rmtree(copy, ignore_errors=True)


def read_base(base: Path, folder: str, lint: Linter) -> tuple[Cell, str]:
    """Return the cell as the lint reads it in the base copy, and its Encoding.lean.

    Raises:
        MutantError: the lint cannot read the cell, or rejects one of its files.
    """
    try:
        report = lint(base)
    except MutantError as error:
        raise MutantError(f"the lint could not read the cell: {error}") from error
    cell = report.cell(folder)
    if cell is None:
        raise MutantError("the lint's report has no cell in this folder")
    rejected = [p for p in report.problems if p.place.file.startswith(f"{folder}/")]
    if rejected:
        raise MutantError(f"the lint rejects the cell's files: {rejected[0].shown()}")
    return cell, (base / folder / ENCODING).read_text(encoding="utf-8")


def mutate(source: Path, folder: str, work: Path, *, lint: Linter, build: Builder) -> Result:
    """Change copies of a cell's encoding, made in `work`, and run its cases against each.

    `source` holds the package as the pull request leaves it, and is only read. `work`
    is an empty folder of the job's own.

    Raises:
        MutantError: `work` is not an empty folder.
    """
    if work.exists() and any(work.iterdir()):
        raise MutantError(f"{work} is not empty")
    base = work / "base"
    copy_sources(source, base)
    try:
        cell, text = read_base(base, folder, lint)
    except MutantError as error:
        return Result(folder, unjudged=str(error))
    try:
        changes, places = plan(cell, text)
    except MutantError as error:
        return Result(
            folder, unjudged=f"the lint's report does not fit the cell's {ENCODING}: {error}"
        )
    skipped = unnegated(cell)
    if not changes:
        return Result(folder, places, unnegated=skipped)
    modules = (
        [module(f"{folder}/{ENCODING}")],
        [module(path) for path in case_files(base, folder)],
    )
    for names in modules:
        built = build(base, names)
        if built.status != 0:
            said = f": {built.said}" if built.said else ""
            return Result(
                folder,
                places,
                unjudged=f"the cell and its cases do not all build as they are{said}",
            )
    endings = tuple(
        judge(
            base,
            work / str(number),
            folder,
            change,
            text=text,
            modules=modules,
            lint=lint,
            build=build,
        )
        for number, change in enumerate(changes, start=1)
    )
    return Result(folder, places, endings, unnegated=skipped)


def tail(text: str) -> str:
    """Return the last lines of what a program wrote, on one line each."""
    return " | ".join(text.strip().splitlines()[-LAST_LINES:])


def local_lint(root: Path) -> Linter:
    """Return a linter that runs the checkout's own lint, from `root`, over a copy."""

    def lint(folder: Path) -> Report:
        try:
            return lint_folder(root, folder)
        except LintReportError as error:
            raise MutantError(str(error)) from error

    return lint


def local_build(folder: Path, modules: Sequence[str]) -> Built:
    """Build modules in a copy with the lake on the PATH."""
    try:
        done = subprocess.run(
            [*BUILD, *modules], cwd=folder, capture_output=True, text=True, check=False
        )
    except OSError as error:
        return Built(1, f"lake could not start: {error}")
    return Built(done.returncode, tail(done.stdout + done.stderr))
