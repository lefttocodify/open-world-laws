# Spain's pension age: review 182

A dual-model reading, assigned by issue #182 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps: the sections down to "Cases" with the provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened, and the sections after it once the cases had been run. The sections from "The amendment" on were brought in step with the cell on 23 December 2026, once pull request 333 had amended it. `Local` then had two new fields, so each literal of the blind cases gained `group := .other` and `partTime := false`.

## Read before the cases

- The topic's module, `OWL/Topics/Labor/PensionAge/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The first names articles 205, 206 and 206 bis and the fourth and seventh transitional provisions of the General Social Security Act of 2015, and gives the first day as 2 January 2016. The second has the date of birth, the age from which the person pays in, and three fields: arduous work, disability, and an earlier law kept by the fourth transitional provision.
- `docs/cells.md`, which shows this cell as an example: ages by date of birth and start of the career, rows for a career from 27 and later, the table read by the year in which the age is reached, the fifteen years of article 205, and a `human` blocker on arduous work. So the reader had seen parts of the encoding, and the cases on those points are not fully blind.
- The coordinator had said that the cell has no Classes section.
- A branch named for this review existed in the clone, with one commit of another session from 11 December 2026. The reader saw its message and the names of its files, opened none of them, and worked on a branch of its own.
- The text mirror at the pinned commit `73bd99dad123`, whose folder `ES` holds 51 norms.

Nothing else of the cell was seen, and `main`'s log was not listed.

The searches of the mirror, in `ES` at `73bd99dad123`, every norm:

1. `jubilación`. The provisions that set the age of the contributory pension are in the General Social Security Act. The others are on forced retirement of judges, prosecutors, the military and employees, on pension funds, taxes, and other benefits.
2. In that Act, `edad de jubilación`, `edad mínima`, `edad ordinaria`, `coeficiente reductor` and `edad de acceso`: articles 205 to 208, 214, 215 and 311, the twentieth additional provision with its bis and ter, and the fourth, fifth, seventh, tenth and eleventh transitional provisions.
3. How periods paid in are counted: articles 235 to 237 and 247, and the fourteenth transitional provision.

## Provisions found

- Article 204: the pension is for those who, «alcanzada la edad establecida», stop or have stopped work. Article 205.1 a): 67 years, or 65 «cuando se acrediten treinta y ocho años y seis meses de cotización», counted in whole years and months. Article 205.1 b): at least fifteen years paid in, two of them within the last fifteen.
- The seventh transitional provision: the ages and the periods apply by steps, in a table by year from 2013 to 2027. In 2025 and 2026, 38 years and 3 months for 65, or else 66 years and 8 months and 66 years and 10 months.
- Article 318 d): articles 205 and 206 apply to the self-employed.
- Article 206.1: a royal decree may lower the age for groups whose work is exceptionally arduous, toxic, dangerous or unhealthy. Article 206.2 and, from 1 January 2022, article 206 bis.1: likewise for a disability of 65 per cent, or of 45 per cent of the kinds that regulation sets. No age under fifty-two.
- The twentieth additional provision, from 2 January 2016: for the members of the Ertzaintza the ordinary age «se reducirá» by 0.20 of each full year worked in the force, and not under sixty, or fifty-nine with thirty-five years. It applies once the joint commission on the quota makes an agreement on its funding effective. The twentieth bis, from 1 January 2022: the same for the Mossos d'Esquadra, from the day that law came into force. The twentieth ter, from the same day: the same for the Policía Foral de Navarra, once its commission makes an agreement effective.
- The fourth transitional provision, paragraphs 2 to 5: earlier laws kept for those who met the conditions before the laws of 1985 and 1997, and the law before that of 2011 for those whose work ended before 1 April 2013 and for two more groups, for pensions that arise before a day moved from 2019 to 2022, and without an end from 1 January 2022, when the more favourable law applies. Paragraph 1, rule 2, and the fifth transitional provision: from sixty with a reduction, for those insured on 1 January 1967.
- Article 247, for part-time workers. From 2 January 2016 to 30 September 2023 a period of part-time work counts for the days that the share of the working day gives, and the minimum period is lowered by the person's overall share. From 1 October 2023 it counts whole.
- Articles 207, 208 and 215: early and partial retirement, with a reduction or in part.

## Classes found in the text

- Workers in arduous, toxic, dangerous or unhealthy work, and persons with a disability: a lower age, by royal decree.
- Members of the Ertzaintza from 2 January 2016, and of the Mossos d'Esquadra and the Policía Foral de Navarra from 1 January 2022: a lower age that the Act itself sets, with no royal decree. `Local.lean` has no field for them, and its field for arduous work is about the decrees of article 206.1. The reader looks for them in the encoding.
- Those for whom an earlier law is kept.
- Those who pay in for fewer years: a higher age, by the table, and those with under fifteen years.
- Part-time workers until 30 September 2023: their years count in part, so the period for 65 may not be reached at 65. `Local.lean` has no field for them.
- Parents: articles 235 and 236 add days for births and for care only where the person was not paying in. One who pays in without a break gets the same answer.
- The self-employed, those not in work when the pension arises, and women: the text gives these classes no different answer.
- Civil servants under their own scheme are left out by the topic.

## Points the text leaves open

- Whether the period for 65 is, for a part-time worker until 30 September 2023, a «período mínimo de cotización exigido» that the overall share lowers too. No case.
- Whether the agreements on funding for the Ertzaintza and the Policía Foral de Navarra were made effective: no text in the mirror says. No case, since the cell has no such fact.
- Which age the earlier law sets for a person for whom it is kept: the mirror does not hold it. The case says only that the answer is not settled.
- On which day a person completes a year paid in. The cases take whole years from the birthday on which the person began.

## Cases

Thirty cases were written from the text alone, before the encoding was read: the day before the first day; 65 for a man and a woman on three days; the row of each year from 2016 to 2026 save 2018 for one with fewer years; those who reach the longer period some months after 65; those of 2027 and later; one who needs the fifteen years; and the three classes whose age the mirror's texts do not settle.

## After reading the encoding

This section tells of the cell as first merged, before the amendment.

Of the thirty cases, twenty-nine hold as they were written, and one is withdrawn. The cell has two versions, from 2 January 2016 and 1 January 2022, one general branch for a career that starts at 26 or before, and exceptions for the later starts, the years before the table, arduous work, a disability and an earlier law. The ages by date of birth that the reader worked out from the table are the cell's.

Two classes have no branch, and are findings sent to the coordinator:

- The members of three police forces. The twentieth additional provision lowers the ordinary age of article 205.1 a) for the Ertzaintza from 2 January 2016, and the twentieth bis and ter do so for the Mossos d'Esquadra and the Policía Foral de Navarra from 1 January 2022: the age «se reducirá en un período equivalente al que resulte de aplicar el coeficiente reductor del 0,20 a los años completos efectivamente trabajados», and not under sixty, or fifty-nine with thirty-five years. The Act sets this itself, so the field `arduous`, on the royal decrees of article 206.1, does not take them in. The cell answers 65 for the standard person who is one of them.
- Part-time workers, from 2 January 2016 to 30 September 2023. Article 247 a) counts a period of part-time work by «el coeficiente de parcialidad», so one who has paid in part-time since 22 may not have the years for 65. Letter c) lowers «El período mínimo de cotización exigido» by the overall share, and does not say whether that is also the period of article 205.1 a). From 1 October 2023 the same work counts «cualquiera que sea la duración de la jornada realizada». The cell answers 65.

Article 247.2 as worded on 1 April 2025, on permanent seasonal workers, was read for the same test, with the other wordings and before the encoding, and was left out of the sections above. It counts «todo el período durante el cual hayan permanecido en situación de alta con un contrato fijo-discontinuo», times 1.5, «sin que el número total de días computables como cotizados anualmente por el trabajador pueda superar el número de días naturales de cada año». The topic's person pays in without a break, so already has every day of each year, and the multiplier can add none. One who is registered for part of the year only does not pay in without a break. The text gives this class no different answer to the topic's question. Article 247.1 of the same wording keeps the rule of 1 October 2023 for part-time workers.

The cell's notes list article 247 among the hits of a search for an age for mothers or parents, and the additional provisions on the three forces nowhere. They have no Classes section. Their searches were made on an earlier commit of the mirror, with 33 norms.

## The amendment

Pull request 333 gave the police forces and part-time workers their branches, added a branch for workers of some special schemes, and gave the cell a third version from 1 October 2023. The review now reads the cell on `main` at `945b2d83`. The twenty-nine blind cases that held still hold, with no change but the new fields. `main` has since moved its pin to the mirror's commit `3b2bfb20d517`. That commit adds articles of one norm, `boe-a-1977-7445`, and changes nothing in the General Social Security Act.

Each new branch was read against the text:

- `ertzaintza`, in each version. The twentieth additional provision lowers the ordinary age by 0.20 of a year for each full year in the force, for those still registered in it when the pension arises. Paragraph 4 makes it wait for an agreement on funding. The age turns on both, and the question gives neither, so the `fact` and the gap are right.
- `mossos-d-esquadra`, from 1 January 2022. The provision has the same rule, and paragraph 4 applies it from the law's coming into force, so the `fact` stands alone.
- `policia-foral`, from 1 January 2022. The same rule, waiting for an agreement of another commission.
- `part-time`, from 2 January 2016 to 30 September 2023. Letter c) of article 247 lowers «El período mínimo de cotización exigido» for each benefit that has one. The period of article 205.1 a) gives an earlier age, while that of article 205.1 b) opens the pension. The text does not say whether the first is such a minimum, so the `human` blocker is right.
- `special-scheme-coefficients`, in each version, which the reader had not listed as a class. The eleventh transitional provision takes the workers of the special schemes that had reducing coefficients recognised when the Law 40/2007 came into force out of the floor of fifty-two years, and applies to them «las reglas establecidas en la normativa anterior». Those coefficients lower the age, and the rules on them are not in the mirror. So these workers have another answer than the standard one, and the gap is right. The reader's search 2 had found the provision, and the reader had taken it for a rule on the floor alone. The two wordings differ only in the paragraph of article 206 they name, 206.3 and then 206.6, and each version cites its own.

The third version starts on 1 October 2023, the day of the second wording of article 247, which counts part-time work «cualquiera que sea la duración de la jornada realizada en cada uno de ellos» and has no share. The branch `part-time` ends the day before. Nothing else the cell answers changes that day. Article 205, the table, article 206, article 206 bis and the additional provisions keep their wordings. The fourth transitional provision is cited there as worded on 1 April 2023, in force on the version's first day. Its paragraphs 2 to 5 are those of 1 January 2022, and those of 25 December 2024 are the same, so no version is missing for it.

Two of these branches together, or one of them with a shorter career, give Core's `conflict` gap. The text joins the two rules there, since the reduction is taken from the age that the career gives, and the cell has no way to write the sum. The answer is open, as it should be, and the cell's notes say why.

## Cases written after the encoding was read

The twelve cases under "After the amendment" in `Cases.lean` were written after the encoding had been read, so they are not blind. They pin the three forces, the special schemes and part-time work on each side of 1 January 2022 and of 1 October 2023 where their answers change, a shorter career with a force and with part-time work, and that the standard person and the table do not change on 1 October 2023. All twelve hold.

## Mismatches

One, withdrawn: a career that starts at 55 gives 70, the age at which fifteen years are paid in. The text gives that age, and the cell's blocker `working` says so in words, since an age is written as a literal. `docs/cells.md` sets that form for an answer the text gives and a cell cannot write. Since the blind cases do not all hold, the review is one commit.

## Citations

Each of the cell's 31 quotes was searched for in its snapshot at `73bd99dad123`, runs of white space taken as one space. Each is there once, among them the whole table of the seventh transitional provision.

## Classes

- Arduous work, a disability and an earlier law: `arduous-work`, `disability` and `earlier-law`, each with a gap for the text the mirror does not hold.
- Fewer years paid in: `career-from-27` to `career-from-52`, `shorter-career` and `before-the-table`.
- The three police forces: `ertzaintza` in each version, and `mossos-d-esquadra` and `policia-foral` from 1 January 2022.
- Part-time workers until 30 September 2023: `part-time`. From the next day the text gives them no different answer.
- Workers of the special schemes of the eleventh transitional provision: `special-scheme-coefficients`.
- Women, the self-employed, those not in work when the pension arises, and parents who pay in without a break: no different answer.
- Those insured on 1 January 1967, and early and partial retirement: a pension drawn early with a reduction or in part, which the topic leaves out.

## The mutation check

`owl review --mutants`, the default run, on the amended cell found 72 places and made eight changes, all to ages of 65 in the general branch and in the rows for shorter careers. All eight were caught. The other places were not tried, since the full run is long.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado: the mirror's snapshots are cut from the consolidated text.
- The royal decrees on lower ages, the laws before those of 1985, 1997 and 2011, and whether the agreements on funding for the Ertzaintza and the Policía Foral de Navarra were made: the mirror holds none.
- Articles 209 and 210 of the Act, which the mirror leaves out since they hold images.
- Independence beyond what this file says: two models of one family, whose agreement is weaker evidence than that of two families.
