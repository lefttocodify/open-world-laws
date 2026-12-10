"""The number check: every figure of a determined answer appears in a quote it rests on.

A cell states a wage, an age, a share of the votes or a term as a literal amount,
and the answer that gives it cites the provisions it rests on. The check takes both
from the lint's report and looks for each figure in the quotes of the answer and of
its branch, in digits or in words, with owllib.numerals and the tables in
tools/numbers/.

A sum of money is the figure its currency's minor digits make of it, from
tools/currencies.toml. A ratio is a share, with the bound of the vote threshold it is
part of. A duration is its count; the working days in the law's week are part of its
unit, not a figure. An age is its years, and its months when it has some. A number
written on its own is itself.

The answers it reads are the cell's own. A case that places the cell among other cells
writes, in Cases.lean, what it supposes a needed cell answers; that answer is the needed
cell's to state, and the check leaves it to that cell.

A figure that no quote is seen to state is flagged for a person, never failed, since
a text can state a figure in a way no table reads. So is a figure that only another
reading of ambiguous digits states, one whose quotes are in a language with no table,
and a sum in a currency the table of currencies does not list.
"""

from __future__ import annotations

from fractions import Fraction

from owllib import currencies, lintreport, numerals
from owllib.checks import cells
from owllib.checks.base import Context, Outcome, counted, outcome

NAME = "number"


def figures(amount: lintreport.Amount) -> list[tuple[Fraction, str]] | None:
    """Return the figures a text states for an amount, each with its bound.

    None for a sum in a currency that the table of currencies does not list.

    Raises:
        CurrencyError: the table of currencies cannot be read.
    """
    fields = amount.fields
    if amount.form == "money":
        value = currencies.figure(fields["minor"], fields["currency"])
        return None if value is None else [(value, "")]
    if amount.form == "ratio":
        if not fields["den"]:
            return []
        return [(Fraction(fields["num"], fields["den"]), fields["bound"] or "")]
    if amount.form == "duration":
        return [(Fraction(fields["count"]), "")]
    if amount.form == "age":
        years = [(Fraction(fields["years"]), "")]
        return years + ([(Fraction(fields["months"]), "")] if fields["months"] else [])
    return [(Fraction(fields["value"]), "")]


def cell_flags(cell: lintreport.Cell) -> tuple[list[str], int]:
    """Flag each figure of a determined answer that no quote it rests on is seen to state.

    Returns the flags, and how many figures were looked for.

    Raises:
        CurrencyError: the table of currencies cannot be read.
        NumbersError: a quote's language tag is not one, or its table cannot be read.
    """
    flags: list[str] = []
    looked = 0
    supposed = f"{cell.folder}/Cases.lean"
    for answer in cell.outcomes:
        if answer.case != "determined" or not answer.amounts or answer.at.file == supposed:
            continue
        basis = set(answer.basis)
        if answer.branch is not None:
            basis.update(cell.branches[answer.branch].basis)
        quotes = [
            numerals.Quote(cell.citations[index].language, cell.citations[index].quote)
            for index in sorted(basis)
        ]
        for index in answer.amounts:
            amount = cell.amounts[index]
            found = figures(amount)
            if found is None:
                flags.append(
                    f"{amount.at.shown()}: the table of currencies has no "
                    f"{amount.fields['currency']}, so the sum cannot be read as a figure"
                )
                continue
            for value, bound in found:
                looked += 1
                finding = numerals.find(value, bound, quotes)
                if finding.status != numerals.FOUND:
                    flags.append(f"{amount.at.shown()}: {finding.reason}")
    return list(dict.fromkeys(flags)), looked


def check(context: Context) -> Outcome:
    """Look for the figures of the cells a change touches, or of all of them, in their quotes."""
    found, problems = cells.read(context)
    flags: list[str] = []
    looked = 0
    for cell in found:
        more, count = cell_flags(cell)
        flags.extend(more)
        looked += count
    notes = [
        f"{counted(looked, 'figure', 'figures')} in {counted(len(found), 'cell', 'cells')} "
        "looked for in their quotes"
    ]
    return outcome(NAME, problems, notes, flags)
