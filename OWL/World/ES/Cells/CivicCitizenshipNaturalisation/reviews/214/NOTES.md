# Spain's residence for naturalisation: review 214

A dual-model reading, assigned by issue #214 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps: the sections down to "Cases" with the provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened, and the sections after it once the cases had been run.

## Read before the cases

- The topic's module, `OWL/Topics/Civic/Citizenship/Naturalisation/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The first names articles 18 to 22 of the Civil Code and article 11.1 of the Constitution, and gives the first day as 29 December 1978. The second has 17 fields, one for each class of applicant that a wording of the Code gives another period, with the words of the text for some. So the reader knew the cell's classes before the search.
- `docs/cells.md` names, from this cell, the six classes of one year in article 22.2, the classes of article 20 as worded in 1975, and the class added on 3 September 2021, and says that conduct and the oath are left in the notes.
- The reader had read articles 17 to 28 of the Civil Code, in every wording, for review 213 of `ES:civic.citizenship.by-birth`.
- The text mirror at the pinned commit `73bd99dad123`, whose folder `ES` holds 51 norms.

Nothing else of the cell was seen, and `main`'s log was not listed.

The searches of the mirror, in `ES` at `73bd99dad123`, every norm:

1. `nacionalidad española`, `sefard`, `refugiad`, `apátrid`, `asilo`, `carta de naturaleza`. The hits that say how nationality is acquired are articles 15 and 17 to 28 of the Civil Code and article 11 of the Constitution. The others use nationality as a condition for something else: the courts' reach, office, benefits, taxes, the vote.
2. `nacionalidad por residencia`, `adquisición de la nacionalidad`, `adquirir la nacionalidad`: articles 15, 19 to 24 and 26 of the Civil Code.
3. The titles in the manifest's norm records with `nacionalidad`, `asilo` or `sefard`: the laws that reworded the Code, the treaties on dual nationality, the asylum laws, the law of 2015 on the Sephardic Jews who come from Spain, and instructions of the directorate of the registers. The mirror holds a snapshot of none of them.

## Provisions found

- Article 19 of the Civil Code, wording of 17 November 1978: nationality may be acquired by residence for the time in article 20, by those of eighteen, or of sixteen and emancipated.
- Article 20, wording of 25 May 1975, in force until 18 August 1982: ten years. Five for one whose services by any activity or work favoured Spanish interests in a notable way. Two for those within article 18 who did not opt in time, for foreigners adopted by Spaniards while minors, and for nationals by origin of Ibero-American countries or the Philippines. In every case the residence is unbroken and comes just before the application.
- Article 18, wording of 5 August 1954, in force until 18 August 1982: those born in Spain of foreign parents, outside article 17.3, and those born abroad to a parent originally Spanish may opt within a year of their majority or emancipation. Article 21, wording of 1975: the foreign spouse may opt for Spanish nationality.
- Article 22, wording of 19 August 1982: ten years. Two for nationals of origin of the Ibero-American countries, Andorra, the Philippines, Equatorial Guinea or Portugal, and for Sephardic applicants. One for those born in Spain, those born abroad to a parent originally Spanish, those who did not opt in time, and «Quien se haya casado con español o española, aunque el matrimonio se hubiere disuelto».
- Article 22, wording of 7 January 1991: ten years; five for those who obtained asylum or refuge; two for the same nationals of origin and Sephardic applicants. One for six classes: born in Spain; did not opt in time; two years under the «tutela, guarda o acogimiento» of a Spanish citizen or institution; a year married to a Spaniard and not separated in law or in fact; the widow or widower not separated at the death; born abroad to a parent originally Spanish.
- Article 22, wording of 9 January 2003: the five years are for those with refugee status, and the last class of one year takes in a grandparent. Wording of 3 September 2021: the class of guardianship takes in the «curatela con facultades de representación plena».
- Article 22.3, from 1991: the spouse who lives with a Spanish diplomat or consul accredited abroad is taken to have legal residence in Spain.
- Article 26, wordings of 1982 and 1991: a Spaniard who lost the nationality recovers it, in the first after a year of legal residence, in the second as a legal resident. That is recovery and not naturalisation.

## Classes found in the text

- Each class with a period of its own, in the list above: notable services, adoption while a minor, and failure to opt, in 1975; nationals of origin, Sephardic applicants, the born in Spain, the born abroad to a Spanish parent, those who let the option lapse, and those who married a Spaniard, from 1982; those with asylum or refuge, wards, spouses, and widows and widowers, from 1991; grandchildren, from 2003; those under the full curatorship, from 2021.
- The spouse of a diplomat abroad: the residence is presumed, and the period is the same year. The text gives this class no different answer.
- Stateless people: no provision names them. The text gives this class no different answer.
- Applicants under eighteen, or represented by another: who applies differs, and the period does not. The text gives this class no different answer.

## Points the text leaves open

- Whether one whose marriage to a Spaniard was declared null «se haya casado» in the wording of 1982. The reader writes no case on it.
- What a spouse needs before 19 August 1982, when article 21 gives an option and article 20 no shorter residence, and what one born in Spain needs who may still opt. The reader writes no case on either.
- How the year of marriage of article 22.2 d) counts beside the year of residence. The period of residence is one year either way.
- What counts as notable services in the wording of 1975 is a judgment, and the reader takes the class as the cell's field gives it.

## Cases

Thirty-four cases were written from the text alone, before the encoding was read: the day before the first day; ten years in each wording, on its first day, and in 2026; and, class by class, the period on one side or both sides of the day a wording gave or took it: services, adoption, Ibero-American and other listed nationals, Sephardic applicants, the born in Spain, children and grandchildren of Spaniards, those who let the option lapse, spouses, widows and widowers, the separated, wards, the full curatorship, refugees and those with asylum. One case is on an applicant in two classes.

## After reading the encoding

All thirty-four cases hold, as they were written. The cell has five versions, from 29 December 1978, 19 August 1982, 7 January 1991, 9 January 2003 and 3 September 2021, the boundaries the reader had found.

On the points the reader left open:

- One whose marriage to a Spaniard was declared null, from 1982 to 1991: the cell's branch `annulled` is undetermined, with the `human` blocker `nullity`. The reader had left the same point open, and finds the blocker right.
- One born in Spain, or born abroad to a parent originally Spanish, until 18 August 1982: the cell gives two years, and reads an adult in either case as one who did not opt in time. Its notes say that one still within the year to opt needs no period. The reader finds the reading in the words of articles 18 and 20, and the exception stated where a person will see it.
- A spouse until 18 August 1982: ten years by residence, with the option of article 21 as another route.
- The year of marriage of article 22.2 d): a further condition, in the notes.

## Mismatches

None.

## Citations

Each of the cell's 46 quotes was searched for in its snapshot at `73bd99dad123`, runs of white space taken as one space. Each is there once.

- The general branch cites the sentence that gives ten years in each wording, with the one on unbroken residence, and article 11.1 of the Constitution for the law that governs nationality.
- Each class cites the sentence or the letter that names it, with the opening words that give the period. For 1978 to 1982 the first two classes cite article 18 beside article 20, which refers to it.
- Each version cites the wording in force on its first day.

## Classes

Every class the reader found has a branch, or no different answer:

- From 29 December 1978 to 18 August 1982: one born in Spain, `born-in-spain`; one born abroad to a parent originally Spanish, `born-abroad`; one adopted by Spaniards while a minor, `adopted`; nationals of origin of Ibero-American countries and the Philippines, `ibero-american`; notable services, `services`.
- From 19 August 1982 to 6 January 1991: `born-in-spain`, `born-abroad`, `did-not-opt`; one who married a Spaniard, `spouse`, also when widowed, separated or divorced; `annulled`; `ibero-american`; Andorra, Equatorial Guinea and Portugal, `listed-country`; `sephardic`.
- From 7 January 1991: `born-in-spain`, `did-not-opt`, `ward`, `spouse`, `widowed`, `born-abroad`, `ibero-american`, `listed-country`, `sephardic`, and `refugee`, which takes in asylum until 8 January 2003. From 9 January 2003 `born-abroad` takes in a grandparent, and from 3 September 2021 `ward` takes in the full curatorship.
- The spouse of a diplomat abroad, a stateless person, and an applicant under eighteen or represented by another: the text gives these classes no different answer.

The exceptions exclude one another with the shorter period first, so an applicant in two classes gets the shorter one, as «Bastará» and «Serán suficientes» allow.

## The mutation check

`owl review --mutants`, the default run, found 95 places and made eight changes, all in the version from 1978: the conditions and the periods of `born-in-spain`, `born-abroad`, `adopted` and `ibero-american`. All eight were caught. The other places were not tried, since the full run is long.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado: the mirror's snapshots are cut from the consolidated text.
- The laws that made the wordings, published as `BOE-A-1982-19493`, `BOE-A-1990-30520`, `BOE-A-2002-19484` and `BOE-A-2021-9233`: the mirror holds none, so their transitional provisions were not read.
- The treaties on nationality and the laws on asylum, which the mirror does not hold.
- Independence beyond what this file says: the cell was written with Claude Opus 5.5 and read with Claude Opus 5.6, two models of one family, whose agreement is weaker evidence than that of two families.
