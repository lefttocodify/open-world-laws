# Spain's chief prosecutor: review 129

A dual-model reading, assigned by issue #129 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell.

This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Prosecution/Chief/V1.lean`. It asks who appoints the chief prosecutor and whether the executive can instruct them, and answers with three outcomes: Core's appointment, the actors outside the service who may instruct the chief prosecutor in a particular case, and those who may give general instructions, on policy and priorities. Each list is empty where the text says that no one may, and `noRule` where the text says nothing on instructions. The topic leaves out deputies and councils of prosecutors, special prosecutors, whether an instruction may be refused or must be written, and private prosecution.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names article 124 of the Constitution and articles 8, 11, 29, 31 and 55 of the Organic Statute of the Public Prosecution Service, Law 50/1981. `Local.lean` has no fact, and its comment says that there is one Fiscal General del Estado, chosen in one way. So the reader knew these provisions before the search.
- Core's `OWL/Core/Appointment.lean`, `Tenure.lean`, `Step.lean`, `Outcome.lean`, `Blocker.lean` and `Same.lean`, and the paragraph of `docs/core.md` headed "One shape for every appointment".
- Zedland's cases on the same topic, `OWL/World/ZZ/Cells/GovProsecutionChief/Cases.lean`, for the shape of a case. Its law is invented.
- The assignment, which gave six conventions decided for this cell, and said that they may be read before the cases. The rules for appointments in `docs/core.md`: the head of state's appointment is the last step of `appoint`, and a body on whose proposal the head of state appoints is the mover of `nominate` where no text sets how it settles its proposal. A hearing of the candidate before a committee, an oath and the taking of office are not steps. A part that the Constitution leaves open while an older law the mirror does not hold was in force is undetermined with a `gap` naming that law, not `delegated`. A term that no text writes is `noRule`, and a mandate that «no podrá ser renovado» is `.total 1`, with any exception in the notes. The cell reads a sentence by its words and does not narrow it by another text that says less. A request that the holder resolves is not an instruction, and a ruling on whether the holder must abstain from a case is not one either. So the reader knew, before the cases, the form of several parts of the cell's answer, and not its versions, its lists of instructions or its ways to remove.
- The conventions of the earlier assignments that bear on this cell: an act the text obliges a body to do is not a step; and, from the answer to review 124, a hearing and a report before a vote are not steps.
- The text mirror at the pinned commit `a23bcefb8931`, whose folder `ES` holds 28 norms.

Seen before the cases: the same author's cells read for reviews 64, 65, 74, 77, 79, 80, 87, 97, 103, 107, 109, 111, 115, 116 and 124 earlier in the same session. The branch was started without listing `main`'s log, and the reader saw no subject line of the commit that added this cell. Pull request #126 and its description were not opened.

Seen by accident, after the cases were written and before they were committed: the lint, run on the review's files before the commit, refused one case's name, `council_of_ministers_removes_for_cause_from_11_october_2007`, as declared twice. So the cell's own cases hold a case of that name, and the reader learned from it that the cell says that the Council of Ministers removes for cause from 11 October 2007. The reader's case was renamed `r129_cause_found_by_the_council_of_ministers_ends_the_mandate` and nothing else in the cases was changed after that: the dates, the forms of a removal that the cases allow and every statement were already written.

The search of the mirror, in every snapshot of the 28 norms in `ES` at `a23bcefb8931`: `Fiscal General del Estado`, `Fiscal General`, `Fiscal del Tribunal Supremo`, `Fiscal del Reino`, `interesar del Fiscal`, `órdenes o indicaciones`, `Estatuto del Ministerio Fiscal`, `estatuto orgánico del Ministerio Fiscal`, `Fiscalía General del Estado`, `idoneidad`, `comparecencia de la persona` and `candidato propuesto`; in the Organic Statute alone, `cesado`, `mandato`, `renovado`, `Ministro de Justicia`, `Ministerio de Justicia`, `Consejo de Ministros`, `Gobierno` and `instrucciones`; `Ministerio Fiscal` in the Constitution, the Government Act and the two chambers' Standing Orders; and `directrices` in the Organic Statute, the Constitution and the Government Act.

- `Fiscal General del Estado` and `Fiscal General` name article 124 of the Constitution; forty-four provisions of the Organic Statute (`boe-a-1982-837`); article 37 of the Organic Law of the Constitutional Court; article 25 of the Organic Law 3/1981; articles 27 and 42 of `boe-a-1982-11584`; article 6 of the electoral law; thirteen provisions of the Organic Law of the Judiciary (`boe-a-1985-12666`); and article 26 of `boe-a-2015-3444`. Outside the Organic Statute each was read at the line that names the holder. Those of the Organic Law of the Judiciary that bear on the appointment are its article 108.4, its article 127, its article 560.1 and its article 570 bis, each of which has the Consejo General del Poder Judicial heard before the appointment. The others are on what the holder does or is sent, on who may not be a Deputy or a Senator, on which court hears cases against the holder, and on the situation of judges who take the office.
- `Fiscal del Tribunal Supremo` names ten articles of the Organic Statute and two provisions of the Organic Law of the Judiciary, listed and not read beyond article 28. `Fiscal del Reino` names nothing.
- `interesar del Fiscal` names article 8 of the Organic Statute and nothing else. `órdenes o indicaciones` names its article 55 and nothing else.
- `Estatuto del Ministerio Fiscal` names the second final provision of the Organic Statute, two articles of `boe-a-1982-11584` and the ninth additional provision of the Organic Law of the Judiciary; the last three were listed and not read. `estatuto orgánico del Ministerio Fiscal` names article 124 of the Constitution, three provisions of the Organic Statute, and provisions of the Organic Law of the Judiciary and of `boe-a-2000-641` that were listed and not read.
- In the Organic Statute, `cesado` names articles 29, 36 and 41; `mandato` articles 20, 31 and 41 and the eighth transitional provision; `renovado` article 31; `Consejo de Ministros` articles 9 and 31. `Gobierno`, `Ministro de Justicia` and `Ministerio de Justicia` name twenty-nine provisions, read at the lines that name them but for the lines on the regional governments: beyond articles 8, 9, 11, 28, 29 and 31 they are on the Government's appointments and removals of other prosecutors on the holder's proposal, on the number and staff of the offices, on discipline and on the service's means. `instrucciones` names sixteen provisions; articles 22, 25, 26 and 27, on the instructions given inside the service, were read, and the others were listed and not read.
- `directrices` names, in those three norms, article 13 of the Organic Statute in its wording of 11 October 2007, article 150 of the Constitution and articles 2, 4 and 5 of the Government Act, none of which but the first names the prosecution service.
- `Ministerio Fiscal` names articles 76, 124, 126 and 162 of the Constitution, articles 49 and 52 of the Standing Orders of the Congress and articles 60 and 193 of the Standing Orders of the Senate, and nothing in the Government Act. `idoneidad`, `comparecencia de la persona` and `candidato propuesto` name article 29 of the Organic Statute. In the chambers' Standing Orders, `idoneidad` names articles 184 and 185 of the Senate's, on the persons the Senate chooses, and `candidato propuesto` names articles 171, 172 and 177 of the Congress's, on the candidate to President of the Government; no provision of either names the Fiscal General del Estado.

These were read in full: article 124 of the Constitution and its final provision; articles 1, 2, 6 to 11, 25 to 31 and 55 of the Organic Statute in each wording the mirror holds, its article 22 in its wordings of 1982 and 2007, its article 13 in the wording of 2007, its two final provisions and its ninth transitional provision. The mirror's record of the Organic Statute gives its publication on 13 January 1982 and its first day in force as 2 February 1982.

## Provisions found

Of the Constitution, in the wording in force from 29 December 1978, in Castilian:

- Article 124.4: «El Fiscal General del Estado será nombrado por el Rey, a propuesta del Gobierno, oído el Consejo General del Poder Judicial.» Who proposes, who is heard and who appoints. Article 124.2 has the service act «conforme a los principios de unidad de actuación y dependencia jerárquica y con sujeción, en todo caso, a los de legalidad e imparcialidad», and article 124.3 says «La ley regulará el estatuto orgánico del Ministerio Fiscal.» The article says nothing of a term, of removal or of instructions.
- The final provision: the Constitution comes into force on the day of its publication, 29 December 1978 in the mirror's record, which is the cell's first day in `cell.toml`.

Of the Organic Statute, Law 50/1981, which the mirror holds from 2 February 1982:

- Article 29.1, in the first wording: «El Fiscal General del Estado será nombrado y cesado por el Rey, a propuesta del Gobierno, oído previamente el Consejo General del Poder Judicial, eligiéndolo entre juristas españoles de reconocido prestigio con más de quince años de ejercicio efectivo de su profesión.» The appointment again, and a removal by the same hands, with no cause stated. Article 29.2 has the holder swear before the King and take possession before the Supreme Court.
- Article 29, in the wording of 11 October 2007: its paragraph 1 says «será nombrado por el Rey» and no longer «cesado»; its paragraph 2 has the Government tell the Congress of its proposal «a fin de que pueda disponer la comparecencia de la persona elegida ante la Comisión correspondiente de la Cámara». The wording of 6 August 2024 adds to paragraph 1 who may not be proposed, and keeps the rest.
- Article 31, in the wordings of 2 February 1982 and of 30 March 1988: incompatibilities, pay, and the situation of a holder who comes from the service. No term.
- Article 31, in the wording of 11 October 2007. Paragraph 1: «El mandato del Fiscal General del Estado tendrá una duración de cuatro años. Antes de que concluya dicho mandato únicamente podrá cesar por los siguientes motivos», which are the holder's own request, an incompatibility or prohibition of the law, an incapacity or illness, a grave or repeated breach of the functions, and «cuando cese el Gobierno que lo hubiera propuesto». Paragraph 2: «El mandato del Fiscal General del Estado no podrá ser renovado, excepto en los supuestos en que el titular hubiera ostentado el cargo durante un periodo inferior a dos años.» Paragraph 3: «La existencia de las causas de cese mencionadas en los apartados a), b), c) y d) del número anterior será apreciada por el Consejo de Ministros.» The term, the limit, the end with the Government, and the removal for cause.
- Article 8, in its only wording: «El Gobierno podrá interesar del Fiscal General del Estado que promueva ante los Tribunales las actuaciones pertinentes en orden a la defensa del interés público.» The Government speaks to the service through the Minister of Justice and the holder, and the holder, having heard the Junta de Fiscales de Sala, «resolverá sobre la viabilidad o procedencia de las actuaciones interesadas y expondrá su resolución al Gobierno de forma razonada». A request that the holder resolves.
- Article 55, in its only wording: «Tampoco podrá recibir ningún miembro del Ministerio Fiscal órdenes o indicaciones relativas al modo de cumplir sus funciones más que de sus superiores jerárquicos.» «Respecto del Fiscal General del Estado se estará a lo dispuesto en el artículo octavo y siguientes.»
- Article 28. First wording: «Cuando se trate del Fiscal General del Estado resolverá el Ministro de Justicia», on whether the holder must abstain from a case. From 11 October 2007 the Junta de Fiscales de Sala decides, and the wording of 6 August 2024 sets how.
- Article 9, in both wordings: the yearly report to the Government, and the holder informs the Government when it asks «y no exista obstáculo legal». Article 11, in both wordings: the regional governments' requests, which the holder resolves.
- Article 2.1, in both wordings: the service is «integrado con autonomía funcional en el Poder Judicial». Article 7: it acts «con plena objetividad e independencia».
- Articles 22.2 and 25, in the wordings named in `review.toml`, and article 27: the orders and instructions that the holder gives inside the service, and what a prosecutor does who thinks one unlawful. Article 13.3, in the wording of 11 October 2007: the technical secretariat of the holder's office takes the service's work on international judicial cooperation «en el marco de las directrices de política exterior emanadas del Gobierno».
- The second final provision: «Queda derogado el Estatuto del Ministerio Fiscal de veintiuno de junio de mil novecientos veintiséis.» The mirror does not hold that Statute.
- The ninth transitional provision, of 11 October 2007: whoever holds the office that day stays until one of the causes of article 31.1 applies.

Of the Organic Law of the Judiciary:

- Article 108.4, in its wordings of 3 July 1985 and 9 December 1994: «El Consejo General será oído con carácter previo al nombramiento del Fiscal General del Estado.» Article 560.1, in its wordings of 30 June 2013, 18 January 2019 and 16 June 2021, and article 570 bis, in its wordings of 31 March 2021 and 29 July 2022, each list among the Council's attributions «Ser oído por el Gobierno antes del nombramiento del Fiscal General del Estado.» They restate the hearing of article 124.4.

Read and not listed: articles 1, 6, 10, 26 and 30 of the Organic Statute, its first final provision, the wordings of its article 22 of 2003, 2005 and 2025, and article 127 of the Organic Law of the Judiciary, read at one line.

No text in the mirror is the Statute of 1926, the regulation that the first final provision of the Organic Statute sends to, or the Organic Law 4/1987 that its article 22 names for the military jurisdiction.

## Points the text leaves open

- The time before 2 February 1982. Article 124.4 gives the proposal, the hearing and the appointment, and nothing else. The Statute of 1926 was in force until the Organic Statute repealed it, and the mirror does not hold it. By the convention given with the assignment, the parts that the Constitution leaves open are undetermined with a gap that names that law. The cases take the term, the removal and both lists of instructions as such gaps, and pin nothing on whether another body had to approve the appointment then.
- Whether the Council's hearing reaches a removal under the first wording of article 29.1. The sentence says «nombrado y cesado por el Rey, a propuesta del Gobierno, oído previamente el Consejo General del Poder Judicial», and article 124.4 and the Organic Law of the Judiciary speak of the hearing before the appointment alone. Read by its words, as the convention asks, the sentence puts the hearing before both acts. One case says so; the cases on who removes hold with or without the hearing.
- How a removal is written. Under the first wording the cases hold for the King's decision for any reason, with or without the Government's proposal as a step before it and with or without the hearing. Under the wording of 2007 the text says who finds the cause, the Council of Ministers, and no longer says who decrees the end; the cases hold for the Council of Ministers' decision for cause, with or without the King's act after it.
- The holder's own request and the end of the Government. Article 31.1 a) and e), wording of 2007. The first is not a removal; the second is written in the tenure as the actor whose end ends the mandate.
- The exception to the single mandate, for a holder who served less than two years. By the convention the limit is `.total 1` and the exception is for the cell's notes.
- Whether the text says that no one may instruct the holder, or says nothing. Article 55 forbids any member of the service orders or indications but from hierarchical superiors, and then says that for the holder «se estará a lo dispuesto en el artículo octavo y siguientes». Articles 8 to 11 give the Government and the regional governments requests that the holder resolves, and reports. By the conventions, the sentence of article 55 is read by its words and a request that the holder resolves is no instruction. The cases take both lists as empty from 2 February 1982, and the list of instructions in a case as empty to this day.
- The foreign-policy guidelines of article 13.3, from 11 October 2007. They bind the work of one unit of the holder's office in one field, and the text does not call them instructions to the holder. Whether they put the Government in the list of general instructions, the reader does not settle: the case on that list in 2026 holds for an empty list and for the Government alone.
- The Minister of Justice's ruling on the holder's abstention under the first wording of article 28. By the convention it is no instruction.
- The hearing of the candidate before a committee of the Congress, from 11 October 2007. By the convention it is no step, and no chamber votes.
- The wordings of 6 August 2024. Who may not be proposed is not a part of the answer, and how the holder's abstention is decided is none either. One case says that the answer that day is the answer of the day before.

## Cases

Twenty-five cases, written from the text alone and committed with the provisions before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. Each case pins one point, on one day or on the days of one wording.

- The day before the Constitution was published is outside the cell's coverage.
- The Constitution alone, five cases: on 29 December 1978 only the Government puts a name forward; the Council is heard and the King appoints; the term and the removal are gaps; both lists of instructions are gaps; and on 1 February 1982 the same still holds.
- The first wording of the Organic Statute, nine cases: no term is written, on 2 February 1982 and in 1995; the King removes for any reason; no way to remove is for cause; the Council is heard before a removal; the appointment is the Constitution's and no other body must approve; no one instructs in a case; the Minister who rules on abstention is in neither list; no one gives general instructions; and on 10 October 2007 there is still no term and the removal is still at will.
- The wording of 2007, six cases: four years, one mandate and the end with the Government, each on 11 October 2007; the whole tenure in 2026; removal for cause on the Council of Ministers' finding, on 11 October 2007 and in 2026; and no removal at will.
- In 2026, three cases: the appointment is still the Constitution's and no other body must approve; no one instructs in a case; and no one but at most the Government gives general instructions.
- The wording of 6 August 2024 changes no part of the answer.

No case says that the answer leaves nothing open, and none looks at the name of a branch or at the words of a gap.

## After the encoding was read

All twenty-five cases hold, and they are in `Cases.lean` as they were committed before the encoding was read, in the commit before the one that records the review. Nothing in the cases changed after the encoding was read.

## Mismatches

None.

The cell has three versions. Until 1 February 1982 only the Government puts a name forward, the steps that appoint are the hearing of the Consejo General del Poder Judicial and the King's decision, no step confirms, and the term, the removal and both lists of instructions are each undetermined with a gap that names the Statute of 21 June 1926. From 2 February 1982 the appointment is the same, the term is `noRule`, the one way to remove is at will, by the Government's proposal, the Council's hearing and the King's decision, and both lists of instructions are empty. From 11 October 2007 the term is four years, with one mandate in a lifetime, ending with the Government; the one way to remove is for cause, by the Council of Ministers' decision; and the rest is the same. The reader's cases expected the same: the removal of the first wording is the second of the three forms with the hearing that the cases allow, and the removal of the wording of 2007 is the first of the three forms that the cases allow.

On the points the reader's notes left open, the cell's notes come to the same view on the time before 2 February 1982, on the hearing before a removal under the first wording of article 29.1, on the holder's own request and the end of the Government, on the exception to the single mandate, on article 55 and the requests of articles 8 to 11, on the ruling of article 28, on the hearing of the candidate before a committee of the Congress, and on the wordings of 6 August 2024.

One point the reader's notes left open is not in the cell's notes. It makes no case fail, and the reader does not settle it:

- The foreign-policy guidelines of article 13.3 of the Organic Statute, from 11 October 2007. In that wording the technical secretariat of the holder's office takes the service's work on international judicial cooperation «en el marco de las directrices de política exterior emanadas del Gobierno». The cell's list of general instructions is empty from that day, and its notes say that no text gives anyone outside the service an order or an indication to the holder. They do not name article 13, and the cell's four searches do not use `directrices`: the terms of its search for who may direct the holder, run again, name no wording of article 13. The guidelines are the Government's, they are general, and they bind the work of one unit of the holder's office in one field; the text does not call them instructions and does not address them to the holder. Whether they put the Government in the list of general instructions from 11 October 2007, the text does not say in terms. The reader's case on that list in 2026 holds for an empty list and for the Government alone.

It goes to the coordinator with this review.

## Provisions that only one side found

The cell cites fifteen quotes from nine snapshots: article 124 of the Constitution; articles 8 and 55 of the Organic Statute; its articles 11 and 29, each in the wordings of 2 February 1982 and 11 October 2007; and its article 31 and its ninth transitional provision in the wording of 11 October 2007. The reader listed all nine. The reader alone listed twenty-five more, and `review.toml` says of each why it bears on the rule or does not: the Constitution's final provision; of the Organic Statute, article 29 in the wording of 2024, article 31 in its first two wordings, article 28 in its three wordings, article 9 and article 2 in two wordings each, articles 7, 22 and 27, article 13 in the wording of 2007, article 25 in two wordings and the second final provision; and of the Organic Law of the Judiciary, article 108 in two wordings, article 560 in three and article 570 bis in two.

The cell's notes say what most of them say and come to the same view. They do not name the Constitution's final provision or article 13 of the Organic Statute, and they name its article 22 only among the hits of a search; article 13 is the point above. No provision that the cell cites is missing from the reader's list.

The cell's notes also read what the reader did not list: the third paragraph of the Constitution's repealing provision, article 10 of the Organic Statute and article 127 of the Organic Law of the Judiciary. The reader read article 10 before the cases, and article 127 at the line that names the holder. The reader did not read the repealing provision before the cases; read for this review, its snapshot has the sentence the cell's notes quote.

## Citations

Each of the cell's fifteen quotes was searched for, whole, in its snapshot at the pinned commit `a23bcefb8931`. Thirteen are there once as written. Two, `s31causes` and `s55`, are there once when a run of white space is read as one space: the first runs over the lettered causes of article 31.1, and the second over the second and third paragraphs of article 55, which the snapshots set in paragraphs of their own.

- `a124` and `a124law`: the fourth and third paragraphs of article 124 of the Constitution. They support the Government's proposal, the Council's hearing and the King's appointment, and that a law sets the service's statute.
- `s29`: article 29.1 in the wording of 2 February 1982. It supports the removal by the King on the Government's proposal with the Council heard, and it is the evidence of the term's `noRule`. It is in no later wording.
- `s29y2007` and `s29hearing`: article 29.1 and 29.2 in the wording of 11 October 2007. They support the appointment, and that the committee of the Congress hears the candidate and does not vote. Both are once in the wording of 6 August 2024 too, so that wording needs no version.
- `s31term`, `s31causes`, `s31renew` and `s31council`: article 31.1, 31.2 and 31.3 in the wording of 11 October 2007. They support the four years, the causes and the end with the Government, the single mandate, and the Council of Ministers' finding.
- `t9`: the ninth transitional provision. It supports the reading of the single mandate as one in a lifetime.
- `s55`, `s8` and `s8resolve`: the second and third paragraphs of article 55, article 8.1 and the second paragraph of article 8.2. They support the empty lists of instructions.
- `s11` and `s11y2007`: article 11 in each wording, each in its own wording alone. They support that a regional government's request is resolved by the holder.

The four searches that the cell's notes report were run again at `a23bcefb8931`, the first and the fourth on whole words. They name what the notes say they name. The first, in the Organic Statute, names article 29 alone before 11 October 2007, and from that day article 31, the ninth transitional provision and articles 5, 22 and 36, with article 41 from 3 April 2025. The second, `Fiscal General del Estado` in all 28 norms, names the provisions the notes list. The third names article 55 alone for `indicaciones`, articles 9 and 31 for `Consejo de Ministros`, and for the other terms the articles the notes group. The fourth names provisions of the Organic Statute alone.

## The mutation check

`owl review --mutants` found five places to change and made seven changes. Six were caught and one is invalid:

- the first day of each of the three versions, one day later: caught, three times;
- the four years, one up and one down: caught, twice;
- the single mandate, two for one: caught;
- the single mandate, none for one: invalid, since the encoding does not build with it.

The check runs the cell's cases and this review's against each change.

This review's cases alone were then run against copies of the encoding in a folder outside the checkout, each with one of the six valid changes. They notice all six.

## Not checked

- The quotes against the official editions of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The days the Organic Statute and its wordings of 2007 and 2024 came into force. No provision of it in the mirror says; the mirror's record gives 2 February 1982 for the first wording, and its snapshots are dated 11 October 2007 and 6 August 2024. The cell's notes say the same.
- The Statute of 21 June 1926, the regulation that the first final provision of the Organic Statute sends to, and the Organic Law 4/1987 that its article 22 names. The mirror holds none of them, so what the first says of the term, the removal and the instructions before 2 February 1982 could not be read.
- Whether the guidelines of article 13.3 of the Organic Statute are general instructions to the holder. The text does not say in terms, and the reader does not settle it.
- Whether a removal under the wording of 2007 ends with an act of the King. The text no longer says who decrees the end; the cell's notes say that no text in the mirror gives the removal to the King, and the reader's cases hold either way.
- The hits of the searches beyond the provisions named above.
- That the mirror's chain of wordings of each provision is complete.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Fable 5.2, from the same account: two models of one family, which is the weaker case of a dual-model reading. The reader knew the cited articles from `cell.toml`, the form of several parts of the answer from the six conventions given with the assignment, and, from the lint's refusal of a name before the cases were committed, that the cell has a case on the Council of Ministers' removal for cause from 11 October 2007.
