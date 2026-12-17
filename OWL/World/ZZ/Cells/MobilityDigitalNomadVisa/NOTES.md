# Zedland's remote work permit: reading notes

Zedland and its law are invented.

## What the text says

- Residence Act 2018, section 2, as enacted: a foreign national may live in Zedland under a work permit, a study permit or a family permit.
- Section 2, as amended from 1 July 2026: the same, with a remote work permit added. The mirror holds the consolidated text of this version, which is not authentic.
- Section 9, inserted from 1 July 2026, also as a consolidated text: a foreign national who has worked for at least 6 months for employers or clients outside Zedland may apply for a remote work permit. The applicant must have a monthly income of at least 320 times the hourly minimum wage of a worker aged 21. The Minister grants the permit if the Minister considers the applicant's experience sufficient for the work.

## Classes

- Until 30 June 2026 no provision read gives a class a different answer: Residence Act 2018, section 2.
- From 1 July 2026, Residence Act 2018, section 9, "A foreign national who has worked for at least 6 months for employers or clients outside Zedland may apply for a remote work permit.": an applicant with fewer months may not apply: `short-remote-work`.
- From 1 July 2026, Residence Act 2018, section 9, "The applicant must have a monthly income of at least 320 times the hourly minimum wage of a worker aged 21.": an applicant with a lower income may apply and is refused: `income-too-low`. One with fewer months too may not apply, so the conditions exclude one another and `short-remote-work` answers.
- The classes the topic names:
  - an applicant with a shorter time working remotely: `short-remote-work` from 1 July 2026; before it Zedland had no remote work permit, and no provision read gives a class a different answer.

## Choices

- The rule has two dated versions. Until 30 June 2026 Zedland has no remote work permit: section 2 lists the permits it has, so the answer is `notApplicable`, citing that list. From 1 July 2026 the permit exists.
- `mayApply` turns on the first sentence of section 9: 6 months or more of remote work. Fewer is the exception `short-remote-work`, where `mayApply` is false and `granted` is `notApplicable`, since there is no application to grant.
- `income` is 320 times the hourly minimum wage of a worker aged 21, a month. The cell takes the minimum wage from Zedland's minimum-wage cell through the need `minimumWage`, which asks about a worker aged 21. It multiplies the amount by 320 and keeps the currency, rounding up to the cent, which changes nothing for a whole number of cents. The period becomes a month, as the section says "a monthly income"; Core's `Rate.scale` keeps the period of the rate it scales, so the cell scales the amount and writes the month. With the rate of 2026, 12.50 an hour, the minimum is 4,000.00 a month. The answer cites section 9 and then the minimum wage's own text.
- Placed alone, the cell has no minimum wage, and `income` shows it as the missing fact `cell:ZZ:labor.minimum-wage`.
- An applicant whose income is below the minimum may still apply, since the first sentence does not ask for it, but does not get the permit: the exception `income-too-low`, where `granted` is false, citing the second sentence. It applies only where the applicant may apply, so the two exceptions never meet.
- `granted` for an applicant who meets both conditions is undetermined with a `human` blocker: the third sentence leaves it to the Minister to consider whether the experience is sufficient, and sets no test.
- The standard facts' age, years of experience and degree do not change Zedland's answer: section 9 asks for none of them. The Minister may weigh the experience, which is the `human` blocker.

## Searches

1. Zedland's acts in force at `laws.zz.example`, for "remote work", "permit" and "minimum income": no other text sets a condition of the remote work permit.
2. Text mirror, ZZ at 73bd99d, every text, for the classes: permit, foreign national. It found: Residence Act 2018, sections 2 and 9. Section 9 of the Residence Act gives the classes `short-remote-work` and `income-too-low`.

## Left to a person

Whether the Minister considers the applicant's experience sufficient for the work (section 9).
