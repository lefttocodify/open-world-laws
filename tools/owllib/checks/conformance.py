"""The conformance check, the part that reads data: each cell is what its folder and cell.toml say.

A cell's Encoding.lean defines `cell : Cell <topic>`, and the build checks that the
value has that type. What the type cannot say, this check reads from the lint's
report, whose topics come from the build the lint read names from:

- the `cell` definition names the jurisdiction and the topic that the cell's folder
  stands for, and its id, topic, topic version, first day and needs are the ones
  cell.toml gives;
- the topic version is defined in the module its id and version name, and main
  defines it: the module is in the tree the change starts from. A maintenance pull
  request may add the topic version together with its first cells, since a person
  reviews and merges it; no other kind may change a topic, as the scope check says;
- each need names a cell id, of a registered jurisdiction;
- the needs of every cell.toml in the tree form no cycle, which Core leaves to CI. A
  cell that needs itself is left to the schema check.

The lint holds the `cell` definition to cell.toml as it reads them; this check does
so again from the tree, so that it stands alone.
"""

from __future__ import annotations

from collections import deque
from collections.abc import Mapping, Sequence

from owllib import ids, lintreport
from owllib.checks import cells, schema
from owllib.checks.base import Context, Outcome, counted, outcome

NAME = "conformance"
NEED_PREFIX = "cell:"
MAY_ADD_TOPICS = (None, "maintenance")
"""The kinds of pull request that may add a topic version: maintenance, and a change
that declares no kind, as owl check reads one without --kind."""


def module_name(path: str) -> str:
    """Return the Lean module a file under OWL/ defines: OWL/Core.lean is OWL.Core."""
    return path.removesuffix(".lean").replace("/", ".")


def declared_problems(header: lintreport.Header, toml: str, context: Context) -> list[str]:
    """Hold a cell's `cell` definition to its cell.toml."""
    declared = schema.read_toml(context.head_tree, toml)
    if declared is None:
        return [f"{toml} cannot be read, so nothing holds `cell` to it"]
    where = header.at.shown()
    problems: list[str] = []
    said = (declared.get("id"), declared.get("topic"), declared.get("topic_version"))
    if said != (header.id, header.topic, header.topic_version):
        problems.append(
            f"{where}: `cell` is {header.id}, of {header.topic} version "
            f"{header.topic_version}; {toml} says {said[0]}, of {said[1]} version {said[2]}"
        )
    covers_from = declared.get("covers_from")
    if covers_from is not None and str(covers_from) != header.covers.start:
        problems.append(
            f"{where}: `cell` covers dates from {header.covers.start}; {toml} says "
            f"covers_from = {covers_from}"
        )
    needs = declared.get("needs")
    written = [need.cell for need in header.needs]
    if isinstance(needs, list) and needs != written:
        problems.append(f"{where}: `cell` needs {written}, in that order; {toml} says {needs}")
    return problems


def topic_problems(header: lintreport.Header, module: str, context: Context) -> list[str]:
    """Check that the topic version is defined where its id says, and on main."""
    where = header.at.shown()
    named = f"{header.topic} version {header.topic_version}"
    problems: list[str] = []
    if header.topic_module != module_name(module):
        problems.append(
            f"{where}: the topic `cell` names is defined in {header.topic_module}, where "
            f"{named} is {module_name(module)}"
        )
    if context.base_tree.exists(module):
        return problems
    if context.head_tree.exists(module) and context.kind in MAY_ADD_TOPICS:
        return problems
    added = " The change adds it, and only a maintenance pull request may add a topic version."
    problems.append(
        f"{where}: main does not define {named}, since {module} is not in the tree the "
        f"change starts from.{added if context.head_tree.exists(module) else ''}"
    )
    return problems


def header_problems(cell: lintreport.Cell, context: Context) -> list[str]:
    """Hold a cell's `cell` definition to its folder, its cell.toml and the topics on main."""
    header = cell.header
    if header is None:
        return [f"{cell.folder}: the lint read no `cell` definition, so nothing says what it is"]
    where = header.at.shown()
    try:
        folder = ids.cell_folder(header.id)
        module = ids.topic_module(header.topic, header.topic_version)
    except ids.IdError as error:
        return [f"{where}: {error}"]
    problems: list[str] = []
    if folder != cell.folder:
        problems.append(f"{where}: `cell` is {header.id}, whose folder is {folder}")
    problems.extend(declared_problems(header, f"{cell.folder}/{ids.CELL_FILE}", context))
    problems.extend(topic_problems(header, module, context))
    for need in header.needs:
        problems.extend(f"{where}: {problem}" for problem in need_problems(need.cell, context))
    return problems


def need_problems(need: str, context: Context) -> list[str]:
    """Check that a need names a cell id, of a registered jurisdiction."""
    identifier = need.removeprefix(NEED_PREFIX)
    if not need.startswith(NEED_PREFIX) or ids.CELL_RE.fullmatch(identifier) is None:
        return [
            f"the need {need!r} names no cell: a need is {NEED_PREFIX} and a cell id, such as "
            f"{NEED_PREFIX}ZZ:labor.minimum-wage"
        ]
    jurisdiction, _ = ids.split_cell(identifier)
    registry = ids.registry_path(jurisdiction)
    if not context.head_tree.exists(registry):
        return [
            f"the need {need} names {jurisdiction}, which is not registered: {registry} is missing"
        ]
    return []


def needs_graph(context: Context) -> dict[str, list[str]]:
    """Return each cell id in the head with the cells it needs, from every cell.toml.

    A cell.toml that cannot be read, or has no id, is passed over: the schema check
    reports it. So is a need of the cell itself.
    """
    graph: dict[str, list[str]] = {}
    for path in context.head_tree.files(ids.WORLD):
        if path.rpartition("/")[2] != ids.CELL_FILE:
            continue
        declared = schema.read_toml(context.head_tree, path)
        if declared is None or not isinstance(declared.get("id"), str):
            continue
        identifier = str(declared["id"])
        needs = declared.get("needs")
        graph[identifier] = [
            need.removeprefix(NEED_PREFIX)
            for need in (needs if isinstance(needs, list) else [])
            if isinstance(need, str) and need.removeprefix(NEED_PREFIX) != identifier
        ]
    return graph


def cycle_through(start: str, graph: Mapping[str, Sequence[str]]) -> list[str] | None:
    """Return a shortest chain of needs from a cell back to itself, or None."""
    came_from: dict[str, str] = {}
    waiting: deque[str] = deque([start])
    while waiting:
        current = waiting.popleft()
        for need in graph.get(current, ()):
            if need in came_from:
                continue
            came_from[need] = current
            if need == start:
                chain = [start]
                while chain[-1] != start or len(chain) == 1:
                    chain.append(came_from[chain[-1]])
                return chain[::-1]
            waiting.append(need)
    return None


def cycle_problems(identifiers: Sequence[str], context: Context) -> list[str]:
    """Report each cycle of needs that passes through one of the cells, once."""
    graph = needs_graph(context)
    seen: set[tuple[str, ...]] = set()
    problems: list[str] = []
    for identifier in identifiers:
        chain = cycle_through(identifier, graph)
        if chain is None:
            continue
        ring = chain[:-1]
        first = ring.index(min(ring))
        key = tuple(ring[first:] + ring[:first])
        if key in seen:
            continue
        seen.add(key)
        shown = f"{key[0]} needs " + ", which needs ".join([*key[1:], key[0]])
        problems.append(
            f"the needs of cells form a cycle, so none of them can be answered: {shown}"
        )
    return problems


def check(context: Context) -> Outcome:
    """Hold the cells a change touches, or all of them, to their folders, cell.toml and main."""
    found, problems = cells.read(context)
    for cell in found:
        problems.extend(header_problems(cell, context))
    problems.extend(
        cycle_problems([cell.header.id for cell in found if cell.header is not None], context)
    )
    notes = [f"{counted(len(found), 'cell', 'cells')} read against folder, cell.toml and main"]
    return outcome(NAME, problems, notes)
