"""The cases check: each cell has enough cases, and they exercise every determined branch.

A case is a theorem in a cell's Cases.lean, such as "on 1 June 2026 the standard
worker gets 12.50 an hour". That each case holds is the build's job: the lint lets a
case be proved only by `decide` or `decide +kernel`, the kernel checks the proof, and
the axiom audit finds that it rests on nothing else. What the build cannot say is
whether the cases are enough, and this check says it from the lint's report:

- a cell has at least MINIMUM cases of its author's;
- every branch or exception that gives a determined answer is exercised by a case,
  its author's or a reviewer's. A case exercises a branch when it evaluates the cell
  on a date of the branch's version, and names the branch, as
  `(cell.fire date facts).1 = "apprentice"` does, or pins an amount the branch gives,
  or is of a version with that branch alone.

Both halves read the lint's report, in the trusted verdict, and not the compiled
cell. The count needs nothing more: the lint lists every theorem of a Cases.lean and
holds each to `decide` or `decide +kernel`, and the build proves each. Which branch a
case exercises could be read more exactly from the compiled cell, by reducing the cell
at the case's date and facts to see which branch fires. But the compiled cell is the
contributor's data, made in the job that builds contributed code, whose result the
verdict takes as one word and whose outputs it does not read; the report is written
by main's lint before anything is built, from a folder the build never sees. The
cost is that a case counts for a branch it names, or whose amount it pins, whatever
its statement says of it. A person reading the cases sees whether each tests what its
doc comment says, and the mutation check, once built, confirms that they pin the
encoding.
"""

from __future__ import annotations

from owllib import lintreport
from owllib.checks import cells
from owllib.checks.base import Context, Outcome, counted, outcome

NAME = "cases"
MINIMUM = 5
"""The fewest cases a cell's author writes, for a cell's first reading: enough for the
standard question, each exception and each boundary."""
AUTHOR = "author"
DETERMINED = "determined"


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
    return outcome(NAME, problems, notes)
