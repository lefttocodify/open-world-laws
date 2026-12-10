"""The quote check: every quote occurs word for word in its snapshot.

Quotes live in two places. A jurisdiction.toml rests each relation on citations of
the law that states it, and each citation names a snapshot of the text mirror and
quotes it. The check reads those now, in each jurisdiction.toml the change adds or
modifies, or in every one with --all, against the pinned mirror. A citation of a
snapshot whose text was taken down fails: the mirror keeps only its link and its
hashes, so nothing can confirm the quote.

The quotes in a cell's Lean files reach the check through the export of each
cell's citations as data, which comes with the lint. Until then, a change that
touches a cell is reported as not built for its quotes, so it never passes, and
never merges by itself, for want of a check.
"""

from __future__ import annotations

from collections.abc import Mapping

from owllib import ids
from owllib.checks import schema
from owllib.checks.base import NOT_BUILT, Context, Outcome, counted, outcome
from owllib.checks.scope import cell_of
from owllib.mirror import SnapshotKey, snapshot_path

NAME = "quote"
WAITS_FOR = "the export of each cell's citations as data, which comes with the lint"
FIELDS = ("jurisdiction", "provision", "version", "language", "quote")


def citation_problems(citation: Mapping[str, object], context: Context) -> list[str]:
    """Check that a citation names a snapshot of the pinned mirror, and quotes it.

    Raises:
        MirrorError: the pinned mirror cannot be read.
        PinError: the pin cannot be read.
    """
    key = SnapshotKey(*(str(citation[field]) for field in FIELDS[:-1]))
    path = snapshot_path(key)
    reader = context.mirror()
    entry = reader.find(key)
    if entry is None:
        return [f"cites {path}, which the pinned text mirror does not hold"]
    if entry.taken_down is not None:
        return [
            f"cites {path}, whose text was taken down on {entry.taken_down}: the pinned "
            "text mirror keeps only its link and its hashes, so the quote cannot be checked"
        ]
    text = reader.read_snapshot(path).text.decode("utf-8")
    if str(citation["quote"]) not in text:
        return [f"the quote it gives from {path} is not in that snapshot, word for word"]
    return []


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


def touches_cells(context: Context) -> bool:
    """Say whether the change, or with --all the tree, holds a cell."""
    if context.everything:
        return any(path.endswith(f"/{ids.CELL_FILE}") for path in context.head_tree.entries)
    return any(cell_of(change.path) is not None for change in context.changes)


def check(context: Context) -> Outcome:
    """Check the quotes of the registry entries a change touches, or of all of them."""
    entries = [path for path in schema.targets(context) if path.endswith(ids.REGISTRY_FILE)]
    problems: list[str] = []
    quotes = 0
    for path in entries:
        document = schema.read_toml(context.head_tree, path)
        citations = registry_citations(document) if document is not None else []
        quotes += len(citations)
        for citation in citations:
            problems.extend(
                f"{path}: {problem}" for problem in citation_problems(citation, context)
            )
    checked = f"{counted(quotes, 'quote', 'quotes')} in the registry checked"
    if problems:
        return outcome(NAME, problems)
    if touches_cells(context):
        return Outcome(
            NAME, NOT_BUILT, notes=(checked, f"the quotes in cells wait for {WAITS_FOR}")
        )
    return outcome(NAME, [], [checked])
