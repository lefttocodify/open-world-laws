# Spain's judge selection: review 140

A dual-model reading, assigned by issue #140 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell.

This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Judiciary/JudgeSelection/V1.lean`. It asks how ordinary judges get and keep their posts, for a judge of first instance appointed to a permanent post, the post most judges hold first, and answers with Core's appointment: who may put a name forward, the steps that appoint, the steps that confirm, the tenure and the ways to remove. A tenure that sets nothing is for life; a term the text is silent on is `noRule`, and so is removal the text says nothing on. The topic leaves out probation and trial periods, promotion, transfer and discipline short of removal, lay judges and the qualifications of a candidate.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 117 and 122 of the Constitution, articles 301, 302, 305, 306, 307, 378, 379, 386, 388 and 634 of the Organic Law 6/1985 of the Judiciary and its transitional provisions 28 and 36. The comment of `Local.lean` says that the standard judge is a Juez, the first of the three categories of the Carrera Judicial, in a first post. So the reader knew these provisions before the search.
- Core's `OWL/Core/Tenure.lean` and `Age.lean`, the list of steps in `Step.lean`, the type of a removal in `Appointment.lean`, how `Same.lean` compares blockers and how `Vote.lean` and `Ratio.lean` compare thresholds, and the paragraphs of `docs/core.md` headed "One shape for every appointment" and "A tenure that sets nothing is for life".
- Review 137's `Cases.lean`, the reader's own, for the shape of a case.
- The assignment, which gave five conventions. The rules for appointments of `docs/core.md`. A hearing, a report, a proposal that the deciding body is free to set aside, an oath and the taking of office are not steps, and a training course that candidates pass or fail between an examination and the appointment is not a step. `retirement` is the age at which the holder must leave, and where the holder's own request to stay binds the body that decides, it is the age up to which the request reaches. A part that waits for a law the mirror does not hold is undetermined with a `gap` that names that law, and this includes a law that changed a regime without amending the words of the text the mirror holds, when it is known to have done so. The pin, `b09dbad`, is what the cell cites, and the reader reads the pin's texts.
- The text mirror at the pinned commit `b09dbade90a1`, whose folder `ES` holds 29 norms.

Seen before the cases: the same author's cells read for the earlier reviews in the same session, review 137 the last of them. The branch was started without listing `main`'s log, and the reader saw no subject line of the commit that added this cell. The cell's pull request and its description were not opened. To check the cases against a stand-in of the reader's own, the cell's `Local.lean` was built alone; the cell's `Encoding.lean` was not built or opened.

The search of the mirror, in every snapshot of the 29 norms in `ES` at `b09dbade90a1`: `Carrera Judicial`, `Jueces y Magistrados`, `Escuela Judicial` or `Centro de Estudios Judiciales`, `inamovib`, `jubilaci`, `setenta y dos`, `setenta y un años` or `72 años`, `edad de setenta`, `setenta años` or `sesenta y cinco años`, `oposición libre` or `ingreso en la Carrera Judicial`, `Téngase en cuenta`, and `Consejo General del Poder Judicial` and `Juez`, whose hits were counted and not read: 267 and 147 provisions of the Organic Law 6/1985. In the Organic Law 6/1985 alone: `separación`, `separad`, `separación del servicio`, `separación de la Carrera`, `separación de Jueces` or `separación y jubilación`, `Comisión de Selección`, `jubilación forzosa` or `jubilación por edad`, `nombrados Jueces`, `nombramiento de Jueces`, `nombramientos de Jueces` or `Los Jueces serán nombrados`, and `renuncia` or `inamovilidad`.

- `Carrera Judicial` names 103 provisions: 96 of the Organic Law 6/1985 (`boe-a-1985-12666`), articles 19 and 20 of the Organic Law of the Constitutional Court, four articles of the statute of the prosecution service and the fourth final provision of the Organic Law 5/2000. `Jueces y Magistrados` names 124: articles 117, 122 and 127 of the Constitution, 108 provisions of the Organic Law 6/1985, nine of the statute of the prosecution service, article 205 of the Standing Orders of the Congress and three articles of those of the Senate. The school's two names are in 26 provisions, all of the Organic Law 6/1985.
- `inamovib` names six provisions: articles 117 and 159 of the Constitution, article 1 of the Organic Law 6/1985, and one article each of the laws on the Constitutional Court, the Tribunal de Cuentas and the electoral regime, on their own members.
- `jubilaci` names 144 provisions, 24 of them in the Organic Law 6/1985; the three forms of the ages of seventy and sixty-five name eight provisions of that law, and the forms of seventy-two name nine, three of them only for the number of an article. `Téngase en cuenta` names nothing: the snapshots carry no editor's note.
- `oposición libre` or `ingreso en la Carrera Judicial` names 14 provisions of the Organic Law 6/1985, article 42 of the statute of the prosecution service and article 56 of Law 39/2007.
- In the Organic Law 6/1985 alone: `separación` names 21 provisions, `separad` 14 and the four longer forms eight; `Comisión de Selección` six; the forms of a retirement by age eight; the forms of the appointment of a Juez twelve; `renuncia` or `inamovilidad` 23.

The Organic Law 6/1985 has 787 blocks in the mirror, in 1,667 snapshots. Its repealing provision names the Organic Law 1/1980 of the General Council of the Judiciary and the provisional law of 1870 among the laws it repeals; the mirror holds neither.

These were read in full. Articles 117, 122 and 127 of the Constitution. Of the Organic Law 6/1985 in the wording of 3 July 1985: articles 1, 15, 127, 129, 131, 133 and 137; articles 298 to 311 and 315 to 320; articles 378 to 389; articles 420, 421 and 427; the transitional provision 28; and the repealing and final provisions. Of its later wordings: article 301 in those of 1994, 2000, 2003 and 2015; article 302 in those of 1994 and 2004; article 304 in those of 1994, 2000 and 2019; article 305 in those of 1994 and 2000; article 306 in those of 1994, 2000 and 2004; article 307 in those of 1994, 2004, 2012, 2019 and 2021; article 308 in those of 1994, 2002, 2004 and 2012; article 379 and article 380 in that of 1994; article 386 in those of 1992 and 2015; articles 131 and 137 in that of 1994 and article 137 in that of 2004; articles 420 and 421 in those of 1994 and 2004 and article 420 in that of 2015; the transitional provision 28 in the wording of 1992 and the transitional provisions 35, 36 and 37 of 2000 and 38 of 2002; articles 298 in the wording of 2025 and 299 in that of 1997; and articles 600, 604 and 634, of 30 June 2013. The fourth final provision of the Organic Law 5/2000 was read too.

These were read only at the lines that a search named: article 127 in its three later wordings, article 425 in its three wordings, article 201 in its five, article 560 in its first, article 602 in its three, article 630 in its three, and article 42 of the statute of the prosecution service in its three. Articles 304 in the wordings of 1997, 2004 and 2015 and the other provisions that the searches name were listed and not read. The mirror at the pin holds no block for article 599 of the Organic Law 6/1985.

The mirror's record gives the Organic Law 6/1985 as published on 2 July 1985 and in force from 3 July 1985, which is what its final provision says: «entrará en vigor al siguiente día de su publicación». The days of the later wordings are the mirror's.

## Provisions found

`review.toml` lists sixty-five snapshots: two of the Constitution and sixty-three of the Organic Law 6/1985. What they say, for the question:

- The Constitution. Article 117.1 calls the judges «inamovibles», and 117.2 says they «no podrán ser separados, suspendidos, trasladados ni jubilados, sino por alguna de las causas y con las garantías previstas en la ley». Article 122.1 leaves «el estatuto jurídico de los Jueces y Magistrados de carrera» to the organic law of the judiciary, and 122.2 gives the General Council of the Judiciary functions «en materia de nombramientos, ascensos, inspección y régimen disciplinario», as the organic law sets them.
- Entry. Article 301.1 in the wording of 3 July 1985: «El ingreso en la Carrera Judicial por la categoría de Juez se producirá mediante la superación de oposición libre y de las pruebas realizadas en el Centro de Estudios Judiciales». A third of the places was kept for jurists chosen by a competition of merits; a quarter from 9 December 1994, by a competition with an examination; the wording of 15 January 2003 has no such turn. Article 302 says who may sit the examination: a Spaniard of full age with a degree in law and no cause of incapacity.
- The examination. In the first wording a board judges it, which the General Council of the Judiciary names (articles 304 and 305), under rules that the Minister of Justice approves (article 306). From 9 December 1994 the council approves the rules and calls the examination. From 24 December 2000 the examination is one with that of the prosecutors, and a Comisión de Selección of members named by the council, the chief prosecutor and the Minister of Justice calls it and names the board (articles 301, 304, 305 and 306).
- The course. Article 307: those who pass the examination follow a course and a practice, and «Los que superen el curso y las prácticas serán nombrados Jueces por el orden de la propuesta hecha por el Centro de Estudios Judiciales», later by the school of the council. Article 309 lets one who fails repeat once.
- The appointment. Article 307.3 in the first wording: «El nombramiento se extenderá por el Consejo General del Poder Judicial, mediante orden, y con la toma de posesión quedarán investidos de la condición de Juez.» Every later wording of article 307 keeps the sentence. Article 316.1: «Los Jueces serán nombrados, mediante Orden, por el Consejo General del Poder Judicial», against 316.2, «Los Magistrados y los Presidentes serán nombrados por Real Decreto, a propuesta de dicho Consejo.» Article 634.2, from 30 June 2013, says the same. Article 318 gives the oath and article 319 the days to take office.
- The tenure. Article 378.1: «Gozarán de inamovilidad los Jueces y Magistrados que desempeñen cargos judiciales.» Article 379.1 lists the causes for which the post is lost, retirement the last. Article 385 has a judge retired only by age or by permanent incapacity.
- The age. Article 386 in the first wording: forced retirement «al cumplir la edad de sesenta y cinco años». The transitional provision 28 has the judges retire by a scale instead: on 1 January 1986 those who have reached seventy and during 1986 those who reach it, sixty-nine in 1987, sixty-eight in 1988, sixty-seven in 1989, sixty-six in 1990, and «A partir del 1 de enero de 1991, la jubilación será a los sesenta y cinco años.» In the wording of 22 November 1992 article 386.1 says «al cumplir la edad de setenta años», its second paragraph lets a judge retire from sixty-five, and the first paragraph of the transitional provision 28 is repealed. The transitional provision 36, of 24 December 2000: «Hasta el 31 de diciembre de 2003, la jubilación por edad de los Jueces y Magistrados prevista en el artículo 386.1 se fija en los setenta y dos años. Hasta el 31 de diciembre de 2004, la jubilación por edad de los Jueces y Magistrados se fija en los setenta y un años.» In the wording of 1 October 2015 article 386.1 keeps seventy years and adds that a judge may ask to stay «hasta que cumplan como máximo setenta y dos años de edad», and that the request «vinculará al Consejo General del Poder Judicial quien solo podrá denegarla cuando el solicitante no cumpla el requisito de edad o cuando presentase la solicitud fuera del plazo indicado».
- Removal. Article 379.1: the post is lost by resignation, by the loss of Spanish nationality, «En virtud de sanción disciplinaria de separación de la Carrera Judicial», by a criminal sentence, which the wording of 9 December 1994 writes as «la condena a pena privativa de libertad por razón de delito doloso», by a cause of incapacity, and by retirement. Article 379.2: «La separación en los casos previstos en las letras b), c), d) y e) del apartado anterior se acordará previo expediente, con intervención del Ministerio Fiscal.» Article 388: the procedures of separation and of retirement for permanent incapacity are formed with a hearing of the judge and a report of the prosecution service and of the governing chamber, «y se resolverán por el Consejo General del Poder Judicial». Article 421 gives the sanction of separation to the council's Plenary, in the wording of 2004 «a propuesta de la Comisión Disciplinaria», and article 127 lists among the Plenary's powers to agree «la separación y jubilación de los Jueces y Magistrados». Article 137.1 has the council's bodies agree «por mayoría de los miembros presentes», and article 129 has the Plenary validly formed with «un mínimo de catorce de sus miembros»; from 30 June 2013 articles 600.4 and 630.1 give the rules in their place.

## Points the text leaves open

- The time before 3 July 1985. The Constitution leaves the judges' statute to an organic law. The laws then in force, which the repealing provision of the Organic Law 6/1985 names, are not in the mirror. By the convention each of the five parts is a gap, and the cases say so.
- Who holds the examination. The board that judges it is not the body that names it, approves its rules or calls it, and from 24 December 2000 the Comisión de Selección is none of Core's actors. No case names the actor of the examination. The cases say that the steps that appoint are two and that the second is the council's decision and the first is not.
- The course at the school. By the convention it is not a step, and the school's proposal by order of marks is not one either. The cases hold only if the cell writes neither.
- The reserved turn, to 14 January 2003. It is a second way into the same category. The standard question is the post most judges hold first, and no case is on the turn.
- The age from 3 July to 31 December 1985. Article 386 says sixty-five years, and the transitional provision 28 puts its own scale in its place, whose first day is 1 January 1986. What age held in those six months the text does not say in terms. The one case says only that the answer then is not a retirement at sixty-five.
- The age from 22 November 1992 to 23 December 2000. The words of article 386.1 give seventy years. The transitional provision 36 then comes down from seventy-two, which those words do not explain, and the law that put the wording of 1992 into article 386 is not in the mirror with its own transitional rules. By the convention a regime that a law changed without amending these words is a gap. The two cases hold for seventy years and for a gap, and for nothing else.
- The age from 1 October 2015. Seventy years, and seventy-two for a judge who asks in time, by a request that binds the council. By the convention the age is seventy-two.
- The retirement that a judge may ask for from sixty-five, in article 386.2 from 22 November 1992, is not an age at which the judge must leave. No case is on it.
- The form of a removal. The council settles it. Whether that is the council's decision or a vote of its Plenary under the general rule, with or without those who must be present, and whether a criminal sentence is a court's step before the council's or a way of its own, the rules for appointments do not say. The cases allow each of these and no other form. Whether a retirement for permanent incapacity is a removal, the text does not say in terms; it is settled by the council too, so the cases hold either way.
- Whether the council decides or only carries out the loss of the post that a criminal sentence brings. Article 379.2 has the separation agreed after a file, and the cases take that as written.

## Cases

Forty-two cases, written from the text alone and committed with the provisions before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. Each case pins one point, on one day. Every case's name opens with `r140_`, so that none can be the name of one of the cell's own cases.

- The day before the Constitution was published is outside the cell's coverage, and the day it was published is inside.
- The Constitution alone, seven cases: on 29 December 1978 each of the five parts is a gap, a case for each; and on 2 July 1985 the steps that appoint and the tenure still are.
- The Organic Law 6/1985 on its first day, seven cases: any eligible person applies; the steps that appoint are two and the council's decision is the second; no step is the King's; no step confirms; the answer is not a retirement at sixty-five; the ways to remove are written and are not none; and each is for a stated cause and settled by the council.
- The scale of the transitional provision 28, eight cases: seventy years on 1 January 1986, sixty-nine on 1 January 1987, sixty-eight on 1 January 1988, sixty-seven on 1 January 1989, sixty-six on 1 January 1990 and on 31 December 1990, and sixty-five on 1 January 1991 and on 21 November 1992.
- The wording of 1992, two cases: on 22 November 1992 and on 23 December 2000 the age is seventy years, or the tenure is a gap.
- The transitional provision 36, five cases: seventy-two years on 24 December 2000 and on 31 December 2003, seventy-one on 1 January 2004 and on 31 December 2004, and seventy on 1 January 2005.
- The wording of 2015, two cases: seventy years on 30 September 2015 and seventy-two on 1 October 2015.
- The appointment on later days, three cases: on 9 December 1994 any eligible person applies, and the two steps stand on that day and on 24 December 2000.
- In 2026, six cases: any eligible person applies; the two steps; no step confirms; seventy-two years; the ways to remove are written; and each is for a stated cause and settled by the council.

Each case on an age says the whole tenure: no length, no limit, nothing else that ends it, and that age. No case says that the answer leaves nothing open, and none looks at the name of a branch or at the words of a gap.

## After the encoding was read

Thirty-seven of the forty-two cases hold, and they are in `Cases.lean` as they were written. Five failed, were withdrawn and are recorded in `review.toml`, each with its statement word for word. The five dates that only those cases used left `Cases.lean` with them. Nothing else in the cases changed after the encoding was read.

The commit that held the provisions, the sections of this file down to "Cases" and the forty-two cases as they were first written, `4b2e08e`, was made before the encoding was opened. It could not build, since five of its cases do not hold. It was squashed into this review's one commit, and no branch keeps it.

## Mismatches

Five, all on one point: the age at which a judge must leave from 1 January 1989 to 21 November 1992.

- `r140_retirement_at_sixty_seven_on_1_january_1989`, withdrawn. The case expected sixty-seven years on 1 January 1989.
- `r140_retirement_at_sixty_six_on_1_january_1990`, withdrawn. The case expected sixty-six years on 1 January 1990.
- `r140_retirement_at_sixty_six_on_31_december_1990`, withdrawn. The case expected sixty-six years on 31 December 1990.
- `r140_retirement_at_sixty_five_on_1_january_1991`, withdrawn. The case expected sixty-five years on 1 January 1991.
- `r140_retirement_at_sixty_five_on_21_november_1992`, withdrawn. The case expected sixty-five years on 21 November 1992.

Each case rests on the words of the transitional provision 28 as the mirror holds them: «Durante 1989, los que vayan cumpliendo sesenta y siete años.», «Durante 1990, los que vayan cumpliendo sesenta y seis años.» and «A partir del 1 de enero de 1991, la jubilación será a los sesenta y cinco años.» On each of the five days the cell answers that the tenure is undetermined, with a gap that names the first additional provision of the Organic Law 7/1988 of 28 December. The cell's notes say that a person read that law in the official gazette, that it replaced the scale from 1 January 1989 without amending the words of the transitional provision, and that the consolidated text therefore still shows them.

The convention given with the assignment, before the cases, covers this: a part under a law that changed a regime without amending the words of the text the mirror holds, when it is known to have done so, is a gap that names that law. The reader knew the convention and did not know which regime it meant. The mirror at the pin gives no sign of the law of 1988: no snapshot carries an editor's note, the transitional provision 28 has no wording between 3 July 1985 and 22 November 1992, and the pinned manifest has no norm of that id. The reader took the convention to be about the years from 1992 to 2000, on the transitional provision 36, and wrote the two cases on those years to hold for a gap; there the cell answers seventy years. The five cases on the years from 1989 to 1992 said what the mirror's words say.

The reader read only the mirror at the pin and could not read the law of 1988, so the reader cannot say from the text that the cell's gap is right. Under the convention it is, and the cell's answer stands. No amendment is asked for. The cell's notes say that the figure waits for the mirror to hold that law.

Where the cases hold, the cell answers as they expected. Until 2 July 1985 each of the five parts is undetermined, with a gap that names the laws of the repealing provision. From 3 July 1985 any eligible person applies; the steps that appoint are an examination and then the decision of the General Council of the Judiciary; no step confirms; and the one way to remove is for a stated cause by the council's decision, the first of the forms the cases allow. The tenure has no length and the age is seventy years until the end of 1986, sixty-nine in 1987, sixty-eight in 1988, seventy from 22 November 1992, the first of the two answers the cases allow there, seventy-two from 24 December 2000, seventy-one in 2004, seventy from 1 January 2005 and seventy-two from 1 October 2015.

Two things in the cell's answer are pinned by no case of the reader's. They make no case fail, and each is a point the reader's notes had left open:

- The age from 3 July to 31 December 1985. The cell answers seventy years, on the first two sentences of the scale. Its notes say that no text in the mirror makes a judge leave for age in those months, and that the text in force sets seventy as the age and 1 January 1986 as the first day anyone leaves for it. The reader's one case says only that the answer then is not sixty-five.
- Who holds the examination. The cell names the General Council of the Judiciary until 23 December 2000, since the council names the board, and `other "Comisión de Selección"` from 24 December 2000, since the commission calls the examination. From 3 July 1985 to 8 December 1994 the Minister of Justice approved the rules of the examination, and the cell's notes quote article 434.1, by which the centre then depended on the Ministry of Justice. The reader's cases name no actor for the examination.

## Provisions that only one side found

The cell cites thirty-three quotes from twenty-five snapshots: articles 117 and 122 of the Constitution; and, of the Organic Law 6/1985, article 301 in four wordings, article 302 in three, article 305 in the first, article 306 in those of 2000 and 2004, article 307 in four, articles 378 and 388, article 379 in two, article 386 in those of 1992 and 2015, article 634, the transitional provision 28 in the first wording and the transitional provision 36. The reader listed all twenty-five. The reader alone listed forty more, and `review.toml` says of each why it bears on the rule or does not.

The cell's notes quote or name twenty-eight of the forty and come to the same view of each. They do not name twelve: articles 1, 15, 127, 129, 131, 137, 298, 309, 316, 385 and 420 in the first wording, and article 600. None of the twelve changes a part of the answer: article 316 says what articles 307 and 634 say, and articles 129, 137 and 600 are on how the council's bodies agree, which the cell writes as a decision. No provision that the cell cites is missing from the reader's list.

The cell's notes also read what the reader did not list. In the mirror: article 434 in two wordings and article 560; the reader read article 560 only at the lines a search named, and article 434 not at all before the cases. Read for this review, article 434 in the first wording and article 560 have the sentences the notes quote. Outside the mirror: the Organic Law 7/1988, the Organic Law 7/1992, the Organic Law 9/2000 and the other laws that amended the Organic Law 6/1985, which the cell's notes say a person read in the official gazette. The reader did not read them.

## Citations

Each of the cell's thirty-three quotes was searched for, whole, in its snapshot at the pinned commit `b09dbade90a1`. All thirty-three are there once as written.

- `c117` and `c117causes`: paragraphs 1 and 2 of article 117 of the Constitution. They support that the judges are irremovable and are removed or retired only for the causes of the law.
- `c122` and `c122council`: paragraphs 1 and 2 of article 122. They support that the judges' statute and the council's powers over appointments are left to the organic law.
- `j301y1985`, `j301y2000`, `j301y2003` and `j301y2015`: the same words of article 301 in four wordings, «se producirá mediante la superación de oposición libre». They support the application. The words are once in the wording of 1994 too, so that wording needs no version.
- `j302y1985`, `j302y1994` and `j302y2004`: the opening words of article 302, the same in each wording. They support that any person who meets its conditions may sit the examination.
- `j305`: the first sentence of article 305 in the first wording. It supports the council's naming of the board. It is once in the wording of 1994 and is not in that of 2000.
- `j306y2000` and `j306y2004`: the call of the examination by the Comisión de Selección, the same words in each wording.
- `j307y1985`, `j307y1994`, `j307y2004` and `j307y2012`: the appointment by the council's order, the same words in each wording. They are once in the wordings of 2019 and 2021 too.
- `j634`: article 634.2. It supports the same from 30 June 2013.
- `j378`: article 378.1. It supports the tenure with no length.
- `j379y1985` and `j379y1994`: article 379.2, the same words in each wording. With `j388`, article 388, they support the removal for cause by the council's decision.
- `j386y1992` and `j386y2015`: the first sentence of article 386.1, the same in each wording; `j386extend`: the second paragraph of article 386.1 in the wording of 2015. They support seventy years, and seventy-two from 1 October 2015.
- `t28`, `t28first`, `t28y1986`, `t28y1987` and `t28y1988`: the opening of the transitional provision 28 and its sentences for 1 January 1986 and for 1986, 1987 and 1988. None is in the wording of 22 November 1992.
- `t36y2003` and `t36y2004`: the two sentences of the transitional provision 36.

Each version cites each provision in the wording in force on its first day.

The five searches that the cell's notes report were run again at `b09dbade90a1`, and each names what the notes say. The first names the transitional provision 28 in both wordings and the transitional provision 36. The second names those and the transitional provision 37. The third names article 117 of the Constitution, article 25 of the Organic Law 2/1979, and article 46 and the third additional provision of Law 50/1981. The fourth finds the Organic Law 6/1985 alone and none of the four ids among the 29 norms. The fifth finds no file for article 599. The snapshots of the wordings of 1992, 2000 and 2015 name the gazette ids the notes give.

## The mutation check

`owl review --mutants` found eighteen places to change and made eight changes. All eight were caught:

- the first day of each of the first five versions, one day later, those of 1978, 1985, 1987, 1988 and 1989: caught, five times;
- the age of each of the first three versions that set one, one year up, seventy, sixty-nine and sixty-eight: caught, three times.

The check runs the cell's cases and this review's against each change. It was run with the thirty-seven cases that hold.

This review's thirty-seven cases alone were then run against copies of the encoding in a folder outside the checkout, each with one change: the eighteen places, which are the first day of each of the ten versions one day later and the age of each of the eight versions that set one, one year up. They notice sixteen. They do not notice two:

- The first day of the version of 1 January 1989, one day later. The reader's case on that day is one of the five withdrawn, and no other case is on a day from 1 January 1989 to 21 November 1992. A case that says that the tenure is a gap on 1 January 1989 would have caught it.
- The first day of the version of 22 November 1992, one day later. The reader's case on that day holds for seventy years and for a gap, and with the change that day answers with the gap of the version before. A case that says seventy years on 22 November 1992 would have caught it.

The cell's own cases, run alone in the same way, notice all eighteen.

## Not checked

- The quotes against the official editions of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The Organic Law 7/1988 of 28 December. The mirror does not hold it, and the reader did not read it anywhere else. That it replaced the scale of the transitional provision 28 from 1 January 1989, and what ages it set, rests on the cell's notes alone.
- The Organic Law 7/1992, the Organic Law 9/2000 and the law published as BOE-A-2015-8167, which made the wordings of article 386 and of the transitional provisions 28 and 36 that the cell cites, and their own transitional rules. The mirror does not hold them. The cell's notes say that a person read them and that none sets an age for any day.
- The laws on the judiciary in force before 3 July 1985. The mirror holds none.
- The days of the later wordings. Only the final provision of the Organic Law 6/1985 says when it came into force; the other days are the mirror's.
- What age held from 3 July to 31 December 1985, and who holds the examination. The reader's notes left both open, and the reader does not settle them.
- Article 599 of the Organic Law 6/1985, for which the mirror at the pin holds no file.
- Articles 304 in the wordings of 1997, 2004 and 2015, the provisions read only at the lines a search named, and the other hits of the reader's searches.
- The texts that the mirror has gained since the pin. The reader read the pin's texts only.
- That the mirror's chain of wordings of each provision is complete.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Fable 5.2, from the same account: two models of one family, which is the weaker case of a dual-model reading. The reader knew the cited articles from the comment of `cell.toml`, and the five conventions of the assignment.
