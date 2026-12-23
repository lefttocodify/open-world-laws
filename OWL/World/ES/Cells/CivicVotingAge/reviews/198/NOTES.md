# Spain's voting age: review 198

A dual-model reading, assigned by issue #198 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps: the sections down to "Cases" with the provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened, and the sections after it once the cases had been run.

## Read before the cases

- The topic's module, `OWL/Topics/Civic/VotingAge/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The first lists the provisions the cell cites: articles 1, 12, 56, 57 and 69 of the Constitution, its eighth transitional and repealing provisions, article 2 and the fourth transitional provision of the Real Decreto-ley 20/1977, and articles 1, 2 and 85 of the Organic Law 5/1985. The second has no field, and says that no text in the mirror gives a younger voter the vote. So the reader knew both before the search.
- The text mirror at the pinned commit `73bd99dad123`, whose folder `ES` holds 51 norms.

An older draft of a reading of this cell exists as pull request 263. The reader knew its number and did not open it. Nothing else of the cell was seen, and `main`'s log was not listed.

The searches of the mirror, in `ES` at `73bd99dad123`, every norm:

1. `derecho de sufragio`, `derecho al voto`, `derecho de voto`, `electores`, `edad electoral`. The hits on who votes for the Cortes are in the Constitution, the Real Decreto-ley 20/1977 and the Organic Law 5/1985. The rest are on local, regional and European elections, on elections in companies and professional bodies, on penalties, and on procedure.
2. In the Real Decreto-ley and the Organic Law, every line with `edad`, `dieciocho`, `18 años` or `años cumplidos`.
3. A voting word within 200 characters of `emancipad`, `casad`, `militar`, `fuerzas armadas`, `dieciséis`, `16 años` or `veintiún`. The hits are articles 74 of the Organic Law, on how those in military service vote, elections of workers' representatives, and passages on other matters.

## Provisions found

- The Constitution, article 12: «Los españoles son mayores de edad a los dieciocho años.» Article 68.1 and 68.5: the Congress is elected by universal and direct suffrage, and «Son electores y elegibles todos los españoles que estén en pleno uso de sus derechos políticos.» Article 69.2: four Senators in each province are elected by universal and direct suffrage; article 69.5: the Autonomous Communities designate others. Articles 13.2 and 23: the right belongs to Spaniards, save in municipal elections.
- The Constitution, articles 1.3, 56.1 and 57.1: a parliamentary monarchy, whose head of state is the King, and a hereditary Crown.
- The Constitution, eighth transitional provision, paragraph 3: if the chambers are dissolved before articles 68 and 69 are developed by law, the earlier rules apply to the elections, except for, among others, what the Constitution says «respecto a la edad para el voto». Its second additional provision keeps situations under the foral laws «en el ámbito del Derecho privado».
- The Real Decreto-ley 20/1977, article 2.1, in force until 20 June 1985: «Serán electores todos los españoles mayores de edad incluidos en el Censo y que se hallen en pleno uso de sus derechos civiles y políticos.» Its fourth transitional provision: the revision of the register goes on under the rules that then govern it.
- The Organic Law 5/1985, article 1.1: it applies to the elections of Deputies and Senators. Article 2.1, from 21 June 1985: «El derecho de sufragio corresponde a los españoles mayores de edad» who are not in the cases of article 3. Article 2.2: registration in the current register is needed.
- The same law, article 85.2 as worded in 1985: those registered as minors may vote «si en la fecha de la votación han cumplido ya dieciocho años». As worded from 15 March 1991: the certified lists hold only «los ciudadanos mayores de edad en la fecha de la votación». Article 35, in its three wordings, registers in advance, as minors, the residents who will reach eighteen in the next year, so the closing day of article 39.1 does not keep them out.
- The same law, repealing and final provisions: the Real Decreto-ley 20/1977 is repealed, and the law is in force the day after its publication.

## Classes found in the text

- Married and emancipated minors: the Civil Code treats them as of age for their person and goods, and no provision gives them the vote. The text gives this class no different answer.
- Those in military service or in the armed forces: article 74 of the Organic Law governs how they vote and names no age. No different answer.
- Spaniards who live abroad: article 68.5 of the Constitution and articles 31 and 36 of the Organic Law give them a register of their own and name no other age. No different answer.
- Spaniards under a foral law: the second additional provision keeps their majority in private law only. No different answer.
- Foreigners, those sentenced to lose the vote and, until 2018, those a court declared incapable of voting have no vote in these elections at any age. They are the topic `civic.voting-exclusions`, and not a class of this one.

## Points the text leaves open

- The day of reckoning from 29 December 1978 to 20 June 1985. Article 2.1 of the Real Decreto-ley names no day, which the topic reads as the day of the vote, but asks that the voter be «incluidos en el Censo», and the mirror does not hold the rules on that register. The reader writes no case on it.

## Cases

Fifteen cases were written from the text alone, before the encoding was read: the day before the first day; eighteen for the Congress and for the Senate on 29 December 1978, 20 and 21 June 1985 and in 2026; no vote for the head of state on the first day and in 2026; and the day of the vote as the day of reckoning on 21 June 1985, 14 and 15 March 1991 and in 2026.
