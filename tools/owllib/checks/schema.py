"""The schema check: cell.toml and jurisdiction.toml follow their contracts.

Each cell.toml and jurisdiction.toml the change adds or modifies, or every one in
the tree with --all, is validated against its contract in tools/schemas/:
cell-toml/1 and jurisdiction/1. Then come the rules a schema cannot state.

A cell.toml sits in the Cells folder of the jurisdiction its id names, in the
folder named after its topic; its topic is the one in its id; that jurisdiction is
registered, has law of its own and does not block the topic; the topic's version
has its module in OWL/Topics/; and the cell does not need itself.

A jurisdiction.toml sits in the folder its id maps to; each relation names another
registered jurisdiction; and each publisher's licence is one the pinned mirror
accepts. So a change that moves the pin has every jurisdiction.toml checked, at the
new pin, with the declarations it touches. The quotes that relations rest on are the
quote check's to read.
"""

from __future__ import annotations

import tomllib
from collections.abc import Mapping, Sequence

from owllib import ids, jsonschema
from owllib.checks.base import Context, Outcome, counted, outcome
from owllib.gitdata import Tree
from owllib.mirror import MirrorError
from owllib.pin import PinError

NAME = "schema"
CONTRACTS = {
    ids.CELL_FILE: "tools/schemas/cell-toml.schema.json",
    ids.REGISTRY_FILE: "tools/schemas/jurisdiction.schema.json",
}
WORLD_PREFIX = f"{ids.WORLD}/"
REGISTRY_SUFFIX = f"/{ids.REGISTRY_FILE}"

Document = Mapping[str, object]


def targets(context: Context) -> list[str]:
    """Return the declarations to check: those the change touches, or all with --all.

    A change that moves the pin adds every jurisdiction.toml, whose licences the mirror
    must accept at the new pin.
    """
    tree = context.head_tree
    if context.everything:
        paths = tree.files(ids.WORLD)
    else:
        paths = [change.path for change in context.changes if change.status != "D"]
        if context.moves_pin:
            paths += [path for path in tree.files(ids.WORLD) if path.endswith(REGISTRY_SUFFIX)]
    return sorted(
        {
            path
            for path in paths
            if path.startswith(WORLD_PREFIX) and path.rpartition("/")[2] in CONTRACTS
        }
    )


def read_toml(tree: Tree, path: str) -> Document | None:
    """Read a TOML file from a tree; None when it is missing or not valid TOML."""
    data = tree.read(path)
    if data is None:
        return None
    try:
        return tomllib.loads(data.decode("utf-8"))
    except (UnicodeDecodeError, tomllib.TOMLDecodeError):
        return None


def _strings(value: object) -> list[str]:
    return [item for item in value if isinstance(item, str)] if isinstance(value, list) else []


def tables(value: object) -> list[Mapping[str, object]]:
    """Return the tables in a TOML array, passing over anything else."""
    return [item for item in value if isinstance(item, Mapping)] if isinstance(value, list) else []


def cell_problems(path: str, cell: Document, tree: Tree) -> list[str]:
    """Check a valid cell.toml against the rules its schema cannot state."""
    identifier, topic, version = str(cell["id"]), str(cell["topic"]), cell["topic_version"]
    jurisdiction, named_topic = ids.split_cell(identifier)
    problems: list[str] = []
    expected = f"{ids.cell_folder(identifier)}/{ids.CELL_FILE}"
    if path != expected:
        problems.append(f"the cell {identifier} belongs at {expected}")
    if topic != named_topic:
        problems.append(f"topic is {topic}, but the id names {named_topic}")
    registry = ids.registry_path(jurisdiction)
    entry = read_toml(tree, registry)
    if entry is None:
        problems.append(f"{jurisdiction} is not registered: {registry} is missing or not valid")
    else:
        if entry.get("own_law") is False:
            problems.append(f"{jurisdiction} has no law of its own (own_law = false)")
        problems.extend(
            f"{jurisdiction} blocks {block.get('topic')}: {block.get('reason')}"
            for block in tables(entry.get("blocked"))
            if block.get("topic") in ("*", named_topic)
        )
    if isinstance(version, int) and not tree.exists(ids.topic_module(named_topic, version)):
        problems.append(
            f"topic {named_topic} version {version} has no module "
            f"{ids.topic_module(named_topic, version)}"
        )
    if f"cell:{identifier}" in _strings(cell["needs"]):
        problems.append("a cell does not need itself")
    return problems


def registry_problems(path: str, entry: Document, tree: Tree, context: Context) -> list[str]:
    """Check a valid jurisdiction.toml against the rules its schema cannot state."""
    jurisdiction = str(entry["id"])
    problems: list[str] = []
    expected = ids.registry_path(jurisdiction)
    if path != expected:
        problems.append(f"the entry for {jurisdiction} belongs at {expected}")
    for relation in tables(entry["relations"]):
        other = str(relation["jurisdiction"])
        if other == jurisdiction:
            problems.append(f"relation {relation['relation']} names {jurisdiction} itself")
        elif not tree.exists(ids.registry_path(other)):
            problems.append(f"relation {relation['relation']}: {other} is not registered")
    licences = sorted({str(publisher["licence"]) for publisher in tables(entry["publishers"])})
    if not licences:
        return problems
    try:
        reader = context.mirror()
        problems.extend(
            f"publisher licence {licence} is not one the pinned text mirror accepts"
            for licence in licences
            if reader.licence(licence) is None
        )
    except (MirrorError, PinError) as error:
        problems.append(f"cannot read the pinned text mirror: {error}")
    return problems


def file_problems(
    path: str, tree: Tree, validators: Mapping[str, jsonschema.Validator], context: Context
) -> list[str]:
    """Check one declaration: its contract first, then the rules beyond it."""
    document = read_toml(tree, path)
    if document is None:
        return ["not a valid TOML file in UTF-8"]
    name = path.rpartition("/")[2]
    errors = validators[name].errors(dict(document))
    if errors:
        return errors
    if name == ids.CELL_FILE:
        return cell_problems(path, document, tree)
    return registry_problems(path, document, tree, context)


def check(context: Context) -> Outcome:
    """Run the schema check on the declarations a change touches, or on all of them."""
    validators = {
        name: jsonschema.Validator(jsonschema.load(context.root / schema))
        for name, schema in CONTRACTS.items()
    }
    paths = targets(context)
    problems: list[str] = []
    for path in paths:
        problems.extend(
            f"{path}: {problem}"
            for problem in file_problems(path, context.head_tree, validators, context)
        )
    notes: Sequence[str] = (
        [f"{counted(len(paths), 'declaration', 'declarations')} checked"]
        if paths
        else ["no cell.toml or jurisdiction.toml to check"]
    )
    return outcome(NAME, problems, notes)
