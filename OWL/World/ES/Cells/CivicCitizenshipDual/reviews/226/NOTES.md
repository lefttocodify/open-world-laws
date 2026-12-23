# Spain's dual citizenship: review 226

A dual-model reading, assigned by issue #226 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps: the sections down to "Cases" with the provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened, and the sections after it once the cases had been run.

## Read before the cases

- The topic's module, `OWL/Topics/Civic/Citizenship/Dual/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The first names articles 19 to 24 of the Civil Code, and article 11 and the repealing provision of the Constitution, and gives the first day as 29 December 1978. The second has 15 fields, one for each class of country, citizen, applicant or person with two nationalities from birth. So the reader knew the classes the cell has a fact for before the search.
- `docs/cells.md`, read for earlier reviews.
- The reader had read articles 17 to 28 of the Civil Code, in every wording, for reviews 213 and 214 of the cells on citizenship by birth and by naturalisation, and the encoding and notes of those two cells.
- The text mirror at the pinned commit `73bd99dad123`, whose folder `ES` holds 51 norms.

Nothing else of the cell was seen, and `main`'s log was not listed.

The searches of the mirror, in `ES` at `73bd99dad123`, every norm:

1. `doble nacionalidad`, `otra nacionalidad`, `nacionalidad extranjera`, and `perder`, `pérdida`, `conservar` or `privado` near `nacionalidad`. The hits that answer the question are articles 22 to 26 of the Civil Code and article 11 of the Constitution. Article 9.9 of the Code says which nationality counts in private international law. The others are on the courts' reach, taxes, benefits and company or party matters.
2. `nacionalidad` alone, in every other norm: no provision on holding two.
3. The titles in the manifest's norm records: the treaties on dual nationality and the laws that reworded the Code. The mirror holds a snapshot of none of them.

## Provisions found

- The Constitution, article 11.1: the nationality is acquired, kept and lost as the law says. Article 11.2: no Spaniard of origin may be deprived of it. Article 11.3: the State may make treaties of dual nationality with the Ibero-American countries or those with a particular link with Spain, and «En estos mismos países, aun cuando no reconozcan a sus ciudadanos un derecho recíproco, podrán naturalizarse los españoles sin perder su nacionalidad de origen.» The repealing provision, paragraph 3, repeals what is contrary to it.
- Article 22 of the Civil Code, wording of 25 May 1975, in force until 18 August 1982: those who acquire another nationality of their own will lose the Spanish one. For that they must be twenty-one, or eighteen and emancipated; have lived outside Spain for the three years just before; and, if men, not be subject to active military service without a dispensation. No loss in war, nor by the nationality of an Ibero-American country or the Philippines where a treaty says so. With such a treaty, one of those nationals who becomes Spanish does not lose the one of origin.
- Article 19, wording of 17 November 1978: those who acquire by letter or by residence renounce their earlier nationality first. The nationality extends to the children under parental authority. Article 20, wording of 1975: the residence.
- Article 26, wording of 5 August 1954, in force until 18 August 1982: those born and living abroad who are Spanish as children of a Spanish parent also born abroad do not lose the nationality, although the law of the country where they live gives them its own, «si declaran expresamente su voluntad de conservarla».
- Article 23, wording of 19 August 1982: the emancipated who have lived outside Spain for three years and acquire another nationality of their own will lose the Spanish one, and do not «cuando justifiquen» before the register that it was by reason of emigration. Those with a foreign nationality since they were minors lose the Spanish one only by an express renunciation. No loss in war. The nationality of the Ibero-American countries, Andorra, the Philippines, Equatorial Guinea or Portugal, or of a country with a treaty of dual nationality, takes away that of origin only by an express declaration. Article 20, same wording: acquisition by option needs a declaration of renunciation, and articles 21 and 22 take the same requirements for the letter and for residence.
- Article 24, wording of 7 January 1991: the emancipated who live abroad lose the nationality three years after they acquire another of their own will, or three years after emancipation if they use only the foreign one they held before it. The nationality of a listed country is not enough for the loss of that of origin. No loss in war.
- Article 23, same wording: one over fourteen and able to declare renounces the earlier nationality, save the nationals of the listed countries. Wording of 1 October 2015: save also «los sefardíes originarios de España».
- Article 24, wording of 9 January 2003: the same loss, and «los interesados podrán evitar la pérdida» by a declaration within the three years. Article 24.3: those born and living abroad who are Spanish as children of a Spanish parent also born abroad, when the law of the country where they live gives them its nationality, «perderán, en todo caso, la nacionalidad española si no declaran su voluntad de conservarla» within three years of majority or emancipation.

## Classes found in the text

- On `acquiring`: nationals of listed countries and of countries with a treaty; war; the unemancipated; the emancipated under eighteen, until 1982; residents of Spain; those abroad for less than three years, until 1991; those subject to military service, until 1982; emigrants, from 1982 to 1991; Spaniards not of origin, to whom the protection for listed countries does not reach from 1982.
- On `naturalising`: nationals of an Ibero-American country or the Philippines with a treaty, until 1982; nationals of listed countries, from 1991; those under fourteen or unable to declare, from 1991; the Sephardic, from 2015; children to whom a parent's nationality extends, until 1982.
- On `fromBirth`: those who use only the foreign nationality, from 1991; and those born and living abroad to a Spanish parent also born abroad, until 1982 and from 2003. `Local.lean` has no field for the second class. The text makes them declare that they keep the Spanish nationality, and the reader looks for it in the encoding.
- The spouse who acquires the other's nationality, article 21 as worded in 1975: loses it only by a voluntary acquisition. The text gives this class no different answer.
- Children under parental authority whose parent loses the nationality, article 23 as worded in 1975, those in a foreign army or office, and those sentenced to the loss: loss for other reasons, which the topic leaves out.

## Points the text leaves open

- Whether article 11.3 of the Constitution keeps by itself the nationality of one who naturalises in a country with a particular link that the Code does not name, and which countries those are. The reader writes no case on it.
- Whether the nationality «de origen» of article 11.3 is that of a Spaniard not of origin too. No case on a Spaniard not of origin in a listed country.
- What a treaty of dual nationality says to a national of a country outside the Code's list who becomes Spanish, and, from 1991, to a Spaniard who acquires that country's: the mirror holds no treaty. No case.
- Whether, from 2003, one who uses only the foreign nationality, or one born abroad to a parent born abroad, «may keep both» in the topic's sense when a declaration keeps the Spanish one. No case.
- Whether a child to whom the nationality extends renounces, until 1982. No case.

## Cases

Fifty-one cases were written from the text alone, before the encoding was read: the day before the first day; the three outcomes for the standard person in each wording and in 2026; and, class by class, what each wording gives or takes: treaty and listed countries, war, minors, the emancipated, residents of Spain, those lately abroad, conscripts, emigrants, applicants under fourteen, the Sephardic on both sides of 1 October 2015, and those who use only the foreign nationality.

## After reading the encoding

Of the fifty-one cases, forty-two hold as they were written, and nine were wrong and are withdrawn. The cell has five versions, from 29 December 1978, 19 August 1982, 7 January 1991, 9 January 2003 and 1 October 2015, the boundaries the reader had found.

Each field of the cell's `Local` is true when the question puts its person in the class, and false when the question does not say so. The reader had taken a false field as a fact given: `recent` false as three years abroad, and `treaty` false as no agreement. The cell's convention is stated at the head of `Local.lean`, and it leaves the general answer until 1991 with the facts it waits for.

On the points the reader left open:

- Article 11.3 of the Constitution and a country the Code does not list: the `human` blocker `linkPoint` in every version, on «En estos mismos países». Before 19 August 1982 the same doubt stands for the listed countries, `constitution`. The reader finds both right.
- A Spaniard not of origin with a listed country: the branch `not-of-origin`, which reads «su nacionalidad de origen» as that of a Spaniard of origin.
- The treaties: the `gap` blocker `treatyText`, wherever the Code alone would cause the loss or ask the renunciation.
- A child to whom the nationality extends, until 1982: the `human` blocker `extension`.
- The two classes that keep both by a declaration, from 2003: the cell answers `true`, and its notes say that to declare the will to keep the Spanish nationality is not to choose one of the two. The topic's words are «without having to choose one», and the reader finds the reading open to a person's judgment but stated where they will see it.

One point for the cell's notes, where no answer changes: article 26 as worded on 5 August 1954, in force until 18 August 1982, sets out the class of those born and living abroad to a Spanish parent also born abroad, who do not lose the nationality «si declaran expresamente su voluntad de conservarla». The notes list that class from 2003, under article 24.3, and not in the first version. By the same reading the answer there is `true` too.

The notes say also that no class stands for one who meets every condition of the loss until 1991. A question can therefore not reach `loses` before 7 January 1991: the general branch names the facts it lacks.

## Mismatches

Nine, all withdrawn, and recorded in `review.toml`:

- Five took the three years abroad as given: `loses_on_the_first_day`, `emigrant_loses_in_1978`, `loses_from_1982`, `conscript_loses_from_1982` and `emancipated_minor_loses_from_1982`.
- Three took an agreement with an Ibero-American State, or its absence, as known: `treaty_keeps_in_1978`, `treaty_national_keeps_the_other_in_1978` and `iberoamerican_without_a_treaty_renounces_in_1978`. The mirror holds no agreement.
- One pinned a reading of article 11.3 that the text does not settle: `iberoamerican_keeps_without_a_treaty_in_1978`.

Since the blind cases do not all hold, the blind commit would not build, and the review is one commit.

## Citations

Each of the cell's 41 quotes was searched for in its snapshot at `73bd99dad123`, runs of white space taken as one space. Each is there once.

- Each version cites the wording in force on its first day, and the version from 2015 cites article 24 as worded in 2003, which had not changed.
- Each class cites the words that name it, and each `keeps` the sentence that stops the loss.

## Classes

Every class the reader found has a branch, or no different answer:

- `at-war`, `not-emancipated`, `under-three-years-abroad`, `listed-country`, `treaty-country`, `not-of-origin` and `particular-link`, in each version whose wording has them; from 1991, `living-in-spain` in place of the three years.
- Until 18 August 1982, `under-eighteen`, `military-service` and `extended-to-children`; from 19 August 1982 to 6 January 1991, `emigrant`; from 7 January 1991, `under-fourteen`; from 7 January 1991 to 8 January 2003, `exclusive-use`; from 1 October 2015, `sephardic`.
- Those who use only the foreign nationality, and those born abroad to a parent born abroad, from 2003: no different answer in the cell, as said above.
- The spouse who acquires the other's nationality: no different answer.

One question may put several persons in classes, and each part of the answer follows its own person's class.

## The mutation check

`owl review --mutants`, the default run, found 48 places and made eight changes, all in the conditions of the exceptions of the version from 1978. All eight were caught. The other places were not tried, since the full run is long.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado: the mirror's snapshots are cut from the consolidated text.
- The laws that made the wordings, and their transitional provisions: the mirror holds none.
- The treaties and agreements on dual nationality, and the laws on the Sephardic and on the volunteers of the International Brigades, which the mirror does not hold.
- Independence beyond what this file says: the cell was written with Claude Opus 5.5 and read with Claude Opus 5.6, two models of one family, whose agreement is weaker evidence than that of two families.
