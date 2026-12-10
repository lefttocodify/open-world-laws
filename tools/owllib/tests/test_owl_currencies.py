"""Tests for the table of currencies and its reader."""

from __future__ import annotations

import sys
import tempfile
import unittest
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import currencies
from owllib.currencies import CurrencyError

EXAMPLE = currencies.TOOLS / "schemas" / "examples" / "currencies.toml"


class Currencies(unittest.TestCase):
    def test_the_table_and_its_example_are_read(self) -> None:
        table = currencies.table()
        self.assertEqual(table["ZZD"], 2)
        self.assertEqual((table["EUR"], table["JPY"], table["KWD"], table["CLF"]), (2, 0, 3, 4))
        self.assertGreater(len(table), 150)
        self.assertEqual(currencies.read(EXAMPLE)["KWD"], 3)

    def test_a_sum_becomes_the_figure_a_text_states(self) -> None:
        self.assertEqual(currencies.figure(1250, "ZZD"), Fraction(25, 2))
        self.assertEqual(currencies.figure(500, "JPY"), Fraction(500))
        self.assertEqual(currencies.figure(1250, "KWD"), Fraction(5, 4))
        self.assertIsNone(currencies.figure(1250, "XYZ"))

    def test_a_table_that_breaks_its_contract_is_refused(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "currencies.toml"
            for text in (
                'schema = "currencies/1"\n[minor_digits]\neur = 2\n',
                'schema = "currencies/1"\n[minor_digits]\nEUR = 5\n',
                'schema = "currencies/2"\n[minor_digits]\nEUR = 2\n',
                'schema = "currencies/1"\n',
                "not toml",
            ):
                with self.subTest(text=text):
                    path.write_text(text, encoding="utf-8")
                    with self.assertRaises(CurrencyError):
                        currencies.read(path)
            with self.assertRaisesRegex(CurrencyError, "currencies.toml"):
                currencies.read(Path(folder) / "missing" / "currencies.toml")


if __name__ == "__main__":
    unittest.main()
