"""The conventions every contract schema follows, checked on the schema files themselves.

The lint job checks each schema against its metaschema and validates the examples. These
tests check what a metaschema cannot: that every object is strict and every field
described, that a definition shared by several schemas is the same in each, that every
contract has an example, and that the README explains every field.
"""

import json
import re
import tomllib
import unittest
from collections.abc import Iterator
from pathlib import Path
from typing import Any

type Json = bool | int | float | str | list[Json] | dict[str, Json] | None

SCHEMAS = Path(__file__).resolve().parent.parent
EXAMPLES = SCHEMAS / "examples"
README = SCHEMAS / "README.md"
DRAFT = "https://json-schema.org/draft/2020-12/schema"
SNAKE = re.compile(r"[a-z][a-z0-9_]*")
# The keys a file may leave out, by the place in a schema that declares them: `fixture`, and
# the keys a contract gained within its version, since a version gains only optional keys. A
# place that starts with a contract's name and a colon is that contract's alone.
OPTIONAL = {
    "#": {"fixture", "superseded"},
    "board:#": {"contributors"},
    "#/$defs/totals": {"merged_cells"},
    "#/$defs/totals/properties/jurisdictions": {"with_merged_cells"},
    "#/$defs/board_jurisdiction": {"merged_cells"},
    "#/$defs/board_cell": {"rests_on"},
    "#/$defs/trust": {"settles", "rests_on"},
    "#/$defs/source": {"first_published", "requested_by"},
    "#/$defs/contributor": {"raises"},
    "ledger-jurisdiction:#/$defs/work": {"batch"},
}

# Keywords whose values are schemas that declare data. The conditional keywords (if, then,
# else and not) only constrain data that is declared elsewhere, so they are not walked.
ONE = ("items", "additionalProperties", "propertyNames")
MANY = ("anyOf", "oneOf", "allOf", "prefixItems")
NAMED = ("properties", "$defs")


def load_schemas() -> dict[str, dict[str, Json]]:
    schemas: dict[str, dict[str, Json]] = {}
    for path in sorted(SCHEMAS.glob("*.schema.json")):
        data = json.loads(path.read_text(encoding="utf-8"))
        assert isinstance(data, dict), path
        schemas[path.name.removesuffix(".schema.json")] = data
    return schemas


def walk(schema: Json, where: str) -> Iterator[tuple[str, dict[str, Json]]]:
    """Yield every schema object that declares data, with the path that leads to it."""
    if not isinstance(schema, dict):
        return
    yield where, schema
    for key in ONE:
        yield from walk(schema.get(key), f"{where}/{key}")
    for key in MANY:
        branches = schema.get(key)
        if isinstance(branches, list):
            for index, branch in enumerate(branches):
                yield from walk(branch, f"{where}/{key}/{index}")
    for key in NAMED:
        named = schema.get(key)
        if isinstance(named, dict):
            for name, item in named.items():
                yield from walk(item, f"{where}/{key}/{name}")


def contract_of(example: Path) -> str | None:
    """Name the contract an example belongs to: the longest contract name it starts with.

    An example is named <contract>.json, <contract>.toml, or the same with a hyphen and a
    word before the suffix, so examples/cell-toml-harbour.toml belongs to cell-toml, not
    to cell.
    """
    names = sorted(
        (path.name.removesuffix(".schema.json") for path in SCHEMAS.glob("*.schema.json")),
        key=len,
        reverse=True,
    )
    for name in names:
        if re.fullmatch(rf"{re.escape(name)}(-[a-z0-9-]+)?\.(json|toml)", example.name):
            return name
    return None


def field_names(schema: dict[str, Json]) -> set[str]:
    names: set[str] = set()
    for _, node in walk(schema, "#"):
        properties = node.get("properties")
        if isinstance(properties, dict):
            names.update(properties)
    return names


class TestSchemas(unittest.TestCase):
    schemas: dict[str, dict[str, Json]]

    @classmethod
    def setUpClass(cls) -> None:
        cls.schemas = load_schemas()

    def test_the_contracts_are_all_here(self) -> None:
        self.assertLessEqual(
            {"texts-pin", "jurisdiction", "cell-toml", "board", "cell", "matrix", "ledger"},
            set(self.schemas),
        )

    def test_each_names_itself_the_same_way(self) -> None:
        for name, schema in self.schemas.items():
            with self.subTest(name):
                title = schema["title"]
                assert isinstance(title, str)
                contract, _, major = title.partition("/")
                self.assertEqual(contract, name)
                self.assertRegex(major, r"^[1-9][0-9]*$")
                self.assertEqual(schema["$schema"], DRAFT)
                self.assertEqual(
                    schema["$id"], f"https://lefttocodify.com/schemas/{name}/{major}.schema.json"
                )
                properties = schema["properties"]
                assert isinstance(properties, dict)
                schema_field = properties["schema"]
                assert isinstance(schema_field, dict)
                self.assertEqual(schema_field.get("const"), title)

    def test_objects_are_strict(self) -> None:
        for name, schema in self.schemas.items():
            for where, node in walk(schema, "#"):
                with self.subTest(f"{name}: {where}"):
                    properties = node.get("properties")
                    if isinstance(properties, dict):
                        self.assertIs(node.get("additionalProperties"), False)
                        optional = OPTIONAL.get(where, set()) | OPTIONAL.get(
                            f"{name}:{where}", set()
                        )
                        required = node.get("required")
                        assert isinstance(required, list)
                        names = [key for key in required if isinstance(key, str)]
                        self.assertEqual(len(names), len(required))
                        self.assertEqual(sorted(names), sorted(set(properties) - optional))
                    elif node.get("type") == "object":
                        self.assertIn("additionalProperties", node, "an open object must say so")

    def test_each_optional_key_is_declared_where_it_is_listed(self) -> None:
        declared: dict[str, set[str]] = {}
        for name, schema in self.schemas.items():
            for where, node in walk(schema, "#"):
                properties = node.get("properties")
                if isinstance(properties, dict):
                    declared.setdefault(where, set()).update(properties)
                    declared.setdefault(f"{name}:{where}", set()).update(properties)
        for where, keys in OPTIONAL.items():
            with self.subTest(where):
                self.assertLessEqual(keys, declared.get(where, set()))

    def test_fields_are_named_and_described(self) -> None:
        for name, schema in self.schemas.items():
            self.assertTrue(schema.get("description"), name)
            for where, node in walk(schema, "#"):
                for key in NAMED:
                    named = node.get(key)
                    if not isinstance(named, dict):
                        continue
                    for item_name, item in named.items():
                        with self.subTest(f"{name}: {where}/{key}/{item_name}"):
                            self.assertRegex(item_name, SNAKE)
                            assert isinstance(item, dict)
                            self.assertTrue(item.get("description"))

    def test_shared_definitions_agree(self) -> None:
        seen: dict[str, tuple[str, Json]] = {}
        for name, schema in self.schemas.items():
            defs = schema.get("$defs", {})
            assert isinstance(defs, dict)
            for def_name, definition in defs.items():
                if def_name in seen:
                    first, first_definition = seen[def_name]
                    with self.subTest(f"{def_name}: {first} and {name}"):
                        self.assertEqual(definition, first_definition)
                else:
                    seen[def_name] = (name, definition)

    def test_the_ledger_keeps_cell_1s_revision_and_where_its_sources_were_read(self) -> None:
        # The export copies each revision of the ledger into the cell file without
        # sources_commit, so the two must differ by that key and their descriptions alone.
        cell: Any = json.loads(json.dumps(self.schemas["cell"]["$defs"]))["revision"]
        recorded: Any = json.loads(json.dumps(self.schemas["ledger"]["$defs"]))["ledger_revision"]
        added = recorded["properties"].pop("sources_commit")
        recorded["required"].remove("sources_commit")
        recorded["description"] = cell["description"]
        self.assertEqual(recorded, cell)
        self.assertEqual(added["anyOf"], [{"type": "null"}, {"$ref": "#/$defs/commit"}])

    def test_each_has_an_example_that_names_it(self) -> None:
        for name, schema in self.schemas.items():
            with self.subTest(name):
                examples = [
                    path for path in sorted(EXAMPLES.iterdir()) if contract_of(path) == name
                ]
                self.assertTrue(examples, f"no example for {name}")
                for path in examples:
                    text = path.read_text(encoding="utf-8")
                    data = tomllib.loads(text) if path.suffix == ".toml" else json.loads(text)
                    self.assertEqual(data["schema"], schema["title"], path.name)

    def test_every_example_belongs_to_a_contract(self) -> None:
        for path in sorted(EXAMPLES.iterdir()):
            with self.subTest(path.name):
                self.assertIn(contract_of(path), self.schemas)

    def test_readme_explains_every_field(self) -> None:
        readme = README.read_text(encoding="utf-8")
        headings = [line for line in readme.splitlines() if line.startswith("#")]
        for name, schema in self.schemas.items():
            with self.subTest(name):
                title = schema["title"]
                self.assertTrue(any(f"`{title}`" in line for line in headings), title)
                missing = sorted(key for key in field_names(schema) if f"`{key}`" not in readme)
                self.assertEqual(missing, [])


if __name__ == "__main__":
    unittest.main()
