# Cuba's residence for naturalisation: review 668

## Read before the cases

I read the topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`,
`texts-pin.toml` and the texts of the mirror at the pinned commit. I did not open the cell's
`Encoding.lean`, `Cases.lean`, `NOTES.md` or any review of it, nor its branches, issues or pull
requests, and ran no command that lists the log of `main`.

What I had seen of this cell or its subject before:

- `cell.toml` and `Local.lean`, which the reading allows, name in their comments the texts the cell
  rests on and the classes of applicant it treats apart.
- I read the cell of citizenship by birth for review 666, its notes and encoding among them, which
  touch on naturalisation: that Decreto 358 makes the child born abroad of a naturalised parent
  naturalised, and that articles 36 to 40 of Ley 172 govern naturalisation.

## Provisions found

`review.toml` lists them. In short:

- The Constitution of 1976, article 30, held from 13 July 1992: naturalised are foreigners who
  acquire the citizenship by law; those who served in the armed struggle before 1959; and those
  deprived of their citizenship of origin, by agreement of the Council of State.
- The Constitution of 2019, article 35, from 10 April 2019: foreigners who acquire it by law, and
  those who obtain it by decision of the President. Its first final provision repeals the
  Constitution of 1976.
- Decreto 358/1944, article 8, as it stands from 23 January 1961: five years of continuous
  residence, one of them after the declaration of intention, with Spanish; a foreigner who marries
  a Cuban, with a child of the union or after two years of residence; members of the Liberation
  Army; officers of the Rebel Army; Americans with exceptional merits; old classes of 1899 and of
  slavery; and the child born abroad of a parent naturalised during the child's minority.
- Its articles 9 to 11, on the formalities, the spouse among them, and its first transitory
  provision: a foreign woman married to a Cuban before 10 October 1940, with no residence asked.
- Ley 172/2024, from 1 November 2026: article 36, an adult with five years of permanent residence,
  or two for the spouse, mother or father of a Cuban by birth, and the minor child of a naturalised
  Cuban on the parent's request; article 37, the child adopted abroad, with two years of the
  parents' residence; article 38, the formalities, which name the certificate of a union for
  article 36.1 c); article 40, the President's cases, without the period if he so approves. Its
  final provisions repeal Decreto 358 and give the commencement.

## Cases

I wrote 27 cases from the text alone. They cover the standard applicant on the first day held, on
both sides of 10 April 2019 and on both sides of 1 November 2026; the spouse of a Cuban by birth
and by naturalisation; the parent of a Cuban by birth; the marriage with a child; the woman married
before 1940; the child of a naturalised parent, now of age; the citizenship granted by the State;
and, under Ley 172, the union, the adopted child and the President's cases.

Where the text gives a class no period, or does not settle the period, the case says only that the
answer is not one of the periods the law gives to others, so it holds for `noRule` or
`undetermined` as well. I pinned nothing on a union before 1 November 2026, on the adopted child or
the President's cases before it, or on the minor child of a naturalised parent: article 36.2 names
no period, while article 38.1 b) asks a certificate of residence for the periods of article 36.1.

1 November 2026 is a counted day, as `SOURCES.md` says, and the cases on 31 October and 1 November
turn on it. 13 July 1992 is the first day on which the mirror holds the Constitution of 1976, not
the day its article began.

## Mismatches

None. I wrote 27 cases from the text alone and committed them before I opened the cell's files, as
commit 27cf2670. I checked that they build against a stand-in for the cell that always answers that
a fact is missing: the only errors were the cases that expect a period. All 27 hold against the
cell, and `Cases.lean` is as committed.

The mutation check, run as it is by default, made 8 changes of the 23 places it found, and the
cell's cases and the reviews' caught all 8. The other places were not changed.

## Citations

The encoding's 20 citations each quote words that are in their snapshots, compared by script, and I
read each and found none that does not support what rests on it.

## Classes

The classes that my own searches and the cell's found, with the answer and the cell's branch:

- Any other applicant: five years, `continuous-residence` until 31 October 2026 and
  `permanent-residence` from then.
- The husband or wife of a Cuban, with no child, until 31 October 2026: two years,
  `spouse-of-a-cuban`.
- With a child of the marriage, until then: no written period, `child-of-the-marriage`.
- The spouse, mother or father of a Cuban by birth, from 1 November 2026: two years,
  `spouse-or-parent`.
- The partner of a Cuban: left to a person from 27 September 2022 to 31 October 2026, and two years
  from then for a Cuban by birth, `registered-partner`.
- A woman married to a Cuban before 10 October 1940, until 31 October 2026: a gap,
  `married-before-october-1940`.
- The child of a parent naturalised during the child's minority, until then: a gap,
  `child-of-a-naturalised-parent`.
- Those whose citizenship an organ of the State grants or whose service or merit the texts
  recognise, until then: no written period, `state-decides`.
- A minor adopted abroad, from 1 November 2026: left to a person, `adopted-minor`.
- A minor child of a citizen by naturalisation, from 1 November 2026: left to a person,
  `minor-child`.
- The President's cases, from 1 November 2026: no written period, `president-decides`.
- Article 8 c) 1, d), e) and f) of Decreto 358, the Liberation Army, those settled or resident in
  Cuba in 1899 and those who had been slaves: not encoded. The cell's notes say that none could be
  met by a new applicant on the days covered. For c) 1 and d) the claim had a term that ran out,
  and f) is a state of the nineteenth century. Item e), the Spaniards of 11 April 1899, states no
  term for the claim: a person born before 1900 could in theory have met it in 1992. I hold this of
  no practical weight and do not dispute it.

## Points for a person

- Until 26 September 2022 the cell gives the partner five years. Its `partner` is the union of the
  Code of 2022. An earlier union that a court recognised is another thing: article 58 b) of Ley 51
  has it entered as a marriage, article 72 has it proved as one, and its sixth special provision,
  which rewrites article 2 of the Código de Familia, Ley 1289, speaks of the marriage that is
  formalised or recognised. A person in one should be read as `spouse`, or as `married` in
  `earlier`, and the cell's notes and facts do not say so. No answer changes. Ley 1289 itself is
  not in the mirror, so its article on the effects of a recognised union was not read.

## Not checked

- Ley 1289/1975, the Código de Familia, and Resolución 157 of 1985, the regulation of the civil
  registry, neither of which the mirror holds.
- The words of Decretos 1815 and 3214 of 1944, and changes to Decreto 358 that `SOURCES.md` says
  were not searched for in every year.
- The quotes against the Gazette's PDFs and the scans; I compared them with the mirror's text.
- The mutation check's places beyond the 8 it changed by default.
