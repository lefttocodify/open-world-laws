# Cuba's emergency powers: review 650

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, and the
texts below at the pin. The comments of `Local.lean` name the situations and classes the cell has,
so the cases are not blind to those. I have not read this cell before, saw no title of a commit of
it, and opened no earlier review folder or branch, no pull request and no issue of it but the
assignment. The cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened after the blind
cases were committed (9c392b2b, then squashed into this review's one commit, because one of them
failed). In other readings I read provisions of the two Constitutions on the Assembly, the
Council of State and the President.

## Provisions found

- Constitution of 1976 as reformed in 1992: article 67 (the President of the Council of State
  declares the state of emergency; the law says which rights are treated differently), 90 f)
  (general mobilisation, by the Council of State), 93 i), 101.
- Law 75 of 1994: articles 1, 9 to 11 (the situations, the rights and the measures), 18 and 19
  (mobilisation), 20 to 23 (state of emergency).
- Constitution of 2019: article 128 (the President of the Republic), 218, 222 to 224.
- Law 131 of 2019, articles 235 and 236; Law 136 of 2020, article 61.
- The code of children of 2026, article 97; the migration law, article 98, and the law of
  foreigners, article 5, both from 1 November 2026.

## Cases

18 cases, written from the text and `Local.lean` alone, and type-checked against a stand-in cell
before they were committed. 17 hold; one was wrong and is withdrawn. They cover who declares a
state of emergency on each side of the 2019 Constitution, that no text sets its length, its
extension until 2019, the longest duration in 1996, the rights in 1996, the general mobilisation,
the disaster situation, children and foreigners.

One more case, `r650_after_reading_council_vote`, was written after the cell's files were read,
so it is not a blind case. It pins the vote by which the Consejo de Estado decreed a mobilisation
before 10 April 2019: article 91 of the Constitution of 1976, as printed since 1992, has every
decision of the council taken by "la mayoría simple de sus integrantes", which is more than half
of its members. It holds.

The mutation check changed
eight of the 21 places it found, and the cases catch all eight. The blind cases and the cell's own
left the threshold of the council's vote uncaught; the case written after reading catches it.

## Mismatches

- `r650_no_longest_today`, withdrawn: article 61.4 of Law 136 sends an extension to "la Ley
  Especial" without naming it, so the text does not settle that extensions have no limit. The cell
  leaves the longest duration to a person, rightly.

## Citations

The quotes of the cell's 26 citations are in their snapshots. I read them against the branches and
found each to support what rests on it.

## Classes

- The state of emergency: `state-of-emergency`.
- The general mobilisation: `general-mobilisation`.
- The disaster situation, from 10 April 2019: `disaster-situation`.
- Persons under eighteen, from 28 January 2026: `child`, and within the other two branches.
- Foreigners and stateless persons, from 1 November 2026: `foreigner`, and within the other
  branches.
- Cuban citizens entering the country, from 1 November 2026: in the general branch.
- An emergency in part of the territory: no provision found gives it another answer.

## Not checked

The mirror does not hold a law on disaster situations or any "Ley Especial". I did not compare the
texts of 1992 and 1995, which are transcriptions, with the page images.
