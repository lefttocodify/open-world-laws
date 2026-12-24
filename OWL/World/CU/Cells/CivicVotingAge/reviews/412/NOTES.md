# Cuba's voting age: review 412

A cross-read, for issue 412, by Claude Sonnet 5.6. The cell was written with Claude Opus 5.6: the
two are models of one family, so where they agree, the agreement of two models of one family is
weaker evidence than that of two families. The blind provisions and cases were written before the
review job assigned the issue.

The cases were written, and committed on the reader's machine as `683cda99`, before the encoding
was read. One failed, so that commit and the record are one.

## Read before the cases

The topic's module, `OWL/Topics/Civic/VotingAge/V1.lean`; the cell's `cell.toml` and `Local.lean`;
`OWL/World/CU/SOURCES.md`; and the texts below, from the text mirror at
2477e0fabeca69d7f32df663bd3ef98b161dd0b0. The cell's `Encoding.lean`, `Cases.lean` and
`NOTES.md`, its pull request and `main`'s log were not opened.

`cell.toml` and `Local.lean` told the reader this of the cell before the cases were written: it
covers from 10 April 2019; its author rests it on article 205 of the Constitution and articles 6
and 7 of the Ley 127/2019; and `Local` has no field, since the author gives every voter the same
age, members of the armed institutions among them. The search below was run over the whole of
Cuba's folder all the same.

## Provisions found

The Constitution, `goc-2019-406-ex5`, as worded from 10 April 2019:

- Article 205: voting is a right of citizens; Cuban men and women «mayores de dieciséis años de
  edad» exercise it, save persons whose legal capacity a court has restricted for a disability,
  persons a court has disqualified, and those who do not meet the residence requirement.
- Article 208: members of the armed institutions have the right to elect «igual que los demás
  ciudadanos».
- Article 126: the National Assembly elects the President of the Republic from among its deputies,
  so no direct election of the head of state exists.
- Article 103: the National Assembly is the only body with constituent and legislative power. With
  article 104, which makes it up of deputies whom the electors choose, this is one chamber, and no
  election of an upper chamber exists. No text read uses the word for a chamber.
- Final provision two: the Constitution comes into force, once proclaimed, on its publication.

The Ley 127/2019, `goc-2019-735-o60`, as worded from 13 July 2019:

- Article 6: Cuban citizens, members of the armed institutions among them, who have reached
  sixteen years may take part as electors in municipal and national elections and referendums.
- Article 7: to exercise the active vote a citizen must have reached sixteen, be able to exercise
  electoral rights, have resided in the country for two years before the election, be in the
  Register of Electors and show an identity document.
- Article 103: paragraph 2 lets a person under age who has reached sixteen and has no identity
  card vote with the minor's card. It sets no other age.
- Article 104: an elector missing from the list is checked at the polling station on the day and
  may be entered there.
- Final provision three: the law comes into force from the moment of its approval.

Neither text names a day by which the sixteen years must be reached, so by the topic's rule it is
the day of the vote. The closing of the Register fifteen days before the vote, in article 81.2,
is for a request to vote at another address, and article 104 lets an elector be entered on the day.

Read and set aside, since they set no voting age: article 207 of the Constitution and article 11
of the Ley 127, which give the ages to be elected; article 31 of the Decreto-Ley 224/2001, on
military registration at sixteen; articles 18 and 42 of the Penal Code, on criminal responsibility
and the loss of the vote as a penalty; articles 93, 94 and 170 of the Ley 178/2025, on adolescents
and penal law; and the Ley de Reforma Constitucional of 2025, which rewords article 127 alone.

## Searches

In Cuba's folder of the mirror at 2477e0fabeca69d7f32df663bd3ef98b161dd0b0, every norm, without
regard to case:

1. `elector|sufragio|votar|derecho al voto|comicios`, and the whole words `voto`, `votan` and
   `votantes`: the Constitution, the Ley 127 and the laws on the assemblies, the recall and the
   President, and passages of the laws on the courts, the Penal Code and others. None sets an age
   for voting beside those above.
2. `dieciséis|(16)|16 años`: the hits set aside above, and no other age for a vote.
3. `emancipad`, `matrimonio|casad|mayor de edad|menor de edad` in the Constitution and the Ley 127:
   no rule that gives a married or emancipated person another voting age.

## Cases

Ten, written from the text alone before the encoding was read: the age of sixteen on 10 April 2019,
12 and 13 July 2019 and 24 December 2026; no direct election of the head of state, on two days; no
upper chamber; the day of the vote as the day of reckoning, on two days; and 9 April 2019 as
outside what the cell covers.

After reading the encoding: nine hold, and one, on the day of reckoning on 10 April 2019, was
withdrawn. The default mutation run made six changes at four places, and the cell's and this
review's cases together caught all six. By reading, this review's cases alone would not notice the
second version's first day moving a day, since the age is sixteen on both sides.

## Classes

The answer to this reading's searches is one age for every voter.

- The topic's module names married people: no provision read gives them another age.
- The topic's module names members of the armed forces: article 208 of the Constitution and article
  6 of the Ley 127 give them the same vote as other citizens.
- Persons under age with no identity card: article 103.2 of the Ley 127 changes how they prove
  their right, not the age.

Who is left out of the vote, by article 205 of the Constitution, article 8 of the Ley 127 and
article 42 of the Penal Code, is the topic `civic.voting-exclusions`.

After reading the encoding: the branch `sixteen-for-deputies`, the general branch of both versions,
answers every class above. The cell's notes add the delegates of a municipal assembly who elect the
deputy for a vacant seat, under articles 211.1 b) and 232 of the Ley 127: they vote as delegates
and not as electors, and article 11 a) asks sixteen years of them too. No class lacks a branch.

## Mismatches

- `r412_reckoned_on_the_day_before_the_electoral_law`: withdrawn. The case read article 205 alone,
  as the topic reads a text that names no day. Article 206 leaves the register of electors to the
  law, and until 12 July 2019 that law was the Ley 72 of 1992, with Title II of the Decreto-Ley 248
  of 2007, which the first final provision of the Ley 127 repeals and the mirror does not hold.
  Either could have fixed an earlier day, so the cell's gap is right.

## Citations

The cell's twelve citations, of eleven snapshots, each quote words that are in the snapshot,
compared with runs of white space taken as one. Each supports what rests on it: articles 103 and
104 the one chamber, which is a reading of the two together; articles 125 and 126 the election of
the President by the Assembly; article 205 and articles 6 and 7 the age; article 206 the gap on the
register; and articles 78, 103 and 104 the day of the vote from 13 July 2019.

## Not checked

The quotes against the Gazette's printed pages. The law before 10 April 2019, which the mirror does
not hold: the Constitution of 1976 and the Ley 72/1992. Every wording read and cited is held from
the gazette's first publication, with any correction of errors; the publisher's record lists no
later change naming the provision, which does not show a change by a norm that does not name it.
