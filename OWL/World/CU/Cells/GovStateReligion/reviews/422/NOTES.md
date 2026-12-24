# Cuba's state religion: review 422

A cross-read, for issue 422, from an account that did not write the cell. The cell was written with
Claude Opus 5.6 and is read with Claude Sonnet 5.6. The blind provisions and cases were written
before the review job assigned the issue.

## Read before the cases

Before the cases were written I read the topic's module, the cell's `cell.toml` (whose head comment
names articles 15, 42, 57 and 80 of the Constitution, articles 11 and 25 of Ley 127/2019, article
14 of Ley 132/2019 and articles 59, 60 and 124 of Ley 140/2021, so the author's list of provisions
was partly known to me) and `Local.lean` (no facts, on the ground that the Constitution speaks for
the State and for every office), `OWL/World/CU/SOURCES.md`, and Core's `Outcome`. I did not open
the cell's `Encoding.lean`, `Cases.lean`, `NOTES.md`, `reviews/` or pull requests, or list `main`'s
log.

The texts, at the mirror's pinned commit `3885d116a8c0`: the Constitution (`goc-2019-406-ex5`)
articles 15, 32, 41, 42, 44, 57, 80, 81 and 88; Ley 127/2019 articles 11 and 25; Ley 140/2021
articles 59 and 60; article 68 of Ley 160/2022; and a search of every Cuban snapshot for the words
of religion, belief, creed, church and a lay state.

## Provisions found

- Constitution art. 15 (from 10 April 2019): the State guarantees religious freedom and is lay;
  religious institutions are separate from it; all beliefs and religions have equal standing.
- Art. 32 b): teaching is lay.
- Art. 42: all are equal, with the same rights and opportunities, without discrimination for
  religious belief, among other grounds; a breach of equality is forbidden.
- Art. 57: everyone may profess religious beliefs or none.
- Art. 80 h): citizens may hold public functions and offices, under the Constitution and the laws.
- Ley 127/2019 art. 11 (from 13 July 2019): what each elected office asks; no belief.
- Ley 140/2021 art. 59 (from 1 January 2022): what a judge is asked; no belief.

## Points the text leaves open

- None. No article says in so many words that no office asks a belief. I read art. 42 with art. 15
  as forbidding one: asking a belief for an office would deny the same opportunities for a
  religious belief.

## Cases

Written from the text alone: nine. They cover the day before the Constitution, its first day, the
days the electoral law, the law on the municipal assemblies and the courts law start, the reform of
2025, a day in 2026, and that nothing is left open.

## Mismatches

Seven, all withdrawn after the encoding was read: `r422_first_day_no_test`,
`r422_electoral_law`, `r422_assemblies_law`, `r422_courts_law`, `r422_after_the_reform`,
`r422_a_day_in_2026` and `r422_nothing_left_open`. They expected that no office may require a
belief. The cell leaves that to a person, with a `human` blocker on art. 42 (and, before 2022, gaps
for the earlier laws on offices, which the mirror does not hold). The five of them that also asked
for no official religion failed on the offices alone. The two cases that hold are on the day before
the Constitution and on the religion on its first day.

The cases were written before the encoding was read. After they were first written and before the
encoding was opened, one theorem took a new name, which had also been a date's, and a long line was
folded. The blind commit, with all nine, was `91a99fb5` on the reader's machine and was squashed
into the record before the first push.

## After reading the encoding

- **Whether art. 42 forbids a belief test.** I still find that it does the stronger reading:
  asking a belief for an office would deny some persons the same opportunities for their religious
  belief, which the article bars with «sin ninguna discriminación», and art. 15 makes the State
  lay. It is not the only reading a person can hold. No article speaks of a belief as a requirement
  for an office, arts. 57 and 80 give rights to be used as the laws say, and the topic answers
  `noRule` where no text requires or forbids one. A cell does not pick the likelier of two readings
  the words allow, and Spain's cell for this topic leaves its Constitution's general clauses to a
  person in the same way. So the point stays with a person.
- **The gaps before 2022.** The cell names the earlier laws on offices as gaps. My blind cases did
  not weigh them.
- The cell's searches name the mirror at `fe9b810`. At the pin `3885d116a8c0` my search of every
  Cuban snapshot for the words of religion, belief, creed, church and a lay state found nothing
  that bears on the question and that the cell does not take up.
- The cell was written with Claude Opus 5.6 and read with Claude Sonnet 5.6, two models of one
  family: where they agree, that is weaker evidence than the agreement of two families.

## Mutants

The default run of `owl review --mutants` found four places to change, the first days of the four
versions, and made four changes. The cell's cases and mine together caught all four.

## Citations

The cell has thirteen citations: arts. 15, 42, 57 and 80 (twice) of the Constitution, arts. 11 and
25 of Ley 127/2019, art. 14 (twice) of Ley 132/2019, and arts. 59, 60 and 124 and the sixth final
provision of Ley 140/2021. Each quote is in its snapshot at the pin, character for character, and
each supports the part of the rule that rests on it.

## Classes

The topic's module names no class, and no provision I found answers its question differently for a
class of person, office or case. Every case is in the general branch of its day: `secular-state`
until 12 July 2019, `secular-state-since-ley-127` until 15 January 2020,
`secular-state-since-ley-132` until 31 December 2021 and `secular-state-since-ley-140` from
1 January 2022.

## Not checked

- The earlier laws on offices that the cell names as gaps. I read the mirror alone.
- The quotes against the Gazette's own printed pages.
- Whether a norm that does not name an article has changed it: each wording read is the one "from
  the gazette's first publication, with any correction of errors; the publisher's record lists no
  later change naming the provision", which shows no more than that.
- The preamble of the Constitution, which the mirror does not hold.
- The laws I read were searched by word; only the articles named above were read.
