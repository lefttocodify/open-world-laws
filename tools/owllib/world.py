"""What a checkout says about the world: jurisdictions, topics and merged cells.

Claims and `owl next` read this from a checkout of main. A cell can be claimed when
its jurisdiction is registered, has law of its own, has a source guide, SOURCES.md
in its folder, and at least one publisher in its jurisdiction.toml, and is not
blocked for the topic, its topic is defined in OWL/Topics/, and it has not merged: a
cell whose cell.toml is on main is merged, and a refresh or an amendment changes it
from then on. A place with law of its own that lacks the guide or the publisher must
be opened first, as skills/open-country/SKILL.md says: the text mirror imports only
from a recorded publisher, so until then nobody can write the place's cells, and
none of them can be claimed. A topic is defined by its newest file
OWL/Topics/<Domain>/<Subject>/V<n>.lean, and its id is read back from the folders:
Gov/HeadOfState/TermLimit is gov.head-of-state.term-limit.
"""

from __future__ import annotations

import re
import tomllib
from collections.abc import Mapping, Sequence
from dataclasses import dataclass
from pathlib import Path

from owllib import ids

GUIDE_FILE = "SOURCES.md"
OPENING = "skills/open-country/SKILL.md"
"""The skill that opens a place, so that its cells can be written."""
VERSION_RE = re.compile(r"V([1-9][0-9]*)\.lean")
WORD_RE = re.compile(r"[A-Z][a-z0-9]*")
EVERY_TOPIC = "*"


class WorldError(Exception):
    """A registry entry or a cell declaration on main that cannot be read."""


@dataclass(frozen=True)
class Jurisdiction:
    """What the registry says about a jurisdiction, as far as claims need it."""

    id: str
    own_law: bool
    has_publisher: bool
    """Whether its entry records a publisher of its law."""
    blocked: Mapping[str, str]
    """The reason each blocked topic is blocked; `*` blocks every topic."""

    def block(self, topic: str) -> str | None:
        """Return why a topic is blocked here, or None when it is not."""
        return self.blocked.get(topic) or self.blocked.get(EVERY_TOPIC)


@dataclass(frozen=True)
class World:
    """The registered jurisdictions, the defined topics and the merged cells."""

    jurisdictions: Mapping[str, Jurisdiction]
    topics: Mapping[str, int]
    """Each topic id, with its newest version."""
    merged: frozenset[str]
    guides: frozenset[str]
    """The jurisdictions with a source guide, SOURCES.md, in their folder."""

    def refusal(self, cell: str) -> str | None:
        """Say why a cell cannot be claimed, or return None when it can."""
        try:
            jurisdiction, topic = ids.split_cell(cell)
        except ids.IdError:
            return f"'{cell}' is not a cell id, such as JP:labor.minimum-wage"
        if topic not in self.topics:
            return f"{topic} is not a topic defined in {ids.TOPICS}/"
        if cell in self.merged:
            return f"{cell} has merged; a refresh or an amendment changes it from now on"
        return self.place_refusal(jurisdiction, topic)

    def place_refusal(self, jurisdiction: str, topic: str) -> str | None:
        """Say why a jurisdiction has no cell on a topic to claim, or return None."""
        entry = self.jurisdictions.get(jurisdiction)
        if entry is None:
            return f"{jurisdiction} is not in the registry"
        if not entry.own_law:
            return f"{jurisdiction} has no law of its own, so it has no cells"
        missing = self.unopened(jurisdiction)
        if missing is not None:
            return missing
        reason = entry.block(topic)
        return None if reason is None else f"{jurisdiction}:{topic} is blocked: {reason}"

    def unopened(self, jurisdiction: str) -> str | None:
        """Say why a place with law of its own must be opened first, or return None."""
        entry = self.jurisdictions.get(jurisdiction)
        if entry is None or not entry.own_law:
            return None
        if jurisdiction not in self.guides:
            return (
                f"{jurisdiction} has no source guide yet, so nobody can write its cells: it must "
                "be opened first"
            )
        if not entry.has_publisher:
            return (
                f"{jurisdiction} has a source guide but no publisher in "
                f"{ids.registry_path(jurisdiction)} yet, so nobody can write its cells: a "
                "maintainer records one once the guide is reviewed"
            )
        return None

    def must_open(self, cell: str) -> bool:
        """Say whether a cell is refused because its place must be opened first."""
        try:
            jurisdiction, topic = ids.split_cell(cell)
        except ids.IdError:
            return False
        named = topic in self.topics and cell not in self.merged
        return named and self.unopened(jurisdiction) is not None

    def unopened_places(self, jurisdiction: str | None = None) -> list[str]:
        """Return the places that must be opened first: a jurisdiction and those below it."""
        return sorted(
            place
            for place in self.jurisdictions
            if _within(place, jurisdiction) and self.unopened(place) is not None
        )

    def open_cells(self, jurisdiction: str | None = None, topic: str | None = None) -> list[str]:
        """Return the cells that can be claimed, a place's own before those below it.

        With a jurisdiction, only it and the places below it are listed; with a
        topic, only that topic. Within that, cells come in the order of their ids.
        """
        places = sorted(
            (place for place in self.jurisdictions if _within(place, jurisdiction)),
            key=lambda place: (place != jurisdiction, place),
        )
        topics = sorted(name for name in self.topics if topic is None or name == topic)
        return [
            cell
            for place in places
            for name in topics
            if self.refusal(cell := f"{place}:{name}") is None
        ]


def _within(place: str, jurisdiction: str | None) -> bool:
    """Say whether a place is a jurisdiction or below it."""
    if jurisdiction is None:
        return True
    return place == jurisdiction or place.startswith((f"{jurisdiction}-", f"{jurisdiction}/"))


def topic_id(folders: Sequence[str]) -> str:
    """Read a topic id back from its folders: [Gov, HeadOfState] is gov.head-of-state."""
    return ".".join("-".join(word.lower() for word in WORD_RE.findall(f)) for f in folders)


def read_toml(path: Path, root: Path) -> dict[str, object]:
    """Read a TOML file of the checkout.

    Raises:
        WorldError: it cannot be read.
    """
    try:
        return tomllib.loads(path.read_text(encoding="utf-8"))
    except (OSError, UnicodeDecodeError, tomllib.TOMLDecodeError) as error:
        raise WorldError(f"cannot read {path.relative_to(root).as_posix()}: {error}") from error


def jurisdiction_from(entry: Mapping[str, object], where: str) -> Jurisdiction:
    """Return the parts of a registry entry that claims need.

    Raises:
        WorldError: the entry does not have them in the form of jurisdiction/1.
    """
    identifier, own_law, blocked = entry.get("id"), entry.get("own_law"), entry.get("blocked")
    if not isinstance(identifier, str) or not isinstance(own_law, bool):
        raise WorldError(f"{where} has no id or own_law in the form of jurisdiction/1")
    reasons: dict[str, str] = {}
    for block in blocked if isinstance(blocked, list) else []:
        topic = block.get("topic") if isinstance(block, dict) else None
        reason = block.get("reason") if isinstance(block, dict) else None
        if not isinstance(topic, str) or not isinstance(reason, str):
            raise WorldError(f"{where} has a block that is not in the form of jurisdiction/1")
        reasons[topic] = reason
    return Jurisdiction(identifier, own_law, bool(entry.get("publishers")), reasons)


def read(root: Path) -> World:
    """Read the world from a checkout.

    Raises:
        WorldError: a registry entry or a cell declaration cannot be read.
    """
    world = root / ids.WORLD
    jurisdictions: dict[str, Jurisdiction] = {}
    guides: set[str] = set()
    for path in sorted(world.rglob(ids.REGISTRY_FILE)):
        where = path.relative_to(root).as_posix()
        jurisdiction = jurisdiction_from(read_toml(path, root), where)
        jurisdictions[jurisdiction.id] = jurisdiction
        if (path.parent / GUIDE_FILE).is_file():
            guides.add(jurisdiction.id)
    merged: set[str] = set()
    for path in sorted(world.rglob(f"{ids.CELLS}/*/{ids.CELL_FILE}")):
        cell = read_toml(path, root).get("id")
        if not isinstance(cell, str):
            raise WorldError(f"{path.relative_to(root).as_posix()} has no cell id")
        merged.add(cell)
    topics: dict[str, int] = {}
    for path in sorted((root / ids.TOPICS).rglob("V*.lean")):
        match = VERSION_RE.fullmatch(path.name)
        folders = path.parent.relative_to(root / ids.TOPICS).parts
        topic = topic_id(folders)
        if match is None or not ids.is_topic(topic):
            continue
        version = int(match[1])
        if ids.topic_module(topic, version) == path.relative_to(root).as_posix():
            topics[topic] = max(version, topics.get(topic, 0))
    return World(jurisdictions, topics, frozenset(merged), frozenset(guides))
