# Zedland's minimum wage: review 1

Zedland and its law are invented. This review is a worked example of a review's three files, and the review check's test fixture. The agent that built the review tooling wrote it after reading the cell's encoding, cases and notes, so it is not a blind reading. No issue assigned it: its assignment, 1, is part of the example. A real cross-read is written from the text before the reader opens the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md`.

## Read before the cases

The topic's module, `OWL/Topics/Labor/MinimumWage/V1.lean`; the cell's `cell.toml` and `Local.lean`; and every snapshot of Zedland's Wage Act in the text mirror at the pinned commit.

## Provisions found

- Wage Act 2025, section 3, in force from 1 January 2026, in English and in French, both authentic: the minimum wage is 12.50 per hour.
- Section 3 as in force from 1 January 2027, the consolidated English text: the minimum wage is 13.00 per hour.
- Section 4, from 1 January 2026: an apprentice may be paid a lower rate where reasonable.
- Section 5 as in force from 1 July 2026: repealed by the Wage Amendment Act 2026.
- Section 6, from 1 January 2026: a city may set a minimum wage higher than the rate in section 3.
- Section 7, from 1 January 2026: the Agricultural Wages Board sets an agricultural worker's minimum wage, and section 4 does not apply to an agricultural worker.

The cell cites neither section 5 nor section 6. `review.toml` says, for each, why it does not bear on the cell's rule.

## Cases

Nine cases were written: the standard worker on four dates, an apprentice in 2026 and in 2027, and an agricultural worker and an agricultural apprentice. Eight hold, and they are in `Cases.lean`. One failed, and it is recorded in `review.toml`.

The two agricultural cases compare answers instead of naming the board: the Act sets no rate for an agricultural worker, nothing stands in the way of the answer, the change to section 3 leaves it as it was, and an agricultural apprentice's answer is any agricultural worker's. The cell's own cases name the board.

## Mismatches

- `new_rate_from_july_2026`, withdrawn. The case expected 13.00 per hour from 1 July 2026, the day the repeal of section 5 takes effect, and the cell answers 12.50. The wording of section 3 that sets 13.00 is the version in force from 1 January 2027, so the case was wrong and the cell is right.

## Citations

Each of the cell's six citations quotes words that are in its snapshot, and each supports the part of the rule that rests on it: section 3 in English and French the rate of 2026, section 3 from 2027 the rate from 2027, section 4 the `human` blocker on "reasonable", the first sentence of section 7 the delegation to the board, and its second sentence the precedence of the agriculture exception over the apprentice one.

## Not checked

- Whether the reading is independent of the author's: it is not, as the opening paragraph says.
- Whether Zedland has law on the minimum wage outside the mirror: the search was of the mirror only. In it, no other text sets a minimum wage; section 9 of the Residence Act refers to the minimum wage without setting it.
