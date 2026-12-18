"""The classes check: each class that a cell's notes list names the branch that answers it.

Hard rule 15 of AGENTS.md asks a cell for an exception for every class of person or case
to which the law gives a different answer to the topic's question, in every version it
covers, and asks its NOTES.md for a section "Classes" that lists each class with the
branch that answers it. Which classes the texts give is for a person to read. This check
holds what a tool can, for each cell whose own files a change adds or modifies (the
files of its reviews are not its own), and with --all for every cell:

- NOTES.md has the section "## Classes", and the section has a list;
- each item of the list that has no item under it is a class line. It names, in
  backticks, the branch that answers its class: an exception, or the general branch
  where the answer itself has a part for the class. Or it says, in the template's
  words, "the text gives this class no different answer"; for a version as a whole, "no
  provision read gives a class a different answer"; or "the topic's module names no
  class". An item with items under it is a heading, such as "The classes the topic
  names:", and the section's paragraphs are free;
- a line holds for the period it opens with, or else the period that the nearest
  heading above it opens with: "From 1 July 2022", "Until 30 June 2026", "Before 1
  January 2001", "From 1 July 1990 to 31 December 2014", "In each version". With none, it
  holds for every version. A branch may be followed by a period of its own, as in
  "`apprentice` from 1 July 2026". A name in backticks after "on", as in "`spouse`, on
  `married`", is a local fact, not a branch;
- an exception that a line names is an exception of every version that its period meets,
  and a general branch is the general branch of one of them; each version that a line
  holds for has a branch the line names, or the line says the words;
- every exception of every version is named by a line that holds for that version;
- nothing in NOTES.md says that something is "not encoded", that the cell "does not
  encode" it, that it is "not asked" about, or that the cell "asks no fact" on it.

On a maintenance pull request the check leaves out a merged cell whose only own file that
changes is Cases.lean, as where its proofs alone change: it reads NOTES.md against the
branches of Encoding.lean, and neither changes.

What the check cannot catch: a class that no line lists; a line that says the text gives
a class no different answer when it does; and a branch named for a class it does not
answer. A person reads those, as the second reader does with searches of their own.

The versions and branches come from the lint's report, never from Lean read here.
"""

from __future__ import annotations

import datetime
import re
from collections.abc import Iterator, Sequence
from dataclasses import dataclass, field

from owllib import ids, lintreport
from owllib.checks.base import Context, Outcome, counted, outcome
from owllib.checks.review import CASES, MAINTENANCE
from owllib.checks.scope import REVIEWS, cell_of

NAME = "classes"
NOTES = "NOTES.md"
HEADING = "## Classes"
WORDS = (
    "the text gives this class no different answer",
    "no provision read gives a class a different answer",
    "the topic's module names no class",
)
"""What a line says, in the template's words, where no branch of the cell answers its class
differently from the rest."""
REFUSED = re.compile(
    r"\b(?:not|never)\s+(?:be\s+|been\s+)?encod(?:e|ed|es|ing)\b"
    r"|n't\s+(?:be\s+|been\s+)?encod(?:e|ed|es|ing)\b"
    r"|\bunencoded\b"
    r"|\bnot\s+asked\b"
    r"|\basks?\s+no\s+facts?\b",
    re.IGNORECASE,
)
"""Words that leave a class out of a cell: hard rule 15 gives every class a branch."""
MONTHS = (
    "january",
    "february",
    "march",
    "april",
    "may",
    "june",
    "july",
    "august",
    "september",
    "october",
    "november",
    "december",
)
DAY = rf"\d{{4}}-\d{{2}}-\d{{2}}|\d{{1,2}} (?:{'|'.join(MONTHS)})(?: \d{{4}})?|\d{{4}}"
PERIOD = re.compile(
    rf"(?:from|since) (?P<first>{DAY})(?:,? (?:to|until|through) (?P<last>{DAY}))?"
    rf"|(?:until|up to|to|through) (?P<end>{DAY})"
    rf"|before (?P<before>{DAY})"
    r"|in (?P<year>\d{4})\b"
    r"|(?P<every>in (?:every|each|both|all) versions?)",
    re.IGNORECASE,
)
ITEM = re.compile(r"^( *)(?:[-*+]|\d{1,9}[.)])(?: +(.*))?$")
HEADINGS = re.compile(r"^#{1,2} ")
TOKEN = re.compile(r"`([^`]+)`")
FACT_BEFORE = re.compile(r"\bon(?: the(?: local)? facts?)?\s*$", re.IGNORECASE)
FACT_JOIN = re.compile(r"^\s*(?:,|,? or|,? and)\s*$", re.IGNORECASE)
FACT_AFTER = re.compile(r"^,? on\b", re.IGNORECASE)
TRAILING = re.compile(
    r"(?:(?:,|,? and|,? or|,? on(?: the(?: local)? facts?)?)\s*`[^`]+`)*[\s,]*", re.IGNORECASE
)
SHOWN = 80
EXCEPTION = "exception"


@dataclass(frozen=True)
class Span:
    """A period that a line holds for: None where it has no first or no last day."""

    start: str | None = None
    stop: str | None = None

    def meets(self, period: lintreport.Period) -> bool:
        """Say whether the span and a version's period share a day."""
        return (self.start is None or period.stop is None or self.start <= period.stop) and (
            self.stop is None or period.start is None or period.start <= self.stop
        )

    def shown(self) -> str:
        """Write the span for a message."""
        if self.start is None and self.stop is None:
            return "every version"
        if self.stop is None:
            return f"the days from {self.start}"
        if self.start is None:
            return f"the days until {self.stop}"
        return f"the days from {self.start} to {self.stop}"


EVERY = Span()


@dataclass
class Item:
    """An item of the section's list, with the items under it."""

    indent: int
    line: int
    text: str
    parent: Item | None = None
    children: list[Item] = field(default_factory=list)


def day(text: str, year: str | None = None, *, last: bool = False) -> str | None:
    """Read a day written "1 July 2022", "2022-07-01" or "2022", as YYYY-MM-DD.

    A year alone is its first day, or its last where `last` is set. A day with no year
    takes `year`, as the first day of "from 1 July to 31 December 2014" does.
    """
    if re.fullmatch(r"\d{4}-\d{2}-\d{2}", text):
        return text
    if re.fullmatch(r"\d{4}", text):
        return f"{text}-12-31" if last else f"{text}-01-01"
    number, month, *rest = text.split(" ")
    written = rest[0] if rest else year
    if written is None:
        return None
    try:
        return datetime.date(int(written), MONTHS.index(month.lower()) + 1, int(number)).isoformat()
    except ValueError:
        return None


def span(match: re.Match[str]) -> Span:
    """Return the span a period's words give."""
    if match.group("every"):
        return EVERY
    if match.group("year"):
        year = match.group("year")
        return Span(f"{year}-01-01", f"{year}-12-31")
    if match.group("before"):
        first = day(match.group("before"))
        if first is None:
            return EVERY
        return Span(None, (datetime.date.fromisoformat(first) - datetime.timedelta(1)).isoformat())
    if match.group("end"):
        return Span(None, day(match.group("end"), last=True))
    last = match.group("last")
    year = last[-4:] if last and last[-4:].isdigit() else None
    return Span(day(match.group("first"), year), day(last, last=True) if last else None)


def period(text: str) -> Span | None:
    """Read the period a text opens with, if it opens with one.

    "In each version" holds for every version, or for the period that follows it, as in
    "in each version from 19 August 1982".
    """
    match = PERIOD.match(text)
    if match is None:
        return None
    if match.group("every"):
        return period(text[match.end() :].lstrip()) or EVERY
    return span(match)


def section(notes: str) -> list[tuple[int, str]] | None:
    """Return the lines of the section "Classes", each with its number, or None."""
    lines = notes.split("\n")
    starts = [index for index, line in enumerate(lines) if line.rstrip() == HEADING]
    if not starts:
        return None
    found: list[tuple[int, str]] = []
    for index in range(starts[0] + 1, len(lines)):
        if HEADINGS.match(lines[index]):
            break
        found.append((index + 1, lines[index].expandtabs(4)))
    return found


def items(lines: Sequence[tuple[int, str]]) -> list[Item]:
    """Read the section's list into items, each with the items under it.

    A line that is not an item continues the item before it, unless a blank line comes
    between them and it is not indented: then it is a paragraph, and the list ends.
    """
    roots: list[Item] = []
    stack: list[Item] = []
    current: Item | None = None
    blank = False
    for number, line in lines:
        match = ITEM.match(line)
        if match:
            item = Item(len(match.group(1)), number, (match.group(2) or "").strip())
            while stack and stack[-1].indent >= item.indent:
                stack.pop()
            if stack:
                item.parent = stack[-1]
                stack[-1].children.append(item)
            else:
                roots.append(item)
            stack.append(item)
            current, blank = item, False
        elif not line.strip():
            blank = True
        elif current is not None and (not blank or line.startswith(" ")):
            current.text = f"{current.text} {line.strip()}"
            blank = False
        else:
            stack, current, blank = [], None, False
    return roots


def leaves(roots: Sequence[Item]) -> Iterator[Item]:
    """Yield the class lines: each item with no item under it, in order."""
    for item in roots:
        if item.children:
            yield from leaves(item.children)
        else:
            yield item


def holds_for(item: Item) -> Span:
    """Return the period a line holds for: its own, or its nearest heading's, or every version."""
    current: Item | None = item
    while current is not None:
        found = period(current.text)
        if found is not None:
            return found
        current = current.parent
    return EVERY


def mentions(text: str, names: set[str]) -> list[tuple[str, Span | None]]:
    """Return each branch a line names, with the period that follows it, if any.

    A name after "on", and each one joined to it by "," "or" or "and", is a local fact,
    unless it is followed by "on" itself, as `listed-country` in "`ibero-american` on
    `iberoamerican`, `listed-country` on `listed`" is.
    """
    found: list[tuple[str, Span | None]] = []
    fact = False
    end = 0
    for match in TOKEN.finditer(text):
        before, after = text[end : match.start()], text[match.end() :]
        fact = bool(FACT_BEFORE.search(before)) or (
            fact and bool(FACT_JOIN.match(before)) and not FACT_AFTER.match(after)
        )
        if not fact and match.group(1) in names:
            trailing = TRAILING.match(after)
            rest = after[trailing.end() :] if trailing else after
            found.append((match.group(1), period(rest)))
        end = match.end()
    return found


def says_the_words(text: str) -> bool:
    """Say whether a line says, in the template's words, that its class has no other answer."""
    plain = " ".join(text.lower().replace("\N{RIGHT SINGLE QUOTATION MARK}", "'").split())
    return any(words in plain for words in WORDS)


def since(version: lintreport.Version) -> str:
    """Name a version by its first day, for a message."""
    return f"the version from {version.in_force.start or 'the start of the cell'}"


def excerpt(text: str) -> str:
    """Shorten a line for a message."""
    return text if len(text) <= SHOWN else f"{text[: SHOWN - 1]}…"


def branch_problems(
    where: str, name: str, within: Span, cell: lintreport.Cell, named: dict[int, set[str]]
) -> tuple[list[str], set[int], set[int]]:
    """Check one branch that a line names, for the period it holds for.

    Return the problems, the versions it answers the class in, and the versions it was
    wrongly named for. An exception it names is added to `named`, for its version.
    """
    versions = [index for index, item in enumerate(cell.versions) if within.meets(item.in_force)]
    if not versions:
        problem = f"{where}: `{name}` holds for {within.shown()}, when the cell has no version"
        return [problem], set(), set()
    generals = {
        index
        for index in versions
        if (general := cell.versions[index].general) is not None
        and cell.branches[general].name == name
    }
    if not any(branch.name == name and branch.kind == EXCEPTION for branch in cell.branches):
        if generals:
            return [], generals, set()
        problem = (
            f"{where}: `{name}` is the general branch of no version that it holds for, "
            f"{within.shown()}"
        )
        return [problem], set(), set(versions)
    problems: list[str] = []
    covered: set[int] = set()
    wrong: set[int] = set()
    for index in versions:
        version = cell.versions[index]
        if name in {cell.branches[exception].name for exception in version.exceptions}:
            covered.add(index)
            named.setdefault(index, set()).add(name)
        elif index in generals:
            covered.add(index)
        else:
            wrong.add(index)
            problems.append(f"{where}: `{name}` is no exception of {since(version)}")
    return problems, covered, wrong


def line_problems(
    path: str, item: Item, cell: lintreport.Cell, named: dict[int, set[str]]
) -> list[str]:
    """Check one class line against the cell's versions and branches."""
    where = f"{path}:{item.line}"
    within = holds_for(item)
    versions = {
        index for index, version in enumerate(cell.versions) if within.meets(version.in_force)
    }
    if not versions:
        return [f"{where}: the line holds for {within.shown()}, when the cell has no version"]
    words = says_the_words(item.text)
    found = mentions(item.text, {branch.name for branch in cell.branches})
    if not found and not words:
        return [
            f"{where}: the line names no branch of the cell in backticks, and does not say "
            f'"{WORDS[0]}": {excerpt(item.text)}'
        ]
    problems: list[str] = []
    covered: set[int] = set()
    wrong: set[int] = set()
    for name, own in found:
        more, answered, misnamed = branch_problems(where, name, own or within, cell, named)
        problems += more
        covered |= answered
        wrong |= misnamed
    if not words:
        problems += [
            f"{where}: the line holds for {since(cell.versions[index])}, and names no branch "
            f'of it, nor says "{WORDS[0]}" there'
            for index in sorted(versions - covered - wrong)
        ]
    return problems


def unnamed(cell: lintreport.Cell, named: dict[int, set[str]]) -> list[str]:
    """Return a problem for each exception of a version that no line names."""
    problems: list[str] = []
    for index, version in enumerate(cell.versions):
        for exception in version.exceptions:
            branch = cell.branches[exception]
            if branch.name not in named.get(index, set()):
                problems.append(
                    f"{branch.at.shown()}: `{branch.name}`, an exception of {since(version)}, "
                    f'is named by no line of "Classes" in {NOTES} that holds for it'
                )
    return problems


def refused(path: str, notes: str) -> list[str]:
    """Return a problem for each place where the notes leave a class out in words."""
    problems: list[str] = []
    for number, line in enumerate(notes.split("\n"), 1):
        problems += [
            f'{path}:{number}: "{match.group(0)}": no class is left out of a cell. Give it '
            "a branch, with its blocker where the cell cannot state its answer, and say what "
            "the answer holds"
            for match in REFUSED.finditer(line)
        ]
    return problems


def cell_problems(folder: str, notes: str, cell: lintreport.Cell) -> tuple[list[str], int]:
    """Check one cell's notes against the versions and branches the lint read.

    Return the problems, and how many class lines the notes have.
    """
    path = f"{folder}/{NOTES}"
    problems = refused(path, notes)
    lines = section(notes)
    if lines is None:
        missing = (
            f'{path}: there is no section "{HEADING}": list each class of person or case to '
            "which a provision gives a different answer, with the branch that answers it "
            "(docs/cells.md, under NOTES.md)"
        )
        return [missing, *problems], 0
    found = list(leaves(items(lines)))
    if not found:
        empty = (
            f'{path}: "Classes" has no list: one line for each class, with the branch that '
            f'answers it, or one line that says "{WORDS[1]}"'
        )
        return [empty, *problems], 0
    named: dict[int, set[str]] = {}
    for item in found:
        problems += line_problems(path, item, cell, named)
    return problems + unnamed(cell, named), len(found)


def folders(context: Context) -> list[str]:
    """Return the cell folders whose own files the change touches, or every one with --all.

    On a maintenance pull request, a merged cell's Cases.lean does not count as one of them.
    """
    tree = context.head_tree
    paths = tree.entries if context.everything else [change.path for change in context.changes]
    found = {
        place[0]
        for path in paths
        if (place := cell_of(path)) is not None
        and place[1].split("/")[0] != REVIEWS
        and not (
            context.kind == MAINTENANCE
            and place[1] == CASES
            and context.base_tree.exists(f"{place[0]}/{ids.CELL_FILE}")
        )
    }
    return sorted(folder for folder in found if tree.has_folder(folder))


def check(context: Context) -> Outcome:
    """Check the notes of each cell whose own files a change touches, or of every cell."""
    wanted = folders(context)
    report = context.lint() if wanted else None
    problems: list[str] = []
    lines = 0
    for folder in wanted:
        cell = report.cell(folder) if report is not None else None
        if cell is None:
            problems.append(f"{folder}: the lint's report says nothing about this cell")
            continue
        raw = context.head_tree.read(f"{folder}/{NOTES}")
        if raw is None:
            problems.append(f"{folder}: the cell has no {NOTES}")
            continue
        more, count = cell_problems(folder, raw.decode("utf-8", errors="replace"), cell)
        problems += more
        lines += count
    read = (
        f"{counted(lines, 'class line', 'class lines')} in "
        f"{counted(len(wanted), 'cell', 'cells')} read against the branches of each version"
    )
    return outcome(NAME, problems, [read])
