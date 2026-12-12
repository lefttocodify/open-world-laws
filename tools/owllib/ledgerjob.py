"""The commands that write the ledger for what a person decided, and the firsts after an export.

Each command reads the checkout's local `ledger` branch, changes the files it needs with
owllib.ledger, and commits them on that branch with ledger.commit, which leaves the work
tree and the index as they are. A workflow that runs one fetches the branch before and
pushes it after, as the trusted stage, so no person writes the branch by hand. When the
repository has no ledger branch yet, a command writes nothing and says so, which is not a
failure.

- withdraw: once a maintainer reverted a merge, withdraw every entry it made, in every
  file of the ledger;
- dispute: record a dispute that a steward or maintainer checked, open;
- decide: record an open dispute's outcome, upheld or rejected;
- work: record a piece of work for a jurisdiction, such as the importer of a publisher's
  texts, merged in the text mirror, which the ledger cannot see on its own;
- firsts: record the firsts a board shows that no file records yet.

tools/ci/jobs.py runs them, with the arguments a maintainer gives the workflow.
"""

from __future__ import annotations

import json
from collections.abc import Mapping
from dataclasses import dataclass
from pathlib import Path
from typing import Any

from owllib import exported, jsonschema, ledger
from owllib.ledger import Dispute, LedgerError, Record, Work

NO_BRANCH = "The repository has no ledger branch yet, so nothing was written."


@dataclass(frozen=True)
class Written:
    """What a command did: the commit it made on the ledger branch, if any, and why."""

    commit: str | None
    message: str


def _files(root: Path) -> dict[str, Record] | None:
    return ledger.read_branch(root)


def _commit(root: Path, changed: Mapping[str, Record], message: str) -> Written:
    created = ledger.commit(root, changed, message)
    return Written(created, message if created is not None else NO_BRANCH)


def withdraw(root: Path, merged: str, reverted: str, on: str, reason: str) -> Written:
    """Withdraw every entry that a reverted merge made, in every file of the ledger.

    Raises:
        LedgerError: no entry that stands was made by the merge, or a file breaks a rule.
    """
    files = _files(root)
    if files is None:
        return Written(None, NO_BRANCH)
    changed: dict[str, Record] = {}
    for path, record in files.items():
        if path.startswith(f"{ledger.FOLDER}/"):
            entries = [*record["revisions"], *record["contributors"]]
            if any(e["commit"] == merged and e["withdrawn"] is None for e in entries):
                changed[path] = ledger.withdrawn(record, merged, reverted, on, reason)
        elif any(e["commit"] == merged and e["withdrawn"] is None for e in record["work"]):
            changed[path] = ledger.work_withdrawn(record, merged, reverted, on, reason)
    if not changed:
        raise LedgerError(f"no entry of the ledger that stands was made by {merged}")
    return _commit(
        root, changed, f"ledger: withdraw what {merged[:12]} made, reverted by {reverted[:12]}"
    )


def _cell_file(files: Mapping[str, Record], cell: str) -> tuple[str, Record]:
    path = ledger.path_for(cell)
    if path not in files:
        raise LedgerError(f"{cell} is not in the ledger")
    return path, files[path]


def dispute(root: Path, cell: str, checked: Dispute) -> Written:
    """Record a dispute of a cell that a steward or maintainer checked, open.

    Raises:
        LedgerError: the cell is not in the ledger, or the dispute does not fit its file.
    """
    files = _files(root)
    if files is None:
        return Written(None, NO_BRANCH)
    path, record = _cell_file(files, cell)
    return _commit(
        root,
        {path: ledger.disputed(record, checked)},
        f"ledger: {cell}: dispute #{checked.issue}, checked on {checked.checked}",
    )


def decide(root: Path, cell: str, issue: int, outcome: str, on: str) -> Written:
    """Record the outcome of an open dispute of a cell.

    Raises:
        LedgerError: the cell is not in the ledger, or has no open dispute with that issue.
    """
    files = _files(root)
    if files is None:
        return Written(None, NO_BRANCH)
    path, record = _cell_file(files, cell)
    return _commit(
        root,
        {path: ledger.decided(record, issue, outcome, on)},
        f"ledger: {cell}: dispute #{issue} {outcome} on {on}",
    )


def work(root: Path, jurisdiction: str, done: Work) -> Written:
    """Record a piece of work merged for a jurisdiction outside its cells.

    Raises:
        LedgerError: it does not fit the jurisdiction's file, as the same entry twice.
    """
    files = _files(root)
    if files is None:
        return Written(None, NO_BRANCH)
    path = ledger.jurisdiction_path(jurisdiction)
    what = done.kind if done.publisher is None else f"{done.kind} of {done.publisher}"
    return _commit(
        root,
        {path: ledger.worked(files.get(path), jurisdiction, done)},
        f"ledger: {jurisdiction}: {what}, merged in {done.commit[:12]}",
    )


def read_board(path: Path) -> dict[str, Any]:
    """Read a board/1 file, as the export wrote it.

    Raises:
        LedgerError: it cannot be read, or breaks its contract.
    """
    try:
        raw = path.read_bytes()
    except OSError as error:
        raise LedgerError(f"{path} cannot be read: {error}") from error
    validators = {
        "board": jsonschema.Validator(jsonschema.load(exported.SCHEMAS / "board.schema.json"))
    }
    found = exported.file_problems(exported.BOARD_PATH, raw, validators)
    if found:
        raise LedgerError(f"{path} is not a board the export wrote: {'; '.join(found)}")
    board: dict[str, Any] = json.loads(raw.decode("utf-8"))
    return board


NO_FIRST = "The board shows no first that the ledger does not record."


def found_firsts(
    files: Mapping[str, Record], board: Mapping[str, Any]
) -> tuple[dict[str, Record], str] | None:
    """Return the files that record the firsts a board shows and the ledger does not, and why.

    `files` is every file of the ledger, by path. It returns None when there is no such first.

    Raises:
        LedgerError: a file breaks a rule.
    """
    records = {
        record["cell"]: record
        for path, record in files.items()
        if path.startswith(f"{ledger.FOLDER}/")
    }
    found = ledger.new_firsts(board, records)
    if not found:
        return None
    changed: dict[str, Record] = {}
    for first in found:
        path = ledger.path_for(first.cell)
        changed[path] = ledger.reached(changed.get(path, records[first.cell]), first)
    named = ", ".join(f"{first.first} {first.cell}" for first in found)
    return changed, f"ledger: firsts: {named}"


def firsts(root: Path, board: Mapping[str, Any]) -> Written:
    """Record the firsts a board shows that no file of the ledger records yet.

    Raises:
        LedgerError: a file breaks a rule.
    """
    files = _files(root)
    if files is None:
        return Written(None, NO_BRANCH)
    found = found_firsts(files, board)
    if found is None:
        return Written(None, NO_FIRST)
    return _commit(root, *found)
