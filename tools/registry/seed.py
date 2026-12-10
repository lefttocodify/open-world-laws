"""Seed the jurisdiction registry with one entry for every ISO 3166-1 code.

    python tools/registry/seed.py fetch    read both sources and write tools/registry/seed.json
    python tools/registry/seed.py write    write OWL/World/<code>/jurisdiction.toml where missing
    python tools/registry/seed.py check    list the codes that have no jurisdiction.toml

The codes come from the IANA Language Subtag Registry, whose region subtags follow
ISO 3166-1: every two-letter region that is neither deprecated nor private use, less
the codes ISO reserves only exceptionally. Each code's Wikidata item gives the
entry's Wikidata id, its English name and its names in its own languages. Both
sources are dedicated to the public domain under CC0 1.0, as NOTICE says.

`fetch` keeps what it read in seed.json, so `write` needs no network and gives the
same files every time. `write` never changes a file that exists: once seeded, an
entry belongs to the people who maintain it. An entry records only what the sources
say. Everything else starts empty, and `own_law` is false only for the entries in
NO_OWN_LAW, which says why.
"""

from __future__ import annotations

import argparse
import datetime
import json
import re
import sys
import urllib.parse
import urllib.request
from collections.abc import Iterable, Mapping, Sequence
from dataclasses import dataclass
from pathlib import Path

SEED_SCHEMA = "registry-seed/1"
SUBTAG_REGISTRY = (
    "https://www.iana.org/assignments/language-subtag-registry/language-subtag-registry"
)
SPARQL = "https://query.wikidata.org/sparql"
CLIENT = "jurisdiction-registry-seed/1"
SEED_FILE = Path(__file__).resolve().parent / "seed.json"
WORLD = Path("OWL/World")

# Region subtags that ISO 3166 reserves exceptionally. The subtag registry lists them,
# but none is an ISO 3166-1 entry.
EXCEPTIONALLY_RESERVED = frozenset({"AC", "CP", "CQ", "DG", "EA", "EU", "EZ", "IC", "TA", "UN"})
# Where Wikidata gives one code to several current items, the item of the entry.
CHOSEN_ITEMS = {"CY": "Q229"}  # Q644636 is the island; Q229 is the state.
# Entries without written law of their own, and why.
NO_OWN_LAW = frozenset({"AQ", "BV", "HM", "UM"})
NO_OWN_LAW_REASON = "no permanent population, and no body of its own that makes law for it"
# Language codes Wikidata uses that name no language of a place.
NOT_LANGUAGES = frozenset({"mis", "mul", "und", "zxx"})
HEADER = "# Seeded by tools/registry/seed.py from Wikidata (CC0 1.0); see NOTICE."
CODE = re.compile(r"[A-Z]{2}")
QID = re.compile(r"Q[1-9][0-9]*")
LANGUAGE = re.compile(r"[a-z]{2,3}")


class SeedError(ValueError):
    """The sources do not give one clear answer, so nothing is written."""


@dataclass(frozen=True)
class Name:
    """A name in one language."""

    language: str
    name: str


@dataclass(frozen=True)
class Entry:
    """What the sources say about one ISO 3166-1 entry."""

    id: str
    wikidata: str
    name: str
    native_names: tuple[Name, ...]


def parse_subtag_registry(text: str) -> tuple[str, list[dict[str, list[str]]]]:
    """Read the IANA Language Subtag Registry.

    Returns:
        The registry's File-Date, and one record per entry: each field name with
        its values, continuation lines joined to the line before.
    """
    records: list[dict[str, list[str]]] = []
    for block in text.split("\n%%\n"):
        record: dict[str, list[str]] = {}
        last = ""
        for line in block.splitlines():
            if line.startswith(" ") and last:
                record[last][-1] += " " + line.strip()
            elif ":" in line:
                last, _, value = line.partition(":")
                record.setdefault(last, []).append(value.strip())
        records.append(record)
    file_date = records[0].get("File-Date", [""])[0] if records else ""
    return file_date, records[1:]


def iso_3166_1_codes(records: Iterable[Mapping[str, list[str]]]) -> list[str]:
    """Return the ISO 3166-1 codes among the registry's region subtags, sorted."""
    codes: set[str] = set()
    for record in records:
        subtag = record.get("Subtag", [""])[0]
        description = " ".join(record.get("Description", []))
        if (
            record.get("Type") == ["region"]
            and CODE.fullmatch(subtag)
            and "Deprecated" not in record
            and "Private use" not in description
            and subtag not in EXCEPTIONALLY_RESERVED
        ):
            codes.add(subtag)
    return sorted(codes)


def sparql_values(values: Iterable[str]) -> str:
    """Write strings as a SPARQL VALUES list."""
    return " ".join(json.dumps(value) for value in values)


def items_query(codes: Sequence[str]) -> str:
    """Ask for the current items that carry each ISO 3166-1 code, and their English names.

    A statement of deprecated rank, a statement with an end time and an item that was
    dissolved are left out, because they describe a code's past holders. Wikidata keeps
    a name that many languages share once, as the multilingual label "mul", so an item
    without an English label of its own takes that one.
    """
    return f"""SELECT ?code ?item ?label WHERE {{
  VALUES ?code {{ {sparql_values(codes)} }}
  ?item p:P297 ?statement .
  ?statement ps:P297 ?code ; wikibase:rank ?rank .
  FILTER(?rank != wikibase:DeprecatedRank)
  FILTER NOT EXISTS {{ ?statement pq:P582 ?end }}
  FILTER NOT EXISTS {{ ?item wdt:P576 ?dissolved }}
  OPTIONAL {{ ?item rdfs:label ?english FILTER(LANG(?english) = "en") }}
  OPTIONAL {{ ?item rdfs:label ?multilingual FILTER(LANG(?multilingual) = "mul") }}
  BIND(COALESCE(?english, ?multilingual) AS ?label)
}}"""


def languages_query(items: Sequence[str]) -> str:
    """Ask for each item's native labels and official languages, as language codes."""
    values = " ".join(f"wd:{item}" for item in items)
    return f"""SELECT ?item ?native ?official WHERE {{
  VALUES ?item {{ {values} }}
  OPTIONAL {{ ?item wdt:P1705 ?nativeLabel BIND(LANG(?nativeLabel) AS ?native) }}
  OPTIONAL {{ ?item wdt:P37/wdt:P424 ?official }}
}}"""


def labels_query(pairs: Sequence[tuple[str, str]]) -> str:
    """Ask for each item's labels in each of the given languages and its multilingual one.

    Each answer names the label's own language, so that build_entries can prefer a
    language's own label to the multilingual one.
    """
    values = " ".join(f"(wd:{item} {json.dumps(language)})" for item, language in pairs)
    return f"""SELECT ?item ?language ?label ?labelLanguage WHERE {{
  VALUES (?item ?language) {{ {values} }}
  ?item rdfs:label ?label .
  BIND(LANG(?label) AS ?labelLanguage)
  FILTER(?labelLanguage = ?language || ?labelLanguage = "mul")
}}"""


def _value(binding: Mapping[str, Mapping[str, str]], name: str) -> str | None:
    cell = binding.get(name)
    return None if cell is None else cell["value"]


def _item(uri: str) -> str:
    item = uri.rsplit("/", 1)[-1]
    if QID.fullmatch(item) is None:
        raise SeedError(f"{uri} is not a Wikidata item")
    return item


def choose_items(
    bindings: Iterable[Mapping[str, Mapping[str, str]]], codes: Sequence[str]
) -> dict[str, tuple[str, str]]:
    """Return each code's Wikidata item and English name.

    Raises:
        SeedError: a code has no current item, or several and no choice is recorded,
            or its item has no English name.
    """
    found: dict[str, dict[str, str | None]] = {}
    for binding in bindings:
        code, uri = _value(binding, "code"), _value(binding, "item")
        if code is None or uri is None:
            continue
        found.setdefault(code, {})[_item(uri)] = _value(binding, "label")
    chosen: dict[str, tuple[str, str]] = {}
    problems: list[str] = []
    for code in codes:
        items = found.get(code, {})
        if code in CHOSEN_ITEMS and CHOSEN_ITEMS[code] in items:
            items = {CHOSEN_ITEMS[code]: items[CHOSEN_ITEMS[code]]}
        if len(items) != 1:
            problems.append(f"{code}: {len(items)} current items ({', '.join(sorted(items))})")
            continue
        [(item, label)] = items.items()
        if not label:
            problems.append(f"{code}: {item} has no English name")
            continue
        chosen[code] = (item, label)
    if problems:
        raise SeedError("; ".join(problems))
    return chosen


def primary(language: str) -> str | None:
    """Return the primary language subtag of a Wikidata language code, if it has one."""
    head = language.split("-", 1)[0].lower()
    return head if LANGUAGE.fullmatch(head) and head not in NOT_LANGUAGES else None


def own_languages(
    bindings: Iterable[Mapping[str, Mapping[str, str]]],
) -> dict[str, list[str]]:
    """Return, for each item, the languages to take its own names in.

    These are the languages of its native labels or, where it has none, its official
    languages, each cut to its primary language subtag.
    """
    native: dict[str, set[str]] = {}
    official: dict[str, set[str]] = {}
    for binding in bindings:
        uri = _value(binding, "item")
        if uri is None:
            continue
        item = _item(uri)
        for name, into in (("native", native), ("official", official)):
            value = _value(binding, name)
            language = None if value is None else primary(value)
            into.setdefault(item, set())
            if language is not None:
                into[item].add(language)
    return {
        item: sorted(native.get(item) or official.get(item) or ())
        for item in set(native) | set(official)
    }


def build_entries(
    chosen: Mapping[str, tuple[str, str]],
    languages: Mapping[str, Sequence[str]],
    labels: Iterable[Mapping[str, Mapping[str, str]]],
) -> list[Entry]:
    """Put the answers of the three queries together, one entry per code, sorted.

    A language's own label wins over the multilingual one.
    """
    own_labels: dict[tuple[str, str], str] = {}
    shared_labels: dict[tuple[str, str], str] = {}
    for binding in labels:
        uri, language, label, label_language = (
            _value(binding, key) for key in ("item", "language", "label", "labelLanguage")
        )
        if uri is None or language is None or not label:
            continue
        into = own_labels if label_language == language else shared_labels
        into[(_item(uri), language)] = label
    names = shared_labels | own_labels
    entries: list[Entry] = []
    for code in sorted(chosen):
        item, english = chosen[code]
        own = tuple(
            Name(language, names[(item, language)])
            for language in languages.get(item, ())
            if (item, language) in names
        )
        entries.append(Entry(code, item, english, own))
    return entries


def seed_document(entries: Sequence[Entry], file_date: str, retrieved: str) -> dict[str, object]:
    """Return what seed.json holds: the sources, when they were read, and the entries."""
    return {
        "schema": SEED_SCHEMA,
        "subtag_registry": {"url": SUBTAG_REGISTRY, "file_date": file_date},
        "wikidata": {"url": SPARQL},
        "retrieved": retrieved,
        "entries": [
            {
                "id": entry.id,
                "wikidata": entry.wikidata,
                "name": entry.name,
                "native_names": [
                    {"language": name.language, "name": name.name} for name in entry.native_names
                ],
            }
            for entry in entries
        ],
    }


def read_seed(path: Path = SEED_FILE) -> list[Entry]:
    """Read the entries kept in seed.json.

    Raises:
        SeedError: the file is not a registry-seed/1 document.
    """
    document = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(document, dict) or document.get("schema") != SEED_SCHEMA:
        raise SeedError(f"{path} is not a {SEED_SCHEMA} document")
    return [
        Entry(
            raw["id"],
            raw["wikidata"],
            raw["name"],
            tuple(Name(name["language"], name["name"]) for name in raw["native_names"]),
        )
        for raw in document["entries"]
    ]


def toml_string(value: str) -> str:
    """Write a TOML basic string. JSON's escapes are all valid TOML escapes."""
    return json.dumps(value, ensure_ascii=False)


def render(entry: Entry) -> str:
    """Write an entry as jurisdiction.toml, laid out as taplo formats it."""
    lines = [HEADER]
    if entry.id in NO_OWN_LAW:
        lines.append(f"# own_law is false: {NO_OWN_LAW_REASON}.")
    lines += [
        'schema = "jurisdiction/1"',
        f"id = {toml_string(entry.id)}",
        f"name = {toml_string(entry.name)}",
    ]
    if entry.native_names:
        lines.append("native_names = [")
        lines += [
            f"  {{ language = {toml_string(name.language)}, name = {toml_string(name.name)} }},"
            for name in entry.native_names
        ]
        lines.append("]")
    else:
        lines.append("native_names = []")
    lines += [
        "aliases = []",
        f"wikidata = {toml_string(entry.wikidata)}",
        f"own_law = {'false' if entry.id in NO_OWN_LAW else 'true'}",
        'calendar = ""',
        "languages = []",
        "relations = []",
        "publishers = []",
        "blocked = []",
        "population = []",
    ]
    return "\n".join(lines) + "\n"


def entry_path(root: Path, code: str) -> Path:
    """Return the registry file of an ISO 3166-1 entry: its code is its folder."""
    if CODE.fullmatch(code) is None:
        raise SeedError(f"'{code}' is not an ISO 3166-1 code")
    return root / WORLD / code / "jurisdiction.toml"


def write_entries(root: Path, entries: Iterable[Entry]) -> tuple[list[str], list[str]]:
    """Write each entry that has no file yet.

    Returns:
        The files written, and the files that exist and were left as they are.
    """
    written: list[str] = []
    kept: list[str] = []
    for entry in entries:
        path = entry_path(root, entry.id)
        relative = path.relative_to(root).as_posix()
        if path.exists():
            kept.append(relative)
            continue
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(render(entry), encoding="utf-8")
        written.append(relative)
    return written, kept


def missing_entries(root: Path, entries: Iterable[Entry]) -> list[str]:
    """Return the codes that have no registry file."""
    return [entry.id for entry in entries if not entry_path(root, entry.id).is_file()]


def _subtag_registry() -> str:
    # The address is the fixed https address above.
    request = urllib.request.Request(SUBTAG_REGISTRY, headers={"User-Agent": CLIENT})
    with urllib.request.urlopen(request, timeout=120) as response:  # noqa: S310
        return str(response.read().decode("utf-8"))


def _sparql(query: str) -> list[dict[str, dict[str, str]]]:
    body = urllib.parse.urlencode({"query": query}).encode("utf-8")
    request = urllib.request.Request(
        SPARQL,
        data=body,
        headers={"Accept": "application/sparql-results+json", "User-Agent": CLIENT},
    )
    # The address is the fixed https address above.
    with urllib.request.urlopen(request, timeout=120) as response:  # noqa: S310
        result = json.load(response)
    bindings = result["results"]["bindings"]
    if not isinstance(bindings, list):
        raise SeedError("the query service did not answer with a list of results")
    return bindings


def fetch(path: Path) -> int:
    """Read both sources and write seed.json; return the number of entries."""
    file_date, records = parse_subtag_registry(_subtag_registry())
    codes = iso_3166_1_codes(records)
    chosen = choose_items(_sparql(items_query(codes)), codes)
    items = sorted({item for item, _ in chosen.values()})
    languages = own_languages(_sparql(languages_query(items)))
    pairs = [(item, language) for item in items for language in languages.get(item, ())]
    entries = build_entries(chosen, languages, _sparql(labels_query(pairs)))
    retrieved = datetime.datetime.now(datetime.UTC).strftime("%Y-%m-%dT%H:%M:%SZ")
    document = seed_document(entries, file_date, retrieved)
    path.write_text(json.dumps(document, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    return len(entries)


def main(argv: list[str] | None = None) -> int:
    """Run the command named on the command line and return the exit status."""
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("command", choices=("fetch", "write", "check"))
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="the repository root")
    arguments = parser.parse_args(argv)
    if arguments.command == "fetch":
        print(f"{fetch(SEED_FILE)} entries written to {SEED_FILE}")
        return 0
    entries = read_seed()
    if arguments.command == "write":
        written, kept = write_entries(arguments.root, entries)
        print(f"{len(written)} entries written, {len(kept)} left as they were")
        return 0
    missing = missing_entries(arguments.root, entries)
    for code in missing:
        print(f"{code}: no {entry_path(Path(), code).as_posix()}")
    return 1 if missing else 0


if __name__ == "__main__":
    sys.exit(main())
