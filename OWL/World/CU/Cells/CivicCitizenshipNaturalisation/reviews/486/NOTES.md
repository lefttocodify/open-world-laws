# Cuba's residence for naturalisation: review 486

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, and the
texts below in the mirror at the pin. Not the cell's `Encoding.lean`, `Cases.lean`, `NOTES.md` or
reviews. `cell.toml` names the articles the cell rests on, and `Local.lean` names the six classes
the cell takes and says that no fact changes the answer before Ley 172, so none of that was found
blind. The notes of the dual citizenship cell, read for review 485, say something of this cell's
notes: that they report library catalogues dating Decreto 358 to 3 March 1944. The blind provisions
and cases were written before the review job assigned the issue.

## Provisions found

- Constitution (`goc-2019-406-ex5`), from 10 April 2019: article 35, naturalisation as the law
  sets it, or by the President's decision.
- Ley 172/2024 (`goc-2026-291-o39`), from 1 November 2026: article 36.1, five years as a permanent
  resident, or two for the spouse, mother or father of a Cuban by birth; article 36.2, minor
  children of the naturalised; article 37, minors adopted or with a kinship recognised abroad;
  article 38, the formalities, with a certificate of union among those of the two-year cases;
  article 40, the President's cases, which may be approved without the period.
- Código de las Familias (`goc-2022-919-o99`), article 318.3: registering an affective union makes
  no marital status.

Not held: Decreto 358 of 1944, the Reglamento de Ciudadanía, in force to 31 October 2026.

## Cases

Thirteen, written from the text alone before the encoding was read: the day before the covered
period;
that the period is open on the first day, on 31 October 2026 and for a spouse in 2020; five years
on 1 November and 24 December 2026; two for a spouse, a parent and one who is both; and, for a
partner, an adopted minor, a minor child and a President's case, only that the answer is not the
five years of the general rule.

All thirteen hold on the cell as it is. The default mutation run made eight changes of ten places
that could change, and the cell's and this review's cases caught all eight. The cases on the days
to 31 October 2026 rest on Decreto 358 not being held. Those from 1 November 2026 turn on the day
the mirror counts for Ley 172, which no official text read states.

## Mismatches

None.

## Citations

Each quotation of `Encoding.lean` is in its snapshot, as the quote check reads it, and supports the
part of the rule that rests on it. The reading missed the thirty-sixth final provision of the
Código de las Familias, which includes the registered partner in every norm that names the spouse,
and is the stronger ground for the two years of `registered-partner`.

## Classes

- Spouse, mother or father of a Cuban citizen by birth: two years. `spouse-or-parent`.
- Registered partner of a Cuban citizen by birth: two years. `registered-partner`.
- A minor adopted abroad, or with a kinship recognised abroad: the parents' two years, an answer
  the topic has no form for. `adopted-minor`, `human`.
- A minor child of a citizen by naturalisation: `minor-child`, `human`.
- The President's cases: no written period. `president-decides`.

No class that a provision read answers differently lacks a branch.

A point for the cell's notes that changes no answer. Under "Left to a person" they say that Decreto
358 has not been asked for. It has since been asked for in lefttocodify/open-world-texts, in issue
180, which was open when this review was written.

## Not checked

Decreto 358 of 1944, which the mirror does not hold. Rules below the law. The mirror's copies
against the gazette's issues. The mutation run that changes every place was not run.
