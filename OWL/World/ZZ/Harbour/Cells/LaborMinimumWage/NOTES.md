# Harbour City's minimum wage: reading notes

Harbour City and its law are invented.

## What the text says

- Minimum Wage Bylaw 2026, in force from 1 July 2026. Section 1: the bylaw gives the city a minimum wage of its own for the first time. Section 2: the minimum wage in the city is 15.00 per hour. Section 3: section 2 does not apply to a fisher paid a share of the catch, who is paid according to the custom of the harbour. Section 4: the minimum wage of an apprentice in the city is the national minimum wage.
- Zedland's Wage Act 2025, section 6, lets a city set a minimum wage higher than the national rate. That is Zedland's interaction record, not part of this cell.

## Classes

- Until 30 June 2026 no provision read gives a class a different answer: the city had no bylaw on wages.
- From 1 July 2026, Minimum Wage Bylaw 2026, section 3, "A share fisher is paid according to the custom of the harbour.": custom, an `outside` blocker: `share-fisher`.
- From 1 July 2026, Minimum Wage Bylaw 2026, section 4, "The minimum wage of an apprentice in the city is the national minimum wage.": the answer of Zedland's cell: `apprentice`. An apprentice who is a share fisher too is in both classes, and the bylaw does not say which section prevails, so the answer is Core's `conflict` gap, which a case pins.
- The classes the topic names:
  - an apprentice: `apprentice` from 1 July 2026; before it no provision read gives a class a different answer;
  - a worker in a sector: the bylaw sets no rate for a sector, and a fisher paid a share of the catch is `share-fisher` from 1 July 2026; before it no provision read gives a class a different answer;
  - a young worker: sections 1 to 4 were read, and the text gives this class no different answer.

## Choices

- From 1 January to 30 June 2026 the city had no minimum wage of its own. No text of that time says so, so the branch cites none: it rests on the search of the council's bylaws, named once as `searches`. Its `noRule` answer lists the same search and keeps section 1 as evidence, the later statement that the bylaw's rate is the first.
- A share fisher's pay rests on the custom of the harbour, which is not written law: an `outside` blocker of kind custom. It is a finished answer.
- An apprentice gets the national minimum wage. The cell does not import Zedland's cell: it names the answer it needs, `cell:ZZ:labor.minimum-wage`, and receives it as a fact in `Local`. Without it, the apprentice's answer is a fact blocker naming that cell.
- Section 3 and section 4 can both apply to an apprentice who is a share fisher, and the bylaw does not say which prevails. The rule records no precedence, so the answer is the conflict gap.

## Searches

1. The bylaws of every year at `council.harbour.zz.example`, for "wage", "pay" and "minimum". The Minimum Wage Bylaw 2026 is the only one.
2. Text mirror, ZZ--harbour at 73bd99d, every text, for the classes: wage, fisher, apprentice. It found: Minimum Wage Bylaw 2026, sections 1 to 4. Sections 3 and 4 of the Minimum Wage Bylaw give the classes `share-fisher` and `apprentice`.

## Left to a person

Nothing in the city's own text. The conflict between sections 3 and 4 is a gap until the council or a court settles it.
