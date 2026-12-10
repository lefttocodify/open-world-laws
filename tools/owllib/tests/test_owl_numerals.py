from __future__ import annotations

import tempfile
import unittest
from fractions import Fraction
from pathlib import Path

from owllib import numerals
from owllib.numerals import (
    AT_LEAST,
    AT_MOST,
    FOUND,
    MISSING,
    MORE_THAN,
    UNVERIFIED,
    NumbersError,
    Quote,
    find,
    mentions,
    readings,
    table_for,
)

# Quotes from the Zedland cells on main, which are invented.
A91_EN = (
    "An amendment is adopted when at least two thirds of all members of the Assembly vote for it."
)
A91_FR = (
    "Une modification est adoptée lorsque deux tiers au moins de tous les membres de "
    "l\u2019Assemblée votent en sa faveur."
)
A92 = (
    "An amendment to Part 1 must also be approved in a referendum by more than half of "
    "the votes cast."
)
A30 = "The President is elected for a term of five years."
WAGE_EN = "The minimum wage is 12.50 per hour."
WAGE_FR = "Le salaire minimum est de 12,50 par heure."
PARTY = "A party must have at least 500 members to be registered."
AGE = "A citizen who has reached the age of 21 may be elected to the Assembly."

MINIMAL = """\
schema = "numbers/1"
language = "xx"
digits = [{ decimal = ".", thousands = [","] }]
phrases = []

[cardinals]
joiners = []
ones = []
hundreds = {}
scales = {}
words = { one = 1, two = 2 }

[fractions]
alone = []
percent = []
words = { third = 3, thirds = 3 }

[majority]
words = []
qualified = []
of = []
none = []

[bounds]
skip = []
phrases = []
"""


def stated(language: str, text: str) -> list[tuple[Fraction, str]]:
    return [(mention.value, mention.bound) for mention in mentions(text, table_for(language))]


def found(value: Fraction | int, bound: str, *quotes: tuple[str, str]) -> str:
    return find(Fraction(value), bound, [Quote(language, text) for language, text in quotes]).status


class Tables(unittest.TestCase):
    def test_every_table_reads(self) -> None:
        languages = {numerals.read(path).language for path in numerals.TABLES.glob("*.toml")}
        self.assertLessEqual({"en", "es", "fr"}, languages)

    def test_the_tables_are_read_from_beside_the_code(self) -> None:
        self.assertEqual(numerals.TABLES, Path(numerals.__file__).resolve().parents[1] / "numbers")

    def test_a_tag_with_more_subtags_uses_its_language(self) -> None:
        mexico = table_for("es-MX")
        assert mexico is not None
        self.assertEqual(mexico.language, "es")
        self.assertIsNone(table_for("de"))

    def test_a_tag_that_is_not_one(self) -> None:
        for tag in ("../en", "EN", "en/x", ""):
            with self.subTest(tag), self.assertRaises(NumbersError):
                table_for(tag)

    def read(self, text: str, name: str = "xx.toml") -> numerals.Table:
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / name
            path.write_text(text, encoding="utf-8")
            return numerals.read(path)

    def test_a_minimal_table(self) -> None:
        table = self.read(MINIMAL)
        self.assertEqual(
            [(mention.value, mention.bound) for mention in mentions("two thirds", table)],
            [(Fraction(2, 3), "")],
        )

    def test_a_broken_table_is_refused(self) -> None:
        cases = {
            "a key the contract does not have": MINIMAL + "\n[extra]\nx = 1\n",
            "a phrase in two lists": MINIMAL.replace("joiners = []", 'joiners = ["one"]'),
            "the same words written twice": MINIMAL.replace(
                "thirds = 3", 'thirds = 3, "one-third" = 3, "one third" = 3'
            ),
            "a fraction alone that is not a fraction": MINIMAL.replace(
                "alone = []\npercent = []", 'alone = ["half"]\npercent = []'
            ),
            "upper case": MINIMAL.replace("one = 1", "One = 1"),
            "a full stop in a phrase": MINIMAL.replace("percent = []", 'percent = ["p. 100"]'),
            "a decimal sign that groups thousands": MINIMAL.replace(
                'thousands = [","]', 'thousands = [",", "."]'
            ),
            "not TOML": "schema = ",
        }
        for why, text in cases.items():
            with self.subTest(why), self.assertRaises(NumbersError):
                self.read(text)

    def test_a_file_not_named_after_its_language(self) -> None:
        with self.assertRaisesRegex(NumbersError, "not named after its language"):
            self.read(MINIMAL, "yy.toml")


class Digits(unittest.TestCase):
    def styles(self, language: str) -> tuple[numerals.DigitStyle, ...]:
        table = table_for(language)
        assert table is not None
        return table.styles

    def test_spanish_digits(self) -> None:
        styles = self.styles("es")
        self.assertEqual(readings("1.500", styles), [Fraction(1500), Fraction(3, 2)])
        self.assertEqual(readings("12.50", styles), [Fraction(25, 2)])
        self.assertEqual(readings("12,50", styles), [Fraction(25, 2)])
        self.assertEqual(readings("1.234,56", styles), [Fraction(123456, 100)])
        self.assertEqual(readings("1,234.56", styles), [Fraction(123456, 100)])
        self.assertEqual(readings("0.125", styles), [Fraction(1, 8)])
        self.assertEqual(readings("500.000", styles), [Fraction(500000), Fraction(500)])

    def test_french_and_english_digits(self) -> None:
        self.assertEqual(readings("500\u202f000", self.styles("fr")), [Fraction(500000)])
        self.assertEqual(readings("12.50", self.styles("fr")), [Fraction(25, 2)])
        self.assertEqual(readings("1,500", self.styles("en")), [Fraction(1500), Fraction(3, 2)])
        self.assertEqual(readings("12,50", self.styles("en")), [Fraction(25, 2)])

    def test_digits_that_need_no_style(self) -> None:
        self.assertEqual(readings("500", ()), [Fraction(500)])
        self.assertEqual(readings("2/3", ()), [Fraction(2, 3)])
        self.assertEqual(readings("12,50", ()), [])
        self.assertEqual(readings("1/0", ()), [])

    def test_groups_of_thousands_are_whole(self) -> None:
        styles = self.styles("en")
        for digits in ("1,23", "1,2345", "0,500", "1,500.000,5", "1 000,000"):
            with self.subTest(digits):
                self.assertNotIn(Fraction(1500), readings(digits, styles))


class Mentions(unittest.TestCase):
    def test_english(self) -> None:
        cases = {
            "a two-thirds majority": [(Fraction(2, 3), AT_LEAST)],
            "a majority of the members": [(Fraction(1, 2), MORE_THAN)],
            "a majority of three fifths of the members": [(Fraction(3, 5), AT_LEAST)],
            "a qualified majority of two thirds": [(Fraction(2, 3), AT_LEAST)],
            "a qualified majority": [],
            "a relative majority": [],
            "one hundred and twenty-five": [(Fraction(125), "")],
            "five hundred thousand": [(Fraction(500000), "")],
            "two million three hundred thousand": [(Fraction(2300000), "")],
            "a quarter of the seats": [(Fraction(1, 4), "")],
            "three quarters": [(Fraction(3, 4), "")],
            "the fourth reading": [],
            "60 per cent": [(Fraction(3, 5), "")],
            "60%": [(Fraction(3, 5), "")],
            "not more than half": [(Fraction(1, 2), AT_MOST)],
            "18 or over": [(Fraction(18), AT_LEAST)],
            "more than twice": [(Fraction(2), MORE_THAN)],
            "decided unanimously": [(Fraction(1), AT_LEAST)],
            "may serve a single term": [(Fraction(1), "")],
            "two, thirds": [(Fraction(2), "")],
            "2.5 million": [(Fraction(2500000), "")],
        }
        for text, expected in cases.items():
            with self.subTest(text):
                self.assertEqual(stated("en", text), expected)

    def test_french(self) -> None:
        cases = {
            "la majorité des trois cinquièmes des suffrages exprimés": [(Fraction(3, 5), AT_LEAST)],
            "la majorité absolue des suffrages exprimés": [(Fraction(1, 2), MORE_THAN)],
            "une majorité d\u2019au moins deux tiers": [
                (Fraction(1), ""),
                (Fraction(2, 3), AT_LEAST),
            ],
            "plus de la moitié des membres": [(Fraction(1, 2), MORE_THAN)],
            "le tiers des membres": [(Fraction(1, 3), "")],
            "quatre-vingt-dix-neuf": [(Fraction(99), "")],
            "soixante et onze": [(Fraction(71), "")],
            "deux cents": [(Fraction(200), "")],
            "deux mille cinq cents": [(Fraction(2500), "")],
            "500 000 euros": [(Fraction(500000), "")],
            "10 pour cent": [(Fraction(1, 10), "")],
        }
        for text, expected in cases.items():
            with self.subTest(text):
                self.assertEqual(stated("fr", text), expected)

    def test_spanish(self) -> None:
        cases = {
            "por mayoría absoluta del Congreso": [(Fraction(1, 2), MORE_THAN)],
            "por una mayoría de tres quintos de cada una de las Cámaras": [
                (Fraction(1), ""),
                (Fraction(3, 5), AT_LEAST),
                (Fraction(1), ""),
            ],
            "por mayoría de dos tercios de ambas Cámaras": [(Fraction(2, 3), AT_LEAST)],
            "mayoría cualificada de las tres quintas partes": [(Fraction(3, 5), AT_LEAST)],
            "la mayoría relativa": [],
            "más de la mitad de los votos": [(Fraction(1, 2), MORE_THAN)],
            "las dos terceras partes de los miembros": [(Fraction(2, 3), "")],
            "la tercera parte": [(Fraction(1, 3), "")],
            "no menos de 500.000 firmas": [(Fraction(500000), AT_LEAST)],
            "treinta y cinco años": [(Fraction(35), "")],
            "dos tercios o más de los miembros": [(Fraction(2, 3), AT_LEAST)],
            # A bound after the number is read only right after it.
            "dieciocho años o más": [(Fraction(18), "")],
            "doscientos cincuenta mil": [(Fraction(250000), "")],
            "mil millones": [(Fraction(10**9), "")],
            "1,5 millones de euros": [(Fraction(1500000), "")],
            "el 10 por 100": [(Fraction(1, 10), "")],
            "el 3 %": [(Fraction(3, 100), "")],
            "no podrá ser inferior a la mitad": [(Fraction(1, 2), "less-than")],
        }
        for text, expected in cases.items():
            with self.subTest(text):
                self.assertEqual(stated("es", text), expected)

    def test_without_a_table(self) -> None:
        self.assertEqual(
            stated("de", "Mindestens 500 Mitglieder, zwei Drittel, 12,50 Euro, 2/3"),
            [(Fraction(500), ""), (Fraction(12), ""), (Fraction(50), ""), (Fraction(2, 3), "")],
        )


class Find(unittest.TestCase):
    def test_the_zedland_quotes(self) -> None:
        self.assertEqual(found(Fraction(2, 3), AT_LEAST, ("en", A91_EN)), FOUND)
        self.assertEqual(found(Fraction(2, 3), AT_LEAST, ("fr", A91_FR)), FOUND)
        self.assertEqual(found(Fraction(1, 2), MORE_THAN, ("en", A92)), FOUND)
        self.assertEqual(found(5, "", ("en", A30)), FOUND)
        self.assertEqual(found(Fraction(25, 2), "", ("en", WAGE_EN)), FOUND)
        self.assertEqual(found(Fraction(25, 2), "", ("fr", WAGE_FR)), FOUND)
        self.assertEqual(found(500, "", ("en", PARTY)), FOUND)
        self.assertEqual(found(21, "", ("en", AGE)), FOUND)

    def test_a_wrong_number_is_missing(self) -> None:
        self.assertEqual(found(4, "", ("en", A30)), MISSING)
        self.assertEqual(found(1250, "", ("en", WAGE_EN)), MISSING)
        self.assertEqual(found(12, "", ("en", WAGE_EN)), MISSING)
        self.assertEqual(found(Fraction(3, 5), AT_LEAST, ("en", A91_EN), ("fr", A91_FR)), MISSING)

    def test_a_wrong_bound_is_missing(self) -> None:
        result = find(Fraction(1, 2), AT_LEAST, [Quote("en", A92)])
        self.assertEqual(result.status, MISSING)
        self.assertEqual(result.reason, "the quote says more than 1/2, not at least 1/2")
        self.assertEqual(found(Fraction(2, 3), MORE_THAN, ("fr", A91_FR)), MISSING)

    def test_an_upper_bound_is_not_compared(self) -> None:
        self.assertEqual(found(Fraction(1, 2), AT_LEAST, ("en", "not more than half")), FOUND)

    def test_the_reason_lists_what_the_quote_states(self) -> None:
        result = find(Fraction(4), "", [Quote("en", A30)])
        self.assertEqual(result.reason, "no quote states 4; they state 5")
        result = find(Fraction(4), "", [Quote("en", "The President is elected.")])
        self.assertEqual(result.reason, "no quote states 4, nor any number")
        result = find(Fraction(4), "", [Quote("en", A30), Quote("en", A30)])
        self.assertEqual(result.reason, "no quote states 4; they state 5")

    def test_ambiguous_digits_need_a_person(self) -> None:
        self.assertEqual(found(1500, "", ("es", "una multa de 1.500 euros")), FOUND)
        result = find(Fraction(3, 2), "", [Quote("es", "una multa de 1.500 euros")])
        self.assertEqual(result.status, UNVERIFIED)
        self.assertIn("'1.500'", result.reason)

    def test_a_language_without_a_table(self) -> None:
        self.assertEqual(found(500, "", ("de", "Mindestens 500 Mitglieder")), FOUND)
        self.assertEqual(
            found(Fraction(2, 3), "", ("de", "zwei Drittel der Mitglieder")), UNVERIFIED
        )
        self.assertEqual(found(Fraction(25, 2), "", ("de", "12,50 Euro je Stunde")), UNVERIFIED)

    def test_one_quote_of_several_is_enough(self) -> None:
        self.assertEqual(found(5, "", ("de", "fünf Jahre"), ("en", A30)), FOUND)
        self.assertEqual(found(4, "", ("de", "vier Jahre"), ("en", A30)), UNVERIFIED)

    def test_no_quote(self) -> None:
        self.assertEqual(
            found(
                5,
                "",
            ),
            MISSING,
        )

    def test_show(self) -> None:
        self.assertEqual(numerals.show(Fraction(25, 2)), "12.5")
        self.assertEqual(numerals.show(Fraction(2, 3)), "2/3")
        self.assertEqual(numerals.show(Fraction(1, 2)), "1/2")
        self.assertEqual(numerals.show(Fraction(500000)), "500000")
        self.assertEqual(numerals.show(Fraction(4, 3)), "4/3")


if __name__ == "__main__":
    unittest.main()
