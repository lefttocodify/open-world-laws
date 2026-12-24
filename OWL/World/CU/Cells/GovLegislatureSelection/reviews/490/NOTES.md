# Cuba's selection of the legislature: review 490

A cross-read, for issue 490, from an account that did not write the cell. The cell was written with
Claude Opus 5.6 and is read with Claude Sonnet 5.6. The blind provisions and cases were written
before the review job assigned the issue.

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean` (two facts: which Assembly, and whether
a municipal electoral college has filled a vacant seat), `OWL/World/CU/SOURCES.md`, and Core's
`Selection` and `Size`. The opening comment of `cell.toml` names the provisions the cell rests on:
Ley 72/1992 articles 14, 125 and 153 and two closing provisions, the Reglamento of 1996 article 2,
the Constitution articles 103, 104, 209 and 210 and its first special provision, and Ley 127/2019
articles 21, 211 and 232. I read that before my own search, so the search was not blind to it. I did
not open this cell's `Encoding.lean`, `Cases.lean`, `NOTES.md`, `reviews/` or pull requests, or list
`main`'s log.

The texts, at the mirror's pinned commit `a36f6f92da52`: Ley 72/1992 articles 1 to 9, 14, 15, 75 to
80, 92, 93, 105 to 107, 110, 117 to 120, 124, 125, 127, 153 to 155 and its special, transitory and
final provisions; the Reglamento of 1996 article 2; the Constitution articles 102 to 107, 109, 209,
210 and its first special provision; Ley 127/2019 articles 21 to 25, 172 to 174, 205 to 213, 232 to
235 and its special, transitory and final provisions. Ley 131/2019, Ley 135/2020, Ley 89/1999 and
Ley 75/1994 were searched for a college or a count of deputies.

## Provisions found

- Ley 72/1992 art. 14: one deputy for each 20,000 inhabitants of a municipality, or fraction above
  10,000; two where the municipality has 30,000 or fewer; elected by the direct vote of the
  electors. Arts. 125 b) and 153: for a vacant seat the Council of State may have the municipal
  assembly, as an electoral college, elect the deputy. Art. 125 a) and c): or leave the seat vacant,
  or call new elections. Second transitory provision: the deputies in office stay until those of the
  first elections take office.
- Reglamento of 1996 art. 2: the Assembly is the only organ with constituent and legislative power,
  and its deputies are elected by the direct vote of the electors.
- Constitution arts. 102 to 104 and 209: one Assembly, its deputies elected by the direct vote of
  the electors, in the proportion the law sets. Art. 210: more than half of the valid votes; the law
  says how vacancies are filled. First special provision: the deputies of the IX Legislatura stay
  until their mandate ends.
- Ley 127/2019 art. 21: one deputy for each 30,000 inhabitants or fraction above 15,000; two where
  the municipality has 45,000 or fewer, one of them a delegate to its municipal assembly; direct
  vote. Arts. 211 and 232: vacancies as in Ley 72, with the municipal delegates as electoral college.
  Art. 235: nomination and vote for a seat vacant during the mandate.

## Points left open

The cases pin none of these.

- The number of seats. The texts give a ratio to the inhabitants of each municipality and no total.
  What number, or what blocker, stands for it is open, so no case pins a number.
- How the deputies in office on 2 November 1992 were chosen. No text in the mirror says: the earlier
  electoral law, Ley 37 of 1982, and the Constitution of 1976 are not held.
- Whether, before 27 December 1996, a text held says that there is one chamber. The cases ask only
  that the cell lists no upper chamber.

## Cases

Written from the text alone: seventeen. They cover the day before the cell starts, the voters' direct
election on five days, the lack of an upper chamber, the IX Legislatura, and a seat that a college
has filled, on four days and for the IX Legislatura.

## Mismatches

None. `owl review --score` on the seventeen blind cases: all held.

## Citations

The cell's 17 quotes were compared, each with its snapshot at the mirror's pinned commit
`a36f6f92da52`, with runs of white space taken as one space: all are there, and each supports the
part of the rule that rests on it.

The cell cites no snapshot that my blind list lacks. My list has four that the cell does not cite,
each in `review.toml`. None changes an answer.

## Classes

- An Assembly elected under the electoral law in force: the general branch, in each of the four
  versions.
- The deputies in office on 2 November 1992 (Ley 72, second transitory provision):
  `deputies-in-office`, until 9 April 2019, left undetermined for want of the earlier law.
- The IX Legislatura (Constitution, first special provision): `ninth-legislature`, from 13 July
  2019. From 10 April to 12 July 2019 the general branch gives it the same answer, since Ley 72
  still counts the seats.
- A seat that a municipal electoral college has filled (Ley 72, articles 125 b) and 153; Ley 127,
  articles 211.1 b) and 232): `vacant-seat`, in each version, and inside `ninth-legislature`.

The cell's notes list further classes to which the text gives no different answer. I found no class
with a different answer and no branch.

## Mutants

`owl review --mutants` made 8 changes, and all 8 were caught.

## After reading the encoding

No fault found.

The gaps `divisions` and `municipalities` say that the mirror does not hold the law that fixes the
number, limits and names of the municipalities. At the pin the mirror now holds part of it: Ley
110/2010 (`go-2010-ex23-ley-110`), article 1, which rewrites articles of Ley 1304 of 1976 to say
that there are fifteen provinces and 168 municipalities, and lists those of some provinces. Its
first transitory provision puts the new division fully in force on a day that it does not name,
and Ley 1304 itself is not held. It closes neither gap whole, and the number of seats would still
turn on the inhabitants of each municipality, so no answer changes.

## Not checked

- The quotes were compared with the mirror's text, not with the Gazette's files or their scans.
- The Constitution of 1976 and Ley 37 of 1982, which the cell's gaps name, are not in the mirror at
  the pin, so what they say was not checked.
- The cell's searches were not run again in full.
- The cases pin no number of seats.
