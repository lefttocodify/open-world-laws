# Cuba's constitutional amendment: review 500

A cross-read, for issue 500, from an account that did not write the cell. The cell was written with
Claude Opus 5.6 and is read with Claude Sonnet 5.6. The blind provisions and cases were written
before the review job assigned the issue.

## What was not blind

This reading is not blind in the usual sense. I read an earlier revision of the cell as review 418,
and with it that revision's `Encoding.lean`, `Cases.lean` and `NOTES.md`, after writing that
review's cases; a case of mine on the majority in the referendum was withdrawn then. The
coordinator told me that the cell has since been amended to take up Ley 72/1992, the Assembly's
rules of 1996 and Ley 75/1994, with a new class. Before these cases I read the topic's module, the
cell's `cell.toml` (whose head comment names the articles it rests on) and `Local.lean` (five facts
and their comments, which say what each provision does), `OWL/World/CU/SOURCES.md` and Core's
`Step`. I did not open the amended `Encoding.lean`, `Cases.lean`, `NOTES.md`, the cell's `reviews/`
or pull requests, or list `main`'s log.

The texts, at the mirror's pinned commit `a6b3a6371a17`: the Constitution (`goc-2019-406-ex5`)
articles 80, 103, 108, 116, 204, 218, 222, 223 and 226 to 229, its eleventh transitional and first
two final provisions; the reform law of 2025 (`goc-2025-418-ex56`); Ley 72/1992 articles 1, 4, 5,
16, 22, 24, 26, 49 and 162 to 174; Ley 75/1994 article 13 and, from a search, article 25; the
Assembly's rules of 1996 articles 2, 4, 52, 70 to 83, 85 to 87 and 110; Ley 127/2019 articles 256
and 258 to 265; and Ley 131/2019 articles 19, 45, 135, 212 to 214, 218 to 222, 236 and 243 to 250
and its second and third final provisions.

## Provisions found

- Constitution art. 226: only the Assembly reforms the Constitution, by a roll-call vote of no less
  than two thirds of all its members.
- Art. 228: a reform of the matters it names also needs the favourable vote of the majority of the
  voters in a referendum.
- Art. 229: the pronouncements on the socialist system and on negotiating under article 16 a) can
  in no case be reformed.
- Art. 218: in exceptional and disaster situations the National Defence Council takes the organs'
  functions, except the constituent power.
- Rules of 1996, art. 80 (until 15 January 2020): the same two thirds; a total reform, or one of the
  matters it names, also needs the majority of the citizens with the right to vote.
- Ley 72/1992 art. 162 (until 12 July 2019) and Ley 127/2019 art. 256 (from 13 July 2019): the
  referendum ratifies the reforms that the Constitution sends to it.
- Ley 131/2019 (from 16 January 2020) art. 236.2: the constituent power cannot be exercised during
  the situations. Art. 248.1: the two thirds. Art. 248.2: a rejected request is not accepted again.
  Art. 249: repeats article 228.

## Points the text leaves open

The cases pin none of these.

- What the majority of article 228 is a majority of: all the registered voters or those who vote.
  A case on a referendum matter asks only that the Assembly's vote alone not be the answer.
- Whether article 248.1's vote on the request is the adoption of article 226 or a vote before it.
- Whether article 80 of the rules of 1996 still adds a referendum, for a matter article 228 does
  not name, from 10 April 2019 to 15 January 2020.
- Whether the Assembly can reform the Constitution during an exceptional situation before 16
  January 2020, when article 218 only keeps the constituent power from the Council.

## Cases

Written from the text alone: sixteen. They cover the day before the Constitution, the standard
question on four days, and each local fact on the days a rule for it starts or ends.

## Mismatches

Ten of the sixteen blind cases hold. Six failed and are withdrawn: the two cases on a protected
pronouncement and the one that puts it over a referendum (art. 229), the two on a reform during an
exceptional or disaster situation (Ley 131 art. 236.2) and the one on a request rejected before
(art. 248.2). Each took `notApplicable`. The cell answers `human` and says that the text gives an
answer the cell cannot write, which is what `docs/cells.md` asks where the topic's answer has no
form for it, and what Spain's amendment cell does for article 169. No fault in the cell.

## Citations

The encoding's 15 citations were compared by script with the mirror's snapshots at the pinned
commit: each quote is in its snapshot. Each supports the part of the rule that rests on it.

## Classes

- Constitution art. 226, and from 16 January 2020 Ley 131 art. 248.1: a provision that no special
  rule protects, the general branch `assembly-vote`, one vote of two thirds of all members.
- Art. 228, Ley 131 art. 249, Ley 72 art. 162 and Ley 127 art. 256: the matters that need a
  referendum, branch `referendum-matter`, left to a person on the base of the majority.
- Reglamento of 1996 art. 80, until 15 January 2020: a total reform or one of its matters, branch
  `rules-of-1996`, a referendum by the majority of those with the right to vote.
- Art. 229: a protected pronouncement, branch `unamendable`.
- Arts. 218, 222 and 223 and Ley 75 arts. 13 and 25, until 15 January 2020, and Ley 131 art.
  236.2 from 16 January 2020: a reform during an exceptional or disaster situation, branch
  `exceptional-situation`.
- Ley 131 art. 248.2: a request rejected before, branch `rejected-before`.
- A total revision: after 15 January 2020 no text read answers it apart. No class.

## Mutants

The script had thirteen places and made eight changes, all caught.

## After reading the encoding

- **The blind history.** The cases were written before the amended encoding was read. The score
  step ran once before the blind commit was made, because a script of mine failed before the
  commit; the three files were not changed between the two. The commits are squashed into one,
  since the blind commit does not build with the six cases that fail.
- **Article 80 of the rules of 1996.** The cell applies it under the Constitution of 2019 until
  15 January 2020, and gives the other reading in its notes: that it fell with the Constitution of
  1976, whose article 137 its first paragraph names. `docs/cells.md` has two texts that set
  different requirements for one act both apply, where meeting one does not break the other, and a
  majority of all who have the right to vote also meets article 228 on either count. My blind
  notes left this open and no case pins it.
- **Points already judged.** Review 418's record, read after these cases were written, says that
  the maintainer judged on 24 December 2026 that reading article 248.1 as the vote of article 226
  is no fault. My blind notes left that open again, and no case pins it.
- The cell's gaps name the special legislation of Ley 75 art. 13 and the law on disaster
  situations. By their titles, neither is among the 48 Cuban instruments of the pinned mirror.

## Not checked

The snapshots were not compared with the Gazette's page images. The Constitution's preamble and
the Gazette's edition of the whole Constitution of 2025 are not in the mirror. The Reglamento de
Sesiones of 1983 is not in the mirror. No publisher's site was searched for a later change.
