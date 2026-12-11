# Spain's election management body: review 133

A dual-model reading, assigned by issue #133 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell.

This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Elections/ManagementBody/V1.lean`. It asks who runs the general elections to the lower chamber and who appoints them, and answers with two outcomes: the actor that runs the elections, and the routes by which the members of an election body are chosen, each with its seats and Core's appointment. Where several share the work, the body is the one that organises. The topic leaves out the body's powers and budget, the bodies that run regional and local elections, the balance of parties among the members, the staff and the courts that hear electoral disputes. One of the four kinds of state it was tested against is a parliamentary monarchy whose central electoral board has judges of the supreme court drawn by lot and professors proposed by the parties in the lower chamber, which answers with two routes, the first with a `lot` step and a nomination that is not applicable. So the reader knew the form of that answer from the topic itself.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names the Constitution of 1978, its eighth transitional provision and its article 62 f), and articles 8, 9, 16 and 108 of the Organic Law 5/1985. The comment of `Local.lean` says that the general elections to the Congress have one electoral administration, whose central board's members come by two routes. So the reader knew these provisions, and that the cell answers with two routes of the central board, before the search.
- Core's `OWL/Core/Appointment.lean`, `Tenure.lean`, `Step.lean`, `Actor.lean`, `Count.lean` and `Outcome.lean`, and the paragraphs of `docs/core.md` headed "One shape for every appointment" and "A route's seats are an outcome".
- Zedland's cases on the same topic, `OWL/World/ZZ/Cells/GovElectionsManagementBody/Cases.lean`, for the shape of a case. Its law is invented.
- The assignment, which gave no convention of its own and set the same terms as the earlier ones. The conventions of the earlier assignments that bear on this cell: an act the text obliges a body to do is not a step; the head of state's appointment is the last step of `appoint`, and a body on whose proposal the head of state appoints is the mover of `nominate` where no text sets how it settles its proposal; and, from the assignment of review 129, a part that the Constitution leaves open while an older law the mirror does not hold was in force is undetermined with a `gap` that names that law, not `delegated`.
- The text mirror at the pinned commit `b09dbade90a1`, whose folder `ES` holds 29 norms.

Seen before the cases: the same author's cells read for reviews 64, 65, 74, 77, 79, 80, 87, 97, 103, 107, 109, 111, 115, 116, 124 and 129 earlier in the same session. The branch was started without listing `main`'s log, and the reader saw no subject line of the commit that added this cell. The cell's pull request and its description were not opened.

The search of the mirror, in every snapshot of the 29 norms in `ES` at `b09dbade90a1`: `Junta Electoral Central`, `Juntas Electorales`, `Administración electoral`, `insaculaci`, `Vocales de la Junta`, `miembros de la Junta Electoral`, `normas electorales`, `ley electoral`, `régimen electoral general`, `proceso electoral` and `Real Decreto-ley 20/1977`; and in the Organic Law 5/1985 alone, `Ministerio del Interior`, `Gobierno`, `Administración del Estado`, `Oficina del Censo Electoral`, `Real Decreto`, `inamovibles`, `Catedráticos`, `siguiente legislatura`, `proclamación de electos`, `Vocal` and `Vocales`, `mandato`, `renuncia`, `suspendid`, `Mesa del Congreso` and `sesión constitutiva`.

- `Junta Electoral Central` names forty-two provisions of the Organic Law 5/1985 (`boe-a-1985-11672`); articles 17 and 18 of the Organic Law 2/1980 on referendums (`boe-a-1980-1564`); articles 7, 8, 11 and 12 of the Organic Law 3/1984 on the popular legislative initiative; articles 350 and 551 of the Organic Law of the Judiciary (`boe-a-1985-12666`); and articles 1 and 19 of the Standing Orders of the Senate. Outside the Organic Law 5/1985 each was read at the lines that name a board. They are on what the boards do in a referendum and with the signatures of an initiative, on the lawyers who represent the central board, on vacancies and credentials in the Senate, and, in article 350 of the Organic Law of the Judiciary in its wordings of 6 December 1997 and 24 December 2000, on the judges of the Supreme Court, who may be members of the central board. None says how a member is chosen.
- `Juntas Electorales` names, beyond those, article 70 of the Constitution, which makes the members of the boards ineligible, articles 12, 13 and 19 of the Organic Law 2/1980, article 10 of the Organic Law 3/1984 and article 74 of the Organic Law of the Judiciary. `Administración electoral` names eight provisions of the Organic Law 5/1985 and article 20 of the Standing Orders of the Congress, on a Deputy's credential.
- `insaculaci` names articles 9, 10 and 11 of the Organic Law 5/1985 and nothing else. `Vocales de la Junta` names nothing. `miembros de la Junta Electoral` names article 22 of the Organic Law 5/1985, its second transitional provision and article 350 of the Organic Law of the Judiciary.
- `Real Decreto-ley 20/1977` names the repealing provision of the Organic Law 5/1985 and the first transitional provision of the Organic Law 2/1980, and nothing else. `normas electorales` names that repealing provision, article 211 of the Organic Law 5/1985 and article 71 of `boe-a-2015-11430`, on elections of workers' representatives. `ley electoral` names article 70 of the Constitution and article 19 of the Standing Orders of the Congress.
- `régimen electoral general` names article 81 of the Constitution, article 11 and the first transitional provision of the Organic Law 2/1980, and seven provisions of other norms that were listed and not read. `proceso electoral` names fourteen provisions of the Organic Law 5/1985, article 151 of the Organic Law of the Judiciary, on the judges' own elections, and six provisions of `boe-a-2015-11430`; they were listed and not read beyond article 151.
- In the Organic Law 5/1985: `Ministerio del Interior` names nothing; `Gobierno` names twenty provisions, read at the lines that name it in articles 13, 22, 42, 98 and 108 and listed in the others; `Administración del Estado` names five, read in articles 19 and 70; `Oficina del Censo Electoral` names twenty-three, read in articles 12 and 19; `Real Decreto` names nine, read in article 9 and the repealing provision; `inamovibles` names article 16 alone; `Catedráticos` articles 9 and 10; `siguiente legislatura` article 9 alone; `Mesa del Congreso` article 9 alone; `sesión constitutiva` articles 9 and 207; `suspendid` articles 16, 44 and 224; `Vocal` and `Vocales` twenty-nine provisions, `mandato` twenty and `renuncia` fourteen, read in articles 9, 10, 15, 17 and 19 and listed in the others.

These were read in full: articles 70 and 81 of the Constitution, its eighth transitional provision and its final provision; articles 8, 9 in both wordings, 12 to 20 and 22 of the Organic Law 5/1985 in their first wording, its article 19 in the wording of 2011, its article 108 in its three wordings, its article 119, its repealing and final provisions and its first two transitional provisions; article 11 and the first transitional provision of the Organic Law 2/1980. Article 62 of the Constitution was read at its letter f), article 68 at the lines that send to a law, and articles 1 and 10 of the Organic Law 5/1985 at their opening lines. The mirror's record of the Organic Law 5/1985 gives its publication on 20 June 1985 and its first day in force as 21 June 1985.

## Provisions found

`review.toml` lists twenty-nine provisions, each in the wording named there. Law text is quoted from the mirror in Castilian.

The Constitution (`boe-a-1978-31229`):

- Article 70. Its first paragraph has the electoral law set who may not be a Deputy or a Senator, among them, under f), «A los miembros de las Juntas Electorales». Its second: «La validez de las actas y credenciales de los miembros de ambas Cámaras estará sometida al control judicial, en los términos que establezca la ley electoral.» No article of the Constitution says who runs the elections or how a board's members are chosen.
- The eighth transitional provision, third paragraph: if the chambers are dissolved before a law develops articles 68 and 69, «serán de aplicación en las elecciones las normas vigentes con anterioridad», with exceptions on who may be elected, on the voting age and on article 69.3.
- Article 68: the Deputies are elected «en los términos que establezca la ley». Article 81: the laws on «el régimen electoral general» are organic.
- Article 62 f): it belongs to the King to «Expedir los decretos acordados en el Consejo de Ministros».
- The final provision, which brings the Constitution into force on the day of its publication.

The Organic Law 5/1985 on the general electoral regime (`boe-a-1985-11672`):

- Article 8. «La Administración electoral tiene por finalidad garantizar en los términos de la presente Ley la transparencia y objetividad del proceso electoral y del principio de igualdad.» «Integran la Administración Electoral las Juntas Electorales, Central, Provincial, de Zona y, en su caso, de Comunidad Autónoma, así como las Mesas Electorales.»
- Article 9, wording of 21 June 1985. «La Junta Electoral Central es un órgano permanente y está compuesta por: a) Ocho Vocales Magistrados del Tribunal Supremo, designados mediante insaculación por el Consejo General del Poder Judicial. b) Cinco Vocales Catedráticos de Derecho, en activo, designados a propuesta conjunta de los partidos, federaciones, coaliciones o agrupaciones de electores con representación en el Congreso de los Diputados.» Its second paragraph: «Las designaciones a que se refiere el número anterior deben realizarse en los noventa días siguientes a la sesión constitutiva del Congreso de los Diputados. Cuando la propuesta de las personas previstas en el apartado 1.b) no tenga lugar en dicho plazo, la Mesa del Congreso de los Diputados, oídos los grupos políticos presentes en la Cámara, procede a su designación, en consideración a la representación existente en la misma.» Its third: «Los Vocales designados serán nombrados por Real Decreto y continuarán en su mandato hasta la toma de posesión de la nueva Junta Electoral Central, al inicio de la siguiente legislatura.» Its fourth has the members elect the president and the vice-president from among those of judicial origin, and its fifth makes the Secretary General of the Congress the board's secretary.
- Article 9, wording of 15 March 1991. Its paragraph 1 b) reads «Cinco Vocales Catedráticos de Derecho o de Ciencias Políticas y de Sociología, en activo», and a new fifth paragraph gives the president exclusive dedication during an election. The rest is as before.
- Article 12: the director of the electoral census office and the boards' secretaries take part «con voz y sin voto». Article 13: the Cortes Generales give the central board its means, and the Government and the town councils give the other boards theirs. Article 18: a meeting of the central board needs seven of its members.
- Article 16: «Los miembros de las Juntas Electorales son inamovibles.» «Sólo podrán ser suspendidos por delitos o faltas electorales, previo expediente abierto por la Junta Superior mediante el acuerdo de la mayoría absoluta de sus componentes, sin perjuicio del procedimiento judicial correspondiente.» «En las mismas condiciones la Junta Central es competente para acordar la suspensión de sus propios miembros.»
- Article 17: in the cases of articles 14 and 16, and of a resignation that is justified and accepted by the president, the members are replaced, the members and presidents «por los mismos procedimientos previstos para su designación».
- Article 19, in its wordings of 21 June 1985 and 30 January 2011: what the central board does beyond what the law gives it elsewhere. In the wording of 2011 it directs and supervises the electoral census office and gives the provincial boards binding instructions.
- Article 108, in its three wordings: the board that holds the general count proclaims those elected, and the central board publishes the general results in the official gazette.
- Article 119: «Los plazos a los que se refiere esta Ley son improrrogables y se entienden referidos, siempre, en días naturales.»
- Article 1: the law applies to the elections of Deputies and Senators. Article 10: the provincial board, of three judges drawn by lot and two members whom the central board names.
- The repealing provision: «Quedan derogados el Real Decreto-ley 20/1977, de 18 de marzo, sobre normas electorales», with three other laws. The final provision brings the law into force the day after its publication. The second transitional provision: the first designation of the central board's members is made, by article 9, within ninety days of that day.

The Organic Law 2/1980 on referendums (`boe-a-1980-1564`):

- Article 11 puts a referendum under the general electoral regime. The first transitional provision: «En tanto no se promulgue la Ley Orgánica reguladora del régimen electoral general, se entenderá aplicable el Real Decreto-ley 20/1977, de 18 de marzo, y sus normas de desarrollo vigentes o que se aprueben con posterioridad.»

The Organic Law of the Judiciary (`boe-a-1985-12666`):

- Article 350.3, in its wordings of 6 December 1997 and 24 December 2000: the judges of the Supreme Court may serve outside it as «miembros de la Junta Electoral Central», among few other functions.

Read and not listed: articles 14, 15, 20 and 22 of the Organic Law 5/1985, on the provincial and zone boards, on consultations and on the members' allowances; its first transitional provision; and the lines of the other norms named above.

No text in the mirror is the Royal Decree-law 20/1977 or a rule made under it.

## Points the text leaves open

- The time before 21 June 1985. The Constitution names the electoral boards only to make their members ineligible, and does not say who runs the elections or how a member is chosen. Its eighth transitional provision keeps the earlier rules for the elections, the Organic Law 2/1980 says that the Royal Decree-law 20/1977 applies until the organic law, and the Organic Law 5/1985 repeals it. The mirror does not hold it. By the convention given with review 129, a part that the Constitution leaves open while an older law the mirror does not hold was in force is a gap that names that law. The cases take both parts of the answer as such gaps until 20 June 1985, and hold whether the gap is written on the whole answer or on each part.
- Who runs the elections under the Organic Law 5/1985. The electoral administration is the boards and the polling stations; the boards approve the ballots' model, hold the general count, proclaim those elected and publish the results, and the central board directs the others. The Government gives the lower boards their means and gives the provisional results, and the State's administration sees that ballots are there. The topic's own example of a central electoral board answers with an election body, and the cases take it so.
- Which board's members the routes are. Article 8 names four kinds of board and the polling stations. The central board alone is permanent and national, and the topic's example is the central board. The cases take the routes as its two, of eight seats and of five, and no route for the provincial or zone boards, the secretary or the director of the census office, who have no vote.
- The Royal Decree of article 9.3. A Royal Decree is the King's act under article 62 f) of the Constitution, agreed in the Council of Ministers. The cases take the King's decision as a step of each route, and hold with or without a step of the Council of Ministers before it.
- The ninety days of article 9.2. Whether they are a step, in which unit, and what follows their lapse for the eight judges, the text does not say in terms; article 119 counts the law's periods in calendar days. The cases hold with or without a deadline of ninety days, in either unit.
- Who designates the five professors once the parties propose. The text says «designados a propuesta conjunta» and names a designating body, the Bureau of the Congress, only when no proposal comes in time. That is a later round, which the rules for appointments leave out. The cases take the parties as the only movers and no step but the decree's.
- The mandate. No length of time is written. A new board is designated after each constitutive session of the Congress and the members stay until it takes office. The cases take a tenure with no length that ends with another's term, the Congress's or the legislature's, and do not choose between the two.
- Serving again. No text speaks of it, and the cases take no limit.
- Removal. The members «son inamovibles» and may only be suspended, for electoral offences, by the central board's absolute majority for its own members; article 17 has a suspended member replaced. Whether that suspension is a removal for cause, the text does not say in terms. The case holds for no way to remove and for one way for cause by the central board's own vote or decision, and so says only that no one removes a member for any reason.
- The first board. The second transitional provision gives ninety days from 21 June 1985 for the first designation. Who sat until then is the old law's, and no case speaks of it.
- The wording of 15 March 1991. Who may be designated is not a part of the answer. One case says that the answer that day is the answer of the day before.

## Cases

Twenty-four cases, written from the text alone and committed with the provisions before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. Each case pins one point, on one day. Every case's name opens with `r133_`, so that none can be the name of one of the cell's own cases.

- The day before the Constitution was published is outside the cell's coverage.
- The Constitution alone, four cases: on 29 December 1978 who runs the elections is a gap, and so are the routes; and on 20 June 1985 each still is.
- The Organic Law 5/1985 on its first day, fifteen cases: an election body runs the elections; the routes are of eight seats and of five; for the eight judges, no one puts the names forward, the General Council of the Judiciary holds the draw, the King's decree appoints, and no step is a vote or an election; for the five professors, only the parties put the names forward, the King's decree appoints, and no step is a lot, a vote or an election; no one confirms a member; the mandate has no length in time; it ends with the Congress's term or the legislature's; no limit on serving again; no age; and no one removes a member for any reason.
- The wording of 15 March 1991 changes no part of the answer.
- In 2026, three cases: an election body runs the elections; the routes are of eight seats and of five; and the answer is that of 21 June 1985.

No case says that the answer leaves nothing open, and none looks at the name of a branch or at the words of a gap.

## After the encoding was read

All twenty-four cases hold, and they are in `Cases.lean` as they were committed before the encoding was read, in the commit before the one that records the review. Nothing in the cases changed after the encoding was read.

## Mismatches

None.

The cell has three versions. Until 20 June 1985 the whole answer is undetermined, with one gap that names the Royal Decree-law 20/1977. From 21 June 1985 an election body runs the elections and the routes are two, those of the central board: eight seats whose holders no one puts forward, drawn by lot by the General Council of the Judiciary and then appointed by the King's decision; and five seats whose holders only the parties put forward, appointed by the King's decision. On both routes no step confirms, the tenure has no length and ends with the lower chamber's, with no limit, and the list of ways to remove is empty. From 15 March 1991 the answer is the same, and the version cites the second wording of article 9. The reader's cases expected the same: the gap on the whole answer is one of the two places the cases allow for it, the tenure's end is the first of the two actors the cases allow, and the empty list of removals is the first of the three forms the cases allow.

On the points the reader's notes left open, the cell's notes come to the same view on the time before 21 June 1985, on who runs the elections and the parts that the Government and others have, on which board's members the routes are, on the Royal Decree as the King's act, on the Bureau of the Congress as a later round, on the mandate and its end, on serving again, on the first board, on the secretary and the director of the census office, and on the wording of 15 March 1991. The cell writes no step for the ninety days of article 9.2 and none for the Council of Ministers.

One point the reader's notes left open is settled in the cell by a reading, and no convention given to the reader covers it. It makes no case fail, and the reader does not settle it:

- Removal. The cell's list of ways to remove a member is empty, on article 16.1, «Los miembros de las Juntas Electorales son inamovibles.» Article 16.2 and 16.3 let the central board suspend one of its own members for electoral offences, by the absolute majority of its members, and article 17 has a suspended member replaced by the procedure of the designation. The cell's notes give all three and say that the cell reads the text by its words: the text calls the members irremovable and calls what it allows a suspension, and it says nothing on whether the member comes back. Whether a suspension for a stated cause that is followed by a replacement is a way to remove for cause, the text does not say in terms. The reader's case holds for the empty list and for one way for cause by the board's own vote or decision.

It goes to the coordinator with this review.

## Provisions that only one side found

The cell cites thirteen quotes from eight snapshots: the eighth transitional provision and article 62 of the Constitution; and, of the Organic Law 5/1985, article 8, article 9 in both wordings, article 16, and article 108 in the wordings of 21 June 1985 and 15 March 1991. The reader listed all eight. The reader alone listed twenty-one more, and `review.toml` says of each why it bears on the rule or does not: articles 68, 70 and 81 of the Constitution and its final provision; of the Organic Law 5/1985, articles 1, 10, 12, 13, 17 and 18, article 19 in two wordings, article 108 in the wording of 2011, article 119, and the repealing, final and second transitional provisions; article 11 and the first transitional provision of the Organic Law 2/1980; and article 350 of the Organic Law of the Judiciary in two wordings.

The cell's notes say what most of them say and come to the same view. They do not name article 68 of the Constitution or its final provision, or articles 1 and 119 of the Organic Law 5/1985; none of the four changes a part of the answer. No provision that the cell cites is missing from the reader's list.

The cell's notes also read what the reader did not list: articles 11, 24, 26, 29, 71, 84, 95, 103 and 173 of the Organic Law 5/1985, on the zone boards, the polling stations, the census office, the ballots, the vote and the general count; article 12 of the Organic Law 2/1980; and article 25, then 24, of the Government Act, on the form of a Royal Decree. The reader read article 12 of the Organic Law 2/1980 at the lines that name a board before the cases, and the others not at all before the cases. Read for this review, article 173 has the sentence the cell's notes quote, and the sentence they quote from the Government Act is in its article 25 in the wording of 18 December 1997 and in its article 24 in the wording of 2 October 2016.

## Citations

Each of the cell's thirteen quotes was searched for, whole, in its snapshot at the pinned commit `b09dbade90a1`. Eleven are there once as written. Two, `l9judges` and `l9judgesy1991`, are there once when a run of white space is read as one space: each runs from the opening line of article 9.1 into its letter a), which the snapshots set in paragraphs of their own.

- `t8`: the opening of the third paragraph of the eighth transitional provision of the Constitution. It supports that the earlier rules applied to the elections.
- `a62`: letter f) of article 62 of the Constitution. It supports that a Royal Decree is the King's act.
- `l8` and `l8members`: article 8.1 and 8.2. They support that an election body runs the elections, and that the boards and the polling stations make it up.
- `l108` and `l108y1991`: the sentence by which the central board publishes the general results, paragraph 4 in the wording of 21 June 1985 and paragraph 6 in that of 15 March 1991. It is once in the wording of 30 January 2011 too, so that wording needs no version.
- `l9judges` and `l9judgesy1991`: the opening of article 9.1 with its letter a), the same words in each wording. They support the eight seats and the draw by the General Council of the Judiciary.
- `l9professors` and `l9professorsy1991`: letter b) of article 9.1 in each wording. They support the five seats and the parties' joint proposal. Neither is in the other wording, which is why the cell has a version from 15 March 1991.
- `l9decree` and `l9decreey1991`: article 9.3, the same words in each wording. They support the Royal Decree and the mandate's end.
- `l16`: article 16.1. It supports the empty list of removals.

The five searches that the cell's notes report were run again at `b09dbade90a1`. The first names the nine provisions the notes list. The second names twenty-seven provisions, article 16 among them; the reader read articles 13 and 16 of them, and did not read the others to see that none is on the boards' members. The third names, outside the Organic Law 5/1985, the provisions the notes list, with articles 74, 151, 350, 551 and 576 of the Organic Law of the Judiciary. The fourth names the two provisions the notes list. In the fifth, `Ministerio del Interior` names nothing, `Gobiernos Civiles` names articles 6 and 71, and `el Gobierno` and `al Gobierno` name sixteen provisions, articles 13, 22, 42 and 98 among them.

## The mutation check

`owl review --mutants` found seven places to change and made eight changes. All eight were caught:

- the eight seats of the judges, one up, in the second version and in the third, and one down in the second: caught, three times;
- the five seats of the professors, one up, in the second version and in the third: caught, twice;
- the first day of each of the three versions, one day later: caught, three times.

The check runs the cell's cases and this review's against each change.

This review's cases alone were then run against copies of the encoding in a folder outside the checkout, each with one change, the same eight. They notice six. They do not notice two:

- The cell's first day one day later. On 29 December 1978 the reader's two cases hold for a gap on the whole answer, and a day outside the cell's coverage answers with a gap on the whole answer too. A case that says that 29 December 1978 is not outside the cell's coverage would have caught it.
- The first day of the third version one day later. The answer does not change on 15 March 1991, so no case on the answer can tell the two versions apart; a case that names the citation of the wording of 1991 on that day can, and the cell's own cases notice the change, since the check caught it.

## Not checked

- The quotes against the official editions of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The days the Organic Law 5/1985 and its wording of 1991 came into force. The mirror's record gives 21 June 1985, which fits the law's final provision and the day of publication the record gives, and the snapshot of the second wording of article 9 is dated 15 March 1991. The cell's notes say the same.
- The Royal Decree-law 20/1977 and the rules made under it. The mirror does not hold them, so who ran the elections and how the members of the boards were chosen before 21 June 1985 could not be read.
- Whether the suspension of article 16.2 and 16.3, with the replacement of article 17, is a way to remove a member for cause. The text does not say in terms, and the reader does not settle it.
- Whether the Council of Ministers' agreement of the decree is a step. Article 62 f) of the Constitution speaks of decrees agreed in the Council of Ministers; the cell writes the King's decision alone, as the rules for appointments have it, and the reader's cases hold either way.
- The twenty-five provisions that the cell's second search names beyond articles 13 and 16, and the hits of the reader's searches beyond the provisions named above.
- That the mirror's chain of wordings of each provision is complete.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Fable 5.2, from the same account: two models of one family, which is the weaker case of a dual-model reading. The reader knew the cited articles from `cell.toml`, that the cell answers with two routes of the central board from the comment of `Local.lean`, and the form of that answer from the topic's own example.
