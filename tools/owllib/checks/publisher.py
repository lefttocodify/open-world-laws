"""The publisher check: each text at the pin is its publisher's, at a tier that fits.

No text from a secondary publisher may pass as official. So each snapshot entry in
the pinned text mirror is read against the registry entry of its jurisdiction, as the
change leaves it:

- the host of the entry's url is one of the domains of a publisher that the registry
  lists for the jurisdiction, as the registry writes it: a subdomain is another
  domain;
- the entry's publisher and licence are that publisher's;
- its tier is official or official-transcribed for an official publisher, and
  secondary for a secondary one;
- a text whose tier is secondary, or that a secondary publisher's domain holds, does
  not say that it is authentic.

Every entry is read, whatever the change touches, since a change to a registry entry
or to the pin can leave a text that the mirror holds without its publisher. The text
mirror's own rule is in its schemas/README.md, under "A text from a secondary
publisher". A problem that many snapshots share is said once, with the first few of
them and their number.
"""

from __future__ import annotations

from collections.abc import Mapping, Sequence
from dataclasses import dataclass
from urllib.parse import urlsplit

from owllib import ids
from owllib.checks.base import Context, Outcome, counted, outcome
from owllib.checks.schema import read_toml, tables
from owllib.mirror import SnapshotEntry

NAME = "publisher"
OFFICIAL = "official"
SECONDARY = "secondary"
TIERS: Mapping[str, tuple[str, ...]] = {
    OFFICIAL: ("official", "official-transcribed"),
    SECONDARY: ("secondary",),
}
"""The tiers a snapshot may give, by the tier of the publisher whose domain holds it."""
SHOWN = 3
"""How many of the snapshots that share a problem are named; the rest are counted."""


@dataclass(frozen=True)
class Publisher:
    """A publisher of a jurisdiction, as its registry entry lists it."""

    name: str
    tier: str
    domains: tuple[str, ...]
    licence: str


def listed(entry: Mapping[str, object]) -> list[Publisher]:
    """Return the publishers a registry entry lists, passing over what is not a table."""
    found: list[Publisher] = []
    for item in tables(entry.get("publishers")):
        domains = item.get("domains")
        found.append(
            Publisher(
                name=str(item.get("name", "")),
                tier=str(item.get("tier", "")),
                domains=tuple(domain for domain in domains if isinstance(domain, str))
                if isinstance(domains, list)
                else (),
                licence=str(item.get("licence", "")),
            )
        )
    return found


def quoted(value: object) -> str:
    """Write a value of an entry in quotes, or say that it is empty."""
    return f"'{value}'" if isinstance(value, str) else "empty"


def entry_problems(entry: SnapshotEntry, publishers: Sequence[Publisher]) -> list[str]:
    """Say how a snapshot entry differs from the publisher whose domain its url is on."""
    host = urlsplit(entry.url).hostname
    if not host:
        return [f"its url, {entry.url}, names no host"]
    holders = [publisher for publisher in publishers if host in publisher.domains]
    if not holders:
        return [
            f"its url is on {host}, which is not a domain of a publisher that the registry "
            f"lists for {entry.jurisdiction}"
        ]
    named = entry.fields.get("publisher")
    publisher = next((holder for holder in holders if holder.name == named), holders[0])
    problems: list[str] = []
    if named != publisher.name:
        problems.append(
            f"its publisher is {quoted(named)}, but {host} is a domain of '{publisher.name}'"
        )
    if entry.licence != publisher.licence:
        problems.append(
            f"its licence is {entry.licence}, but the registry lists '{publisher.name}' "
            f"under {publisher.licence}"
        )
    tier = entry.fields.get("tier")
    allowed = TIERS.get(publisher.tier)
    if allowed is None:
        problems.append(
            f"the registry gives '{publisher.name}' the tier {quoted(publisher.tier)}, which "
            "jurisdiction/1 does not have"
        )
    elif tier not in allowed:
        problems.append(
            f"its tier is {quoted(tier)}, but the registry lists '{publisher.name}' as "
            f"{publisher.tier}, whose texts are {' or '.join(allowed)}"
        )
    if SECONDARY in (tier, publisher.tier) and entry.fields.get("authentic") is not False:
        problems.append(
            "it says that it is authentic, but a text from a secondary publisher never is"
        )
    return problems


def said(problem: str, paths: Sequence[str]) -> str:
    """Write a problem after the snapshots that have it, naming at most SHOWN of them."""
    if len(paths) <= SHOWN:
        return f"{', '.join(paths)}: {problem}"
    return f"{', '.join(paths[:SHOWN])} and {len(paths) - SHOWN} more: {problem}"


def check(context: Context) -> Outcome:
    """Read every snapshot entry at the pin against its jurisdiction's registry entry."""
    reader = context.mirror()
    problems: list[str] = []
    found: dict[str, list[str]] = {}
    count = 0
    for part in reader.manifest().jurisdictions:
        jurisdiction = part.jurisdiction
        registry = ids.registry_path(jurisdiction)
        entry = read_toml(context.head_tree, registry)
        if entry is None:
            problems.append(
                f"{jurisdiction}: the pinned mirror holds its texts, but {registry} is missing "
                "or not valid TOML"
            )
            continue
        publishers = listed(entry)
        for snapshot in reader.all_snapshot_entries(jurisdiction):
            count += 1
            for problem in entry_problems(snapshot, publishers):
                found.setdefault(problem, []).append(snapshot.path)
    problems.extend(said(problem, paths) for problem, paths in found.items())
    notes = [
        f"{counted(count, 'snapshot', 'snapshots')} at the pin, each on a domain of its "
        "publisher, with that publisher's licence and a tier that fits it"
    ]
    return outcome(NAME, problems, [] if problems else notes)
