# Spain's constitutional amendment: review 111

A dual-model reading, assigned by issue #111 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Constitution/Amendment/V1.lean`. It asks for every step an amendment must pass, in order: a vote with its thresholds, an actor's decision, a period that must pass, or a general election between two steps. The standard question is about a provision that no special rule protects, and the parts that are harder to amend are exceptions on the cell's own facts. Version 1 does not record who may propose an amendment. The answer is one list of steps, with no outcome inside it.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 167 and 168 of the Constitution and the Standing Orders of the Congress of 1982 and of the Senate of 1994. `Local.lean` has three facts: the part an amendment touches, which is an ordinary part, a total revision, the preliminary title, the first section of the second chapter of Title I, or Title II; which way the chambers went under article 167, each by three fifths, each by three fifths on a joint committee's text, or the Senate by an absolute majority and the Congress by two thirds; and whether a tenth of a chamber asked for a referendum within fifteen days. So the reader knew these provisions, the five parts, the three ways and the request before the search.
- Core's `OWL/Core/Step.lean`, `Vote.lean`, `Actor.lean`, `Duration.lean`, `Blocker.lean`, `Gaps.lean`, `Outcome.lean` and `Cell.lean`, for the forms of a step, a threshold, a period and a blocker, and for the points an answer leaves to a person.
- Zedland's cases on the same topic, `OWL/World/ZZ/Cells/GovConstitutionAmendment/Cases.lean`, for the shape of a case. Its law is invented.
- The assignment, which kept the earlier conventions and gave five for this cell: a way with one step the text leaves open is undetermined as a whole, and no text sets the majority by which a referendum ratifies a reform, which is a human blocker and never a threshold someone picks; the standard amendment touches no protected part, passes each chamber at the first attempt and draws no request for a referendum, and the other ways are exceptions on local facts; a period in which someone may ask for a further step is a wait when nobody asks; a body that puts a text to the chambers, such as a joint committee, is an initiative with that body as its mover; and two texts in force with different requirements for the same vote are both applied when meeting one does not break the other.
- The text mirror at the pinned commit `a23bcefb8931`, whose folder `ES` holds 28 norms.

Seen before the cases: the same author's cells read for reviews 64, 65, 74, 77, 79, 80, 87, 97, 103, 107 and 109 earlier in the same session. The branch was started without listing `main`'s log and without printing the subject of any commit of `main`. The cell's pull request, its description and its commit message were not opened. While review 109 was built, the build's log named this cell's modules as built; it showed nothing of what they hold.

The search of the mirror, in every snapshot of the 28 norms in `ES` at `a23bcefb8931`: `reforma constitucional`, `reforma de la Constitución`, `revisión total`, `revisión de la Constitución`, `tres quintos`, `dos tercios`, `composición paritaria`, `ratificación`, `referéndum`, `décima parte`, `iniciativa de reforma`, `proyectos de reforma`, `proyecto de reforma` and `tiempo de guerra`; and, in the Constitution, the two chambers' Standing Orders, the organic law on the referendum (`boe-a-1980-1564`) and the electoral law (`boe-a-1985-11672`), `Comisión Mixta paritaria`, `Comisión Mixta`, `principio de revisión`, `principio de reforma`, `votación final`, `mayoría cualificada` and `quince días siguientes`.

- `reforma constitucional` names articles 75, 166, 167 and 169 of the Constitution; articles 146 and 147 of the Standing Orders of the Congress (`boe-a-1982-5196`); and articles 152, 153, 154, 156, 157 and 158 of the Standing Orders of the Senate (`boe-a-1994-10830`). `revisión total` names article 168 of the Constitution, article 147 of the Congress's and article 158 of the Senate's.
- `reforma de la Constitución` and `revisión de la Constitución` name nothing.
- `tres quintos` names, on the reform, article 167 of the Constitution, article 146 of the Congress's Standing Orders and article 156 of the Senate's. `dos tercios` names articles 167 and 168 of the Constitution, article 146 of the Congress's and articles 158 and 159 of the Senate's. Their other hits are on appointments and removals, among them articles 122 and 159 of the Constitution, which say «tres quintos de sus miembros», on the quorum of other bodies, and on inheritances, penalties and taxes.
- `referéndum` names, on the reform, articles 62, 92, 167 and 168 of the Constitution, article 157 of the Standing Orders of the Senate and the organic law on the referendum. Its other hits are on the referendums of the statutes of autonomy, the consultative referendum, the voting procedure and two offences; they were read at the lines that name a referendum.
- `proyecto de reforma` names article 7 of the organic law on the referendum and article 154 of the Standing Orders of the Senate. `décima parte` names, on the reform, article 167 of the Constitution and article 157 of the Senate's.
- `tiempo de guerra` names article 169 of the Constitution; its other hits are on wills and on offences. `composición paritaria` names article 167 of the Constitution; its other two hits are on other bodies.

These were read in full: articles 62, 74, 75, 79, 87, 90, 91, 92, 115 and 166 to 169 of the Constitution and its final provision; articles 78, 79, 90, 146 and 147 of the Standing Orders of the Congress, in each wording the mirror holds; articles 69, 92, 93 and 152 to 159 of the Standing Orders of the Senate, in each wording, and their final provision; and every article and provision of the organic law on the referendum.

## Provisions found

Of the Constitution, in the wording in force from 29 December 1978, in Castilian. The mirror holds no other wording of any of them.

- Article 167.1: «Los proyectos de reforma constitucional deberán ser aprobados por una mayoría de tres quintos de cada una de las Cámaras. Si no hubiera acuerdo entre ambas, se intentará obtenerlo mediante la creación de una Comisión de composición paritaria de Diputados y Senadores, que presentará un texto que será votado por el Congreso y el Senado.» The standard way, and the way through the joint committee.
- Article 167.2: «De no lograrse la aprobación mediante el procedimiento del apartado anterior, y siempre que el texto hubiere obtenido el voto favorable de la mayoría absoluta del Senado, el Congreso, por mayoría de dos tercios, podrá aprobar la reforma.» The third way. The text does not say of what the two thirds are a share.
- Article 167.3: «Aprobada la reforma por las Cortes Generales, será sometida a referéndum para su ratificación cuando así lo soliciten, dentro de los quince días siguientes a su aprobación, una décima parte de los miembros de cualquiera de las Cámaras.» Fifteen days that the text does not qualify, and a referendum when a tenth of a chamber asks.
- Article 168.1: «Cuando se propusiere la revisión total de la Constitución o una parcial que afecte al Título preliminar, al Capítulo segundo, Sección primera del Título I, o al Título II, se procederá a la aprobación del principio por mayoría de dos tercios de cada Cámara, y a la disolución inmediata de las Cortes.» Article 168.2: «Las Cámaras elegidas deberán ratificar la decisión y proceder al estudio del nuevo texto constitucional, que deberá ser aprobado por mayoría de dos tercios de ambas Cámaras.» Article 168.3: «Aprobada la reforma por las Cortes Generales, será sometida a referéndum para su ratificación.» The harder way: a vote on the principle, an election, a ratification with no majority named, a vote on the text, and a referendum in every case.
- Article 166: the initiative of reform follows article 87.1 and 87.2. Article 169: «No podrá iniciarse la reforma constitucional en tiempo de guerra o de vigencia de alguno de los estados previstos en el artículo 116.» Both are on who may start a reform and when, which version 1 does not record.
- Article 79.1: «Para adoptar acuerdos, las Cámaras deben estar reunidas reglamentariamente y con asistencia de la mayoría de sus miembros.» Article 79.2 sets the majority of the members present «sin perjuicio de las mayorías especiales que establezcan la Constitución o las leyes orgánicas». The general rule for a vote with no majority of its own, such as the ratification of article 168.2.
- Article 92.3: «Una ley orgánica regulará las condiciones y el procedimiento de las distintas modalidades de referéndum previstas en esta Constitución.» Article 62 c): it belongs to the King to «Convocar a referéndum en los casos previstos en la Constitución».
- Article 75.3 keeps the reform of the Constitution from the committees that pass bills by delegation.
- The final provision: the Constitution comes into force on the day of its publication, 29 December 1978 in the mirror's record, which is the cell's first day in `cell.toml`.

Of the organic law on the referendum, in force from 24 January 1980 by its fourth final provision and the mirror's record:

- Article 7: in the referendums of articles 167 and 168 of the Constitution, «será condición previa la comunicación por las Cortes Generales al Presidente del Gobierno del proyecto de reforma aprobado que haya de ser objeto de ratificación popular», and «Recibida la comunicación se procederá, en todo caso, a la convocatoria dentro del plazo de treinta días y a su celebración dentro de los sesenta días siguientes.» It sets no majority.
- Article 2.3: «Corresponde al Rey convocar a referéndum, mediante Real Decreto acordado en Consejo de Ministros y refrendado por su Presidente.»
- Article 16.2: «La decisión del votante sólo podrá ser «sí» o «no» o quedar en blanco». Article 16.4 has the count give the voters, the votes for and against, the blank votes and the void ones. Article 18.1: the central electoral board declares the results. Neither says which result ratifies a reform.
- Article 9.2, on the referendum of a statute of autonomy: the statute is approved «cuando obtenga en cada provincia mayoría de votos afirmativos de los válidamente emitidos». The law names a majority for that referendum and for the one of its article 8, and none for the constitutional one.

Of the Standing Orders of the Congress, in force from 24 February 1982 by their first final provision and the mirror's record:

- Article 146.2, in both wordings: «El texto aprobado por el Pleno deberá someterse a una votación final en la que, para quedar aprobado, se requerirá el voto favorable de los tres quintos de los miembros de la Cámara.» Article 146.3: if the chambers do not agree, «se intentará obtenerlo por medio de una Comisión Mixta paritaria. Si ésta llegase a un acuerdo, el texto resultante será sometido a votación en la que debe obtener la mayoría señalada en el apartado precedente.» Article 146.4 restates article 167.2 of the Constitution, with «por mayoría de dos tercios» and no more. The wording of 31 July 2025 changes paragraph 1 alone, on who signs a proposal.
- Article 147, in both wordings: the principle of a revision needs «las dos terceras partes de los miembros de la Cámara» (147.2); once the new Cortes are constituted, «la decisión tomada por las disueltas será sometida a ratificación» (147.4), with no majority named; and the new text needs «la votación favorable de las dos terceras partes de los miembros del Congreso» (147.5). The wording of 2025 changes the words for the presidents alone.
- Article 79.1: the general rule of a simple majority of the members present, «sin perjuicio de las mayorías especiales que establezcan la Constitución, las Leyes orgánicas o este Reglamento».

Of the Standing Orders of the Senate, which the mirror holds from 10 May 1994:

- Article 154.1, in both wordings: the Senate receives a reform «aprobado previamente por el Congreso de los Diputados». The Congress votes first.
- Article 156.1: «La aprobación de la reforma constitucional requerirá la obtención de una mayoría favorable de tres quintos de Senadores en una votación final sobre el conjunto.» Article 156.3: where the texts differ, the Senate chooses its members of «la Comisión Mixta paritaria encargada de elaborar un texto común, que será posteriormente votado por ambas Cámaras». Article 156.4: that text «deberá ser aprobado por una mayoría de tres quintos de Senadores», and if it has the absolute majority of the Senate alone, the President tells the Congress's for article 167.2 of the Constitution.
- Article 157: «Aprobada una reforma constitucional por las Cortes Generales, y dentro de los quince días siguientes, una décima parte de los miembros del Senado podrán requerir, mediante escrito dirigido al Presidente, la celebración de un referéndum para su ratificación.» It restates the fifteen days from the Constitution.
- Article 158.3, in both wordings: the principle of a revision needs «el voto favorable de dos tercios del número de Senadores». Article 159: «La nueva Cámara que resulte elegida deberá ratificar, por mayoría absoluta de sus miembros, la reforma propuesta», and the text then needs «el voto favorable de dos tercios del número de Senadores en una votación final sobre el conjunto del texto». The Senate's Standing Orders name a majority for the ratification, which the Constitution and the Congress's do not.
- Article 93.1: the general rule of a simple majority of the senators present, «siempre que lo esté la mitad más uno de los miembros del órgano de que se trate». Article 69.2: «Salvo en los casos en que una ley o el presente Reglamento dispongan lo contrario, en el cómputo de los días sólo se incluirán los hábiles».
- The final provision: the text comes into force the day after its publication in the Senate's bulletin and repeals «el Reglamento de 26 de mayo de 1982». The mirror does not hold those earlier standing orders.

Read and not listed: articles 74, 87, 90, 91 and 115 of the Constitution, on joint sittings, the legislative initiative, the Senate's veto of bills, the King's assent and dissolution; articles 78 and 90 of the Standing Orders of the Congress, on its quorum and the counting of days; articles 92, 152, 153 and 155 of the Standing Orders of the Senate, on kinds of vote, the senators' proposals of reform and the debate; and the other articles of the organic law on the referendum, on its authorisation, its campaign, its count and its appeals.

## Points the text leaves open

- The majority of the referendum. Articles 167.3 and 168.3 of the Constitution say «para su ratificación» and no more. The organic law on the referendum names a majority for two other referendums and none for this one, and the electoral law names none. By the assignment's convention it is a point for a person, and every way that goes through a referendum is undetermined as a whole. The cases say so of a reform a tenth of a chamber asks to put to the voters and of each of the four parts of article 168, and pin no step of those ways.
- The time before 24 January 1980. Article 92.3 of the Constitution leaves the conditions and the procedure of the referendums to an organic law, which the mirror holds from that day. The one case on a referendum before it says only that the answer is not determined.
- The share behind «por mayoría de dos tercios» in article 167.2. Neither the Constitution nor article 146.4 of the Congress's Standing Orders says of what the two thirds are; article 168.1 says «de cada Cámara» and article 147 says «de los miembros de la Cámara» for the other two thirds. The case on that vote holds for any base, and holds too where the answer on that way is not determined.
- The base of the three fifths before the Standing Orders. Article 167.1 says «de cada una de las Cámaras»; the Congress's Standing Orders say «de los miembros de la Cámara» from 24 February 1982 and the Senate's «de Senadores» from 10 May 1994. The reader took the three fifths of a chamber as three fifths of its members from 29 December 1978, as «mayoría absoluta del Congreso» was taken in review 103, and two cases pin it on the first day.
- Whether a quorum is written beside a special majority. Article 79.1 of the Constitution asks the attendance of the majority of the members for any agreement. Three fifths of all members cannot be had without it, so the cases hold with the quorum written or not.
- How the fifteen days are counted. The Constitution does not qualify them. Article 157 of the Senate's Standing Orders restates them, and its article 69.2 counts days in working days save where a law or the Standing Orders say otherwise. By the convention on a period that a lower text restates, the cases take days that are neither calendar nor working days, and take the period as a wait where nobody asks, by the assignment's convention.
- The joint committee. The Constitution calls it «una Comisión de composición paritaria de Diputados y Senadores» and both Standing Orders «Comisión Mixta paritaria». By the assignment's convention it is an initiative with the committee as its mover. No case names it, and no case says whether the first votes that did not agree are in the list: the cases say only that the way holds both votes by three fifths and the fifteen days and is not the standard one.
- The ratification of article 168.2. The Constitution and article 147.4 of the Congress's Standing Orders name no majority for it, so the Congress ratifies by the ordinary one; article 159 of the Senate's asks the absolute majority of its members. By the assignment's convention both apply in the Senate. The way is undetermined as a whole, so no case pins it.
- The time before the Standing Orders. The Congress's provisional standing orders of 1977 and the Senate's of 26 May 1982 are not in the mirror. The Constitution's own article 167 gives the three steps of the standard way, and the cases take them as determined from 29 December 1978.
- Acts the text obliges: the King's assent and his call of the referendum, the Government's part in the call under article 2.3 of the organic law, and the communications between the presidents. By convention none is a step. The call within thirty days and the vote within sixty of article 7 of the organic law belong to the ways through a referendum.

## Cases

Twenty-two cases, written from the text alone and committed with the provisions before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. Each pins one point on one day.

- The standard reform in 2026, four cases: a vote of the Congress by three fifths of its members; a vote of the Senate by three fifths of its members; a wait of fifteen unqualified days; and those three steps and no other, the Congress first.
- The standard reform on 29 December 1978, three cases: the same two votes and the same wait, each in a case of its own.
- Two cases on the first days of the Standing Orders, 24 February 1982 and 10 May 1994: the standard answer is the one of 2026.
- The ways through a referendum, six cases: in 2026 a reform that a tenth of a chamber asks to put to the voters, a total revision, and a reform of the preliminary title, of the fundamental rights and of the Crown are each not determined, with a point left to a person; and on the first day the requested referendum is not determined.
- The way through the joint committee in 2026, three cases: it holds both votes by three fifths, it holds the fifteen days, and it is not the standard answer.
- The way of article 167.2 in 2026, three cases: it is not the standard answer; where it is determined it holds a vote of the Senate by more than half of its members; and where it is determined it holds a vote of the Congress by two thirds of some base.
- The day before the Constitution was published is outside the cell's coverage.

No case says that an answer leaves nothing open, and none looks at the name of a branch.

## After the encoding was read

All twenty-two cases hold, and they are in `Cases.lean` as they were written. Nothing in the cases changed after the encoding was read.

## Mismatches

None.

The cell answers, in each of its three versions, a vote of the Congress and a vote of the Senate, each by at least three fifths of all its members, then a wait of fifteen days as the text counts them. The way through the joint committee is the committee's initiative, the same two votes and the same wait. The way of article 167.2 is a vote of the Senate by more than half of all its members, a vote of the Congress by at least two thirds of all its members, and the wait. Every way with a referendum, asked for under article 167.3 or required by article 168.3, is undetermined with a `human` blocker on the majority by which the voters ratify. The versions differ in their citations alone. The reader's cases expected the same.

On the points the reader's notes left open, the cell's notes come to the same view on the referendum's majority, on the time before 24 January 1980, on the three fifths before the Standing Orders, on the fifteen days and their count, on the Congress voting first, on the acts the text obliges, and on the two majorities for the new Senate's ratification. The cell writes no quorum beside a special majority, so the cases hold on their first form.

Two things for a person, neither a mismatch:

- The share behind the two thirds of article 167.2. The cell answers at least two thirds of all the members of the Congress, and its notes say that the reading is the cell's in every version, since article 146.4 of the Congress's Standing Orders repeats the Constitution's words. The reader's notes, written before the encoding was read, left the share open, and the reader's case holds for any base, so no case fails. What the mirror gives on it: article 167.2 says «por mayoría de dos tercios» and no more; article 168.1 says «por mayoría de dos tercios de cada Cámara» and article 147 of the Standing Orders «las dos terceras partes de los miembros de la Cámara» for the other two thirds; article 79.2 sets the majority of the members present where there is no special majority. Whether these words settle the share or leave it to a person, the reader did not decide.
- The joint committee in the way of article 167.2. This was seen after the encoding was read, and no case of the reader's is on it. The cell's answer on that way starts at the Senate's vote and does not hold the joint committee's initiative, which its answer on the way through the committee does hold. Article 167.2 opens «De no lograrse la aprobación mediante el procedimiento del apartado anterior», which is the committee's text put to both chambers, and speaks of «el texto»; article 156.4 of the Standing Orders of the Senate, from 10 May 1994, says of the committee's text that «Si no se alcanzase dicho número, pero fuese votada favorablemente por la mayoría absoluta del Senado», the President tells the Congress's for article 167.2. Whether the committee's initiative is a step of that way too is for a person to decide; the cell's notes do not say why it is left out there.

## Provisions that only one side found

The cell cites eleven quotes from four snapshots: articles 167 and 168 of the Constitution, article 146 of the Standing Orders of the Congress in its wording of 1982 and article 156 of the Standing Orders of the Senate in its wording of 1994. The reader listed all four. The reader alone listed twenty-seven more, and `review.toml` says of each why it bears on the rule or does not: articles 62, 75, 79, 92, 166 and 169 of the Constitution and its final provision; articles 79 and 147 of the Standing Orders of the Congress, their first final provision and the wordings of 2025 of articles 146 and 147; articles 69, 93, 154, 157, 158 and 159 of the Standing Orders of the Senate, their final provision and the wordings of 2025 of articles 154 and 158; and articles 2, 7, 9, 16 and 18 of the organic law on the referendum and its fourth final provision.

The cell's notes say what each of them says and come to the same view, but for two that they do not name and the answer does not need: article 79 of the Standing Orders of the Congress and article 93 of the Standing Orders of the Senate, each chamber's own statement of the ordinary majority. No provision that the cell cites is missing from the reader's list.

The cell's notes also read what the reader did not list: article 62 b) of the Constitution, on the dissolution; articles 152 and 153 of the Standing Orders of the Senate, which the reader read and did not list; article 90 of the Standing Orders of the Congress and their repealing provision; articles 3, 4, 5, 8, 11 and 17 of the organic law on the referendum, which the reader read and did not list; article 87 of the electoral law; and articles 95 of the Constitution and 157 of the Standing Orders of the Congress, on the revision a treaty may need, which the reader's searches did not name.

## Citations

Each of the cell's eleven quotes was searched for, whole, in its snapshot at the pinned commit `a23bcefb8931`, and each is there once:

- `a167`: the first sentence of article 167.1 of the Constitution. It supports the two votes by three fifths.
- `a167committee`: the second sentence of article 167.1. It supports the joint committee's initiative and the votes on its text.
- `a167override`: article 167.2, whole. It supports the Senate's absolute majority and the Congress's two thirds, and says nothing of what the two thirds are a share of.
- `a167referendum`: article 167.3, whole. It supports the fifteen days and the referendum on request, and it is the clause of the blocker on the referendum's majority.
- `a168`, `a168new` and `a168referendum`: the three paragraphs of article 168, each whole. They support the exception for the parts article 168 names and its blocker.
- `rc146`: article 146.2 of the Standing Orders of the Congress in its wording of 24 February 1982, whole. It supports that the three fifths are of the members of the Congress.
- `rc146committee`: the second sentence of article 146.3. It supports the same majority for the joint committee's text. The words of both quotes are once in the wording of 31 July 2025, so the cell needs no later version, as its notes say.
- `rs156`: article 156.1 of the Standing Orders of the Senate in its only wording, whole. It supports the three fifths of senators.
- `rs156committee`: article 156.4, up to «dicho número». It supports the same majority for the joint committee's text in the Senate.

The searches that the cell's notes report were run again at `a23bcefb8931` in all 28 norms. `reforma constitucional`, `revisión`, `paritaria`, `tres quintos`, `dos tercios`, `dos terceras partes`, `ratific` and `referéndum` name the provisions the notes list. The terms on counting days name what the notes say, as in review 109. The hits of `revisión` and `ratific` in the norms other than the Constitution, the two Standing Orders and the organic law on the referendum were not read one by one.

## The mutation check

`owl review --mutants` found fifteen places to change and made eight changes, the most it makes for one cell. All eight were caught:

- the three fifths, numerator one up: caught;
- the two thirds, numerator one up: caught;
- the half of the absolute majority, numerator one up: caught;
- the fifteen days, one up: caught;
- the condition of the exception for a requested referendum, negated: caught;
- the condition of the exception for the joint committee in each of the three versions, negated: caught, three times.

The seven places it did not change are the conditions of the other four exceptions and the first day of each of the three versions.

This review's cases alone were then run against copies of the encoding in a folder outside the checkout, each with one change, at all fifteen places. They notice twelve. They do not notice three: the condition of the joint committee's exception in the first version, negated, since no case of the reader's is on that way before 24 February 1982; and the first days of the second and third versions, each one day later, since the answers are the same on both sides of those days. The cell's own cases, run the same way against those three changes, notice each: `the_constitution_alone_until_23_february_1982` and four others the first, `the_standing_orders_of_the_congress_from_24_february_1982` the second, and `the_standing_orders_of_the_senate_from_10_may_1994` the third.

## Not checked

- The quotes against the official editions of the Boletín Oficial del Estado and of the bulletins of the Cortes Generales. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The days the two chambers' Standing Orders came into force. Their final provisions tie them to a publication in the bulletins of the Cortes Generales, which the mirror does not hold; the mirror's records give 24 February 1982 and 10 May 1994.
- The provisional standing orders of the Congress of 13 October 1977 and the Standing Orders of the Senate of 26 May 1982. The mirror does not hold them, so what they said of a reform's votes before 24 February 1982 and before 10 May 1994 could not be read.
- The majority of the referendum beyond the text. The cell and the reader both leave it to a person; neither read unwritten law.
- That the mirror's chain of wordings of each provision is complete.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Fable 5.2, from the same account: two models of one family, which is the weaker case of a dual-model reading. The reader knew the cited articles, the five parts, the three ways and the request for a referendum from `cell.toml` and `Local.lean` before the search, and the five conventions from the assignment, which settle the referendum's blocker, the wait, the joint committee's initiative and the two majorities of one vote.
