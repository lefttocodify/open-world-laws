"""The quote check: every quote occurs word for word in its snapshot, and is long enough.

Quotes live in three places. A jurisdiction.toml rests each relation on citations
of the law that states it; a cell cites the provisions its answers rest on; and a
jurisdiction's Interactions.lean cites the provision behind each record. Each
citation names a snapshot of the text mirror and quotes it. The check reads the
registry entries the change adds or modifies, and the cells and Interactions.lean
files it touches, or all of them with --all, against the pinned mirror. A change that
moves the pin has all of them read at the new pin, since a quote that the change
leaves alone can fail there: the mirror no longer holds a text it took down. It takes
the quotes in Lean files from the lint's report, never from the files themselves.

A quote is looked for in the matching form of the mirror's contract, owllib.mirror's
`occurs`: both sides in NFC, every run of white space one space, nothing else
folded. It fails when the snapshot it names is not in the pinned mirror; when the
snapshot is a marker, which holds no wording; when the mirror holds no text for it,
because the text was taken down or its licence is restricted, so nothing can confirm
the quote; when it is not in the snapshot's text; and when its matching form has
fewer than MINIMUM characters.

A norm's record, the latest cut entry of its current raw copy, lists what the cut
left out, and why. Where the snapshot is not in the mirror, the failure says what
the record lists of the provision as a whole, of its version from the snapshot's
day, and of a version that gives no day. Where the quote is not in the snapshot's
text, it says what the record lists of another version from the same day, as where
the page listed wordings out of order. Where the snapshot is a marker, it says what
the record lists on the marker's day: what the marker stands for, as the
first-published wording that a correction of errors or a later change reached. The
record changes nothing that may be cited.

A wording whose snapshot gives first_published comes from the official gazette's
first publication, not from a consolidated text, and the mirror holds it until the
provision's next version: a marker or, in a manual import, the wording that an
amending norm printed, which gives first_published too and starts on the day that
norm gives. After the marker of a provision that a correction of errors corrected,
the next version can be a corrected wording: the text first published with the
replacements the correction prints, from the day the correction was published. It
gives first_published too, and the gazette never printed it so. Each shows only that
the publisher's record lists no later change naming the provision until then: a
change by a norm that does not name it is not shown. So the check never calls such a
wording in force: every message that names its snapshot labels it in the words of
owllib.mirror's FIRST_PUBLISHED. And for each one a cell cites, the check gives a
note, which fails nothing, asking the author to say in NOTES.md what the wording
shows and what it does not.

A citation that a version of a cell's rule, or an interaction record, rests on is
also read against the dates the mirror gives, and flagged for a person, never failed:

- when the wording it names was not in force at any time while what rests on it
  holds: it came into force after that ends, or the provision's next version in the
  same language had ended it by the day that starts. Where that next version is a
  marker, the flag says so: from the marker's day until the version after it, the
  mirror holds no wording of the provision;
- when the publisher marked the provision repealed, annulled or spent on the day the
  text was retrieved, and what rests on it still holds on that day or later. A
  marker's status, not-held, is the mirror's and never counts as the provision's;
- when what rests on it holds on the day of a marker of the provision, in the same
  language, and started before that day. The mirror holds no wording of the
  provision from the marker's day until the provision's next version, so what rests
  on it should end the day before. The flag names the first such marker, once for
  each provision that what rests on it cites.

Evidence that there is no rule is exempt from all three, since it may cite a
statement made at any time (owllib.checks.cells.version_citations). A citation of a
marker already fails, and is not flagged as well.
"""

from __future__ import annotations

import datetime
from collections.abc import Mapping

from owllib import lintreport, mirror
from owllib.checks import cells, schema
from owllib.checks.base import Context, Outcome, counted, outcome
from owllib.mirror import SnapshotEntry, SnapshotKey, snapshot_path

NAME = "quote"
FIELDS = ("jurisdiction", "provision", "version", "language", "quote")
MINIMUM = 20
"""The fewest characters a quote's matching form may have. A shorter quote, such as
"five years", could be found in a text that says something else."""
OPEN = "open"
NOT_IN_FORCE = frozenset({"repealed", "annulled", "spent"})
"""The statuses of a provision, as its publisher states them, that say it no longer
has effect: annulled when a court struck it down, spent when its effect is exhausted.
A marker's not-held is not among them: it is the mirror's, not the publisher's."""


def quote_problems(key: SnapshotKey, quote: str, context: Context) -> list[str]:
    """Check that a citation names a snapshot of the pinned mirror, and quotes it.

    Raises:
        MirrorError: the pinned mirror cannot be read.
        PinError: the pin cannot be read.
    """
    problems: list[str] = []
    length = len(mirror.matching_form(quote) or "")
    if length < MINIMUM:
        problems.append(
            f"the quote has {counted(length, 'character', 'characters')}; a quote has at "
            f"least {MINIMUM}, so that it cannot be found in a text by chance"
        )
    path = snapshot_path(key)
    reader = context.mirror()
    entry = reader.find(key)
    if entry is None:
        return [
            *problems,
            f"cites {path}, which the pinned text mirror does not hold"
            + "".join(f"; {said}" for said in reader.left_out_of(key, held=False)),
        ]
    if entry.marker:
        return [
            *problems,
            f"cites {path}, a marker: the pinned text mirror holds no wording of the "
            f"provision {reader.days_not_held(entry)}, so there is nothing to quote"
            + "".join(f"; {said}" for said in reader.stands_for(entry)),
        ]
    if entry.taken_down is not None:
        return [
            *problems,
            f"cites {entry.shown}, whose text was taken down on {entry.taken_down}: the "
            "pinned text mirror keeps only its link and its hashes, so the quote cannot be "
            "checked",
        ]
    if entry.licence_class != OPEN:
        return [
            *problems,
            f"cites {entry.shown}, whose licence is {entry.licence_class}: the pinned text "
            "mirror holds only its link and its hashes, so the quote cannot be checked",
        ]
    text = reader.read_snapshot(path).text.decode("utf-8")
    if not mirror.occurs(quote, text):
        problems.append(
            f"the quote it gives from {entry.shown} is not in that snapshot, word for word, "
            "even with each run of white space read as one space"
            + "".join(f"; {said}" for said in reader.left_out_of(key, held=True))
        )
    return problems


def citation_problems(citation: Mapping[str, object], context: Context) -> list[str]:
    """Check a citation of a registry entry, given as a TOML table.

    Raises:
        MirrorError: the pinned mirror cannot be read.
        PinError: the pin cannot be read.
    """
    key = SnapshotKey(*(str(citation[field]) for field in FIELDS[:-1]))
    return quote_problems(key, str(citation["quote"]), context)


def key_of(citation: lintreport.Citation) -> SnapshotKey:
    """Return the snapshot a citation the lint read names."""
    return SnapshotKey(
        citation.jurisdiction, citation.provision, citation.version, citation.language
    )


def ended(entry: SnapshotEntry, start: str, what: str, context: Context) -> list[str]:
    """Flag a wording that the provision's next version had ended by `start`, if one did.

    A marker ends a wording as any later version does, but holds no wording itself, so
    the flag then says from which day the mirror holds none.

    Raises:
        MirrorError: the pinned mirror cannot be read.
    """
    reader = context.mirror()
    following = reader.next_version(entry)
    if following is None or following.version > start:
        return []
    if following.marker:
        return [
            f"cites {entry.shown}, a wording that a marker ends on {following.version}: the "
            f"pinned text mirror holds no wording of the provision "
            f"{reader.days_not_held(following)}, and {what} starts on {start}"
            + "".join(f"; {said}" for said in reader.stands_for(following))
        ]
    return [
        f"cites {entry.shown}, a wording that a later one replaced on {following.version}, "
        f"by the time {what} starts on {start}"
    ]


def dated(
    citation: lintreport.Citation, holds: lintreport.Period, what: str, context: Context
) -> list[str]:
    """Flag a citation whose wording was not in force while `what`, which rests on it, holds.

    A citation of a marker is not read here: quote_problems fails it.

    Raises:
        MirrorError: the pinned mirror cannot be read.
    """
    key = key_of(citation)
    entry = context.mirror().find(key)
    if entry is None or entry.marker:
        return []
    flags: list[str] = []
    if holds.stop is not None and key.version > holds.stop:
        # A first-published wording is never called in force: the mirror holds it from
        # its version's day, and the record shows no more than FIRST_PUBLISHED says.
        since = "that the mirror holds" if entry.first_published else "in force"
        flags.append(
            f"cites {entry.shown}, a wording {since} from {key.version}, after {what} ends "
            f"on {holds.stop}"
        )
    elif holds.start is not None:
        flags.extend(ended(entry, holds.start, what, context))
    status = entry.fields.get("status")
    retrieved = entry.fields.get("retrieved")
    still = holds.stop is None or (isinstance(retrieved, str) and holds.stop >= retrieved)
    if status in NOT_IN_FORCE and still:
        flags.append(
            f"cites {entry.shown}, which its publisher marked {status} when the text was "
            f"retrieved on {retrieved}, while {what} still holds on that day or later"
        )
    return flags


def day_before(day: str) -> str:
    """Return the day before a date, both written YYYY-MM-DD."""
    return (datetime.date.fromisoformat(day) - datetime.timedelta(days=1)).isoformat()


def marked(
    entry: SnapshotEntry, holds: lintreport.Period, what: str, context: Context
) -> list[str]:
    """Flag the first marker of a cited provision whose day falls while `what` holds.

    Only a marker after the day `what` starts counts: `what` should then end the day
    before it, since the mirror holds no wording of the provision from that day. A
    marker on or before that day is for `ended`, when the wording cited is the one it
    ends.

    Raises:
        MirrorError: the pinned mirror cannot be read.
    """
    reader = context.mirror()
    markers = sorted(
        (
            other
            for other in reader.snapshot_entries(entry.jurisdiction, entry.provision)
            if other.language == entry.language and other.marker and mirror.is_date(other.version)
        ),
        key=lambda other: other.version,
    )
    marker = next(
        (
            other
            for other in markers
            if holds.holds(other.version) and (holds.start is None or holds.start < other.version)
        ),
        None,
    )
    if marker is None:
        return []
    return [
        f"cites {entry.shown}, of a provision with a marker of {marker.version}: the pinned "
        f"text mirror holds no wording of the provision {reader.days_not_held(marker)}, and "
        f"{what} holds on {marker.version}; it should end on {day_before(marker.version)}, "
        "the day before the marker's" + "".join(f"; {said}" for said in reader.stands_for(marker))
    ]


def first_published_notes(cell: lintreport.Cell, context: Context) -> list[str]:
    """Note each first-published wording a cell cites, once, where it first cites it.

    The note fails nothing: it asks the author to say in NOTES.md what the wording
    shows and what it does not.

    Raises:
        MirrorError: the pinned mirror cannot be read.
    """
    reader = context.mirror()
    notes: dict[str, str] = {}
    for citation in cell.citations:
        entry = reader.find(key_of(citation))
        if entry is None or entry.marker or not entry.first_published:
            continue
        notes.setdefault(
            entry.path,
            f"{citation.at.shown()}: cites {entry.shown}, which does not show a change by a "
            "norm that does not name the provision: say in NOTES.md what the wording shows "
            "and what it does not",
        )
    return list(notes.values())


def lean_findings(
    citations: tuple[lintreport.Citation, ...],
    rests: list[tuple[str, lintreport.Period, set[int]]],
    context: Context,
) -> tuple[list[str], list[str]]:
    """Check the citations of one cell or one Interactions.lean, and flag their dates.

    `rests` gives each thing that rests on citations: what it is, when it holds, and
    the citations, by index. A marker of a provision is flagged once for each thing
    that cites it, on its first citation of the provision that is not a marker.

    Raises:
        MirrorError: the pinned mirror cannot be read.
        PinError: the pin cannot be read.
    """
    problems: list[str] = []
    flags: list[str] = []
    for citation in citations:
        problems.extend(
            f"{citation.at.shown()}: {problem}"
            for problem in quote_problems(key_of(citation), citation.quote, context)
        )
    for what, holds, indexes in rests:
        provisions: set[tuple[str, str, str]] = set()
        for index in sorted(indexes):
            citation = citations[index]
            raised = dated(citation, holds, what, context)
            key = key_of(citation)
            entry = context.mirror().find(key)
            provision = (key.jurisdiction, key.provision, key.language)
            if entry is not None and not entry.marker and provision not in provisions:
                provisions.add(provision)
                raised += marked(entry, holds, what, context)
            flags.extend(f"{citation.at.shown()}: {flag}" for flag in raised)
    return problems, list(dict.fromkeys(flags))


def registry_citations(entry: Mapping[str, object]) -> list[Mapping[str, object]]:
    """Return the citations a registry entry rests its relations on.

    A citation without every field is passed over: the schema check reports it.
    """
    found: list[Mapping[str, object]] = []
    for relation in schema.tables(entry.get("relations")):
        found.extend(
            citation
            for citation in schema.tables(relation.get("basis"))
            if all(isinstance(citation.get(field), str) for field in FIELDS)
        )
    return found


def check(context: Context) -> Outcome:
    """Check the quotes of the registry entries, cells and interaction records a change touches.

    With --all, or when the change moves the pin, of every one in the tree.
    """
    problems: list[str] = []
    flags: list[str] = []
    registry = 0
    for path in (path for path in schema.targets(context) if path.endswith("jurisdiction.toml")):
        document = schema.read_toml(context.head_tree, path)
        citations = registry_citations(document) if document is not None else []
        registry += len(citations)
        for citation in citations:
            problems.extend(
                f"{path}: {problem}" for problem in citation_problems(citation, context)
            )
    found, missing = cells.read(context, every=context.moves_pin)
    problems.extend(missing)
    in_cells = 0
    first_published: list[str] = []
    for cell in found:
        in_cells += len(cell.citations)
        rests = [
            ("the version of the rule it supports", version.in_force, used)
            for version, used in cells.version_citations(cell)
        ]
        more, raised = lean_findings(cell.citations, rests, context)
        problems.extend(more)
        flags.extend(raised)
        first_published.extend(first_published_notes(cell, context))
    files, missing = cells.interactions(context, every=context.moves_pin)
    problems.extend(missing)
    in_records = 0
    for item in files:
        in_records += len(item.citations)
        rests = [
            ("the record it supports", record.in_force, set(record.basis))
            for record in item.records
        ]
        more, raised = lean_findings(item.citations, rests, context)
        problems.extend(more)
        flags.extend(raised)
    notes = [
        f"{counted(registry, 'quote', 'quotes')} in the registry, {in_cells} in cells and "
        f"{in_records} in interaction records checked"
        + (", every one, since the change moves the pin" if context.moves_pin else ""),
        *first_published,
    ]
    return outcome(NAME, problems, notes, flags)
