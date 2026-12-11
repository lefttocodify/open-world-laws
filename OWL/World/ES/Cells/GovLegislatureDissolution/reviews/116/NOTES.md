# Spain's dissolution of the legislature: review 116

A dual-model reading, assigned by issue #116 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell. It is the second reading of the cell as corrected in laws #113. The same reader, the same model in the same session, wrote review 74 of the cell before that correction, so the same model family wrote both reviews, and this one is not a reading by a fresh pair of eyes. The folder `reviews/74/` was not opened for this reading, before the cases or after them; what the reader still held of review 74 when this one began is that it was written and merged.

This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Legislature/Dissolution/V1.lean`. It asks for two things about the lower chamber: each way it may be dissolved, as steps in order with a ground, `discretion` where the actor may dissolve for any reason and `stated` where only on a ground the text states, the chamber's own vote to dissolve itself among the ways; and the bars, the periods and conditions in which no dissolution may happen. A dissolution by the head of state on the head of government's proposal is an `initiative` and a `decision`. The ways and the bars each compare as a set. The topic leaves out upper chambers, the date of the new election, who governs until it, and whether the standing committee sits on.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 62, 99, 115, 116 and 168 of the Constitution, article 147 of the Standing Orders of the Congress of 1982, article 158 of the Standing Orders of the Senate of 1994 and article 21 of the Government Act of 1997. `Local.lean` has no fact, and its comment says that the texts list every way and every bar whatever the circumstances. So the reader knew these provisions before the search.
- Core's `OWL/Core/Step.lean`, `Vote.lean`, `Actor.lean`, `Duration.lean` and `Same.lean`, for the forms of a step, a threshold and a period.
- Zedland's cases on the same topic, `OWL/World/ZZ/Cells/GovLegislatureDissolution/Cases.lean`, for the shape of a case. Its law is invented.
- The assignment, which said that the cell was corrected in laws #113 with a fourth bar from 18 December 1997 and new citations, and asked for the provisions and the cases from the mirror again. So the reader knew before the cases that the corrected cell has four bars from that day.
- The conventions of the earlier assignments that bear on this cell: an act the text obliges a body to do is not a step; the lower chamber's vote comes first where the text fixes no order; and, from the answer to review 111, a majority that the Constitution states as a fraction above one half for a chamber, with no base, is of all that chamber's members.
- The text mirror at the pinned commit `a23bcefb8931`, whose folder `ES` holds 28 norms.

Seen before the cases: the same author's cells read for reviews 64, 65, 74, 77, 79, 80, 87, 97, 103, 107, 109, 111 and 115 earlier in the same session, this cell among them in its form before the correction. The subject line of the commit that corrected the cell, which says that it adds the acting President's bar, was shown by the session's own start-up listing of recent commits; nothing more of its message was read. Full builds run for the later reviews compiled this cell's modules, and the reader saw no content of the cell in their logs. The branch was started without listing `main`'s log. Pull request #113 and its description were not opened.

The search of the mirror, in every snapshot of the 28 norms in `ES` at `a23bcefb8931`: `disolución`, `disolver`, `disuelt`, `disolverá`, `moción de censura`, `en funciones`, `expiración del mandato` and `decreto de disolución`.

- `disolución`, `disolver` and `disuelt` name, on the Cortes Generales or one of their chambers: articles 62, 64, 68, 69, 78, 99, 115, 116 and 168 of the Constitution and its eighth transitional provision; articles 22, 57, 147, 165, 172 and 207 of the Standing Orders of the Congress (`boe-a-1982-5196`); articles 18, 23, 45, 46, 48 and 158 of the Standing Orders of the Senate (`boe-a-1994-10830`) and their first additional provision; articles 42 and 167 of the electoral law (`boe-a-1985-11672`); articles 2 and 21 of the Government Act (`boe-a-1997-25336`); article 14 of the organic law on the popular legislative initiative (`boe-a-1984-7249`); and article 11 of the organic law on the Defensor del Pueblo (`boe-a-1981-10325`). Of these, the ones that say who dissolves, on what ground or when not are articles 62, 64, 99, 115, 116 and 168 of the Constitution and its eighth transitional provision, articles 147 and 172 of the Standing Orders of the Congress, article 158 of the Standing Orders of the Senate, articles 42 and 167 of the electoral law and articles 2 and 21 of the Government Act. The others are on what follows a dissolution: the members' terms, the standing committees, pending business and the Defensor's work.
- In those seven norms the other lines the three words name are on associations, marriage, provisional regional bodies, parliamentary groups and committees, local corporations and parties. Their hits in the Civil Code, the Organic Law of the Judiciary, the Criminal Code, the organic law on parties and four other norms were listed by article and not read; `disuelt` also names article 22 of the Organic Law 4/1981, read for review 115, on meetings.
- `disolverá` names article 99 of the Constitution and one article of the Organic Law of the Judiciary.
- `moción de censura` names articles 113, 114 and 115 of the Constitution, articles 85 and 175 to 179 of the Standing Orders of the Congress, and four articles of the electoral law, numbered 197, 197 bis, 201 and 207, which were not read.
- `en funciones` names article 101 of the Constitution and articles 16 and 21 of the Government Act; its hits in six other norms were listed and not read.
- `expiración del mandato` names article 57 of the Standing Orders of the Congress, article 42 of the electoral law and two articles of the Organic Law of the Judiciary.
- `decreto de disolución` names article 115 of the Constitution, articles 147 and 172 of the Standing Orders of the Congress and article 167 of the electoral law.

These were read in full: articles 62, 64, 68, 99, 101, 113, 114, 115, 116 and 168 of the Constitution and its eighth transitional provision; articles 147, 170 to 172 and 175 to 177 and 179 of the Standing Orders of the Congress, with both wordings of articles 147 and 172; article 158 of the Standing Orders of the Senate in both its wordings; articles 2 and 21 of the Government Act, each in its only wording; article 167 of the electoral law and the three wordings of its article 42 down to their third paragraph. The other provisions named above were read at the lines the searches named.

## Provisions found

Of the Constitution, in the wording in force from 29 December 1978, in Castilian. The mirror holds no other wording of any of them.

- Article 115.1: «El Presidente del Gobierno, previa deliberación del Consejo de Ministros, y bajo su exclusiva responsabilidad, podrá proponer la disolución del Congreso, del Senado o de las Cortes Generales, que será decretada por el Rey. El decreto de disolución fijará la fecha de las elecciones.» The way at discretion: the President's proposal and the King's decree. The text states no ground.
- Article 115.2: «La propuesta de disolución no podrá presentarse cuando esté en trámite una moción de censura.» Article 115.3: «No procederá nueva disolución antes de que transcurra un año desde la anterior, salvo lo dispuesto en el artículo 99, apartado 5.» Two bars.
- Article 116.5: «No podrá procederse a la disolución del Congreso mientras estén declarados algunos de los estados comprendidos en el presente artículo». A third bar, for the states of alarm, exception and siege.
- Article 99.5: «Si transcurrido el plazo de dos meses, a partir de la primera votación de investidura, ningún candidato hubiere obtenido la confianza del Congreso, el Rey disolverá ambas Cámaras y convocará nuevas elecciones con el refrendo del Presidente del Congreso.» A way on a stated ground, with no proposal of the President of the Government.
- Article 168.1: «Cuando se propusiere la revisión total de la Constitución o una parcial que afecte al Título preliminar, al Capítulo segundo, Sección primera del Título I, o al Título II, se procederá a la aprobación del principio por mayoría de dos tercios de cada Cámara, y a la disolución inmediata de las Cortes.» A way on a stated ground, after a vote of each chamber.
- Article 62 b): it belongs to the King to «Convocar y disolver las Cortes Generales y convocar elecciones en los términos previstos en la Constitución». Article 64.1: «Los actos del Rey serán refrendados por el Presidente del Gobierno y, en su caso, por los Ministros competentes. La propuesta y el nombramiento del Presidente del Gobierno, y la disolución prevista en el artículo 99, serán refrendados por el Presidente del Congreso.»
- Article 68.4: «El Congreso es elegido por cuatro años. El mandato de los Diputados termina cuatro años después de su elección o el día de la disolución de la Cámara.» The end of the four years is not a dissolution.
- Article 113, on the motion of censure, which at least a tenth of the Deputies propose and which is voted no sooner than five days after it is presented. Article 101.2: «El Gobierno cesante continuará en funciones hasta la toma de posesión del nuevo Gobierno.»
- The eighth transitional provision: after the Constitution's promulgation a period of thirty days opened in which the President of the Government then in office «podrá optar por utilizar la facultad que le reconoce el artículo 115» or resign, and the term of the chambers that approved the Constitution was not to go beyond 15 June 1981. A rule for the first weeks, which adds no way.
- The final provision: the Constitution comes into force on the day of its publication, 29 December 1978 in the mirror's record, which is the cell's first day in `cell.toml`.

Of the Standing Orders of the Congress, in force from 24 February 1982 by their first final provision and the mirror's record:

- Article 147.2, in the first wording: «Si votan a favor del principio de revisión las dos terceras partes de los miembros de la Cámara, el Presidente del Congreso lo comunicará al del Senado.» Article 147.3: «Si en esta Cámara recibiera también la mayoría de las dos terceras partes de los Senadores, el Presidente del Congreso lo comunicará al del Gobierno para que someta a la sanción del Rey el Real Decreto de disolución de las Cortes Generales.» The wording of 31 July 2025 changes the names of the presidents, of the King and of the senators and the form of one reference, and keeps «las dos terceras partes de los miembros de la Cámara».
- Article 172.2, in the first wording: «Si transcurrieren dos meses a partir de la primera votación de investidura y ningún candidato propuesto hubiere obtenido la confianza del Congreso, el Presidente de la Cámara someterá a la firma del Rey el Decreto de disolución de las Cortes Generales y de convocatoria de elecciones y lo comunicará al Presidente del Senado.» The wording of 31 July 2025 changes names alone.
- Article 176.1, in both wordings: the Bureau, once it has checked the motion of censure, «la admitirá a trámite».

Of the Standing Orders of the Senate, which the mirror holds from 10 May 1994:

- Article 158.3, in both wordings: «La aprobación del principio de reforma constitucional requerirá el voto favorable de dos tercios del número de Senadores. Si se obtuviere esta mayoría, el Presidente del Senado lo comunicará al del Congreso para que, si en esta Cámara se hubiese alcanzado el mismo resultado, se disponga la disolución de las Cortes Generales.» The final provision puts the text in force the day after its publication in the Senate's bulletin.

Of the Government Act, which the mirror holds in one wording of each article, from 18 December 1997:

- Article 21.4: «El Presidente del Gobierno en funciones no podrá ejercer las siguientes facultades», the first of them, a), «Proponer al Rey la disolución de alguna de las Cámaras, o de las Cortes Generales.» A bar on the way of article 115, from that day.
- Article 2.2 c): it belongs to the President of the Government to «Proponer al Rey, previa deliberación del Consejo de Ministros, la disolución del Congreso, del Senado o de las Cortes Generales.» It restates article 115.1.

Of the electoral law, from 21 June 1985:

- Article 167.3: «En caso de disolución anticipada del Congreso de los Diputados, del Senado o de las Cortes Generales, el Decreto de disolución contendrá la convocatoria de nuevas elecciones a la Cámara o Cámaras disueltas.» Article 167.4: «El Presidente del Congreso de los Diputados refrenda el Decreto de disolución de las Cortes Generales y de convocatoria de nuevas elecciones en el supuesto previsto en el artículo 99.5 de la Constitución.»
- Article 42, in its three wordings, of 21 June 1985, 15 March 1991 and 31 March 1994, on when the decrees that call elections are issued. From 15 March 1991 it speaks of the President of the Government's «facultad de disolución anticipada expresamente prevista en el ordenamiento jurídico». It gives no way and no bar.

Read and not listed: articles 69, 78 and 114 of the Constitution; articles 22, 57, 165, 170, 171, 175, 177, 179 and 207 of the Standing Orders of the Congress; and the other provisions on what follows a dissolution.

## Points the text leaves open

- Whether the deliberation of the Council of Ministers is a step. Article 115.1 has the President propose «previa deliberación del Consejo de Ministros, y bajo su exclusiva responsabilidad». The cases hold for the proposal and the decree alone and for the same with the deliberation as a consultation before them.
- Whether the King's decree is a step. Article 115.1 says that the dissolution «será decretada por el Rey», and article 99.5 that «el Rey disolverá». By the convention on acts the text obliges, neither would be a step; the topic's guide writes a dissolution by the head of state on the head of government's proposal as an initiative and a decision, and a way needs one step at least. The cases take the King's act as a decision in both ways.
- The other acts around the King's in the way of article 99.5: the two months, the countersignature of the President of the Congress, and, from 24 February 1982, his putting the decree to the King's signature under article 172.2 of the Standing Orders. The case on that way asks for a stated ground, the King's act, no proposal of the President of the Government and no vote by two thirds, and pins nothing else.
- The way of article 168.1. The text has two votes and then «la disolución inmediata de las Cortes». Whether the King's decree, which article 147.3 of the Standing Orders of the Congress names, is a step of it, and in what order the chambers vote, the cases do not pin: they ask for a stated ground and a vote of each chamber by two thirds of all its members, with or without a quorum beside it. The base of the two thirds is all the members by the convention named above, and the two Standing Orders say so in terms from 1982 and 1994.
- Which ways each bar binds. Article 115.2 bars the proposal, article 115.3 bars a new dissolution «salvo lo dispuesto en el artículo 99, apartado 5», article 116.5 bars any dissolution of the Congress, and article 21.4 a) of the Government Act bars the acting President's proposal. The topic's answer has one list of bars for every way, so the cases ask only that each bar is in the list.
- When a motion of censure is in train. Article 115.2 says «cuando esté en trámite», and article 176.1 of the Standing Orders has the Bureau admit it; no text in the mirror says from what moment to what moment. The cases take Core's bar for a pending motion.
- The states of article 116.5. The bar reaches the three states, the state of alarm among them. The cases take Core's bar for a state of emergency.
- The name of the fourth bar. Core has no bar for an acting head of government, so it is an `other` in words the reader cannot know. The cases say only that from 18 December 1997 one bar is none of the Constitution's three, and that before that day every bar is one of them.
- The time before 18 December 1997. Article 101.2 of the Constitution keeps a Government that has ceased in office until the new one takes over and says nothing of what it may not do. No text in the mirror in force before the Government Act bars an acting President's proposal.
- The Senate. Articles 115.1 and 99.5 reach the Senate too, and the topic leaves upper chambers out.

## Cases

Twenty-one cases, written from the text alone and committed with the provisions before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. Each case pins one point on one day.

- The President's way, three cases: the proposal and the King's decree for any reason, with or without the deliberation, on 29 December 1978 and in December 2026; and in 2026 no way with the President's proposal is on a stated ground.
- The failed investiture, two cases: a way on a stated ground with the King's act and without the proposal, on the first day and in 2026.
- The revision, four cases: a way on a stated ground with a vote of each chamber by two thirds of all its members, on the first day, on 24 February 1982, on 10 May 1994 and in 2026.
- In 2026 every way is one of those three.
- The Constitution's bars, six cases: in 2026 the pending motion of censure, the year after the last dissolution, which is not a year after an election, and the declared state; on the first day all three, and no bar but them.
- The acting President's bar, three cases: on 17 December 1997 every bar is still one of the Constitution's three; on 18 December 1997 and in 2026 one bar is none of them.
- The Government Act changes no way: the ways on 18 December 1997 are those of the day before.
- The day before the Constitution was published is outside the cell's coverage.

No case says that the answer leaves nothing open, and none looks at the name of a branch or of the fourth bar.

## After the encoding was read

All twenty-one cases hold, and they are in `Cases.lean` as they were written. Nothing in the cases changed after the encoding was read.

## Mismatches

None.

The cell answers, in each of its four versions, three ways: for any reason, the deliberation of the Council of Ministers as a consultation, the President of the Government's proposal and the King's decision; on a stated ground, the King's decision alone, for the failed investiture; and on a stated ground, a vote of the Congress and a vote of the Senate, each by at least two thirds of all its members, then the King's decision, for the revision. Its bars are the pending motion of censure, the year after the last dissolution and the state of emergency, and from 18 December 1997 a fourth, `other "Presidente del Gobierno en funciones"`. The versions before that day differ in their citations alone. The reader's cases expected the same.

On the points the reader's notes left open, the cell's notes come to the same view on the King's act as a decision in each way, on the acts around it that the text obliges, on the base of the two thirds before each chamber's Standing Orders, on the Congress voting first, on the bars as one list that does not say which way each shuts, and on the time before the Government Act. The cell writes the deliberation as a consultation, so the cases on the President's way hold on their second form; it writes no quorum beside the two thirds, so the cases on the revision hold on their first.

Nothing was found for a person beyond what the cell's own notes leave to one.

## Provisions that only one side found

The cell cites ten quotes from eight snapshots: articles 62, 99, 115, 116 and 168 of the Constitution, article 147 of the Standing Orders of the Congress in its wording of 1982, article 158 of the Standing Orders of the Senate in its wording of 1994 and article 21 of the Government Act. The reader listed all eight. The reader alone listed nineteen more, and `review.toml` says of each why it bears on the rule or does not: articles 64, 68, 101 and 113 of the Constitution, its eighth transitional provision and its final provision; articles 172 and 176 of the Standing Orders of the Congress in both their wordings, their first final provision and the wording of 2025 of article 147; the wording of 2025 of article 158 of the Standing Orders of the Senate and their final provision; article 2 of the Government Act; and article 167 of the electoral law with the three wordings of its article 42.

The cell's notes say what each of them says and come to the same view, but for three that they do not name and the answer does not need: article 113 of the Constitution and article 176 of the Standing Orders of the Congress, on the motion of censure, and the first final provision of the Standing Orders of the Congress. No provision that the cell cites is missing from the reader's list.

The cell's notes also read what the reader did not list: articles 2, 22, 32, 69, 78 and 169 of the Constitution and its seventh transitional provision; the repealing provision of the Standing Orders of the Congress and their articles 22, 27, 50, 57, 165 and 207; articles 18, 23, 27, 45, 46, 48, 56, 152 and 153 of the Standing Orders of the Senate and their first additional provision; articles 44 and 183 of the electoral law; and the hits of their searches in the other norms, some of which the reader read at the lines the searches named and did not list.

## Citations

Each of the cell's ten quotes was searched for, whole, in its snapshot at the pinned commit `a23bcefb8931`. Nine are there once as written. The tenth, `gov21`, is there once when a run of white space is read as one space: it runs from the head of article 21.4 into its letter a), which the snapshot sets in two paragraphs.

- `a115`: the first sentence of article 115.1 of the Constitution. It supports the deliberation, the proposal, the King's decree and the lack of a stated ground.
- `a99`: article 99.5, whole. It supports the way of the failed investiture and its ground.
- `a168`: article 168.1, whole. It supports the two votes and the dissolution that follows, and says nothing of what the two thirds are a share of.
- `a62`: article 62 b), whole. It supports the King's act in the way of the revision.
- `a115motion` and `a115year`: articles 115.2 and 115.3, each whole. They support the first two bars.
- `a116`: the first clause of article 116.5. It supports the third bar.
- `rc147`: the opening of the second sentence of article 147.2 of the Standing Orders of the Congress in its wording of 24 February 1982. It supports that the Congress's two thirds are of its members. Its words are once in the wording of 31 July 2025, so the cell needs no later version, as its notes say.
- `rs158`: the first sentence of article 158.3 of the Standing Orders of the Senate in its wording of 10 May 1994. It supports that the Senate's two thirds are of the number of senators. Its words are once in the wording of 15 November 2025.
- `gov21`: the head of article 21.4 of the Government Act and its letter a). It supports the fourth bar.

The searches that the cell's notes report were run again at `a23bcefb8931` in all 28 norms. `disol` and `disuel` name, in the Constitution, the two Standing Orders, the Government Act, the electoral law and the organic laws on the Defensor del Pueblo, the popular legislative initiative and the states of alarm, exception and siege, the provisions the notes list. `principio de revisión`, `principio de reforma`, `dos tercios` and `dos terceras partes` name the provisions the notes list, and `en funciones` names article 101 of the Constitution and articles 16 and 21 of the Government Act among its hits. The hits of `disol` and `disuel` in the nine other norms the notes name, and the other hits of `en funciones` and of the two thirds, were counted by norm or listed by article and not read one by one.

## The mutation check

`owl review --mutants` found seven places to change and made eight changes, since the share of two thirds is changed both ways. All eight were caught:

- the two thirds, numerator one up and one down: caught, twice;
- the year after the last dissolution, one up, in the bars before 18 December 1997 and in the bars from that day: caught, twice;
- the first day of each of the four versions, one day later: caught, four times.

The check runs the cell's cases and those of both reviews, 74 and this one, against each change.

This review's cases alone were then run against copies of the encoding in a folder outside the checkout, each with one change, the same eight. They notice six. They do not notice two: the first days of the second and third versions, each one day later, since the answer is the same on both sides of 24 February 1982 and of 10 May 1994 and those versions differ in their citations alone. The cell's own cases were run the same way against those two changes: `the_congress_standing_orders_from_24_february_1982` notices the first and `the_senate_standing_orders_from_10_may_1994` the second.

## Not checked

- The quotes against the official editions of the Boletín Oficial del Estado and of the bulletins of the Cortes Generales. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The days the two chambers' Standing Orders came into force. Their final provisions tie them to a publication in the bulletins of the Cortes Generales, which the mirror does not hold; the mirror's records give 24 February 1982 and 10 May 1994.
- The provisional standing orders of the Congress of 13 October 1977 and the Standing Orders of the Senate of 26 May 1982. The mirror does not hold them, so what they said of the two thirds of article 168.1 before 24 February 1982 and before 10 May 1994 could not be read; the cell's notes say the same.
- When a motion of censure is in train, from what moment to what moment. No text in the mirror says, and the cell and the reader both take Core's bar for a pending motion.
- Whether any text in force before 18 December 1997 and not in the mirror barred an acting President's proposal.
- The hits of the cell's searches beyond the provisions named above.
- The folder of review 74, which was not opened; so this file does not say how the two reviews' cases compare.
- That the mirror's chain of wordings of each provision is complete.
- Whether the reading is independent of the author's and of review 74's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Fable 5.2, from the same account: two models of one family, which is the weaker case of a dual-model reading. The same model family wrote review 74 and this review, in the same session. The reader knew the cited articles from `cell.toml`, the fourth bar and its first day from the assignment, and the earlier conventions on obliged acts, on the order of the chambers and on the base of a share.
