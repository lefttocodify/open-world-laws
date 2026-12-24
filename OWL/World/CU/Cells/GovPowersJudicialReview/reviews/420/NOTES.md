# Cuba's judicial review: review 420

A cross-read, for issue 420, from an account that did not write the cell. The cell was written with
Claude Opus 5.6 and is read with Claude Sonnet 5.6. The provisions and cases were written before the
review job assigned the issue.

## What was not blind

This is the second reading made for this issue. The first was of the revision before the amendment
of pull request 454, and was never pushed. For it I read that revision's `Encoding.lean`,
`Cases.lean` and `NOTES.md`, which left to a person whether art. 13.1 a) of Ley 140/2021 reaches
laws, named Ley 153/2022 as a gap, and reported its arts. 6 b) and 7 from a copy outside the mirror.
Before these cases were written, another session also told me that the amendment takes the gap out
and leaves one point to a person from 15 July 2022, and the head comment of `cell.toml` names arts.
6 and 7 and the sole final provision of Ley 153/2022. So the cases on the days from 2022 are not
blind.

## Read before the cases

Of this revision I read `cell.toml` and `Local.lean`, not `Encoding.lean`, `Cases.lean`, `NOTES.md`
or pull request 454's description or changes; of that pull request only its state, its merge commit
and its authors. I read the topic's module and `OWL/World/CU/SOURCES.md`.

The texts, at the mirror's pinned commit `a4f30a454a7e`: Ley 153/2022 (`goc-2022-734-o74`) whole,
its 44 articles and its transitional and final provisions; art. 4 of the Assembly's Reglamento of
1996 (`go-1996-o48-reglamento-p758`), and a search of it and of Ley 75/1994 for constitutionality
and the courts; the articles of the Constitution, of Ley 131/2019 and of Ley 140/2021 that the
provisions below name, which I read for the first reading; and a search of every Cuban snapshot for
the words of constitutionality and of a court leaving a provision unapplied.

## Provisions found

- Constitution art. 108 e) (from 10 April 2019): the National Assembly controls the
  constitutionality of laws, by the procedure a law sets. Art. 7: the Constitution is supreme. Art.
  99: a claim before the courts for violated rights. Art. 150: judges obey only the law.
- Reglamento of 1996 art. 4 c) (until 15 January 2020): the Assembly decides on the
  constitutionality of laws.
- Ley 131/2019 arts. 152, 156 and 164 (from 16 January 2020): the Assembly does the review, on the
  request of those art. 156 names, and repeals the law.
- Ley 140/2021 art. 13.1 a) (from 1 January 2022, sixth final provision): the courts do not observe
  the provisions that oppose the Constitution. Arts. 29.1 b) and 31.1 b): the Supreme Court's
  Governing Council asks the Assembly, and its Plenary gives an opinion when asked.
- Ley 153/2022 art. 6 b) (from 15 July 2022, sole final provision): the declaration of
  unconstitutionality of laws is outside the courts' constitutional jurisdiction. Art. 7: courts
  must decide the matters before them even where they see a contrary provision, and may tell the
  Governing Council, which asks the competent organ to suspend, repeal, change or declare it
  unconstitutional. Art. 35.1: an amparo judgment binds only its parties.

## Points the text leaves open

- Whether a court sets aside a law contrary to the Constitution, from 1 January 2022. Art. 13.1 a)
  of Ley 140/2021 can be read to say so. Art. 7 of Ley 153/2022 does not settle it either way: it
  forbids a court to leave the matter undecided, and does not say whether it applies the provision.

## Cases

Written from the text: eleven. They cover the day before the Constitution, its first day, the first
day of Ley 131/2019 in the mirror, the last day before Ley 140/2021, and, from its first day, the
day before and the first day of Ley 153/2022 and a day in 2026, whether a point is left to a person
and whether any text is missing. They were committed alone, before this revision's encoding was
read: that is the commit before this record.

## Mismatches

None: all eleven cases hold.

The first reading of this issue, of the revision before pull request 454, was never pushed. Four
of its ten blind cases held and six were withdrawn: they took art. 13.1 a) to reach laws, or asked
for parts of a determined answer, where that cell left the point to a person.

## After reading the encoding

- **Whether a court sets a law aside.** I find the reading that art. 13.1 a) of Ley 140/2021
  reaches laws the stronger one, for the words of art. 31.1 b) of the same law, which counts laws
  among «disposiciones normativas». It is not the only one a person can hold: art. 108 e) of the
  Constitution gives the control of laws to the Assembly, art. 150 has judges obey only the law,
  and art. 13.1 a) names «las leyes» apart. Ley 153/2022 does not decide it: art. 7 forbids leaving
  a matter undecided over a contrary provision without saying how to decide it, and art. 6 b) keeps
  out a declaration of unconstitutionality, not the setting aside of a law in one case. So one
  `human` blocker is right, and no `gap`.
- **The Plenary's opinion**, art. 31.1 b), is no ruling on a law. I read it as the cell does.
- **The Reglamento of 1996**, now in the mirror, gives the control to the Assembly (art. 4 c) and
  changes no answer for the days until 15 January 2020.
- The cell's searches name the mirror at `a4f30a4`, with 41 norms, which is the pin I read.
- The cell was written with Claude Opus 5.6 and read with Claude Sonnet 5.6, two models of one
  family: where they agree, that is weaker evidence than the agreement of two families.

## Mutants

The default run of `owl review --mutants` found four places to change, the first days of the four
versions, and made four changes. The cell's cases and mine together caught all four. My cases alone
cannot tell 15 July 2022 from the day before, since the answer is of the same kind on both.

## Citations

The cell has twelve citations: the opening words and letter e) of art. 108, art. 150 and art. 165
of the Constitution, arts. 152 and 164 of Ley 131/2019, art. 13 and the sixth final provision of
Ley 140/2021, and art. 6 (twice), art. 7 and the sole final provision of Ley 153/2022. Each quote
is in its snapshot at the pin, character for character, and each supports the part of the rule that
rests on it: 108 and 152 the Assembly's control, 164 its repeal, 150, 165 and 13 the two readings,
6 and 7 that the point stays open, and the two final provisions the days.

## Classes

The topic's module names no class, and no provision I found gives a class of law a different answer:
every law of the Assembly is treated alike. The exclusions of art. 6 a) and c) of Ley 153/2022 are
of claims about rights, not of kinds of law. Every case is in the general branch of its day:
`assembly-reviews-laws` until 15 January 2020, `assembly-reviews-laws-since-ley-131` until
31 December 2021, `courts-and-laws-since-ley-140` until 14 July 2022 and
`courts-and-laws-since-amparo` after it.

## Not checked

- What the cell's notes report from copies of the Gazette outside the mirror: Ley 82/1997 and the
  procedure laws, Ley 141/2021, 142/2021 and 143/2021. I read the mirror alone.
- The quotes against the Gazette's own printed pages.
- Whether a norm that does not name an article has changed it: each wording read is the one "from
  the gazette's first publication, with any correction of errors; the publisher's record lists no
  later change naming the provision", which shows no more than that.
- Ley 131/2019 and Ley 140/2021 from end to end: I read the articles named above and searched the
  rest by word. Ley 153/2022 I read whole.
