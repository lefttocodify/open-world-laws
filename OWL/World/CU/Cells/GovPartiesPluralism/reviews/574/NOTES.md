# Cuba's party pluralism: review 574

A cross-read for issue 574, at the commit in `review.toml`.

## Read before the cases

Before I started, the recent commits shown to me listed one titled
"feat(CU:gov.parties.pluralism): encode the one party of article 5". That title gives the cell's
general answer, so the cases on the headline are not blind to it. It says nothing about the
checklist, the dates or any exception.

Before the cases I also read the topic's module, the cell's `cell.toml` and `Local.lean`,
`OWL/World/CU/SOURCES.md` and Cuba's norms in the mirror at the pin, `2c62d6075ddd`. I did not open
the cell's `Encoding.lean`, `Cases.lean` or `NOTES.md`, `main`'s log, or the cell's pull request or
any issue of it but 574, before the cases were committed.

## Provisions found

The list is in `review.toml`. In short:

- Constitution, article 5: the Communist Party of Cuba, "único", is the leading political force of
  society and the State. Article 4: the socialist system is irrevocable. Article 14: mass and social
  organisations. Article 56: assembly, demonstration and association, for lawful ends, under the
  law. Articles 222 and 224: states of exception, under which the law may regulate rights
  differently.
- Ley 54, Ley de Asociaciones, articles 2, 3, 5, 8 and 19: which associations it governs, the
  authorisation they need, thirty members, the grounds to refuse one, and sanctions. It names no
  political party.
- Ley 62, article 208, until 28 November 2022, and Ley 151, article 274, from 29 November 2022: a
  crime to belong to or run an association that is not registered or not authorised. Ley 151,
  article 120: the arbitrary use of a right to change the Constitution or the form of government.
- Ley 75, article 2: national defence is directed by the Communist Party. Article 10: during a
  state of exception, the right of association may be regulated differently.

The words that bear on parties and give no class of person a different answer: the topic has no
facts, and I found no rule that changes what is allowed by who the person is or where.

## Cases

10 cases from the text: the day before the Constitution of 2019, the one party on six days across
the changes of law, the party named as leading, no compulsory front, and the checklist accounted
for in its order.

Points left unpinned, because the words can be read two ways or a reader may account for them
either way: a required ideology, banned kinds of party, a registration threshold, the grounds for
dissolution, and suspension under emergency law.

## After reading the encoding

All 10 cases hold. The blind record first said 11 cases. There are 10.

## Mismatches

None.

## Citations

The cell's one citation, article 5 of the Constitution, quotes words that are in its snapshot at the
pin. It supports the single party, the ideology and the leading place.

## Classes

None. The topic's module names no class, and no provision in either list gives one a different
answer.

## Points to judge

- Dissolution, until 28 November 2022. Article 16.4 of the Penal Code of 1987 lists the legal
  persons that answer under it, and ends with "las demás entidades no estatales a las que la ley
  confiere personalidad jurídica". Article 39.2 c) of the Civil Code gives the political
  organisations legal personality. Read by those words, a court could dissolve the party under
  article 28.4 a), for a crime that article 16.3 puts on a legal person, and `dissolutionGrounds`
  would be found, narrowing, in a version of its own. The cell reads the omission of the Civil
  Code's item c) from the list the other way and answers "searched". Its notes give both readings.
  The words allow both. The headline and the effective answer are one party either way. I had not
  pinned this kind.
- Ley 54/1985. The cell reads it as not reaching a party, and its notes give the other reading. I
  had not pinned a registration threshold. Article 5 of the Constitution sets up the one party, so
  I see no case that the other reading could govern.

## Other checks

- The provisions that only my list holds are in `review.toml`. The cell's list holds none that
  mine lacks.
- `owl review --mutants` made 1 change to the encoding, and the cases caught it.
- The cell's searches were made over 63 norms at 22fbaa7. The pin now holds one more norm,
  goc-2026-394-o60, and four more wordings. None of them names a party.

## Not checked

- Resolución 53/1986, the regulation of Ley 54/1985, and Ley 93/2001 are not in the mirror.
- Ley 54/1985 is held from a secondary source.
- The quote was compared with the mirror's text, not with the file it was taken from.
