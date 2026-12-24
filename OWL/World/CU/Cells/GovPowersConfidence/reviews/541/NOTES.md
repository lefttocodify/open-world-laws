# Cuba's confidence: review 541

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, and the
texts below in the mirror at the pin. Not the cell's `Encoding.lean`, `Cases.lean`, `NOTES.md` or
reviews. `Local.lean` names the exceptional and disaster situations as the class, so it was not
found blind. The blind
provisions and cases were written before the review job assigned the issue. They were first
committed as `74916f21`, before the encoding was read; that commit is squashed into this one, since
seven cases fail. The sections above "Mismatches" are as written then, but for this sentence.

## Provisions found

- Regulations of the Assembly of 1996 (`go-1996-o48-reglamento-p758`), article 4, the Assembly's
  powers, among them to revoke those it elects or designates and to judge the accounts; article
  98, the account of the Council of Ministers.
- Ley 75, article 25: the National Defence Council is the highest organ during exceptional
  situations.
- Ley 89, article 6: who revokes, the members of the Council of State by the Assembly.
- Decreto-Ley 272/2010, articles 19 and 36: the President of the Council of Ministers proposes
  substitutions, and the Council answers to the Assembly and the Council of State.
- Constitution (`goc-2019-406-ex5`), from 10 April 2019: article 109 j), the Assembly revokes the
  persons it elects or designates; article 128 f), the President proposes the revocation of the
  Prime Minister and the ministers; article 133, the Council of Ministers is the government;
  articles 136 and 142, it and the Prime Minister answer to the Assembly; article 218.
- Ley 131 (`goc-2020-49-ex6`), articles 21, 182, 189, 190 and 236.1.
- Ley 134 (`goc-2020-931-o88`), articles 6, 60, 65 and 78: the government answers to the
  Assembly, and its members are revoked on the President's proposal.

## Cases

Eleven, written from the text alone before the encoding was read: the day before the covered
period; that no motion of no confidence is provided, in 1996, 2005, 2019, 2021 and December 2026,
and nothing on what follows one; and that no motion is settled during an exceptional situation.
Each is an equality, so that it fails where the cell's answer has another shape.

## After reading the encoding

Four of the eleven blind cases hold and seven failed, each on a reading of mine, and are withdrawn.

Of the four, `r541_exceptional_no_motion_2002` does not test the exception: on an ordinary day of
2005 the cell leaves the motion open too, for want of a text. The other three test an answer: the
day before the covered period, and the two in December 2026.

### Cases written after the encoding

Seven were added after the reading, named `r541_after_`, because three real cases are too few.
They are not blind: `Encoding.lean` had been read, and they rest on its reading that the
revocation is the topic's motion.

- From 10 April 2019 and in December 2026 the motion is two steps: the President of the Republic
  proposes, and the Assembly votes by a simple majority with a quorum of more than half of all the
  deputies. The words do not say whether the majority is of the votes cast or of the valid votes,
  and the cases take either.
- The government must resign, on both days.
- Before 10 April 2019 both parts are open for want of a text.
- An exceptional situation leaves a point to a person, in 2005 and in 2019.

All seven hold.

The default mutation run made eight changes, of 11 places that could change, and the cell's and
this review's cases together caught all eight.

## Mismatches

None stands against the cell. Withdrawn:

- `r541_no_motion_1996`, `r541_nothing_follows_1996` and `r541_no_motion_2005`: they took the
  silence of the texts held for no rule. The Constitution of 1976 is not held, so these are gaps.
- `r541_no_motion_2019`, `r541_no_motion_2021`, `r541_no_motion_2026` and
  `r541_nothing_follows_2026`: they asked for a motion that the text names as one of censure or
  confidence. The topic's module does not: its own example of a one-party state is a congress that
  removes the premier and the ministers.

## Points for the maintainer

Neither is recorded as a fault. Each is a reading that the cell states in its notes and answers as
settled.

- **Who moves.** From 10 April 2019 only the President of the Republic may propose the revocation
  (Constitution, article 128 f); Ley 134, articles 65 and 78). The Assembly cannot start it. The
  topic asks about a vote of no confidence, and its standard motion is moved in the chamber. If a
  proposal from the head of state is not such a motion, the government still answers to the
  Assembly (article 136) and no text provides one, so the module's silence rule gives `noRule`,
  and the four cases of the second group were right.
- **The majority from 16 January 2020.** The cell counts it over the valid votes, on article 108 of
  Ley 131. That article is on the ordinary vote, by show of hands, and article 22 has the Assembly
  revoke by secret vote. For that vote the texts read say only "simple majority" (Ley 131, article
  18.1; Constitution, article 110 a)).

## Citations

Each quotation of `Encoding.lean` is in its snapshot, as the quote check reads it, and supports the
part of the rule that rests on it, subject to the second point above on article 108.

## Classes

The topic's module names no class. The exceptional and disaster situations have a branch in every
version. A revocation between sessions of the Assembly, which the Council of State decides, reaches
the ministers and not the Prime Minister, so it does not remove the government as a whole. No class
lacks a branch.

## Not checked

The Constitution of 1976 and the Reglamento de Sesiones of 1983, which the mirror does not hold.
The rules of the National Defence Council and any law on exceptional or disaster situations other
than Ley 75. Decreto-Ley 67 of 1983 and Acuerdo 6886 of 2010, which the cell's notes name. The
mirror's copies against the gazette's issues. The mutation run that changes every place was not
run.
