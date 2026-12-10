"""Tests for the small JSON Schema validator, against the repository's own contracts."""

from __future__ import annotations

import json
import sys
import tomllib
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import jsonschema
from owllib.jsonschema import SchemaError, Validator
from owllib.tests import owl_testing

SCHEMAS = owl_testing.TOOLS / "schemas"
ROOT = owl_testing.TOOLS.parent


def read(path: Path) -> object:
    if path.suffix == ".toml":
        return tomllib.loads(path.read_text(encoding="utf-8"))
    return json.loads(path.read_text(encoding="utf-8"))


def validator(name: str) -> Validator:
    return Validator(jsonschema.load(SCHEMAS / f"{name}.schema.json"))


class Contracts(unittest.TestCase):
    def test_every_schema_is_supported(self) -> None:
        for path in sorted(SCHEMAS.glob("*.schema.json")):
            with self.subTest(schema=path.name):
                Validator(jsonschema.load(path))

    def test_every_example_is_valid(self) -> None:
        names = sorted(
            path.name.removesuffix(".schema.json") for path in SCHEMAS.glob("*.schema.json")
        )
        for example in sorted((SCHEMAS / "examples").iterdir()):
            stem = example.name.split(".")[0]
            name = max((n for n in names if stem == n or stem.startswith(f"{n}-")), key=len)
            with self.subTest(example=example.name):
                self.assertEqual(validator(name).errors(read(example)), [])

    def test_every_registry_entry_is_valid(self) -> None:
        check = validator("jurisdiction")
        entries = sorted((ROOT / "OWL" / "World").rglob("jurisdiction.toml"))
        self.assertGreaterEqual(len(entries), 249)
        for path in entries:
            with self.subTest(entry=path.relative_to(ROOT).as_posix()):
                self.assertEqual(check.errors(read(path)), [])


class Rules(unittest.TestCase):
    def test_a_cell_declaration(self) -> None:
        check = validator("cell-toml")
        good = read(SCHEMAS / "examples" / "cell-toml.toml")
        assert isinstance(good, dict)
        cases = {
            "an unknown key": good | {"level": "L3"},
            "a missing key": {key: value for key, value in good.items() if key != "needs"},
            "a date that does not exist": good | {"covers_from": "2026-02-30"},
            "a TOML date": good | {"covers_from": 20260101},
            "a version below 1": good | {"topic_version": 0},
            "the same language twice": good | {"languages": ["en", "en"]},
            "no language": good | {"languages": []},
            "a need without its prefix": good | {"needs": ["ZZ:labor.minimum-wage"]},
        }
        for name, value in cases.items():
            with self.subTest(case=name):
                self.assertNotEqual(check.errors(value), [])

    def test_one_of_needs_exactly_one(self) -> None:
        schema = {"oneOf": [{"type": "integer"}, {"minimum": 0}]}
        self.assertEqual(Validator(schema).errors(-1), [])
        self.assertIn("matches 2 of the forms", Validator(schema).errors(1)[0])
        self.assertIn("matches 0 of the forms", Validator(schema).errors(-1.5)[0])

    def test_property_names(self) -> None:
        schema = {"type": "object", "propertyNames": {"pattern": "^[a-z]+$"}}
        self.assertEqual(Validator(schema).errors({"rate": 1}), [])
        self.assertNotEqual(Validator(schema).errors({"Rate": 1}), [])

    def test_formats(self) -> None:
        cases = {
            "date": (["2026-12-09"], ["2026-12-32", "2026-1-09", "09/12/2026"]),
            "date-time": (
                ["2026-12-09T09:00:00Z"],
                ["2026-12-09 09:00:00", "2026-12-09T25:00:00Z"],
            ),
            "uri": (["https://www.boe.es/"], ["not a link", "www.boe.es"]),
        }
        for form, (good, bad) in cases.items():
            check = Validator({"type": "string", "format": form})
            for value in good:
                with self.subTest(form=form, value=value):
                    self.assertEqual(check.errors(value), [])
            for value in bad:
                with self.subTest(form=form, value=value):
                    self.assertNotEqual(check.errors(value), [])

    def test_a_dollar_matches_only_the_end(self) -> None:
        self.assertNotEqual(Validator({"pattern": "^[a-z]+$"}).errors("abc\n"), [])

    def test_true_is_not_one(self) -> None:
        self.assertNotEqual(Validator({"const": 1}).errors(True), [])
        self.assertNotEqual(Validator({"type": "integer"}).errors(False), [])

    def test_unsupported_schemas_are_refused(self) -> None:
        for schema in (
            {"not": {"type": "string"}},
            {"additionalProperties": True},
            {"format": "email"},
            {"pattern": "\\d+"},
            {"type": "date"},
            {"$ref": "https://example.org/schema.json"},
        ):
            with self.subTest(schema=schema), self.assertRaises(SchemaError):
                Validator(schema).errors("x")


if __name__ == "__main__":
    unittest.main()
