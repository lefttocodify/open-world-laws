# Cuba's parental leave: review 410

## Read before the cases

The topic's module, `OWL/Topics/Labor/ParentalLeave/V1.lean`; the cell's `cell.toml` and `Local.lean`; `OWL/World/CU/SOURCES.md`; issue 410; and the mirror at the pin, `3885d116a8c0`.

Two things make the reading less than independent. The reader's context showed, in the repository's status that the tool gives a new context, the title of the commit that encoded the cell, «encode eighteen weeks for the mother», before the cases were written. And the head comment of `cell.toml` and `Local.lean`, read before the reader searched, name the author's instruments and classes, so neither list is independent of them. The notes of Cuba's annual leave cell, read for another review, name Decree-Law 56 on the care of a child. Nothing else of the cell was opened.

The blind provisions and cases were written before the review job assigned issue 410 as a cross-read.

## Provisions found

Decree-Law 56 of 2021 (`goc-2021-1134-o145`), in force from its publication, held from 14 December 2021, as Decree-Law 71 of 2023 rewrites articles 1 and 2 and Decree-Law 84 of 2024 rewrites others.

- Article 2: the law applies to mothers, fathers and relatives who work, in the state and non-state sectors; as worded in 2023, «con independencia del sector donde laboran», with no word on residence or nationality.
- Article 3: the rights arise from the mother's condition as a worker.
- Articles 5.2 and 6: the leave is «las seis (6) semanas anteriores al parto y las doce (12) semanas posteriores»; eight weeks before for a multiple pregnancy.
- Article 8: the social benefit runs from the end of the postnatal leave until the child is one year old; fifteen months as worded from 28 May 2024.
- Article 9: no monthly benefit, economic or social, is under the minimum wage.
- Article 10.1: the benefit of the leave is the average pay of the twelve months before it.
- Article 11.2 and article 35: a woman certified unfit is paid the whole average until the prenatal leave.
- Article 15: the mother must be employed when the leave begins.
- Article 19: a birth before the leave leaves the amount as it was; a late one extends the leave, paid for two weeks at most, in whole weeks.
- Article 21: a woman whose contract ended no more than three months before has the benefit.
- Article 22: six weeks after the birth where the child dies in the first four; the benefit to the twelfth week where it dies later.
- Article 23: where the mother dies, the father has the benefits she would have had.
- Article 30.1: after the postnatal leave the mother and father decide who cares for the child and draws the social benefit, at sixty per cent.
- Article 36: the benefit of a contributor to a special scheme is counted on the contribution base.

Law 116, article 63, and Law 189, article 178, give the leave «en la forma y cuantía» of the maternity law and add no length.

Near the topic: articles 39 to 49 (paid days for pregnancy checks, a daily hour and a monthly day for the child, unpaid leave, the benefit for a sick child) and articles 54 to 57 (surrogacy), which the topic leaves out; Law 116, article 116 g), and Law 189, article 264 b), leave on a death in the family.

## What the texts give

- The mother: six weeks and twelve, at the whole average pay.
- The father: no paid leave of his own. No text read gives one.
- Shared: the social benefit, which either parent may draw, until the child is one year old, fifteen months from 28 May 2024. It has no length in weeks.
- A multiple pregnancy: eight weeks and twelve.
- A late birth: seven weeks before for one up to a week late, eight for a later one.
- A child who dies in the first four weeks: six and six. One who dies later: six and twelve.
- A contributor, and a woman whose contract ended: six and twelve.
- Average pay under the minimum wage: the minimum wage a month, for six weeks and twelve.
- A woman unfit to work before the leave: a further paid time whose length the question does not give.
- A mother who dies at the birth: the father has her benefits, the second of which has no length in weeks.
- Left open, so that no case pins them: a student who does not work; a birth before the prenatal leave; a mother who dies during the leave; the social benefit of a woman whose contract ended; and a woman in military service, whose social security has its own regime (Law 105, article 5 a)) that the mirror does not hold, while article 6.1 of Decree-Law 56 speaks of every pregnant worker, «cualquiera que sea la actividad que realice».
- A temporary resident: Decree-Law 56 speaks of those who work, with no word on residence, so the text gives them no different answer. Law 116, article 4, limits the Code and not the maternity law.

## Searches

Text mirror, `CU/` at `3885d11`, `git grep`, without regard to case: «maternidad», «paternidad», «posnatal», «prenatal», «licencia» beside «padre», «parto» and «nacimiento», in the labour codes, Decree 326, the social security law and, for paternity, every norm; «extranjer», «residente», «militares» in the social security law and Decree-Law 56. Decree-Law 56 was read whole, with its later wordings.

The mirror does not hold the maternity law before Decree-Law 56, nor the social security rules of the military.

## Cases

Written from the text alone: the mother on three days, the father's none on two, the shared leave on two, the day before, and one each for a multiple pregnancy, two late births, a child's death at two times, a contributor, an ended contract, two levels of pay, a woman unfit to work and a mother who dies at the birth.

Sixteen of the nineteen hold against the encoding, and three were withdrawn, below.

## Mismatches

Three cases failed and are withdrawn, each a fault in how the reader wrote it:

- `r410_week_late` and `r410_two_weeks_late` gave one part before the birth, of seven and eight weeks. The cell gives six weeks and then one or two as a part of its own, which article 19.2 supports with «el nuevo plazo». The weeks and the pay are the same.
- `r410_contributor` took a contributor's base for the parent's pay. Article 36.1 gives a share of a contribution base, which the topic's `Pay` cannot say, and the cell leaves a `human` blocker that says so.

No case was written in their place after the encoding was read.

## Citations

The cell has thirty-three citations, of twenty-four snapshots. Each quote was found in its snapshot at `3885d11`, spaces and line breaks apart, and each supports what rests on it.

## Classes

Each class, with the branch of the cell that gives its answer:

- The standard parents (Decree-Law 56, articles 5.2, 6 and 30.1): six and twelve weeks for the mother, none of his own for the father, and a shared benefit with no length in weeks, `maternity-leave`.
- A multiple pregnancy (article 6.2): `multiple-birth`.
- A birth before the prenatal leave (article 19.1): `early-birth`. A late one (article 19.2 and 19.3): `late-birth`.
- A student mother who does not work (articles 3, 15.1 and 31): `student-mother`.
- A contract that ended before the leave (article 21.1): `contract-ended`.
- A mother, or another parent, in a special scheme (articles 30.2, 35 and 36.1): `special-scheme-mother` and `special-scheme-other-parent`.
- A child who dies (article 22): `child-dies-early` and `child-dies-later`. A mother who dies (articles 23, 25.1 and 26.1): `mother-dies`.
- Pay under the minimum wage, or whose sixty per cent is (article 9 and the first transitional provision): `pay-below-minimum-wage` and `social-benefit-raised`.
- A mother unfit to work before the leave (articles 11.2 and 35): `unfit-in-pregnancy`.
- A woman in military service: no branch. No provision read gives her another leave; Law 105 leaves the military's social security to its own law, which the mirror does not hold, and the reader left the point open. The cell's notes say the same.
- A temporary resident: the same answer as anyone who works, since Decree-Law 56 sets no condition of residence. Law 105, article 12 a), protects «los trabajadores asalariados» of every sector with no word on residence either. Law 116, article 9 a), defines «trabajador» as a Cuban or a permanent resident, for the labour relations that the Code governs. Decree-Law 56 has its own article on whom it covers, article 2, and the reader does not read that definition into it, so the two readings that the minimum wage has do not arise here. The cell's notes do not speak of foreigners; a person may judge the point otherwise.

## Not checked

The quotes against the printed Gazette; the law before 14 December 2021, which is outside the cell; the regimes that the mirror does not hold.

## After reading the encoding

The reader's reading and the cell's agree on every class the reader pinned, apart from how the parts of a late birth are cut and a contributor's pay.

The mutation run, by `owl review --mutants` alone: fifty-nine places to change, eight changes, all caught by the cell's cases and this review's together.

The reader, Claude Sonnet 5.6, and the writer, Claude Opus 5.6, are models of one family, so their agreement is weaker evidence than that of two families.
