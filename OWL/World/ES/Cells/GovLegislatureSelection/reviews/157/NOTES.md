# Spain's selection of the legislature: review 157

A dual-model reading, assigned by issue #157 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell.

This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Legislature/Selection/V1.lean`. It asks how the members of each chamber are chosen. The answer has a list of seats for the lower or only chamber and one for the upper chamber, as outcomes. Each entry is a number of seats, as an outcome of Core's size, and how they are filled, as Core's selection: by the voters, by a body, by appointment, by birth or by holding another office. Where no text fixes how many seats are filled one way, those seats are `noRule`. The topic leaves out the electoral system, seats reserved for a group, and how an appointed member is chosen in detail.
- Core's `Selection` in `OWL/Core/Selection.lean`, whose comment says that a senate elected by the regional legislatures is `indirect .regions`, and the topic's own comment, which says that an upper chamber appointed by the regional governments is `appointed .regions`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 66, 68, 69 and 141 of the Constitution and its eighth transitional provision, and articles 161, 162 and 165 of the Organic Law 5/1985 on the general electoral regime. `Local.lean` holds no fact.
- The text mirror at the pinned commit `9d06deb7375a`, whose folder `ES` holds 33 norms.

Seen before the cases, and it matters here: the reader read the cell `ES:gov.legislature.structure` for review 154, in the same session. It is by the same author, rests on the same provisions, and answers how many seats each chamber has. Its encoding, cases and notes were opened after the blind commit of that review. So the reader knew before these cases how that cell writes the seats: the Congress's as a gap for the electoral rules of 1977 until 20 June 1985 and exactly 350 after, and the Senate's as undetermined, with gaps for the norms that fix the provinces and for the Statutes of Autonomy and a fact for the population of each Comunidad Autónoma. The reader did not know how this cell writes the ways the seats are filled.

The reader also read the same author's other cells for the earlier reviews. The branch was started from `main` at `5ffa5c2` without listing `main`'s log, and the reader saw no subject line of the commit that added this cell. The cell's pull request and its description were not opened. To check the cases against stand-ins of the reader's own, the cell's `Local.lean` was built alone; the cell's `Encoding.lean` was not built or opened. The assignment gave no convention for this cell; the reader kept the one of the earlier readings, that where a law in force on a day is not in the mirror and the cell cannot know what it says, the cell's answer for those days is a gap, and the cases on those days hold for one.

The search of the mirror, in every snapshot of the 33 norms in `ES` at `9d06deb7375a`, with `git grep`, by regular expression and without regard to case:

- `Senadores? (designados?|de designaci[oó]n|reales|vitalicios|natos|por derecho propio)|designados? por el Rey|designaci[oó]n real` names eleven snapshots: article 155 of the Organic Law 5/1985 (`boe-a-1985-11672`) in two wordings and, of the Standing Orders of the Senate (`boe-a-1994-10830`), articles 1, 18 and 99 and the articles numbered 56 bis 1 and 56 bis 5. Those read are on the Senators that the Comunidades Autónomas designate, but article 99, where a President names two Senators to count votes. None names a Senator appointed by the King, for life or by right of an office.
- `elecci[oó]n directa|elegidos? directamente|elegidos por sufragio universal` names article 68 of the Constitution (`boe-a-1978-31229`), articles 166 and 199 of the Organic Law 5/1985, article 4 of the Standing Orders of the Senate and article 206 of those of the Congress, which is on elections that the Pleno itself holds.
- `designar[aá]n adem[aá]s|designan adem[aá]s|designaci[oó]n corresponder[aá]|designaci[oó]n corresponde a la Asamblea` names article 69 of the Constitution and article 165 of the Organic Law 5/1985, each in its two wordings.
- `(Diputados|Senadores),? elegidos|elecci[oó]n de (los )?(Diputados|Senadores)|se elegir[aá]n cuatro Senadores|se eligen cuatro Senadores` names 24 snapshots: of the Constitution, articles 68, 69, 146 and 151; of the Organic Law 5/1985, articles 161, 164, 165, 170, 172, 208, 214, 218, 220 and 221; article 4 of the Standing Orders of the Congress; and articles 28 and 32 of those of the Senate.

No snapshot of the Constitution or of the Organic Law 5/1985 is a marker, and the mirror's records of what its import left out list nothing for either.

These were read in full, for this review or for review 154. Of the Constitution: articles 66, 67, 68 and 141, article 69 in its two wordings, and the eighth transitional provision. Of the Organic Law 5/1985: articles 161 and 165 in their two wordings, articles 162, 164 and 166, and the repealing and final provisions. Of the Standing Orders of the Senate: article 1 in its two wordings, article 18 in its three and article 4 in the first.

These were read only in part: article 163 of the Organic Law 5/1985, at its opening, article 155 in its wording of 2011 and article 99 of the Standing Orders of the Senate, at the lines on designated Senators, article 70 of the Constitution at its opening, and article 206 of the Standing Orders of the Congress. The other provisions that the searches name were listed and not read.

The mirror's record gives the Constitution as published and in force on 29 December 1978, and the Organic Law 5/1985 as published on 20 June 1985 and in force from 21 June 1985. The days of the later wordings are the mirror's: 20 May 2026 for article 69 of the Constitution, and 3 July 2026 for articles 161 and 165 of the Organic Law 5/1985.

## Provisions found

The 18 snapshots in `review.toml`, from three norms.

- The Constitution. Article 66: the Cortes Generales are the Congress and the Senate. Article 68: from 300 to 400 Diputados, «elegidos por sufragio universal, libre, igual, directo y secreto». Article 69, in two wordings: four Senators for each province, elected by its voters; three or one for each island or group of islands; two each for Ceuta and Melilla; and those that the Comunidades Autónomas designate, one and one more for each million inhabitants, by their legislative assembly or, failing it, their highest collegiate body. The wording of 20 May 2026 changes only the islands. Article 141: the provinces. The eighth transitional provision: the chambers that approved the Constitution go on, by 15 June 1981 at the latest, and elections follow the earlier rules until the law.
- The Organic Law 5/1985. Article 161, in two wordings: the constituencies. Article 162: 350 Diputados. Article 164: a vacant seat of the Congress goes to the next candidate of the same list. Article 165, in two wordings: the Senators of each constituency, and those that the Comunidades Autónomas designate, counted by the census. Article 166: «La elección directa de los Senadores», and the substitute who fills a vacancy. The repealing provision repeals the electoral rules of 1977, which the mirror does not hold. The final provision: in force the day after its publication.
- The Standing Orders of the Senate. Article 1, in two wordings: the credentials of the elected Senators and of the designated ones. Article 4: the Senate is set up once the Senators «de elección directa» are confirmed.

## Points the text leaves open

The reader did not settle these, and wrote the cases so that they hold either way.

- Whether the designation of article 69.5 is an election by a body or an appointment. The text says «designarán» and gives the designation to the assembly of the Comunidad Autónoma, «de acuerdo con lo que establezcan los Estatutos», which the mirror does not hold. Core's comment has a senate elected by the regional legislatures as `indirect .regions`, and the topic's has one appointed by the regional governments as `appointed .regions`. The cases hold for both.
- How many Senators the voters elect. The text gives four for each province, three or one for each island, and two each for Ceuta and Melilla. Article 162 of the Organic Law 5/1985 gives the number of provinces by arithmetic, fifty. No text in the mirror says how many of them are island provinces, whose Senators are those of their islands and not four each. So the number cannot be read from the mirror, and the cases do not pin it. Nor do they say whether the cell lists those seats as one entry or as several.
- How many Senators are designated. The number moves with the population of each Comunidad Autónoma, and the mirror holds no Statute of Autonomy and no list of the Comunidades. The cases say only that it is not one exact number, where the cell gives a size.
- The days before 21 June 1985. The electoral rules of 1977 are not in the mirror. The cases on those days hold where the cell gives no seats, or no answer.
- The chambers that approved the Constitution. The eighth transitional provision keeps them in office, and the law under which they were made up is repealed by the Constitution and is not in the mirror. The case on the kinds of Senator before 21 June 1985 is on 1 January 1982, after the last day those chambers could sit, and holds where the cell lists no seats.
- The day from which Formentera has a Senator of its own: 20 May 2026, when the mirror dates the new wording of article 69 of the Constitution, or 3 July 2026, when it dates that of article 165 of the Organic Law 5/1985. The cases pin no number of Senators.
- A vacant seat goes to the next candidate of the list or to a substitute, under articles 164 and 166.2. The reader took that as part of the election by the voters, and no case turns on it.

## Cases

Twenty-two cases, written from the text alone:

- the day before the Constitution is outside the cell, and its first day inside (2);
- the lower chamber before the electoral law, where the cell lists its seats: all filled by the voters, and from 300 to 400 where the cell gives a number, on 29 December 1978 and on 20 June 1985 (2);
- the lower chamber from the electoral law: 350 seats filled by the voters and nothing else, on 21 June 1985, 1 January 2000, 20 May 2026, 3 July 2026 and at the end of 2026 (5);
- there is an upper chamber: where the cell answers on 29 December 1978, and on 21 June 1985 and at the end of 2026 (3);
- the upper chamber, where the cell lists its seats: some filled by the voters, on 21 June 1985 and at the end of 2026 (2); some filled by the Comunidades Autónomas, on 21 June 1985, 20 May 2026 and at the end of 2026 (3); none filled another way, on 1 January 1982, 21 June 1985 and at the end of 2026 (3); and the seats that the Comunidades Autónomas fill not one exact number, on 21 June 1985 and 3 July 2026 (2).

Before the encoding was opened the cases were checked against four stand-ins of the reader's own for the cell: all twenty-two hold against three that answer in ways the text allows, and thirteen fail against one made wrong on purpose.
