"""Tests for reading texts-pin.toml."""

from __future__ import annotations

import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import pin
from owllib.pin import PinError
from owllib.tests import owl_testing

COMMIT = owl_testing.FIXTURE_COMMIT
MANIFEST_SHA256 = owl_testing.FIXTURE_MANIFEST_SHA256
PINNED_AT = owl_testing.FIXTURE_PIN.pinned_at
PINNED = f"""schema = "texts-pin/1"
repo = "lefttocodify/open-world-texts"
commit = "{COMMIT}"
manifest_sha256 = "{MANIFEST_SHA256}"
pinned_at = "{PINNED_AT}"
"""


class Parse(unittest.TestCase):
    def test_a_pin(self) -> None:
        parsed = pin.parse(PINNED)
        self.assertTrue(parsed.is_set)
        self.assertEqual(parsed.commit, COMMIT)
        self.assertEqual(parsed.manifest_sha256, MANIFEST_SHA256)
        self.assertEqual(parsed.url, "https://github.com/lefttocodify/open-world-texts.git")

    def test_nothing_pinned(self) -> None:
        text = PINNED.replace(COMMIT, "0" * 40).replace(MANIFEST_SHA256, "0" * 64)
        self.assertFalse(pin.parse(text).is_set)

    def test_refused(self) -> None:
        cases = {
            "half unpinned": PINNED.replace(COMMIT, "0" * 40),
            "short commit": PINNED.replace(COMMIT, COMMIT[:7]),
            "upper case": PINNED.replace(MANIFEST_SHA256, MANIFEST_SHA256.upper()),
            "another schema": PINNED.replace("texts-pin/1", "texts-pin/2"),
            "an extra key": PINNED + 'note = "x"\n',
            "not toml": PINNED + "=\n",
            "local time": PINNED.replace(PINNED_AT, PINNED_AT.removesuffix("Z")),
        }
        for name, text in cases.items():
            with self.subTest(case=name), self.assertRaises(PinError):
                pin.parse(text)

    def test_read_from_a_folder(self) -> None:
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            with self.assertRaisesRegex(PinError, "missing"):
                pin.read(root)
            (root / pin.PIN_FILE).write_text(PINNED, encoding="utf-8")
            self.assertEqual(pin.read(root).repo, "lefttocodify/open-world-texts")

    def test_the_repository_pin_is_valid(self) -> None:
        pin.read(owl_testing.TOOLS.parent)


if __name__ == "__main__":
    unittest.main()
