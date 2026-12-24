# Cuba's head-of-state term limit: review 419

A cross-read, for issue 419, from an account that did not write the cell. The cell was written with
Claude Opus 5.6 and is read with Claude Sonnet 5.6. The blind provisions and cases were written
before the review job assigned the issue.

## Read before the cases

Before the cases were written I read the topic's module, the cell's `cell.toml` (whose head comment
names the Constitution, the Ley Electoral of 2019 and Ley 136/2020, so the author's norms were known
to me) and `Local.lean` (whose doc comments say what its facts mean and name articles 126, 131, 132
and the second transitional provision), `OWL/World/CU/SOURCES.md`, and Core's `Limit`, `Duration`
and `Outcome`. I did not open the cell's `Encoding.lean`, `Cases.lean`, `NOTES.md`, `reviews/` or
pull requests, or list `main`'s log.

The texts, at the mirror's pinned commit `3885d116a8c0`: the Constitution articles 105, 124 to 132,
144, 228 and the first to fifth transitional provisions, with article 127 in both its wordings;
Ley 127/2019 articles 1, 2, 11, 220 to 229, 236, 238 and its first to third transitional provisions;
Ley 136/2020 articles 4 to 21, 23, 68, 83, 84, its transitional and final provisions; Ley 131/2019
articles 26, 27, 31, 34, 182 and 184; Ley 135/2020 article 59; and searches of every Cuban snapshot
for the words of the presidency's periods, re-election and the remainder of a mandate.

## Provisions found

- Constitution art. 126 (from 10 April 2019): the President is elected by the National Assembly for
  five years; a President may serve up to two consecutive periods, «luego de lo cual no puede
  desempeñarlo nuevamente». Second transitional provision: the first election follows the new
  electoral law.
- Art. 131: in the President's definitive absence the Assembly elects a new one; if the President and
  the Vice President are both definitively absent, the President of the Assembly takes the office in
  the interim until the election. Art. 132: the President stays until a successor is elected.
- Ley 127/2019 (from 13 July 2019) art. 11 g): to be President one must not have held the office
  «por dos períodos». Art. 2.1 b): national elections every five years, which elect the President.
  Art. 238: vacancies are filled by the procedures of the law. Third transitional provision: the
  first President is elected «en esta ocasión, por lo que resta del presente mandato».
- Ley 136/2020 (from 24 December 2020) arts. 8.1, 10 and 11 restate the five years, the holding over
  and the two consecutive periods; art. 13 has the Vice President assume the attributions for up to
  180 days; art. 14 has the President of the Assembly assume the office, for a substitution of up to
  180 days.
- The age of sixty years for a first period (art. 127, until 18 July 2025) is a condition of
  eligibility and no limit on the number of periods.

## Points the text leaves open

- Before 13 July 2019, whether the two periods of art. 126 are two in a lifetime or two in a row, for
  a person with a break between them, and so how the limit is to be written even for the standard
  person. No case pins the limit on those days.
- Whether a period served in part, such as a replacement's or the first election's, counts as one of
  the two. No case pins the limit of a replacement or of the first election.
- How long a replacement elected under art. 131 serves: the five years of art. 126, or what is left
  of the period. No case pins it.
- The term of a President kept in office after five years (art. 132). No case pins it.
- What the term of the interim holder is, beyond not five years, and whether the limit reaches that
  person.

## Cases

Written from the text alone: twelve, of which ten hold and two were withdrawn. They cover the day before the cell, the first day, the standard
question under each norm and on a later date, the person with a break in service, the first election,
the interim holder and the person kept in office.

## Mismatches

Two, both withdrawn, after the encoding was read and on the decision of the maintainer's
coordinator:

- `r419_broken_service` (10 October 2019) and `r419_broken_service_today` expected a limit of two
  periods in a lifetime for a person who served one period, left and would serve again. The cell
  answers that limit as undetermined, with a `human` blocker on «hasta dos períodos consecutivos».

The coordinator's reason: a cell never picks the likelier of two readings the words allow. Art. 126
permits «hasta dos períodos consecutivos», which can be read to allow a second period only where it
follows the first. Art. 11 g) of Ley 127/2019 removes the reading of two more in a row, as the cell
says, but it is a condition of election in a lower norm: it does not settle what the
Constitution's permission covers, and art. 221.2 of the same law asks for the Constitution's
conditions as well. So one or two in all stays open.

My own reading, kept here as a record: I still find that such a person may serve once more. Art.
11 g) asks only that a candidate has not held the office for two periods; «luego de lo cual no
puede desempeñarlo nuevamente» takes effect after two consecutive periods, which this person has
not served; and the other reading draws a ban on returning from words of permission, where no text
read states one. That makes my reading the stronger one to me, not the only one the words allow.
My blind notes did not list this point as open from 13 July 2019, so the two cases pinned it.

The cases were written before the encoding was read. The blind commit, which does not build with
the two cases, was `62e48ee5` on the reader's machine and was squashed into the record before the
first push.

## After reading the encoding

- **The limit of the standard person before 13 July 2019.** The cell gives two in a lifetime; my
  blind notes left open how to write the limit on those days, and no case of mine pins it.
- **Replacements, the first election, the interim holder and the person kept on.** The cell leaves
  their terms to a person, which agrees with what my blind notes left open. For the person kept on,
  the term can also be read as the five years alone, with the time under art. 132 outside it, as
  the cell itself reads the limit; no case of mine pins either.
- The cell's searches name the mirror at `fe9b810`; at the pin `3885d116a8c0` my searches found
  nothing more that bears on the question.
- The cell was written with Claude Opus 5.6 and read with Claude Sonnet 5.6, two models of one
  family: where they agree, that is weaker evidence than the agreement of two families.

## Mutants

The default run of `owl review --mutants` found twenty-seven places to change and made eight
changes, the conditions of the classes of break, first election and replacement and two periods of
five years. The cell's cases and mine together caught all eight.

## Citations

The cell has nineteen citations. Each quote is in its snapshot at the pin `3885d116a8c0`, character
for character, and each supports the part of the rule that rests on it: art. 125 the office; art. 126
and Ley 136/2020 arts. 8.1 and 11 the period and the limit; Ley 127/2019 art. 11 g) the limit; arts.
131, 132, Ley 127/2019 arts. 13.1 and 238 and Ley 136/2020 arts. 10, 13.2, 14.2 and 14.3 the classes
of vacancy and holding over; the special and transitional provisions the first election.

## Classes

The topic's module names no class.

- In each version, a person who served one period, left and would serve again: five years, and a
  limit the text does not settle: `broken-service`, on `brokenService`.
- In each version, the President elected in the first election: not the five years, from 13 July
  2019 what is left of the mandate, a length the text does not give: `first-election`.
- In each version, a President elected to replace another: how long is not said:
  `replacement-president`.
- In each version, a President kept in office until a successor is elected: the limit unchanged:
  `kept-on`.
- In each version, the President of the National Assembly in the interim: until the election, and
  from 24 December 2020 for 180 days at most: `interim-president`.

The Vice President who acts for the President takes the attributions and not the office (art. 131,
Ley 136/2020 arts. 13 and 21), so it is no class of holder.

## Not checked

- The quotes against the Gazette's own printed pages: I read the mirror alone.
- Any law in force before 24 December 2020, other than Ley 127/2019, on replacing the President, and
  the electoral law of 1992: the mirror does not hold them.
- Whether a norm that does not name an article has changed it. Each wording read is the one "from
  the gazette's first publication, with any correction of errors; the publisher's record lists no
  later change naming the provision", which shows no more than that.
