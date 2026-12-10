"""owl check: the checks that need no Lean, each of which runs alone.

CHECKS lists every check in the order owl check runs them. A check that is not
built yet is listed with what it waits for, and reports so instead of passing. A
new check is a module in this package and one entry in CHECKS; nothing else
changes.
"""

from __future__ import annotations

from collections.abc import Sequence

from owllib.checks import scope
from owllib.checks.base import NOT_BUILT, Context, Outcome, Spec, outcome
from owllib.gitdata import GitError
from owllib.mirror import MirrorError
from owllib.pin import PinError

CHECKS: dict[str, Spec] = {
    spec.name: spec
    for spec in (
        Spec("scope", "the pull request changes only what its kind allows", scope.check),
        Spec(
            "schema",
            "cell.toml and jurisdiction.toml files follow their contracts",
            None,
            waits_for="the next commit",
        ),
        Spec(
            "signoff",
            "every commit carries its author's sign-off",
            None,
            waits_for="the next commit",
        ),
        Spec(
            "hash",
            "each snapshot named is in the pinned mirror and matches its manifest entry",
            None,
            waits_for="the next commit",
        ),
        Spec(
            "lint",
            "cell files use only the allowed Lean syntax and imports",
            None,
            waits_for="the Lean lint in OWL/Audit/, which reads cells as data",
        ),
        Spec(
            "quote",
            "every quote occurs word for word in its snapshot, and is long enough",
            None,
            waits_for="the export of each cell's citations as data, which comes with the lint",
        ),
        Spec(
            "number",
            "figures in determined answers appear in a cited quote, or are flagged",
            None,
            waits_for="the export of each cell's citations and answers as data",
        ),
        Spec(
            "conformance",
            "the cell exports a Cell of its topic and its jurisdiction",
            None,
            waits_for="the topics in OWL/Topics/ and the build of a cell in the check stage",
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
        except (GitError, MirrorError, PinError) as error:
            outcomes.append(outcome(name, [str(error)]))
    return outcomes
