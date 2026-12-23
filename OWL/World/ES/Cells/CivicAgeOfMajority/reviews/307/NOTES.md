# Spain's age of majority: review 307

A dual-model reading, assigned by issue #307 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. The cell was written with Claude Opus 5.5. This file was written in two steps: the sections down to "Cases" with the provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean`, `NOTES.md` and its earlier review were opened, and the sections after it once the cases had been run.

## Read before the cases

- The topic's module, `OWL/Topics/Civic/AgeOfMajority/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The first lists the articles of the Civil Code and the provisions of the Constitution that the cell cites, and gives the first day as 17 November 1978. The second names eight standings and says which provision makes each: `common`, `foral`, `foreigner`, `dual`, `several`, `stateless`, `changed` and `ward`. So the reader knew the cell's classes before the search.
- `docs/cells.md` says of this cell that it cites article 9.1 of the Civil Code in its wording of 1974 until the version that starts in 2021, and that a foreigner's answer is a `fact` blocker on their nationality.
- The folder `reviews/` holds an earlier review, 97. Its name was seen, and nothing in it was opened.
- The text mirror at the pinned commit `73bd99dad123`, whose folder `ES` holds 51 norms.

Nothing else of the cell was seen, and `main`'s log was not listed.

The searches of the mirror, in `ES` at `73bd99dad123`, every norm:

1. `mayor de edad` and its plural, `mayoría de edad`, `mayor edad`, `dieciocho años`, `veintiún años`, `18 años`, `emancipa`. The hits that set the age, or say what a person of age or an emancipated minor may do, are articles 314 to 324 of the Civil Code until 2 September 2021, articles 239 to 248 from the day after, and article 12 and the second additional provision of the Constitution. The others set ages for single acts, or use the word.
2. `interdicción`, `pródigo`, `incapacitado`, `medidas de apoyo`, in the Civil Code: articles 32, 171, 199 to 215, 221 to 230, 276, 278, 286 to 298 and, from 3 September 2021, 249 to 299. Classes found: those who reach eighteen under another's guard or with a measure of support.
3. `vecindad civil`, `derecho foral`, `foral`: articles 13 to 16 of the Civil Code, article 149.1.8.ª and the first and second additional provisions of the Constitution. The manifest records the civil compilations of Aragon, Navarre and the Balearic Islands and later laws of the Autonomous Communities, and the mirror holds no snapshot of any.

## Provisions found

- Article 320 of the Civil Code, wording of 17 November 1978: «La mayor edad empieza a los dieciocho años cumplidos. El mayor de edad es capaz para todos los actos de la vida civil, salvo las excepciones establecidas en casos especiales por este Código.» The wording before it gave twenty-one.
- Articles 315 and 322, wording of 8 June 1981: the same two sentences, in two articles. Articles 240 and 246, wording of 3 September 2021: the same again, the second now «puede realizar todos los actos de la vida civil».
- The Constitution, article 12: «Los españoles son mayores de edad a los dieciocho años.» Its second additional provision: that declaration «no perjudica las situaciones amparadas por los derechos forales en el ámbito del Derecho privado». Article 149.1.8.ª leaves the foral civil laws to the Autonomous Communities where they exist.
- Article 9 of the Civil Code, wordings of 1974 to 2021, paragraph 1: a person's nationality gives their personal law, which governs capacity, and a change of personal law does not affect the majority already reached. Paragraph 9: dual nationality provided for in Spanish law follows the treaties, then the last habitual residence, then the last nationality acquired; the Spanish one prevails over another that is not provided for. Paragraph 10: a person with no nationality follows the law of the place of habitual residence.
- Articles 13.2, 14.1 and 16.1 of the Civil Code: foral laws come first where they are in force, and the «vecindad civil» decides who is under them.
- Articles 32 and 200, wording of 1889, in force until 14 November 1983; article 278, wording of 17 November 1978: the insane, deaf-mutes who cannot read or write, prodigals and those under civil interdiction have a restricted personality and a guardian, whatever their age.
- Article 171, wordings of 8 June 1981 and 15 November 1983: parental authority over a child declared incapable is prolonged «al llegar aquéllos a la mayor edad». Articles 200, 201, 276 and 278, wordings of 15 November 1983: a minor may be declared incapable where the cause will outlast the coming of age, and the guardianship then does not end at eighteen. Article 286: a prodigal is under a curator.
- Articles 249, 250, 254 and 269, wordings of 3 September 2021: measures of support for a person of age, which a court may decide in the two years before the coming of age, and which never merely take rights away.
- Articles 317 and 324 as worded in 1889, article 323 as worded in 1981 and article 247 as worded in 2021: an emancipated minor, and one given the benefit of majority, governs their person and goods as if of age, «pero hasta que llegue a la mayor edad» may not borrow, or charge or sell land, without consent.

## Classes found in the text

- A Spaniard under a foral or special civil law; a foreigner; a Spaniard with another nationality that Spanish law provides for; a person with several nationalities, none Spanish; a stateless person; a person who came of age under an earlier personal law. Each has another law's age.
- A Spaniard under the common law who reaches eighteen under another's guard or, from 3 September 2021, with a measure of support.
- An emancipated minor, by marriage, by the parents or by a court, or one given the benefit of majority. Full capacity comes only at eighteen, since the acts the article keeps wait until then, and the topic takes the last stage. The text gives this class no different answer.

## Points the text leaves open

- What the answer is for the ward: they are «mayor de edad» at eighteen by the words of the Code, and have not, from that day, full capacity to act on their own. The question asks for both. The reader leaves the point open and writes no case on it.
- What the foral laws say: the mirror holds none.

## Cases

Seventeen cases were written from the text alone, before the encoding was read: eighteen on each side of 29 December 1978, 8 June 1981 and 3 September 2021, on the first day and in 2026; the day before the first day; that a foreigner, a person under a foral law, one with two or more nationalities, one with none and one whose personal law changed get no determined age in 2026; and the same for a foreigner on the first day and for a person under a foral law the day before the Constitution.

## After reading the encoding

All seventeen cases hold, as they were written. The cell answers eighteen for the standard person in five versions and gives each class of `Standing` a branch of its own. The reader and the cell agree on what each class waits on: a `fact` for the foreigner, the changed law and the habitual residence, a `gap` for the foral laws and the treaties.

The point the reader left open is a `human` blocker in the cell, in the branch `ward`, with its own words for each period. Until 2 September 2021 the cell says that the text gives an answer that no age holds, and from 3 September 2021 that the text does not say whether a person with a measure of support comes of age with full capacity. The reader's notes give the same two sides, and the reader finds the blocker right.

The cell starts a version on 15 November 1983, which the reader had not made a boundary of: the standard answer does not change there, and only the `ward` branch does.

## Mismatches

None.

## Citations

Each of the cell's 43 quotes was searched for in its snapshot at `73bd99dad123`, runs of white space taken as one space. Each is there once. The snapshots of articles 171, 315, 320 and 322 have the status `repealed`, since the articles were repealed on 3 September 2021, and each is cited only in versions before that day.

- The general branch: articles 320, then 315 and 322, then 240 and 246 of the Code, with article 12 of the Constitution from its first day. They support the age and the full capacity.
- `foral`: articles 13.2, 14.1 and 16.1 of the Code, with the second additional provision and article 149.1.8.ª of the Constitution. They support that another law may come first, and not what it says, which is the gap.
- `foreigner`, `changed`, `dual`, `several` and `stateless`: the sentences of article 9.1, 9.9 and 9.10 that send each class to a law. The quotes are the same words in the wordings of 1974 and 2021. The quote for `several` in the wording of 1974 stops before the consequence, which the snapshot prints with a slip, «él apartado siguiente»; the branch also cites article 9.10.
- `ward`: the provisions on guardianship, prolonged parental authority, curatela and support, each in the wording in force on its version's first day.

## Classes

- In each version, a foreigner with one nationality, article 9.1: `foreigner`.
- In each version, a Spaniard with another nationality that Spanish law provides for, article 9.9: `dual`.
- In each version, a person with several nationalities, none Spanish, articles 9.9 and 9.10: `several`.
- In each version, a person with no nationality or an undetermined one, article 9.10: `stateless`.
- In each version, a person who came of age under an earlier personal law, article 9.1, second paragraph: `changed`.
- In each version, a Spaniard under a foral or special civil law: `foral`.
- In each version, a Spaniard under the common law who reaches eighteen in a restricted state, incapacitated or a prodigal, or with a measure of support, by the period: `ward`.
- An emancipated minor and one given the benefit of majority, articles 317, 323, 324 and 247: full capacity comes at eighteen, so the text gives this class no different answer.

No class that the reader found lacks a branch.

## The mutation check

`owl review --mutants`, the default run, found 23 places and made eight changes: the age one year up, and the conditions of `foral`, `foreigner` and `changed` negated. All eight were caught.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado: the mirror's snapshots are cut from the consolidated text.
- The laws that made the wordings, published as `BOE-A-1978-28627`, `BOE-A-1981-11198`, `BOE-A-1983-28123` and `BOE-A-2021-9233`: the mirror holds none, so their transitional provisions were not read.
- The foral and special civil laws and the treaties on dual nationality, which the mirror does not hold.
- What the cell's notes take from the publisher's index of the Code, on the titles that articles 1 to 16 and 239 to 248 are under.
- Independence beyond what this file says: the cell was written with Claude Opus 5.5 and read with Claude Opus 5.6, two models of one family, whose agreement is weaker evidence than that of two families.
