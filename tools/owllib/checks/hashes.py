"""The hash check: each snapshot named is in the pinned mirror and matches its entry.

owl check hash names snapshots by their path in the text mirror, such as
ZZ/wage-act/3@2026-01-01.en.md. First the mirror itself is checked against the pin:
its manifest.json must hash to the pin's manifest_sha256. Then each snapshot named
must be listed in that manifest, and the file read from the mirror must hash to its
entry's file_sha256 and its text to text_sha256, its front matter must give the
entry's fields, and its text must be in the stored form of its normalisation
version. A snapshot whose text was taken down must hold no text, and its front
matter still gives the hash of the text it held. A marker, whose status is
not-held, must hold no text either, and its hash is that of no bytes.

With no snapshot named, only the manifest is checked. The snapshots a cell cites
will be named for it once each cell's citations are exported as data.
"""

from __future__ import annotations

from owllib.checks.base import Context, Outcome, counted, outcome
from owllib.mirror import MirrorError, entry_problems

NAME = "hash"


def snapshot_problems(context: Context, path: str) -> list[str]:
    """Say how one snapshot differs from what the pinned mirror lists."""
    reader = context.mirror()
    try:
        entry = reader.snapshot_entry(path)
    except MirrorError as error:
        return [str(error)]
    if entry is None:
        return ["not in the pinned mirror's manifest"]
    data = reader.source.read(path)
    if data is None:
        return [f"listed in the manifest, but missing from {reader.source.describe()}"]
    return entry_problems(entry, data)


def check(context: Context) -> Outcome:
    """Check the pinned mirror's manifest, then every snapshot named."""
    context.mirror().manifest()
    problems = [
        f"{path}: {problem}"
        for path in context.snapshots
        for problem in snapshot_problems(context, path)
    ]
    count = len(context.snapshots)
    notes = (
        [f"{counted(count, 'snapshot matches', 'snapshots match')} the pinned mirror's manifest"]
        if count
        else ["no snapshot named; the mirror's manifest matches the pin"]
    )
    return outcome(NAME, problems, [] if problems else notes)
