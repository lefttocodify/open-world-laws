"""The review check: each review of a merged cell is a whole record of its reading.

A review is one folder under a merged cell's reviews/, named after the number of
the issue that assigned it. It holds review.toml, the record of the reading under
the contract review/1; Cases.lean, the blind cases that hold; and NOTES.md. The scope
check keeps a review pull request to one new folder of a merged cell, the lint holds
its cases to the rules of a cell's cases, and the build proves each of them. This
check reads the record, the lint's report and the history of main, and says:

- the folder holds its three files, and review.toml follows review/1;
- the record names the cell whose folder holds it, and its assignment is the folder's
  name;
- the cell is on main, and the commit read is one of main's: the base or an ancestor;
- each provision the reader lists is a snapshot in the pinned mirror, listed once,
  and not a marker, which holds no wording; for one the mirror lacks, the failure
  says what the record of its norm's cut lists as left out of it, and for a marker,
  what the record lists on the marker's day, which the marker stands for;
- the reader's provisions are compared with those the cell's Encoding.lean cites on
  main, by jurisdiction, provision and version, so two languages of one version are
  one provision: `unmatched` holds exactly those that one side alone has, each once,
  with the side that has it and a reason;
- the cases in Cases.lean, with the mismatches that left it and the cases superseded,
  are at least MINIMUM;
- each mismatch names its case once, relies on a provision the reader lists, and has
  a reason; a case that ended `fixed` is a theorem of Cases.lean, where it holds once
  the amendment is merged, unless a later change superseded it, and one `withdrawn` or
  ended in a `blocker` is not;
- where the cell's folder outside reviews/ changed on main after the commit read, a
  mismatch that changed the cell accounts for it, and where none does, the check
  flags the review for a person, who sees whether the reading still holds. Where the
  folder did not change, a mismatch that changed the cell is a problem: its amendment
  is not on main yet.

The verdict reads from GitHub and the ledger what this check cannot: that the review
job assigned a cross-read to the account that opens the pull request, on the issue its
record names, and that the account that opens a dual-model reading wrote the cell
(owllib.verdict). Two things no check reads yet: that a cross-read's account did not
write the revision it reads, and that each pull request a mismatch names is merged and
changed the cell; for a dual-model reading, that its record names the model that read
it. A review that a change adds is flagged for a person, who confirms them, so that no
review merges without one.

A review on main is a reading of the cell as it was. Its record is not compared again
with the cell as it is now: neither its provisions with the cell's citations nor its
commit with the cell's history. Only a change that moves the pin reads it again: each
provision of every review on main must still be a snapshot in the mirror, and not a
marker, at the new pin. A new review supersedes nothing. A refresh or an
amendment that makes one of its cases false moves that case, whole, out of its
Cases.lean and into `superseded` in its review.toml, with the case's name, its statement
as it stood, the reason, and the pull request; and it changes nothing else in the
review. For a pull request of any kind but maintenance, which a person reviews anyway,
the check confirms that: NOTES.md is as it was; review.toml is as it was but for the
cases added to `superseded`; Cases.lean is as it was but for whole cases removed; and
each case removed is in `superseded` with its name and its statement as Cases.lean wrote
it. It reads the removed cases as text, in the one form the lint lets a case take, a
theorem proved by `decide`: the name after `theorem`, and the statement between the
colon after it and the `:=` before `by decide`, on one line as `owl review --score`
writes it. Such a pull request is flagged for a person, who confirms that each case it
supersedes no longer holds because the pull request changes the cell, and that
`superseded` names this pull request.
"""

from __future__ import annotations

import re
import tomllib
from collections.abc import Mapping, Sequence
from dataclasses import dataclass

from owllib import ids, jsonschema, lintreport
from owllib.checks.base import Context, Outcome, counted, outcome
from owllib.checks.scope import REVIEW_DEPTH, REVIEWS, cell_of, listing
from owllib.gitdata import Entry, GitError, Tree
from owllib.mirror import SnapshotKey, snapshot_path

NAME = "review"
CONTRACT = "tools/schemas/review.schema.json"
RECORD = "review.toml"
CASES = "Cases.lean"
NOTES = "NOTES.md"
FILES = (RECORD, CASES, NOTES)
ENCODING = "Encoding.lean"
MINIMUM = 8
"""The fewest blind cases a review holds: those that hold, in Cases.lean, with the
mismatches that left it."""
REVIEW = "review"
CROSS_READ = "cross-read"
FIXED = "fixed"
SUPERSEDED = "superseded"
MAINTENANCE = "maintenance"
"""The kind of pull request a person reviews whatever it changes, a merged review included."""
CASE_RE = re.compile(
    r"^(?:/--(?:(?!-/).)*-/[^\S\n]*\n)?"
    r"theorem[^\S\n]+(?P<name>[^\s:]+)[^\S\n]*:"
    r"(?P<statement>.*?)"
    r":=\s*by\s+decide(?:[^\S\n]+\+kernel)?[^\S\n]*(?:--[^\n]*)?$",
    re.MULTILINE | re.DOTALL,
)
"""A case as Cases.lean writes it, with its doc comment and any comment after its proof: the
only form the lint allows."""
ONLY_SUPERSEDING = (
    "a change to a merged review only moves the cases that no longer hold from its Cases.lean "
    "to superseded"
)
SUPERSEDING = (
    "this pull request changes a merged review: a person confirms that each case it moves to "
    "superseded no longer holds because the pull request changes the cell, and that superseded "
    "names this pull request"
)
CHANGED_THE_CELL = frozenset({FIXED, "blocker"})
"""The endings of a mismatch whose pull request changed the cell."""
READER = "reviewer"
AUTHOR = "author"

Record = Mapping[str, object]
Key = tuple[str, str, str]
"""A provision as the reader's list and the cell's citations are compared: its
jurisdiction, provision and version, in any language."""


@dataclass(frozen=True)
class Review:
    """A review's folder: the cell's folder and the folder's name under reviews/."""

    cell: str
    name: str

    @property
    def folder(self) -> str:
        """The review's own folder."""
        return f"{self.cell}/{REVIEWS}/{self.name}"


def reviews(context: Context, *, every: bool = False) -> list[Review]:
    """Return the reviews to check: those whose files the change touches, or all.

    Every one with --all or `every`.
    """
    tree = context.head_tree
    whole = context.everything or every
    paths = tree.entries if whole else [change.path for change in context.changes]
    found: set[Review] = set()
    for path in paths:
        place = cell_of(path)
        inner = place[1].split("/") if place is not None else []
        if place is not None and len(inner) >= REVIEW_DEPTH and inner[0] == REVIEWS:
            found.add(Review(place[0], inner[1]))
    return sorted(
        (review for review in found if tree.has_folder(review.folder)),
        key=lambda review: (review.cell, review.name),
    )


def added(context: Context) -> set[Review]:
    """Return the reviews whose record the change adds."""
    return {
        Review(place[0], inner[1])
        for change in context.changes
        if change.status == "A"
        and (place := cell_of(change.path)) is not None
        and len(inner := place[1].split("/")) == REVIEW_DEPTH
        and inner[0] == REVIEWS
        and inner[2] == RECORD
    }


def tables(record: Record, key: str) -> list[Mapping[str, object]]:
    """Return the tables of one array of a record that follows review/1; none where it has none."""
    value = record.get(key)
    return [item for item in value if isinstance(item, Mapping)] if isinstance(value, list) else []


def key_of(table: Mapping[str, object]) -> Key:
    """Return the jurisdiction, provision and version a table names."""
    return (str(table["jurisdiction"]), str(table["provision"]), str(table["version"]))


def shown(key: Key) -> str:
    """Write a provision as a citation names it: jurisdiction, provision and version."""
    return f"{key[0]} {key[1]}@{key[2]}"


def snapshot(table: Mapping[str, object]) -> SnapshotKey:
    """Return the snapshot a provision of the record names."""
    return SnapshotKey(*key_of(table), str(table["language"]))


def provision_problems(record: Record, context: Context) -> list[str]:
    """Check that each provision the reader lists is a snapshot in the mirror, listed once.

    A marker is a snapshot that holds no wording, so the reader cannot have read it.

    Raises:
        MirrorError: the pinned mirror cannot be read.
        PinError: the pin cannot be read.
    """
    problems: list[str] = []
    seen: set[SnapshotKey] = set()
    reader = context.mirror()
    for table in tables(record, "provisions"):
        key = snapshot(table)
        if key in seen:
            problems.append(f"provisions lists {snapshot_path(key)} twice")
        seen.add(key)
        entry = reader.find(key)
        if entry is None:
            problems.append(
                f"provisions lists {snapshot_path(key)}, which the pinned mirror lacks"
                + "".join(f"; {said}" for said in reader.left_out_of(key, held=False))
            )
        elif entry.marker:
            problems.append(
                f"provisions lists {snapshot_path(key)}, a marker: the pinned mirror holds no "
                f"wording of the provision {reader.days_not_held(entry)}"
                + "".join(f"; {said}" for said in reader.stands_for(entry))
            )
    return problems


def cited(cell: lintreport.Cell) -> set[Key]:
    """Return the provisions the cell's Encoding.lean cites."""
    encoding = f"{cell.folder}/{ENCODING}"
    return {
        (citation.jurisdiction, citation.provision, citation.version)
        for citation in cell.citations
        if citation.at.file == encoding
    }


def unmatched_problems(record: Record, cell: lintreport.Cell) -> list[str]:
    """Check that `unmatched` holds exactly the provisions one side alone has."""
    found = {key_of(table) for table in tables(record, "provisions")}
    cites = cited(cell)
    sides = dict.fromkeys(found - cites, READER) | dict.fromkeys(cites - found, AUTHOR)
    problems: list[str] = []
    recorded: set[Key] = set()
    for table in tables(record, "unmatched"):
        key, side = key_of(table), str(table["found_by"])
        if key in recorded:
            problems.append(f"unmatched lists {shown(key)} twice")
            continue
        recorded.add(key)
        if key not in sides:
            where = "both sides have" if key in found else "neither side has"
            problems.append(f"unmatched lists {shown(key)}, which {where}")
        elif side != sides[key]:
            problems.append(
                f"unmatched says the {side} found {shown(key)}, but only the {sides[key]} has it"
            )
        if not str(table["why"]).strip():
            problems.append(f"unmatched gives no reason for {shown(key)}")
    for key in sorted(set(sides) - recorded):
        whose = "the reader's list" if sides[key] == READER else "the cell's Encoding.lean"
        problems.append(f"only {whose} has {shown(key)}, and unmatched does not list it")
    return problems


def case_problems(record: Record, review: Review, cell: lintreport.Cell) -> list[str]:
    """Count the blind cases, and check the mismatches and the cases superseded."""
    theorems = {
        case.theorem for case in cell.cases if case.origin == REVIEW and case.review == review.name
    }
    mismatches = tables(record, "mismatches")
    superseded = tables(record, SUPERSEDED)
    listed = {snapshot(table) for table in tables(record, "provisions")}
    problems: list[str] = []
    gone: set[str] = set()
    for table in superseded:
        case = str(table["case"])
        if case in gone:
            problems.append(f"superseded names the case {case} twice")
        gone.add(case)
        if case in theorems:
            problems.append(f"the case {case} is superseded, so it leaves {CASES}")
        if not str(table["reason"]).strip():
            problems.append(f"superseded gives no reason for the case {case}")
    named: set[str] = set()
    for mismatch in mismatches:
        case, ending = str(mismatch["case"]), str(mismatch["ending"])
        if case in named:
            problems.append(f"mismatches name the case {case} twice")
        named.add(case)
        if ending == FIXED and case not in theorems and case not in gone:
            problems.append(
                f"the case {case} ended fixed, so it stays in {CASES}, where it holds once the "
                "amendment is merged"
            )
        if ending != FIXED and case in theorems:
            problems.append(f"the case {case} ended {ending}, so it leaves {CASES}")
        relied = mismatch["provision"]
        if isinstance(relied, Mapping) and snapshot(relied) not in listed:
            problems.append(
                f"the case {case} relies on {snapshot_path(snapshot(relied))}, which provisions "
                "does not list"
            )
        if not str(mismatch["reason"]).strip():
            problems.append(f"the mismatch of {case} gives no reason")
    left = sum(str(mismatch["ending"]) != FIXED for mismatch in mismatches)
    total = len(theorems) + left + len(superseded)
    if total < MINIMUM:
        parts = [f"{len(theorems)} in {CASES}", f"{left} that left it"]
        parts += [f"{len(superseded)} superseded"] if superseded else []
        problems.append(
            f"{counted(total, 'blind case', 'blind cases')}: {', '.join(parts[:-1])} and "
            f"{parts[-1]}; a review has at least {MINIMUM}"
        )
    return problems


@dataclass(frozen=True)
class Written:
    """A case as a Cases.lean writes it: its name, its statement on one line, and its span."""

    name: str
    statement: str
    start: int
    end: int


def one_line(text: str) -> str:
    """Return a text on one line: each run of white space one space, with none at either end."""
    return " ".join(text.split())


def written_cases(text: str) -> list[Written]:
    """Return each case a Cases.lean writes, in order, read as text."""
    return [
        Written(match["name"], one_line(match["statement"]), match.start(), match.end())
        for match in CASE_RE.finditer(text)
    ]


def lines_of(text: str) -> list[str]:
    """Return a text's lines without trailing white space, with no run of blank lines."""
    lines: list[str] = []
    for line in (raw.rstrip() for raw in text.split("\n")):
        if line or (lines and lines[-1]):
            lines.append(line)
    while lines and not lines[-1]:
        lines.pop()
    return lines


def moved_cases(
    review: Review, added: Sequence[Mapping[str, object]], context: Context
) -> list[str]:
    """Check that Cases.lean lost whole cases only, and that the tables added list each."""
    path = f"{review.folder}/{CASES}"
    old = (context.base_tree.read(path) or b"").decode("utf-8", "replace")
    new = (context.head_tree.read(path) or b"").decode("utf-8", "replace")
    was, now = written_cases(old), written_cases(new)
    names = {case.name for case in now}
    gone = [case for case in was if case.name not in names]
    problems = [
        f"{CASES} adds the case {name}: {ONLY_SUPERSEDING}"
        for name in sorted(names - {case.name for case in was})
    ]
    expected = old
    for case in reversed(gone):
        expected = expected[: case.start] + expected[case.end :]
    if not problems and lines_of(expected) != lines_of(new):
        problems.append(
            f"{CASES} changes more than the cases that leave it: {ONLY_SUPERSEDING}, and rewords "
            "none"
        )
    listed = {str(table["case"]): table for table in added}
    for case in gone:
        table = listed.get(case.name)
        if table is None:
            problems.append(f"the case {case.name} leaves {CASES}, and superseded does not list it")
        elif one_line(str(table["statement"])) != case.statement:
            problems.append(
                f"superseded gives the case {case.name} another statement than {CASES} wrote: "
                f"{case.statement}"
            )
    left = {case.name for case in gone}
    problems.extend(
        f"superseded lists the case {name}, which does not leave {CASES} in this change"
        for name in listed
        if name not in left
    )
    return problems


def read_record(tree: Tree, review: Review) -> Record:
    """Return a review's record in a tree, or an empty one where it cannot be read."""
    try:
        data = tomllib.loads((tree.read(f"{review.folder}/{RECORD}") or b"").decode("utf-8"))
    except (UnicodeDecodeError, tomllib.TOMLDecodeError):
        return {}
    return data


def superseded_problems(
    review: Review, record: Record, context: Context
) -> tuple[list[str], list[str]]:
    """Check that a change to a merged review only moves cases that no longer hold to superseded."""
    before = read_record(context.base_tree, review)
    problems: list[str] = []
    notes = f"{review.folder}/{NOTES}"
    if context.base_tree.read(notes) != context.head_tree.read(notes):
        problems.append(f"{NOTES} changes: {ONLY_SUPERSEDING}")
    others = sorted(
        key
        for key in set(before) | set(record)
        if key != SUPERSEDED and before.get(key) != record.get(key)
    )
    if others:
        problems.append(f"{RECORD} changes {', '.join(others)}: {ONLY_SUPERSEDING}")
    kept, now = tables(before, SUPERSEDED), tables(record, SUPERSEDED)
    if now[: len(kept)] != kept:
        problems.append(f"{RECORD} changes the cases superseded before: {ONLY_SUPERSEDING}")
    added = now[len(kept) :]
    problems.extend(moved_cases(review, added, context))
    flags = [
        f"superseded names no pull request for the case {table['case']}: write this pull "
        "request's number in it once the pull request is open"
        for table in added
        if table["pull_request"] == 0
    ]
    return problems, [*flags, SUPERSEDING]


def cell_files(entries: Mapping[str, Entry], cell: str) -> dict[str, str]:
    """Return the cell's files outside reviews/, each with its blob."""
    inside, reviews_folder = f"{cell}/", f"{cell}/{REVIEWS}/"
    return {
        path: entry.blob
        for path, entry in entries.items()
        if path.startswith(inside) and not path.startswith(reviews_folder)
    }


def history_problems(
    record: Record, review: Review, context: Context
) -> tuple[list[str], list[str]]:
    """Check the commit read against main, and what changed in the cell since; with flags."""
    commit = str(record["commit"])
    try:
        resolved = context.repository.resolve(commit)
        is_ancestor = context.repository.merge_base(resolved, context.base) == resolved
    except GitError:
        return [f"commit {commit} is not a commit of this repository"], []
    if not is_ancestor:
        return [f"commit {commit} is not on main: the cell is read at a commit of main"], []
    read = cell_files(context.repository.tree(resolved).entries, review.cell)
    now = cell_files(context.base_tree.entries, review.cell)
    changed = sorted(path for path in read.keys() | now.keys() if read.get(path) != now.get(path))
    changing = [
        mismatch
        for mismatch in tables(record, "mismatches")
        if str(mismatch["ending"]) in CHANGED_THE_CELL
    ]
    if changed and not changing:
        return [], [
            f"the cell changed on main after commit {commit[:12]}, and no mismatch of this "
            f"review changed it: a person sees whether the reading still holds "
            f"({listing(changed)})"
        ]
    if not changed and changing:
        return [
            f"the case {mismatch['case']} ended {mismatch['ending']} in pull request "
            f"#{mismatch['pull_request']}, but the cell is the same on main as at commit "
            f"{commit[:12]}: merge the amendment first"
            for mismatch in changing
        ], []
    return [], []


def unseen(record: Record) -> str:
    """Say what a person confirms for a review a change adds, which no check reads yet.

    The verdict reads the assignment from GitHub, and so does not leave it to a person.
    """
    who = (
        "that the account did not write the revision it reads"
        if record["kind"] == CROSS_READ
        else "that the record names the model that read it"
    )
    changes = sorted(
        {
            f"#{mismatch['pull_request']}"
            for mismatch in tables(record, "mismatches")
            if str(mismatch["ending"]) in CHANGED_THE_CELL
        }
    )
    merged = (
        f", and that pull request {changes[0]} was merged and changed the cell"
        if len(changes) == 1
        else f", and that pull requests {', '.join(changes)} were merged and changed the cell"
        if changes
        else ""
    )
    return f"a person confirms what no check reads yet: {who}{merged}"


def merged_problems(
    review: Review, record: Record, context: Context, cell: lintreport.Cell | None
) -> tuple[list[str], list[str]]:
    """Check a review on main: its cases, and what a change other than maintenance does to it.

    It is a reading of the cell as it was, so its provisions and its commit are not
    compared again with the cell as it is now.
    """
    problems = (
        ["the lint's report says nothing about the cell"]
        if cell is None
        else case_problems(record, review, cell)
    )
    touched = any(change.path.startswith(f"{review.folder}/") for change in context.changes)
    if not touched or context.kind == MAINTENANCE:
        return problems, []
    more, flags = superseded_problems(review, record, context)
    return problems + more, flags


def review_problems(
    review: Review, context: Context, validator: jsonschema.Validator, new: bool
) -> tuple[list[str], list[str]]:
    """Check one review; return its problems and flags."""
    tree = context.head_tree
    missing = [name for name in FILES if not tree.exists(f"{review.folder}/{name}")]
    if missing:
        return [f"holds no {', '.join(missing)}: a review holds {', '.join(FILES)}"], []
    data = tree.read(f"{review.folder}/{RECORD}")
    try:
        record: Record = tomllib.loads((data or b"").decode("utf-8"))
    except (UnicodeDecodeError, tomllib.TOMLDecodeError):
        return [f"{RECORD} is not a valid TOML file in UTF-8"], []
    errors = validator.errors(dict(record))
    if errors:
        return [f"{RECORD}: {error}" for error in errors], []
    problems: list[str] = []
    if ids.cell_folder(str(record["cell"])) != review.cell:
        problems.append(f"{RECORD} names the cell {record['cell']}, whose folder is elsewhere")
    if str(record["assignment"]) != review.name:
        problems.append(
            f"the assignment is {record['assignment']}, so the review's folder is "
            f"{review.cell}/{REVIEWS}/{record['assignment']}"
        )
    if not context.base_tree.exists(f"{review.cell}/{ids.CELL_FILE}"):
        problems.append("the cell is not on main: a review reads a merged cell")
        return problems, []
    cell = context.lint().cell(review.cell)
    if not new and context.base_tree.exists(f"{review.folder}/{RECORD}"):
        more, flags = merged_problems(review, record, context, cell)
        return problems + more, flags
    problems.extend(provision_problems(record, context))
    if cell is None:
        problems.append("the lint's report says nothing about the cell")
    else:
        problems.extend(unmatched_problems(record, cell))
        problems.extend(case_problems(record, review, cell))
    if tables(record, SUPERSEDED):
        problems.append(
            "a new review supersedes no case: superseded is written by a refresh or an "
            "amendment that makes a case of a merged review false"
        )
    more, flags = history_problems(record, review, context)
    problems.extend(more)
    if new:
        flags.append(unseen(record))
    return problems, flags


def moved_problems(context: Context, validator: jsonschema.Validator) -> tuple[int, list[str]]:
    """Read the provisions of every review on main at the new pin, for a change that moves it.

    A review that the change touches is also checked whole, by review_problems.
    Return how many records were read, and the problems.

    Raises:
        MirrorError: the pinned mirror cannot be read.
        PinError: the pin cannot be read.
    """
    count = 0
    problems: list[str] = []
    for review in reviews(context, every=True):
        path = f"{review.folder}/{RECORD}"
        data = context.head_tree.read(path)
        if data is None or not context.base_tree.exists(path):
            continue
        try:
            record: Record = tomllib.loads(data.decode("utf-8"))
        except (UnicodeDecodeError, tomllib.TOMLDecodeError):
            problems.append(f"{review.folder}: {RECORD} is not a valid TOML file in UTF-8")
            continue
        if errors := validator.errors(dict(record)):
            problems.extend(f"{review.folder}: {RECORD}: {error}" for error in errors)
            continue
        count += 1
        problems.extend(
            f"{review.folder}: {problem}" for problem in provision_problems(record, context)
        )
    return count, problems


def check(context: Context) -> Outcome:
    """Check the reviews a change touches, or all of them.

    A change that moves the pin also has the provisions of every review on main read at
    the new pin.
    """
    found = reviews(context)
    if not found and not context.moves_pin:
        return outcome(NAME, [], ["no review to check"])
    validator = jsonschema.Validator(jsonschema.load(context.root / CONTRACT))
    new = added(context)
    problems: list[str] = []
    flags: list[str] = []
    for review in found:
        more, flagged = review_problems(review, context, validator, review in new)
        problems.extend(f"{review.folder}: {problem}" for problem in more)
        flags.extend(f"{review.folder}: {flag}" for flag in flagged)
    notes: list[str] = [f"{counted(len(found), 'review', 'reviews')} checked"]
    if context.moves_pin:
        read, more = moved_problems(context, validator)
        problems.extend(problem for problem in more if problem not in problems)
        notes.append(
            f"the provisions of {counted(read, 'review', 'reviews')} on main read at the new pin"
        )
    return outcome(NAME, problems, notes, flags)
