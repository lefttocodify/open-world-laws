# Zedland's judge selection: reading notes

Zedland and its law are invented.

## What the text says

- Courts Act 2000, section 10: judges of the district courts are chosen by a competitive examination that the Judicial Council holds, open to any lawyer with five years of practice, and the President appoints the candidates the Council ranks highest.
- Courts Act 2000, section 11: judges of the courts of appeal are appointed by the President on the Judicial Council's proposal, from among the judges of the district courts.
- Courts Act 2000, section 12: judges of both retire at 68.
- Constitution, article 50: the Supreme Court is the highest court.
- Constitution, article 51: the Supreme Court has nine judges. The Assembly elects five of them, by at least three fifths of all members, from candidates proposed by the Judicial Council; the President appoints the other four, on the Judicial Council's proposal.
- Constitution, article 52: a judge of the Supreme Court serves a single term of twelve years, and leaves office earlier on reaching the age at which judges of the ordinary courts retire.
- Constitution, article 53: a judge may be removed only for serious misconduct or permanent incapacity, by a decision of the Supreme Court adopted by at least two thirds of all its judges.

## Classes

- From 1 January 2001, Courts Act 2000, section 11, "Judges of the courts of appeal are appointed by the President on the proposal of the Judicial Council, from among the judges of the district courts.": a proposal of the Judicial Council and the President's appointment, with no examination, to the age of 68: `appeal-judge`.
- From 1 January 2001, Constitution, article 51, "The Assembly elects five of them, by at least three fifths of all members, from candidates proposed by the Judicial Council.": five judges of the Supreme Court, elected, for the single term of twelve years of article 52, which ends at 68 if that comes first: `supreme-court-elected`.
- From 1 January 2001, Constitution, article 51, "The President appoints the other four, on the proposal of the Judicial Council.": the other four judges of the Supreme Court, appointed, for the same term: `supreme-court-appointed`.
- The classes the topic names:
  - a judge of a court of appeal: `appeal-judge`.

## Choices

- The standard judge sits in a district court, the first instance of the ordinary courts. Every other post is an exception on the local fact `post`: a judge of a court of appeal is `appeal-judge`, and a judge of the Supreme Court is `supreme-court-elected` or `supreme-court-appointed`, since article 51 fills the court in two ways. A judge holds one post, so the exceptions exclude one another, and none prevails over another.
- An examination open to any lawyer with five years of practice is an `application`: any eligible person puts their own name forward. The five years are a qualification, which version 1 of the topic leaves out.
- The examination and the appointment are two steps in order, the Judicial Council's and the President's. The President appoints those the Council ranks highest, and no other body approves the choice, so `confirm` is empty, citing the appointment.
- Section 12 sets an age and no term, so the tenure is a retirement at 68, with no term and no limit on terms.
- The topic gives "other judges, such as those of the courts of appeal" as exceptions, and of the judges above the first instance leaves out only substitute and temporary judges and those of specialised courts. The Supreme Court is the highest court, so its judges are two classes here, though Zedland's apex-court cell answers its own topic for the same nine judges, as two routes. A reader could take them otherwise (Left to a person).
- Under article 51 the Judicial Council is the only mover for both classes. The Assembly's vote, by at least three fifths of all members, appoints the five, and the President's decision the four; no other body confirms either. Article 52 gives each a single term of twelve years, so the `limit` is `.total 1`, and the term ends earlier at the age at which judges of the ordinary courts retire, which section 12 sets at 68. The tenure cites both.
- Article 53 speaks of every judge, those of the Supreme Court included. A decision of the Supreme Court adopted by two thirds of all its judges is a vote of the apex court with that threshold, and the stated grounds make it a removal for cause.

## Searches

1. The Courts Act 2000 and the constitution at `laws.zz.example`, for "judge", "appoint", "examination", "retire" and "remove". No other text bears on how ordinary judges are chosen or leave.
2. Text mirror, ZZ at 73bd99d, every text, for the classes: judge, Judicial Council. It found: Constitution, articles 51 to 53, 58, 60 and 61; Courts Act 2000, sections 10 to 12; Electoral Commission Act 2000, section 2. Section 11 of the Courts Act gives the class `appeal-judge`, and article 51 of the constitution, with article 52, the classes `supreme-court-elected` and `supreme-court-appointed`. Sections 10 and 12 of the Courts Act are the general branch, and article 53 of the constitution is on removing any judge. The rest are on the offices a judge may not hold, the Prosecutor General and the Electoral Commission.

## Left to a person

- Whether the judges of the Supreme Court are ordinary judges, whom the topic asks about. Article 50 makes the Supreme Court the highest court, and article 52 speaks of "judges of the ordinary courts" as others than its own. The cell gives them branches, since the topic gives judges other than those of first instance as exceptions and does not leave the highest court out; a reader who takes them to be the apex-court topic's alone would drop `supreme-court-elected` and `supreme-court-appointed`.
