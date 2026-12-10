# Zedland's minimum wage: reading notes

Zedland and its law are invented. These notes show what a cell's notes hold.

## What the text says

- Wage Act 2025, section 3: the minimum wage is 12.50 per hour, from 1 January 2026. The English and French texts are both authentic and say the same; the French writes the amount as 12,50.
- The Wage Amendment Act 2026 raises it to 13.00 per hour from 1 January 2027. The mirror holds the consolidated English text of that version, which is not authentic; it is the only text of that version.
- Section 4: an apprentice may be paid a lower rate where reasonable.
- Section 7: an agricultural worker's minimum wage is set by the Agricultural Wages Board, and section 4 does not apply to an agricultural worker.

## Choices

- The rule has two dated versions, one for 2026 and one from 2027. The standard worker, aged 30, is in neither exception.
- An apprentice's rate is undetermined, with a human blocker on "reasonable": the Act allows a lower rate and sets none.
- An agricultural worker's rate is delegated to the Agricultural Wages Board, a body of Zedland. Core's list of actors does not name it, and no text says it is independent of the other bodies, so it is `.body (.other "Agricultural Wages Board")`, with the name the text gives it.
- Where a worker is both an apprentice and an agricultural worker, section 7 says which prevails, so the rule records it as precedence and cites the second sentence of section 7.
- Section 6 lets a city set a higher minimum wage. That is not part of this cell's rule; it is Zedland's interaction record with the tiers below, in `Interactions.lean`.

## Searches

Zedland's acts in force at `laws.zz.example`, for "wage", "pay" and "apprentice". Only the Wage Act sets a minimum wage. Section 5, on the payment of wages, was repealed by the Wage Amendment Act 2026 and does not bear on the minimum.

## Left to a person

What lower rate for an apprentice is "reasonable" under section 4.
