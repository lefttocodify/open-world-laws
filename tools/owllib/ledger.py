"""The ledger: what the trusted stage records about each merged cell (contract ledger/1).

The ledger lives on its own branch, `ledger`, with one file for each merged cell at
cells/<jurisdiction id>/<topic id>.json. Only the trusted stage of CI writes it,
after a merge, with main's code; no pull request can edit it, so a cell's level,
its revisions and its credit never come from anything a contributor wrote. The
export reads it to build the site's files.

Each merge gives a new file from the old one:

- a new cell, a refresh, an amendment or a migration makes a new revision, which
  starts at L1, one reading;
- a review keeps the revision and raises its level: to L2 when the reviewer did not
  write the revision, and to L3 when that reviewer is a named expert;
- a check against a newer mirror commit moves only the freshness fields.

Nothing creates the branch yet. Until it exists, the writer has nowhere to write
and says so.
"""

from __future__ import annotations

import json
import subprocess
import tempfile
from collections.abc import Mapping, Sequence
from dataclasses import dataclass
from pathlib import Path
from typing import Any

from owllib import ids, jsonschema
from owllib.gitdata import clean_environment

TOOLS = Path(__file__).resolve().parents[1]
SCHEMA = TOOLS / "schemas" / "ledger.schema.json"
NAME = "ledger/1"
BRANCH = "ledger"
FOLDER = "cells"

L1, L2, L3 = "L1", "L2", "L3"
LEVELS = (L1, L2, L3)
NEW = "new"
CHANGES = (NEW, "refresh", "amendment", "migration")
REVIEWER = "reviewer"
EXPERT = "expert"
SECOND_MODEL = "second-model"
"""The credit of a dual-model reading: a second model's blind cases, run from the author's
account. It gives no level; the export marks the cell `dual-model` from it."""
# The roles whose holder wrote a revision, and so cannot cross-read it.
WRITERS = frozenset({"author", "refresher", "fixer"})
ROLES = frozenset(
    {*WRITERS, REVIEWER, EXPERT, "importer", "transcriber", SECOND_MODEL},
)
FILE_MODE = "100644"
# Who the ledger's commits are by: the trusted stage, never a person.
COMMITTER = {
    "GIT_AUTHOR_NAME": "github-actions[bot]",
    "GIT_AUTHOR_EMAIL": "41898282+github-actions[bot]@users.noreply.github.com",
    "GIT_COMMITTER_NAME": "github-actions[bot]",
    "GIT_COMMITTER_EMAIL": "41898282+github-actions[bot]@users.noreply.github.com",
}

Record = dict[str, Any]


class LedgerError(ValueError):
    """A ledger file, or a change to one, that breaks the ledger's rules."""


@dataclass(frozen=True)
class Account:
    """A GitHub account: its permanent numeric id, and its login for display."""

    account_id: int
    login: str | None


@dataclass(frozen=True)
class Credit:
    """One entry of credit that a merge brings: who did what, with which tools."""

    role: str
    account: Account
    agent: str | None = None
    model: str | None = None


@dataclass(frozen=True)
class Merge:
    """One merged pull request, as the trusted stage read it after the merge.

    `change` is what made a new revision: new, refresh, amendment or migration. It is
    None for a review, which adds credit and a level to the newest revision.
    """

    cell: str
    change: str | None
    commit: str
    merged_at: str
    texts_commit: str
    credits: tuple[Credit, ...]
    correction: str | None = None
    review_due: str | None = None


def path_for(cell: str) -> str:
    """Return the path of a cell's file on the ledger branch.

    Raises:
        LedgerError: it is not a cell id.
    """
    try:
        jurisdiction, topic = ids.split_cell(cell)
    except ids.IdError as error:
        raise LedgerError(str(error)) from error
    return f"{FOLDER}/{jurisdiction}/{topic}.json"


def validator() -> jsonschema.Validator:
    """Return the validator of contract ledger/1."""
    return jsonschema.Validator(jsonschema.load(SCHEMA))


def problems(record: Mapping[str, Any]) -> list[str]:
    """Say how a ledger file breaks its contract or the rules between its fields."""
    found = validator().errors(record)
    if found:
        return found
    revisions = record["revisions"]
    numbers = [entry["revision"] for entry in revisions]
    if numbers != list(range(1, len(numbers) + 1)):
        found.append(f"revisions are not numbered 1 to {len(numbers)} in order: {numbers}")
    newest = revisions[-1]
    if record["revision"] != newest["revision"]:
        found.append(f"revision is {record['revision']}, but the newest is {newest['revision']}")
    if record["level"] != newest["level"]:
        found.append(f"level is {record['level']}, but the newest revision's is {newest['level']}")
    if revisions[0]["change"] != NEW or any(entry["change"] == NEW for entry in revisions[1:]):
        found.append("only the first revision is new")
    times = [entry["merged_at"] for entry in revisions]
    if times != sorted(times):
        found.append("revisions are not in the order they were merged")
    late = [
        entry["revision"] for entry in record["contributors"] if entry["revision"] > len(numbers)
    ]
    if late:
        found.append(f"credit for a revision that does not exist: {late}")
    return found


def checked_record(record: Record) -> Record:
    """Return a ledger file once it is known to keep every rule.

    Raises:
        LedgerError: it breaks one.
    """
    found = problems(record)
    if found:
        raise LedgerError("; ".join(found))
    return record


def read(text: str) -> Record:
    """Read a ledger file.

    Raises:
        LedgerError: it is not JSON, or breaks a rule.
    """
    try:
        record = json.loads(text)
    except json.JSONDecodeError as error:
        raise LedgerError(f"not JSON: {error}") from error
    if not isinstance(record, dict):
        raise LedgerError("a ledger file holds one object")
    return checked_record(record)


def dumps(record: Mapping[str, Any]) -> str:
    """Write a ledger file the way the branch keeps it: two-space JSON, one final newline."""
    return json.dumps(record, indent=2, ensure_ascii=False) + "\n"


def contributor(credit: Credit, revision: int, merged_at: str) -> Record:
    """Return one entry of credit, for a revision, dated by its merge.

    Raises:
        LedgerError: the role is not one the ledger knows.
    """
    if credit.role not in ROLES:
        raise LedgerError(f"'{credit.role}' is not a role")
    return {
        "role": credit.role,
        "account": {"account_id": credit.account.account_id, "login": credit.account.login},
        "revision": revision,
        "agent": credit.agent,
        "model": credit.model,
        "date": merged_at[:10],
    }


def writers(record: Mapping[str, Any], revision: int) -> set[int]:
    """Return the accounts that wrote a revision."""
    return {
        entry["account"]["account_id"]
        for entry in record["contributors"]
        if entry["revision"] == revision and entry["role"] in WRITERS
    }


def reviewed_level(record: Mapping[str, Any], reviews: Sequence[Credit]) -> str:
    """Return the level the newest revision reaches with a review's credit.

    A cross-read counts only when its account did not write the revision. A level
    never goes down.
    """
    level = str(record["level"])
    wrote = writers(record, record["revision"])
    for credit in reviews:
        if credit.account.account_id in wrote:
            continue
        reached = {REVIEWER: L2, EXPERT: L3}.get(credit.role, L1)
        level = max(level, reached, key=LEVELS.index)
    return level


def history(
    previous: Mapping[str, Any] | None, merge: Merge
) -> tuple[Record | None, list[Record], list[Record], str | None]:
    """Return what a merge builds on: the file before it, its revisions, its credit and due date.

    Raises:
        LedgerError: the merge does not fit the cell's history.
    """
    if previous is None:
        if merge.change != NEW:
            raise LedgerError(f"{merge.cell} is not in the ledger, so only a new cell can start it")
        return None, [], [], merge.review_due
    current = checked_record(dict(previous))
    if current["cell"] != merge.cell:
        raise LedgerError(f"the file is about {current['cell']}, not {merge.cell}")
    if merge.change == NEW:
        raise LedgerError(f"{merge.cell} is already in the ledger, so it cannot be new")
    if merge.merged_at < current["last_checked"]:
        raise LedgerError("a merge cannot come before the last check")
    due = merge.review_due if merge.change else current["review_due"]
    revisions = [dict(entry) for entry in current["revisions"]]
    return current, revisions, list(current["contributors"]), due


def revised(revisions: list[Record], merge: Merge) -> str:
    """Add the revision a merge makes to `revisions`, and return its level.

    Raises:
        LedgerError: the change is not one the ledger knows, or a review comes with it.
    """
    if merge.change not in CHANGES:
        raise LedgerError(f"'{merge.change}' is not a change the ledger knows")
    if any(credit.role in {REVIEWER, EXPERT} for credit in merge.credits):
        raise LedgerError("a review and a new revision come in separate merges")
    revisions.append(
        {
            "revision": len(revisions) + 1,
            "commit": merge.commit,
            "merged_at": merge.merged_at,
            "change": merge.change,
            "level": L1,
            "correction": merge.correction,
        }
    )
    return L1


def reviewed(current: Record | None, revisions: list[Record], merge: Merge) -> str:
    """Raise the newest of `revisions` to the level a review reaches, and return it.

    Raises:
        LedgerError: there is nothing to review, or the review credits someone else.
    """
    if current is None:
        raise LedgerError(f"{merge.cell} is not in the ledger, so there is nothing to review")
    if any(credit.role not in {REVIEWER, EXPERT, SECOND_MODEL} for credit in merge.credits):
        raise LedgerError("a review credits reviewers, experts and second models only")
    level = reviewed_level(current, merge.credits)
    revisions[-1]["level"] = level
    return level


def record(previous: Mapping[str, Any] | None, merge: Merge) -> Record:
    """Return a cell's ledger file after a merge, from the file before it, if any.

    Raises:
        LedgerError: the merge does not fit the cell's history, such as a review of a
            cell the ledger does not hold, or the result breaks a rule.
    """
    if not merge.credits:
        raise LedgerError("a merge brings credit to someone")
    current, revisions, contributors, review_due = history(previous, merge)
    level = revised(revisions, merge) if merge.change else reviewed(current, revisions, merge)
    number = len(revisions)
    contributors += [contributor(credit, number, merge.merged_at) for credit in merge.credits]
    return checked_record(
        {
            "schema": NAME,
            "cell": merge.cell,
            "level": level,
            "revision": number,
            "texts_commit": merge.texts_commit,
            "last_checked": merge.merged_at,
            "review_due": review_due,
            "revisions": revisions,
            "contributors": contributors,
        }
    )


def checked(previous: Mapping[str, Any], texts_commit: str, at: str) -> Record:
    """Return a cell's ledger file after the trusted stage checked it again.

    Only the freshness fields move: the mirror commit and the time of the check.

    Raises:
        LedgerError: the check is older than the last one, or the result breaks a rule.
    """
    current = checked_record(dict(previous))
    if at < current["last_checked"]:
        raise LedgerError("a check cannot come before the last one")
    return checked_record({**current, "texts_commit": texts_commit, "last_checked": at})


def _git(root: Path, *arguments: str, index: Path | None = None, stdin: bytes = b"") -> str:
    """Run git in the repository, with its own index file when one is given.

    Raises:
        LedgerError: git failed.
    """
    environment = {**clean_environment(), "GIT_TERMINAL_PROMPT": "0", **COMMITTER}
    if index is not None:
        environment["GIT_INDEX_FILE"] = str(index)
    result = subprocess.run(
        ["git", "-C", str(root), *arguments],
        input=stdin,
        capture_output=True,
        check=False,
        env=environment,
    )
    if result.returncode != 0:
        message = result.stderr.decode("utf-8", "replace").strip()
        raise LedgerError(f"git {arguments[0]} failed: {message}")
    return result.stdout.decode("utf-8").strip()


def tip(root: Path, branch: str = BRANCH) -> str | None:
    """Return the commit a local branch points at, or None when there is no such branch."""
    try:
        return _git(root, "rev-parse", "--verify", "--quiet", f"refs/heads/{branch}^{{commit}}")
    except LedgerError:
        return None


def commit(
    root: Path, files: Mapping[str, Mapping[str, Any]], message: str, branch: str = BRANCH
) -> str | None:
    """Commit ledger files on top of the branch, and move the branch to the new commit.

    It writes git objects only: the work tree and the checkout's own index stay as
    they are. The branch moves only if no one moved it meanwhile. It returns the new
    commit, or None when the branch does not exist, since nothing creates it yet.

    Raises:
        LedgerError: a file breaks a rule, is not at its cell's path, or git failed.
    """
    parent = tip(root, branch)
    if parent is None:
        return None
    for path, content in files.items():
        if path != path_for(str(content.get("cell", ""))):
            raise LedgerError(f"{path} is not the path of the cell it holds")
        checked_record(dict(content))
    with tempfile.TemporaryDirectory(prefix="ledger-") as temporary:
        index = Path(temporary) / "index"
        _git(root, "read-tree", parent, index=index)
        for path, content in sorted(files.items()):
            blob = _git(root, "hash-object", "-w", "--stdin", stdin=dumps(content).encode())
            entry = f"{FILE_MODE},{blob},{path}"
            _git(root, "update-index", "--add", "--cacheinfo", entry, index=index)
        tree = _git(root, "write-tree", index=index)
    created = _git(root, "commit-tree", tree, "-p", parent, "-m", message)
    _git(root, "update-ref", f"refs/heads/{branch}", created, parent)
    return created
