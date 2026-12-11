# Spain's confidence: review 103

A dual-model reading, assigned by issue #103 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Powers/Confidence/V1.lean`. It asks for the motion as a list of steps, an initiative with its movers, any wait and the vote with its threshold, and for what follows an adopted motion. It leaves out the question of confidence, investiture, motions against one minister, motions in an upper chamber, limits on moving a motion again and who governs after a resignation.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 108, 113 and 114 of the Constitution and article 177.5 of the Standing Orders of the Congress of 1982, and the comment in `Local.lean` says that article 113 sets one motion of censure, moved in the Congress. So the reader knew these four provisions before the search.
- Core's `OWL/Core/Step.lean`, `Vote.lean`, `Count.lean`, `Period.lean`, `Outcome.lean` and `Same.lean`, for the forms of a step, a count, a threshold and a period, and `docs/core.md` and `docs/cells.md` on procedures as lists of steps, on a day the text does not qualify, and on dated versions.
- The first lines of Zedland's cell on the same topic, `OWL/World/ZZ/Cells/GovPowersConfidence`, for the shape of a case. Its law is invented.
- The assignment, which gave four conventions: a period that a lower text only restates from a higher one takes its unit from the higher text; a version cites each provision in the wording in force on its first day; the lower chamber's vote is listed first where two chambers vote in no fixed order; and an act the text obliges a body to do is not a step.
- The text mirror at the pinned commit `a23bcefb8931`, whose folder `ES` holds 28 norms.

Seen before the cases: the same author's cells read for reviews 64, 65, 74, 77, 79, 80, 87 and 97 earlier in the same session. The branch was started without listing `main`'s log and without printing any commit of `main`. The cell's pull request, its description and its commit message were not opened.

The search of the mirror, in every snapshot of the 28 norms in `ES` at `a23bcefb8931`: `moción de censura`, `mociones de censura`, `censura`, `confianza`, `candidato a la Presidencia`, `dimisión`, `dimitir`, `cinco días`, `mociones alternativas`, `décima parte`, `responsabilidad política`, `investid`, `voto de censura`, `cese del Gobierno`, `pérdida de confianza`, `pérdida de la confianza`, `mayoría absoluta`, and for how days are counted `días hábiles`, `días naturales`, `cómputo` and `inhábil`. `voto de censura` and `cese del Gobierno` named nothing.

- `moción de censura` names articles 113, 114 and 115 of the Constitution, articles 85 and 175 to 179 of the Standing Orders of the Congress (`boe-a-1982-5196`), and four articles of the electoral law (`boe-a-1985-11672`), 197, 197 bis, 201 and 207, which are on motions of censure against a mayor and against the presidents of island and provincial bodies, and not on the Government.
- The Standing Orders of the Senate (`boe-a-1994-10830`) do not name a motion of censure in any snapshot.
- `confianza` names articles 99, 101, 112 and 114 of the Constitution, articles 85, 171 to 174 and 178 of the Standing Orders of the Congress, and articles 2, 10 and 21 of the Government Act (`boe-a-1997-25336`). The other norms it names use the word for other things.
- `pérdida de la confianza` names article 101 of the Constitution alone, and `pérdida de confianza` article 21 of the Government Act alone.

These were read in full: articles 79, 99, 101, 108 and 112 to 115 of the Constitution and its final provision; articles 78, 79, 85, 90 and 175 to 179 of the Standing Orders of the Congress, in each wording the mirror holds, and the first final provision, the repealing provision and the first transitional provision; articles 69 and 157 of the Standing Orders of the Senate; articles 2, 10 and 21 of the Government Act; article 197 of the electoral law; and article 5 of the Civil Code.

## Provisions found

Of the Constitution, in the wording in force from 29 December 1978, in Castilian. The mirror holds no other wording of any of them.

- Article 113.1: «El Congreso de los Diputados puede exigir la responsabilidad política del Gobierno mediante la adopción por mayoría absoluta de la moción de censura.» The body is the Congress, and the majority is absolute. The paragraph does not say of what.
- Article 113.2: «La moción de censura deberá ser propuesta al menos por la décima parte de los Diputados, y habrá de incluir un candidato a la Presidencia del Gobierno.» The movers are a tenth of the deputies, and the motion names a candidate.
- Article 113.3: «La moción de censura no podrá ser votada hasta que transcurran cinco días desde su presentación. En los dos primeros días de dicho plazo podrán presentarse mociones alternativas.» The wait is five days. The alternative motions are other motions and not a step of this one.
- Article 113.4: «Si la moción de censura no fuere aprobada por el Congreso, sus signatarios no podrán presentar otra durante el mismo período de sesiones.» A limit on moving again, which the topic leaves out.
- Article 114.2: «Si el Congreso adopta una moción de censura, el Gobierno presentará su dimisión al Rey y el candidato incluido en aquélla se entenderá investido de la confianza de la Cámara a los efectos previstos en el artículo 99. El Rey le nombrará Presidente del Gobierno.» The Government resigns and the motion's candidate takes office: the topic's `successor`.
- Article 114.1, on a Government that the Congress denies its confidence, and article 112, on the question of confidence: the topic leaves the question of confidence out.
- Article 108: «El Gobierno responde solidariamente en su gestión política ante el Congreso de los Diputados.»
- Article 101.1: the Government ceases «en los casos de pérdida de la confianza parlamentaria previstos en la Constitución», and under article 101.2 goes on in office until the new one takes possession, which the topic leaves out.
- Article 99.3: the investiture is «por el voto de la mayoría absoluta de sus miembros». It is listed because article 114.2 sends to article 99, and because it is where the Constitution says of what an absolute majority of the Congress is a majority.
- Article 115.2: «La propuesta de disolución no podrá presentarse cuando esté en trámite una moción de censura.» While a motion is pending the President of the Government cannot answer it with a dissolution.
- Article 79.2: decisions are passed «por la mayoría de los miembros presentes, sin perjuicio de las mayorías especiales que establezcan la Constitución o las leyes orgánicas».
- The final provision: the Constitution comes into force on the day of its publication. The mirror's record of the norm gives 29 December 1978 as the day of publication and the first day in force, which is the cell's first day in `cell.toml`.

Of the Standing Orders of the Congress, which the mirror holds from 24 February 1982, in Castilian. Its record of the norm gives that day as the first in force and 5 March 1982 as the day of publication in the official gazette. The first final provision says that they come into force on the day they are published in the «Boletín Oficial de las Cortes Generales», a day no text in the mirror gives.

- Article 175.2, wording of 1982: the motion is proposed «al menos, por la décima parte de los Diputados en escrito motivado dirigido a la Mesa del Congreso» and names a candidate «que haya aceptado la candidatura». The wording of 31 July 2025 says «por la décima parte de la Cámara» and «un candidato o candidata».
- Article 176.1: «La Mesa del Congreso, tras comprobar que la moción de censura reúne los requisitos señalados en el artículo anterior, la admitirá a trámite». The bureau checks and must admit: an act the text obliges, which the assignment says is not a step. Article 176.2 restates the two days for alternative motions.
- Article 177.4: the hour of the vote «no podrá ser anterior al transcurso de cinco días desde la presentación de la primera en el Registro General». It restates the five days of article 113.3.
- Article 177.5, wording of 1982: «La aprobación de una moción de censura requerirá, en todo caso, el voto favorable de la mayoría absoluta de los miembros del Congreso de los Diputados.» The wording of 31 July 2025 ends «de los miembros del Congreso.» Both say that the absolute majority is of the members of the Congress.
- Article 178: the President of the Congress tells the King and the President of the Government at once, and the candidate is taken to have the confidence of the chamber. Article 179 restates the limit on the signatories of a rejected motion.
- Article 85.2: the votes on investiture, the motion of censure and the question of confidence «serán en todo caso públicas por llamamiento». How the vote is taken, which the topic does not ask.
- Article 90.1: «Salvo disposición en contrario, los plazos señalados por días en este Reglamento se computarán en días hábiles, y los señalados por meses de fecha a fecha.» The rule is for the periods set in the Standing Orders. It does not say which days are working days.
- Article 79.1: decisions need «la mayoría simple de los miembros presentes del órgano correspondiente, sin perjuicio de las mayorías especiales que establezcan la Constitución, las Leyes orgánicas o este Reglamento».

Of the Government Act, in the wording in force from 18 December 1997:

- Article 21.1: «El Gobierno cesa tras la celebración de elecciones generales, en los casos de pérdida de confianza parlamentaria previstos en la Constitución, o por dimisión o fallecimiento de su Presidente.» It restates article 101.1 of the Constitution and adds nothing on the motion.

Read and not listed: article 2 of the Government Act, on the powers of the President of the Government, and article 10, on the cabinets of advisers; articles 171 to 174 of the Standing Orders of the Congress, on the question of confidence; article 78 of the Standing Orders of the Congress, on the presence of a majority of the members for any decision, which restates article 79.1 of the Constitution; article 69.2 of the Standing Orders of the Senate, «en el cómputo de los días sólo se incluirán los hábiles», which is the Senate's rule for its own periods, and article 157, on a tenth of the senators asking for a referendum; articles 197, 197 bis, 201 and 207 of the electoral law, on local bodies; and article 5 of the Civil Code, whose second paragraph says «En el cómputo civil de los plazos no se excluyen los días inhábiles», a rule for civil periods.

## Points the text leaves open

- Of what the absolute majority of article 113.1 is a majority, before the Standing Orders of 1982. The paragraph says «por mayoría absoluta» and no more. Article 99.3 of the Constitution says «la mayoría absoluta de sus miembros» for the investiture, and article 79.2 sets a majority of the members present for decisions that have no special majority, but no provision of the Constitution says what «mayoría absoluta» means where it stands alone. From 24 February 1982 article 177.5 of the Standing Orders says it: the members of the Congress. The reader pinned a majority of all members from that day, and wrote no case on the base of the majority before it. The mirror does not hold the provisional standing orders of 13 October 1977, which the repealing provision of 1982 names.
- The unit of the five days. Article 113.3 says «cinco días» and the Constitution gives no rule for counting its periods of days: `días hábiles`, `cómputo` and `inhábil` name nothing in it, and `días naturales` names article 90.3 alone. Article 177.4 of the Standing Orders restates the five days, and article 90.1 counts the periods of the Standing Orders in «días hábiles». By the assignment's convention a period that a lower text only restates keeps the unit of the higher text, so the reader's cases give five days as the text counts them, `unqualifiedDay`.
- The first day in force of the Standing Orders. The mirror dates every first wording 24 February 1982 and its record gives that day as the first in force; the text itself ties the day to a publication the mirror does not date. The reader took the mirror's day.
- A presence quorum. Article 79.1 of the Constitution asks for the presence of a majority of the members for any decision of a chamber. A vote that needs more than half of all members in favour cannot pass without them, so the reader wrote no case on a quorum either way.
- From when the five days run where there are alternative motions, and the hour of the vote, are for the Standing Orders (article 177.4) and the topic does not ask.

## Cases

Eleven cases were written from the text alone, before the encoding was read:

- in 2026 the motion is three steps: a tenth of the deputies move it, five days pass, and the Congress adopts it by more than half of all its members;
- the five days are not calendar days, nor working days of a week of five or of six;
- what follows is the successor the motion names, on the first day, in 1980 and in 2026;
- what follows is neither a bare resignation nor a choice between resignation and dissolution, in 1980 and in 2026;
- on the first day and in 1980, before the Standing Orders, the motion already has the tenth of the deputies as movers and the five days as its wait;
- 28 December 1978 is before the cell, and 29 December 1978 is not;
- no step is a vote of the Senate or of the Cortes Generales, or a decision of the King;
- on 24 February 1982 and on 1 January 1983 the vote is the Congress's, by more than half of all its members;
- a majority of the deputies present is not the majority that adopts the motion in 2026;
- the answer in 2026 leaves nothing open and nothing to a person;
- the whole answer in 2026, both parts at once.

## After the encoding was read

All eleven cases hold, and they are in `Cases.lean` as they were written. Nothing in the cases changed after the encoding was read.

## Mismatches

None.

The cell answers, in both of its versions, an initiative of a tenth of all the deputies, a wait of five days as the text counts them, and a vote of the Congress by more than half of all its members, with `successor` for what follows. Its version from 24 February 1982 adds article 177.5 of the Standing Orders to the citations of the vote and changes nothing in the answer. The reader's cases expected the same steps and the same consequence. On the five days the cell's notes give the reason the reader gave: the period is the Constitution's, no provision says how the Constitution's periods of days are counted, and article 90.1 of the Standing Orders is quoted and not taken as their count.

One point for a person, which is not a mismatch:

- The base of the majority before 24 February 1982. The cell's first version answers more than half of all the members of the Congress on article 113.1 alone, and its notes say that article 113.1 does not say of whom the majority is and that the cell keeps its own reading before the Standing Orders. The reader's notes, written before the encoding was read, left the same point open and no case of the reader's pins it, so no case fails. What the mirror gives on it: article 113.1 says «por mayoría absoluta» and no more; article 99.3 says «la mayoría absoluta de sus miembros» for the investiture, whose effects article 114.2 gives to the motion's candidate; article 79.2 sets «la mayoría de los miembros presentes» for decisions with no special majority; and article 112 asks «la mayoría simple de los Diputados» for the question of confidence. The Constitution has no provision that says what «mayoría absoluta» means where it stands alone, and the provisional standing orders of 1977 are not in the mirror. Whether these words settle the base for the three years before the Standing Orders of 1982, or leave it to a person, is for the coordinator and the author; the reader did not pin either reading.

## Provisions that only one side found

The cell cites six quotes from four snapshots: articles 108, 113 and 114 of the Constitution and article 177 of the Standing Orders of the Congress in its wording of 1982. The reader listed all four. The reader alone listed sixteen more, and `review.toml` says of each why it bears on the rule or does not: articles 79, 99, 101 and 115 of the Constitution and its final provision; articles 79, 85, 90, 175, 176, 178 and 179 of the Standing Orders, their first final provision, and the wordings of 2025 of articles 175 and 177; and article 21 of the Government Act. The cell's notes say what each of them says and come to the same view, but for articles 79, 99 and 115 of the Constitution and article 79 of the Standing Orders; they name articles 99 and 115 among the hits of their searches. The cell's notes also read article 91 of the Standing Orders, on the bureau extending or shortening the periods the Standing Orders set, which the reader had not read before the cases; it was read afterwards in the mirror and says what the notes say.

## Citations

Each of the cell's six quotes was searched for, whole, in its snapshot at the pinned commit `a23bcefb8931`, and each is there once:

- `a108`: article 108 of the Constitution, whole. It supports that the Government answers to the Congress.
- `a113`: article 113.1, whole. It supports the vote of the Congress by absolute majority.
- `a113move`: article 113.2, whole. It supports the movers, a tenth of the deputies.
- `a113wait`: the first sentence of article 113.3. It supports the wait of five days.
- `a114`: the first sentence of article 114.2. It supports `successor`.
- `rc177`: article 177.5 of the Standing Orders in its wording of 24 February 1982, up to «de los miembros del Congreso». It supports that the majority is of the members of the Congress. The same words are once in the wording of 31 July 2025, so the cell needs no later version, as its notes say.

The searches that the cell's notes report were run again at `a23bcefb8931` in all 28 norms. `censura`, `confianza`, `responsabilidad política` and `dimisión` name the provisions the notes list; `confianza` also names article 10 of the Government Act, on the cabinets of advisers, which is among the hits the notes call not about the Government's responsibility. Of the terms on counting days, `hábil`, `inhábil`, `cómputo`, `se computará`, `se computarán`, `días hábiles`, `plazos señalados por días` and `de fecha a fecha` name nothing in the Constitution, and `días naturales` names its article 90 alone. Article 69.2 of the Standing Orders of the Senate, in its wording of 15 November 2025, article 80 of the organic law on the Constitutional Court, article 185 of the organic law on the judiciary and article 5 of the Civil Code say what the notes say. The hits in the other norms were read by their terms and not each in full.

## The mutation check

`owl review --mutants` found six places to change and made eight changes. Six were caught and two were invalid, since the encoding does not build with them:

- the tenth of the movers, numerator one up: caught;
- the half of the majority, numerator one up: caught;
- the cell's first day, 29 December 1978, one day later: caught;
- the five days of the first version, one up: caught;
- the first day of the second version, 24 February 1982, one day later: caught;
- the five days of the second version, one up: caught;
- the two numerators one down, to zero: invalid.

By reading, and not by a run: this review's cases would notice five of the six. The change at 24 February 1982 would not be noticed by them, since they pin the steps and the steps are the same on both sides of that day. The cell's own case `article_177_from_24_february_1982` pins the citations on both sides of the day and would notice it.

## Not checked

- The quotes against the official editions of the Boletín Oficial del Estado and of the bulletin of the Cortes Generales. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The day the Standing Orders of the Congress came into force. Their first final provision gives the day of their publication in the bulletin of the Cortes Generales, which the mirror does not hold; the mirror's record of the norm gives 24 February 1982 as the first day in force and 5 March 1982 as the day of publication in the official gazette.
- The provisional standing orders of the Congress of 13 October 1977, in force until the Standing Orders of 1982 repealed them. The mirror does not hold them, so what they said of the majority for a motion of censure could not be read.
- That the mirror's chain of wordings of each provision is complete.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Fable 5.2, from the same account: two models of one family, which is the weaker case of a dual-model reading. The reader knew the four cited provisions from `cell.toml` and `Local.lean` before the search, and the four conventions from the assignment.
