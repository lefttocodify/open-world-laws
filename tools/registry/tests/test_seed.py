"""Tests for the tool that seeds the jurisdiction registry."""

from __future__ import annotations

import json
import sys
import tempfile
import tomllib
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import seed
from seed import Entry, Name, SeedError

REGISTRY = """File-Date: 2026-11-30
%%
Type: language
Subtag: es
Description: Spanish
Added: 2005-10-16
%%
Type: region
Subtag: ES
Description: Spain
Added: 2005-10-16
%%
Type: region
Subtag: CS
Description: Serbia and Montenegro
Added: 2005-10-16
Deprecated: 2006-10-05
%%
Type: region
Subtag: GB
Description: United Kingdom
Added: 2005-10-16
Comments: as of 2006-03-29 GB no longer includes the Channel Islands and
  Isle of Man; see GG, JE, IM
%%
Type: region
Subtag: EU
Description: European Union
Added: 2009-07-29
%%
Type: region
Subtag: QM..QZ
Description: Private use
Added: 2005-10-16
%%
Type: region
Subtag: XA
Description: Private use
Added: 2005-10-16
%%
Type: region
Subtag: 419
Description: Latin America and the Caribbean
Added: 2005-10-16
"""


def binding(**values: str) -> dict[str, dict[str, str]]:
    return {name: {"type": "literal", "value": value} for name, value in values.items()}


def item(qid: str) -> str:
    return f"http://www.wikidata.org/entity/{qid}"


class SubtagRegistry(unittest.TestCase):
    def test_records_and_file_date(self) -> None:
        file_date, records = seed.parse_subtag_registry(REGISTRY)
        self.assertEqual(file_date, "2026-11-30")
        self.assertEqual(len(records), 8)
        self.assertEqual(
            records[3]["Comments"],
            [
                "as of 2006-03-29 GB no longer includes the Channel Islands and "
                "Isle of Man; see GG, JE, IM"
            ],
        )

    def test_only_current_two_letter_regions_that_iso_assigns(self) -> None:
        _, records = seed.parse_subtag_registry(REGISTRY)
        self.assertEqual(seed.iso_3166_1_codes(records), ["ES", "GB"])

    def test_every_exceptional_reservation_is_left_out(self) -> None:
        records = [
            {"Type": ["region"], "Subtag": [code], "Description": [code]}
            for code in sorted(seed.EXCEPTIONALLY_RESERVED)
        ]
        self.assertEqual(seed.iso_3166_1_codes(records), [])


class Items(unittest.TestCase):
    def test_one_item_per_code(self) -> None:
        bindings = [
            binding(code="ES", item=item("Q29"), label="Spain"),
            binding(code="AO", item=item("Q916"), label="Angola"),
        ]
        self.assertEqual(
            seed.choose_items(bindings, ["AO", "ES"]),
            {"AO": ("Q916", "Angola"), "ES": ("Q29", "Spain")},
        )

    def test_a_code_with_two_items_needs_a_recorded_choice(self) -> None:
        bindings = [
            binding(code="CY", item=item("Q229"), label="Cyprus"),
            binding(code="CY", item=item("Q644636"), label="Cyprus"),
        ]
        self.assertEqual(seed.choose_items(bindings, ["CY"]), {"CY": ("Q229", "Cyprus")})
        bindings = [
            binding(code="GE", item=item("Q230"), label="Georgia"),
            binding(code="GE", item=item("Q1050859"), label="Gilbert and Ellice Islands"),
        ]
        with self.assertRaisesRegex(SeedError, "GE: 2 current items"):
            seed.choose_items(bindings, ["GE"])

    def test_a_code_without_an_item_or_a_name_stops_the_seed(self) -> None:
        with self.assertRaisesRegex(SeedError, "ES: 0 current items"):
            seed.choose_items([], ["ES"])
        bindings = [{"code": {"value": "ES"}, "item": {"value": item("Q29")}}]
        with self.assertRaisesRegex(SeedError, "Q29 has no English name"):
            seed.choose_items(bindings, ["ES"])

    def test_an_answer_that_is_not_an_item_is_refused(self) -> None:
        bindings = [binding(code="ES", item="http://www.wikidata.org/entity/P297", label="x")]
        with self.assertRaises(SeedError):
            seed.choose_items(bindings, ["ES"])

    def test_queries_name_what_they_ask_for(self) -> None:
        query = seed.items_query(["ES", "PT"])
        self.assertIn('VALUES ?code { "ES" "PT" }', query)
        self.assertIn("DeprecatedRank", query)
        self.assertIn('"mul"', query)
        self.assertIn("VALUES ?item { wd:Q29 }", seed.languages_query(["Q29"]))
        self.assertIn('(wd:Q29 "es")', seed.labels_query([("Q29", "es")]))


class Languages(unittest.TestCase):
    def test_primary_subtag(self) -> None:
        self.assertEqual(seed.primary("zh-tw"), "zh")
        self.assertEqual(seed.primary("nan-latn-pehoeji"), "nan")
        self.assertEqual(seed.primary("be-tarask"), "be")
        self.assertIsNone(seed.primary("mul"))
        self.assertIsNone(seed.primary("x-private"))

    def test_native_labels_first_then_official_languages(self) -> None:
        bindings = [
            binding(item=item("Q39"), native="de", official="de"),
            binding(item=item("Q39"), native="fr", official="it"),
            binding(item=item("Q846"), official="ar"),
            binding(item=item("Q148"), native="zh-hans"),
            {"item": {"value": item("Q51")}},
        ]
        self.assertEqual(
            seed.own_languages(bindings),
            {"Q39": ["de", "fr"], "Q846": ["ar"], "Q148": ["zh"], "Q51": []},
        )

    def test_a_language_s_own_label_wins_over_the_multilingual_one(self) -> None:
        labels = [
            binding(item=item("Q916"), language="pt", label="Angola", labelLanguage="mul"),
            binding(item=item("Q39"), language="de", label="Schweiz", labelLanguage="de"),
            binding(item=item("Q39"), language="de", label="Suisse", labelLanguage="mul"),
        ]
        entries = seed.build_entries(
            {"AO": ("Q916", "Angola"), "CH": ("Q39", "Switzerland")},
            {"Q916": ["pt"], "Q39": ["de", "rm"]},
            labels,
        )
        self.assertEqual(
            entries,
            [
                Entry("AO", "Q916", "Angola", (Name("pt", "Angola"),)),
                Entry("CH", "Q39", "Switzerland", (Name("de", "Schweiz"),)),
            ],
        )


ANGOLA = Entry("AO", "Q916", "Angola", (Name("pt", "Angola"),))
ANTARCTICA = Entry("AQ", "Q51", "Antarctica", ())
CIVITAS = Entry("VA", "Q237", "Vatican City", (Name("la", 'Civitas "Vaticana"'),))


class Render(unittest.TestCase):
    def test_an_entry_records_what_the_sources_say_and_nothing_else(self) -> None:
        self.assertEqual(
            seed.render(ANGOLA),
            "\n".join(
                [
                    seed.HEADER,
                    'schema = "jurisdiction/1"',
                    'id = "AO"',
                    'name = "Angola"',
                    "native_names = [",
                    '  { language = "pt", name = "Angola" },',
                    "]",
                    "aliases = []",
                    'wikidata = "Q916"',
                    "own_law = true",
                    'calendar = ""',
                    "languages = []",
                    "relations = []",
                    "publishers = []",
                    "blocked = []",
                    "population = []",
                    "",
                ]
            ),
        )

    def test_an_entry_without_law_of_its_own_says_why(self) -> None:
        text = seed.render(ANTARCTICA)
        self.assertIn(f"# own_law is false: {seed.NO_OWN_LAW_REASON}.", text)
        data = tomllib.loads(text)
        self.assertIs(data["own_law"], False)
        self.assertEqual(data["native_names"], [])

    def test_every_key_of_the_contract_is_present_and_strings_are_escaped(self) -> None:
        schema = json.loads(
            (seed.SEED_FILE.parents[1] / "schemas/jurisdiction.schema.json").read_text("utf-8")
        )
        data = tomllib.loads(seed.render(CIVITAS))
        self.assertEqual(sorted(data), sorted(schema["required"]))
        self.assertEqual(data["native_names"], [{"language": "la", "name": 'Civitas "Vaticana"'}])


class Write(unittest.TestCase):
    def test_writes_what_is_missing_and_never_changes_a_file(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            existing = seed.entry_path(root, "AO")
            existing.parent.mkdir(parents=True)
            existing.write_text("# edited by hand\n", encoding="utf-8")
            self.assertEqual(seed.missing_entries(root, [ANGOLA, ANTARCTICA]), ["AQ"])
            written, kept = seed.write_entries(root, [ANGOLA, ANTARCTICA])
            self.assertEqual(written, ["OWL/World/AQ/jurisdiction.toml"])
            self.assertEqual(kept, ["OWL/World/AO/jurisdiction.toml"])
            self.assertEqual(existing.read_text(encoding="utf-8"), "# edited by hand\n")
            self.assertEqual(seed.missing_entries(root, [ANGOLA, ANTARCTICA]), [])

    def test_only_an_iso_3166_1_code_names_a_folder(self) -> None:
        for code in ("ZZ/harbour", "../ES", "es", "ESP"):
            with self.subTest(code), self.assertRaises(SeedError):
                seed.entry_path(Path(), code)


class SeedFile(unittest.TestCase):
    def test_the_seed_holds_every_iso_3166_1_entry_once(self) -> None:
        entries = seed.read_seed()
        codes = [entry.id for entry in entries]
        self.assertEqual(len(codes), 249)
        self.assertEqual(codes, sorted(set(codes)))
        self.assertFalse(set(codes) & seed.EXCEPTIONALLY_RESERVED)
        self.assertNotIn("ZZ", codes)
        self.assertLessEqual(seed.NO_OWN_LAW, set(codes))
        for entry in entries:
            with self.subTest(entry.id):
                self.assertRegex(entry.wikidata, r"^Q[1-9][0-9]*$")
                self.assertTrue(entry.name)
                languages = [name.language for name in entry.native_names]
                self.assertEqual(languages, sorted(set(languages)))

    def test_a_file_of_another_kind_is_refused(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "seed.json"
            path.write_text('{"schema": "board/1"}\n', encoding="utf-8")
            with self.assertRaises(SeedError):
                seed.read_seed(path)


class Registry(unittest.TestCase):
    """The registry in this repository keeps every entry the seed holds, at the top level."""

    def test_every_iso_3166_1_entry_has_its_own_top_level_folder(self) -> None:
        root = seed.SEED_FILE.parents[2]
        self.assertEqual(seed.missing_entries(root, seed.read_seed()), [])
        for entry in seed.read_seed():
            with self.subTest(entry.id):
                data = tomllib.loads(seed.entry_path(root, entry.id).read_text("utf-8"))
                self.assertEqual(data["id"], entry.id)
                self.assertEqual(data["wikidata"], entry.wikidata)


if __name__ == "__main__":
    unittest.main()
