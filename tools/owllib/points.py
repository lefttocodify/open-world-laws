"""Points: each account's points, from the ledger and the fixed formula (points/1).

The formula is tools/points.toml (points-formula/1), the one place that holds the
numbers, and docs/points.md says in plain words what earns points. The points are
computed from the ledger's files alone: each cell's ledger/1 file, for the work on
cells, and each jurisdiction's ledger-jurisdiction/1 file, for the work outside them.
Nothing is read from GitHub, the network or a pull request, and the same files and
formula give the same points.

Each payment is pending until the day its rule's condition is met. A revision is
"settled at L2" from the day of the first review that raised it to L2 or L3, among the
reviews that stand and raise it (ledger.raising): a cross-read or an expert's review by an
account that did not write it, or a maintainer's dual-model reading that the ledger says
raises it, when the ledger says that it settles some answer.

- cell: to the author of a cell's first revision, when that revision, or a later one,
  is settled at L2;
- cross_read: to the reviewer of the first cross-read of a revision that stands, by an
  account that did not write it, on the same terms and not before the day of the
  cross-read, even where a dual-model reading raised the revision first; to no one,
  where an expert's review came before any such cross-read;
- refresh and amendment: to the writer of a revision of that change, on the same terms;
- scan: with the cell, to its author, when its first revision cites a text that exists
  only as scans, typed out (official-transcribed);
- first_done: with the cell, to its author, when it is its jurisdiction's first done
  cell, and not before the day the ledger records that first;
- provision: once for each provision cited, to the account that asked for its first
  snapshot that someone asked for, when the first revision that cites it is settled
  at L2;
- dispute: to the account that opened a dispute, when it is upheld; pending while it
  is open, and nothing when it is rejected or the account wrote the revision disputed;
- source_guide: to the writer of a jurisdiction's first source guide that stands, when
  it merged;
- interaction_record: to the writer of each interaction record that stands, when it
  merged;
- importer: to the writer of a publisher's first importer that stands, once for each
  publisher of a jurisdiction, when the first revision that cites a text of that
  publisher fetched after the importer merged is settled at L2;
- finding_check: to the account that checked a batch of findings of the audits, for each
  batch that stands, when it merged there;
- misreading: with finding_check, once for a batch in which the account withdrew at least
  one finding.

An entry that was withdrawn counts for nothing, and so does every cell, snapshot and
file of a jurisdiction whose law is invented, such as Zedland's. An expert's review, a
dual-model reading, even one that raises its revision, a migration and the credits of
importers and transcribers on a cell earn no points.
"""

from __future__ import annotations

import json
import tomllib
from collections.abc import Callable, Iterable, Mapping, Sequence
from dataclasses import dataclass
from pathlib import Path
from typing import Any

from owllib import jsonschema, ledger, scaffold
from owllib.ledger import Account, LedgerError, Record

TOOLS = Path(__file__).resolve().parents[1]
FORMULA = TOOLS / "points.toml"
FORMULA_SCHEMA = TOOLS / "schemas" / "points-formula.schema.json"
SCHEMA = TOOLS / "schemas" / "points.schema.json"
NAME = "points/1"
FORMULA_NAME = "points-formula/1"
CELL, CROSS_READ, REFRESH, AMENDMENT = "cell", "cross_read", "refresh", "amendment"
SCAN, FIRST_DONE, PROVISION, DISPUTE = "scan", "first_done", "provision", "dispute"
SOURCE_GUIDE, INTERACTION, IMPORTER = "source_guide", "interaction_record", "importer"
FINDING_CHECK, MISREADING = "finding_check", "misreading"
RULES = (
    CELL,
    CROSS_READ,
    REFRESH,
    AMENDMENT,
    SCAN,
    FIRST_DONE,
    PROVISION,
    DISPUTE,
    SOURCE_GUIDE,
    INTERACTION,
    IMPORTER,
    FINDING_CHECK,
    MISREADING,
)
SCANNED = "official-transcribed"
# After every day, for sorting: an account none of whose points are paid comes last.
NEVER = "9999-12-31"

Invented = Callable[[str], bool]


class PointsError(ValueError):
    """A formula or a points file that breaks its contract."""


@dataclass(frozen=True)
class Item:
    """One payment of the formula: who earns it, under which rule, and for what.

    `paid` is the day it was paid, or None while it is pending. `seen` is the day of the
    ledger entry that names the account, which gives the login shown for it.
    """

    account: Account
    rule: str
    points: int
    paid: str | None
    subject: str
    seen: str


def load_formula(path: Path = FORMULA) -> dict[str, int]:
    """Read the formula: the points of each rule.

    Raises:
        PointsError: the file cannot be read, or breaks contract points-formula/1.
    """
    try:
        data = tomllib.loads(path.read_text(encoding="utf-8"))
    except (OSError, UnicodeDecodeError, tomllib.TOMLDecodeError) as error:
        raise PointsError(f"{path} cannot be read: {error}") from error
    found = jsonschema.Validator(jsonschema.load(FORMULA_SCHEMA)).errors(data)
    if found:
        raise PointsError(f"{path} breaks {FORMULA_NAME}: {'; '.join(found)}")
    return {rule: int(data["points"][rule]) for rule in RULES}


def validator() -> jsonschema.Validator:
    """Return the validator of contract points/1."""
    return jsonschema.Validator(jsonschema.load(SCHEMA))


def account_of(value: Mapping[str, Any]) -> Account:
    """Return the account a ledger entry gives."""
    return Account(int(value["account_id"]), value["login"])


def _standing(entries: Iterable[Mapping[str, Any]]) -> list[Mapping[str, Any]]:
    return [entry for entry in entries if entry["withdrawn"] is None]


def _first(reviews: Sequence[Mapping[str, Any]]) -> Mapping[str, Any] | None:
    return min(reviews, key=lambda entry: entry["date"]) if reviews else None


def raised(record: Mapping[str, Any], revision: int) -> Mapping[str, Any] | None:
    """Return the review that raised a revision above L1, or None.

    It is the first of the reviews that stand and raise the revision, as level_of counts
    them (ledger.raising): a cross-read or an expert's review by an account that did not
    write it, or a dual-model reading that the ledger says raises it.
    """
    return _first(ledger.raising(record, revision))


def outside_read(record: Mapping[str, Any], revision: int) -> Mapping[str, Any] | None:
    """Return the first review of a revision by another account, or None.

    It is the first review that stands, of a reviewer or an expert, by an account that
    did not write the revision; a dual-model reading is none. The cross_read rule pays it
    when it is a cross-read, and the review queue reads the revision as cross-read once
    there is one.
    """
    reviews = [
        entry
        for entry in ledger.raising(record, revision)
        if entry["role"] in (ledger.REVIEWER, ledger.EXPERT)
    ]
    return _first(reviews)


def settled_on(record: Mapping[str, Any]) -> dict[int, str | None]:
    """Return, for each revision that stands, the day it was settled at L2, or None.

    It is the day of the review that raised the revision above L1, when the ledger says
    that the revision settles some answer.
    """
    days: dict[int, str | None] = {}
    for revision in _standing(record["revisions"]):
        review = raised(record, revision["revision"])
        settles = review is not None and revision["settles"]
        days[revision["revision"]] = review["date"] if review is not None and settles else None
    return days


def paid_on(settled: Mapping[int, str | None], revision: int) -> str | None:
    """Return the day the work on a revision is paid, or None while it is pending.

    It is the first day that the revision, or a later one that stands, was settled at L2.
    """
    days = [day for number, day in settled.items() if number >= revision and day is not None]
    return min(days) if days else None


def cell_author(record: Mapping[str, Any]) -> Mapping[str, Any] | None:
    """Return the credit of a cell's author, or None.

    It is the first author of the cell's first revision, when both stand.
    """
    if record["revisions"][0]["withdrawn"] is not None:
        return None
    authors = [
        entry
        for entry in _standing(record["contributors"])
        if entry["revision"] == 1 and entry["role"] == "author"
    ]
    return authors[0] if authors else None


@dataclass(frozen=True)
class Citation:
    """A snapshot that a revision that stands cites, with the days of that revision."""

    source: Mapping[str, Any]
    merged: str
    settled: str | None


def citations(cells: Iterable[Mapping[str, Any]]) -> list[Citation]:
    """Return every snapshot that the revisions that stand cite, cell by cell."""
    found: list[Citation] = []
    for record in cells:
        settled = settled_on(record)
        for revision in _standing(record["revisions"]):
            merged, day = revision["merged_at"][:10], settled[revision["revision"]]
            found += [Citation(source, merged, day) for source in revision["sources"]]
    return found


def _author_items(record: Mapping[str, Any], formula: Mapping[str, int]) -> list[Item]:
    author = cell_author(record)
    if author is None:
        return []
    cell = record["cell"]
    who, day, seen = account_of(author["account"]), paid_on(settled_on(record), 1), author["date"]
    found = [Item(who, CELL, formula[CELL], day, f"wrote {cell}", seen)]
    if any(source["tier"] == SCANNED for source in record["revisions"][0]["sources"]):
        subject = f"{cell} cites a text typed out from scans"
        found.append(Item(who, SCAN, formula[SCAN], day, subject, seen))
    for first in ledger.standing_firsts([record]):
        if first.first == ledger.FIRST_DONE:
            when = None if day is None else max(day, first.date)
            subject = f"{cell} was the first cell done in {ledger.scope_of(first)}"
            found.append(Item(who, FIRST_DONE, formula[FIRST_DONE], when, subject, seen))
    return found


def _revision_items(record: Mapping[str, Any], formula: Mapping[str, int]) -> list[Item]:
    cell, settled = record["cell"], settled_on(record)
    standing = _standing(record["contributors"])
    found: list[Item] = []
    for revision in _standing(record["revisions"]):
        number = revision["revision"]
        day = paid_on(settled, number)
        review = outside_read(record, number)
        if review is not None and review["role"] == ledger.REVIEWER:
            subject = f"cross-read {cell}, revision {number}"
            who, read = account_of(review["account"]), review["date"]
            # A dual-model reading may have settled the revision first: the cross-read is
            # paid from its own day.
            when = None if day is None else max(day, read)
            found.append(Item(who, CROSS_READ, formula[CROSS_READ], when, subject, read))
        wrote = [
            entry
            for entry in standing
            if entry["revision"] == number and entry["role"] in ledger.WRITERS
        ]
        if revision["change"] in (REFRESH, AMENDMENT) and wrote:
            rule = revision["change"]
            subject = f"{'refreshed' if rule == REFRESH else 'amended'} {cell}, revision {number}"
            who = account_of(wrote[0]["account"])
            found.append(Item(who, rule, formula[rule], day, subject, wrote[0]["date"]))
    return found


def _dispute_items(record: Mapping[str, Any], formula: Mapping[str, int]) -> list[Item]:
    found: list[Item] = []
    for dispute in record["disputes"]:
        opened = dispute["account"]
        if dispute["outcome"] == ledger.REJECTED or opened["account_id"] in ledger.writers(
            record, dispute["revision"]
        ):
            continue
        day = dispute["decided"] if dispute["outcome"] == ledger.UPHELD else None
        subject = (
            f"dispute #{dispute['issue']} of {record['cell']}, revision {dispute['revision']}, "
            f"{dispute['outcome']}"
        )
        found.append(
            Item(account_of(opened), DISPUTE, formula[DISPUTE], day, subject, dispute["checked"])
        )
    return found


def _provision_items(cited: Iterable[Citation], formula: Mapping[str, int]) -> list[Item]:
    by_provision: dict[tuple[str, str], list[Citation]] = {}
    for citation in cited:
        key = (citation.source["jurisdiction"], citation.source["provision"])
        by_provision.setdefault(key, []).append(citation)
    found: list[Item] = []
    for (jurisdiction, provision), group in sorted(by_provision.items()):
        asked = sorted(
            (citation for citation in group if citation.source["requested_by"] is not None),
            key=lambda c: (c.source["version"], c.source["language"], c.merged),
        )
        if not asked:
            continue
        days = [citation.settled for citation in group if citation.settled is not None]
        who = account_of(asked[0].source["requested_by"])
        subject = f"asked for {provision} of {jurisdiction}"
        day = min(days) if days else None
        found.append(Item(who, PROVISION, formula[PROVISION], day, subject, asked[0].merged))
    return found


def _work_items(
    record: Mapping[str, Any], cited: Sequence[Citation], formula: Mapping[str, int]
) -> list[Item]:
    place, work = record["jurisdiction"], _standing(record["work"])
    found: list[Item] = []
    guides = [entry for entry in work if entry["kind"] == ledger.SOURCE_GUIDE]
    for entry in guides[:1]:
        day = entry["merged_at"][:10]
        subject = f"wrote the source guide of {place}"
        found.append(
            Item(
                account_of(entry["account"]), SOURCE_GUIDE, formula[SOURCE_GUIDE], day, subject, day
            )
        )
    for entry in work:
        if entry["kind"] == ledger.INTERACTION_RECORD:
            day = entry["merged_at"][:10]
            subject = f"wrote an interaction record of {place}, merged as {entry['commit'][:12]}"
            who = account_of(entry["account"])
            found.append(Item(who, INTERACTION, formula[INTERACTION], day, subject, day))
        if entry["kind"] == ledger.FINDING_CHECK:
            day, batch = entry["merged_at"][:10], entry[ledger.BATCH]
            who, subject = account_of(entry["account"]), f"batch {batch['claim']} of {place}"
            count = batch["confirmed"] + batch["withdrawn"] + batch["unsure"]
            checked = f"checked {count} findings, {subject}"
            found.append(Item(who, FINDING_CHECK, formula[FINDING_CHECK], day, checked, day))
            if batch["withdrawn"]:
                misread = f"withdrew {batch['withdrawn']} findings, {subject}"
                found.append(Item(who, MISREADING, formula[MISREADING], day, misread, day))
    first: dict[str, Mapping[str, Any]] = {}
    for entry in work:
        known = first.get(entry["publisher"])
        if entry["kind"] == ledger.IMPORTER and (
            known is None or entry["merged_at"] < known["merged_at"]
        ):
            first[entry["publisher"]] = entry
    for publisher, entry in sorted(first.items()):
        days = [
            citation.settled
            for citation in cited
            if citation.settled is not None
            and citation.source["jurisdiction"] == place
            and citation.source["publisher"] == publisher
            and citation.source["fetched_at"] is not None
            and citation.source["fetched_at"] >= entry["merged_at"]
        ]
        subject = f"wrote the importer of {publisher}, for {place}"
        day, seen = (min(days) if days else None), entry["merged_at"][:10]
        found.append(
            Item(account_of(entry["account"]), IMPORTER, formula[IMPORTER], day, subject, seen)
        )
    return found


def items(
    files: Mapping[str, Mapping[str, Any]],
    formula: Mapping[str, int],
    invented: Invented = scaffold.is_invented,
) -> list[Item]:
    """Return every payment the formula makes from the ledger's files, paid or pending.

    `files` holds the files of the ledger branch by their paths, as ledger.read_branch
    and read_folder give them. Items come by account id, then in the formula's order.
    """
    cells = [
        record
        for path, record in sorted(files.items())
        if path.startswith(f"{ledger.FOLDER}/") and not invented(record["cell"].split(":")[0])
    ]
    places = [
        record
        for path, record in sorted(files.items())
        if path.startswith(f"{ledger.JURISDICTIONS}/") and not invented(record["jurisdiction"])
    ]
    cited = [
        citation for citation in citations(cells) if not invented(citation.source["jurisdiction"])
    ]
    found: list[Item] = []
    for record in cells:
        found += _author_items(record, formula)
        found += _revision_items(record, formula)
        found += _dispute_items(record, formula)
    found += _provision_items(cited, formula)
    for record in places:
        found += _work_items(record, cited, formula)
    return sorted(
        found,
        key=lambda item: (item.account.account_id, RULES.index(item.rule), item.subject),
    )


def _models(
    files: Mapping[str, Mapping[str, Any]], invented: Invented
) -> dict[int, dict[tuple[str | None, str | None], int]]:
    named: dict[int, dict[tuple[str | None, str | None], int]] = {}
    for path, record in files.items():
        if path.startswith(f"{ledger.FOLDER}/"):
            if invented(record["cell"].split(":")[0]):
                continue
            entries = _standing(record["contributors"])
        elif invented(record["jurisdiction"]):
            continue
        else:
            entries = _standing(record["work"])
        for entry in entries:
            pair = (entry["agent"], entry["model"])
            if pair != (None, None):
                counts = named.setdefault(entry["account"]["account_id"], {})
                counts[pair] = counts.get(pair, 0) + 1
    return named


def _firsts(files: Mapping[str, Mapping[str, Any]], invented: Invented) -> dict[int, list[Record]]:
    reached: dict[int, list[Record]] = {}
    for path, record in files.items():
        if not path.startswith(f"{ledger.FOLDER}/") or invented(record["cell"].split(":")[0]):
            continue
        author = cell_author(record)
        if author is None:
            continue
        for first in ledger.standing_firsts([record]):
            reached.setdefault(author["account"]["account_id"], []).append(
                {
                    "first": first.first,
                    "cell": first.cell,
                    "revision": first.revision,
                    "date": first.date,
                }
            )
    return reached


def accounts(
    found: Sequence[Item],
    files: Mapping[str, Mapping[str, Any]],
    invented: Invented = scaffold.is_invented,
) -> list[Record]:
    """Return each account with points paid or pending, in the board's order."""
    by_account: dict[int, list[Item]] = {}
    for item in found:
        by_account.setdefault(item.account.account_id, []).append(item)
    models = _models(files, invented)
    firsts = _firsts(files, invented)
    standings: list[Record] = []
    for account_id, earned in by_account.items():
        latest = max(earned, key=lambda item: (item.seen, item.account.login or ""))
        paid_days = [item.paid for item in earned if item.paid is not None]
        rules = [
            {
                "rule": rule,
                "paid": sum(item.points for item in earned if item.rule == rule and item.paid),
                "pending": sum(
                    item.points for item in earned if item.rule == rule and not item.paid
                ),
            }
            for rule in RULES
            if any(item.rule == rule for item in earned)
        ]
        named = sorted(
            models.get(account_id, {}).items(),
            key=lambda pair: (-pair[1], pair[0][0] or "", pair[0][1] or ""),
        )
        standings.append(
            {
                "account": latest.account.record(),
                "rank": 1,
                "paid": sum(entry["paid"] for entry in rules),
                "pending": sum(entry["pending"] for entry in rules),
                "last_paid": max(paid_days) if paid_days else None,
                "rules": rules,
                "firsts": sorted(
                    firsts.get(account_id, []),
                    key=lambda first: (
                        first["date"],
                        first["cell"],
                        ledger.FIRSTS.index(first["first"]),
                    ),
                ),
                "models": [
                    {"agent": agent, "model": model, "entries": count}
                    for (agent, model), count in named
                ],
            }
        )
    standings.sort(
        key=lambda entry: (
            -entry["paid"],
            entry["last_paid"] or NEVER,
            entry["account"]["account_id"],
        )
    )
    for index, entry in enumerate(standings):
        tied = index > 0 and standings[index - 1]["paid"] == entry["paid"]
        entry["rank"] = standings[index - 1]["rank"] if tied else index + 1
    return standings


def compute(
    files: Mapping[str, Mapping[str, Any]],
    formula: Mapping[str, int],
    ledger_commit: str | None,
    invented: Invented = scaffold.is_invented,
) -> Record:
    """Return the points/1 file for the ledger's files, with the formula given.

    Raises:
        PointsError: the result breaks its contract.
    """
    result: Record = {
        "schema": NAME,
        "ledger_commit": ledger_commit,
        "formula": {rule: formula[rule] for rule in RULES},
        "accounts": accounts(items(files, formula, invented), files, invented),
    }
    found = validator().errors(result)
    if found:
        raise PointsError("; ".join(found))
    return result


def read_folder(folder: Path) -> dict[str, Record]:
    """Return every file of a folder that holds the ledger branch, by its path there.

    Raises:
        LedgerError: it is not a folder, or a file breaks a rule, is not at the path of
            what it holds, or cannot be read.
    """
    if not folder.is_dir():
        raise LedgerError(f"{folder} is not a folder")
    files: dict[str, Record] = {}
    for top in (ledger.FOLDER, ledger.JURISDICTIONS):
        for item in sorted((folder / top).rglob("*.json")):
            path = item.relative_to(folder).as_posix()
            try:
                text = item.read_text(encoding="utf-8")
            except (OSError, UnicodeDecodeError) as error:
                raise LedgerError(f"{path} cannot be read: {error}") from error
            files[path] = ledger.read_file(path, text)
    return files


def dumps(record: Mapping[str, Any]) -> str:
    """Write a points file: two-space JSON, one final newline."""
    return json.dumps(record, indent=2, ensure_ascii=False) + "\n"


# Why a payment of each rule is pending, for `owl points`.
WAITS = {
    CELL: "waits for the cell's first revision, or a later one, to be settled at L2",
    CROSS_READ: "waits for the revision, or a later one, to be settled at L2",
    REFRESH: "waits for the revision, or a later one, to be settled at L2",
    AMENDMENT: "waits for the revision, or a later one, to be settled at L2",
    SCAN: "waits for the cell to be paid",
    FIRST_DONE: "waits for the cell to be paid",
    PROVISION: "waits for a revision that cites it to be settled at L2",
    DISPUTE: "waits for the dispute to be decided",
    SOURCE_GUIDE: "is paid when it merges",
    INTERACTION: "is paid when it merges",
    IMPORTER: "waits for a revision citing a text it fetched to be settled at L2",
    FINDING_CHECK: "is paid when it merges",
    MISREADING: "is paid with the batch",
}


def find(result: Mapping[str, Any], query: str) -> Mapping[str, Any] | None:
    """Return the entry of the account a login or an account id names, or None."""
    for entry in result["accounts"]:
        account = entry["account"]
        login = account["login"] or ""
        if query == str(account["account_id"]) or query.lower() == login.lower():
            found: Mapping[str, Any] = entry
            return found
    return None


def _name(account: Mapping[str, Any]) -> str:
    return account["login"] or f"account {account['account_id']}"


def board_lines(result: Mapping[str, Any]) -> list[str]:
    """Return the board's order as lines: each account's place and points."""
    lines = ["place    paid  pending  account"]
    lines += [
        f"{entry['rank']:>5}  {entry['paid']:>6}  {entry['pending']:>7}  {_name(entry['account'])}"
        for entry in result["accounts"]
    ]
    return lines


def account_lines(entry: Mapping[str, Any], found: Iterable[Item]) -> list[str]:
    """Return one account's points as lines: each payment and why, its firsts and models."""
    account = entry["account"]
    lines = [
        f"{_name(account)} (account {account['account_id']}): {entry['paid']} points paid, "
        f"{entry['pending']} pending; place {entry['rank']}"
    ]
    for item in found:
        if item.account.account_id == account["account_id"]:
            when = f"paid {item.paid}" if item.paid else f"pending: {WAITS[item.rule]}"
            lines.append(f"  {item.points:>3}  {item.rule}: {item.subject}; {when}")
    lines += [
        f"  first: {first['first']}, {first['cell']} revision {first['revision']}, {first['date']}"
        for first in entry["firsts"]
    ]
    lines += [
        f"  named: {model['agent'] or 'no agent'} with {model['model'] or 'no model'}, "
        f"in {model['entries']} entries"
        for model in entry["models"]
    ]
    return lines
