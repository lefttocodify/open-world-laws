"""Tests for identifiers and the paths they map to."""

from __future__ import annotations

import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))


from owllib import ids
from owllib.ids import IdError


class Jurisdictions(unittest.TestCase):
    def test_valid_ids(self) -> None:
        for jurisdiction in ("ES", "ZZ", "US-WA", "JP-13", "US-WA/seattle", "ZZ/harbour", "EU"):
            with self.subTest(jurisdiction=jurisdiction):
                self.assertTrue(ids.is_jurisdiction(jurisdiction))
        self.assertTrue(ids.is_jurisdiction("INT-ohada"))

    def test_invalid_ids(self) -> None:
        for jurisdiction in ("es", "ESP", "US-WA/Seattle", "US/WA", "INT-", "ZZ/", "ZZ/a--b", ""):
            with self.subTest(jurisdiction=jurisdiction):
                self.assertFalse(ids.is_jurisdiction(jurisdiction))

    def test_folders(self) -> None:
        cases = {
            "ES": "OWL/World/ES",
            "ES-CT": "OWL/World/ES/CT",
            "JP-13": "OWL/World/JP/N13",
            "US-WA/seattle": "OWL/World/US/WA/Seattle",
            "US-WA/king-county": "OWL/World/US/WA/KingCounty",
            "US-NY/1st-district": "OWL/World/US/NY/N1stDistrict",
            "INT-ohada": "OWL/World/INT/Ohada",
            "ZZ/harbour": "OWL/World/ZZ/Harbour",
        }
        for jurisdiction, folder in cases.items():
            with self.subTest(jurisdiction=jurisdiction):
                self.assertEqual(ids.jurisdiction_folder(jurisdiction), folder)
        self.assertEqual(ids.registry_path("ES"), "OWL/World/ES/jurisdiction.toml")
        with self.assertRaises(IdError):
            ids.jurisdiction_folder("../ES")

    def test_mirror_folders(self) -> None:
        self.assertEqual(ids.mirror_folder("ZZ/harbour"), "ZZ--harbour")
        self.assertEqual(ids.mirror_folder("ES-CT"), "ES-CT")
        with self.assertRaises(IdError):
            ids.mirror_folder("zz")


class Cells(unittest.TestCase):
    def test_split(self) -> None:
        self.assertEqual(
            ids.split_cell("US-WA/seattle:labor.minimum-wage"),
            ("US-WA/seattle", "labor.minimum-wage"),
        )
        for cell in ("ZZ", "ZZ:labor", "ZZ:Labor.minimum-wage", "zz:labor.minimum-wage"):
            with self.subTest(cell=cell), self.assertRaises(IdError):
                ids.split_cell(cell)

    def test_cell_folder(self) -> None:
        self.assertEqual(
            ids.cell_folder("ZZ:labor.minimum-wage"), "OWL/World/ZZ/Cells/LaborMinimumWage"
        )
        self.assertEqual(
            ids.cell_folder("ES-CT:gov.head-of-state.term-limit"),
            "OWL/World/ES/CT/Cells/GovHeadOfStateTermLimit",
        )

    def test_topic_module(self) -> None:
        self.assertEqual(
            ids.topic_module("labor.minimum-wage", 1), "OWL/Topics/Labor/MinimumWage/V1.lean"
        )
        self.assertEqual(
            ids.topic_module("gov.head-of-state.term-limit", 2),
            "OWL/Topics/Gov/HeadOfState/TermLimit/V2.lean",
        )
        with self.assertRaises(IdError):
            ids.topic_module("labor.minimum-wage", 0)


if __name__ == "__main__":
    unittest.main()
