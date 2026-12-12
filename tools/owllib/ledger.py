"""The ledger: what the trusted stage records about merged work (ledger/1, ledger-jurisdiction/1).

The ledger lives on its own branch, `ledger`. It holds one file for each merged cell at
cells/<jurisdiction id>/<topic id>.json (ledger/1), and one for each jurisdiction with
work merged outside its cells at jurisdictions/<jurisdiction id>.json
(ledger-jurisdiction/1). Only the trusted stage of CI writes it, with main's code; no
pull request can edit it, so a cell's level, its revisions and its credit never come
from anything a contributor wrote. The export reads it to build the site's files, and
the points are computed from it alone (owllib.points).

Each merge gives a new cell file from the old one:

- a new cell, a refresh, an amendment or a migration makes a new revision, which
  starts at L1, one reading. It records every snapshot the revision cites, as the
  mirror records it, and whether the revision settles some answer, as the export
  read it. Where the export read the cell at a later commit, because a later merge
  changed it before its revision was recorded, the revision names that commit;
- a review keeps the revision and raises its level: to L2 when the reviewer did not
  write the revision, and to L3 when that reviewer is a named expert. It records again
  whether the revision settles some answer, since a need another cell fills can change
  that;
- a check against a newer mirror commit moves only the freshness fields.

A merged source guide or interaction record adds an entry to its jurisdiction's file,
and so does the importer of a publisher's texts, which is merged in the text mirror and
entered by a maintainer. A person decides three more changes, each made with a
maintainer's command (owllib.ledgerjob):

- after a revert, every entry the reverted merge made is withdrawn, and each revision's
  level is worked out again from the reviews that still stand;
- a dispute that a steward or maintainer checked is recorded, and later its outcome;
- an entry of a jurisdiction's file, such as an importer.

After each export, the firsts the board shows are recorded once (`new_firsts`), so that a
later change to the board never takes one away.

The repository's owner creates the branch, with no history, and protects it so that only
the project's GitHub App can push to it (docs/opening.md). Until it exists, the writer has
nowhere to write and says so.
"""

from __future__ import annotations

import copy
import json
import subprocess
import tempfile
from collections.abc import Iterable, Mapping, Sequence
from dataclasses import dataclass
from pathlib import Path
from typing import Any

from owllib import ids, jsonschema
from owllib.gitdata import clean_environment

TOOLS = Path(__file__).resolve().parents[1]
SCHEMA = TOOLS / "schemas" / "ledger.schema.json"
JURISDICTION_SCHEMA = TOOLS / "schemas" / "ledger-jurisdiction.schema.json"
NAME = "ledger/1"
JURISDICTION_NAME = "ledger-jurisdiction/1"
BRANCH = "ledger"
FOLDER = "cells"
JURISDICTIONS = "jurisdictions"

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
REVIEWS = frozenset({REVIEWER, EXPERT, SECOND_MODEL})
REASONS = ("invented-source", "hidden-gap", "other")
OPEN, UPHELD, REJECTED = "open", "upheld", "rejected"
FIRST_DONE, COMPLETES_COUNTRY, COMPLETES_TOPIC = (
    "first-done",
    "completes-country",
    "completes-topic",
)
FIRSTS = (FIRST_DONE, COMPLETES_COUNTRY, COMPLETES_TOPIC)
SOURCE_GUIDE, INTERACTION_RECORD, IMPORTER = "source-guide", "interaction-record", "importer"
WORK_KINDS = (SOURCE_GUIDE, INTERACTION_RECORD, IMPORTER)
# The board's kind of a country's id.
COUNTRY = "iso-3166-1"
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

    def record(self) -> Record:
        """Return the account as the ledger writes it."""
        return {"account_id": self.account_id, "login": self.login}


@dataclass(frozen=True)
class Credit:
    """One entry of credit that a merge brings: who did what, with which tools."""

    role: str
    account: Account
    agent: str | None = None
    model: str | None = None


@dataclass(frozen=True)
class Cited:
    """One snapshot a revision cites, as the trusted stage read it in the text mirror.

    `requested_by` is the account whose login the snapshot's front matter gives, with
    the numeric id the trusted stage looked up, or None for the project's own imports.
    `fetched_at` is None for a text a person imported by hand.
    """

    jurisdiction: str
    provision: str
    version: str
    language: str
    publisher: str
    tier: str
    fetched_at: str | None = None
    requested_by: Account | None = None

    def key(self) -> tuple[str, str, str, str]:
        """Return what names the snapshot: jurisdiction, provision, version and language."""
        return (self.jurisdiction, self.provision, self.version, self.language)

    def record(self) -> Record:
        """Return the snapshot as a revision's `sources` lists it."""
        return {
            "jurisdiction": self.jurisdiction,
            "provision": self.provision,
            "version": self.version,
            "language": self.language,
            "publisher": self.publisher,
            "tier": self.tier,
            "fetched_at": self.fetched_at,
            "requested_by": None if self.requested_by is None else self.requested_by.record(),
        }


@dataclass(frozen=True)
class Merge:
    """One merged pull request of a cell, as the trusted stage read it after the merge.

    `change` is what made a new revision: new, refresh, amendment or migration. It is
    None for a review, which adds credit and a level to the newest revision. `settles`
    is what the export, run after the merge, says of the cell: whether some branch of
    its rule settles an answer. `sources` is every snapshot a new revision cites; a
    review brings none, since the revision keeps its own. `sources_commit` is the later
    commit of main whose files the sources were read at, when a later merge had changed
    the cell's Lean files, or those of a cell it needs, before the revision was recorded;
    None when they are the revision's own.
    """

    cell: str
    change: str | None
    commit: str
    merged_at: str
    texts_commit: str
    credits: tuple[Credit, ...]
    settles: bool
    sources: tuple[Cited, ...] = ()
    correction: str | None = None
    review_due: str | None = None
    sources_commit: str | None = None


@dataclass(frozen=True)
class Work:
    """One merged piece of work for a jurisdiction, outside its cells.

    `kind` is source-guide, interaction-record or importer. An importer names the
    publisher it imports from, as the jurisdiction's list of approved publishers gives
    it, and its commit is the text mirror's.
    """

    kind: str
    account: Account
    commit: str
    merged_at: str
    publisher: str | None = None
    agent: str | None = None
    model: str | None = None


@dataclass(frozen=True)
class Dispute:
    """A dispute that a steward or maintainer checked: specific, and citing text."""

    issue: int
    account: Account
    revision: int
    checked: str


@dataclass(frozen=True)
class First:
    """A first that a cell reached, as the board showed it."""

    cell: str
    first: str
    revision: int
    date: str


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


def jurisdiction_path(jurisdiction: str) -> str:
    """Return the path of a jurisdiction's file on the ledger branch.

    Raises:
        LedgerError: it is not a jurisdiction id.
    """
    if not ids.is_jurisdiction(jurisdiction):
        raise LedgerError(f"'{jurisdiction}' is not a jurisdiction id")
    return f"{JURISDICTIONS}/{jurisdiction}.json"


def validator() -> jsonschema.Validator:
    """Return the validator of contract ledger/1."""
    return jsonschema.Validator(jsonschema.load(SCHEMA))


def jurisdiction_validator() -> jsonschema.Validator:
    """Return the validator of contract ledger-jurisdiction/1."""
    return jsonschema.Validator(jsonschema.load(JURISDICTION_SCHEMA))


def writers(record: Mapping[str, Any], revision: int) -> set[int]:
    """Return the accounts that wrote a revision."""
    return {
        entry["account"]["account_id"]
        for entry in record["contributors"]
        if entry["revision"] == revision and entry["role"] in WRITERS
    }


def level_of(record: Mapping[str, Any], revision: int) -> str:
    """Return the level a revision reached: from the reviews of it that still stand.

    A cross-read counts only when its account did not write the revision; an expert's
    review reaches L3. Since a level never goes down, this is the level that each
    review in turn raised it to, unless one was withdrawn.
    """
    wrote = writers(record, revision)
    level = L1
    for entry in record["contributors"]:
        if entry["revision"] != revision or entry["withdrawn"] is not None:
            continue
        if entry["account"]["account_id"] in wrote:
            continue
        reached = {REVIEWER: L2, EXPERT: L3}.get(entry["role"], L1)
        level = max(level, reached, key=LEVELS.index)
    return level


def current(record: Mapping[str, Any]) -> Mapping[str, Any]:
    """Return the revision the cell stands at: its newest that was not withdrawn.

    When every revision was withdrawn, it is the newest, though no cell is left on main.
    """
    revisions: list[Mapping[str, Any]] = record["revisions"]
    standing = [entry for entry in revisions if entry["withdrawn"] is None]
    return standing[-1] if standing else revisions[-1]


def _source_problems(revisions: Sequence[Mapping[str, Any]]) -> list[str]:
    found: list[str] = []
    for entry in revisions:
        keys = [
            (cited["jurisdiction"], cited["provision"], cited["version"], cited["language"])
            for cited in entry["sources"]
        ]
        if keys != sorted(set(keys)):
            found.append(f"revision {entry['revision']}'s sources are not sorted, once each")
        if entry["sources_commit"] == entry["commit"]:
            found.append(
                f"revision {entry['revision']} names its own commit as where its sources were "
                "read later"
            )
    return found


def _withdrawal_problems(record: Mapping[str, Any]) -> list[str]:
    found: list[str] = []
    by_commit: dict[str, set[str | None]] = {}
    for entry in [*record["revisions"], *record["contributors"]]:
        withdrawal = entry["withdrawn"]
        by_commit.setdefault(entry["commit"], set()).add(
            None if withdrawal is None else json.dumps(withdrawal, sort_keys=True)
        )
        if withdrawal is not None:
            made = entry.get("date") or entry["merged_at"][:10]
            if withdrawal["date"] < made:
                found.append(f"an entry of {entry['commit']} is withdrawn before it was made")
    found += [
        f"the entries of {commit} are not all withdrawn together"
        for commit, states in by_commit.items()
        if len(states) > 1
    ]
    commits = {entry["revision"]: entry["commit"] for entry in record["revisions"]}
    found += [
        f"the {entry['role']} of revision {entry['revision']} is not credited with its commit"
        for entry in record["contributors"]
        if entry["role"] in WRITERS and commits.get(entry["revision"]) != entry["commit"]
    ]
    return found


def _dispute_problems(record: Mapping[str, Any]) -> list[str]:
    found: list[str] = []
    issues = [entry["issue"] for entry in record["disputes"]]
    if len(issues) != len(set(issues)):
        found.append("a dispute is recorded twice")
    merged = {entry["revision"]: entry["merged_at"][:10] for entry in record["revisions"]}
    for entry in record["disputes"]:
        where = f"dispute #{entry['issue']}"
        if entry["revision"] not in merged:
            found.append(f"{where} is about a revision that does not exist")
        elif entry["checked"] < merged[entry["revision"]]:
            found.append(f"{where} was checked before its revision merged")
        if (entry["outcome"] == OPEN) != (entry["decided"] is None):
            found.append(f"{where} is open exactly when it is not decided")
        elif entry["decided"] is not None and entry["decided"] < entry["checked"]:
            found.append(f"{where} was decided before it was checked")
    return found


def _first_problems(record: Mapping[str, Any]) -> list[str]:
    found: list[str] = []
    revisions = {entry["revision"]: entry for entry in record["revisions"]}
    standing: list[str] = []
    for entry in record["firsts"]:
        revision = revisions.get(entry["revision"])
        if revision is None:
            found.append(f"the {entry['first']} first names a revision that does not exist")
            continue
        if entry["date"] < revision["merged_at"][:10]:
            found.append(f"the {entry['first']} first comes before its revision merged")
        if revision["withdrawn"] is None:
            standing.append(entry["first"])
    if len(standing) != len(set(standing)):
        found.append("a first that stands is recorded twice")
    return found


def problems(record: Mapping[str, Any]) -> list[str]:
    """Say how a cell's ledger file breaks its contract or the rules between its fields."""
    found = validator().errors(record)
    if found:
        return found
    revisions = record["revisions"]
    numbers = [entry["revision"] for entry in revisions]
    if numbers != list(range(1, len(numbers) + 1)):
        found.append(f"revisions are not numbered 1 to {len(numbers)} in order: {numbers}")
    late = [
        entry["revision"] for entry in record["contributors"] if entry["revision"] > len(numbers)
    ]
    if late:
        found.append(f"credit for a revision that does not exist: {late}")
        return found
    stands = current(record)
    if record["revision"] != stands["revision"]:
        found.append(
            f"revision is {record['revision']}, but the newest that stands is {stands['revision']}"
        )
    if record["level"] != stands["level"]:
        found.append(
            f"level is {record['level']}, but revision {stands['revision']}'s is {stands['level']}"
        )
    if revisions[0]["change"] != NEW or any(entry["change"] == NEW for entry in revisions[1:]):
        found.append("only the first revision is new")
    times = [entry["merged_at"] for entry in revisions]
    if times != sorted(times):
        found.append("revisions are not in the order they were merged")
    found += [
        f"revision {entry['revision']} is at {entry['level']}, but its reviews give "
        f"{level_of(record, entry['revision'])}"
        for entry in revisions
        if entry["level"] != level_of(record, entry["revision"])
    ]
    return [
        *found,
        *_source_problems(revisions),
        *_withdrawal_problems(record),
        *_dispute_problems(record),
        *_first_problems(record),
    ]


def jurisdiction_problems(record: Mapping[str, Any]) -> list[str]:
    """Say how a jurisdiction's ledger file breaks its contract or the rules between fields."""
    found = jurisdiction_validator().errors(record)
    if found:
        return found
    seen: set[tuple[str, str, str | None]] = set()
    for entry in record["work"]:
        key = (entry["kind"], entry["commit"], entry["publisher"])
        if key in seen:
            found.append(f"the {entry['kind']} entry of {entry['commit']} is recorded twice")
        seen.add(key)
        if (entry["kind"] == IMPORTER) != (entry["publisher"] is not None):
            found.append(
                f"the {entry['kind']} entry of {entry['commit']} names a publisher wrongly"
            )
        withdrawal = entry["withdrawn"]
        if withdrawal is not None and withdrawal["date"] < entry["merged_at"][:10]:
            found.append(
                f"the {entry['kind']} entry of {entry['commit']} is withdrawn before it was made"
            )
    return found


def _checked(record: Record, found: list[str]) -> Record:
    if found:
        raise LedgerError("; ".join(found))
    return record


def checked_record(record: Record) -> Record:
    """Return a cell's ledger file once it is known to keep every rule.

    Raises:
        LedgerError: it breaks one.
    """
    return _checked(record, problems(record))


def checked_jurisdiction(record: Record) -> Record:
    """Return a jurisdiction's ledger file once it is known to keep every rule.

    Raises:
        LedgerError: it breaks one.
    """
    return _checked(record, jurisdiction_problems(record))


def _parsed(text: str) -> Record:
    try:
        record = json.loads(text)
    except json.JSONDecodeError as error:
        raise LedgerError(f"not JSON: {error}") from error
    if not isinstance(record, dict):
        raise LedgerError("a ledger file holds one object")
    return record


def read(text: str) -> Record:
    """Read a cell's ledger file.

    Raises:
        LedgerError: it is not JSON, or breaks a rule.
    """
    return checked_record(_parsed(text))


def read_jurisdiction(text: str) -> Record:
    """Read a jurisdiction's ledger file.

    Raises:
        LedgerError: it is not JSON, or breaks a rule.
    """
    return checked_jurisdiction(_parsed(text))


def read_file(path: str, text: str) -> Record:
    """Read any file of the ledger branch, by the folder its path starts with.

    Raises:
        LedgerError: it is not at the path of what it holds, is not JSON, or breaks a rule.
    """
    if path.startswith(f"{FOLDER}/"):
        record = read(text)
        expected = path_for(record["cell"])
    elif path.startswith(f"{JURISDICTIONS}/"):
        record = read_jurisdiction(text)
        expected = jurisdiction_path(record["jurisdiction"])
    else:
        raise LedgerError(f"{path} is not in {FOLDER}/ or {JURISDICTIONS}/")
    if path != expected:
        raise LedgerError(f"{path} is not the path of what it holds, {expected}")
    return record


def dumps(record: Mapping[str, Any]) -> str:
    """Write a ledger file the way the branch keeps it: two-space JSON, one final newline."""
    return json.dumps(record, indent=2, ensure_ascii=False) + "\n"


def contributor(credit: Credit, revision: int, merged_at: str, commit: str) -> Record:
    """Return one entry of credit, for a revision, dated by its merge.

    Raises:
        LedgerError: the role is not one the ledger knows.
    """
    if credit.role not in ROLES:
        raise LedgerError(f"'{credit.role}' is not a role")
    return {
        "role": credit.role,
        "account": credit.account.record(),
        "revision": revision,
        "commit": commit,
        "agent": credit.agent,
        "model": credit.model,
        "date": merged_at[:10],
        "withdrawn": None,
    }


def relevelled(record: Record) -> Record:
    """Return a cell's file with each revision's level worked out again from its reviews.

    The cell's revision and level become those of the revision it stands at.
    """
    for entry in record["revisions"]:
        entry["level"] = level_of(record, entry["revision"])
    stands = current(record)
    record["revision"] = stands["revision"]
    record["level"] = stands["level"]
    return record


def history(previous: Mapping[str, Any] | None, merge: Merge) -> Record | None:
    """Return the file a merge builds on, as a copy, or None for a new cell.

    Raises:
        LedgerError: the merge does not fit the cell's history.
    """
    if previous is None:
        if merge.change != NEW:
            raise LedgerError(f"{merge.cell} is not in the ledger, so only a new cell can start it")
        return None
    before = checked_record(copy.deepcopy(dict(previous)))
    if before["cell"] != merge.cell:
        raise LedgerError(f"the file is about {before['cell']}, not {merge.cell}")
    if merge.change == NEW:
        raise LedgerError(f"{merge.cell} is already in the ledger, so it cannot be new")
    if merge.merged_at < before["last_checked"]:
        raise LedgerError("a merge cannot come before the last check")
    return before


def revised(revisions: list[Record], merge: Merge) -> int:
    """Add the revision a merge makes to `revisions`, and return its number.

    Raises:
        LedgerError: the change is not one the ledger knows, or a review comes with it.
    """
    if merge.change not in CHANGES:
        raise LedgerError(f"'{merge.change}' is not a change the ledger knows")
    if any(credit.role in {REVIEWER, EXPERT} for credit in merge.credits):
        raise LedgerError("a review and a new revision come in separate merges")
    keys = [cited.key() for cited in merge.sources]
    if len(keys) != len(set(keys)):
        raise LedgerError("a revision cites each snapshot once")
    revisions.append(
        {
            "revision": len(revisions) + 1,
            "commit": merge.commit,
            "merged_at": merge.merged_at,
            "change": merge.change,
            "level": L1,
            "correction": merge.correction,
            "sources": [cited.record() for cited in sorted(merge.sources, key=Cited.key)],
            "sources_commit": merge.sources_commit,
            "settles": merge.settles,
            "withdrawn": None,
        }
    )
    return len(revisions)


def reviewed(before: Record | None, merge: Merge) -> int:
    """Record that a review's merge read the revision the cell stands at, and return it.

    Raises:
        LedgerError: there is nothing to review, or the review credits someone else.
    """
    if before is None:
        raise LedgerError(f"{merge.cell} is not in the ledger, so there is nothing to review")
    if any(credit.role not in REVIEWS for credit in merge.credits):
        raise LedgerError("a review credits reviewers, experts and second models only")
    if merge.sources or merge.sources_commit is not None:
        raise LedgerError("a review keeps the revision's sources, so it brings none")
    number = int(before["revision"])
    before["revisions"][number - 1]["settles"] = merge.settles
    return number


def record(previous: Mapping[str, Any] | None, merge: Merge) -> Record:
    """Return a cell's ledger file after a merge, from the file before it, if any.

    Raises:
        LedgerError: the merge does not fit the cell's history, such as a review of a
            cell the ledger does not hold, or the result breaks a rule.
    """
    if not merge.credits:
        raise LedgerError("a merge brings credit to someone")
    before = history(previous, merge)
    revisions: list[Record] = [] if before is None else before["revisions"]
    contributors: list[Record] = [] if before is None else before["contributors"]
    if merge.change:
        number = revised(revisions, merge)
        review_due = merge.review_due
    else:
        number = reviewed(before, merge)
        review_due = None if before is None else before["review_due"]
    contributors += [
        contributor(credit, number, merge.merged_at, merge.commit) for credit in merge.credits
    ]
    return checked_record(
        relevelled(
            {
                "schema": NAME,
                "cell": merge.cell,
                "level": L1,
                "revision": number,
                "texts_commit": merge.texts_commit,
                "last_checked": merge.merged_at,
                "review_due": review_due,
                "revisions": revisions,
                "contributors": contributors,
                "disputes": [] if before is None else before["disputes"],
                "firsts": [] if before is None else before["firsts"],
            }
        )
    )


def checked(previous: Mapping[str, Any], texts_commit: str, at: str) -> Record:
    """Return a cell's ledger file after the trusted stage checked it again.

    Only the freshness fields move: the mirror commit and the time of the check.

    Raises:
        LedgerError: the check is older than the last one, or the result breaks a rule.
    """
    before = checked_record(copy.deepcopy(dict(previous)))
    if at < before["last_checked"]:
        raise LedgerError("a check cannot come before the last one")
    return checked_record({**before, "texts_commit": texts_commit, "last_checked": at})


def _withdrawal(reverted: str, on: str, reason: str) -> Record:
    if reason not in REASONS:
        raise LedgerError(f"'{reason}' is not a reason to withdraw: {', '.join(REASONS)}")
    return {"date": on, "commit": reverted, "reason": reason}


def withdrawn(
    previous: Mapping[str, Any], merged: str, reverted: str, on: str, reason: str
) -> Record:
    """Return a cell's file with every entry that a reverted merge made withdrawn.

    The revision the merge made, if it made one, and every credit it brought no longer
    stand. Each revision's level is worked out again from the reviews that still stand,
    and the cell stands at its newest revision that was not withdrawn.

    Raises:
        LedgerError: no entry that stands was made by the merge, the reason is not one
            the ledger knows, or the result breaks a rule.
    """
    after = checked_record(copy.deepcopy(dict(previous)))
    withdrawal = _withdrawal(reverted, on, reason)
    entries = [
        entry
        for entry in [*after["revisions"], *after["contributors"]]
        if entry["commit"] == merged and entry["withdrawn"] is None
    ]
    if not entries:
        raise LedgerError(f"no entry of {after['cell']} that stands was made by {merged}")
    for entry in entries:
        entry["withdrawn"] = dict(withdrawal)
    return checked_record(relevelled(after))


def disputed(previous: Mapping[str, Any], dispute: Dispute) -> Record:
    """Return a cell's file with a checked dispute recorded, open.

    Raises:
        LedgerError: the issue is recorded already, or the dispute does not fit the file.
    """
    after = checked_record(copy.deepcopy(dict(previous)))
    if any(entry["issue"] == dispute.issue for entry in after["disputes"]):
        raise LedgerError(f"dispute #{dispute.issue} is recorded already")
    after["disputes"].append(
        {
            "issue": dispute.issue,
            "account": dispute.account.record(),
            "revision": dispute.revision,
            "checked": dispute.checked,
            "outcome": OPEN,
            "decided": None,
        }
    )
    return checked_record(after)


def decided(previous: Mapping[str, Any], issue: int, outcome: str, on: str) -> Record:
    """Return a cell's file with an open dispute decided: upheld or rejected.

    Raises:
        LedgerError: no open dispute has that issue, the outcome is not a decision, or
            the result breaks a rule.
    """
    if outcome not in (UPHELD, REJECTED):
        raise LedgerError(f"'{outcome}' is not a decision: {UPHELD} or {REJECTED}")
    after = checked_record(copy.deepcopy(dict(previous)))
    found = [entry for entry in after["disputes"] if entry["issue"] == issue]
    if not found or found[0]["outcome"] != OPEN:
        raise LedgerError(f"{after['cell']} has no open dispute #{issue}")
    found[0].update(outcome=outcome, decided=on)
    return checked_record(after)


def reached(previous: Mapping[str, Any], first: First) -> Record:
    """Return a cell's file with a first it reached recorded.

    Raises:
        LedgerError: it is about another cell, or the result breaks a rule, as a first
            the cell already holds.
    """
    after = checked_record(copy.deepcopy(dict(previous)))
    if after["cell"] != first.cell:
        raise LedgerError(f"the file is about {after['cell']}, not {first.cell}")
    after["firsts"].append({"first": first.first, "revision": first.revision, "date": first.date})
    return checked_record(after)


def worked(previous: Mapping[str, Any] | None, jurisdiction: str, work: Work) -> Record:
    """Return a jurisdiction's file with one merged piece of work added.

    Raises:
        LedgerError: the kind is not one the ledger knows, or the result breaks a rule,
            as the same entry twice or an importer without its publisher.
    """
    if work.kind not in WORK_KINDS:
        raise LedgerError(f"'{work.kind}' is not a kind of work: {', '.join(WORK_KINDS)}")
    jurisdiction_path(jurisdiction)
    if previous is None:
        after: Record = {"schema": JURISDICTION_NAME, "jurisdiction": jurisdiction, "work": []}
    else:
        after = checked_jurisdiction(copy.deepcopy(dict(previous)))
        if after["jurisdiction"] != jurisdiction:
            raise LedgerError(f"the file is about {after['jurisdiction']}, not {jurisdiction}")
    after["work"].append(
        {
            "kind": work.kind,
            "publisher": work.publisher,
            "account": work.account.record(),
            "commit": work.commit,
            "merged_at": work.merged_at,
            "agent": work.agent,
            "model": work.model,
            "withdrawn": None,
        }
    )
    return checked_jurisdiction(after)


def work_withdrawn(
    previous: Mapping[str, Any], merged: str, reverted: str, on: str, reason: str
) -> Record:
    """Return a jurisdiction's file with every entry of a reverted merge withdrawn.

    Raises:
        LedgerError: no entry that stands was made by the merge, the reason is not one
            the ledger knows, or the result breaks a rule.
    """
    after = checked_jurisdiction(copy.deepcopy(dict(previous)))
    withdrawal = _withdrawal(reverted, on, reason)
    entries = [
        entry for entry in after["work"] if entry["commit"] == merged and entry["withdrawn"] is None
    ]
    if not entries:
        raise LedgerError(f"no entry of {after['jurisdiction']} that stands was made by {merged}")
    for entry in entries:
        entry["withdrawn"] = dict(withdrawal)
    return checked_jurisdiction(after)


def standing_firsts(records: Iterable[Mapping[str, Any]]) -> list[First]:
    """Return every first recorded in cells' files that still stands."""
    found: list[First] = []
    for entry in records:
        revisions = {revision["revision"]: revision for revision in entry["revisions"]}
        found += [
            First(entry["cell"], first["first"], first["revision"], first["date"])
            for first in entry["firsts"]
            if revisions[first["revision"]]["withdrawn"] is None
        ]
    return found


def scope_of(first: First) -> str:
    """Return what a first is first in: its jurisdiction, or for completes-topic its topic."""
    jurisdiction, topic = ids.split_cell(first.cell)
    return topic if first.first == COMPLETES_TOPIC else jurisdiction


def new_firsts(board: Mapping[str, Any], records: Mapping[str, Mapping[str, Any]]) -> list[First]:
    """Return the firsts the board shows that no cell's file records yet.

    `board` is a board/1 file and `records` every cell's ledger file, by cell id. A
    cell counts when the board says it is done and the ledger holds it; a cell of an
    invented jurisdiction never counts. Each first is given once, and stands while the
    revision it names stands:

    - first-done, in each jurisdiction, to its done cell that reached its level first;
    - completes-country, in each country (an ISO 3166-1 id), once the cell of every
      launch topic there is done, as the board's count of completed jurisdictions has
      it, to the one of them that reached its level last;
    - completes-topic, once every cell of a topic in the total is done, to the one
      that reached its level last.

    Ties go to the cell id that sorts first for first-done, and last for the others.
    Each first names the revision the cell stands at and the day it reached its level.
    """

    def counts(cell: Mapping[str, Any]) -> bool:
        return bool(cell["done"]) and cell["since"] is not None and cell["cell"] in records

    launch = {topic["topic"] for topic in board["topics"] if topic["launch"]}
    found: list[tuple[str, Mapping[str, Any]]] = []
    by_topic: dict[str, list[Mapping[str, Any]]] = {}
    for place in board["jurisdictions"]:
        if place["invented"]:
            continue
        done = [cell for cell in place["cells"] if counts(cell)]
        if done:
            found.append((FIRST_DONE, min(done, key=lambda cell: (cell["since"], cell["cell"]))))
        launched = [cell for cell in done if cell["topic"] in launch]
        if place["kind"] == COUNTRY and launch and {c["topic"] for c in launched} == launch:
            found.append(
                (COMPLETES_COUNTRY, max(launched, key=lambda cell: (cell["since"], cell["cell"])))
            )
        for cell in place["cells"]:
            if cell["in_total"]:
                by_topic.setdefault(cell["topic"], []).append(cell)
    for cells in by_topic.values():
        if all(counts(cell) for cell in cells):
            found.append(
                (COMPLETES_TOPIC, max(cells, key=lambda cell: (cell["since"], cell["cell"])))
            )
    held = {(first.first, scope_of(first)) for first in standing_firsts(records.values())}
    new: list[First] = []
    for kind, cell in found:
        revision = int(current(records[cell["cell"]])["revision"])
        first = First(cell["cell"], kind, revision, cell["since"])
        if (kind, scope_of(first)) not in held:
            new.append(first)
    return sorted(new, key=lambda first: (first.cell, FIRSTS.index(first.first)))


def _git(root: Path, *arguments: str, index: Path | None = None, stdin: bytes = b"") -> bytes:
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
    return result.stdout


def _text(root: Path, *arguments: str, index: Path | None = None, stdin: bytes = b"") -> str:
    """Run git as `_git` does, and return what it printed as text, stripped."""
    return _git(root, *arguments, index=index, stdin=stdin).decode("utf-8").strip()


def tip(root: Path, branch: str = BRANCH) -> str | None:
    """Return the commit a local branch points at, or None when there is no such branch."""
    try:
        return _text(root, "rev-parse", "--verify", "--quiet", f"refs/heads/{branch}^{{commit}}")
    except LedgerError:
        return None


def read_branch(root: Path, branch: str = BRANCH) -> dict[str, Record] | None:
    """Return every file of the local ledger branch by its path, or None without the branch.

    Raises:
        LedgerError: a file breaks a rule, is not at the path of what it holds, or git failed.
    """
    parent = tip(root, branch)
    if parent is None:
        return None
    listed = _git(root, "ls-tree", "-r", "-z", parent, "--", FOLDER, JURISDICTIONS)
    entries = [line.split(b"\t", 1) for line in listed.split(b"\0") if line]
    blobs = [(path.decode("utf-8"), meta.split()[2].decode()) for meta, path in entries]
    batch = _git(
        root, "cat-file", "--batch", stdin="".join(f"{blob}\n" for _, blob in blobs).encode()
    )
    files: dict[str, Record] = {}
    at = 0
    for path, _ in blobs:
        header_end = batch.index(b"\n", at)
        size = int(batch[at:header_end].split()[2])
        content = batch[header_end + 1 : header_end + 1 + size]
        at = header_end + 1 + size + 1
        files[path] = read_file(path, content.decode("utf-8"))
    return files


def commit(
    root: Path, files: Mapping[str, Mapping[str, Any]], message: str, branch: str = BRANCH
) -> str | None:
    """Commit ledger files on top of the branch, and move the branch to the new commit.

    It writes git objects only: the work tree and the checkout's own index stay as
    they are. The branch moves only if no one moved it meanwhile. It returns the new
    commit, or None when the branch does not exist, since nothing creates it yet.

    Raises:
        LedgerError: a file breaks a rule, is not at the path of what it holds, or git
            failed.
    """
    parent = tip(root, branch)
    if parent is None:
        return None
    for path, content in files.items():
        read_file(path, dumps(content))
    with tempfile.TemporaryDirectory(prefix="ledger-") as temporary:
        index = Path(temporary) / "index"
        _git(root, "read-tree", parent, index=index)
        for path, content in sorted(files.items()):
            blob = _text(root, "hash-object", "-w", "--stdin", stdin=dumps(content).encode())
            entry = f"{FILE_MODE},{blob},{path}"
            _git(root, "update-index", "--add", "--cacheinfo", entry, index=index)
        tree = _text(root, "write-tree", index=index)
    created = _text(root, "commit-tree", tree, "-p", parent, "-m", message)
    _git(root, "update-ref", f"refs/heads/{branch}", created, parent)
    return created
