# Cuba's dual citizenship: review 627

A cross-read, for issue 627, from an account that did not write the cell. The cell is read with
Claude Sonnet 5.6. The blind provisions and cases were written before the review job assigned the
issue.

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, the text
pin and the texts in the mirror. Not the cell's `Encoding.lean`, `Cases.lean` or `NOTES.md`, no
earlier review folder, and no log, issue or pull request of the cell.

The reader had not read an earlier revision of this cell. Two things seen before the cases: the
comment in `cell.toml` names the articles the cell rests on, and a status snapshot had shown the
title of an old commit of the cell, which says «encode that both are kept». The reader had also
just read the files of Cuba's naturalisation cell, for review 625.

## Provisions found

- Constitution of 1976, article 32, from 13 July 1992: no dual citizenship is admitted, and who
  acquires a foreign citizenship loses the Cuban one.
- Decreto 358 of 1944, article 8, as it stands from 23 January 1961: item b) asks the husband or
  wife of a Cuban to renounce the citizenship of origin first; items a) and g) do not.
- Decreto 358, article 33: the Minister declares lost the citizenship of one who accepted another,
  and of a naturalised Cuban who holds two, «por ministerio de la Constitución».
- Constitution of 2019, article 36, from 10 April 2019: acquiring another citizenship does not
  lose the Cuban one. Article 38: deprivation and the procedure for loss and renunciation.
- Ley 172/2024, from 1 November 2026: article 14, acquiring another does not lose the Cuban one;
  articles 36 and 38, the conditions of naturalisation, with no renunciation; article 52, the
  causes of loss, with no choice between nationalities; the third and fourth final provisions,
  the repeal of the Decreto 358 and the first day.

## Points left open

The words allow more than one answer, so no case pins one:

- before 10 April 2019, whether one with two nationalities from birth may keep both: article 32
  admits no dual citizenship, but takes it away only from one who acquires another;
- from 10 April 2019 to 31 October 2026, whether article 33 of the Decreto 358 still reached a
  naturalised Cuban who held two, and so whether one naturalised had to give up the other, and
  whether such a Cuban could keep both from birth;
- in the same years, what article 8 g) asked of the child of a naturalised parent: article 16 is
  not held from 23 June 1944.

The first day of Ley 172, 1 November 2026, is counted from its own clause (SOURCES.md): no
official text states the day. The cases on 31 October and 1 November rest on it.

## Cases

28 cases were written from the text alone: the three parts of the answer on the first day, around
the Constitution of 2019, around Ley 172 and today, for the standard citizen and for the spouse,
the child and the naturalised; and the day before the cell starts.
20 of the 28 held. Eight failed and were withdrawn, and four cases were written after reading,
`r627_after_*`, on what the cell answers instead. The 24 in `Cases.lean` hold.

## Mismatches

All eight ended withdrawn. In each the cell leaves a point undetermined that the reader had pinned:

- `r627_nat_first`, `r627_nat_oldlast`, `r627_child_first`, `r627_child_oldlast`: whether one
  naturalised had to give up another citizenship before 10 April 2019;
- `r627_birth_new`, `r627_birth_last`: whether one with two from birth could keep both from 10
  April 2019 to 31 October 2026;
- `r627_naturalised_first`, `r627_naturalised_oldlast`: whether a naturalised Cuban could keep
  the citizenship from birth before 10 April 2019.

`review.toml` gives the reason for each.

## Citations

Each of the cell's quotes is in its snapshot at the pin, compared by script, and supports the
part of the rule that rests on it.

## Classes

The answer is in three parts: acquiring another citizenship, giving it up on naturalisation, and
keeping one held from birth. Until 31 October 2026:

- any other citizen or applicant: loses until 9 April 2019 and keeps from 10 April; the two other
  parts are left open; the general branches;
- husband or wife of a Cuban: must give up the other; `spouse-of-a-cuban`;
- child of a naturalised parent: a gap on giving up; `child-of-a-naturalised-parent`;
- a naturalised Cuban with a citizenship from birth: left to a person; `naturalised-citizen`.

From 1 November 2026 everyone keeps, gives nothing up and may hold both from birth;
`kept-by-the-citizenship-law`.

Looked at and found to give no other answer: the holders of offices that ask for no other
citizenship, whom these texts bar from the office and not from the citizenship.

## Mutants

`owl review --mutants` found 9 places to change and tried 8. A case noticed each.

## After reading the encoding

One sentence for a maintainer to judge. The blocker `kept` says that article 32 of the
Constitution of 1976 and article 36 of that of 2019 «speak only of acquiring another
citizenship». Article 32 also says «No se admitirá la doble ciudadanía», which the cell's own
blocker `admitted` reads as a ban that could stand alone. No answer changes, since the point is
left to a person on either reading.

The cell's choices say that a maintainer advised, on the text mirror's issue 180, that no answer
rest on article 33 of the Decreto 358. The reader did not know of that advice and did not open
the issue.

## Not checked

- The quotes were compared with the mirror's text, not with the Gazette's files or the scans of
  the Decreto 358.
- The cell's searches were not run again in full.
- The articles that the cell's notes quote on the Decreto 358 and on the law on the civil
  registry were not read.
- The Ley 51 of 1985, the Resolución 249 of 2015, the Decreto 1815/1944 and the treaties are not
  in the mirror.
