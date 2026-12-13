"""Tests for the world a checkout describes: jurisdictions, topics and merged cells."""

from __future__ import annotations

import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import world
from owllib.tests import owl_testing

ROOT = owl_testing.TOOLS.parent
MINIMUM_WAGE = "labor.minimum-wage"
TERM_LIMIT = "gov.head-of-state.term-limit"


class TopicIds(unittest.TestCase):
    def test_read_back_from_folders(self) -> None:
        cases = {
            ("Labor", "MinimumWage"): MINIMUM_WAGE,
            ("Gov", "HeadOfState", "TermLimit"): TERM_LIMIT,
            ("Gov", "Office", "EligibilityAge"): "gov.office.eligibility-age",
        }
        for folders, topic in cases.items():
            with self.subTest(topic=topic):
                self.assertEqual(world.topic_id(folders), topic)


class Read(unittest.TestCase):
    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.root = Path(self.folder.name)

    def tearDown(self) -> None:
        self.folder.cleanup()

    def test_a_small_world(self) -> None:
        owl_testing.make_world(self.root, merged=["ZZ:labor.minimum-wage"])
        owl_testing.write(
            self.root,
            {
                "OWL/Topics/Labor/MinimumWage/V2.lean": "-- a later version\n",
                "OWL/Topics/README.md": "not a topic\n",
                "OWL/Topics/Labor/notes/V1.lean": "a folder that is no topic\n",
                "OWL/Topics/Labor/MinimumWage/V0.lean": "no version 0\n",
            },
        )
        found = world.read(self.root)
        self.assertEqual(set(found.jurisdictions), {"ZZ", "ZZ/harbour", "AQ"})
        self.assertEqual(found.topics, {MINIMUM_WAGE: 2, TERM_LIMIT: 1})
        self.assertEqual(found.merged, frozenset({"ZZ:labor.minimum-wage"}))

    def test_refusals(self) -> None:
        owl_testing.make_world(
            self.root,
            places={
                **dict.fromkeys(("ZZ", "XX", "YY", "UU", "VV", "WW"), True),
                "AQ": False,
            },
            blocked={"XX": [MINIMUM_WAGE], "YY": ["*"], "WW": ["*"]},
            merged=["ZZ:gov.head-of-state.term-limit"],
            guides=["ZZ", "XX", "YY", "WW"],
            publishers=["ZZ", "XX", "YY", "VV"],
        )
        found = world.read(self.root)
        cases = {
            "ZZ:labor.minimum-wage": None,
            "ZZ labor": "is not a cell id",
            "QQ:labor.minimum-wage": "QQ is not in the registry",
            "AQ:labor.minimum-wage": "no law of its own",
            "ZZ:labor.overtime": "is not a topic defined in OWL/Topics/",
            "XX:labor.minimum-wage": "is blocked: No source",
            "XX:gov.head-of-state.term-limit": None,
            "YY:gov.head-of-state.term-limit": "is blocked",
            "ZZ:gov.head-of-state.term-limit": "has merged",
            "UU:labor.minimum-wage": "UU has no source guide yet, so nobody can write its cells",
            "VV:labor.minimum-wage": "VV has no source guide yet, so nobody can write its cells",
            "WW:labor.minimum-wage": (
                "WW has a source guide but no publisher in OWL/World/WW/jurisdiction.toml yet, so "
                "nobody can write its cells: a maintainer records one once the guide is reviewed"
            ),
        }
        for cell, reason in cases.items():
            with self.subTest(cell=cell):
                refusal = found.refusal(cell)
                if reason is None:
                    self.assertIsNone(refusal)
                else:
                    self.assertIn(reason, refusal or "")

    def test_open_cells_a_place_first_then_below_it(self) -> None:
        owl_testing.make_world(
            self.root,
            places={"ZZ": True, "ZZ/harbour": True, "ZY": True, "ZZ-AB": True},
            merged=["ZZ:labor.minimum-wage"],
            guides=["ZZ", "ZZ/harbour", "ZY", "ZZ-AB"],
        )
        found = world.read(self.root)
        self.assertEqual(
            found.open_cells("ZZ"),
            [
                "ZZ:gov.head-of-state.term-limit",
                "ZZ-AB:gov.head-of-state.term-limit",
                "ZZ-AB:labor.minimum-wage",
                "ZZ/harbour:gov.head-of-state.term-limit",
                "ZZ/harbour:labor.minimum-wage",
            ],
        )
        self.assertEqual(
            found.open_cells("ZZ/harbour", MINIMUM_WAGE), ["ZZ/harbour:labor.minimum-wage"]
        )
        self.assertEqual(len(found.open_cells()), 7)

    def test_places_to_open_first(self) -> None:
        owl_testing.make_world(
            self.root,
            places={"ZZ": True, "ZZ/harbour": True, "ZZ-AB": True, "YY": True, "AQ": False},
            merged=["YY:labor.minimum-wage"],
            guides=["ZZ", "ZZ-AB"],
            publishers=["ZZ", "YY"],
        )
        found = world.read(self.root)
        self.assertEqual(found.guides, frozenset({"ZZ", "ZZ-AB"}))
        self.assertEqual(found.unopened_places(), ["YY", "ZZ-AB", "ZZ/harbour"])
        self.assertEqual(found.unopened_places("ZZ"), ["ZZ-AB", "ZZ/harbour"])
        self.assertEqual(found.unopened_places("ZZ/harbour"), ["ZZ/harbour"])
        self.assertEqual(found.unopened_places("AQ"), [])
        cases = {
            "ZZ/harbour:labor.minimum-wage": True,
            "ZZ-AB:labor.minimum-wage": True,
            "YY:gov.head-of-state.term-limit": True,
            "YY:labor.minimum-wage": False,
            "ZZ:labor.minimum-wage": False,
            "AQ:labor.minimum-wage": False,
            "YY:labor.overtime": False,
            "QQ:labor.minimum-wage": False,
            "YY labor": False,
        }
        for cell, expected in cases.items():
            with self.subTest(cell=cell):
                self.assertIs(found.must_open(cell), expected)
        self.assertEqual(
            found.open_cells("ZZ"), ["ZZ:gov.head-of-state.term-limit", "ZZ:labor.minimum-wage"]
        )

    def test_an_entry_that_cannot_be_read(self) -> None:
        cases = {
            "not toml": "id = \n",
            "no own_law": 'id = "ZZ"\n',
            "a bad block": 'id = "ZZ"\nown_law = true\nblocked = [{ topic = 1 }]\n',
        }
        for name, text in cases.items():
            with self.subTest(name=name), tempfile.TemporaryDirectory() as folder:
                owl_testing.write(Path(folder), {"OWL/World/ZZ/jurisdiction.toml": text})
                with self.assertRaises(world.WorldError):
                    world.read(Path(folder))

    def test_the_repository(self) -> None:
        found = world.read(ROOT)
        self.assertGreaterEqual(len(found.jurisdictions), 249)
        self.assertFalse(found.jurisdictions["AQ"].own_law)
        self.assertTrue(found.jurisdictions["ES"].own_law)
        self.assertLessEqual({"ES", "ZZ", "ZZ/harbour"}, found.guides)
        for place in found.guides:
            with self.subTest(place=place):
                self.assertTrue(found.jurisdictions[place].own_law)
        unopened = found.unopened_places()
        for place in ("ES", "ZZ", "ZZ/harbour"):
            with self.subTest(place=place):
                self.assertTrue(found.jurisdictions[place].has_publisher)
                self.assertNotIn(place, unopened)
        self.assertNotIn("AQ", unopened)
        self.assertGreater(len(unopened), 100)


if __name__ == "__main__":
    unittest.main()
