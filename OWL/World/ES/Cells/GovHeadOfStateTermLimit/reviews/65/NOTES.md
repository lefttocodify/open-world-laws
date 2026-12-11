# Spain's head-of-state term limit: review 65

A dual-model reading, assigned by issue #65 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell. This file was written in two steps. The sections down to "Cases" were written and committed with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/HeadOfState/TermLimit/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 56 and 57 of the Constitution, and the comment in `Local.lean` says that the Constitution makes the King the head of state and the Crown hereditary, so the reader knew both before the search.
- Spain's `SOURCES.md` and `jurisdiction.toml`.
- The text mirror at the pinned commit `f0969ee5be89`. Its folder `ES` holds one instrument, the Constitution (`boe-a-1978-31229`), in 188 snapshots.

Seen before the cases:

- The same reader read Spain's cell on the selection of the head of state, by the same author, for review 64, earlier in the same session: its `Encoding.lean`, `Cases.lean` and `NOTES.md`. That cell cites articles 56, 57 and 66 and writes the answer for its exception as one outcome for the whole answer. This cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were not opened.
- The subject line of the commit that added this cell, «encode the hereditary Crown», which the session printed with the state of the branch when it started. The cell's pull request, its description and the body of its commit message were not opened.

The search of the mirror, in `ES` at `f0969ee5be89`, every snapshot: `mandato`, `vitalici`, `reelec`, `reeleg`, `duraci`, `período`, `abdica`, `renuncia`, `inhabilit`, `años`, `por vida`, `cesa`, `heredit`, `minoría de edad`, `Regencia`. Articles 1 and 56 to 65 and the final provision had been read in full for review 64, with the search that review's notes give.

What the search found on a term:

- No snapshot gives the King a term, a number of years or a period, and none speaks of his serving again. `vitalici`, `reelec`, `reeleg` and `por vida` are in no snapshot.
- The Constitution writes a term where it sets one for another office: four years for the Congress and the Senate (articles 68.4 and 69.6), nine years for a member of the Constitutional Court (article 159.3) and three years for its President (article 160). The one `mandato` in Title II is article 59.5's, on the Regency.

## Provisions found

All are of the Constitution, in the wording in force from 29 December 1978, in Castilian. The mirror holds no other wording of any of them.

- Article 1.3: «La forma política del Estado español es la Monarquía parlamentaria.»
- Article 56.1: «El Rey es el Jefe del Estado». The office the topic asks about is the King's.
- Article 57.1: «La Corona de España es hereditaria en los sucesores de S. M. Don Juan Carlos I de Borbón». The head of state is a hereditary monarch, and for one the topic makes the whole answer `notApplicable`, citing the text that sets up the office.
- Article 57.5: abdications and renunciations «se resolverán por una ley orgánica». The article sets no term; it names a way a reign may end before death, and leaves it to an organic law that the mirror does not hold.
- Article 59.1 and 59.2: a King who is a minor, or whom the Cortes Generales recognise as unable to exercise his authority, stays King, and a Regency acts, under paragraph 5 «siempre en nombre del Rey». Neither age nor inability ends the reign, so neither is a term.
- The final provision: «Esta Constitución entrará en vigor el mismo día de la publicación de su texto oficial en el boletín oficial del Estado.» The mirror dates every first wording 29 December 1978, which is the cell's first day in `cell.toml`.

Read and not listed: article 60.1, which speaks of «el Rey difunto» in passing, and articles 58 and 61 to 65, which say nothing on how long the King reigns.

## Cases

Eight cases were written from the text alone, before the encoding was read:

- the whole answer is not applicable on the first day and in December 2026;
- the cell gives no term and no limit;
- nothing stands in the way of the answer: no blocker, no gap and no point left to a person;
- the answer is not "no rule";
- the day before the first day is outside what the cell covers, and the first day is not;
- the days of the Constitution's four later wordings in the mirror leave the answer as it was;
- the cell's rule turns on no fact of its own.

No case was written on the Regency or on abdication: the cell's `Local.lean` has no fact for them, and neither is a term.
