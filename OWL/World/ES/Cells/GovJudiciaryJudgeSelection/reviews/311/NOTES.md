# Spain's judge selection: review 311

A dual-model reading, assigned by issue #311 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Judiciary/JudgeSelection/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names the articles the cell cites, and `Local.lean` names twelve ways to come to the post and three facts of the day. So the reader knew which articles and which classes the cell has before the search.
- `docs/cells.md`, `docs/core.md` and the skills, for the rules, and Core's modules.
- The text mirror at the pinned commit `73bd99dad123`.

Seen of this cell before the cases, all of it while review 192 of Spain's apex court cell was done: that cell's notes say that this one reads «funcionamiento ordinario del órgano», in article 570 bis.2, as the council's own working; and `docs/core.md` says that the standard judge is one of first instance and other judges are exceptions. The reader had also read the apex court cell, which uses the same shape for an appointment. That the cell has an earlier review, 140, was seen from its folder's name, and it was not opened. `main`'s log was not listed for this cell.

The searches of the mirror, in `ES` at `73bd99dad123`:

1. Every norm: `nombrado Juez`, `nombrados Jueces`, `nombramiento de Jueces`, `nombramiento de los Magistrados`, `ingreso en la Carrera Judicial`, `acceso a la Carrera Judicial`. Hits in the Organic Law 6/1985 of the Judiciary, the Organic Law 9/2000, the Court's law 2/1979 and the Statute of the Prosecution, 50/1981, whose article 42 is on entry to the Carrera Fiscal.
2. Every norm: `jubilación` near `Jueces` or `Magistrados`, for the ages. Hits in the Constitution, the Organic Laws 1/1980, 6/1985, 7/1988 and 9/2000, the Law of 1992 that set seventy years, `boe-a-1992-25817`, and the Organic Law 7/2015.
3. Every norm: `570 bis`, for a council past its term.
4. Read in every wording the mirror holds: articles 107, 127, 131, 298 to 332, 343 to 347 bis, 350, 367, 378 to 388, 390, 420, 421, 432, 560, 570, 570 bis, 599, 600, 602, 630, 634 and 635 of the Organic Law 6/1985, and its transitional provisions; articles 31, 35, 41, 43 and 44 of the Organic Law 1/1980 with its transitional and final provisions; articles 117 and 122 of the Constitution.

## Provisions found

- The Constitution, article 117.1 and 117.2, from 29 December 1978: judges are «inamovibles», and are not separated, suspended, moved or retired «sino por alguna de las causas y con las garantías previstas en la ley». Article 122.1 leaves their statute to the organic law of the judiciary.
- The Organic Law 1/1980, from 1 February 1980 to 2 July 1985. Article 43: the council appoints the Jueces «de Real Orden»; Presidents and Magistrados by a Real Despacho that the King signs. Articles 31 and 35: the Plenum decides separation, and the Permanent Commission the appointments that are wholly regulated and retirement by age. Second transitional provision: appointments follow «la vigente legislación orgánica», which the mirror does not hold. Sixth and seventh: until the council is constituted, the earlier bodies go on under the earlier law.
- The Organic Law 6/1985, from 3 July 1985. Article 301: a Juez enters by «oposición libre» and by tests at the Centro de Estudios Judiciales, later a course of theory and practice at the Escuela Judicial. Articles 304 and 305: a tribunal examines, named by the council; from 24 December 2000 a Selection Commission of the council, the prosecution and the ministry names it. Articles 307, 316.1 and, from 30 June 2013, 634.2: the council appoints those who pass, by order, in the order of the school's proposal.
- Article 316.2 and 316.3, later 634.1: Magistrados and Presidents by Royal Decree on the council's proposal, countersigned by the Minister of Justice.
- Article 311: of every four vacancies of Magistrado, two go by seniority, one by tests among Jueces, one by competition to jurists of more than ten years' practice. From 9 December 1994 prosecutors too may sit the specialisation tests; from 5 November 2009 there are tests in commercial law; from 18 January 2019 on violence against women, and prosecutors may sit any of the tests.
- Article 127: the Plenum proposes the Magistrados of the Tribunal Supremo; from 30 December 2004 «por mayoría de tres quintos de sus miembros», of the twenty-one. Article 630.1: from 30 June 2013 a simple majority of those present for every agreement; from 18 January 2019 three fifths of those present for the Tribunal Supremo. Article 326.2, from 18 January 2019: an open call, «convocatoria abierta».
- Article 330.3, later 330.4: one of every three seats of the civil and criminal chamber of a Tribunal Superior de Justicia goes to a jurist, on the council's proposal «sobre una terna presentada por la Asamblea legislativa». Article 331: that judge serves in that court only.
- Articles 378 to 388: judges are irremovable; they lose the condition by renunciation, loss of nationality, disciplinary separation, a criminal sentence, incapacity or retirement; the council decides, with the person heard and the reports of the prosecution and of the governing chamber.
- Article 386: retirement at sixty-five; from 22 November 1992 at seventy; from 1 October 2015 a judge who asks may stay to seventy-two at most, and the council is bound by the request. The twenty-eighth transitional provision, changed by the Organic Law 7/1988, brings the age down by steps from 1986. The thirty-sixth sets seventy-two years until 31 December 2003 and seventy-one until 31 December 2004.
- Article 570 bis, from 31 March 2021: a council in office past its term may do only what the list names. The list has «Participar, en los términos legalmente previstos, en la selección de Jueces y Magistrados» and «ascensos reglados», and no proposal for the Tribunal Supremo.

## Classes found in the text

- A Juez by the open examination: the standard question.
- A jurist who enters as Juez by a competition on merits, in one third of the places, from 3 July 1985 (article 301.2), and by a competition with an examination, in one quarter, from 9 December 1994 until 14 January 2003 (article 301.3). `Local` has no value for this judge. The steps after the competition are those of the standard judge.
- A person with a disability, in the five per cent of the places kept from 15 January 2003 (article 301.8): the same tests and the same appointment. No different answer.
- A Juez promoted by seniority; a Juez who passes the selective tests, those of specialisation, those in commercial law, those on violence against women; a prosecutor who passes them; a jurist who enters as Magistrado: the King appoints on the council's proposal.
- A Magistrado of the Tribunal Supremo, and, from 1 October 2015, one from the military legal corps in its Sala de lo Militar (article 344 bis). `Local.lean` leaves that chamber out.
- A jurist of a Tribunal Superior de Justicia, from the regional assembly's list of three.
- A former judge who asks to be rehabilitated.
- A judge by tests called before the Act; a judge before the first council; a judge when the council is past its term.

## Points the text leaves open

- Which body holds the examination, the tribunal, the council or the Selection Commission, and whether the course at the school is a second one. The cases pin only that there are tests.
- The age between 3 July 1985 and 21 November 1992, when a judge appointed under article 386 has sixty-five years and those near the end of their careers have the transitional ages. One case says only that it was not seventy on the last day.
- Whether the answer on the age from 1 October 2015 is seventy or seventy-two. No case pins it.
- Whether a council past its term may appoint those who pass the examination: the list has the selection of judges, and not their appointment, which article 560.1 lists apart. No case pins it.
- Who may be heard before a removal, as steps. The cases pin only that no removal is at the council's will.
- Removal in 1982: article 31 of the Organic Law 1/1980 gives it to the Plenum, «en los casos legalmente establecidos», by a law the mirror does not hold. No case pins it.

## Cases

Thirty-seven cases were written from the text alone, before the encoding was read: the day before the cell; the first day, 1980 and 1982, when the earlier law governs; the standard judge in 1985 and 2026; the tests called before the Act; removal; each age of retirement and each day it changes; each way to the post but two that differ only by their day; the council's three fifths, of all and of those present; and a council past its term on each side of 31 March 2021.

Before the commit that holds them, the cases were type-checked against an empty stand-in cell, with the cell's `Local` module built and nothing else of the cell.
