# Cuba's constitutional amendment: review 418

A cross-read, for issue 418, from an account that did not write the cell. The cell was written with
Claude Opus 5.6 and is read with Claude Sonnet 5.6. The blind provisions and cases were written
before the review job assigned the issue.

## Read before the cases

Before the cases were written I read the topic's module, the cell's `cell.toml` (whose head comment
names articles 218, 222, 223, 226, 228 and 229 of the Constitution, article 256 of Ley 127/2019 and
articles 236, 248 and 249 of Ley 131/2019, so the author's list of provisions was partly known to
me) and `Local.lean` (whose doc comments say what the four local facts mean), `OWL/World/CU/SOURCES.md`,
and Core's `Step`, `VoteThreshold`, `Actor` and `Outcome`. I did not open the cell's `Encoding.lean`,
`Cases.lean`, `NOTES.md`, `reviews/` or pull requests, or list `main`'s log.

The texts, at the mirror's pinned commit `2477e0fabeca`: the Constitution (`goc-2019-406-ex5`)
articles 4, 16, 80, 103, 106, 108, 109, 110, 204, 217 to 229, its special, transitional and final
provisions that bear on reform, and the reform law of 2025 (`goc-2025-418-ex56`, whole); Ley 127/2019
(`goc-2019-735-o60`) articles 255 to 264 and the search for majority wording; Ley 131/2019
(`goc-2020-49-ex6`) articles 19, 45, 86, 108 to 150, 212 to 249, 258; the norm records under
`manifest/CU/norms/`; and a search of every Cuban snapshot for the words of constitutional reform
(`reforma constitucional`, `reforma de la Constitución`, `constituyente`, `irreformable`).

## Provisions found

- Constitution art. 226 (from 10 April 2019): reform only by the National Assembly, by a resolution
  adopted by roll call with a majority of not less than two thirds of all its members.
- Art. 110 c): the Assembly sits only with more than half of all its deputies present.
- Art. 228: a reform that refers to the make-up and functions of the Assembly or the Council of
  State, to the powers or the term of the President, or to the rights, duties and guarantees of the
  Constitution also needs ratification by the favourable vote of the majority of the electors in a
  referendum called for it.
- Art. 229, with arts. 4 and 16 a): the pronouncements that the socialist system is irrevocable and
  that nothing is negotiated under aggression, threat or coercion are never reformed.
- Art. 218: in exceptional and disaster situations the National Defence Council takes the functions
  of the organs of the State except the constituent power. Arts. 222 and 223 leave the effects of
  those situations to a law.
- Ley 127/2019 art. 256 (from 13 July 2019): the referendum, by which the citizens with electoral
  rights ratify the reform art. 228 names.
- Ley 131/2019 art. 236 (from 16 January 2020): the Assembly and the Council of State cease when an
  exceptional or disaster situation is decreed, and (236.2) the constituent power cannot be
  exercised during it.
- Art. 248.1: the resolution that decides on the pertinence of the reform is adopted by roll call by
  not less than two thirds of all members. Art. 248.2: a request that the Assembly rejected is not
  accepted again, even from other actors with similar aims.
- Art. 249 restates art. 228. Art. 247 sends the request through the legislative procedure, "en lo
  pertinente".

The initiative of art. 227 (and art. 244 of Ley 131) is not listed: the topic records no mover.

## Points the text leaves open

- Whether art. 248.1 of Ley 131 is a vote of its own, on pertinence, before the vote of art. 226, or
  names the same resolution. Its second paragraph speaks of a request rejected "a trámites", which
  points to a first vote. No case pins the number of the Assembly's votes.
- Whether the steps of the legislative procedure that art. 247 applies "en lo pertinente", such as
  the report of the Constitutional and Legal Affairs Committee (art. 126) and the Council of State's
  review (arts. 133 and 134), are steps of an amendment. No case pins them.
- What stops an amendment during an exceptional situation from 10 April 2019 to 15 January 2020: the
  Constitution keeps the constituent power from the Defence Council and leaves the effects of those
  situations to a law the mirror does not hold. No case pins that class before 16 January 2020.
- Whether a request rejected before 16 January 2020 is barred under some rule of the Assembly that
  the mirror does not hold. No case pins it.
- How an answer says that no steps adopt a reform (arts. 229, 236.2 and 248.2): the topic's answer
  has no form for a bar, so the cases only ask that the answer give no determined steps.
- Whether "la mayoría de los electores" means more than half of the registered voters. I read it so:
  art. 210 says "votos válidos emitidos" where it means votes, and art. 228 says electors. The cases
  pin that reading, with no quorum of its own.

## Cases

Written from the text alone: thirteen, of which eleven hold and two were withdrawn. They cover the first day, the standard question under each
version's law, the referendum of art. 228, the pronouncements of art. 229, the exceptional
situations and the rejected requests from 16 January 2020, the overlaps with art. 228 and the day
before the cell.

## Mismatches

Two, both withdrawn, both on the class of art. 228:

- `r418_first_day_referendum_matter` and `r418_today_referendum_matter` expected the Assembly's vote
  and then a referendum of more than half of the registered voters. The cell answers undetermined,
  with a `human` blocker on «la mayoría de los electores» (and, until 12 July 2019, a gap for the
  electoral law of 1992). My own notes above had listed that point as open, so the cases should not
  have pinned it. The Assembly's vote, which the same cases asked for and which the text does settle,
  cannot be written without the whole list of steps.

The cases were written before the encoding was read. The blind commit, which does not build with the
two cases, was `449b3560` on the reader's machine and was squashed into the record before the first
push.

## After reading the encoding

- **The majority of art. 228.** I still find the reading "all who have the right to vote" the
  stronger one, and keep it here only as a record: art. 210 and Ley 127/2019 write «votos válidos
  emitidos» where they count votes, and arts. 115 and 116 of that law tell «electores» from those
  who voted. The other reading, the majority of those who vote in the referendum, is one that a
  person can hold: art. 228 asks for «el voto favorable ... en referendo», and no provision read
  says on what base the result of a referendum is counted.
- **One vote or two, from 16 January 2020.** The cell reads art. 248.1 of Ley 131/2019 as the vote of
  art. 226 and gives one step; my blind notes left this open. The other reading, a vote on
  pertinence and then the vote of art. 226, has for it that art. 248.2 speaks of a request rejected
  «a trámites», and that art. 124.1 a) of the same law uses «pertinencia» for letting a matter go
  on. The cell's notes give both readings and say that the choice is the cell's own. No case of mine
  pins the number of votes.
- **The maintainer's judgment on both points**, on 24 December 2026: neither is a fault. One vote
  stands, since the text does not leave two equal readings: the chapter follows Title XI article by
  article (244 for art. 227, 249 for art. 228), art. 249 asks for the referendum «además» of the
  vote before it, and nothing in Ley 131/2019 places a further vote after that of art. 248; the
  cell's notes give the other reading, which is enough. The majority of art. 228 stays with a
  person, as in the Spanish cells for a referendum majority that no text defines, and the two
  cases stay withdrawn.
- The cell's searches name the mirror at `c1094e4`, with 32 norms. At the pin `2477e0fabeca`, with 34,
  my searches for the words of constitutional reform found nothing more that bears on the question.
- The cell was written with Claude Opus 5.6 and read with Claude Sonnet 5.6, two models of one
  family: where they agree, that is weaker evidence than the agreement of two families.

## Mutants

The default run of `owl review --mutants` found eleven places to change and made eight changes:
the two thirds, the conditions of the five exceptions and the first days of 10 April and 13 July
2019. The cell's cases and mine together caught all eight.

## Citations

The cell has eleven citations, of articles 218, 222, 223, 226, 228 and 229 of the Constitution,
article 256 of Ley 127/2019 and articles 236, 248 (twice) and 249 of Ley 131/2019. Each quote is in
its snapshot at the pin, character for character, and each supports the part of the rule that rests
on it: 226 and 248.1 the vote; 228, 249 and 256 the referendum; 229 the bar; 218, 222 and 223 the
gap for the situations before 2020; 236.2 the bar while one lasts; 248.2 the bar on a rejected
request.

## Classes

The topic's module says that some parts may be harder to amend, and names no part.

- In each version, a reform of the matters of art. 228 (and art. 249 of Ley 131/2019): the Assembly's
  vote and a referendum, the majority of which the text does not say how to count: `referendum-matter`.
- In each version, a reform of the pronouncements art. 229 names, of arts. 4 and 16 a): never, which
  the topic's answer cannot write: `unamendable`.
- From 10 April 2019 to 15 January 2020, a reform during an exceptional or disaster situation,
  arts. 218, 222 and 223: left to a law the mirror does not hold: `exceptional-situation`.
- From 16 January 2020, the same, art. 236.2 of Ley 131/2019: not while it lasts, which the topic's
  answer cannot write: `exceptional-situation`.
- From 16 January 2020, a request the Assembly already rejected, or one with similar aims,
  art. 248.2: not taken up again, which the topic's answer cannot write: `rejected-before`.

No class that the provisions I found give lacks a branch. Art. 87 of Ley 136/2020, by which the
President may not propose a reform of the President's own powers or term, is a limit on who may
propose, which the topic leaves out.

## Not checked

- The quotes against the Gazette's own printed pages: the mirror's snapshots are cut from copies of
  the issues, and I read the mirror alone.
- The electoral law of 1992, the Defence law, and the Assembly's regulations of 1983 and 1996, which
  the mirror does not hold.
- Whether a norm that does not name an article has changed it. Each wording read is the one "from
  the gazette's first publication, with any correction of errors; the publisher's record lists no
  later change naming the provision", which shows no more than that.
