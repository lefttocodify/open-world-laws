"""What the tests of the checks that read the lint's report share: a cell and its report.

The cell is Zedland's minimum-wage cell, as the passing example of lint-report/1
describes it, and its citations are of the mirror fixture. A test changes the report
as data, commits a change that touches the cell, and runs one check with the report,
as the verdict does. No test here runs the lint.
"""

from __future__ import annotations

import copy
import json
import tempfile
import unittest
from collections.abc import Mapping
from pathlib import Path
from typing import Any

from owllib import checks
from owllib.checks.base import Context, Outcome
from owllib.gitdata import Repository
from owllib.tests import owl_testing

ROOT = owl_testing.TOOLS.parent
EXAMPLES = owl_testing.TOOLS / "schemas" / "examples"
FOLDER = "OWL/World/ZZ/Cells/LaborMinimumWage"
CELL_TOML = (EXAMPLES / "cell-toml.toml").read_text(encoding="utf-8")
REGISTRY = (EXAMPLES / "jurisdiction.toml").read_text(encoding="utf-8")
TOPIC = "OWL/Topics/Labor/MinimumWage/V1.lean"
INTERACTIONS = "OWL/World/ZZ/Interactions.lean"
BASE: dict[str, str | bytes | None] = {
    "OWL/World/ZZ/jurisdiction.toml": REGISTRY,
    TOPIC: "-- a topic\n",
}
CELL: dict[str, str | bytes | None] = {
    f"{FOLDER}/cell.toml": CELL_TOML,
    f"{FOLDER}/Encoding.lean": "-- the encoding the report describes\n",
}
EXAMPLE: dict[str, Any] = json.loads(owl_testing.LINT_PASSED.read_text(encoding="utf-8"))
ENCODING = f"{FOLDER}/Encoding.lean"


def report() -> dict[str, Any]:
    """Return the example report as data a test may change."""
    return copy.deepcopy(EXAMPLE)


def cell_of(data: dict[str, Any]) -> dict[str, Any]:
    """Return the minimum-wage cell of a report."""
    cell: dict[str, Any] = data["cells"][0]
    return cell


def place(line: int, file: str = ENCODING) -> dict[str, Any]:
    """Return a place in a cell's file, as the report writes one."""
    return {"file": file, "line": line, "column": 3}


def citation(provision: str, version: str, quote: str, line: int = 200) -> dict[str, Any]:
    """Return a citation of a Zedland snapshot in English, as the report writes one."""
    return {
        "name": None,
        "jurisdiction": "ZZ",
        "provision": provision,
        "version": version,
        "language": "en",
        "quote": quote,
        "at": place(line),
    }


class ReportTest(unittest.TestCase):
    """A repository whose main holds Zedland and the topic, and a change on top.

    The check reads the mirror fixture `texts` at its pin, `pinned`.
    """

    check_name = ""
    texts = owl_testing.FIXTURE
    pinned = owl_testing.FIXTURE_PIN

    def setUp(self) -> None:
        self.folder = tempfile.TemporaryDirectory()
        self.repo = owl_testing.init(Path(self.folder.name) / "laws")
        self.base = owl_testing.commit(self.repo, BASE, "base")

    def tearDown(self) -> None:
        self.folder.cleanup()

    def run_check(
        self,
        data: Mapping[str, Any] | None = None,
        files: Mapping[str, str | bytes | None] | None = None,
        *,
        everything: bool = False,
        kind: str | None = None,
    ) -> Outcome:
        """Commit `files`, or the cell, and run the check with `data`, or the example."""
        owl_testing.git(self.repo, "checkout", "--quiet", "--detach", self.base)
        head = owl_testing.commit(self.repo, CELL if files is None else files, "change")
        path = Path(self.folder.name) / "lint-report.json"
        path.write_text(json.dumps(report() if data is None else data), encoding="utf-8")
        context = Context(
            ROOT,
            Repository(self.repo),
            self.base,
            head,
            kind=kind,
            mirror_folder=self.texts,
            pinned=self.pinned,
            everything=everything,
            lint_report=path,
        )
        return checks.run(context, [self.check_name])[0]
