# Cuba's age of criminal responsibility: review 582

A cross-read of the amended cell for issue 582, at the commit in `review.toml`.

## Read before the cases

I had read an earlier revision of this cell, its encoding, cases and notes, in a first reading for
issue 405, so these cases are not blind to it. Before them I also read the topic's module, the
cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, and Cuba's norms in the mirror at the
pin, `99c5e1ad6296`. `cell.toml` names the codes and the first day, and `Local.lean` states the two
facts of article 18.2 and that the answer has two ages for the offence. I did not open the amended
`Encoding.lean`, `Cases.lean` or `NOTES.md`, the earlier review folder, `main`'s log, the cell's pull
request or any issue of it but 582, before the cases were committed.

## Provisions found

The list is in `review.toml`. In short:

- Penal Code of 1987, article 16.2, from 25 August 1997: responsibility from sixteen. Article 17:
  lower sanctions for persons of sixteen to eighteen. Its second wording held, from 29 November
  2022, and the wording of article 16 before 25 August 1997 are not held. Third final provision: in
  force from 30 April 1988.
- Penal Code of 2022, article 17: natural persons answer. Article 18.1: from sixteen. Article 18.2: a
  person of sixteen to eighteen answers only for offences against legal goods of special weight, or
  one carried out with contempt for life or notorious disrespect for others' rights, or as a person
  who offends again and again. Article 18.3: lower sanctions. First and second final provisions:
  repeal of the Code of 1987, and in force ninety days after publication.
- Code on childhood, adolescence and youth, articles 93 to 95 and 170, from 28 January 2026: under
  sixteen, protection and reintegration programmes; from sixteen to eighteen, adolescent criminal
  justice.

No provision read sets a presumption that a child is not responsible.

## Cases

12 cases from the text: the day before the first wording held, the ages under each code and on each
side of 29 November 2022, the two facts of article 18.2 before and after that day, alone and
together, the Code on childhood's first day, and the missing presumption.

## After reading the encoding

All 12 cases hold.

## Mismatches

None.

## Citations

The cell's 4 citations quote words that are in their snapshots at the pin. Each supports the part
of the rule that rests on it: article 16.2 of the Code of 1987, articles 18.1 and 18.2 of the Code
of 2022, and article 95.3 of the Code on childhood, adolescence and youth.

## Classes

- From 29 November 2022, a person who carries out the offence with contempt for life or notorious
  disrespect for others' rights: sixteen for every offence, `sixteen-for-every-offence`.
- From 29 November 2022, a person who offends again and again: the same branch.
- Offences against legal goods of special weight are the topic's `minimum` of sixteen, not a class.
- Until 28 November 2022, sixteen for every person and offence.

No class that a provision in either list answers differently is without a branch.

## Other checks

- The provisions that only my list holds are in `review.toml`. The cell's list holds none that
  mine lacks.
- `owl review --mutants` made 8 changes to the encoding, and the cases caught all 8.
- The cell's searches were made over 64 norms at 2c62d60. The pin holds 72. The eight added are
  decree-laws on social security, and a search of them for criminal responsibility found nothing.

## Not checked

- The wording of article 16 of the Code of 1987 before 25 August 1997 is not held, so
  `r582_before_coverage` turns on a day that the mirror counted from the changing decree-law.
- The first day of the Code of 2022, 29 November 2022, is the mirror's, from a recital of a Supreme
  Court instruction, as `SOURCES.md` says. No official text read states that day, and the cases at
  the change of code turn on it.
- The text of the Code of 1987 is the Gazette's updated text, not its first publication.
- The laws on military offences and on minors' conduct that the texts name are not in the mirror.
- The quotes were compared with the mirror's text, not with the files it was taken from.
