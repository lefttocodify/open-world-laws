"""Run a review's cases against the cell's encoding, and draft its mismatches.

`owl review <cell> --assignment <n> --score` builds the cell's Encoding with lake, then
runs `lake exe owl-audit score` on the review's Cases.lean. That program elaborates
each case as the build would, and for each that fails it evaluates both sides of each
equation in it, so the reader sees what the encoding answered without reading a failed
build. This module lists the cases as that program does, and drafts a [[mismatches]]
table of review/1 for each case that fails, with what the run can fill in: the case,
its statement, what it expects and what the encoding answered. The reader writes the
rest: the date, the facts, the provision relied on, the ending, the reason and the
pull request.

It runs the cell's code on the reader's machine. No check runs it: in CI, the build
proves the cases that a review keeps.
"""

from __future__ import annotations

import json
import os
import subprocess
from collections.abc import Callable, Mapping, Sequence
from dataclasses import dataclass
from pathlib import Path
from typing import Any

from owllib import ids
from owllib.checks.base import counted
from owllib.lintreport import not_started
from owllib.scaffold import REVIEWS, toml_string

LAKE = "lake"
SCORE = (LAKE, "exe", "owl-audit", "score")
CASES = "Cases.lean"
ALL_HOLD = 0
SOME_FAIL = 1
LAST_LINES = 20
DRAFT_NOTE = (
    "A case that fails is a mismatch: find which reading the text supports, then record it in "
    "review.toml. A draft of each table follows. Write its date, its facts, the provision it "
    "relies on (one of provisions), its ending (fixed, withdrawn or blocker), the reason and, "
    "for fixed and blocker, the pull request that changed the cell. A case that ends withdrawn "
    "or blocker leaves Cases.lean; one that ends fixed stays, and holds once the amendment is "
    "merged."
)


class ScoreError(Exception):
    """The cases could not be run, and why."""


@dataclass(frozen=True)
class Failure:
    """A part of a case's statement that does not hold, and both its sides if it is one."""

    part: str
    expected: str | None
    answered: str | None


@dataclass(frozen=True)
class CaseScore:
    """How one case went."""

    name: str
    line: int
    statement: str
    holds: bool
    failures: tuple[Failure, ...]
    errors: tuple[str, ...]
    """What Lean said when it did not accept the case, other than that it is false."""


Runner = Callable[[Sequence[str], Path], subprocess.CompletedProcess[str]]


def run_program(arguments: Sequence[str], root: Path) -> subprocess.CompletedProcess[str]:
    """Run a program in the checkout, and capture what it writes."""
    return subprocess.run(list(arguments), cwd=root, capture_output=True, text=True, check=False)


def tail(text: str) -> str:
    """Return the last lines of what a program wrote."""
    return "\n".join(text.strip().splitlines()[-LAST_LINES:])


def cases_path(cell: str, assignment: int) -> str:
    """Return the path of a review's Cases.lean.

    Raises:
        ids.IdError: the cell id is not one.
    """
    return f"{ids.cell_folder(cell)}/{REVIEWS}/{assignment}/{CASES}"


def optional(value: object) -> str | None:
    """Return a value the score writes as a string or null."""
    return None if value is None else str(value)


def case_score(item: Mapping[str, Any]) -> CaseScore:
    """Read one case from the score's JSON."""
    return CaseScore(
        name=str(item["name"]),
        line=int(item["line"]),
        statement=str(item["statement"]),
        holds=bool(item["holds"]),
        failures=tuple(
            Failure(str(part["part"]), optional(part["expected"]), optional(part["answered"]))
            for part in item["failures"]
        ),
        errors=tuple(str(error) for error in item["errors"]),
    )


def run(root: Path, arguments: Sequence[str], runner: Runner) -> subprocess.CompletedProcess[str]:
    """Run lake in the checkout.

    Raises:
        ScoreError: lake could not start.
    """
    try:
        return runner(arguments, root)
    except OSError as error:
        raise ScoreError(
            f"lake could not start: {not_started(arguments, error, os.environ)}"
        ) from error


def score(root: Path, cell: str, assignment: int, runner: Runner | None = None) -> list[CaseScore]:
    """Build the cell's encoding, then run the review's cases against it.

    Raises:
        ScoreError: the cell id is not one, the review's Cases.lean is missing, the
            encoding does not build, or the cases could not be run.
    """
    lake = runner or run_program
    try:
        folder = ids.cell_folder(cell)
        path = cases_path(cell, assignment)
    except ids.IdError as error:
        raise ScoreError(str(error)) from error
    if not (root / path).is_file():
        raise ScoreError(
            f"{path} is missing; owl review {cell} --assignment {assignment} --model <model> "
            "writes it"
        )
    built = run(root, (LAKE, "build", f"{folder.replace('/', '.')}.Encoding"), lake)
    if built.returncode != 0:
        raise ScoreError(
            f"the cell's encoding does not build:\n{tail(built.stdout + built.stderr)}"
        )
    ran = run(root, (*SCORE, path, "--json"), lake)
    if ran.returncode not in (ALL_HOLD, SOME_FAIL):
        raise ScoreError(f"the cases could not be run:\n{tail(ran.stdout + ran.stderr)}")
    try:
        return [case_score(item) for item in json.loads(ran.stdout)["cases"]]
    except (ValueError, KeyError, TypeError) as error:
        raise ScoreError(
            f"owl-audit score wrote something other than its report: {error}"
        ) from error


def listing(scores: Sequence[CaseScore]) -> list[str]:
    """Return the lines that show each case's score, as owl-audit score writes them."""
    lines: list[str] = []
    for case in scores:
        if case.holds:
            lines.append(f"holds  {case.name}")
            continue
        lines.append(f"FAILS  {case.name}, line {case.line}")
        for failure in case.failures:
            if failure.expected is not None and failure.answered is not None:
                lines += [
                    f"       {failure.part}",
                    f"         the cell answers: {failure.answered}",
                    f"         the case expects: {failure.expected}",
                ]
            else:
                lines.append(f"       false: {failure.part}")
        lines += [f"       Lean did not accept it: {error}" for error in case.errors]
    held = sum(case.holds for case in scores)
    lines.append(f"{counted(len(scores), 'case', 'cases')}: {held} hold, {len(scores) - held} fail")
    return lines


def draft(case: CaseScore) -> str:
    """Return a [[mismatches]] table for a case that fails, with what the reader writes empty."""
    sides = [
        part for part in case.failures if part.expected is not None and part.answered is not None
    ]
    expected = " ∧ ".join(str(part.expected) for part in sides)
    answered = " ∧ ".join(str(part.answered) for part in sides)
    return "\n".join(
        [
            "[[mismatches]]",
            f"case = {toml_string(case.name)}",
            f"statement = {toml_string(case.statement)}",
            'date = ""',
            'facts = ""',
            f"expected = {toml_string(expected)}",
            f"answered = {toml_string(answered)}",
            'ending = ""',
            'reason = ""',
            "pull_request = 0",
            "",
            "[mismatches.provision]",
            'jurisdiction = ""',
            'provision = ""',
            'version = ""',
            'language = ""',
        ]
    )


def mismatches(scores: Sequence[CaseScore]) -> list[CaseScore]:
    """Return the cases that fail and that Lean accepted: each is a mismatch."""
    return [case for case in scores if not case.holds and not case.errors]
