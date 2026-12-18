"""The cases check: each cell has enough cases, and they exercise every determined branch.

A case is a theorem in a cell's Cases.lean, such as "on 1 June 2026 the standard
worker gets 12.50 an hour". That each case holds is the build's job: the lint lets a
case be proved only by `and_intros <;> rfl`, `decide` or `decide +kernel`, the kernel
checks the proof, and the axiom audit finds that it rests on nothing else. What the
build cannot say is whether the cases are enough, and this check says it from the
lint's report:

- a cell has at least MINIMUM cases of its author's;
- every branch or exception that gives a determined answer is exercised by a case,
  its author's or a reviewer's. A case exercises a branch when it evaluates the cell
  on a date of the branch's version, and names the branch, as
  `(cell.fire date facts).1 = "apprentice"` does, or pins an amount the branch gives,
  or is of a version with that branch alone.

Both halves read the lint's report, in the trusted verdict, and not the compiled cell.
The count needs nothing more: the lint lists every theorem of a Cases.lean and holds
each to `and_intros <;> rfl`, `decide` or `decide +kernel`, and the build proves each.
Which branch a case exercises could be read more exactly from the compiled cell, by
reducing the cell at the case's date and facts to see which branch fires. But the
compiled cell is the contributor's data, made in the job that builds contributed code,
whose result the verdict takes as one word and whose outputs it does not read; the
report is written by main's lint before anything is built, from a folder the build
never sees. The cost is that a case counts for a branch it names, or whose amount it
pins, whatever its statement says of it. A person reading the cases sees whether each
tests what its doc comment says, and the mutation check, once built, confirms that
they pin the encoding.

A maintenance pull request records nothing in the ledger, so a merged cell whose
Cases.lean it changes, as a change of proof form does, keeps its revision and its
level. The check therefore reads each merged cell's Cases.lean that a maintenance pull
request changes, on main and in the change, with the review check's reader of cases
(`review.written_cases`), in each of the three forms. Where every case has the same
name and statement, in the same order, and every byte outside the proofs is the same,
from the first byte of the file to the last, its note says so: "N cases, proofs alone
changed". Otherwise it flags what else changed, for a person, and never fails: a
maintenance pull request can change a statement for a good reason, such as a name in
Core that changes. A proof is read from `by` to the end of its tactic, so the tactic
may move to the line below `by`.
"""

from __future__ import annotations

from collections.abc import Sequence
from dataclasses import dataclass

from owllib import ids, lintreport
from owllib.checks import cells
from owllib.checks.base import Context, Outcome, counted, outcome
from owllib.checks.review import CASES, MAINTENANCE, Written, text_at, written_cases
from owllib.checks.scope import cell_of

NAME = "cases"
MINIMUM = 5
"""The fewest cases a cell's author writes, for a cell's first reading: enough for the
standard question, each exception and each boundary."""
AUTHOR = "author"
DETERMINED = "determined"
READ = (
    "a person reads it, since a maintenance pull request leaves the cell's revision and level as "
    "they are"
)
"""Why a maintenance pull request that changes more than the proofs of a merged cell's cases is
flagged."""


def value(amount: lintreport.Amount) -> tuple[object, ...]:
    """Return what an amount is, leaving out where it is written."""
    return (amount.form, *sorted(amount.fields.items()))


def exercises(
    case: lintreport.Case,
    version: lintreport.Version,
    branch: lintreport.Branch,
    amounts: set[tuple[object, ...]],
    cell: lintreport.Cell,
) -> bool:
    """Say whether a case exercises a branch of a version, which gives these amounts."""
    if not case.evaluates or not any(version.in_force.holds(date) for date in case.dates):
        return False
    pinned = {value(cell.amounts[index]) for index in case.amounts}
    return len(version.branches) == 1 or branch.name in case.strings or bool(pinned & amounts)


def cell_problems(cell: lintreport.Cell) -> list[str]:
    """Count a cell's cases, and find each determined branch that no case exercises."""
    problems: list[str] = []
    authored = sum(case.origin == AUTHOR for case in cell.cases)
    if authored < MINIMUM:
        problems.append(
            f"{cell.folder}/Cases.lean: the cell has {counted(authored, 'case', 'cases')} of its "
            f"author's; a cell has at least {MINIMUM}, for the standard question, each "
            "exception and each boundary"
        )
    given: dict[int, set[tuple[object, ...]]] = {}
    for answer in cell.outcomes:
        if answer.case == DETERMINED and answer.branch is not None:
            given.setdefault(answer.branch, set()).update(
                value(cell.amounts[index]) for index in answer.amounts
            )
    for version in cell.versions:
        for index in version.branches:
            if index not in given:
                continue
            branch = cell.branches[index]
            if any(exercises(case, version, branch, given[index], cell) for case in cell.cases):
                continue
            since = version.in_force.start or "the start of the cell"
            problems.append(
                f"{branch.at.shown()}: no case exercises `{branch.name}`, which gives a "
                f"determined answer in the version from {since}: evaluate the cell on a date "
                f'of that version and name the branch, as `(cell.fire date facts).1 = "'
                f'{branch.name}"`, or pin an amount it gives'
            )
    return problems


@dataclass(frozen=True)
class Proofless:
    """A Cases.lean without its proofs: its cases, and the text around their proofs."""

    cases: tuple[Written, ...]
    pieces: tuple[tuple[int, str], ...]
    """The text before the first proof, between each two, and after the last, each with
    where it starts in the file."""


def without_proofs(text: str) -> Proofless:
    """Read a Cases.lean as its cases and the text around their proofs."""
    written = written_cases(text)
    pieces: list[tuple[int, str]] = []
    at = 0
    for case in written:
        pieces.append((at, text[at : case.proof_start]))
        at = case.proof_end
    pieces.append((at, text[at:]))
    return Proofless(tuple(written), tuple(pieces))


def named(names: Sequence[str]) -> str:
    """Name one case or several."""
    return f"the case {names[0]}" if len(names) == 1 else f"the cases {', '.join(names)}"


def line_of(text: str, offset: int) -> int:
    """Return the line of a text that an offset is on, counted from 1."""
    return text.count("\n", 0, offset) + 1


def what_else(old: str, new: str) -> tuple[int | None, str] | None:
    """Say what a change to a Cases.lean changes besides its proofs; None if nothing.

    With it comes the line of the new file that shows it, where one line does.
    """
    was, now = without_proofs(old), without_proofs(new)
    before = [case.name for case in was.cases]
    after = [case.name for case in now.cases]
    if before != after:
        gone = [name for name in before if name not in after]
        added = [name for name in after if name not in before]
        parts = [f"removes {named(gone)}"] if gone else []
        parts += [f"adds {named(added)}"] if added else []
        return None, " and ".join(parts) or "puts the cases in another order"
    for case, kept in zip(was.cases, now.cases, strict=True):
        if case.statement != kept.statement:
            return line_of(new, kept.start), f"changes the statement of {kept.name}"
    for (_, piece), (start, kept_piece) in zip(was.pieces, now.pieces, strict=True):
        if piece != kept_piece:
            differs = next(
                (at for at, (a, b) in enumerate(zip(piece, kept_piece, strict=False)) if a != b),
                min(len(piece), len(kept_piece)),
            )
            return line_of(new, start + differs), "changes the text outside the proofs"
    return None


def proofs_alone(context: Context) -> tuple[list[str], list[str]]:
    """Read each merged cell's Cases.lean that a maintenance pull request changes.

    Return a note for each whose proofs alone change, and a flag for each that changes more.
    """
    notes: list[str] = []
    flags: list[str] = []
    for change in context.changes:
        place = cell_of(change.path)
        if place is None or place[1] != CASES:
            continue
        if not context.base_tree.exists(f"{place[0]}/{ids.CELL_FILE}"):
            continue
        if not context.head_tree.exists(change.path):
            flags.append(f"{change.path}: this maintenance pull request removes it: {READ}")
            continue
        new = text_at(context.head_tree, change.path)
        found = what_else(text_at(context.base_tree, change.path), new)
        if found is None:
            count = len(without_proofs(new).cases)
            notes.append(f"{change.path}: {counted(count, 'case', 'cases')}, proofs alone changed")
            continue
        line, what = found
        at = change.path if line is None else f"{change.path}:{line}"
        flags.append(f"{at}: this maintenance pull request {what}: {READ}")
    return notes, flags


def check(context: Context) -> Outcome:
    """Check the cases of the cells a change touches, or of all of them."""
    found, problems = cells.read(context)
    for cell in found:
        problems.extend(cell_problems(cell))
    total = sum(len(cell.cases) for cell in found)
    notes = [
        f"{counted(total, 'case', 'cases')} in {counted(len(found), 'cell', 'cells')} read "
        "for the branches they exercise"
    ]
    flags: list[str] = []
    if context.kind == MAINTENANCE:
        more, flags = proofs_alone(context)
        notes += more
    return outcome(NAME, problems, notes, flags)
