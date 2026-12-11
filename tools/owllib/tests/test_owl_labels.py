"""Tests of the list of labels: every label the project's code, workflows and forms use is in it.

Maintainers create the labels from .github/labels.yml by hand, so a label that the code,
a workflow or an issue form uses and the list leaves out is one that no maintainer is
told to create.
"""

from __future__ import annotations

import re
import sys
import unittest
from dataclasses import dataclass
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import assignments, claims, verdict
from owllib.tests import owl_testing

GITHUB = owl_testing.TOOLS.parent / ".github"
LABELS = GITHUB / "labels.yml"
FORMS = GITHUB / "ISSUE_TEMPLATE"
WORKFLOWS = GITHUB / "workflows"

ENTRY_RE = re.compile(
    r'^- name: "?(?P<name>[^"\n]+?)"?\n'
    r'  color: "(?P<color>[^"\n]*)"\n'
    r"  description: (?P<description>[^\n]*)$",
    re.MULTILINE,
)
NAME_RE = re.compile(r"^- name:", re.MULTILINE)
COLOR_RE = re.compile(r"[0-9a-f]{6}")
FORM_LABELS_RE = re.compile(r"^labels: \[(?P<labels>[^\]\n]*)\]$", re.MULTILINE)
WORKFLOW_LABEL_RE = re.compile(r"labels\.\*\.name, '(?P<label>[^'\n]+)'")
DESCRIPTION_LIMIT = 100


@dataclass(frozen=True)
class Label:
    """A label as the list gives it."""

    name: str
    color: str
    description: str


def listed() -> list[Label]:
    """Return the labels of .github/labels.yml, in the order it lists them."""
    text = LABELS.read_text(encoding="utf-8")
    return [Label(m["name"], m["color"], m["description"]) for m in ENTRY_RE.finditer(text)]


def written_by_the_code() -> dict[str, str]:
    """Return each label the jobs add or look for, with where it comes from."""
    used = {
        claims.CLAIM: "claims.CLAIM",
        claims.FAILING: "claims.FAILING",
        assignments.REQUEST: "assignments.REQUEST",
    }
    used.update(dict.fromkeys(claims.OUTCOMES, "claims.OUTCOMES"))
    used.update(dict.fromkeys(assignments.OUTCOMES, "assignments.OUTCOMES"))
    used.update(dict.fromkeys(verdict.KIND_LABELS.values(), "verdict.KIND_LABELS"))
    return used


def given_by_the_forms() -> dict[str, str]:
    """Return each label an issue form gives its issue, with the form's file name."""
    used: dict[str, str] = {}
    for form in sorted(FORMS.glob("*.yml")):
        for match in FORM_LABELS_RE.finditer(form.read_text(encoding="utf-8")):
            for label in match["labels"].split(","):
                used[label.strip().strip("\"'")] = form.name
    return used


def tested_by_the_workflows() -> dict[str, str]:
    """Return each label a workflow's condition looks for, with the workflow's file name."""
    used: dict[str, str] = {}
    for workflow in sorted(WORKFLOWS.glob("*.yml")):
        for match in WORKFLOW_LABEL_RE.finditer(workflow.read_text(encoding="utf-8")):
            used[match["label"]] = workflow.name
    return used


class TheList(unittest.TestCase):
    def test_every_entry_has_a_name_a_colour_and_a_description(self) -> None:
        entries = listed()
        text = LABELS.read_text(encoding="utf-8")
        self.assertEqual(len(entries), len(NAME_RE.findall(text)))
        for label in entries:
            with self.subTest(label.name):
                self.assertRegex(label.color, COLOR_RE)
                self.assertEqual(len(label.color), 6)
                self.assertTrue(label.description)
                self.assertLess(len(label.description), DESCRIPTION_LIMIT)

    def test_no_label_is_listed_twice(self) -> None:
        names = [label.name for label in listed()]
        self.assertEqual(len(names), len(set(names)))


class EveryLabelUsedIsListed(unittest.TestCase):
    def setUp(self) -> None:
        self.names = {label.name for label in listed()}

    def test_every_label_the_jobs_write_or_read(self) -> None:
        for label, where in written_by_the_code().items():
            with self.subTest(label, source=where):
                self.assertIn(label, self.names)

    def test_every_label_an_issue_form_gives(self) -> None:
        used = given_by_the_forms()
        self.assertIn("claim", used)
        self.assertIn("review", used)
        for label, form in used.items():
            with self.subTest(label, form=form):
                self.assertIn(label, self.names)

    def test_every_label_a_workflow_looks_for(self) -> None:
        used = tested_by_the_workflows()
        self.assertEqual(used.get("claim"), "claims.yml")
        self.assertEqual(used.get("review"), "claims.yml")
        for label, workflow in used.items():
            with self.subTest(label, workflow=workflow):
                self.assertIn(label, self.names)

    def test_the_review_requests_labels_are_the_jobs(self) -> None:
        self.assertEqual(assignments.REQUEST, "review")
        self.assertEqual(
            assignments.OUTCOMES,
            ("review: assigned", "review: refused", "review: released", "review: expired"),
        )


class TheParser(unittest.TestCase):
    def test_a_quoted_and_a_plain_name_are_read_alike(self) -> None:
        text = (
            '- name: "claim: granted"\n  color: "0e8a16"\n  description: Granted.\n'
            '- name: claim\n  color: "1d76db"\n  description: A claim.\n'
        )
        found = [(m["name"], m["color"], m["description"]) for m in ENTRY_RE.finditer(text)]
        self.assertEqual(
            found, [("claim: granted", "0e8a16", "Granted."), ("claim", "1d76db", "A claim.")]
        )

    def test_a_form_with_two_labels_gives_both(self) -> None:
        match = FORM_LABELS_RE.search('name: X\nlabels: [claim, "needs a person"]\n')
        assert match is not None
        labels = [label.strip().strip("\"'") for label in match["labels"].split(",")]
        self.assertEqual(labels, ["claim", "needs a person"])


if __name__ == "__main__":
    unittest.main()
