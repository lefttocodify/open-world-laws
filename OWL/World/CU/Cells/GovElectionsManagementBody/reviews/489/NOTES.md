# Cuba's election management body: review 489

A cross-read by Claude Sonnet 5.6 of the cell as it stands at `f3cc52f443fe`, amended since its
earlier readings.

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`,
`texts-pin.toml` and the texts below, at the pin `1ce210c26b54`. The cell's `Encoding.lean`,
`Cases.lean` and `NOTES.md` and its earlier review folders were not opened for this reading.

This is not the reader's first sight of the cell. Earlier in the same session I wrote readings
under issue 489 of two earlier revisions, so I had then read their encodings and notes; their
contents were not before me when I wrote these cases. I also saw, in a snapshot of the checkout's
state, the title of a commit that amends this cell and says that it leaves ratification open. No
case pins whether an election between two sessions needs the Assembly's ratification.

## Provisions found

- Ley 72/1992, articles 19 to 21: the electoral commissions are set up for each election; the
  national one has a president, a vice president, a secretary and fourteen members, and the Council
  of State designates it once it has called the election. Article 163: the same for a referendum.
- Constitution of 1976, article 101 as printed since 1992: the National Defence Council directs the
  country in a state of war, a war, a mobilisation or an emergency. Ley 75/1994, articles 9 and 25.
- Constitution of 2019, article 109 g) and j): the Assembly elects the members of the Consejo
  Electoral Nacional and recalls those it elects. Article 122 k): the Council of State elects
  between two sessions, but only suspends the Council's president. Article 128 f): the President
  proposes that office. Articles 211 to 213: the Council organises and directs elections, and its
  members are elected and recalled by the Assembly or the Council of State. Article 218: in an
  exceptional or disaster situation the Defence Council takes on the powers of the organs of the
  State. First transitional provision: a new electoral law.
- Ley 127/2019, articles 34 and 35: what the Council does. Article 36: 21 members; the president,
  vice president and secretary are elected by the Assembly on the President's proposal, the
  eighteen others by the Assembly or its Council of State on the proposal of the Council's
  president. Articles 227 to 229 and 231: how they are elected and replaced. First transitional
  provision: in 2019 all are elected by the Assembly on the proposal of the President of the
  Councils of State and of Ministers.
- Ley 131/2019, article 236: the Assembly and the Council of State cease in those situations and
  the Defence Council takes their functions. Article 308: what the Council of State elects between
  sessions, the members of the Consejo Electoral Nacional among them.

## Points left open

The cases pin none of these.

- From 10 April to 12 July 2019, who appoints: Ley 72 still has the Council of State designate the
  commission of each election, and the Constitution has the Assembly elect a standing Council.
- Who elects the vice president and the secretary between sessions: article 36.2 of Ley 127 names
  the Assembly, and article 122 k) of the Constitution lets the Council of State elect.
- Whether an election between sessions needs the Assembly's ratification (article 108 f) of the
  Constitution).
- Who runs elections, and who appoints, during an exceptional situation: the cases pin only that
  the answer does not have the whole Assembly elect.
- The term of the members.

## Cases

30 cases were written from the text alone and 28 hold. They cover who runs the elections on the
first day of Ley 72, on the last day of the Constitution of 1976, on each side of the Constitution
of 2019 and of Ley 127, and later; the seventeen members of Ley 72 and who designates them; the
officers and the eighteen members of Ley 127, who proposes them and who elects them; elections
between two sessions; the first Council; and an exceptional situation. 14 cases were added after
reading, for the first Council, the five years, the Council of State's elections and their
ratification, the versions of Ley 131 and the members in an exceptional situation. All 42 in
`Cases.lean` hold.

## Mismatches

Two cases were withdrawn, `r489_founding_law` and `r489_founding_autumn`. Both asked for the head
of state or of government as the one who proposes the first Council. The first transitional
provision of Ley 127 names the President of the Councils of State and of Ministers, and the cell
writes that office by its own title, which the words allow.

## Citations

The encoding declares 53 citations. A script found each quotation word for word in its snapshot.
The ones on which an answer of the cases turns were read against the rule that rests on them, and
they support it.

The reader's search missed article 27.1 of Ley 127, which gives the members five years, so the
term was wrongly listed above as open.

## Classes

The text gives a different answer to these classes, and the cell encodes each.

- Members elected between two sessions of the Assembly, from 10 April 2019: the Council of State
  elects in the Assembly's place, all but the president of the Council. Branch `between-sessions`.
- The first Council, elected in 2019: proposed by the President of the Councils of State and of
  Ministers. Branch `first-council`.
- An exceptional or disaster situation. Branch `exceptional-situation`, in every version.

Until 9 April 2019 the Council of State designates the commission whether or not the Assembly
sits, so a day between sessions has no different answer then.

## Mutants

The mutant run found 89 places to change and tried 8 changes. The cases written first missed one,
the seats of the commission in an exceptional situation; a case was added and a case now notices
each.

## After reading the encoding

No fault is recorded. These points are for a person to judge or to keep for the next amendment.

- In an exceptional or disaster situation the cell leaves open who elects the members. Article 218
  of the Constitution gives the Defence Council the powers of the organs of the State, and from
  16 January 2020 article 236.1 of Ley 131 says that the Assembly and the Council of State cease
  and that the Defence Council takes their functions. The cell's second reading, that no one
  elects until the situation ends, rests on article 213 naming those two alone. The reader finds
  that reading weak after article 236.1. No case of this review turns on it: the cases ask only
  that the Assembly does not elect.
- From 10 April to 12 July 2019 the cell answers for the Council that the Constitution sets up,
  although Ley 72 was not yet repealed. That follows the rule of `docs/cells.md` on the bodies that
  a text sets up from its first day, and the cell's notes state it.
- Until 9 April 2019 the term is a `human` blocker because the answer cannot hold a term that ends
  with the commission's work, which the cell's notes state.

## Not checked

The wordings of Ley 72 and Ley 75 were not compared with the page images of their scans. The
citations that bear only on removal, on majorities and on quorum were checked for their words and
not argued anew.
