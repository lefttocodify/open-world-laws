"""owl request-source: the text mirror's form for a source, filled in.

Law text comes into the text mirror when someone asks for it with the mirror's
form, and a snapshot's link must be on a domain of one of the jurisdiction's
approved publishers, as its entry in the registry lists them. So a request is
checked against the registry first: the jurisdiction is registered, it has
approved publishers, and the link is an https address on one of their domains.
Then the address of the form is built with each field filled in. The person reads
the form, completes it and sends it; its last box, that they looked for the text
in the mirror's manifest, is theirs to tick.
"""

from __future__ import annotations

import tomllib
import urllib.parse
from collections.abc import Sequence
from dataclasses import dataclass
from pathlib import Path

from owllib import ids

FORM = "request-source.yml"
TITLE = "Source: "


class RequestError(Exception):
    """A request for a source that cannot be made as it stands."""


@dataclass(frozen=True)
class Publisher:
    """An approved publisher of a jurisdiction, as its registry entry lists it."""

    name: str
    domains: tuple[str, ...]


@dataclass(frozen=True)
class Request:
    """What the form asks for, in the order it asks."""

    jurisdiction: str
    link: str
    norm: str = ""
    provisions: str = ""
    why: str = ""

    @property
    def title(self) -> str:
        """Return the issue's title: the jurisdiction id and the norm, after the prefix."""
        return f"{TITLE}{self.jurisdiction}" + (f", {self.norm}" if self.norm else "")


def publishers(root: Path, jurisdiction: str) -> list[Publisher]:
    """Return the approved publishers of a registered jurisdiction.

    Raises:
        RequestError: the id is not a registered jurisdiction, its entry cannot
            be read, or it has no law of its own.
    """
    if not ids.is_jurisdiction(jurisdiction):
        raise RequestError(
            f"'{jurisdiction}' is not a jurisdiction id, such as ES, ES-CT or US-WA/seattle"
        )
    relative = ids.registry_path(jurisdiction)
    path = root / relative
    if not path.is_file():
        raise RequestError(f"{jurisdiction} is not in the registry: there is no {relative}")
    try:
        entry = tomllib.loads(path.read_text(encoding="utf-8"))
    except (OSError, UnicodeDecodeError, tomllib.TOMLDecodeError) as error:
        raise RequestError(f"cannot read {relative}: {error}") from error
    if entry.get("own_law") is False:
        raise RequestError(
            f"{jurisdiction} has no law of its own in the registry (own_law is false), "
            "so the mirror holds no text for it"
        )
    listed = entry.get("publishers", [])
    found: list[Publisher] = []
    for item in listed if isinstance(listed, list) else [listed]:
        name = item.get("name") if isinstance(item, dict) else None
        domains = item.get("domains") if isinstance(item, dict) else None
        if (
            not isinstance(name, str)
            or not isinstance(domains, list)
            or not all(isinstance(domain, str) for domain in domains)
        ):
            raise RequestError(f"{relative} has a publisher that does not follow jurisdiction/1")
        found.append(Publisher(name, tuple(domains)))
    return found


def check_link(link: str, jurisdiction: str, approved: Sequence[Publisher]) -> None:
    """Check that a link is an https address on a domain of an approved publisher.

    Raises:
        RequestError: the link is not one the mirror can import from.
    """
    if not approved:
        raise RequestError(
            f"{jurisdiction} has no approved publisher yet. Its publishers are named in a "
            "source guide first, and the mirror imports only from their pages."
        )
    if any(character.isspace() or not character.isprintable() for character in link):
        raise RequestError("the link has a space or a control character in it")
    parts = urllib.parse.urlsplit(link)
    try:
        port = parts.port
    except ValueError as error:
        raise RequestError(f"the link is not a valid address: {error}") from error
    if parts.scheme != "https" or not parts.hostname:
        raise RequestError(f"the link must be an https address, not '{link}'")
    if parts.username is not None or parts.password is not None or port is not None:
        raise RequestError("the link must name the publisher's page alone: no user and no port")
    host = parts.hostname
    if not any(host in publisher.domains for publisher in approved):
        listing = "; ".join(f"{p.name}: {', '.join(p.domains)}" for p in approved)
        raise RequestError(
            f"the link is on {host}, which is not a domain of an approved publisher of "
            f"{jurisdiction} ({listing}). A new publisher is approved in a source guide first."
        )


def form_address(repo: str, request: Request) -> str:
    """Return the address of the mirror's form, with the fields of the request filled in."""
    fields = {
        "template": FORM,
        "title": request.title,
        "jurisdiction": request.jurisdiction,
        "link": request.link,
        "provisions": request.provisions,
        "why": request.why,
    }
    query = urllib.parse.urlencode(
        {key: value for key, value in fields.items() if value}, quote_via=urllib.parse.quote
    )
    return f"https://github.com/{repo}/issues/new?{query}"
