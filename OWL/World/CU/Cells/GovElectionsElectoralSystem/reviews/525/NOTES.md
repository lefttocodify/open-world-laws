# Cuba's electoral system: review 525

A cross-read, for issue 525, from an account that did not write the cell. The cell was written with
Claude Opus 5.6 and is read with Claude Sonnet 5.6. The blind provisions and cases were written
before the review job assigned the issue.

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean` (one fact: how the seats asked about
come to be filled), `OWL/World/CU/SOURCES.md`, and Core's `Size`. I did not open this cell's
`Encoding.lean`, `Cases.lean`, `NOTES.md`, `reviews/` or pull requests, or list `main`'s log or
read a commit message of it.

What I knew before I began: earlier in this session I cross-read Cuba's cell on the selection of the
legislature (review 490), and read its notes. They say that article 210 of the Constitution and
article 208 of Ley 127/2019, more than half of the valid votes, are the electoral system. They say
nothing else of this cell.

The texts, at the mirror's pinned commit `a36f6f92da52`: Ley 72/1992 articles 10, 14, 15, 92 to 98,
110, 111, 119 to 126, 152 to 154 and its final provision; the Constitution articles 104, 209 and
210; Ley 127/2019 articles 21, 22, 140, 196, 199 to 201, 204 to 213, 232 to 235 and its third final
provision.

## Provisions found

- Ley 72/1992 art. 14: one deputy for each 20,000 inhabitants of a municipality, or fraction above
  10,000, and two where it has 30,000 or fewer. Art. 15: large municipalities may be divided into
  districts of 50,000 inhabitants or more. Art. 92: each municipal assembly nominates as many
  candidates as the municipality elects. Art. 110: the elector may vote for as many candidates as
  the ballot lists. Art. 124: a candidate is elected with more than half of the valid votes. Art.
  125: for a seat left unfilled the Council of State leaves it vacant, gives it to the municipal
  assembly as an electoral college, or calls new elections; the college votes in secret. Art. 153:
  a seat vacant during the mandate may be given to the college.
- Constitution arts. 104 and 209: direct vote, in the proportion and by the procedure the law sets.
  Art. 210: more than half of the valid votes; the law says how to proceed otherwise.
- Ley 127/2019 arts. 21 and 22: one for each 30,000 or fraction above 15,000, two where 45,000 or
  fewer; districts of 50,000 or more. Art. 208: more than half of the valid votes. Art. 211: as Ley
  72 art. 125, the college electing by direct and secret vote. Arts. 232 and 235: a seat vacant
  during the mandate, elected by the college, with more than half of the valid votes.

## Points left open

The cases pin none of these.

- Which formula, if any of the topic's, stands for a majority with no second round: the Council of
  State may call new elections, or leave the seat vacant, or give it to the college. A cell may
  answer `twoRound`, or that the text gives an answer the topic cannot write.
- How many seats the chamber has, and how many each district elects.
- What majority the college needs where no article restates one: under Ley 72, and after a general
  election under Ley 127.
- What answers for a seat left unfilled before the Council of State has chosen.

## Cases

Written from the text alone: sixteen. Each asks only that the cell does not determine something that
the text rules out, so each holds where the cell leaves the point undetermined.

## Mismatches

None. `owl review --score` on the sixteen blind cases: all held.

## Citations

The cell's 17 quotes were compared, each with its snapshot at the mirror's pinned commit
`a36f6f92da52`, with runs of white space taken as one space: all are there, and each supports the
part of the rule that rests on it.

The cell cites two snapshots that my blind list does not have, and my list has seven that the cell
does not cite. Each is in `review.toml`. None changes an answer.

## Classes

- The seats that the voters fill: the general branch, in each of the three versions.
- A seat left unfilled, before the Council of State has chosen (Ley 72, article 125; Ley 127,
  article 211.1): `vacant-seat`.
- A seat left unfilled that the college fills (Ley 72, article 125 b); Ley 127, article 211.1 b)):
  `college-after-vote`.
- A seat vacant during the mandate that the college fills (Ley 72, articles 153 and 154; Ley 127,
  articles 232 and 235): `college-in-mandate`.

The cell's notes list further classes to which the text gives no different answer. I found no class
with a different answer and no branch.

## Mutants

`owl review --mutants` made 8 changes, and all 8 were caught.

## After reading the encoding

No fault found. The cell determines `parts` in no version and for no filling: each is left
undetermined with a `human` blocker. So my cases, which only rule answers out, all hold without
testing a determined value, and they would test the cell only if a later amendment or a new topic
version determined the parts.

That article 204 of Ley 127 does not bring the second round of the municipal delegates into the
election of deputies is a reading, which the cell's notes name as such. The blocker `majority2019`
states it. It changes no answer today, since `parts` is undetermined on either reading.

## Not checked

- The quotes were compared with the mirror's text, not with the Gazette's files or their scans.
- The issue that the cell's notes name for the maintainer's agreement was not opened.
- The cell's searches were not run again in full.
- The cases pin no formula, no number of seats and no district's magnitude.
