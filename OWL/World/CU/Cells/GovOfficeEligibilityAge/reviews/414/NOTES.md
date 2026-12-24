# Cuba's eligibility age for office: review 414

A cross-read, for issue 414, by Claude Sonnet 5.6. The cell was written with Claude Opus 5.6: the
two are models of one family, so where they agree, the agreement of two models of one family is
weaker evidence than that of two families. The blind provisions and cases were written before the
review job assigned the issue.

## Read before the cases

The topic's module, `OWL/Topics/Gov/Office/EligibilityAge/V1.lean`; the cell's `cell.toml` and
`Local.lean`; `OWL/World/CU/SOURCES.md`; and the texts below, from the text mirror at
3885d116a8c01992bc873217d3c8d33c68847449. The cell's `Encoding.lean`, `Cases.lean` and `NOTES.md`,
its pull request and `main`'s log were not opened. Earlier in the same session the reader
cross-read `CU:civic.voting-age` (issue 412), whose cell's notes name this cell's reading of
«mayores de dieciocho años» as a person who has reached eighteen.

`cell.toml` and `Local.lean` told the reader this of the cell before the cases were written: it
covers from 10 April 2019; it rests on the Constitution with the reform of article 127 of 2025, the
Ley 127/2019 and the Ley 136/2020; and it asks two local facts, whether the person is past sixty and
how they come to the office: a first period, a second, or in the interim as President of the
National Assembly. The searches below were run over the whole of Cuba's folder all the same.

## Provisions found

The Constitution, `goc-2019-406-ex5`, from 10 April 2019 save where said:

- Article 125: the President of the Republic is the head of state.
- Article 126: the National Assembly elects the President from among its deputies.
- Article 127, as worded from 10 April 2019: to be President, a person must have reached
  thirty-five, and, to be elected for a first period, be at most sixty. As worded from
  18 July 2025: thirty-five, and the paragraph on sixty is gone.
- Article 131: the Vice President stands in temporarily; when both are definitively absent, the
  President of the National Assembly takes the office of President in the interim.
- Article 207: deputies must be over eighteen («mayores de dieciocho años»).
- Article 208: members of the armed institutions are elected as other citizens are.
- Articles 102 to 104: the National Assembly is the only body with legislative power and is made up
  of deputies; no upper chamber exists.

The Ley de Reforma Constitucional, `goc-2025-418-ex56`: article 1 takes the second paragraph out of
article 127; the first final provision puts it in force from its approval, 18 July 2025.

The Ley 127/2019, `goc-2019-735-o60`, from 13 July 2019:

- Article 11 c): a deputy must have reached eighteen; f): the President and Vice President must be
  deputies, Cuban by birth and thirty-five; g): the President must be at most sixty for the first
  election. The reform does not reword article 11.
- Article 221.2: candidates for President must meet the requirements the Constitution sets.

The Ley 136/2020, `goc-2020-933-o89`, from 24 December 2020:

- Article 7: thirty-five to be President, and at most sixty to be elected for a first period. The
  reform does not reword it.
- Article 14.2: the President of the National Assembly takes the office in the interim when both
  the President and the Vice President are definitively absent.

## Points the texts leave open

- A person past sixty and a first period. The limit is a maximum; the topic asks for a minimum, and
  its answer has no form for a maximum. No case pins the answer for that person. From 18 July 2025
  whether the limit that article 11 g) of the Ley 127 and article 7 of the Ley 136 still write binds
  is a further point; it concerns the maximum only.
- The President of the National Assembly who takes the office in the interim. Article 127 sets
  thirty-five «para ser Presidente de la República», and no text read says whether it binds the
  interim holder, who is a deputy of eighteen or more. No case pins the age.

## Searches

In Cuba's folder of the mirror at 3885d116a8c01992bc873217d3c8d33c68847449, every norm:

1. `edad` in the laws on elections, the Assembly, recall, the President and the Council of
   Ministers, and in the reform law: the ages above, ages to vote or be a delegate, and ages in
   other offices or matters.
2. Files that name the President of the Republic, deputies or the head of state and also give an
   age: the provisions above, and ages of other offices.
3. The Constitution's articles 125 to 132, 207 and 208 and its special and first six transitional
   provisions, the Ley 127's articles 9 to 11 and 220 to 223, and the Ley 136's articles on
   absence and replacement, read whole. No transitional provision read changes an age.

## Cases

Fourteen, written from the text alone before the encoding was read: thirty-five for the President on
five days, eighteen for a deputy on three days, no upper chamber on two, a second period on two
days, a deputy past sixty, and 9 April 2019 as outside what the cell covers.

After reading the encoding: all fourteen hold. The default mutation run made eight changes, of the
28 places that could change, and the cell's and this review's cases caught all eight. The other
places were not changed.

## Classes

The topic's module names no class.

- In each version, a citizen elected deputy: eighteen.
- In each version, a citizen who is to be President, for a second period: thirty-five, past sixty
  or not.
- Until 17 July 2025, a person past sixty and a first period: cannot be elected, by article 127; a
  maximum, which the topic's answer has no form for.
- In each version, the President of the National Assembly who takes the office in the interim:
  article 131 of the Constitution; the age is open, as above.
- Members of the armed forces: the same ages, by article 208.

After reading the encoding: every class above has its branch. `president-and-deputies`, the general
branch of each of the four versions, answers a deputy, a first period at sixty or less, a second
period and the armed forces; `past-sixty-first-period` in each version answers a person past sixty
who would have a first period, with a `human` blocker; and `interim-president` in each version
answers the interim holder, with a `human` blocker. No class lacks a branch.

On the person past sixty before 18 July 2025, there is a reading the cell's notes do not give: the
topic asks for a minimum age, which stays thirty-five, and the limit of sixty is a maximum that the
question does not reach. The cell instead says that the answer has no form for the bar, as
`docs/cells.md` allows for an answer the text gives and a cell cannot write. The reader left the
point out of its cases and finds no fault in the cell's choice.

## Mismatches

None.

## Citations

The cell's nineteen citations, of thirteen snapshots, each quote words that are in the snapshot,
compared with runs of white space taken as one. Each supports what rests on it: article 125 and
article 127, in both wordings, the President's thirty-five; the second paragraph of article 127,
article 11 g) of the Ley 127 and article 7 of the Ley 136 the limit of sixty; article 207 and
article 11 c) the deputy's eighteen; articles 103 and 104 the one chamber, a reading of the two
together; articles 131 and 106, article 11 d) and article 14.2 of the Ley 136 the two readings of
the interim holder's age; and article 7 of the Constitution and article 1 of the reform the two
readings of the limit after 18 July 2025.

## Not checked

The quotes against the Gazette's printed pages. The law before 10 April 2019, which the mirror does
not hold. Every wording read is held from the gazette's first publication, with any correction of
errors; the publisher's record lists no later change naming the provision, which does not show a
change by a norm that does not name it.
