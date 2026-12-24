# Cuba's age of majority: review 570

A cross-read of the amended cell for issue 570, at the commit in `review.toml`.

## Read before the cases

I had read an earlier revision of this cell, its encoding, cases and notes, in a first reading for
issue 407, so these cases are not blind to it. Before them I also read the topic's module, the
cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, and Cuba's norms in the mirror at the
pin, `2c62d6075ddd`. `Local.lean` states much of the answer in its comments: the classes, whose law
governs each, and that article 30 gives no different answer from 27 September 2022. I did not open
the amended `Encoding.lean`, `Cases.lean` or `NOTES.md`, the earlier review folder, `main`'s log, the
cell's pull request or any issue of it but 570, before the cases were committed.

## Provisions found

The list is in `review.toml`. In short:

- Civil Code, article 29, from 12 April 1988: full capacity at 18, or by a minor's marriage. From
  27 September 2022: at 18, with equal capacity for persons with a disability.
- Articles 30 and 31: until 2022, restricted capacity and no capacity for one declared incapable;
  from 2022, supports, which a court provides where none was designated.
- Article 12: capacity follows the law of the State of citizenship, and Cuban law for a person with
  no citizenship who lives in Cuba. Article 7: no retroactivity.
- Code of Families, articles 204 and 205: no marriage under 18; its first and third transitional and
  first and twenty-third final provisions.
- Code of Procedure, articles 565 and 569 and the first final provision, on supports.
- Constitution, article 36, and Ley No. 172, articles 14 and 15, on a citizen with a second
  citizenship. Ley No. 178, article 3: childhood and adolescence end at 18.

## Cases

18 cases from the text alone: the day before the Civil Code, a Cuban citizen on six dates, a
resident with no citizenship, the classes whose law or age no text gives (a foreigner, two foreign
citizenships, no citizenship abroad, a dual national, marriage as a minor) and a person with a
disability after 2022.

Points left unpinned, because the words allow two readings: the age of a person declared incapable,
of one whose capacity article 30 restricted until 2022, and of one whom a court provided with
supports.

## After reading the encoding

All 18 cases hold, so there is no mismatch. A case of an open class asks only that the cell give no
determined answer. The cell's answers fit the words read, and no class that answers differently is
without a branch.

- Unpinned points. The cell leaves all three open: a person declared incapable, one whose capacity
  article 30 restricted until 2022, and one whom a court provides with supports. No age holds those
  answers.
- Quotes. All 29 `Cite` definitions of the cell give words found in the mirror at the pin.
- Provisions. The differences between the two lists are in `review.toml`. None changes an answer.
- Mutants. `owl review --mutants` made 8 changes to the encoding, and the cases caught all 8.

Points that the cell's notes do not make, none of which changes an answer:

- Ley 172, article 16, presumes Cuban citizenship effective "en todos los casos de personas nacidas
  en el territorio nacional", with a proviso for children of foreign officials. It names no place
  where the person is. From 1 November 2026 it can be read to give a Cuban born in Cuba who has
  another citizenship Cuban law abroad too. Or it can be read as a rule of proof only, since
  article 15.1 limits effective use to the national territory and Cuba's representations. Neither
  says it decides whose law governs capacity, so `undetermined` still stands. Neither the cell's
  notes nor its blocker weighs article 16.
- The blocker `cubanAbroad` speaks of a person outside the national territory. From 1 November
  2026 Cuba's representations count too, which the branch's summary says and the blocker's words
  do not.
- The cell's searches were made over 61 norms. The pin now holds 64. The three added, Ley 62/1987,
  goc-2023-871-o100 and goc-2026-394-o60, showed nothing on this topic when searched for its words.

## Not checked

- Two cases, `r570_before_code` and `r570_citizen_first`, turn on 12 April 1988. The mirror counted
  that day from the Code's third final provision and the day of publication that the 2022 updated
  text gives. No official text read states it.
- The first wording of the Civil Code is from the National Assembly's page, which the mirror marks
  `secondary`.
- The quotes were compared with the mirror's text, not with the files it was taken from.
- No treaty was read.
