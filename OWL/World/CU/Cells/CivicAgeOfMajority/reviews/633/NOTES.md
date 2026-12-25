# Cuba's age of majority: review 633

## Read before the cases

- The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md` and `texts-pin.toml`, and the texts of the mirror at pin `1ce210c26b544b0ff2639213c1130153c4553120`.
- `cell.toml` names the provisions the cell cites, and `Local.lean` names its classes and states some of its answers, such as that article 30's classes get no different answer from 27 September 2022. So the reading of the classes was not blind to them. The cases use the names of `Local.lean`.
- This reader read an earlier revision of the cell, for review 407. That folder was not opened for this review.
- A git status shown to the reader on 24 December 2026 listed the commit title "fix(CU:civic.age-of-majority): read the Constitution of 1976". It gives no answer.

## Provisions found

The Civil Code is `go-1987-ex9-ley-59`, in force from 12 April 1988.

- Civil Code article 7: civil laws are not retroactive unless they say so.
- Article 11: foreigners and stateless persons resident for good have the civil rights of citizens, save where the law says otherwise.
- Article 12: capacity follows the law of the State of citizenship; that of a stateless resident follows Cuban law.
- Article 19: a foreign law that sends the matter back to Cuban law is met by Cuban law.
- Article 29, first wording: full capacity at 18, or by a minor's marriage. From 27 September 2022: at 18, and a person with a disability has equal capacity of exercise.
- Article 30, first wording: restricted capacity for minors from 10, for an illness or impairment that does not wholly deprive of discernment, and for a physical impediment. From 27 September 2022: supports and adjustments on request.
- Article 31, first wording: no capacity under 10, or for an adult declared incapable. From 27 September 2022: a court designates supports and names the acts it limits.
- Article 32: how the incapacity is supplied, or the support regulated.
- Código de las Familias (`goc-2022-919-o99`), first and twenty-third final provisions: the new articles 29 to 32, and the repeal of marriage as a way to full capacity. Third transitional provision: the courts review the old declarations of incapacity within two years.
- Código de Procesos (`goc-2021-1071-o138`) article 565, from 1 January 2022: the court provides or changes a system of supports.
- Constitution of 1976 article 32, held from 13 July 1992: no dual citizenship; a foreign citizenship ends the Cuban one.
- Constitution of 2019 article 36: a Cuban with another citizenship is treated as Cuban inside the national territory. Article 100: laws are not retroactive unless they say so.
- Código de la niñez (`goc-2026-128-o11`) article 3, from 28 January 2026: a child or adolescent is a person under 18.
- Ley de Ciudadanía (`goc-2026-291-o39`) article 15, from 1 November 2026: Cuban citizenship is the one in effective use in the national territory and Cuba's missions.

Ages for single acts are left out, as the topic says: the vote at 16, work at 17 and then 18, criminal responsibility at 16, a will at 12.

## Cases

16 cases, written from the text alone and committed before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. All 16 hold. They cover the citizen at 12 April 1988, 26 and 27 September 2022 and 1 November 2026; the stateless resident; the foreigner, the person with several citizenships and the stateless person abroad; the Cuban with another citizenship; the married minor on both sides of 27 September 2022; the declared, the restricted and the supported. Where the text gives a class no age, a case only says that the cell gives none, and where two readings are open, only that it gives no age other than eighteen.

The cases were built against the real cell before the blind commit, so the reader knew that they held when committing them. The one edit after that build was for the lint, `.value?.isNone` written as `!.value?.any (fun _ => true)`, and changed no expected answer. The cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were not yet open.

`--mutants` made 8 changes to the encoding, at 23 places it could change, and the cases caught all 8.

## Mismatches

None.

## Citations

The cell's 30 citations quote words that are in their snapshots, and each supports the part of the rule that rests on it. The citations of the new articles 29 to 31 go through the first final provision of the Código de las Familias, whose words are those of the Code's own articles. Article 32 of the Constitution of 1976 is quoted from the version held from 13 July 1992.

## Classes

- A citizen of one other State: no age, by article 12.1 of the Civil Code; branch `not-a-citizen`.
- A citizen of several other States: no age; branch `several-citizenships`.
- A stateless person living in Cuba: 18, by article 12.2; branch `stateless-resident`.
- A stateless person abroad: no age; branch `stateless-abroad`.
- A Cuban with another citizenship, where no text says the Cuban one counts: no age; branch `dual-citizen`.
- One who married before 18, until 26 September 2022: the age of the marriage, which the question does not give; from 27 September 2022 also open whether it was kept; branch `full-capacity-before-eighteen`.
- One declared incapable: no full capacity until 26 September 2022, and open after it while the file is not reviewed; branch `declared-incapable-before`.
- One whose capacity article 30 b) or c) restricts, until 26 September 2022: no age; branch `restricted-capacity`. From 27 September 2022 the text gives this class no different answer.
- One with court supports, from 1 January 2022: open; branch `limited-by-judgment`.

The reader found no class without a branch.

## Not checked

The mirror does not hold the Código de Familia of 1975, the wording of the Constitution of 1976 before 1992 or the law in force before the Civil Code. The first wording of the Civil Code is a secondary text.
