# Spain's standard rate of consumption tax: review 215

A dual-model reading, assigned by issue #215 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Tax/VatStandardRate/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The first names articles 1 and 90 of the Law 37/1992, and the second says that the general rate turns on no fact of the sale.
- `docs/cells.md`, which speaks of this cell in its section on the day a wording starts. The reader knew from it, before the search, that the wordings of 1995 and 2012 have an effect day apart from the mirror's day, that the cell once left the days between as gaps, and that the summer of 2012 has a branch of its own. It names the two norms. The days of effect below were then read in the mirror, which now holds both.
- The text mirror at the pinned commit `73bd99dad123`.

`main`'s log was not listed for this cell. The cell has no earlier review.

The searches of the mirror, in `ES` at `73bd99dad123`:

1. Every norm: `artículo 90`, `tipo impositivo general`, and in the Law 37/1992 `al tipo del` with a figure. Only article 90.1 sets the general rate, and three laws in the mirror rewrote it.
2. Every norm: `Impuesto sobre el Valor Añadido`, for another law that changes the rate. None does.
3. The Law 37/1992: `tipo impositivo`, `tipos impositivos` and `recargo`, for a class of sale with another rate.
4. The laws of 1994, 2009 and 2012 that wrote the wordings: the clauses that name a day of effect or of entry into force.

## Provisions found

Of the Law 37/1992 (`boe-a-1992-28740`), unless another law is named.

- Article 1: the tax falls on consumption, and charges the supplies of goods and services by businesses and professionals, acquisitions within the Community and imports.
- The second final provision, the third since 1 July 2021: in force on 1 January 1993.
- Article 90.1: the tax is charged at 15 per cent, save as article 91 says. Later wordings give 16, 18 and 21. Article 90.2: the rate is the one in force when the tax falls due.
- The Law 41/1994 (`boe-a-1994-28967`), article 78: 16 per cent, «Con efectos a partir del día 1 de enero de 1995». The mirror dates the law and the wording from 20 January 1995.
- The Law 26/2009 (`boe-a-2009-20765`), article 79: 18 per cent, «Con efectos desde el 1 de julio de 2010».
- The Real Decreto-ley 20/2012 (`boe-a-2012-9364`), article 23: 21 per cent, «Con efectos desde 1 de septiembre de 2012». Its fifteenth final provision puts it in force on the day after its publication, and the mirror dates the wording from 15 July 2012.

## Classes found in the text

- The operations of article 91, at reduced rates, and the exempt ones: left out by the topic.
- Passengers by air and sea, by the eleventh transitional provision, at 15 per cent in 1993 and 1994 and 16 per cent from 1995 to 1997: the general rate of those years, for services that would else have a reduced one.
- Goods that come back after work abroad, and some operations treated as imports, by article 90.3: the rate of the work or the service. It points to a rate of the law and sets none.
- Imports declared under the special arrangement of article 167 bis: the general rate, whatever article 91 says.
- Supplies of goods to a retailer under the special regime of articles 154 to 163: beside the tax, the equivalence surcharge of article 161, 4 per cent in general and 5.2 in the wording of 2012.
- The Canary Islands, Ceuta and Melilla, by article 3: outside the tax, and left out by the topic. The Basque territories and Navarre, by article 2: the tax is charged under their own regimes too, for the cells of those tiers.

## Points the text leaves open

- Whether the equivalence surcharge is part of the answer. The law writes it apart from the rate, and the topic asks for the standard rate and does not name a surcharge. The reader has no case on it.

## Cases

Fourteen cases were written from the text alone, before the encoding was read: the day before the law; each rate on its first and last day; the first day of each wording, where it is not the first day of the rate; and today.

The readings behind them: a day of effect that the law's own words name wins over the day the law came into force, whether it is earlier, as in 1995, or later, as in 2012.

Before the commit that holds them, the cases were type-checked against an empty stand-in cell, with the cell's `Local` module built and nothing else of the cell.

## After the encoding was read

All fourteen blind cases hold and are in `Cases.lean` as they were written. The cell takes each rate from the day that the amending law names, as the reader did, and cites the clause with the wording. Its notes say what text was published on the days between.

The cell and its notes say nothing of the equivalence surcharge. See "Points for a maintainer to judge".

## Mismatches

None.

## Provisions that only one side found

None of the author's: every snapshot the cell cites is in the reader's list. Fourteen of the reader's; `review.toml` says why none changes the answer.

## Citations

Each of the cell's nine quotes was searched for in its snapshot at the pinned commit, with runs of white space taken as one space. Each is there, and no snapshot is a marker. Each quote supports what rests on it: article 1, that this is the general tax on consumption; article 90.1 in four wordings, the rates; and article 78 of the Law 41/1994, article 79 of the Law 26/2009 and article 23 of the Real Decreto-ley 20/2012, the day each rate starts.

## Classes

The cell has no exception, and its notes have no section on classes. The topic's module names no class. The reader finds none to which the text gives another standard rate:

- Reduced rates and exemptions: left out by the topic.
- Passengers by air and sea from 1993 to 1997, and the imports of article 167 bis: the general rate, so no different answer.
- The goods and operations of article 90.3: the rate that the law gives the work or the service, so no different answer.
- Supplies to a retailer under the special regime: the rate of article 90, with the equivalence surcharge beside it. The reader reads this as no different answer, and puts the point to a maintainer.
- The Canary Islands, Ceuta and Melilla: left out by the topic, and named in the cell's notes. The Basque territories and Navarre: for their own tiers.

## Points for a maintainer to judge

- The equivalence surcharge. A business that supplies goods to a retailer under the special regime of articles 154 to 163 charges the tax and, beside it, a surcharge on the same base: 4 per cent in general, and 5.2 in the wording that the mirror dates 15 July 2012. The reader finds that this does not change the standard rate. Article 161 sets the «tipos del recargo de equivalencia» apart from the «tipo impositivo general» of article 90, and article 154.1 says that the surcharge is how the tax due from the retailer is collected, through the supplier. A maintainer who counts it in the rate would have the cell give this class a branch.

## Points the cell's notes could say

- That the surcharge was read, and why it is not part of the rate.
- A "Classes" section, which `docs/cells.md` now asks for.

## The mutation check

`owl review --mutants`, the default run, found eight places to change and made all eight changes. All eight were caught.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The law behind the wording of 1 January 1996, BOE-A-1995-27964, which the mirror does not hold. That wording keeps the words on the rate.
- Whether the Congress validated the Real Decreto-ley 20/2012. The mirror holds the decree-law as in force, and not the act of the Congress.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Opus 5.6: two models of one family, and where they agree, the agreement of two models of one family is weaker evidence than that of two families.
