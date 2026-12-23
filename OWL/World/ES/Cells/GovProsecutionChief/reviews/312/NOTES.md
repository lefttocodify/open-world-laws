# Spain's chief prosecutor: review 312

A dual-model reading, assigned by issue #312 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Prosecution/Chief/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names the articles the cell cites, and `Local.lean` names two holders it answers apart: one of less than two years, and the one of 11 October 2007. So the reader knew which articles and which classes the cell has before the search.
- `docs/cells.md`, `docs/core.md` and the skills, for the rules, and Core's modules.
- The text mirror at the pinned commit `73bd99dad123`.

Seen of this cell before the cases:

- `docs/cells.md` says that the cell writes «oído el Consejo General del Poder Judicial» as a consultation of the `judicialCouncil`, and that the holder's term ends with the Government's, as `endsWith`. The cases on those two points are therefore not independent of the cell.
- `docs/cells.md` also shows that the cell has a gap for the Statute of 1926 until the Organic Statute of 1982. The text says the same, in the second final provision of the Organic Statute.
- The notes of Spain's apex court and judge selection cells, read for reviews 192 and 311, say that Core's `chiefProsecutor` is the head of the prosecution service, and discuss article 570 bis of the Judiciary Act, whose list has the hearing on this appointment.
- That the cell has an earlier review, 129, was seen from its folder's name, and it was not opened. `main`'s log was not listed for this cell.

The searches of the mirror, in `ES` at `73bd99dad123`:

1. Every norm: `Fiscal General`. Every hit was read: the Constitution, the Organic Statute 50/1981, the Organic Laws 1/1980 and 6/1985, the laws of the Constitutional Court, of the Court of Auditors, of the Ombudsman and on elections, and laws that only name the office.
2. Every norm: the Government, the Prosecution and the Fiscal General in one sentence, and `instrucci` near them, for who may instruct.
3. Every norm: `cese del Gobierno`, `Gobierno cesante`, `Gobierno en funciones`, `Gobierno cesa`. Hits in article 101 of the Constitution and in the Law 50/1997 of the Government.
4. Every norm: `Estatuto del Ministerio Fiscal` and `1926`, for the statute before 1982. The mirror does not hold it.
5. Read in every wording the mirror holds: articles 1 to 3, 7 to 13, 22, 24 to 31, 37, 44 to 47, 53 to 55, 57 and 59 of the Organic Statute, with its transitional and final provisions.

## Provisions found

- The Constitution, article 124, from 29 December 1978. The King appoints, «a propuesta del Gobierno, oído el Consejo General del Poder Judicial». The law regulates the statute of the service.
- The Organic Statute, second final provision, from 2 February 1982: it repeals the Statute of 21 June 1926, which the mirror does not hold.
- Article 29.1 from 2 February 1982: «nombrado y cesado por el Rey, a propuesta del Gobierno, oído previamente el Consejo General del Poder Judicial». No cause is asked, and article 31 sets no term.
- Article 29 from 11 October 2007: «y cesado» is gone. By 29.2 the Government tells the Congress of its proposal, «a fin de que pueda disponer la comparecencia de la persona elegida». From 6 August 2024, 29.1 bars whoever has held certain political posts in the five years before.
- Article 31 from 11 October 2007: a mandate of four years, which ends early only for five causes: the holder's own request, an incompatibility, incapacity, a grave or repeated breach of duty, and the end of the Government that proposed the holder. The Council of Ministers finds the first four. The mandate «no podrá ser renovado», but for a holder of less than two years.
- The ninth transitional provision, from 11 October 2007: the holder of that day goes on until one of the five causes occurs, and earlier holders may be proposed again.
- Articles 8, 11 and 55, from 2 February 1982: the Government, and the governments of the autonomous communities, may ask («interesar») for action; the Fiscal General hears the board of senior prosecutors and decides whether it is viable or proper, giving reasons. No member of the service takes orders or indications but from a superior in it, and for the Fiscal General «se estará a lo dispuesto en el artículo octavo y siguientes».
- Article 28 from 2 February 1982 to 10 October 2007: where a party asks that the Fiscal General keep out of a case, for a cause of abstention, the Minister of Justice decides. From 11 October 2007 the board of senior prosecutors does.
- The council's hearing in its own law: articles 3 and 31 of the Organic Law 1/1980; articles 108.4 and 127 of the Organic Law 6/1985, then articles 560.1 and 599.1, and 570 bis.1 for a council past its term.

## Classes found in the text

- A holder who has held the office for less than two years: the mandate may be renewed.
- The holder of 11 October 2007: no term of four years.
- A person who held the office before 11 October 2007: may be proposed again. This is the second paragraph of the ninth transitional provision, and `Local` has no fact for it.
- A person who held a political post in the five years before, from 6 August 2024: may not be proposed. This is who is eligible, which the topic does not ask.
- A member of the prosecution career: the same appointment, with a special leave from the career. No different answer.
- A council past its term, from 31 March 2021: it is still heard. No different answer.

## Points the text leaves open

- Whether the Congress hearing of article 29.2 is a step. The text lets the Congress call the person, and does not require it to. The cases accept both.
- Whether the bar on renewal is one mandate in a row or one in a lifetime. The cases pin only that there is a limit.
- Whether the King's act is written after the Council of Ministers finds a cause, since article 29 names the King for the appointment alone from 2007. The cases accept both.
- Whether the Government's proposal to dismiss, until 2007, is a step of its own. The cases accept both.
- Whether the silence on a term until 2007 is a tenure without a term or no rule. The cases pin only that there is no term of four years.
- Whether the Minister's decision of article 28 on an abstention is an instruction in a case. The reader reads it as the decision of a dispute on impartiality, which says nothing on how to act in the case.

## Cases

Thirty-one cases were written from the text alone, before the encoding was read: the day before the cell; the first day and the last day of the Statute of 1926; the appointment, the term, the removal and the two kinds of instruction in 1982, on each side of 11 October 2007, and in 2026; the two holders apart; a council past its term; and the bar of 2024.

Before the commit that holds them, the cases were type-checked against an empty stand-in cell, with the cell's `Local` module built and nothing else of the cell.
