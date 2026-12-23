"""Tests for the publisher check, with the registry's examples and the mirror fixture."""

from __future__ import annotations

import dataclasses
import sys
import tempfile
import tomllib
import unittest
from collections.abc import Mapping
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import checks
from owllib.checks import publisher
from owllib.checks.base import Context, Outcome
from owllib.checks.publisher import Publisher
from owllib.gitdata import Repository
from owllib.mirror import FolderSource, Mirror, SnapshotEntry
from owllib.tests import owl_testing

ROOT = owl_testing.TOOLS.parent
EXAMPLES = owl_testing.TOOLS / "schemas" / "examples"
ZZ_PATH = "OWL/World/ZZ/jurisdiction.toml"
HARBOUR_PATH = "OWL/World/ZZ/Harbour/jurisdiction.toml"
ZZ = (EXAMPLES / "jurisdiction.toml").read_text(encoding="utf-8")
HARBOUR = (EXAMPLES / "jurisdiction-harbour.toml").read_text(encoding="utf-8")
REGISTRY = {ZZ_PATH: ZZ, HARBOUR_PATH: HARBOUR}
# The wage act's English text, which the fixture marks official and authentic.
WAGE = "ZZ/wage-act/3@2026-01-01.en.md"
OFFICE = Publisher("Zedland Office of Legislation", "official", ("laws.zz.example",), "cc-by-4.0")
COPIES = Publisher("Zedland Law Copies", "secondary", ("copies.zz.example",), "cc-by-4.0")
COPY = "https://copies.zz.example/acts/2025/7/en"
# A secondary publisher after the official one, as Cuba's entry lists Legalis.
SECONDARY = """
[[publishers]]
name = "Zedland Law Copies"
tier = "secondary"
domains = ["copies.zz.example"]
licence = "cc-by-4.0"
"""
PASSED = (
    "30 snapshots at the pin, each on a domain of its publisher, with that publisher's "
    "licence and a tier that fits it"
)
AUTHENTIC = "it says that it is authentic, but a text from a secondary publisher never is"


def wage() -> SnapshotEntry:
    """Return the wage act's entry, as the fixture mirror lists it."""
    reader = Mirror(FolderSource(owl_testing.FIXTURE), owl_testing.FIXTURE_MANIFEST_SHA256)
    entry = reader.snapshot_entry(WAGE)
    assert entry is not None
    return entry


def changed(entry: SnapshotEntry, **fields: object) -> SnapshotEntry:
    """Return an entry with fields changed, in its fields and where they are typed too."""
    given = {**entry.fields, **fields}
    return dataclasses.replace(
        entry, url=str(given["url"]), licence=str(given["licence"]), fields=given
    )


def edited(text: str, old: str, new: str) -> str:
    """Return a registry entry with a passage that occurs once replaced."""
    assert text.count(old) == 1, old
    return text.replace(old, new)


class Entry(unittest.TestCase):
    """One snapshot entry, read against the publishers of a registry entry."""

    def problems(self, entry: SnapshotEntry, *publishers: Publisher) -> list[str]:
        return publisher.entry_problems(entry, publishers or (OFFICE, COPIES))

    def test_the_official_publisher_s_text(self) -> None:
        self.assertEqual(self.problems(wage()), [])

    def test_an_official_text_typed_out_from_scans(self) -> None:
        self.assertEqual(self.problems(changed(wage(), tier="official-transcribed")), [])

    def test_the_host_as_a_link_may_write_it(self) -> None:
        for url in ("https://LAWS.zz.example/acts/2025/7/en", "http://laws.zz.example:80/x"):
            with self.subTest(url=url):
                self.assertEqual(self.problems(changed(wage(), url=url)), [])

    def test_a_secondary_publisher_s_text(self) -> None:
        entry = changed(wage(), url=COPY, publisher=COPIES.name, tier="secondary", authentic=False)
        self.assertEqual(self.problems(entry), [])

    def test_a_secondary_publisher_s_text_marked_official(self) -> None:
        entry = changed(wage(), url=COPY, publisher=COPIES.name, authentic=False)
        self.assertEqual(
            self.problems(entry),
            [
                "its tier is 'official', but the registry lists 'Zedland Law Copies' as "
                "secondary, whose texts are secondary"
            ],
        )

    def test_a_secondary_publisher_s_text_marked_authentic(self) -> None:
        entry = changed(wage(), url=COPY, publisher=COPIES.name, tier="secondary")
        self.assertEqual(self.problems(entry), [AUTHENTIC])

    def test_a_secondary_publisher_s_text_marked_official_and_authentic(self) -> None:
        entry = changed(wage(), url=COPY, publisher=COPIES.name)
        self.assertEqual(len(self.problems(entry)), 2)
        self.assertEqual(self.problems(entry)[1], AUTHENTIC)

    def test_a_text_marked_secondary_on_the_official_publisher_s_domain(self) -> None:
        tier = (
            "its tier is 'secondary', but the registry lists 'Zedland Office of Legislation' "
            "as official, whose texts are official or official-transcribed"
        )
        self.assertEqual(self.problems(changed(wage(), tier="secondary", authentic=False)), [tier])
        self.assertEqual(self.problems(changed(wage(), tier="secondary")), [tier, AUTHENTIC])

    def test_a_host_on_no_publisher_s_domain(self) -> None:
        for url, host in (
            ("https://mirror.example/acts/2025/7/en", "mirror.example"),
            ("https://www.laws.zz.example/acts/2025/7/en", "www.laws.zz.example"),
            ("https://laws.zz.example.mirror.example/acts", "laws.zz.example.mirror.example"),
            ("https://laws.zz.example@mirror.example/acts", "mirror.example"),
        ):
            with self.subTest(url=url):
                self.assertEqual(
                    self.problems(changed(wage(), url=url)),
                    [
                        f"its url is on {host}, which is not a domain of a publisher that the "
                        "registry lists for ZZ"
                    ],
                )

    def test_a_url_with_no_host(self) -> None:
        self.assertEqual(
            self.problems(changed(wage(), url="laws.zz.example/acts/2025/7/en")),
            ["its url, laws.zz.example/acts/2025/7/en, names no host"],
        )

    def test_a_publisher_that_is_not_the_domain_s(self) -> None:
        domain = "laws.zz.example is a domain of 'Zedland Office of Legislation'"
        self.assertEqual(
            self.problems(changed(wage(), publisher=COPIES.name)),
            [f"its publisher is 'Zedland Law Copies', but {domain}"],
        )
        self.assertEqual(
            self.problems(changed(wage(), publisher=None)),
            [f"its publisher is empty, but {domain}"],
        )

    def test_a_licence_that_is_not_the_publisher_s(self) -> None:
        self.assertEqual(
            self.problems(changed(wage(), licence="es-boe-2024")),
            [
                "its licence is es-boe-2024, but the registry lists 'Zedland Office of "
                "Legislation' under cc-by-4.0"
            ],
        )

    def test_a_tier_that_jurisdiction_1_does_not_have(self) -> None:
        unknown = dataclasses.replace(OFFICE, tier="unofficial")
        self.assertEqual(
            self.problems(wage(), unknown),
            [
                "the registry gives 'Zedland Office of Legislation' the tier 'unofficial', "
                "which jurisdiction/1 does not have"
            ],
        )

    def test_two_publishers_on_one_domain(self) -> None:
        shared = dataclasses.replace(COPIES, domains=OFFICE.domains)
        copy = changed(wage(), publisher=COPIES.name, tier="secondary", authentic=False)
        self.assertEqual(self.problems(wage(), OFFICE, shared), [])
        self.assertEqual(self.problems(copy, OFFICE, shared), [])


class Listed(unittest.TestCase):
    def test_the_publishers_of_a_registry_entry(self) -> None:
        self.assertEqual(publisher.listed(tomllib.loads(ZZ + SECONDARY)), [OFFICE, COPIES])

    def test_what_is_not_a_publisher_is_passed_over(self) -> None:
        entry = {
            "publishers": [
                "a name",
                {"name": "N", "tier": "official", "domains": ["n.example", 3], "licence": "l"},
                {"name": "M", "domains": "m.example"},
            ]
        }
        self.assertEqual(
            publisher.listed(entry),
            [Publisher("N", "official", ("n.example",), "l"), Publisher("M", "", (), "")],
        )
        self.assertEqual(publisher.listed({}), [])


class Said(unittest.TestCase):
    def test_a_few_snapshots_are_each_named(self) -> None:
        self.assertEqual(publisher.said("a problem", ["a", "b", "c"]), "a, b, c: a problem")

    def test_the_rest_are_counted(self) -> None:
        self.assertEqual(
            publisher.said("a problem", ["a", "b", "c", "d", "e"]),
            "a, b, c and 2 more: a problem",
        )


class Check(unittest.TestCase):
    """Every snapshot of the mirror fixture, read against a registry the change leaves."""

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.repo = owl_testing.init(Path(self.folder.name) / "laws")
        self.base = owl_testing.commit(self.repo, {"README.md": "laws\n"}, "base")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def context(self, files: Mapping[str, str], mirror: Path = owl_testing.FIXTURE) -> Context:
        head = owl_testing.commit(self.repo, files, "change")
        return Context(
            ROOT,
            Repository(self.repo),
            self.base,
            head,
            mirror_folder=mirror,
            pinned=owl_testing.FIXTURE_PIN,
        )

    def check(self, files: Mapping[str, str]) -> Outcome:
        return publisher.check(self.context(files))

    def assert_problems(self, files: Mapping[str, str], *endings: str) -> None:
        result = self.check(files)
        self.assertFalse(result.passed)
        self.assertEqual(len(result.problems), len(endings), result.problems)
        for problem, ending in zip(result.problems, endings, strict=True):
            self.assertTrue(problem.endswith(ending), problem)

    def test_the_registry_s_examples(self) -> None:
        result = self.check(REGISTRY)
        self.assertTrue(result.passed, result.problems)
        self.assertEqual(result.notes, (PASSED,))

    def test_a_secondary_publisher_beside_the_official_one(self) -> None:
        result = self.check({**REGISTRY, ZZ_PATH: ZZ + SECONDARY})
        self.assertTrue(result.passed, result.problems)

    def test_an_official_publisher_s_texts_when_the_registry_lists_it_as_secondary(self) -> None:
        self.assert_problems(
            {**REGISTRY, ZZ_PATH: edited(ZZ, 'tier = "official"', 'tier = "secondary"')},
            " and 23 more: its tier is 'official', but the registry lists 'Zedland Office of "
            "Legislation' as secondary, whose texts are secondary",
            f" and 15 more: {AUTHENTIC}",
        )

    def test_texts_on_a_domain_the_registry_does_not_list(self) -> None:
        self.assert_problems(
            {**REGISTRY, ZZ_PATH: edited(ZZ, '["laws.zz.example"]', '["www.laws.zz.example"]')},
            " and 23 more: its url is on laws.zz.example, which is not a domain of a publisher "
            "that the registry lists for ZZ",
        )

    def test_texts_whose_publisher_the_registry_names_otherwise(self) -> None:
        name = 'name = "Zedland Office of Legislation"'
        self.assert_problems(
            {**REGISTRY, ZZ_PATH: edited(ZZ, name, 'name = "Zedland Law Copies"')},
            " and 23 more: its publisher is 'Zedland Office of Legislation', but "
            "laws.zz.example is a domain of 'Zedland Law Copies'",
        )

    def test_texts_under_another_licence(self) -> None:
        self.assert_problems(
            {**REGISTRY, ZZ_PATH: edited(ZZ, 'licence = "cc-by-4.0"', 'licence = "es-boe-2024"')},
            " and 23 more: its licence is cc-by-4.0, but the registry lists 'Zedland Office of "
            "Legislation' under es-boe-2024",
        )

    def test_a_place_whose_texts_the_mirror_holds_with_no_registry_entry(self) -> None:
        missing = (
            "ZZ/harbour: the pinned mirror holds its texts, but "
            "OWL/World/ZZ/Harbour/jurisdiction.toml is missing or not valid TOML"
        )
        for files in ({ZZ_PATH: ZZ}, {**REGISTRY, HARBOUR_PATH: "publishers = [\n"}):
            with self.subTest(files=sorted(files)):
                self.assertEqual(self.check(files).problems, (missing,))

    def test_a_mirror_that_cannot_be_read_fails(self) -> None:
        context = self.context(REGISTRY, mirror=Path(self.folder.name) / "no-mirror")
        (result,) = checks.run(context, ["publisher"])
        self.assertFalse(result.passed)
        self.assertIn("manifest.json is missing", result.problems[0])

    def test_it_runs_after_the_hash_check(self) -> None:
        names = list(checks.CHECKS)
        self.assertEqual(names[names.index("hash") + 1], "publisher")
        self.assertIs(checks.CHECKS["publisher"].run, publisher.check)


if __name__ == "__main__":
    unittest.main()
