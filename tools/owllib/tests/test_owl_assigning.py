"""Tests for owl review-next, against a fake of the GitHub CLI, and for the review form."""

from __future__ import annotations

import re
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))

from owllib import assigning, assignjob, assignments
from owllib.tests import owl_testing
from owllib.tests.owl_github import FakeGitHub

FORM = owl_testing.TOOLS.parent / ".github" / "ISSUE_TEMPLATE" / "review.yml"
ASSIGNED = ["review", assignments.ASSIGNED]


def by_hand(cell: str, reader: str, kind: str) -> str:
    """Return the body of a request that names a cell, a reader and a kind, as the form does."""
    fields = zip(assignments.FIELDS, (cell, reader, kind), strict=True)
    return "".join(f"### {label}\n\n{value or '_No response_'}\n\n" for label, value in fields)


class ReviewNext(unittest.TestCase):
    def setUp(self) -> None:
        self.fake = FakeGitHub()
        self.output: list[str] = []

    def test_a_request_is_opened_as_the_form_writes_it(self) -> None:
        self.assertEqual(assigning.review_next(self.fake.github(), self.output.append), 0)
        [issue] = self.fake.issues.values()
        self.assertEqual(issue["title"], assignments.TITLE)
        self.assertEqual(issue["user"]["login"], "ana")
        request = assignjob.request_from(issue)
        self.assertTrue(request.is_request)
        self.assertEqual(assignments.hand_fields(request), (None, None))
        for commitment in assigning.COMMITMENTS:
            self.assertIn(f"- [X] {commitment}", issue["body"])
            self.assertIn(f"  - {commitment}", self.output)
        self.assertIn(issue["html_url"], self.output)
        self.assertIn("--assignment 1 ", self.output[-1])

    def test_a_request_that_waits_is_decided_first(self) -> None:
        self.fake.add_issue(assignments.TITLE, author="ana", labels=["review"])
        self.assertEqual(assigning.review_next(self.fake.github(), self.output.append), 1)
        self.assertEqual(
            self.output,
            [
                "owl review-next: #1, your review request, is open and waiting; ask again "
                "once the review workflow has decided it"
            ],
        )
        self.assertEqual(len(self.fake.issues), 1)

    def test_an_account_with_one_assignment_asks_for_a_second(self) -> None:
        labels = ["review", assignments.ASSIGNED]
        self.fake.add_issue(assignments.TITLE, author="Ana", labels=labels)
        self.assertEqual(assigning.review_next(self.fake.github(), self.output.append), 0)
        self.assertEqual(len(self.fake.issues), 2)

    def test_an_account_holds_two_assignments_at_most(self) -> None:
        labels = ["review", assignments.ASSIGNED]
        self.fake.add_issue(assignments.TITLE, author="Ana", labels=labels)
        self.fake.add_issue(assignments.TITLE, author="ana", labels=labels)
        self.assertEqual(assigning.review_next(self.fake.github(), self.output.append), 1)
        self.assertEqual(
            self.output,
            [
                "owl review-next: you hold #1 and #2, open assignments, and an account holds "
                "at most 2 at a time"
            ],
        )
        self.assertEqual(len(self.fake.issues), 2)

    def test_a_maintainers_own_dual_model_readings_are_left_out(self) -> None:
        for reader in ("", "@Ana"):
            body = by_hand("ZZ:labor.minimum-wage", reader, "dual-model")
            self.fake.add_issue(assignments.TITLE, body=body, author="ana", labels=ASSIGNED)
        self.fake.add_issue(assignments.TITLE, author="ana", labels=ASSIGNED)
        self.assertEqual(assigning.review_next(self.fake.github(), self.output.append), 0)
        self.assertEqual(len(self.fake.issues), 4)

    def test_another_kind_or_reader_counts(self) -> None:
        for reader, kind in (("", "cross-read"), ("ben", "dual-model")):
            body = by_hand("ZZ:labor.minimum-wage", reader, kind)
            self.fake.add_issue(assignments.TITLE, body=body, author="ana", labels=ASSIGNED)
        self.assertEqual(assigning.review_next(self.fake.github(), self.output.append), 1)
        self.assertEqual(
            self.output,
            [
                "owl review-next: you hold #1 and #2, open assignments, and an account holds "
                "at most 2 at a time"
            ],
        )

    def test_another_accounts_request_is_not_yours(self) -> None:
        self.fake.add_issue(assignments.TITLE, author="ben", labels=["review"])
        self.assertEqual(assigning.review_next(self.fake.github(), self.output.append), 0)
        self.assertEqual(len(self.fake.issues), 2)


class Form(unittest.TestCase):
    def setUp(self) -> None:
        self.text = FORM.read_text(encoding="utf-8")

    def test_it_is_a_request(self) -> None:
        self.assertIn(f'title: "{assignments.TITLE}"', self.text)
        self.assertIn(f"labels: [{assignments.REQUEST}]", self.text)

    def test_its_commitments_are_the_commands(self) -> None:
        folded = re.sub(r"\s+", " ", self.text)
        for commitment in assigning.COMMITMENTS:
            self.assertIn(commitment, folded)

    def test_its_fields_are_the_ones_the_job_reads(self) -> None:
        labels = re.findall(r"^      label: (.+)$", self.text, flags=re.MULTILINE)
        self.assertEqual(labels, ["Before you ask", *assignments.FIELDS])
        self.assertEqual(
            re.findall(r"^        - (cross-read|dual-model)$", self.text, flags=re.MULTILINE),
            list(assignments.KINDS),
        )


if __name__ == "__main__":
    unittest.main()
