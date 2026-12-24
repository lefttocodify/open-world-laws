# Cuba's citizenship by birth: review 484

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, and the
texts below in the mirror at the pin. Not the cell's `Encoding.lean`, `Cases.lean`, `NOTES.md` or
reviews. One thing of the cell was not blind: earlier in the same session a listing of branches
showed the cut title of a commit on another worker's branch, "feat(CU:civic.citizenship.by-birth):
encode both, on condi", which says that the cell gives both soil and descent and that something is
conditional. `Local.lean` also names the classes the cell takes, so the classes were not found
blind. The blind provisions and cases were written before the review job assigned the issue.

## Provisions found

- Constitution (`goc-2019-406-ex5`), article 34, from 10 April 2019: born in Cuba, except the
  children of foreigners in their government's or an international body's service, with the law
  setting requirements for the children of foreigners not permanently resident; born abroad to a
  Cuban parent, on official mission or on the law's requirements; and born abroad to a parent
  Cuban by birth who lost the citizenship, if claimed.
- Decreto-Ley 352/2017 (`goc-2017-908-ex63`), from 1 January 2018 to 31 October 2026: articles 1
  to 6, the right of those born abroad to a Cuban parent and how it is applied for; special
  provision 2, which closes the file where the child, the Cuban parent or the representative acted
  against the foundations of the State; special provision 3, a limit on the next generation.
- Ley 172/2024 (`goc-2026-291-o39`), from 1 November 2026: article 2, who is a citizen by birth;
  articles 11 and 12, who is in a foreign government's or body's service; article 28, birth in
  Cuba, with three conditions for non-residents' children; articles 30 and 31, birth abroad;
  articles 34 and 35, the children of parents who renounced, lost or were deprived; final
  provision 3, which repeals Decreto-Ley 352 and Decreto 358 of 1944.

Not held, and each may matter: the Constitution of 1976, in force to 9 April 2019; Decreto 358 of
1944, the Reglamento de Ciudadanía, in force to 31 October 2026.

## Cases

Twenty, written from the text alone before the encoding was read: the day before the covered
period; birth in Cuba and both lines of descent in 2018, 2020 and 2026; the day the Constitution
took effect and its eve; a child of a foreigner in service; a child of non-residents; and a child
of the class that Decreto-Ley 352 bars, up to and from the day Ley 172 repeals it. No case pins an
answer for a child born abroad whose Cuban parent has lost the citizenship: the Constitution and
Ley 172 count such a child among the citizens by birth once claimed, and article 34 of Ley 172
asks for majority and three years' residence, so whether the topic's `true` covers it is left to
the reading of the encoding.

All twenty hold on the cell as it is. Two cases turn on 1 November 2026, the first day of Ley 172
and the day Decreto-Ley 352 goes: it is the day the mirror counts from the publication, 180 days
on, and no official text read states it. The default mutation run made eight changes of eleven
places that could change, and the cell's and this review's cases caught all eight.

## Mismatches

None.

## Citations

The sixteen quotations of `Encoding.lean` are in their ten snapshots, and each supports the part of
the rule that rests on it.

The blind notes named articles 4 of Decreto-Ley 352 and 11 and 12 of Ley 172, which the list in
`review.toml` did not take up, so they stand there as found by the author only. Article 33 of Ley
172, on the parents' application, was read and not listed.

## Classes

- A child born in Cuba to foreigners in their government's or an international body's service:
  birth gives nothing. `foreign-service`, from 10 April 2019.
- A child born in Cuba to foreigners not permanently resident: a gap until 31 October 2026, the
  requirements being left to a law that is not held, `non-permanent-residents`; from 1 November
  2026 the condition of article 28.2, the general branch.
- A child born abroad whose only parent ever Cuban has lost the citizenship: a gap until 31 October
  2026, and from 1 November 2026 no citizenship by birth, the claim being the person's own once of
  age. `former-citizen-parent`.
- A child born abroad where the child, the Cuban parent or the representative acted against the
  foundations of the State: no citizenship by descent until 31 October 2026,
  `archived-application`; from 1 November 2026 the general answer.
- A child born abroad to a parent on official mission: a citizen like any child of a Cuban, by
  another procedure. No branch is needed.
- Grandchildren of a citizen born in Cuba, adopted children and the next generation born abroad:
  left out by the topic's version 1.

No class that a provision read answers differently lacks a branch.

For the person who reads this. From 1 November 2026 article 2.2 e) of Ley 172 calls the children
of those who lost the citizenship citizens by birth, "siempre que la reclamen", and the cell
answers `false` for them, because article 34 opens the claim only once of age and after three
years of residence. The topic counts a registration that the parents make and that makes the child
a citizen from birth, so the reviewer accepts the reading and the cell's notes record the other one.

## Not checked

The Constitution of 1976 and Decreto 358 of 1944, which the mirror does not hold at the pin. Rules
below a decree-law. The mirror's copies against the gazette's issues. The mutation run that changes
every place was not run.
