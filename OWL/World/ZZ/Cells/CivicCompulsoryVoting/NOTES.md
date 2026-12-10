# Zedland's compulsory voting: reading notes

Zedland and its law are invented.

## What the text says

- Elections Act 2005, section 4: every voter must vote in elections to the Assembly and for President.
- Section 5: a voter who does not vote without a reasonable excuse is liable to a fine of 50.00.
- Section 6: a voter who has reached the age of 70 need not vote.

## Choices

- `duty` is `compulsory`, citing section 4. The duty covers the Assembly, which the standard question asks about, and the President alike.
- The only penalty is the fine of 50.00, citing section 5; the Act sets one sum and no range, so it is the largest the law allows for a first failure. Amounts are in ZZD minor units, as in the minimum-wage cell: 50.00 is 5000.
- `endsAt` is 70, citing section 6, which takes the duty away without taking away the vote.
- No group is excused: `exempt` is an empty list, citing section 4, which names none.
- A voter who gives an excuse is the exception `excuse`. Section 5 makes the fine turn on whether the excuse is "reasonable", and the Act does not say who judges that, so the penalties are undetermined with a `human` blocker on that word. The duty and the age it ends stay determined. The standard voter gives no excuse, so the standard answer is the general branch.

## Searches

Zedland's acts in force at `laws.zz.example`, for "vote", "fine", "excuse" and "penalty": no other text sets a penalty for not voting, a harder one for a repeated failure, or a group excused from the duty.

## Left to a person

Whether a voter's excuse is reasonable (section 5).
