# Cuba's selection of the head of state: review 487

A cross-read, for issue 487, from an account that did not write the cell. The cell was written with
Claude Opus 5.6 and is read with Claude Sonnet 5.6. The blind provisions and cases were written
before the review job assigned the issue.

## Read before the cases

Before the cases were written I read the topic's module, the cell's `cell.toml` (whose head comment
names the Constitution, the Ley Electoral of 2019, Ley 131/2019 and Ley 136/2020) and `Local.lean`
(two facts: how the person comes to hold the office, and whether an exceptional or disaster
situation lasts when the President would be elected), `OWL/World/CU/SOURCES.md`, and Core's
`Selection`, `Nomination` and `Outcome`. I did not open the cell's `Encoding.lean`, `Cases.lean`,
`NOTES.md`, `reviews/` or pull requests, or list `main`'s log.

The texts, at the mirror's pinned commit `a6b3a6371a17`: the Constitution (`goc-2019-406-ex5`)
articles 108, 109, 120, 125 to 131, 141, 218, 219, 222 and 223 and its transitional and final
provisions; Ley 127/2019 (`goc-2019-735-o60`) articles 13, 136 to 141 and 215 to 227; Ley
131/2019 (`goc-2020-49-ex6`) articles 9, 235 and 236; Ley 136/2020 (`goc-2020-933-o89`) articles 1
to 23; Ley 75/1994 articles 10, 13 and its first special provision; and a search of Ley 72/1992
for the President of the Republic, which it does not name.

## Provisions found

- Constitution art. 126 (from 10 April 2019): the National Assembly elects the President from among
  its deputies, by an absolute majority, for five years. Art. 109 a): the same power; a law sets the
  procedure.
- Art. 131: a definitive absence is filled by an election of the Assembly; while both offices are
  vacant, the President of the Assembly holds the presidency in the interim.
- First transitional provision: a new electoral law within six months regulates the election of the
  President.
- Art. 218: in exceptional and disaster situations the National Defence Council takes the functions
  of the organs of the State, except the constituent power.
- Ley 127/2019 art. 221 (from 13 July 2019): the National Candidature Commission asks the deputies
  for proposals and presents the candidacy, whose approval follows art. 141 (more than half of
  those present). Art. 222: the vote follows once the candidacy is approved. Art. 224: the majority
  of all the deputies.
- Ley 131/2019 art. 236.1 (from 16 January 2020): the Assembly ceases in its functions when such a
  situation is decreed, and the Defence Council takes them.
- Ley 136/2020 art. 8 (from 24 December 2020): the election, by the Assembly, on the majority of all
  its members.

## Points the text leaves open

- Who chooses a President while an exceptional or disaster situation lasts: the Defence Council, or
  no one until it ends, with the Assembly's periods extended. The cases ask only that the Assembly
  not be said to elect, from 16 January 2020.
- What the movers of a nomination are: the Commission alone, or the deputies who propose names to
  it. The cases name no mover.
- Whether the Assembly's approval of the candidacy before its secret vote (art. 221.3 with art.
  141) is a body's approval of a candidate, or a step of the Assembly's own election. The cases
  pin neither.
- Who holds the office in the interim while such a situation lasts. No case pins it.

## Cases

Written from the text alone: fifteen. They cover the day before the Constitution, the method on
the days the laws begin and in 2026, the nomination and vetting before and after the electoral law,
the holder in the interim and a President to be elected during an exceptional situation.

## Mismatches

None: all 15 blind cases hold on the encoding.

## Citations

The encoding's 18 citations were compared by script with the mirror's snapshots at the pinned
commit: each quote is in its snapshot. Read against them, each supports the part of the rule that
rests on it: article 109's last paragraph and the first transitional provision the delegated
nomination and vetting; articles 166 d) and 221.1 of Ley 127 the Commission; its articles 221.3,
141.1 and 222 the Assembly's approval; article 224.1 the majority; article 218 of the Constitution
and article 236.1 of Ley 131 the point left to a person. Article 141 is written for the delegates
of a municipal assembly and applies to the President through article 221.3, as the citation's
comment says.

## Classes

- Constitution art. 109 a), art. 126; Ley 127 arts. 141, 166 d), 221, 222 and 224; Ley 131 art.
  20.1 a); Ley 136 art. 8: a President elected on an ordinary day, the general branch
  `assembly-election`. No other class in them.
- Constitution art. 109's last paragraph and first transitional provision: the same branch until
  12 July 2019, with nomination and vetting delegated to the legislature.
- Constitution art. 125: names the office. No class.
- Art. 131, fourth paragraph, and Ley 136 art. 14.2: the President of the National Assembly in the
  interim, branch `interim-president`. Its other paragraphs: a Vice President acts in the
  President's functions without taking the office, and a definitive absence is filled by an
  election, the general branch. I agree that the Vice President who acts is not a class.
- Art. 132: chooses no one anew. No class.
- Art. 218 and Ley 131 art. 236.1: a President to be elected during an exceptional or disaster
  situation, branch `exceptional-situation`, in each version.

## Mutants

Eight changes, all caught. The script had nine places and made eight; the answer does not change
on the day Ley 136 starts, which adds citations only.

## After reading the encoding

- The vetting. The blind notes left open whether the Assembly's approval of the candidacy is a
  body's approval or a step of its own election, and no blind case pins it. The cell answers the
  legislature. The topic's words support that: `vetting` is empty only where the body that receives
  the nominations must accept every valid one, and articles 221.3 and 222 have the Assembly
  approve the candidacy by more than half of those present before it votes. No dispute.
- The movers. The cell names the Commission alone. Article 221.1 has deputies send it anonymous
  proposals, which it is not bound by, and article 166 d) gives the Commission the candidacy. No
  dispute.
- The gap of `exceptional-situation` names the Reglamento of the National Defence Council and a law
  on disaster situations. The pinned mirror holds 48 Cuban instruments now, against the 42 the
  cell's notes count, and by their titles neither is among them.

## Not checked

The snapshots were not compared with the Gazette's PDFs. The Constitution's preamble and the
Gazette's edition of the whole Constitution of 2025 are not in the mirror. The publisher's site
was not searched for a later change.
