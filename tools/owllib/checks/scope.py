"""The scope check: a pull request changes only what its kind allows.

Each kind of pull request has a template in .github/PULL_REQUEST_TEMPLATE/, whose
first heading names it, and may change only these paths:

    source guide        a jurisdiction's SOURCES.md, and the publishers of its
                        jurisdiction.toml
    cell                one new cell's folder
    review              one new folder in a merged cell's reviews/
    refresh, amendment  one merged cell's folder; in its reviews/, only the
                        Cases.lean and review.toml of a merged review, to move a
                        case that no longer holds to superseded and to add a new
                        field of Local to its literals of Local
    interaction record  a jurisdiction's Interactions.lean
    jurisdiction entry  one new jurisdiction.toml, below a jurisdiction that exists
    finding, query      files in OWL/Queries/
    proposal            one new file in rfcs/

A maintenance pull request, of no listed kind, may change anything, and
maintainers review it: a change to Core, the tools, CI or policy comes this way.
Every other kind changes plain, regular files only: no symbolic link, submodule,
executable or hidden file, and no path outside the characters below.
"""

from __future__ import annotations

import re
import tomllib
from collections.abc import Callable, Sequence
from dataclasses import dataclass

from owllib import ids
from owllib.checks.base import Context, Outcome, outcome
from owllib.gitdata import REGULAR, Change, Tree

NAME = "scope"
SAFE_PATH_RE = re.compile(r"[A-Za-z0-9][A-Za-z0-9._@+-]*(?:/[A-Za-z0-9][A-Za-z0-9._@+-]*)*")
WORLD_PREFIX = f"{ids.WORLD}/"
QUERIES_PREFIX = "OWL/Queries/"
PROPOSAL_RE = re.compile(r"rfcs/[a-z0-9][a-z0-9-]*\.md")
SOURCES = "SOURCES.md"
INTERACTIONS = "Interactions.lean"
REVIEWS = "reviews"
JURISDICTION_FILES = (ids.REGISTRY_FILE, SOURCES, INTERACTIONS)
# OWL/World/<code>: the shortest path of a jurisdiction folder, in segments.
TOP_LEVEL_DEPTH = 3
# reviews/<review>/<file>: the shortest path of a file in a review, inside its cell.
REVIEW_DEPTH = 3
SUPERSEDING_FILES = ("Cases.lean", "review.toml")
"""The files of a merged review that a refresh or an amendment changes, to move a case that
no longer holds out of its Cases.lean and into superseded in its review.toml, and to add a new
field of Local to the literals of Local in its Cases.lean."""

Rules = Callable[[Sequence[Change], Tree, Tree], list[str]]


LISTED = 8


def shown(path: str) -> str:
    """Write a path so that any character that is not plain ASCII shows as an escape."""
    return ascii(path)[1:-1]


def listing(paths: Sequence[str]) -> str:
    """Join paths for a message, naming the first few and counting the rest."""
    named = ", ".join(paths[:LISTED])
    return f"{named} and {len(paths) - LISTED} more" if len(paths) > LISTED else named


def cell_of(path: str) -> tuple[str, str] | None:
    """Return the cell folder a path is in, and the path inside it, or None."""
    if not path.startswith(WORLD_PREFIX):
        return None
    parts = path.split("/")
    if ids.CELLS not in parts[TOP_LEVEL_DEPTH:]:
        return None
    index = parts.index(ids.CELLS, TOP_LEVEL_DEPTH)
    if len(parts) < index + 3:
        return None
    return "/".join(parts[: index + 2]), "/".join(parts[index + 2 :])


def jurisdiction_file(path: str) -> tuple[str, str] | None:
    """Return the jurisdiction folder of one of its own files, and the file's name."""
    folder, _, name = path.rpartition("/")
    segments = folder.split("/")
    if (
        not path.startswith(WORLD_PREFIX)
        or name not in JURISDICTION_FILES
        or len(segments) < TOP_LEVEL_DEPTH
        or ids.CELLS in segments
    ):
        return None
    return folder, name


def outside(changes: Sequence[Change], inside: Callable[[str], bool]) -> list[str]:
    """Return the changed paths that a kind does not allow."""
    return [shown(change.path) for change in changes if not inside(change.path)]


def toml_versions(path: str, base: Tree, head: Tree) -> tuple[dict[str, object], dict[str, object]]:
    """Read a TOML file before and after the change.

    Raises:
        ValueError: either version is missing or is not valid TOML.
    """
    versions: list[dict[str, object]] = []
    for tree in (base, head):
        data = tree.read(path)
        if data is None:
            raise ValueError(f"{path} is missing")
        try:
            versions.append(tomllib.loads(data.decode("utf-8")))
        except (UnicodeDecodeError, tomllib.TOMLDecodeError) as error:
            raise ValueError(f"{path} is not valid TOML: {error}") from error
    return versions[0], versions[1]


def one_cell(changes: Sequence[Change], base: Tree, head: Tree, *, merged: bool) -> list[str]:
    """Rules shared by cell, refresh and amendment pull requests."""
    stray = outside(changes, lambda path: cell_of(path) is not None)
    if stray:
        return [f"outside any cell's folder: {listing(stray)}"]
    places = [place for change in changes if (place := cell_of(change.path)) is not None]
    folders = sorted({folder for folder, _ in places})
    if len(folders) != 1:
        return [f"changes more than one cell: {', '.join(folders)}"]
    folder = folders[0]
    problems = [
        f"{change.path}: a cell's reviews/ changes only in a review pull request"
        if not merged
        else f"{change.path}: a refresh or an amendment changes a merged review only to move "
        "a case that no longer holds to superseded and to add a new field of Local to its "
        "literals of Local, in its Cases.lean and review.toml"
        for change in changes
        if (place := cell_of(change.path)) is not None
        and place[1].split("/")[0] == REVIEWS
        and not (merged and superseding(change, folder, base))
    ]
    declared = f"{folder}/{ids.CELL_FILE}"
    if merged and not base.exists(declared):
        problems.append(f"{folder} is not a merged cell; a new cell is a cell pull request")
    if not merged and base.has_folder(folder):
        problems.append(f"{folder} is on main already; change it in a refresh or an amendment")
    if not head.exists(declared):
        problems.append(f"{declared} is missing")
    return problems


def superseding(change: Change, folder: str, base: Tree) -> bool:
    """Say whether a change to a cell's reviews/ is one a refresh or an amendment may make.

    It changes the Cases.lean or the review.toml of a review that is on main; the review
    check reads what it changes in them.
    """
    inner = change.path.removeprefix(f"{folder}/").split("/")
    return (
        change.status == "M"
        and len(inner) == REVIEW_DEPTH
        and inner[0] == REVIEWS
        and inner[2] in SUPERSEDING_FILES
        and base.exists(f"{folder}/{REVIEWS}/{inner[1]}/{SUPERSEDING_FILES[1]}")
    )


def new_cell(changes: Sequence[Change], base: Tree, head: Tree) -> list[str]:
    """A cell pull request: one new cell's folder."""
    return one_cell(changes, base, head, merged=False)


def merged_cell(changes: Sequence[Change], base: Tree, head: Tree) -> list[str]:
    """A refresh or an amendment: one merged cell's folder, and two files of its merged reviews."""
    return one_cell(changes, base, head, merged=True)


def review(changes: Sequence[Change], base: Tree, head: Tree) -> list[str]:
    """A review: one new folder in a merged cell's reviews/."""
    places: set[tuple[str, str]] = set()
    stray: list[str] = []
    for change in changes:
        place = cell_of(change.path)
        inner = place[1].split("/") if place is not None else []
        if place is None or len(inner) < REVIEW_DEPTH or inner[0] != REVIEWS:
            stray.append(shown(change.path))
        else:
            places.add((place[0], inner[1]))
    if stray:
        return [f"outside a folder in a cell's reviews/: {listing(stray)}"]
    if len(places) != 1:
        return [f"adds more than one review: {', '.join(sorted('/'.join(p) for p in places))}"]
    folder, name = places.pop()
    problems = [
        f"{change.path}: a review only adds files" for change in changes if change.status != "A"
    ]
    if not base.exists(f"{folder}/{ids.CELL_FILE}"):
        problems.append(f"{folder} is not a merged cell")
    if base.has_folder(f"{folder}/{REVIEWS}/{name}"):
        problems.append(f"{folder}/{REVIEWS}/{name} exists already; a review is a new folder")
    return problems


def one_jurisdiction(
    changes: Sequence[Change], allowed: tuple[str, ...]
) -> tuple[str | None, list[str]]:
    """Return the one jurisdiction folder whose own files `allowed` are changed."""
    places = [jurisdiction_file(change.path) for change in changes]
    stray = [
        shown(change.path)
        for change, place in zip(changes, places, strict=True)
        if place is None or place[1] not in allowed
    ]
    if stray:
        return None, [f"not allowed in this kind: {listing(stray)}"]
    folders = sorted({place[0] for place in places if place is not None})
    if len(folders) != 1:
        return None, [f"changes more than one jurisdiction: {', '.join(folders)}"]
    return folders[0], []


def source_guide(changes: Sequence[Change], base: Tree, head: Tree) -> list[str]:
    """A source guide: SOURCES.md, and the publishers in jurisdiction.toml."""
    folder, problems = one_jurisdiction(changes, (SOURCES, ids.REGISTRY_FILE))
    if folder is None:
        return problems
    registry = f"{folder}/{ids.REGISTRY_FILE}"
    if not base.exists(registry):
        return [f"{folder} has no {ids.REGISTRY_FILE} on main; register the jurisdiction first"]
    for change in changes:
        if change.status == "D":
            problems.append(f"{change.path}: a source guide does not delete files")
    if any(change.path == registry for change in changes):
        try:
            before, after = toml_versions(registry, base, head)
        except ValueError as error:
            return [*problems, str(error)]
        changed = sorted(
            key
            for key in set(before) | set(after)
            if key != "publishers" and before.get(key) != after.get(key)
        )
        if changed:
            problems.append(
                f"{registry}: a source guide changes only publishers, not {', '.join(changed)}"
            )
    return problems


def interaction(changes: Sequence[Change], base: Tree, head: Tree) -> list[str]:
    """An interaction record: a jurisdiction's Interactions.lean."""
    folder, problems = one_jurisdiction(changes, (INTERACTIONS,))
    if folder is None:
        return problems
    if not base.exists(f"{folder}/{ids.REGISTRY_FILE}"):
        problems.append(f"{folder} has no {ids.REGISTRY_FILE} on main")
    problems.extend(
        f"{change.path}: an interaction record does not delete it"
        for change in changes
        if change.status == "D"
    )
    return problems


def jurisdiction_entry(changes: Sequence[Change], base: Tree, head: Tree) -> list[str]:
    """A jurisdiction entry: one new jurisdiction.toml, below one that exists."""
    folder, problems = one_jurisdiction(changes, (ids.REGISTRY_FILE,))
    if folder is None:
        return problems
    if changes[0].status != "A" or base.has_folder(folder):
        return [f"{folder} exists already; a jurisdiction entry adds a new one"]
    parent = folder.rpartition("/")[0]
    top_level = len(folder.split("/")) <= TOP_LEVEL_DEPTH
    if top_level or not base.exists(f"{parent}/{ids.REGISTRY_FILE}"):
        return [
            f"{folder} is not below a registered jurisdiction; every ISO 3166-1 entry is "
            "registered, and any other top-level entry needs a proposal"
        ]
    return problems


def queries(changes: Sequence[Change], base: Tree, head: Tree) -> list[str]:
    """A finding or a query: files in OWL/Queries/, added or changed."""
    stray = outside(changes, lambda path: path.startswith(QUERIES_PREFIX))
    if stray:
        return [f"outside {QUERIES_PREFIX}: {listing(stray)}"]
    return [f"{change.path}: not deleted here" for change in changes if change.status == "D"]


def proposal(changes: Sequence[Change], base: Tree, head: Tree) -> list[str]:
    """A proposal: one new file in rfcs/."""
    if len(changes) != 1 or changes[0].status != "A" or not PROPOSAL_RE.fullmatch(changes[0].path):
        paths = listing([shown(change.path) for change in changes])
        return [f"a proposal adds one new file rfcs/<name>.md, and nothing else: {paths}"]
    return []


@dataclass(frozen=True)
class Kind:
    """A kind of pull request."""

    name: str
    heading: str
    """The first heading of its template, which declares the kind."""
    rules: Rules | None
    """What it may change; None for maintenance, which maintainers review."""
    automatic: bool
    """Whether it may merge without a person, once every check passes."""


KINDS: dict[str, Kind] = {
    kind.name: kind
    for kind in (
        Kind("source-guide", "Source guide", source_guide, automatic=False),
        Kind("cell", "Cell", new_cell, automatic=True),
        Kind("review", "Review", review, automatic=True),
        Kind("refresh", "Refresh", merged_cell, automatic=True),
        Kind("amendment", "Amendment", merged_cell, automatic=True),
        Kind("interaction", "Interaction record", interaction, automatic=False),
        Kind("jurisdiction", "Jurisdiction entry", jurisdiction_entry, automatic=False),
        Kind("finding", "Finding", queries, automatic=False),
        Kind("query", "Query", queries, automatic=False),
        Kind("proposal", "Proposal", proposal, automatic=False),
        Kind("maintenance", "Pull request", None, automatic=False),
    )
}
HEADING_RE = re.compile(r"#[ \t]+(?P<heading>[A-Za-z][A-Za-z ]*?)[ \t]*")


def kind_from_body(body: str) -> str | None:
    """Return the kind a pull request's description declares by its first heading.

    The description is the contributor's text and is read as data: only a first
    line that is exactly one of the templates' headings declares a kind.
    """
    for line in body.replace("\r\n", "\n").split("\n"):
        if not line.strip():
            continue
        match = HEADING_RE.fullmatch(line.strip())
        if match is None:
            return None
        return next(
            (kind.name for kind in KINDS.values() if kind.heading == match["heading"]), None
        )
    return None


def common_problems(changes: Sequence[Change]) -> list[str]:
    """Say which changes no contributor's pull request may make, whatever its kind."""
    problems: list[str] = []
    if not changes:
        problems.append("the pull request changes nothing")
    for change in changes:
        if SAFE_PATH_RE.fullmatch(change.path) is None or "/." in f"/{change.path}":
            problems.append(
                f"{shown(change.path)}: a path holds only ASCII letters, digits and . _ @ + -, "
                "and each name in it starts with a letter or a digit"
            )
        elif change.status != "D" and change.new_mode != REGULAR:
            problems.append(
                f"{change.path}: only regular files, never a symbolic link, a submodule or "
                "an executable"
            )
    return problems


def problems_for(kind: str, changes: Sequence[Change], base: Tree, head: Tree) -> list[str]:
    """Say how a change breaks the rules of one kind; no problem means it fits."""
    rules = KINDS[kind].rules
    if rules is None:
        return []
    return common_problems(changes) or rules(changes, base, head)


def fitting(changes: Sequence[Change], base: Tree, head: Tree) -> list[str]:
    """Return every kind a contributor may send whose rules the change fits."""
    return [
        name
        for name, kind in KINDS.items()
        if kind.rules is not None and not problems_for(name, changes, base, head)
    ]


def check(context: Context) -> Outcome:
    """Run the scope check on a change, for its declared kind or for any kind."""
    changes, base, head = context.changes, context.base_tree, context.head_tree
    if context.kind is not None:
        if context.kind not in KINDS:
            return outcome(NAME, [f"'{context.kind}' is not a kind of pull request"])
        found = problems_for(context.kind, changes, base, head)
        note = (
            ["a maintenance pull request may change anything; maintainers review it"]
            if KINDS[context.kind].rules is None
            else [f"fits a {context.kind} pull request"]
        )
        return outcome(NAME, found, [] if found else note)
    kinds = fitting(changes, base, head)
    if kinds:
        return outcome(NAME, [], [f"fits a pull request of kind: {', '.join(kinds)}"])
    paths = listing([shown(change.path) for change in changes]) or "nothing"
    return outcome(
        NAME,
        [
            f"fits no kind of pull request a contributor may send: {paths}; "
            "name the kind with --kind to see what it allows"
        ],
    )
