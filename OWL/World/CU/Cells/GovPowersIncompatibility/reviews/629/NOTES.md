# Cuba's incompatible offices: review 629

A cross-read of `CU:gov.powers.incompatibility`, read at commit `a9107dd5215749453aa4ae5861d1f3a4d74a10a7`.
The blind provisions and cases were written before the review job assigned the issue.

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`,
`texts-pin.toml` and the texts below, at the pin `1ce210c26b54`. The cell's `Encoding.lean`,
`Cases.lean` and `NOTES.md` and its earlier review folders were not opened for this reading, and
`main`'s log was not listed.

One thing was known before: at the start of the session, a snapshot of the checkout's state listed
the titles of recent commits, and one of them named this cell. I do not remember its words, and I
did not open them again before the cases were written. `cell.toml` and `Local.lean` name the
articles and the classes the cell uses, so the search was not blind to those.

## Provisions found

The Constitution of 1976 is cited by the mirror's ids, which follow the numbers of 1976.

- Constitution of 1976, article 74 as printed since 1992 (`articulo-72`): the Assembly elects the
  Council of State from among its deputies, and its President is head of State and of government.
- Article 96 (`articulo-94`): the Council of Ministers is made up of the head of State and of
  government, who is its President, the First Vice President, the Vice Presidents, the Ministers,
  the Secretary and the other members the law sets.
- Reglamento of the National Assembly of 1996, articles 45 and 51: members of the Council of
  Ministers, and the president of the Tribunal Supremo Popular, who are not deputies take places
  set apart and may speak with leave. Both suppose that they may also be deputies.
- Ley 82/1997, article 8: the classes of judge, professional (permanent, substitute permanent and
  substitute not permanent) and lay.
- Ley 82, article 62: a professional judge may hold no other office with authority or executive
  functions while in effective exercise; a substitute who is not permanent suspends those
  activities while in effective exercise; professional and lay judges may be elected deputies.
- Ley 82, article 66: a judge ceases on passing to other functions.
- Ley 82, second and fifth final provisions: substitutes and lay judges elected under Ley 70/1990
  serve out their terms; Ley 70 is repealed. The mirror does not hold Ley 70.
- Decreto-Ley 272/2010, article 4: the First Vice President of the Council of Ministers is also
  the First Vice President of the Council of State.
- Constitution of 2019, article 121: members of the Council of Ministers may not be in the Council
  of State. Article 143: the Prime Minister must be a deputy. Second transitional provision: the
  Assembly elects the new Council of State after the new Electoral Law.
- Ley 127/2019, article 11 e): a member of the Council of State must be a deputy and not a member
  of the Council of Ministers.
- Ley 131/2019, article 88: members of the Council of Ministers who are not deputies take the
  seats set apart for them.
- Ley 134/2020, article 62: the Prime Minister must be a deputy.
- Ley 140/2021, article 63: professional judges and magistrates may hold no other office with
  authority or executive functions outside the courts, and may be elected deputies if they hold no
  professional or executive post there. Article 90: a judge ceases on definitive incorporation to
  other functions. Article 146: the same causes apply to lay judges. Second final provision:
  substitutes who are not permanent serve out their terms.
- Ley 189/2026, article 58.3: professional judges and magistrates need the leave of the president
  of the Tribunal Supremo Popular to take other paid offices. Fifth final provision c): repeals
  article 63.1 of Ley 140. The mirror has a marker on article 63 from 25 September 2026, so it
  holds no wording of the second paragraph from then.

## Points left open

No case pins an answer on these.

- Judges before 1998: Ley 70/1990 is not held, so both pairs are left open for them. The cases ask
  only that they are undetermined.
- A holder of both offices from 10 April 2019 until the new organs were chosen: required or
  allowed.
- A lay judge in the Government: no rule, a point for a person, or a bar through the loss of office
  on passing to other functions.
- A substitute who is not permanent in the Government: a bar, leave, or a point for a person.
- A lay judge in the Assembly from 2022: leave or no rule.
- A judge in the Assembly from 25 September 2026: leave, or a gap, since article 63.2 is not held.
- A judge in the Government from 25 September 2026: leave, or a point left open.
- A Prime Minister before 10 April 2019, the president of the court from 1998, and the pairs a
  person's class does not bear on.

## Days that are not stated

The day of Ley 189, 25 September 2026, is counted from its own clause (`SOURCES.md`); the cases on
24 and 25 September 2026 turn on it. The day of Ley 134, 22 January 2021, is counted too; the case
on that day does not turn on it, since article 143 of the Constitution says the same.

## Cases

37 cases were written from the text alone and 34 hold. They cover a minister's seat, the holder
of an office in both councils, the Prime Minister, and each class of judge in the Assembly and in
the Government, at the first and last days of the versions. 31 cases were added after reading, on
the points the cell leaves open and on the pairs each branch gives beside its own. All 65 in
`Cases.lean` hold.

## Mismatches

- `r629_both_first`, `r629_both_vice` and `r629_both_last`, withdrawn. Each required a holder of
  an office in both councils to stay a deputy. Article 74 of the Constitution of 1976 and article
  10 f) of Ley 72 ask for the seat at the election, and no provision found ends the office of one
  who stops being a deputy. The cell leaves the point to a person; the cases pinned the likelier
  reading.

## Citations

The cell has 28 citations. The words of each were found in its snapshot, and each supports the
part of the rule that rests on it. The words quoted by the blockers are in the provisions they
name.

## Classes

- Members of the Council of Ministers, deputy or not: may be deputies (Reglamento of 1996,
  articles 45 and 51; Ley 131, article 88). General branch of each version.
- President and, from 13 August 2010, First Vice President of both councils (Constitution of 1976,
  articles 74 and 96; Ley 72, articles 10 f) and 143; Decreto-Ley 272, article 4): whether the seat
  is to be kept is left open. `both-councils`, to 15 January 2020.
- Prime Minister (Constitution of 2019, article 143; Ley 134, article 62): required.
  `prime-minister`.
- President of the Tribunal Supremo Popular (Reglamento of 1996, article 45): may be a deputy.
  `top-court-president` until 1997; from 1998 the answer is that of any professional judge.
- Professional judges in a permanent post: may be deputies and may not be ministers (Ley 82,
  article 62; Ley 140, article 63); from 25 September 2026 both are open (Ley 189, article 58.3
  and fifth final provision). General branch.
- Lay judges: may be deputies under Ley 82, article 62.2; the other points are left open (Ley 82,
  article 66; Ley 140, articles 90 and 146). `lay-judge`.
- Substitutes who are not permanent, under Ley 82: may be deputies; the Government is left open
  (article 62.1). `substitute-judge`.
- Substitutes under Ley 140, articles 71 and 72: the general branch, as the cell's notes argue;
  see "After reading the encoding".
- Judges of the military chamber and emeritus judges: no different answer.

## Mutants

21 places, 8 changes tried, 8 caught.

## After reading the encoding

No fault is recorded. One point is for a person to judge or to keep for the next amendment.

- Under Ley 140 a professor of law or a jurist of the courts may be elected a substitute judge,
  who serves as often as the Council of Government sets (article 72). Article 63.1 bars another
  post «durante el ejercicio de sus funciones». For such a substitute those words admit the
  reading that the cell holds open under Ley 82, that the ban runs only while the substitute
  sits. The cell gives the general answer, barred. The reader does not record a fault: Ley 140
  drops the sentence of article 62.1 on which the open point rests, article 63.1 names
  professional judges without exception, and article 90.2 ends a substitute's function with the
  post they came from. No case of this review turns on it.

## Not checked

The words of the Constitution of 1976 were not compared with the reform law of 1992. The
transcriptions of Ley 72, Ley 75, Ley 82, Ley 89 and the Reglamento of 1996 were not compared
with the scans.
