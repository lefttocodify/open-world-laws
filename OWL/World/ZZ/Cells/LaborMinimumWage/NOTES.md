# Zedland's minimum wage: reading notes

Zedland and its law are invented. These notes show what a cell's notes hold.

## What the text says

- Wage Act 2025, section 3: the minimum wage is 12.50 per hour, from 1 January 2026. The English and French texts are both authentic and say the same; the French writes the amount as 12,50.
- The Wage Amendment Act 2026 raises it to 13.00 per hour from 1 January 2027. The mirror holds the consolidated English text of that version, which is not authentic; it is the only text of that version.
- Section 4: an apprentice may be paid a lower rate where reasonable.
- Section 7: an agricultural worker's minimum wage is set by the Agricultural Wages Board, and section 4 does not apply to an agricultural worker.

## Classes

- From 1 January 2026, Wage Act 2025, section 4, "An apprentice may be paid a lower rate where reasonable.": a lower rate that the Act does not set, so undetermined, with a `human` blocker on "reasonable": `apprentice`.
- From 1 January 2026, Wage Act 2025, section 7, "The minimum wage of an agricultural worker is set by the Agricultural Wages Board.": delegated to the Board: `agriculture`. An agricultural worker who is an apprentice is here, since "Section 4 does not apply to an agricultural worker."
- The classes the topic names:
  - an apprentice: `apprentice`;
  - a worker in a sector: `agriculture`;
  - a young worker: sections 3 to 7 were read, and the text gives this class no different answer.

## Choices

- The rule has two dated versions, one for 2026 and one from 2027. The standard worker, aged 30, is in neither exception.
- An apprentice's rate is undetermined, with a human blocker on "reasonable": the Act allows a lower rate and sets none.
- An agricultural worker's rate is delegated to the Agricultural Wages Board, a body of Zedland. Core's list of actors does not name it, and no text says it is independent of the other bodies, so it is `.body (.other "Agricultural Wages Board")`, with the name the text gives it.
- Where a worker is both an apprentice and an agricultural worker, section 7 says which prevails, so the rule records it as precedence and cites the second sentence of section 7.
- Section 6 lets a city set a higher minimum wage. That is not part of this cell's rule; it is Zedland's interaction record with the tiers below, in `Interactions.lean`.

## Searches

1. Zedland's acts in force at `laws.zz.example`, for "wage", "pay" and "apprentice". Only the Wage Act sets a minimum wage. Section 5, on the payment of wages, was repealed by the Wage Amendment Act 2026 and does not bear on the minimum.
2. Text mirror, ZZ at 73bd99d, every text, for the classes: minimum wage, lower rate, apprentice, agricultural. It found: Residence Act 2018, section 9; Wage Act 2025, sections 3, 4, 6 and 7. Sections 4 and 7 of the Wage Act give the classes `apprentice` and `agriculture`. Section 6 lets a city set a higher rate, which the city's own cell answers, and section 9 of the Residence Act sets the income for a permit.

## Left to a person

What lower rate for an apprentice is "reasonable" under section 4.
