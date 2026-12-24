# Cuba's removal of the head of state: review 540

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, and the
texts below in the mirror at the pin. Not the cell's `Encoding.lean`, `Cases.lean`, `NOTES.md` or
reviews. `cell.toml` names the laws the cell rests on and `Local.lean` names the exceptional and
disaster situations as the class, so neither was found blind. The lint, run on the blind cases,
said that the name `incapacity` was already declared in the cell, which shows that the cell has
something by that name; the cases on the incapacity were written before that run. The blind
provisions and cases were written before the review job assigned the issue. They were first committed as `1fd8232c`, before the encoding was
read; that commit is squashed into this one, since five cases fail. The sections above and the
first paragraph of "Cases" are as written then, but for this sentence.

## Provisions found

- Constitution (`goc-2019-406-ex5`), from 10 April 2019: article 101 c), those elected may be
  revoked at any time; article 109 j), the Assembly revokes the persons it elects; article 110 a),
  its decisions are taken by a simple majority unless the Constitution says otherwise; article 218,
  the National Defence Council takes on the powers of the organs of the State in exceptional and
  disaster situations.
- Ley 131 (`goc-2020-49-ex6`), article 236.1: the Assembly and the Council of State cease their
  functions when those situations are decreed.
- Ley 135 (`goc-2020-932-o88`), from 23 December 2020: articles 6, 8 and 10, the President may be
  revoked, for three causes, by the Assembly; articles 9 and 59 to 63, one third of the deputies
  promote it, the Assembly votes to open it, a commission of 21 reports within 60 working days,
  and two further votes decide, the last by secret ballot and an absolute majority of the valid
  votes.
- Ley 136 (`goc-2020-933-o89`), from 24 December 2020: article 12, when the President ceases;
  article 18, the Assembly declares a disabling incapacity by the absolute majority of its
  deputies; article 19, the Assembly regulates that procedure.

## Cases

Fourteen, written from the text alone before the encoding was read: the day before the covered
period; that the text speaks of removal from its first day; the way or ways in 2019, on 22, 23 and
24 December 2020 and in December 2026; the incapacity's vote; and the exceptional situations. The
steps of the revocation are not pinned, since the words allow more than one way of writing the
commission and the two last votes.

## After reading the encoding

Nine of the fourteen cases hold and five failed, each on a reading of mine, and are withdrawn.

Of the nine, not all test what their comments say, and they should not be counted as if they did:

- `r540_spoken_on_the_first_day`, `r540_exceptional_spoken_to`, `r540_exceptional_differs_2019`
  and `r540_exceptional_differs_2026` cannot fail on this cell. They read the field of a settled
  answer, and on those days and facts the cell leaves the whole answer open, so there is nothing
  to read. By reading `Encoding.lean`: each of those answers has a `human` blocker, none is
  `noRule`, and the answer during an exceptional situation is not the ordinary one.
- `r540_recall_beside_incapacity`, its 2026 twin and `r540_no_incapacity_way_before` compare with
  a way of incapacity that has no quorum, which the cell's way has. They would hold whether or
  not the cell had the way. By reading `Encoding.lean`: from 24 December 2020 the cell has the
  revocation and the declaration of incapacity, and before that day the revocation only.

So the blind cases that test an answer here are the day before the covered period and
`r540_a_way_under_the_recall_law`.

### Cases written after the encoding

Because two real cases are too few, nine more were added after the reading, named `r540_after_`.
They are not blind: `Encoding.lean` had been read. Their steps and majorities are worked out from
the text and written anew in this file.

- The revocation: the motion of a third of all the deputies (Ley 135, articles 9 and 59) and three
  votes of the Assembly (articles 60.2, 62.2 and 63.2), each by more than half of the valid votes,
  with the quorum of article 110 c) of the Constitution. It is the only way on 23 December 2020.
- The declaration of incapacity from 24 December 2020: that quorum, and the absolute majority of
  the deputies (Ley 136, article 18). There are then exactly two ways, on that day and in December
  2026.
- A person decides the point on 10 April 2019 and on 22 December 2020, and during an exceptional
  situation on 23 December 2020 and in December 2026.

The ways are compared step by step, so these cases also hold the commission of article 61 to be no
step: it is the Assembly's own, and Core has no step for its inquiry. All nine hold.

The default mutation run made eight changes, of 13 places that could change, and the cell's and
this review's cases together caught all eight.

## Mismatches

None stands against the cell. Withdrawn:

- `r540_determined_2019`, `r540_no_incapacity_way_2019` and `r540_recall_law_changes_the_way`:
  they took the answer before Ley 135 to be settled. Article 109 of the Constitution leaves the
  procedure to the law.
- `r540_incapacity_way` and `r540_incapacity_way_2026`: the way they looked for had no quorum,
  and the cell writes that of article 110 c).

## Citations

Each quotation of `Encoding.lean` is in its snapshot, as the quote check reads it, and supports the
part of the rule that rests on it. I compared the three votes and the motion with articles 59, 60,
62 and 63 of Ley 135, and the declaration of incapacity with article 18 of Ley 136.

## Classes

The topic's module names no class. The exceptional and disaster situations have a branch in every
version. The third special provision of Ley 135 narrows the facts that a second motion may rest
on, and changes neither the way nor the vote. No class lacks a branch.

The five norms that the pin has gained since the cell's searches, the Reglamento of Ley 83,
Decretos-Leyes 297, 298 and 312 and Acuerdo 24, are about the prosecution service, social
security and lay and municipal judges, and do not reach this office.

## Not checked

The Constitution of 1976, which the mirror does not hold. The rules of the National Defence Council
and any law on exceptional or disaster situations other than Ley 75. The mirror's copies against
the gazette's issues. The mutation run that changes every place was not run.
