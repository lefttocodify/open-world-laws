# Spain's citizenship by birth: review 213

A dual-model reading, assigned by issue #213 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. The cell was written with Claude Opus 5.5. This file was written in two steps: the sections down to "Cases" with the provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened, and the sections after it once the cases had been run. The sections after "Cases" were brought in step with the cell on 23 December 2026, once pull request 327 had amended it.

## Read before the cases

- The topic's module, `OWL/Topics/Civic/Citizenship/ByBirth/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The first names article 17 of the Civil Code and articles 11.1 and 14 and the repealing provision of the Constitution, and gives the first day as 29 December 1978. The second says that the rule turns on no fact of its own. So the reader knew, before the search, which provisions the cell names and that it has no exception.
- `docs/cells.md`, which every reader is told to read, says of this cell that it leaves to a person whether the Constitution's repeal of «cuantas disposiciones se opongan» took away a condition of the Civil Code. The reader knew that before reading the texts, so the two cases on the mother before 19 August 1982 are not blind on that point.
- The text mirror at the pinned commit `73bd99dad123`, whose folder `ES` holds 51 norms.

Nothing else of the cell was seen: no encoding, case, note, review or pull request, and `main`'s log was not listed.

The searches of the mirror, in `ES` at `73bd99dad123`, every norm:

1. `nacionalidad`, `español de origen`, `naturaleza española`: articles 9, 15, 17 to 26, 28, 107 and 180 of the Civil Code, articles 2, 11 and 149 of the Constitution, and provisions of other laws that ask for a nationality or deal with its papers and give no rule on birth.
2. `hijos de padre`, `hijos de madre`, `nacidos en España`, `nacido fuera de España`, `filiación`, `servicio diplomático`, `apátrida`, `carecieren de nacionalidad`: the same articles of the Civil Code, and others on filiation, adoption, benefits and crimes, which give no nationality. Classes found: those listed below.
3. Articles 17 to 28 of the Civil Code, read in every wording the mirror holds.
4. The norm entries of the manifest, for titles with `nacionalidad`, `Registro Civil` and `memoria democrática`: the mirror records the Law 18/1990, the Law 20/2022 and others, and holds no snapshot of them.

## Provisions found

- Article 17 of the Civil Code, wording of 5 August 1954, in force until 18 August 1982. Spanish are the children of a Spanish father, first; the children of a Spanish mother and a foreign father «cuando no sigan la nacionalidad del padre», second; those born in Spain of foreign parents «si éstos hubieran nacido en España y en ella estuviesen domiciliados al tiempo del nacimiento», save the children of foreigners «adscritos al servicio diplomático», third; and those born in Spain of unknown parents, fourth.
- The same article, wording of 19 August 1982. Spanish by origin are the children of a Spanish father or mother, 1; those born in Spain of foreign parents if at least one of them was born in Spain too, save the children of a father or mother «adscritos al servicio diplomático o consular», 2; and cases against statelessness and for unknown filiation, 3 and 4.
- The same article, wording of 7 January 1991. The same by paragraph 1 a) and b), the exception now being the children of «funcionario diplomático o consular acreditado en España»; c) and d) are the cases against statelessness. Paragraph 2: a filiation or a birth in Spain determined after the age of eighteen is not by itself a cause of acquisition, and gives a right to opt within two years.
- Article 18 of the Civil Code, wording of 5 August 1954: those born in Spain of foreign parents and outside article 17, third, may opt for the nationality within the year after majority. It is an option of the grown child and not nationality at birth, and it bears on what birth in Spain gives until 18 August 1982.
- The Constitution, article 11.1: nationality is acquired as the law says. Article 14: the Spanish are equal before the law, with no discrimination by birth or sex. Repealing provision, paragraph 3: «quedan derogadas cuantas disposiciones se opongan a lo establecido en esta Constitución». Final provision: in force on the day of publication, 29 December 1978.

Read and not listed: articles 20 to 26 of the Civil Code on option, naturalisation, loss and recovery, which give nothing at birth; article 20.1 b) from 9 January 2003, an option for those with a parent Spanish by origin and born in Spain; article 19 on adoption, which the topic leaves out; article 39.2 of the Constitution, on the equality of children whatever their filiation.

## Classes found in the text

- Children born in Spain of foreign parents in the diplomatic service (from 19 August 1982, or the consular service; from 7 January 1991, of an accredited diplomatic or consular official): article 17, third, 17.2 and 17.1 b), each in its last sentence. Birth in Spain gives them nothing, even where a parent was born in Spain. That is another answer to `soil`: `none`.
- From 7 January 1991, a person whose filiation or birth in Spain is determined after the age of eighteen: article 17.2. Neither is by itself a cause of acquisition; there is a right to opt within two years. That is another answer to each of the three fields.
- Until 18 August 1982, the child of a Spanish mother who does not follow the nationality of the foreign father: article 17, second. That child is Spanish on any reading of the Constitution, while the standard child's case is open.
- Children of unknown parents or who would be stateless, and adopted children: left out by the topic.

`Local.lean` has no fact, so no case can be written on any of these.

## Points the text leaves open

- Until 18 August 1982, whether the child of a Spanish mother and a foreign father was Spanish at birth where the child followed the father's nationality. Article 17, second, says not; the Constitution repeals what opposes it, and its article 14 bars discrimination by sex. The texts do not say whether that condition fell.

## Cases

Eighteen cases were written from the text alone, before the encoding was read: birth in Spain and descent through each parent on the first day, on each side of 19 August 1982 and 7 January 1991 and in 2026; the day before the cell's first day; and that nothing is left open in 2026. The mother until 18 August 1982 is pinned as not determined.

## After reading the encoding

All eighteen cases hold, as they were written. The cell answers as the reader expected: birth in Spain is conditional in each wording, the father gives nationality in each, the mother from 19 August 1982, and until then the mother's case is undetermined, with a `fact` blocker on the law of the father's nationality and a `human` blocker on whether the Constitution repealed the condition.

## The amendment

The cell was first read as merged at `34b53a72`. It then had no branch for three classes, and the reader sent that to the coordinator as a finding. Pull request 327 gave each its branch, and the review now reads the cell on `main` at `16f257d9`. The eighteen blind cases hold on the amended cell with no change.

Each new branch was read against the text:

- `diplomatic`, until 18 August 1982, on article 17, third, last sentence: the words name the diplomatic service alone, so the consul's child stays in the general branch.
- `diplomatic-or-consular`, in the wording of 1982 on 17.2 and in that of 1990 on 17.1 b): the words name both services.
- `late-determination`, from 7 January 1991, on 17.2. In the wording of 1982 the last paragraph of article 17 makes a later filiation give nationality «automáticamente», so the class starts on 7 January 1991, as the cell has it.
- `apart-from-father`, until 18 August 1982, on article 17, second. The mother's field is true whatever became of the condition.

Two overlaps have an order that the conditions of the branches set and the notes state. `late-determination` comes before the service branch from 1991, and both give nothing from birth in Spain. `apart-from-father` comes before `diplomatic`, so the cell answers `conditional` for `soil` where both facts hold. No one person can be in both classes, since the exception for the service qualifies a rule for those born «de padres extranjeros», and the child of a Spanish mother is not one. So that order gives no person a wrong answer.

`late` is one fact for a late filiation and for a late birth in Spain. A child whose filiation was known in time and whose birth in Spain alone was determined late is Spanish through a Spanish parent by 17.1 a). The topic's child of a Spanish parent is born abroad, so a late birth in Spain does not arise for them, and the answer `false` on descent is right for a late filiation. The cell's notes do not say this.

## Cases written after the encoding was read

The eleven cases under "After the amendment" in `Cases.lean` were written after the encoding had been read, so they are not blind. They pin each new class on both sides of each day where its answer changes: 18 and 19 August 1982 for the consul's child and for the child of a Spanish mother who does not follow the father, 6 and 7 January 1991 for the late determination, and the diplomat's child in each wording. All eleven hold.

## Mismatches

None. No blind case failed: the finding was of classes that no case could state while `Local` had no fact.

## Citations

Each of the cell's quotes was searched for in its snapshot at `73bd99dad123`, runs of white space taken as one space. Each is there once, and every snapshot is `in-force`. Each supports the field that rests on it: article 17, first, second and third, as worded in 1954; paragraphs 1 and 2 as worded in 1982; paragraph 1 a) and b) as worded in 1990; article 11.1 of the Constitution for the law that governs; article 14 and the repealing provision for the point left to a person. The amendment's four quotes are the last sentence of article 17, third, that of 17.2 as worded in 1982, that of 17.1 b) and the whole of 17.2 as worded in 1990: each is there and supports its branch.

The cell's first searches name the mirror's commit `9d06deb`, of 33 norms, and the amendment's name the pin. The reader's searches at the pin, of 51 norms, find no other rule on nationality at birth.

## Classes

- In each version, the children of foreigners in the diplomatic service, and from 19 August 1982 in the consular service: `diplomatic` until 18 August 1982 and `diplomatic-or-consular` in the two later versions, each with `soil` as `none`.
- From 7 January 1991, article 17.2, a person whose filiation or birth in Spain is determined after the age of eighteen: `late-determination`.
- Until 18 August 1982, article 17, second, the child of a Spanish mother who does not follow the foreign father's nationality: `apart-from-father`. The child who follows it, or of whom it is not known, stays undetermined in `wording-1954`.
- Children of unknown parents or who would be stateless, and adopted children: the topic leaves them out.
- The topic's module names children born out of wedlock as left out. No provision read gives them a different answer.

## The mutation check

`owl review --mutants`, the default run, on the amended cell found eight places and made eight changes: the first day of each version and the condition of each new branch. All eight were caught.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado: the mirror's snapshots are cut from the consolidated text.
- The laws that wrote the wordings of 1954, 1982 and 1990, published as `BOE-A-1954-10882`, `BOE-A-1982-19493` and `BOE-A-1990-30520`: the mirror holds none, so their transitional provisions were not read.
- Independence beyond what this file says: the cell was written with Claude Opus 5.5 and read with Claude Opus 5.6, two models of one family, whose agreement is weaker evidence than that of two families.
