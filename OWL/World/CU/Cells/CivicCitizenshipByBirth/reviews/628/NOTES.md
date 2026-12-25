# Cuba's citizenship by birth: review 628

A cross-read, for issue 628, from an account that did not write the cell. The cell is read with
Claude Sonnet 5.6. The blind provisions and cases were written before the review job assigned the
issue.

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, the text
pin and the texts in the mirror. Not the cell's `Encoding.lean`, `Cases.lean` or `NOTES.md`, no
earlier review folder, and no log, issue or pull request of the cell.

The reader had not read an earlier revision of this cell. Seen before the cases: the comment in
`cell.toml` names the articles the cell rests on; status snapshots had shown the titles of two old
commits of the cell, which give no answer; and the notes of Cuba's naturalisation and dual
citizenship cells, read for reviews 625 and 627, name some of these provisions and say in passing
which routes are citizenship by birth.

## Provisions found

- Constitution of 1976, article 29, from 13 July 1992: a) born in Cuba, save the children of those
  in the service of their government or an international organisation, the law setting
  requirements for children of non-permanent residents; b) born abroad to a Cuban on an official
  mission; c) born abroad to a Cuban, after the formalities; ch) born abroad to a parent born in
  Cuba who lost the citizenship, on claiming it.
- Decreto 358 of 1944, article 3, as it stands from 24 April 1959: born in Cuba, save the children
  of those in the service of their government; born abroad to a Cuban, by settling in Cuba.
  Articles 5 and 6: the papers.
- Decreto-Ley 352/2017, from 1 January 2018: articles 1 and 6, the acquisition by those born
  abroad; the second special provision, the file closed for acts against the State; the third,
  the children of those who became citizens under it; the fourth final provision, the first day.
- Constitution of 2019, article 34, from 10 April 2019: the same heads as article 29 of 1976.
- Ley 172/2024, from 1 November 2026: article 2.2, who is a citizen by birth; articles 11 and 12,
  who is in the service of a government or organisation; article 28, born in Cuba, with more asked
  of non-resident parents; articles 30 and 31, born abroad; article 34, the children of those who
  ceased to be citizens; the third and fourth final provisions, the repeals and the first day.

## Points left open

The words allow more than one answer, so no case pins one:

- what birth in Cuba gives a child of foreigners before 1 November 2026: the constitutions leave
  the requirements for non-permanent residents to a law, and whether any law set them decides
  between a condition and none. The cases only say that it is not nothing;
- descent where the Cuban parent has lost the citizenship: a claim is asked, and under Ley 172
  adulthood and residence;
- descent where the child or the parent acted against the State, from 1 January 2018 to 31 October
  2026: the decree-law closes the file, and the constitutions give the right after formalities.

The first day of Ley 172, 1 November 2026, is counted from its own clause (SOURCES.md): no
official text states the day. The cases on 31 October and 1 November rest on it.

## Cases

27 cases were written from the text alone: birth in Cuba and descent through each parent on the
first day, around Decreto-Ley 352, the Constitution of 2019 and Ley 172, and today; the children
of those in a government's service; and the day before the cell starts.
24 of the 27 held. Three failed and were withdrawn, and three cases were written after reading,
`r628_after_*`, on what the cell answers instead. The 27 in `Cases.lean` hold.

## Mismatches

All three ended withdrawn, on one point: before 1 January 2018, whether a child born abroad to a
Cuban parent is a citizen by birth. `r628_descent_first`, `r628_descent_predecree` and
`r628_opposed_predecree` pinned true. Article 3 b) of the Decreto 358 asks the child to settle in
Cuba, and the cell leaves to a person whether that was still one of the formalities.

## Citations

Each of the cell's 25 quotes is in its snapshot at the pin, compared by script, and supports the
part of the rule that rests on it.

## Classes

The answer is in three parts: what birth in Cuba gives, and descent through the mother and
through the father.

- Any other child: a condition from birth in Cuba. Descent is left to a person until 31 December
  2017, and true from 1 January 2018; the general branches.
- Born in Cuba to foreigners in a government's or organisation's service: nothing from birth in
  Cuba; `foreign-service`.
- Born in Cuba to foreigners who are not permanent residents, until 31 October 2026: left to a
  person; `non-permanent-residents`. From 1 November 2026 their requirements are the condition of
  the general answer.
- Born abroad to a Cuban on an official mission, until 31 December 2017: true;
  `official-mission`. From then they have the general answer.
- Born abroad to a parent who lost the citizenship: a gap on descent until 31 October 2026, and
  false from 1 November 2026; `former-citizen-parent`.
- Born abroad, where the application is closed for acts against the State, from 1 January 2018 to
  31 October 2026: false; `archived-application`.

The limits for grandchildren born abroad, adopted children and those born out of wedlock are left
out by the topic.

## Mutants

`owl review --mutants` found 17 places to change and tried 8. A case noticed each.

## After reading the encoding

One choice a maintainer may want to check, not recorded as a fault. From 1 November 2026 the cell
answers false for the child of a parent who ceased to be Cuban, and its notes name the reading it
did not take: article 2.2 e) of Ley 172 lists the child among the citizens by birth «siempre que
la reclamen». Article 34 opens the claim only to the person, once of age and after three years of
residence, and the topic counts a registration that the parents make. The reader takes the
answer to follow from the topic's words.

## Not checked

- The quotes were compared with the mirror's text, not with the Gazette's files or the scans of
  the Decreto 358.
- The cell's searches were not run again in full.
- The articles that the cell's notes quote on the Decreto 358 were not read.
- The Ley 51 of 1985, the Decreto 504 of 1938 and rules below the law are not in the mirror.
