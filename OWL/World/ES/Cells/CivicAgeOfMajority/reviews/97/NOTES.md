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
