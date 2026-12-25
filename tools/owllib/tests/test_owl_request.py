"""Tests for owl request-source: the checks of a request and the address of the form."""

from __future__ import annotations

import contextlib
import io
import re
import sys
import tempfile
import unittest
import urllib.parse
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import cli, request
from owllib.tests import owl_testing

ROOT = owl_testing.TOOLS.parent
FORM = owl_testing.TOOLS / "owllib" / "tests" / "fixtures" / "request-source.yml"
LINK = "https://www.boe.es/buscar/act.php?id=BOE-A-2015-11430"
SPAIN = [request.Publisher("Agencia Estatal Boletín Oficial del Estado", ("www.boe.es", "boe.es"))]
GAZETTE = request.Publisher(
    "Ministerio de Justicia, Gaceta Oficial de la República de Cuba",
    ("www.gacetaoficial.gob.cu",),
    request.OFFICIAL,
)
LEGALIS = request.Publisher(
    "elTOQUE, Legalis", ("legaliscuba.org", "api-gaceta.eltoque.com"), request.SECONDARY
)
ASSEMBLY = request.Publisher(
    "Asamblea Nacional del Poder Popular", ("www.parlamentocubano.gob.cu",), request.SECONDARY
)
FLORIDA = request.Publisher(
    "University of Florida, George A. Smathers Libraries",
    ("ufdcimages.uflib.ufl.edu",),
    request.SECONDARY,
)
FAOLEX = request.Publisher(
    "Food and Agriculture Organization of the United Nations, FAOLEX",
    ("faolex.fao.org",),
    request.SECONDARY,
)
DIRECTORIO = request.Publisher(
    "Directorio Cubano",
    ("www.directoriocubano.com",),
    request.SECONDARY,
)
CUBA = [GAZETTE, LEGALIS, ASSEMBLY, FLORIDA, FAOLEX, DIRECTORIO]
COPY = "https://api-gaceta.eltoque.com/files/goc-2016-ex11.pdf"


def query(address: str) -> dict[str, str]:
    """Return the fields of a form address, decoded, each given once."""
    parts = urllib.parse.urlsplit(address)
    fields = urllib.parse.parse_qs(parts.query, keep_blank_values=True, strict_parsing=True)
    for values in fields.values():
        assert len(values) == 1
    return {key: values[0] for key, values in fields.items()}


def run(*arguments: str) -> tuple[int, str]:
    """Run owl with the given arguments; return the exit status and the output."""
    output = io.StringIO()
    with contextlib.redirect_stdout(output):
        status = cli.main(["--root", str(ROOT), *arguments])
    return status, output.getvalue()


class Publishers(unittest.TestCase):
    def test_spain_has_its_gazette(self) -> None:
        self.assertEqual(request.publishers(ROOT, "ES"), SPAIN)

    def test_cuba_has_its_gazette_first_and_two_secondary_publishers(self) -> None:
        self.assertEqual(request.publishers(ROOT, "CU"), CUBA)

    def test_a_jurisdiction_without_publishers(self) -> None:
        self.assertEqual(request.publishers(ROOT, "FR"), [])

    def test_not_an_id(self) -> None:
        for text in ("es", "ES/", "../ES", "ES-CT/Barcelona", ""):
            with self.subTest(text=text), self.assertRaisesRegex(request.RequestError, "not a"):
                request.publishers(ROOT, text)

    def test_not_registered(self) -> None:
        with self.assertRaisesRegex(request.RequestError, "not in the registry"):
            request.publishers(ROOT, "XX")

    def test_no_law_of_its_own(self) -> None:
        with self.assertRaisesRegex(request.RequestError, "no law of its own"):
            request.publishers(ROOT, "AQ")

    def test_an_entry_that_cannot_be_read(self) -> None:
        cases = {
            "not toml": "schema = \n",
            "bad publisher": 'own_law = true\n[[publishers]]\nname = "A"\ndomains = "a.org"\n',
            "no tier": 'own_law = true\n[[publishers]]\nname = "A"\ndomains = ["a.org"]\n',
            "bad tier": (
                'own_law = true\n[[publishers]]\nname = "A"\ndomains = ["a.org"]\ntier = "mirror"\n'
            ),
        }
        for name, text in cases.items():
            with self.subTest(name=name), tempfile.TemporaryDirectory() as folder:
                owl_testing.write(Path(folder), {"OWL/World/ZZ/jurisdiction.toml": text})
                with self.assertRaises(request.RequestError):
                    request.publishers(Path(folder), "ZZ")


class Links(unittest.TestCase):
    def test_the_gazette(self) -> None:
        for link in (LINK, "https://boe.es/", "https://WWW.BOE.ES/diario_boe/"):
            with self.subTest(link=link):
                self.assertEqual(request.check_link(link, "ES", SPAIN), SPAIN[0])

    def test_the_publisher_whose_domain_the_link_is_on(self) -> None:
        cases = {
            "https://www.gacetaoficial.gob.cu/es/gaceta-oficial-no-56-extraordinaria-de-2025": (
                GAZETTE
            ),
            COPY: LEGALIS,
            "https://legaliscuba.org/gacetas": LEGALIS,
        }
        for link, publisher in cases.items():
            with self.subTest(link=link):
                self.assertEqual(request.check_link(link, "CU", CUBA), publisher)

    def test_a_refusal_lists_each_publisher_with_its_tier(self) -> None:
        with self.assertRaisesRegex(request.RequestError, "Cuba, official: www.gacetaoficial"):
            request.check_link("https://example.org/", "CU", CUBA)
        with self.assertRaisesRegex(request.RequestError, "Legalis, secondary: legaliscuba.org"):
            request.check_link("https://example.org/", "CU", CUBA)

    def test_refused(self) -> None:
        cases = {
            "http://www.boe.es/x": "https address",
            "www.boe.es/x": "https address",
            "https:///x": "https address",
            "ftp://www.boe.es/x": "https address",
            "https://user@www.boe.es/x": "no user and no port",
            "https://www.boe.es:8443/x": "no user and no port",
            "https://www.boe.es:x/": "not a valid address",
            "https://www.boe.es/x y": "a space or a control character",
            "https://www.boe.es/\nx": "a space or a control character",
            "https://example.org/": "not a domain of an approved publisher",
            "https://boe.es.example.org/": "not a domain of an approved publisher",
            "https://mirror.boe.es/": "not a domain of an approved publisher",
        }
        for link, reason in cases.items():
            with self.subTest(link=link), self.assertRaisesRegex(request.RequestError, reason):
                request.check_link(link, "ES", SPAIN)

    def test_no_publisher_yet(self) -> None:
        with self.assertRaisesRegex(request.RequestError, "source guide first"):
            request.check_link("https://www.legifrance.gouv.fr/", "FR", [])


class OfficialFirst(unittest.TestCase):
    def test_a_secondary_publisher_is_answered_with_the_rule(self) -> None:
        note = request.secondary_note(LEGALIS, "CU", CUBA)
        self.assertIn("elTOQUE, Legalis is a secondary publisher of CU.", note)
        self.assertIn(
            "official publisher's own file (Ministerio de Justicia, Gaceta Oficial de la "
            "República de Cuba, at www.gacetaoficial.gob.cu) cannot be had",
            note,
        )
        self.assertIn("say in the form where you looked for that file", note)
        self.assertIn(request.RULE, note)

    def test_an_official_publisher_needs_no_note(self) -> None:
        self.assertEqual(request.secondary_note(GAZETTE, "CU", CUBA), "")
        self.assertEqual(request.secondary_note(SPAIN[0], "ES", SPAIN), "")

    def test_no_official_publisher_listed(self) -> None:
        note = request.secondary_note(LEGALIS, "CU", [LEGALIS])
        self.assertIn("official publisher's own file cannot be had", note)


class Address(unittest.TestCase):
    def test_every_field_filled_in(self) -> None:
        wanted = request.Request("ES", LINK, "Ley 1/2000", "article 27 & 28, in Spanish", "a cell")
        address = request.form_address("lefttocodify/open-world-texts", wanted)
        self.assertTrue(
            address.startswith("https://github.com/lefttocodify/open-world-texts/issues/new?")
        )
        self.assertEqual(
            query(address),
            {
                "template": "request-source.yml",
                "title": "Source: ES, Ley 1/2000",
                "jurisdiction": "ES",
                "link": LINK,
                "provisions": "article 27 & 28, in Spanish",
                "why": "a cell",
            },
        )

    def test_fields_left_out(self) -> None:
        address = request.form_address("o/r", request.Request("ES", LINK))
        self.assertEqual(
            query(address),
            {
                "template": "request-source.yml",
                "title": "Source: ES",
                "jurisdiction": "ES",
                "link": LINK,
            },
        )

    def test_the_fields_are_the_forms(self) -> None:
        form = FORM.read_text(encoding="utf-8")
        ids = set(re.findall(r"^    id: (\S+)$", form, flags=re.MULTILINE))
        self.assertIn('title: "Source: "', form)
        wanted = request.Request("ES", LINK, "n", "p", "w")
        fields = set(query(request.form_address("o/r", wanted))) - {"template", "title"}
        self.assertLessEqual(fields, ids)
        self.assertEqual(ids - fields, {"checked"})


class CommandLine(unittest.TestCase):
    def test_a_request_opens_the_form(self) -> None:
        with mock.patch("webbrowser.open", return_value=True) as opened:
            status, output = run("request-source", "ES", LINK, "--provisions", "article 27")
        self.assertEqual(status, 0)
        address = output.splitlines()[0]
        opened.assert_called_once_with(address)
        self.assertEqual(query(address)["provisions"], "article 27")
        self.assertIn("you left out (--why)", output)

    def test_no_browser(self) -> None:
        with mock.patch("webbrowser.open") as opened:
            status, output = run("request-source", "ES", LINK, "--no-browser")
        self.assertEqual(status, 0)
        opened.assert_not_called()
        self.assertIn("issues/new?template=request-source.yml", output)

    def test_a_browser_that_does_not_open(self) -> None:
        with mock.patch("webbrowser.open", return_value=False):
            status, output = run("request-source", "ES", LINK)
        self.assertEqual(status, 0)
        self.assertIn("No browser opened", output)

    def test_a_link_to_a_secondary_publisher_says_official_first(self) -> None:
        with mock.patch("webbrowser.open") as opened:
            status, output = run("request-source", "CU", COPY, "--no-browser")
        self.assertEqual(status, 0)
        opened.assert_not_called()
        lines = output.splitlines()
        self.assertEqual(query(lines[0])["link"], COPY)
        self.assertEqual(lines[1], request.secondary_note(LEGALIS, "CU", CUBA))

    def test_a_link_to_the_official_publisher_needs_no_note(self) -> None:
        with mock.patch("webbrowser.open"):
            _, output = run("request-source", "ES", LINK, "--no-browser")
        self.assertNotIn("secondary publisher", output)

    def test_a_refused_request_opens_nothing(self) -> None:
        with mock.patch("webbrowser.open") as opened:
            status, output = run("request-source", "ES", "https://example.org/")
        self.assertEqual(status, cli.FAILED)
        opened.assert_not_called()
        self.assertIn("owl request-source: the link is on example.org", output)


if __name__ == "__main__":
    unittest.main()
