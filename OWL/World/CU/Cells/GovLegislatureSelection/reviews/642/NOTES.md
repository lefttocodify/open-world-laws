# Cuba's selection of the legislature: review 642

A cross-read by Claude Sonnet 5.6 of the cell as it stands at `99da32470c4b`, amended since its
last reading.

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`,
`texts-pin.toml` and the texts below, at the pin `1ce210c26b54`. The cell's `Encoding.lean`,
`Cases.lean` and `NOTES.md` and its earlier review folders were not opened for this reading.

This is not the reader's first sight of the cell. Earlier in the same session I wrote review 490
of an earlier revision, so I had then read that revision's encoding and notes; its contents were
not before me when I wrote these cases. I also saw, in a snapshot of the checkout's state, the
title of the commit that made the amendment, which says that the cell reads the Constitution of
1976. The assignment said the same of the pin, and it gives no answer.

## Provisions found

- Constitution of 1976, articles 70, 71 and 136 as printed since 1992 (ids `articulo-68`,
  `articulo-69` and `articulo-140`): the Assembly alone legislates; its deputies are elected by the
  voters' direct vote; the law settles how a vacant place is filled.
- Ley 72/1992, article 14: one deputy for each 20 000 inhabitants of a municipality, elected
  directly. Article 124: more than half the valid votes elects. Article 125: for a place left
  vacant at the election the Council of State may leave it vacant, have the municipal assembly, as
  an electoral college, elect, or call a new election. Article 153: the same college may fill a
  place that falls vacant during the mandate. Second transitional provision: the deputies in office
  stay until those of the first elections under the law take their places. Its closing provision:
  in force on publication.
- Constitution of 2019, articles 103 and 104: one chamber, elected directly. Articles 209 and 210:
  the law fixes the number by population and settles vacant places. First special provision: the
  deputies of the IX Legislatura stay until their mandate ends.
- Ley 127/2019, article 21: one deputy for each 30 000 inhabitants, elected directly. Article 208:
  who is elected. Article 211: the three courses for a place left vacant, one of them the
  delegates as an electoral college. Article 232: the same college during the mandate. First final
  provision: Ley 72 is repealed.
- Ley 131/2019, article 55.2: a vacancy is filled as the electoral law says.

Ley 72's fourth transitional provision keeps in force chapters of Ley 37/1982 on how deputies
cease to hold office; Ley 37 itself is not in the mirror, and no text there says how the deputies
in office in November 1992 had been chosen.

## Points left open

The cases pin none of these.

- How many seats are filled each way. The laws give a rule by population and no total, so a "no
  rule", a delegated and an undetermined number all pass.
- Who elected the deputies in office in November 1992. The cases pin only that the answer does not
  say the voters elected them, and pass where the cell gives no answer at all.

## Cases

26 cases were written from the text alone and all 26 hold. They cover the standard Assembly on the
first day of Ley 72, on the last day of the Constitution of 1976, on the first day of the
Constitution of 2019, on the last day of Ley 72 and on the first day of Ley 127 and later; the
single chamber; an Assembly with a seat filled by a college under each law; the IX Legislatura,
with and without such a seat; and the deputies in office in 1992. Four cases were added after
reading, for the encoding's own version of 2 September 2010, which starts with Ley 110. All 30
hold.

## Mismatches

None.

## Citations

The encoding declares 21 citations. A script found each quotation word for word in its snapshot,
and each was read against the part of the rule that rests on it; they support it.

## Classes

The text gives a different answer to these classes, and the cell encodes each.

- An Assembly in which the municipal assembly or its delegates, as an electoral college, have
  filled a seat (Ley 72, articles 125 b) and 153; Ley 127, articles 211.1 b) and 232): the voters'
  seats and the college's. Branch `vacant-seat`.
- The deputies in office when Ley 72 came into force (its second transitional provision): who
  elected them is open, on a law that the mirror does not hold. Branch `deputies-in-office`.
- The IX Legislatura from 13 July 2019 (first special provision of the Constitution): elected by
  the voters and counted under Ley 72, not Ley 127. Branch `ninth-legislature`; before that day
  the general branch gives the same answer, since Ley 72 still counted.

A new election for a vacant seat, or an election on another day for exceptional circumstances
(Ley 127, article 189.2), is one by the voters, and a longer mandate keeps the deputies already
elected. None has a different answer.

## Mutants

The mutant run found 11 places to change and tried 8 changes. A case noticed each.

## After reading the encoding

No fault was found. These points are for whoever amends the cell next; none changes an answer
that a case asks.

- From 13 July 2019 the branch `ninth-legislature` cites article 232 of Ley 127 for a seat that a
  college filled. Such a seat of the IX Legislatura may have been filled before that day, under
  article 153 of Ley 72, which the branch does not cite. The answer is the same.
- The same branch's count of seats names article 14 of Ley 72 in its blockers and does not cite
  it. The cell's notes say so.
- The branch for the deputies in office in 1992 runs to 9 April 2019, long after the first
  elections under Ley 72 would have replaced them. No text read names the day they left, as the
  cell's notes say.
- The college's vote is called direct by articles 211.2 and 235.1 of Ley 127. The delegates vote,
  and the topic's `direct` is a vote of the voters, so `indirect` is right.

## Not checked

The wordings of Ley 72 were not compared with the page images of the scan, nor those of the
Constitution of 1976 with its reforms' own prints.
