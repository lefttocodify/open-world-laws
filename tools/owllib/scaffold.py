"""Make a new cell's folder, a new review or a new source guide, from templates/.

`owl new-cell` writes the five files of a cell from templates/cell/, `owl review`
writes the three files of a review of a merged cell from templates/review/, and `owl
new-guide` writes a jurisdiction's SOURCES.md from templates/source-guide/. A
template is named after the file it makes, with `.tmpl` added, and each `{{name}}`
in it is replaced by what the registry, the topic module, the cell and the command
line say. A line whose placeholders are all empty is left out, and so is the blank
line it would leave.

What they write is a start, not a cell. Where the law goes, a new cell names
something that nothing declares, such as `writeTheCitation`, and the lint reports
each of those names until the law is written in; its Cases.lean holds no case, and
the cases check says how many it needs. A new review's lists and its Cases.lean are
empty, and the review check says what they need.
"""

from __future__ import annotations

import re
import unicodedata
from collections.abc import Mapping, Sequence
from datetime import date
from pathlib import Path

from owllib import ids, world

TEMPLATES = "templates"
CELL_TEMPLATE = "cell"
GUIDE_TEMPLATE = "source-guide"
REVIEW_TEMPLATE = "review"
REVIEWS = "reviews"
CROSS_READ = "cross-read"
DUAL_MODEL = "dual-model"
SUFFIX = ".tmpl"
GUIDE_FILE = world.GUIDE_FILE
INVENTED = "ZZ"
"""The code the project reserves for invented law: Zedland, and the places in it."""
ABOVE = ("part-of", "territory-of")
"""The relations that put a jurisdiction below another, whose law may speak for it."""

PLACEHOLDER_RE = re.compile(r"\{\{([a-z_]+)\}\}")
BLANK_LINES_RE = re.compile(r"\n{3,}")
TITLE_RE = re.compile(r"^# (?P<title>.+), version [1-9][0-9]*$", re.MULTILINE)
DATE_RE = re.compile(r"[0-9]{4}-[0-9]{2}-[0-9]{2}")
LANGUAGE_RE = re.compile(r"[a-z]{2,3}(?:-[A-Za-z0-9]{1,8})*")
COMMIT_RE = re.compile(r"[0-9a-f]{40}")


class ScaffoldError(Exception):
    """A cell or a source guide that cannot be made, and why."""


def render(template: str, values: Mapping[str, str]) -> str:
    """Fill in a template's placeholders.

    Raises:
        ScaffoldError: a placeholder has no value.
    """
    lines: list[str] = []
    for line in template.splitlines(keepends=True):
        names = PLACEHOLDER_RE.findall(line)
        missing = sorted({name for name in names if name not in values})
        if missing:
            raise ScaffoldError(f"the template has placeholders with no value: {missing}")
        if names and not any(values[name] for name in names):
            continue
        lines.append(PLACEHOLDER_RE.sub(lambda match: values[match[1]], line))
    text = BLANK_LINES_RE.sub("\n\n", "".join(lines))
    return text.rstrip("\n") + "\n" if text.strip() else ""


def possessive(name: str) -> str:
    """Write a name as the owner of something: Zedland's, the Netherlands'."""
    return f"{name}'" if name.endswith("s") else f"{name}'s"


def is_invented(jurisdiction: str) -> bool:
    """Say whether a jurisdiction is Zedland or a place in it, whose law is invented."""
    return jurisdiction == INVENTED or jurisdiction.startswith((f"{INVENTED}-", f"{INVENTED}/"))


def places_above(jurisdiction: str) -> list[str]:
    """Return the jurisdictions that an id names above a place, nearest first.

    `US-WA/seattle` names US-WA and US, `ZZ/harbour` names ZZ, and `ES` none.
    """
    code, _, slug = jurisdiction.partition("/")
    above = [code] if slug else []
    if "-" in code and not code.startswith("INT-"):
        above.append(code.split("-")[0])
    return above


def registry(root: Path, jurisdiction: str) -> dict[str, object]:
    """Return a jurisdiction's registry entry.

    Raises:
        ScaffoldError: the id is not a jurisdiction id, or it is not registered.
        world.WorldError: its entry cannot be read.
    """
    if not ids.is_jurisdiction(jurisdiction):
        raise ScaffoldError(f"'{jurisdiction}' is not a jurisdiction id, such as US-WA/seattle")
    path = root / ids.registry_path(jurisdiction)
    if not path.is_file():
        raise ScaffoldError(f"{jurisdiction} is not in the registry: {path.name} is missing")
    return world.read_toml(path, root)


def name_of(root: Path, jurisdiction: str) -> str:
    """Return a jurisdiction's name from the registry, or its id where it has none."""
    try:
        name = registry(root, jurisdiction).get("name")
    except (ScaffoldError, world.WorldError):
        return jurisdiction
    return name if isinstance(name, str) and name else jurisdiction


def invented(root: Path, jurisdiction: str) -> str:
    """Return the sentence that says a place's law is invented, or "" for a real place."""
    if not is_invented(jurisdiction):
        return ""
    names = [name_of(root, place) for place in (jurisdiction, *places_above(jurisdiction))]
    if len(names) == 1:
        return f"{names[0]} and its law are invented."
    return f"{', '.join(names[:-1])}, {names[-1]} and their law are invented."


def records(entry: Mapping[str, object], field: str) -> list[Mapping[str, object]]:
    """Return the tables of a registry entry's array field, such as its publishers."""
    found = entry.get(field)
    items = found if isinstance(found, list) else []
    return [item for item in items if isinstance(item, Mapping)]


def topic_subject(root: Path, topic: str, version: int) -> str:
    """Return what a topic is about, from its module's title: `annual leave`."""
    text = (root / ids.topic_module(topic, version)).read_text(encoding="utf-8")
    match = TITLE_RE.search(text)
    if match is None:
        return topic
    title = match["title"]
    return title if title[1:2].isupper() else title[:1].lower() + title[1:]


def start_date(text: str) -> date:
    """Read the first day a cell covers, written YYYY-MM-DD.

    Raises:
        ScaffoldError: it is not a date written so.
    """
    try:
        if DATE_RE.fullmatch(text) is None:
            raise ValueError(text)
        return date.fromisoformat(text)
    except ValueError as error:
        raise ScaffoldError(f"'{text}' is not a date written YYYY-MM-DD") from error


def authentic_languages(entry: Mapping[str, object]) -> list[str]:
    """Return the languages a registry entry marks as authentic, in its order."""
    return [
        str(item["language"])
        for item in records(entry, "languages")
        if item.get("authentic") is True and isinstance(item.get("language"), str)
    ]


def fill(root: Path, template: str, values: Mapping[str, str]) -> dict[str, str]:
    """Return each file a template folder makes, by name, filled in.

    Raises:
        ScaffoldError: the folder is missing, or a placeholder has no value.
    """
    folder = root / TEMPLATES / template
    paths = sorted(folder.glob(f"*{SUFFIX}"))
    if not paths:
        raise ScaffoldError(f"{TEMPLATES}/{template}/ holds no template")
    return {
        path.name.removesuffix(SUFFIX): render(path.read_text(encoding="utf-8"), values)
        for path in paths
    }


def write(root: Path, folder: str, files: Mapping[str, str]) -> list[str]:
    """Write files into a folder of the checkout; return their paths, from the root."""
    target = root / folder
    target.mkdir(parents=True, exist_ok=True)
    for name, text in files.items():
        (target / name).write_text(text, encoding="utf-8", newline="\n")
    return [f"{folder}/{name}" for name in files]


def new_cell(root: Path, cell: str, covers_from: str, languages: Sequence[str] = ()) -> list[str]:
    """Write a new cell's five files from the template; return their paths.

    Args:
        root: the checkout.
        cell: the cell id, such as ZZ/harbour:labor.annual-leave.
        covers_from: the first day the cell speaks for, YYYY-MM-DD.
        languages: the languages of the texts the cell cites; by default, the
            languages the registry marks as authentic.

    Raises:
        ScaffoldError: the cell cannot be made, with the reason.
        world.WorldError: the registry or a cell declaration cannot be read.
    """
    try:
        jurisdiction, topic = ids.split_cell(cell)
        folder = ids.cell_folder(cell)
    except ids.IdError as error:
        raise ScaffoldError(str(error)) from error
    if (root / folder).exists():
        raise ScaffoldError(f"{folder}/ is there already")
    found = world.read(root)
    place = ids.jurisdiction_folder(jurisdiction)
    if found.must_open(cell) and jurisdiction not in found.guides:
        raise ScaffoldError(
            f"{jurisdiction} has no source guide, {place}/{GUIDE_FILE}; it comes first, in a "
            f"pull request of its own: owl new-guide {jurisdiction}"
        )
    refusal = found.refusal(cell)
    if refusal is not None:
        raise ScaffoldError(refusal)
    start = start_date(covers_from)
    entry = registry(root, jurisdiction)
    tags = list(languages) or authentic_languages(entry)
    wrong = [tag for tag in tags if LANGUAGE_RE.fullmatch(tag) is None]
    if wrong:
        raise ScaffoldError(f"not language tags, such as en or pt-BR: {wrong}")
    if not tags:
        raise ScaffoldError(
            f"{ids.registry_path(jurisdiction)} marks no language as authentic; name the "
            "languages of the texts the cell cites with --language"
        )
    version = found.topics[topic]
    name = name_of(root, jurisdiction)
    values = {
        "cell": cell,
        "jurisdiction": jurisdiction,
        "topic": topic,
        "topic_version": str(version),
        "topic_module": ids.topic_module(topic, version).removesuffix(".lean").replace("/", "."),
        "namespace": folder.replace("/", "."),
        "owner": possessive(name),
        "subject": topic_subject(root, topic, version),
        "covers_from": start.isoformat(),
        "year": str(start.year),
        "month": str(start.month),
        "day": str(start.day),
        "languages": ", ".join(f'"{tag}"' for tag in dict.fromkeys(tags)),
        "invented": invented(root, jurisdiction),
    }
    return write(root, folder, fill(root, CELL_TEMPLATE, values))


def toml_string(text: str) -> str:
    """Write a string as a TOML basic string, quoted, with what needs it escaped."""
    escaped = "".join(
        "\\" + character
        if character in '"\\'
        else f"\\u{ord(character):04X}"
        if unicodedata.category(character) == "Cc"
        else character
        for character in text
    )
    return f'"{escaped}"'


def new_review(  # noqa: PLR0913  (each is one field of the review's record)
    root: Path,
    cell: str,
    assignment: int,
    model: str,
    commit: str,
    *,
    dual_model: bool = False,
) -> list[str]:
    """Write a new review's three files from the template; return their paths.

    Args:
        root: the checkout.
        cell: the id of the merged cell read, such as ZZ:labor.minimum-wage.
        assignment: the number of the issue that assigned the reading.
        model: the model that does the reading.
        commit: the commit of main at which the cell is read.
        dual_model: whether the reading is a dual-model one, from the account of a writer
            of the cell, rather than a cross-read.

    Raises:
        ScaffoldError: the review cannot be made, with the reason.
        world.WorldError: the registry or the cell's declaration cannot be read.
    """
    try:
        jurisdiction, topic = ids.split_cell(cell)
        folder = ids.cell_folder(cell)
    except ids.IdError as error:
        raise ScaffoldError(str(error)) from error
    declared = root / folder / ids.CELL_FILE
    if not declared.is_file():
        raise ScaffoldError(f"{cell} is not a merged cell: {folder}/{ids.CELL_FILE} is missing")
    if assignment < 1:
        raise ScaffoldError(f"the assignment is the number of an issue, not {assignment}")
    if not model.strip():
        raise ScaffoldError("name the model that does the reading, with --model")
    if COMMIT_RE.fullmatch(commit) is None:
        raise ScaffoldError(f"'{commit}' is not a commit, 40 hexadecimal characters")
    review = f"{folder}/{REVIEWS}/{assignment}"
    if (root / review).exists():
        raise ScaffoldError(f"{review}/ is there already")
    version = world.read_toml(declared, root).get("topic_version")
    if not isinstance(version, int) or isinstance(version, bool):
        raise ScaffoldError(f"{folder}/{ids.CELL_FILE} gives no topic_version")
    values = {
        "cell": cell,
        "assignment": str(assignment),
        "kind": DUAL_MODEL if dual_model else CROSS_READ,
        "model": toml_string(model.strip()),
        "commit": commit,
        "namespace": folder.replace("/", "."),
        "topic_module": ids.topic_module(topic, version).removesuffix(".lean").replace("/", "."),
        "owner": possessive(name_of(root, jurisdiction)),
        "subject": topic_subject(root, topic, version),
        "invented": invented(root, jurisdiction),
    }
    return write(root, review, fill(root, REVIEW_TEMPLATE, values))


def publisher_lines(entry: Mapping[str, object]) -> str:
    """Return one line for each publisher a registry entry lists, or "" for none."""
    lines = []
    for publisher in records(entry, "publishers"):
        domains = publisher.get("domains")
        written = [f"`{domain}`" for domain in domains] if isinstance(domains, list) else []
        at = f", at {' and '.join(written)}" if written else ""
        lines.append(
            f"- {publisher.get('name')}, {publisher.get('tier')}{at}, under the licence "
            f"`{publisher.get('licence')}`."
        )
    return "\n".join(lines)


def language_lines(entry: Mapping[str, object]) -> str:
    """Return one line for each language a registry entry lists, or "" for none."""
    return "\n".join(
        f"- `{item.get('language')}`: {'authentic' if item.get('authentic') else 'not authentic'}."
        for item in records(entry, "languages")
    )


def relation_sections(root: Path, entry: Mapping[str, object], place: str) -> str:
    """Return a section for each jurisdiction a registry entry is below, or ""."""
    sections = []
    for relation in records(entry, "relations"):
        other = relation.get("jurisdiction")
        if relation.get("relation") not in ABOVE or not isinstance(other, str):
            continue
        sections.append(
            f"## Relation to {name_of(root, other)}\n\n"
            f"Write which of {possessive(name_of(root, other))} texts leave a topic to "
            f"{place}, set a floor or a ceiling for its rules, or displace them, and the "
            "provision that says so."
        )
    return "\n\n".join(sections)


def new_guide(root: Path, jurisdiction: str) -> list[str]:
    """Write a jurisdiction's source guide from the template; return its path.

    Raises:
        ScaffoldError: the guide cannot be made, with the reason.
        world.WorldError: the registry entry cannot be read.
    """
    entry = registry(root, jurisdiction)
    if entry.get("own_law") is not True:
        raise ScaffoldError(
            f"{jurisdiction} has no law of its own, so it has no cells and needs no source guide"
        )
    folder = ids.jurisdiction_folder(jurisdiction)
    if (root / folder / GUIDE_FILE).exists():
        raise ScaffoldError(f"{folder}/{GUIDE_FILE} is there already")
    name = name_of(root, jurisdiction)
    calendar = entry.get("calendar")
    values = {
        "jurisdiction": jurisdiction,
        "place": name,
        "owner": possessive(name),
        "invented": invented(root, jurisdiction),
        "publishers": publisher_lines(entry),
        "languages": language_lines(entry),
        "calendar": calendar if isinstance(calendar, str) and calendar else "",
        "relations": relation_sections(root, entry, name),
    }
    return write(root, folder, fill(root, GUIDE_TEMPLATE, values))
