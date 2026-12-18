"""The cells and interaction records a change touches, and what the lint read in each.

The checks that need what a cell says, such as its quotes, its figures, its header
and its cases, take it from the lint's report (owllib.lintreport), so that one
program alone reads Lean syntax. They check each cell folder whose files the change
adds, modifies or deletes, as long as the folder still holds a file, and each
Interactions.lean the change adds or modifies; with --all, every one in the tree.
A check that reads the mirror asks for every one when the change moves the pin, and
then for every one the report describes too: the lint read the change on top of its
base as that is now, with the cells merged since the change left it, and the new pin
will be theirs.
"""

from __future__ import annotations

from collections.abc import Iterator

from owllib import ids, lintreport
from owllib.checks.base import Context
from owllib.checks.scope import cell_of

INTERACTIONS = "Interactions.lean"
NO_RULE = frozenset({"no-rule", "searched"})
"""The answers that are evidence that there is no rule: Core's noRule, and a kind on
a checklist found absent by searching."""


def folders(context: Context, *, every: bool = False) -> list[str]:
    """Return the folders of the cells to check, sorted: every one with --all or `every`."""
    tree = context.head_tree
    whole = context.everything or every
    paths = tree.entries if whole else [change.path for change in context.changes]
    found = {place[0] for path in paths if (place := cell_of(path)) is not None}
    return sorted(folder for folder in found if tree.has_folder(folder))


def read(context: Context, *, every: bool = False) -> tuple[list[lintreport.Cell], list[str]]:
    """Return what the lint read in each cell to check, and a problem for each it left out.

    With `every`, each cell of the tree is checked, as with --all, and each one that
    the report alone describes.

    Raises:
        lintreport.LintReportError: there is no valid report, and none could be made.
    """
    wanted = folders(context, every=every)
    if not wanted and not every:
        return [], []
    report = context.lint()
    if every:
        wanted = sorted({*wanted, *(cell.folder for cell in report.cells)})
    found: list[lintreport.Cell] = []
    problems: list[str] = []
    for folder in wanted:
        cell = report.cell(folder)
        if cell is None:
            problems.append(f"{folder}: the lint's report says nothing about this cell")
        else:
            found.append(cell)
    return found, problems


def is_interactions(path: str) -> bool:
    """Say whether a path is a jurisdiction's Interactions.lean."""
    return path.startswith(f"{ids.WORLD}/") and path.endswith(f"/{INTERACTIONS}")


def interactions(
    context: Context, *, every: bool = False
) -> tuple[list[lintreport.InteractionsFile], list[str]]:
    """Return what the lint read in each Interactions.lean to check, and what it left out.

    With `every`, each one of the tree is checked, as with --all, and each one that the
    report alone describes.

    Raises:
        lintreport.LintReportError: there is no valid report, and none could be made.
    """
    tree = context.head_tree
    whole = context.everything or every
    paths = tree.entries if whole else [change.path for change in context.changes]
    wanted = sorted({path for path in paths if is_interactions(path) and tree.exists(path)})
    if not wanted and not every:
        return [], []
    report = {item.file: item for item in context.lint().interactions}
    if every:
        wanted = sorted({*wanted, *report})
    found = [report[path] for path in wanted if path in report]
    problems = [
        f"{path}: the lint's report says nothing about this file"
        for path in wanted
        if path not in report
    ]
    return found, problems


def version_citations(cell: lintreport.Cell) -> Iterator[tuple[lintreport.Version, set[int]]]:
    """Yield each version of the cell's rule with the citations it rests on, by index.

    A version rests on the basis of each of its branches and exceptions, of every
    answer they give, and of its precedence entries. Evidence that there is no rule is
    left out, since it may cite a statement made at any time: the basis of a branch
    that rests on searches, of a "no rule" answer, of an answer that reports searches,
    and of a kind on a checklist found absent by searching.
    """
    for version in cell.versions:
        branches = set(version.branches)
        used: set[int] = set()
        for index in branches:
            branch = cell.branches[index]
            if not branch.searched:
                used.update(branch.basis)
        for answer in cell.outcomes:
            if answer.branch in branches and answer.case not in NO_RULE and not answer.searched:
                used.update(answer.basis)
        for index in version.precedence:
            used.update(cell.precedence[index].basis)
        yield version, used
