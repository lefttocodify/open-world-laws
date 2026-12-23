"""owl check: the checks that need no Lean, each of which runs alone.

CHECKS lists every check in the order owl check runs them. A check that is not
built yet is listed with what it waits for, and reports so instead of passing. A
new check is a module in this package and one entry in CHECKS; nothing else
changes.

The checks that need what a Lean file says, such as its quotes, read it from the
lint's report (owllib.checks.cells), and never parse Lean themselves.
"""

from __future__ import annotations

from collections.abc import Sequence

from owllib.checks import (
    cases,
    classes,
    conformance,
    hashes,
    lint,
    number,
    publisher,
    quote,
    review,
    schema,
    scope,
    signoff,
)
from owllib.checks.base import NOT_BUILT, Context, Outcome, Spec, outcome
from owllib.currencies import CurrencyError
from owllib.gitdata import GitError
from owllib.lintreport import LintReportError
from owllib.mirror import MirrorError
from owllib.numerals import NumbersError
from owllib.pin import PinError

CHECKS: dict[str, Spec] = {
    spec.name: spec
    for spec in (
        Spec("scope", "the pull request changes only what its kind allows", scope.check),
        Spec("schema", "cell.toml and jurisdiction.toml follow their contracts", schema.check),
        Spec("signoff", "every commit carries its author's sign-off", signoff.check),
        Spec(
            "hash",
            "the mirror matches its pin, a move of the pin keeps what it held, and each "
            "snapshot named matches its manifest entry",
            hashes.check,
        ),
        Spec(
            "publisher",
            "each text at the pin is on a domain of its publisher, at a tier that fits it",
            publisher.check,
        ),
        Spec(
            "lint",
            "the Lean files use only the syntax, names and imports the lint allows",
            lint.check,
        ),
        Spec(
            "quote",
            "every quote occurs word for word in its snapshot, and is long enough",
            quote.check,
        ),
        Spec(
            "number",
            "every figure of a determined answer is in a quote it rests on, in digits or words",
            number.check,
        ),
        Spec(
            "conformance",
            "each cell is the cell its folder and cell.toml say, of a topic version on main",
            conformance.check,
        ),
        Spec(
            "cases",
            "each cell has enough cases, and they exercise every branch with a determined answer",
            cases.check,
        ),
        Spec(
            "classes",
            "each class a cell's NOTES.md lists names the branch that answers it, in every "
            "version, and every exception is listed",
            classes.check,
        ),
        Spec(
            "review",
            "each review records its reading whole, and agrees with the cell it read",
            review.check,
        ),
    )
}


def run(context: Context, names: Sequence[str] = ()) -> list[Outcome]:
    """Run the named checks, or every check, and return their outcomes in order.

    A check that cannot read what it needs, such as a mirror that is not in the
    cache, fails with the reason; it never passes for want of input.
    """
    outcomes: list[Outcome] = []
    for name in names or tuple(CHECKS):
        spec = CHECKS[name]
        if spec.run is None:
            outcomes.append(Outcome(name, NOT_BUILT, notes=(f"waits for {spec.waits_for}",)))
            continue
        try:
            outcomes.append(spec.run(context))
        except (
            CurrencyError,
            GitError,
            LintReportError,
            MirrorError,
            NumbersError,
            PinError,
        ) as error:
            outcomes.append(outcome(name, [str(error)]))
    return outcomes
