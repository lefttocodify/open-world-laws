# Cuba's minimum wage: review 583

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, and the
texts below in the mirror at the pin. Not the cell's `Encoding.lean`, `Cases.lean`, `NOTES.md` or
reviews. `cell.toml` names the norms the cell rests on. `Local.lean` names the weeks, the hourly
rate and the regimes, and the days on which the budgeted sector and the foreigners are set apart,
so neither the classes nor those days were found blind. The blind provisions and cases were written
before the review job assigned the issue.

## Provisions found

- Ley 116/2013 (`go-2014-ex29-ley-116`), from 18 June 2014: article 2 c), the State sets the
  minimum wage; article 8, the Code applies in foreign investment; articles 74 b) and 110, the
  minimum is owed, in proportion for part-time work; article 113, the Council of Ministers approves
  it; fourth final provision, the armed forces and the Interior Ministry set their own pay rules.
- Decreto 326/2014 (`go-2014-ex29-decreto-326`), from 18 June 2014: article 14, a shorter day
  ordered by a medical commission is paid by the hours; article 126 c), the minimum is the first
  group of the scale.
- Resolución 25/2019 (`goc-2019-628-ex13`), from 1 July 2019: item Primero, the budgeted scale,
  group I 400 pesos for 44 hours and 364 for 40; item Decimoséptimo, the resolution of 2005 on the
  minimum of the scale ends for the budgeted sector.
- Resolución 29/2020 (`goc-2020-794-ex69`), from 1 January 2021: item Primero, 2100 pesos a month;
  item Segundo, the scale, group I 2100 for 44 hours and 1910 for 40; second final provision, it is
  applied from 1 December 2020 with the wages paid in January 2021.
- Resolución 14/2026 (`goc-2026-393-o60`), from 1 July 2026: items Primero and Segundo, 3210 pesos a
  month and 16.84 an hour.
- Resolución 15/2026 (`goc-2026-394-o60`), from 1 July 2026: item Primero, group I 3210 pesos for 44
  hours and 2920 for 40 in the budgeted sector.
- Ley 189/2026 (`goc-2026-540-o78`), from 25 September 2026: article 3, to whom the Code applies;
  article 35.2, the graduate of special education with a shorter day; article 55.2, part-time work;
  article 248, the minimum wage; article 430, foreign investment; article 447, persons deprived of
  liberty; article 449, seafarers; tenth special provision, the armed institutions.

Not held: the resolution of 2005 that set the minimum before 2019. The day of Ley 189 is counted
from its own clause, as the source guide says.

## Cases

Written from the texts alone before the encoding was read. Where the text leaves a rate to a fact,
to a rule not held or to another body, a case asks only that the answer is not settled. Left
unpinned, since a reader could answer either way: December 2020; a week of 40 hours from 2021,
where the scale's first group is below the country's minimum; an hourly rate before July 2026; and
prisoners, seafarers and foreigners before 25 September 2026.

## Mismatches

Twenty-two of the twenty-three blind cases hold. One fails on a reading of mine that the text does
not bear out, and is withdrawn:

- `r583_foreign_investment_2026`: it gave a worker in foreign investment the country's 3210 pesos.
  Article 430.1 of Ley 189 sets the least pay there at the wage of the worker's post in the scale,
  which the question does not give. I had listed the article and did not apply it.

The blind cases were first committed as `54c7785b`, before the encoding was read; that commit is
squashed into this one, since a case of it fails. The sections above this one are as written then.

## After reading the encoding

No fault stands against the cell. The reading did not list the provisions on which the cell leaves
the foreigners who are not permanent residents to a person, or article 28.2 of Ley 118/2014, and
left those days unpinned for them. I did not run the
searches its notes list or check their counts.

## Citations

Each quotation of `Encoding.lean` is in its snapshot, as the quote check reads it, and supports the
part of the rule that rests on it. No determined answer rests on the corrected wording of
Resolución 15/2026, which is held from a secondary publisher.

## Classes

Part-time work, a week of 40 hours, pay by an hourly rate, graduates of special education on a
shorter day, the budgeted units from 2019, foreign investment, prisoners, seafarers, the armed
institutions and the foreigners each code leaves out all have a branch. No class that a provision
read answers differently lacks one.

## Not checked

The resolution of 2005 on the minimum wage and the wage scales before 2020, and the pay rules of
the armed institutions, prisoners and seafarers, which the mirror does not hold. The cell's
searches were made at commit 2c62d607 of the mirror, with 64 norms; the eight added since are
rules of special social security regimes, which take the minimum wage as a measure of
contributions and set none. The mirror's copies against the gazette's issues. The default mutation run made eight
changes, of 46 places that could change, and the cell's and this review's cases caught all eight; the
run that changes every place was not run.
