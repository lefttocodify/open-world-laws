# Spain's age of majority: review 97

A dual-model reading, assigned by issue #97 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Civic/AgeOfMajority/V1.lean`. Its standard person is a national of the jurisdiction, domiciled in it, under its general civil law.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 9, 13, 14, 16, 240, 246, 315, 320 and 322 of the Civil Code and article 12, article 149 and the second additional provision of the Constitution, and `cell.toml` gives the cell's first day as 17 November 1978. `Local.lean` gives the one local fact, whose civil law the person is under: common, foral or a foreigner's. So the reader knew the articles, the first day and the three kinds of person before the search.
- The first lines of the cases of Zedland's worked cell for the same topic, `OWL/World/ZZ/Cells/CivicAgeOfMajority/Cases.lean`, for the shape of a case, and Core's `Age` and `Blocker`.
- The text mirror at the pinned commit `a23bcefb8931`. Its folder `ES` holds 28 norms, the Civil Code (`boe-a-1889-4763`) and the Constitution (`boe-a-1978-31229`) among them, and the mirror's record of each norm in `manifest/ES/norms/` was read for its title and dates.

Seen before the cases: the same author's cells read for reviews 64, 65, 74, 77, 79, 80 and 87 earlier in the same session. The branch was started without listing `main`'s log and without printing any commit of `main`, so the subject line of the commit that added this cell was not seen. The cell's pull request, its description and its commit message were not opened.

The search of the mirror, in `ES` at `a23bcefb8931`, every snapshot of all 28 norms: `mayor de edad`, `mayores de edad`, `mayoría de edad`, `mayor edad`, `dieciocho años`, `diez y ocho años`, `veintiún años`, `veintitrés años`, `vecindad civil`, `ley personal`, `derecho foral`, `derechos forales`, `Compilaci`, `capacidad de obrar`, `plena capacidad`, `beneficio de la mayor edad` and `habilitación de edad`. `diez y ocho años` named nothing. These were read in full:

- of the Civil Code: every wording the mirror holds of articles 315, 320 and 322; articles 314, 317, 318, 321 and 323 in the wordings in force from 17 November 1978; articles 239, 240, 246 and 247 in the wording of 3 September 2021; articles 9, 12, 13, 14, 15 and 16 in the wording of 29 July 1974, with the first paragraphs of the later wordings of articles 9, 14 and 16;
- of the Constitution: article 12, the first and second additional provisions, rule 8.ª of article 149.1 and the final provision;
- of the other norms, the hits nearest to the point: article 7 of the workers' statute (`boe-a-2015-11430`), article 19 of the Criminal Code (`boe-a-1995-25444`), article 2 of the electoral law (`boe-a-1985-11672`) and article 1 of the law on the criminal responsibility of minors (`boe-a-2000-641`). Each sets an age for one act or one field, or takes the Civil Code's capacity as it is, and none says when a person comes of age.

## Provisions found

The age, in the Civil Code:

- Article 320, in the wording the mirror dates 17 November 1978: «La mayor edad empieza a los dieciocho años cumplidos.» And its second paragraph: «El mayor de edad es capaz para todos los actos de la vida civil, salvo las excepciones establecidas en casos especiales por este Código.»
- Article 315, in the wording the mirror dates 8 June 1981: «La mayor edad empieza a los dieciocho años cumplidos.» From that day article 320 is on the emancipation a judge grants, and article 322 has the words on capacity.
- Article 240, in the wording the mirror dates 3 September 2021: «La mayor edad empieza a los dieciocho años cumplidos.» From that day article 246 has the words on capacity: «El mayor de edad puede realizar todos los actos de la vida civil, salvo las excepciones establecidas en casos especiales por este Código.» Articles 315 and 322 are repealed from the same day.
- Articles 317 (wording of 1889), 323 (wording of 8 June 1981) and 247 (wording of 3 September 2021): emancipation lets a minor act «como si fuera mayor», but «hasta que llegue a la mayor edad» the emancipated minor may not borrow money or dispose of land without consent. Emancipation is from sixteen (article 318 in the wording of 17 November 1978, article 320 in that of 8 June 1981). So capacity comes in two stages, and the topic asks for the last one.

The age, in the Constitution, in the wording in force from 29 December 1978:

- Article 12: «Los españoles son mayores de edad a los dieciocho años.»
- The second additional provision: «La declaración de mayoría de edad contenida en el artículo 12 de esta Constitución no perjudica las situaciones amparadas por los derechos forales en el ámbito del Derecho privado.»
- The final provision: the Constitution comes into force on the day of its publication, which the mirror's record gives as 29 December 1978.

Whose law, in the Civil Code:

- Article 9.1, the same words in every wording from 29 July 1974 to 3 September 2021: «La ley personal correspondiente a las personas físicas es la determinada por su nacionalidad. Dicha ley regirá la capacidad y el estado civil, los derechos y deberes de familia y la sucesión por causa de muerte.» And: «El cambio de ley personal no afectará a la mayoría de edad adquirida de conformidad con la ley personal anterior.» So Spanish law gives the age of a Spaniard, wherever domiciled, and sends a foreigner's to the law of their nationality. Article 9.10 gives a person with no nationality the law of their habitual residence.
- Article 13 (wording of 29 July 1974): the preliminary title and title IV of book I apply directly in all Spain; «En lo demás, y con pleno respeto a los derechos especiales o forales de las provincias o territorios en que están vigentes, regirá el Código Civil como derecho supletorio».
- Article 14.1 (wordings of 29 July 1974 and 7 November 1990): «La sujeción al derecho civil común o al especial o foral se determina por la vecindad civil.»
- Article 16.1 (wordings of 29 July 1974 and 7 November 1990): between Spain's civil laws, the personal law is «la determinada por la vecindad civil».

Read and not listed: article 149.1, rule 8.ª, of the Constitution, which keeps civil legislation for the State «sin perjuicio de la conservación, modificación y desarrollo por las Comunidades Autónomas de los derechos civiles, forales o especiales, allí donde existan»; its first additional provision, on the historic rights of the foral territories; articles 12 and 15 of the Civil Code; and the hits in the other norms named above.

## Points the text leaves open

- A Spaniard under a foral or special civil law. Article 16.1 makes that law the personal law, article 13.2 makes the Civil Code supplementary to it, and the mirror holds no foral law. From 29 December 1978 article 12 of the Constitution gives eighteen for «Los españoles», all of them, and the second additional provision keeps «las situaciones amparadas por los derechos forales», which could not be read. So the reader's case says only that such a person gets eighteen or no age, and does not pick.
- A foreigner. Article 9.1 sends capacity to the law of the nationality, so Spanish law gives no age. Whether that is best written as a missing fact, as written law outside the encoding or as a delegation is a matter of the encoding, and the reader's case says only that no age is given.
- The days before 17 November 1978. The mirror holds earlier wordings of article 320, with twenty-three years from 16 August 1889 and twenty-one from 13 August 1972. `cell.toml` starts the cell at the wording of 1978, and the reader's cases do too. Whether the mirror's chain of wordings before 1978 is complete could not be checked: the front matter of the 1978 snapshot names the gazette entry `BOE-A-1978-28627`, and the mirror does not hold that norm.
- A person with no nationality, or with two. Article 9.9 and 9.10 say whose law governs, and the cell's local fact has no place for them.
- «dieciocho años cumplidos», with the day of birth counted whole (article 315, second paragraph, from 1981, and article 240 from 2021). An `Age` holds years and months, so the cases give eighteen years.

## Cases

Eleven cases were written from the text alone, before the encoding was read:

- a Spaniard under the common civil law comes of age at eighteen, on a day in 2026;
- the same on 17 November 1978 and on 28 December 1978, before the Constitution;
- the same on 29 December 1978, the Constitution's first day;
- the same on 7 and 8 June 1981, when the words move from article 320 to article 315;
- the same on 2 and 3 September 2021, when the words move to article 240;
- the answer is not sixteen: emancipation is a first stage;
- the standard person is, in the cell's own terms, a Spaniard under the common civil law;
- a foreigner gets no age from Spanish law, on the first day, on 29 December 1978 and in 2026;
- a Spaniard under a foral law gets eighteen or no age, on the same three days;
- for the standard person the answer leaves nothing open;
- 16 November 1978 is before the cell, and 17 November 1978 is not.

## After the encoding was read

All eleven cases hold, and they are in `Cases.lean` as they were written. Nothing in the cases changed after the encoding was read.

## Mismatches

None.

The cell answers eighteen for a Spaniard under the common civil law in each of its four versions, `undetermined` with a `gap` blocker for a Spaniard under a foral or special civil law, and `undetermined` with a `fact` blocker, the person's nationality, for a foreigner. The reader's cases expected eighteen, no age for a foreigner, and eighteen or no age for a Spaniard under a foral law.

Four points for a person, none of them a mismatch:

- A Spaniard under a foral law, from 29 December 1978. Article 12 of the Constitution says «Los españoles son mayores de edad a los dieciocho años», of every Spaniard. The cell's exception for such a person stays `undetermined` after that day, on the second additional provision and rule 8.ª of article 149.1, and does not cite article 12. Whether article 12 alone gives eighteen to a Spaniard under a foral law turns on what «las situaciones amparadas por los derechos forales» covers, and the mirror holds no foral law. The reader's case was written to hold either way, for that reason. The cell's answer is the careful one while those laws cannot be read.
- The version of three citations. The cell cites article 9.1 in its wording of 29 July 1974 for a foreigner on every day up to 2 September 2021, and articles 14.1 and 16.1 in their wordings of 29 July 1974 for a Spaniard under a foral law up to the same day. The mirror holds later wordings that were in force in that time: of article 9 from 7 December 1987, 7 November 1990, 16 February 1996, 19 May 1999, 1 October 2003, 30 December 2007 and 18 August 2015, and of articles 14 and 16 from 7 November 1990. The words the cell quotes are in each of those wordings, unchanged, so the answer is right on every day; the version cited is not the one in force on the later days.
- Article 13.1 and the Code's titles. The exception for a foral law rests on the age of majority not being among the rules that article 13.1 applies directly in all Spain, which are the preliminary title's and those of title IV of book I. The cell's notes take the titles from the publisher's index, read on its site. The mirror holds a few of the Code's headings as snapshots of their own, among them two wordings of title X and several sections, and not the heading of title IV of book I nor of the titles that hold articles 239 to 248 and 314 to 324. So the reader could not check from the mirror which title holds the articles on the age, and read nothing outside it. The notes' sentence that the mirror does not hold the Code's headings is true of the ones that matter here and too wide as it stands.
- A slip in the cell's notes, which changes nothing: under "Searches" they say that the only hit of `veintiún` or `veintitrés` in force on or after 17 November 1978 is article 22. The mirror also marks the Code's fifth transitional provision (`quinta`, wording of 1889) in force, which speaks of children who had reached twenty-three when the Code began. It has no bearing on the age.

## Provisions that only one side found

The cell cites sixteen quotes from fifteen snapshots, and the reader listed fourteen of the fifteen. The cell alone cites article 149 of the Constitution. The reader alone listed articles 317, 323 and 247 of the Civil Code, on the limits that last until the age of majority, and the Constitution's final provision. `review.toml` says of each why it does or does not bear on the rule. The cell's notes read all four of the reader's and come to the same view of them.

## Citations

Each of the cell's sixteen quotes was searched for, whole, in its snapshot at the pinned commit `a23bcefb8931`, and each is there once:

- `cc320`, `cc315` and `cc240`: the sentence «La mayor edad empieza a los dieciocho años cumplidos.», in article 320 from 17 November 1978, article 315 from 8 June 1981 and article 240 from 3 September 2021. Each supports eighteen for the version that cites it.
- `cc320capacity`, `cc322` and `cc246`: the sentence that gives the person of age capacity for every act of civil life, in the three wordings. Each supports that the age is the one of full capacity.
- `a12`: article 12 of the Constitution, whole. It supports eighteen from 29 December 1978.
- `cc9` and `cc9now`: the first two sentences of article 9.1, in the wordings of 29 July 1974 and 3 September 2021. They support that a foreigner's capacity is under the law of their nationality.
- `cc13`: article 13.2, whole. It supports that the Code is supplementary where a foral or special law is in force.
- `cc14`, `cc14now`, `cc16` and `cc16now`: article 14.1 and rule 1.ª of article 16.1, in the wordings of 29 July 1974 and 7 November 1990. They support that the «vecindad civil» says which civil law a Spaniard is under.
- `da2` and `a149`: the Constitution's second additional provision, whole, and the first sentence of rule 8.ª of article 149.1. They support that the Constitution keeps the foral laws beside article 12.

The front matter of the three snapshots that hold the age names the gazette entries the cell's notes give for the amending laws, and the mirror holds none of those laws.

The searches that the cell's notes report were run again at `a23bcefb8931`. The first, in all 28 norms, named hits in 22 of them and none in six: the standing orders of the Senate, as the notes say, and the law on the referendum, the law on the Court of Auditors, the law on national defence and the two decrees on the minimum wage, which the notes do not name. `ley personal` and `ley nacional` are in the Code alone, in the articles the notes list. `foral` and `extranjer` in the Constitution, and `día del nacimiento` and `veinticinco años` in the Code, name what the notes say. The hits outside the Code and the Constitution were read by their terms and not each in full.

## The mutation check

`owl review --mutants` found ten places to change and made eight changes, the most it makes in one cell, and all eight were caught:

- the age, eighteen years, one up;
- the condition of each of the five exceptions, negated: three for a Spaniard under a foral law and two for a foreigner;
- the cell's first day, 17 November 1978, one day later;
- the first day of the second version, 29 December 1978, one day later.

It did not make three changes: the age one down, and the first days of the third and fourth versions, 8 June 1981 and 3 September 2021, one day later. By reading, and not by a run: the age one down would be noticed by each of this review's cases that gives eighteen. The two first days would not be noticed by this review's cases, which pin the age, and the age is eighteen on both sides of each day. The cell's own cases `article_315_from_8_june_1981` and `article_240_from_3_september_2021` pin the citations on both sides of each day and would notice them. The same holds for the change at 29 December 1978, which the check made.

## Not checked

- The quotes against the official editions of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The laws that gave the Code its wordings of 17 November 1978, 8 June 1981 and 3 September 2021, and their transitional provisions. The mirror does not hold them.
- That the mirror's chain of wordings of article 320 before 17 November 1978 is complete. The cell does not cover those days.
- Which title of the Code holds the articles on the age of majority, as said above.
- The foral and special civil laws, and the law of any other country. The mirror holds none of them.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Fable 5.2, from the same account: two models of one family, which is the weaker case of a dual-model reading. The reader knew the cited articles, the first day and the three kinds of person from `cell.toml` and `Local.lean` before the search.
