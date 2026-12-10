"""The project's identifiers, and the paths they map to.

A jurisdiction id is an ISO 3166-1 code such as `ES`; an ISO 3166-2 code such as
`US-WA`; either of those, a slash and a lowercase slug for a place below it, such
as `US-WA/seattle`; or `INT-` and a slug, for a supranational body other than
`EU`. A topic id is lowercase and dotted, such as `labor.minimum-wage`, and a cell
id joins the two with a colon: `US-WA:labor.minimum-wage`.

Each jurisdiction has a folder under OWL/World/. Codes are written as they are,
the hyphen of an ISO 3166-2 code and the slash before a slug start a new folder,
slugs are written in upper camel case, and a folder name that would start with a
digit gets the prefix N: `JP-13` is OWL/World/JP/N13/, `US-WA/seattle` is
OWL/World/US/WA/Seattle/ and `INT-ohada` is OWL/World/INT/Ohada/. A cell lives in
the Cells folder of its jurisdiction, in a folder named after its topic in upper
camel case: OWL/World/US/WA/Cells/LaborMinimumWage/.
"""

from __future__ import annotations

import re

SLUG = r"[a-z0-9]+(?:-[a-z0-9]+)*"
CODE = r"[A-Z]{2}(?:-[A-Z0-9]{1,3})?"
JURISDICTION = rf"(?:{CODE}(?:/{SLUG})?|INT-{SLUG})"
TOPIC = r"[a-z][a-z0-9-]*(?:\.[a-z][a-z0-9-]*){1,2}"

JURISDICTION_RE = re.compile(JURISDICTION)
TOPIC_RE = re.compile(TOPIC)
CELL_RE = re.compile(rf"(?P<jurisdiction>{JURISDICTION}):(?P<topic>{TOPIC})")

WORLD = "OWL/World"
TOPICS = "OWL/Topics"
CELLS = "Cells"
REGISTRY_FILE = "jurisdiction.toml"
CELL_FILE = "cell.toml"


class IdError(ValueError):
    """An identifier that breaks the rules above."""


def is_jurisdiction(text: str) -> bool:
    """Say whether a string is a jurisdiction id."""
    return JURISDICTION_RE.fullmatch(text) is not None


def is_topic(text: str) -> bool:
    """Say whether a string is a topic id."""
    return TOPIC_RE.fullmatch(text) is not None


def split_cell(cell: str) -> tuple[str, str]:
    """Return the jurisdiction id and the topic id of a cell id.

    Raises:
        IdError: the string is not a cell id.
    """
    match = CELL_RE.fullmatch(cell)
    if match is None:
        raise IdError(f"'{cell}' is not a cell id, such as ZZ:labor.minimum-wage")
    return match["jurisdiction"], match["topic"]


def upper_camel(slug: str) -> str:
    """Write a slug or a topic id in upper camel case: `minimum-wage` is `MinimumWage`."""
    return "".join(part[:1].upper() + part[1:] for part in re.split(r"[.-]", slug) if part)


def _folder_name(segment: str) -> str:
    """Return a folder name, with the prefix N if it would start with a digit."""
    return f"N{segment}" if segment[:1].isdigit() else segment


def jurisdiction_folder(jurisdiction: str) -> str:
    """Return the folder of a jurisdiction, relative to the repository root.

    Raises:
        IdError: the string is not a jurisdiction id.
    """
    if not is_jurisdiction(jurisdiction):
        raise IdError(f"'{jurisdiction}' is not a jurisdiction id")
    if jurisdiction.startswith("INT-"):
        segments = ["INT", upper_camel(jurisdiction.removeprefix("INT-"))]
    else:
        code, _, slug = jurisdiction.partition("/")
        segments = code.split("-")
        if slug:
            segments.append(upper_camel(slug))
    return "/".join([WORLD, *(_folder_name(segment) for segment in segments)])


def registry_path(jurisdiction: str) -> str:
    """Return the path of a jurisdiction's registry entry, its jurisdiction.toml."""
    return f"{jurisdiction_folder(jurisdiction)}/{REGISTRY_FILE}"


def cell_folder(cell: str) -> str:
    """Return the folder of a cell, relative to the repository root.

    Raises:
        IdError: the string is not a cell id.
    """
    jurisdiction, topic = split_cell(cell)
    return f"{jurisdiction_folder(jurisdiction)}/{CELLS}/{upper_camel(topic)}"


def topic_module(topic: str, version: int) -> str:
    """Return the Lean file that defines one version of a topic.

    `labor.minimum-wage` version 1 is OWL/Topics/Labor/MinimumWage/V1.lean.

    Raises:
        IdError: the topic id or the version is not valid.
    """
    if not is_topic(topic) or version < 1:
        raise IdError(f"'{topic}' version {version} is not a topic version")
    folders = "/".join(upper_camel(part) for part in topic.split("."))
    return f"{TOPICS}/{folders}/V{version}.lean"


def mirror_folder(jurisdiction: str) -> str:
    """Return the folder of the text mirror that holds a jurisdiction's snapshots.

    It is the id with two hyphens in place of its slash: `ZZ/harbour` is ZZ--harbour.

    Raises:
        IdError: the string is not a jurisdiction id.
    """
    if not is_jurisdiction(jurisdiction):
        raise IdError(f"'{jurisdiction}' is not a jurisdiction id")
    return jurisdiction.replace("/", "--")
