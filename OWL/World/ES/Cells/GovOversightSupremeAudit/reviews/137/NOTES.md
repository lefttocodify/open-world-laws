# Spain's supreme audit body: review 137

A dual-model reading, assigned by issue #137 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell.

This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Oversight/SupremeAudit/V1.lean`. It asks who appoints the head of the public audit body and to whom the body reports, and answers with two parts: Core's appointment for the head, who is the president where the body is a board or a court, and the list of the actors to whom the body must report its findings. Where the text says nothing on reports, that list is `noRule`. The topic leaves out the body's other members, its powers, the audit bodies of regions and cities, and whether the reports are published.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names article 136 of the Constitution, articles 10, 12, 13, 21 and 29 of the Organic Law 2/1982 of the Tribunal de Cuentas and articles 3, 21, 25 and 28 of Law 7/1988 on its functioning. The comment of `Local.lean` says that there is one Tribunal de Cuentas, whose President is chosen in one way. So the reader knew these provisions before the search.
- Core's `OWL/Core/Appointment.lean`, `Tenure.lean`, `Step.lean`, `Actor.lean`, `Vote.lean` and `Outcome.lean`, and the paragraph of `docs/core.md` headed "One shape for every appointment".
- Zedland's cases on the same topic, `OWL/World/ZZ/Cells/GovOversightSupremeAudit/Cases.lean`, for the shape of a case. Its law is invented.
- The assignment, which gave no convention of its own and set the same terms as the earlier ones. The conventions of the earlier assignments that bear on this cell: an act the text obliges a body to do is not a step; the head of state's appointment is the last step of `appoint`, and a body on whose proposal the head of state appoints is the mover of `nominate` where no text sets how it settles its proposal; a part that the Constitution leaves open while an older law the mirror does not hold was in force is undetermined with a `gap` that names that law; no gap where the Constitution's own words give a part of the answer; and an appointment is the first round the text sets.
- The text mirror at the pinned commit `b09dbade90a1`, whose folder `ES` holds 29 norms.

Seen before the cases: the same author's cells read for reviews 64, 65, 74, 77, 79, 80, 87, 97, 103, 107, 109, 111, 115, 116, 124, 129 and 133 earlier in the same session. The branch was started without listing `main`'s log, and the reader saw no subject line of the commit that added this cell. The cell's pull request and its description were not opened.

The search of the mirror, in every snapshot of the 29 norms in `ES` at `b09dbade90a1`: `Tribunal de Cuentas`, `Presidente del Tribunal de Cuentas` and `Consejeros de Cuentas`; and in the Organic Law 2/1982 and Law 7/1988 alone, `Presidente del Tribunal`, `El Presidente`, `al Presidente`, `reeleg`, `reelec`, `renovaci`, `nuevo mandato`, `removid`, `cesar`, `cese` and `Rey`; in the first alone, `separa`, `Cortes Generales`, `Gobierno` and `Asamblea`; and in the second alone, `del Presidente`, `al Gobierno` and `el Gobierno`.

- `Tribunal de Cuentas` names 119 provisions: articles 136 and 153 of the Constitution; thirty-eight provisions of the Organic Law 2/1982 (`boe-a-1982-11584`); forty-eight of Law 7/1988 (`boe-a-1988-8678`); article 199 of the Standing Orders of the Congress; six provisions of the Organic Law 5/1985 on the general electoral regime; and twenty-four provisions of seven other norms. Outside the two laws on the court, the reader read article 136 of the Constitution in full, its article 153 at its letter d), article 199 of the Standing Orders of the Congress in both wordings and article 134 of the Organic Law 5/1985 in its third paragraph; the others were listed and not read.
- `Presidente del Tribunal de Cuentas` names article 29 and the first transitional provision of the Organic Law 2/1982 and article 93 of Law 7/1988, and nothing else. `Consejeros de Cuentas` names twelve provisions of the first and thirteen of the second.
- In the Organic Law 2/1982: the three forms of `Presidente` name articles 19, 20, 21, 22, 28, 29, 35 and 36 and the first transitional provision; `reeleg`, `reelec`, `renovaci` and `nuevo mandato` name nothing; `removid`, `cesar`, `cese` and `separa` name six provisions, articles 36 and 42 and the second transitional provision among them; `Rey` names article 29 alone; `Cortes Generales` names twelve provisions and `Asamblea` articles 12, 13, 14 and 45; `Gobierno` names eight: four for the court's own Comisión de Gobierno, article 10, article 32 on the prosecutor's appointment, the third final provision, and article 3.
- In Law 7/1988: the forms of `Presidente` name fifteen provisions, read in articles 2, 21 to 25 and listed in the others; `renovaci` names article 21 alone, for the renewal of the whole court, and `reeleg`, `reelec` and `nuevo mandato` name nothing; `removid`, `cesar` and `cese` name nineteen provisions, read in articles 3, 21 and 25 and listed in the others; `Rey` names article 21 alone; `al Gobierno` and `el Gobierno` name seven, read at the lines that name it but for the eleventh additional provision, which was not read.

These were read in full: article 136 of the Constitution; articles 1, 2, 10 to 14, 19 to 22, 28 to 31 and 33 to 36 of the Organic Law 2/1982 in the wording of 10 June 1982, its article 21 in the wording of 2015, its three final provisions and its first two transitional provisions; articles 1 to 3 and 21 to 28 of Law 7/1988 and its two final provisions. The opening of article 30 of the Organic Law in the wording of 2024 and of its article 1 in the wording of 2015 was read too. The mirror's record gives the Organic Law 2/1982 as published on 21 May 1982 and in force from 10 June 1982, and Law 7/1988 as published on 7 April 1988 and in force from 27 April 1988; no provision of either says when it comes into force.

## Provisions found

`review.toml` lists thirty-six provisions, each in the wording named there. Law text is quoted from the mirror in Castilian.

The Constitution (`boe-a-1978-31229`):

- Article 136. «El Tribunal de Cuentas es el supremo órgano fiscalizador de las cuentas y de la gestión económica de Estado, así como del sector público.» «Dependerá directamente de las Cortes Generales y ejercerá sus funciones por delegación de ellas en el examen y comprobación de la Cuenta General del Estado.» Its second paragraph: the court «remitirá a las Cortes Generales un informe anual en el que, cuando proceda, comunicará las infracciones o responsabilidades en que, a su juicio, se hubiere incurrido». Its third: «Los miembros del Tribunal de Cuentas gozarán de la misma independencia e inamovilidad y estarán sometidos a las mismas incompatibilidades que los Jueces.» Its fourth: «Una ley orgánica regulará la composición, organización y funciones del Tribunal de Cuentas.» It does not name a president.
- Article 153 d): the court controls the economic and budgetary activity of the regions' bodies. The final provision brings the Constitution into force on the day of its publication.

The Organic Law 2/1982 (`boe-a-1982-11584`), wording of 10 June 1982 unless said:

- Article 29: «El Presidente del Tribunal de Cuentas será nombrado de entre sus miembros por el Rey, a propuesta del mismo Tribunal en Pleno y por un período de tres años.»
- Article 21, in both its wordings: the Plenary is twelve members, one of whom is the President, and the prosecutor; its quorum is «dos tercios de sus componentes» and «sus acuerdos serán adoptados por mayoría de asistentes».
- Articles 19, 20 and 22: the court's organs, the President's powers and the governing committee. Article 30: the chambers designate the twelve members, six each, by three fifths, for nine years. Article 31: the presidents of the two sections.
- Article 36: «El Presidente y los Consejeros de Cuentas del Tribunal no podrán ser removidos de sus cargos sino por agotamiento de su mandato, renuncia aceptada por las Cortes Generales, incapacidad, incompatibilidad o incumplimiento grave de los deberes de su cargo.» Article 35.2: the disciplinary responsibility of the President and the members «se deducirá conforme establezca la Ley de funcionamiento del Tribunal». Article 33: the members have the incapacities and incompatibilities of judges.
- Article 12.1: the result of the audit is set out in reports, motions and notes «que se elevarán a las Cortes Generales», and where the audit is of a region, «el Informe se remitirá, asimismo, a la Asamblea Legislativa de la respectiva Comunidad». Article 13: the annual report that the court must send to the Cortes Generales, and «Idéntico informe será remitido anualmente a las Asambleas Legislativas de las Comunidades Autónomas». Article 14: the measures the court proposes. Article 10: the Plenary's declaration on the State's general account is raised to the chambers, «dando traslado al Gobierno». Article 1: the court «Depende directamente de las Cortes Generales».
- The first final provision repeals what opposes the law. The third gives the Government six months to send the Cortes a bill on the court's functioning. The first transitional provision sets up a joint committee of both chambers for the relations with the court. The second: «Los actuales Presidente y Ministros del Tribunal de Cuentas cesarán en sus cargos el día de la publicación de los nombramientos de los Consejeros de Cuentas».

Law 7/1988 (`boe-a-1988-8678`), wording of 27 April 1988:

- Article 21. «La elección del Presidente se efectuará, en votación secreta, por los Consejeros de Cuentas, reunidos en sesión el mismo día de su toma de posesión». «Para la elección de Presidente, en primera votación, se requerirá la mayoría absoluta de los Consejeros. Si ésta no se alcanzara, se procederá a una segunda votación, en la que resultará elegido quien obtuviere mayor número de votos.» Its third paragraph: where a member cannot attend, the election is valid «siempre que concurran las dos terceras partes de los Consejeros» and by the absolute majority of the members who make up the court. Its fourth: «Finalizado el periodo de tres años por el que es elegido», or on a vacancy, the members elect the President «por otro periodo igual» or for what is left of the three years or until the whole court is renewed. Its fifth: «Hecha la elección, se convocará, para el siguiente día hábil, al Tribunal en Pleno, que examinará la legalidad de aquélla y remitirá la propuesta al Presidente del Congreso de los Diputados que la elevará al Rey.» Its sixth: the oath before the King and the taking of office.
- Article 25. «El Presidente y los Consejeros de Cuentas del Tribunal cesarán en sus cargos por agotamiento de su mandato, renuncia aceptada por las Cortes Generales, incapacidad o incompatibilidad. También podrán cesar por haber incurrido en responsabilidad disciplinaria». But for the end of the mandate and a resignation, a file is needed, opened by the joint committee or by the Plenary, the Plenary «por mayoría simple de los asistentes» for incapacity or incompatibility and «por mayoría de tres cuartas partes de sus miembros de derecho» for a grave breach of duty. In a disciplinary file the Plenary approves the proposal by the same three quarters and sends it to the joint committee, which gives its opinion and puts the decision to the chamber that elected the member: «La Cámara a que corresponda adoptará su resolución por la mayoría legalmente exigida para la elección del cargo.» Its fourth paragraph lets the Plenary suspend the President or a member for a time.
- Article 28. The reports are set out in the annual report that the court must send «a las Cortes Generales y, en lo que les afecte, a las Asambleas Legislativas de las Comunidades Autónomas y a los Plenos de las Corporaciones Locales». Its third paragraph: «El Tribunal de Cuentas remitirá, asimismo, el Informe o Memoria al Gobierno de la Nación, a los Consejos de Gobierno de las Comunidades Autónomas o a los Plenos de las Corporaciones Locales, según corresponda.»
- Article 3: the Plenary approves the reports and raises them to the Cortes Generales, and opens the files on a member's incapacity, incompatibility or grave breach. Article 5: a dissenting vote goes with what the court sends to the Cortes, the regions' assemblies and the Government. Articles 1, 2, 22 and 23: the law's object, the President's powers, the members' renewal and the presidents of the sections.
- The first final provision: «Quedan derogadas la Ley de 3 de diciembre de 1953 sobre Organización, Funciones y Procedimientos del Tribunal de Cuentas del Reino, modificada por la 87/1961, de 23 de diciembre», with two older regulations. The second gives the Plenary three months to send the joint committee a draft of its internal rules.

Other norms:

- The Organic Law 5/1985 (`boe-a-1985-11672`), article 134.3, from 21 June 1985: the court sends the result of its audit of the electoral accounts «al Gobierno y a la Comisión establecida en la Disposición Transitoria Primera de la Ley Orgánica del Tribunal de Cuentas».
- The Standing Orders of the Congress (`boe-a-1982-5196`), article 199: what the Congress does on receiving the court's annual report.

Read and not listed: articles 2, 11 and 28 of the Organic Law 2/1982 and its second final provision; articles 24, 26 and 27 of Law 7/1988; and the later wordings named above.

No text in the mirror is the Law of 3 December 1953, the Law 87/1961, the regulations of 1935 and 1925, or the court's internal rules.

## Points the text leaves open

- The time before 10 June 1982. Article 136 of the Constitution names the court and its annual report to the Cortes Generales, and leaves its composition to an organic law. The Law of 3 December 1953 was in force, a President and Ministers of the court were in office, and the mirror does not hold that law. By the convention, each part of the appointment is a gap that names it. The report to the Cortes Generales is in the Constitution's own words, so the cases take the legislature in the list of reports from the first day.
- How the Plenary settles its proposal from 10 June 1982 to 26 April 1988. Article 29 gives the proposal to the Plenary and no text says how it is settled but the general rule of article 21.2, a quorum of two thirds and the majority of those present. Whether that rule is a text that sets how the body settles its proposal, so that the Plenary's vote is a step, or not, so that the court is the mover and the King's decision the only step, the rules for appointments do not say in terms. The cases hold for both.
- Who puts a name before the members. No text says. The cases hold for no rule and for the court itself as the mover, and until Law 7/1988 for a gap too.
- The choice from 27 April 1988. The members elect in a secret vote, by more than half of all of them in the first vote. The cases hold for a vote of the audit body by that majority, with or without the two thirds of article 21.3 beside it, and for an election by the audit body. The later votes of article 21.2 are later rounds. The Plenary, which the prosecutor sits on, then checks the election and sends the proposal on; the cases hold with or without that check as a step, and take the passing on by the President of the Congress as no step.
- The term. Three years, and a President chosen on a vacancy serves what is left. No text limits how often a member may be chosen again, and the cases take no limit. The President is a member for nine years; no case says whether the tenure ends with anything else.
- Removal from 10 June 1982 to 26 April 1988. Article 36 names the causes and no text in the mirror says who decides. The case says only that the removal is not determined then, and does not choose between a gap and a delegation.
- Removal from 27 April 1988. Article 25 gives a file opened by the joint committee or the Plenary, and for a disciplinary cause the Plenary's proposal by three quarters, the joint committee's opinion and the decision of the chamber that elected the member by the majority of the election. For incapacity and incompatibility it does not say in terms who decides. The removal is of the member, and the text does not say whether a President may lose the presidency alone. The case says only that the ways to remove are written and are not none.
- To whom the court reports. The legislature throughout. The regions' assemblies from 10 June 1982, by articles 12.1 and 13.2 of the Organic Law. The Government from 27 April 1988, by article 28.3 of Law 7/1988; before that day article 10 of the Organic Law has the declaration on the general account passed to the Government, and from 21 June 1985 article 134.3 of the Organic Law 5/1985 sends it the report on electoral accounts. The cases take the Government in the list only from 27 April 1988 and say nothing of it before. The councils of the local corporations of article 28 are not in any case.
- The days the two laws came into force are the mirror's.

## Cases

Thirty cases, written from the text alone and committed with the provisions before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. Each case pins one point, on one day. Every case's name opens with `r137_`, so that none can be the name of one of the cell's own cases.

- The day before the Constitution was published is outside the cell's coverage, and the day it was published is inside.
- The Constitution alone, four cases: on 29 December 1978 the court reports to the legislature; who puts a name forward, who appoints and who confirms are gaps; the term and the removal are gaps; and on 9 June 1982 the steps that appoint and the term still are.
- The Organic Law 2/1982 on its first day, nine cases: the King's decision is a step; every step is the Plenary's agreement or the King's decision; no one outside the court puts a name forward; no one confirms; three years; no limit on serving again; the removal is not determined; the court reports to the legislature; and to the regions.
- On 26 April 1988 the appointment is that of 10 June 1982.
- Law 7/1988 on its first day, ten cases: the members' choice is a step; the King's decision is a step; every step is the members' choice, the Plenary's check or the King's decision; no one outside the court puts a name forward; no one confirms; three years; the ways to remove are written and are not none; and the court reports to the legislature, to the regions and to the Government.
- In 2026, four cases: the answer is that of 27 April 1988; the members choose and the King appoints; three years; and the court reports to the legislature.

No case says that the answer leaves nothing open, and none looks at the name of a branch or at the words of a gap.

## After the encoding was read

Twenty-nine of the thirty cases hold, and they are in `Cases.lean` as they were written. One failed, was withdrawn and is recorded in `review.toml` with its statement word for word. Nothing else in the cases changed after the encoding was read.

The commit that held the provisions, the sections of this file down to "Cases" and the thirty cases as they were first written, `af3df30`, was made before the encoding was opened. It could not build, since one of its cases does not hold. It was squashed into this review's one commit, and no branch keeps it.

## Mismatches

One.

- `r137_removal_is_written_from_27_april_1988`, withdrawn. The case expected the ways to remove the President to be determined and not none on 27 April 1988. The cell answers `undetermined` for the removal from that day, with two blockers. One is a `fact`: which chamber designated the President as a member, since article 25.3 of Law 7/1988 gives a disciplinary removal to «la Cámara que en su día eligió al Consejero afectado», by the majority of the election. The other is a `human` point on article 3 l), which sends a file on incapacity or incompatibility to the joint committee «para la resolución que proceda», without saying who resolves.

The reader's own section "Points the text leaves open", written before the encoding was read, says of the removal from 27 April 1988 that for incapacity and incompatibility the text "does not say in terms who decides", and still wrote a case that expects a determined list. The question gives no chamber either. A list that is determined would have to say who decides each way, and the reader had not settled that. So the case said more than the reader's reading allowed, the cell does not pick, and the cell's answer stands. No amendment is asked for. The other half of what the case meant holds in the cell: it does not answer that the President cannot be removed.

Where the cases hold, the cell answers as they expected. Until 9 June 1982 each of the five parts of the appointment is undetermined, with a gap that names the Law of 3 December 1953, and the court reports to the legislature. From 10 June 1982 the steps that appoint are the Plenary's vote, by more than half of the members present with a quorum of at least two thirds of all, then the King's decision: the first of the two forms the cases allow for the Plenary. Who puts a name forward is a gap, the third of the three forms the cases allow then. No step confirms, the term is three years with no limit, the removal is a gap, and the court reports to the legislature, the regions and the cabinet. From 27 April 1988 the steps are the members' vote, by more than half of all of them with a quorum of at least two thirds of all, then the King's decision: the second of the three forms the cases allow for the choice, with no step for the Plenary's check. Who puts a name forward is `noRule`, no step confirms, and the term is three years.

Three things in the cell's answer are pinned by no case of the reader's. They make no case fail, and each is a point the reader's notes had left open or left out:

- The cabinet in the list of reports from 10 June 1982. The cell rests it on article 10 of the Organic Law, «dando traslado al Gobierno», for the declaration on the General State Account. The reader's cases take the Government only from 27 April 1988, on article 28.3 of Law 7/1988, and say nothing of it before.
- The tenure's end with the audit body from 27 April 1988. The cell rests it on article 21.4 of Law 7/1988, which has a President elected for another three years or for what is left «para la total renovación del Tribunal». The reader's notes say that no case says whether the tenure ends with anything else.
- The plenaries of the local corporations in the list of reports from 27 April 1988, under the text's own name, on article 28 of Law 7/1988. The reader's notes say that they are in no case.

## Provisions that only one side found

The cell cites eighteen quotes from ten snapshots: article 136 of the Constitution; articles 10, 12, 13, 21 and 29 of the Organic Law 2/1982 in the wording of 10 June 1982; and articles 3, 21, 25 and 28 of Law 7/1988. The reader listed all ten. The reader alone listed twenty-six more, and `review.toml` says of each why it bears on the rule or does not: article 153 of the Constitution and its final provision; of the Organic Law 2/1982, articles 1, 14, 19, 20, 22, 30, 31, 33, 35 and 36, article 21 in the wording of 2015, the first and third final provisions and the first two transitional provisions; of Law 7/1988, articles 1, 2, 5, 22 and 23 and its two final provisions; article 134 of the Organic Law 5/1985 in the wording of 21 June 1985; and article 199 of the Standing Orders of the Congress.

The cell's notes quote or name fourteen of them and come to the same view of each. They do not name twelve: article 153 of the Constitution and its final provision; articles 1, 14, 19, 20, 22 and 33 of the Organic Law; articles 1 and 5 and the second final provision of Law 7/1988; and article 199 of the Standing Orders of the Congress. None of the twelve changes a part of the answer. No provision that the cell cites is missing from the reader's list.

The cell's notes also read what the reader did not list: articles 4 and 44 of Law 7/1988, and article 134 of the Organic Law 5/1985 in its wordings of 2003 and 2015. The reader had not read articles 4 and 44 before the cases. Read for this review, article 4 has the sentence the cell's notes quote as its second paragraph, and article 44 the sentence they quote from its fourth. The reader did not open the two later wordings of article 134.

## Citations

Each of the cell's eighteen quotes was searched for, whole, in its snapshot at the pinned commit `b09dbade90a1`. Sixteen are there once as written. Two, `c136` and `o12`, are there once when a run of white space is read as one space: each runs across two paragraphs of its article.

- `c136`, `c136report` and `c136law`: paragraphs 1, 2 and 4 of article 136 of the Constitution. They support that the court is the supreme audit body and depends on the Cortes Generales, that it sends them an annual report, and that an organic law is to regulate it.
- `o29`: article 29 of the Organic Law. It supports the King's appointment on the Plenary's proposal and the three years.
- `o21`: the second paragraph of article 21. It supports the quorum and the majority of the Plenary's vote. The same words are once in the wording of 1 April 2015 too, so that wording needs no version.
- `o10`, `o12` and `o13`: they support the Government, the Cortes Generales and the regions' assemblies in the list of reports.
- `f21elect`, `f21majority`, `f21quorum`, `f21renew` and `f21proposal`: paragraphs 1, 2, 3, 4 and 5 of article 21 of Law 7/1988. They support the members' secret vote, its majority, the two thirds, the three years with the end at the court's renewal, and the Plenary's proposal after the election.
- `f3`: letter l) of article 3. The `human` blocker rests on it.
- `f25` and `f25chamber`: paragraphs 1 and 3 of article 25. They support the causes for which a President leaves office and the chamber's decision.
- `f28` and `f28government`: paragraphs 1 and 3 of article 28. They support the Cortes Generales, the regions' assemblies, the local plenaries and the Government in the list of reports.

The four searches that the cell's notes report were run again at `b09dbade90a1`, and each names what the notes say: the first nothing for its first two terms and, for the third, articles 44, 47, 58, 63 and 67 and the third transitional provision of Law 7/1988; the second articles 29 and 31 and the first transitional provision of the Organic Law and articles 2, 6, 8, 19, 21, 23, 25, 30 and 93 of Law 7/1988; the third nothing in the Organic Law and article 21 and the ninth additional and fourth transitional provisions of Law 7/1988; the fourth articles 36 and 42 and the second transitional provision of the Organic Law and articles 3, 6, 18, 19, 21, 25, 30, 75 and 89 of Law 7/1988. Of these the reader read articles 2, 3, 21, 23 and 25 of Law 7/1988 and articles 29, 31 and 36 and the two transitional provisions of the Organic Law, and did not read the others to see that none is on the President.

## The mutation check

`owl review --mutants` found nine places to change and made eight changes. All eight were caught:

- the majority of the Plenary's vote and its quorum, in the second version: caught, twice;
- the majority of the members' vote and its quorum, in the third version: caught, twice;
- the first day of each of the three versions, one day later: caught, three times;
- the three years of the second version, one up: caught.

The check runs the cell's cases and this review's against each change. It was run with the twenty-nine cases that hold.

This review's twenty-nine cases alone were then run against copies of the encoding in a folder outside the checkout, each with one change: the same eight, and the three years of the third version, one up, which is the ninth place and which the check did not change. They notice all nine.

## Not checked

- The quotes against the official editions of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The days the Organic Law 2/1982 and Law 7/1988 came into force. No provision of either in the mirror says, and the reader used the days of the mirror's record, as the cell does.
- The Law of 3 December 1953, Law 87/1961, the Regulation of 16 July 1935 and the Organic Regulation of 3 March 1925. The mirror does not hold them, so how a President was chosen and removed before 10 June 1982, and who put a name forward and how a President was removed until 26 April 1988, could not be read.
- The court's internal rules, which the second final provision of Law 7/1988 has the Plenary draft. The mirror does not hold them.
- Who decides a removal for incapacity or incompatibility from 27 April 1988. The text does not say in terms, and the reader does not settle it.
- Whether the passing of the declaration on the General State Account to the Government, in article 10 of the Organic Law, is a report of the kind the topic asks about. The cell takes it as one, and the reader's cases say nothing of the Government before 27 April 1988.
- The eleventh additional provision of Law 7/1988, the two later wordings of article 134 of the Organic Law 5/1985, the provisions that the cell's searches name beyond those listed above, and the hits of the reader's searches beyond the provisions named above.
- That the mirror's chain of wordings of each provision is complete.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Fable 5.2, from the same account: two models of one family, which is the weaker case of a dual-model reading. The reader knew the cited articles from the comment of `cell.toml`, and that the cell answers with one way of choosing the President from the comment of `Local.lean`.
