"""The lint check: the Lean files use only what the lint allows.

The lint, `lake exe owl-audit lint`, reads every Lean file under OWL/ without
building it and rejects anything outside its lists, with the file, the line and
the rule broken; docs/lint.md lists the rules. This check reports what it found.
In the verdict, the lint is main's, run by the Lean job before any file of the
pull request was built, and this check reads its report. With owl check, the
lint of the repository the tools run from reads the head's committed files.
"""

from __future__ import annotations

from owllib.checks.base import Context, Outcome, counted, outcome

NAME = "lint"


def check(context: Context) -> Outcome:
    """Report every problem the lint found in the head's Lean files."""
    report = context.lint()
    lean = sum(path.endswith(".lean") for path in report.files)
    read = (
        f"{counted(lean, 'Lean file', 'Lean files')} and "
        f"{counted(len(report.cells), 'cell', 'cells')} read"
    )
    return outcome(NAME, [problem.shown() for problem in report.problems], [read])
