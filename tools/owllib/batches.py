"""The batches job: record each batch of findings checked that merged in the audits' repository.

An account claims about 20 findings of an audit at a time and answers for them in one file of
lefttocodify/open-world-audits, `reviews/<jurisdiction>/<claim>.json` (finding-batch/1). A
maintainer merges it there once some of its answers were read again. The publish stage's
`ledger` job then runs this one (tools/ci/jobs.py batches), after it recorded main's merges:

- a batch merged there, and not in the ledger yet, becomes a `finding-check` entry of its
  jurisdiction's file, with how many findings it confirmed, withdrew and left unsure;
- the entry of a batch whose file main there no longer holds is withdrawn, and stays, with
  the commit that took the file out. A batch taken out before it was recorded records nothing.

Nothing of that repository is run. Its history is read with git's plumbing, and each file as
data, at the commit that merged it: a regular file of at most `LARGEST` bytes, that keeps the
contract as tools/schemas/copies/ holds it, at the path it names, and alone in its pull
request. The account it credits must be the one that opened the pull request, by the numeric
id that GitHub gives; the login recorded is GitHub's too. A batch that breaks a rule is
reported, and tried again by every run, and the others are recorded.

How many batches an account may claim a day is the claim job's to hold there, not this one's.
"""

from __future__ import annotations

import json
import re
from collections import Counter
from collections.abc import Iterable, Mapping, Sequence
from dataclasses import dataclass, field
from datetime import UTC, datetime
from pathlib import Path
from typing import Any

from owllib import ids, jsonschema, ledger
from owllib.credit import Placed
from owllib.gitdata import REGULAR, Repository
from owllib.ledger import Answers, LedgerError, Record, Work

AUDITS = "lefttocodify/open-world-audits"
SCHEMA = Path(__file__).resolve().parents[1] / "schemas" / "copies" / "finding-batch.schema.json"
FOLDER = "reviews"
PATH_RE = re.compile(rf"{FOLDER}/(?P<jurisdiction>{ids.JURISDICTION})/(?P<claim>[1-9][0-9]*)\.json")
LARGEST = 200_000
"""The most bytes a batch may hold: 25 findings, each with its longest quote and note, fit."""
REASON = "other"
"""Why an entry is withdrawn: the audits' history does not say more."""


class BatchError(Exception):
    """A batch that cannot be credited."""


@dataclass(frozen=True)
class Stay:
    """A batch's file on the audits' main: the merge that brought it, and what took it out."""

    path: str
    merge: Placed
    removed: tuple[str, str] | None
    """The commit that took the file out and its day, or None while main holds it."""


@dataclass
class Result:
    """What a run did: the files it changed, with a message each, and what it refused."""

    changed: list[tuple[str, Record, str]] = field(default_factory=list)
    refused: list[str] = field(default_factory=list)


def stays(repository: Repository, head: str, merges: Sequence[Placed]) -> list[Stay]:
    """Return each time a pull request brought a batch's file to main, in main's order.

    `merges` are the pull requests merged into main's history up to `head`, in order. A file
    that one pull request both adds and takes out was never on main.
    """
    listed = repository.git("rev-list", "--first-parent", "--reverse", head).decode("ascii")
    where = {commit: index for index, commit in enumerate(listed.split())}
    log = repository.git(
        *("log", "--first-parent", "--reverse", "--no-renames", "--diff-filter=AD"),
        *("--name-status", "--format=commit %H %ct", head, "--", FOLDER),
    ).decode("utf-8", "replace")
    owners: dict[int, Placed] = {}
    waiting = iter(merges)
    merge = next(waiting, None)
    for index in where.values():
        while merge is not None and where[merge.pull.commit] < index:
            merge = next(waiting, None)
        if merge is not None:
            owners[index] = merge
    found: list[Stay] = []
    open_stays: dict[str, int] = {}
    commit = day = ""
    for line in log.splitlines():
        if line.startswith("commit "):
            _, commit, stamp = line.split(" ")
            day = datetime.fromtimestamp(int(stamp), UTC).date().isoformat()
            continue
        status, _, path = line.partition("\t")
        owner = owners.get(where.get(commit, -1))
        if PATH_RE.fullmatch(path) is None:
            continue
        if status == "A" and owner is not None:
            open_stays[path] = len(found)
            found.append(Stay(path, owner, None))
        elif status == "D" and path in open_stays:
            at = open_stays.pop(path)
            found[at] = Stay(path, found[at].merge, (commit, day))
    return [
        stay
        for stay in found
        if stay.removed is None or where[stay.removed[0]] > where[stay.merge.pull.commit]
    ]


def _once(pairs: list[tuple[str, Any]]) -> dict[str, Any]:
    if len({key for key, _ in pairs}) != len(pairs):
        raise BatchError("one object gives a key twice")
    return dict(pairs)


def parse(raw: bytes) -> dict[str, Any]:
    """Read a batch's file as data, and hold it to its contract.

    Raises:
        BatchError: it is too large, is not JSON, or breaks the contract.
    """
    if len(raw) > LARGEST:
        raise BatchError(f"the file is larger than {LARGEST} bytes")
    try:
        data = json.loads(raw.decode("utf-8"), object_pairs_hook=_once)
    except (ValueError, RecursionError) as error:
        raise BatchError(f"the file is not JSON: {error}") from error
    found = jsonschema.Validator(jsonschema.load(SCHEMA)).errors(data)
    if found:
        raise BatchError(f"the file breaks finding-batch/1: {'; '.join(found[:3])}")
    read: dict[str, Any] = data
    answered = [finding["id"] for finding in read["findings"]]
    if len(set(answered)) != len(answered):
        raise BatchError("the file answers for one finding twice")
    return read


def work_of(repository: Repository, stay: Stay) -> tuple[str, Work]:
    """Return the jurisdiction and the entry of work that a merged batch brings.

    Raises:
        BatchError: the batch, or the pull request that brought it, breaks a rule.
        GitError: git could not read it.
    """
    pull = stay.merge.pull
    changes = repository.changes(stay.merge.base, pull.commit)
    if [(change.status, change.path) for change in changes] != [("A", stay.path)]:
        raise BatchError("its pull request changes more than the batch's file")
    raw = repository.tree(pull.commit).read(stay.path)
    if raw is None or changes[0].new_mode != REGULAR:
        raise BatchError("it is not a regular file")
    data = parse(raw)
    if stay.path != f"{FOLDER}/{data['jurisdiction']}/{data['claim']}.json":
        raise BatchError("its path does not name its jurisdiction and its claim")
    if data["account"]["account_id"] != pull.account.account_id:
        raise BatchError(
            f"it credits account {data['account']['account_id']}, and account "
            f"{pull.account.account_id} opened its pull request"
        )
    counts = Counter(finding["answer"] for finding in data["findings"])
    answers = Answers(data["claim"], counts["confirmed"], counts["withdrawn"], counts["unsure"])
    return data["jurisdiction"], Work(
        ledger.FINDING_CHECK,
        pull.account,
        pull.commit,
        pull.merged_at,
        agent=data["agent"],
        model=data["model"],
        batch=answers,
    )


def checks(files: Mapping[str, Record]) -> Iterable[Record]:
    """Return every finding-check entry of the ledger's files."""
    return [
        entry
        for path, record in files.items()
        if path.startswith(f"{ledger.JURISDICTIONS}/")
        for entry in record["work"]
        if entry["kind"] == ledger.FINDING_CHECK
    ]


def record(files: Mapping[str, Record], repository: Repository, found: Sequence[Stay]) -> Result:
    """Return what the ledger's files gain from the batches: entries, and withdrawals.

    Raises:
        GitError: git could not read the audits' history.
    """
    current = dict(files)
    result = Result()
    for stay in found:
        merged, number = stay.merge.pull.commit, stay.merge.pull.number
        known = {entry["commit"]: entry for entry in checks(current)}
        entry = known.get(merged)
        if stay.removed is not None and (entry is None or entry["withdrawn"] is not None):
            continue
        if stay.removed is None and entry is not None:
            continue
        name = f"{AUDITS}#{number}, {stay.path}"
        try:
            if stay.removed is not None:
                place = stay.path.removeprefix(f"{FOLDER}/").rpartition("/")[0]
                path = ledger.jurisdiction_path(place)
                commit, day = stay.removed
                on = max(day, stay.merge.pull.merged_at[:10])
                after = ledger.work_withdrawn(current[path], merged, commit, on, REASON)
                message = f"ledger: withdraw {name}, taken out by {commit[:12]}"
            else:
                place, work = work_of(repository, stay)
                claim = work.batch.claim if work.batch else 0
                if any(e["batch"]["claim"] == claim and not e["withdrawn"] for e in known.values()):
                    raise BatchError(f"the batch of claim {claim} is in the ledger already")
                path = ledger.jurisdiction_path(place)
                after = ledger.worked(current.get(path), place, work)
                message = f"ledger: {name}, findings of {place} checked"
        except (BatchError, LedgerError) as error:
            result.refused.append(f"{name}: {error}")
            continue
        current[path] = after
        result.changed.append((path, after, message))
    return result


def summary(result: Result) -> str:
    """Return what a run did, in Markdown, for the run's summary."""
    lines = [
        f"- Batches of findings recorded or withdrawn: {len(result.changed)}",
        *(f"  - {message.removeprefix('ledger: ')}" for _, _, message in result.changed),
        f"- Batches refused, for a person to look at: {len(result.refused)}",
        *(f"  - {line}" for line in result.refused),
    ]
    return "\n".join(lines) + "\n"
