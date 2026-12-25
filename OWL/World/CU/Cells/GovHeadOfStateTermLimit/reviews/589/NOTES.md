# Cuba's head of state term limit: review 589

A cross-read, for issue 589, from an account that did not write the cell. The cell is read with
Claude Sonnet 5.6. The blind provisions and cases were written before the review job assigned the
issue. This account read an earlier revision of the cell, whose folder under `reviews/` is left as
it is and was not opened for this reading.

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, Core's
`Limit` and `Duration`, and the texts of the mirror at the pin
`99c5e1ad62969368fd1937a6aa279d5df4532f3d`, searched for this reading. `Local.lean` names the
facts the cell asks, how the person holds the office and whether their service was broken, and so
the classes the cell takes up. The log of `main` and the cell's pull requests and issues other
than 589 were not read. The amended cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were not
read before the cases.

## Provisions found

- Constitution: article 125, the President of the Republic is the head of state; 126, elected for
  five years, and may serve up to two consecutive periods, after which never again; 131, who
  substitutes, the new President once an absence is definitive, and the President of the Assembly
  in the interim; 132, the President stays until a successor is elected; 228, a change to the
  term needs a referendum; second transitional provision, the first election.
- Ley 127 of 2019: article 2, elections every five years; 11 g), a candidate for President has not
  held the office for two periods; 238, vacancies are filled by the law's procedures; third
  transitional provision, the first President is elected for what remains of the mandate.
- Ley 136 of 2020: article 8, five years; 10, stays until a successor is elected; 11, two
  consecutive periods; 12, how the office ends; 13 and 14, substitution, and the interim of no
  more than 180 days.

## Points left open

The cases pin none of these: whether the limit before 13 July 2019 counts periods in a lifetime or
in a row; the length of a term for a President elected to replace another, which no text read
states; the length for a President kept on by article 132; what length, if any, answers for an
interim holder or for the first election, beyond that it is not five years; and whether part of a
period counts as one of the two.

## Cases

Seventeen cases were written from the text alone before the cell was read: the five years on
each change of law, the limit before and after the electoral law of 2019, broken service, the
first election, the interim, the President kept on and the replacement. Fifteen held and two
were withdrawn. Two more, on broken service, were written after the reading, and both hold.

## Mismatches

Two, both withdrawn, on one point: the limit for a person who served one period, left the office
and would serve again, from 13 July 2019 and today. My cases expected two periods in all, from
article 11 g) of the Ley 127/2019. The cell leaves the point to a person: article 126 can also
be read to allow a second period only where it follows the first. My leaning is still that a
person with one period may be elected once more, since no text says that the two must follow one
another and article 11 g) bars only a person with two. But "hasta dos períodos consecutivos" can
carry the other reading, so the cell is right not to choose.

## Citations

Read after the cases were committed. Each of the 20 quotes of `Encoding.lean` is in its snapshot
at the pin, compared by script with line breaks folded, and supports the part of the rule that
rests on it.

## Classes

- A President elected for five years: five years; two periods, under `presidential-period`.
- One period served, left, and serving again: five years; the limit left to a person, under
  `broken-service`.
- The first election: the term left to a person until 12 July 2019, and the rest of the mandate
  after, which the answer cannot write; whether that time counts is open: `first-election`.
- A President elected to replace another: the term and whether the time counts are left to a
  person: `replacement-president`.
- A President kept on until a successor is elected: a term with no fixed end, and two periods:
  `kept-on`.
- The President of the Assembly in the interim: no fixed term, at most 180 days from 24 December
  2020, and whether the time counts is open: `interim-president`.
- A Vice President who acts for the President holds the attributions and not the office. The
  cell has no branch for this, and its notes say why. I read the texts the same way.

I found no class that a provision answers differently and the cell leaves without a branch.

## Mutants

Eight changes of 27 places, all caught by the cell's cases and these: the conditions of
`broken-service`, `first-election` and `replacement-president` and the five years of
`broken-service`. The command makes at most eight changes, so it tried none on the other places.

## After reading the encoding

A point for a reader to weigh, not written as a mismatch.

- The notes leave to a person whether time as head of state under the Constitution of 1976
  counts, and the cell has no branch for it. Article 126 and article 11 g) speak of the office of
  President of the Republic, and no provision read counts earlier time, so I see no class there.

## Not checked

- The quotes were compared with the mirror's text, not with the Gazette's files or their scans.
- The Constitution of 1976 is not in the mirror.
- The norms were searched by word and the provisions found were read. They were not read from
  end to end.
- The first days are the mirror's.
- Many wordings cited are those of first publication, with any correction of errors. A change by
  a norm that does not name the provision would not show.
