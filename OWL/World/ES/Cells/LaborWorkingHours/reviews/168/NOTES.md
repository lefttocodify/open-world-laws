# Spain's working hours: review 168

A dual-model reading, assigned by issue #168 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell.

This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Labor/WorkingHours/V1.lean`. It asks for the standard weekly working hours and from when work is overtime. The standard worker is aged 30 and works full time, five days a week, by day, is no manager and is in no sector that the law treats apart. The answer has three outcomes, each a list of time rates: the normal working time that the law sets, the working time beyond which work is overtime, and the most a worker may work, overtime included. One that no written rule sets is `noRule`, and one left to collective agreements or to a body is `delegated`. Other limits for young workers or for work at night are exceptions in the cell's rule. The topic leaves out the period over which a limit is averaged, which the cell notes; how overtime is paid; breaks and rest; and hours that collective agreements set below the law's.
- Core's `Duration` and `TimeRate`, in `OWL/Core/Duration.lean`, and Core's comparison of lists as sets in `OWL/Core/Same.lean`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 6, 34, 35 and 36 of the Workers' Statute of 2015, and the cell covers from 13 November 2015. `Local.lean` holds two facts: the worker's age, from the standard question, and whether the worker is a night worker as article 36.1 defines one.
- The text mirror at the pinned commit `9d06deb7375a`, whose folder `ES` holds 33 norms.

The reader read the same author's other cells for the earlier reviews, among them the minimum-wage cell, which rests on the same Statute, for review 158. The branch was started from `main` at `7969b78` without listing `main`'s log, and the reader saw no subject line of the commit that added this cell. The cell's pull request and its description were not opened. To check the cases against stand-ins of the reader's own, the cell's `Local.lean` was built alone; the cell's `Encoding.lean` was not built or opened. The assignment gave no convention for this cell.

The search of the mirror, in every snapshot of the 33 norms in `ES` at `9d06deb7375a`, with `git grep`, by regular expression and without regard to case:

- `horas extraordinarias` names snapshots of articles 6, 11, 12, 35, 36, 47 and 84 of the Workers' Statute (`boe-a-2015-11430`), and of articles 147, 149, 161, 171 and 270 and the forty-first additional provision of the Social Security Act (`boe-a-2015-11724`).
- `jornada ordinaria|jornada m[aá]xima|duraci[oó]n m[aá]xima de la jornada` names snapshots of articles 11, 12, 23, 34, 35, 37 and 84 of the Workers' Statute, and of articles 262, 266, 267 and 282 and two additional provisions of the Social Security Act.
- `horas semanales|horas diarias|horas al d[ií]a|horas a la semana` names snapshots of articles 12, 34, 36 and 53 of the Workers' Statute, and of no other norm.
- `trabajo nocturno|trabajadores nocturnos` names article 36 of the Workers' Statute alone.
- `jornadas especiales|1561/1995` names nothing.
- `jornada laboral`, in the Constitution (`boe-a-1978-31229`), names article 40.

The mirror's records of the norms, 1011 of them for Spain, were searched by title for `jornada`, `tiempo de trabajo`, `horas extraordinarias` and `1561/1995`. One record answers, of a decree of 2002 on the working time of seafarers, which the mirror does not hold; the standard worker is in no sector that the law treats apart. The record of the Workers' Statute gives it as published on 24 October 2015 and in force from 13 November 2015.

No snapshot of the Workers' Statute is a marker. The mirror's record of what its import left out of that norm lists one wording of article 37, of 23 October 2026, and nothing of articles 6, 34, 35 or 36.

These were read in full: articles 6, 35 and 36 of the Workers' Statute, each in its one wording; article 34 in its first wording and, for the four later ones, every line that differs from the wording before; and article 40 of the Constitution.

These were read only in part, at the lines that the searches name: articles 11, 12, 23, 47, 53 and 84 of the Workers' Statute, and the first paragraph of article 37. The snapshots of the Social Security Act were listed and not read.

## Provisions found

The 9 snapshots in `review.toml`, from two norms.

- The Constitution, article 40.2: the public powers guarantee the necessary rest «mediante la limitación de la jornada laboral».
- The Workers' Statute, article 34, in five wordings. Paragraph 1: the working time is the one agreed in collective agreements or contracts, and «La duración máxima de la jornada ordinaria de trabajo será de cuarenta horas semanales de trabajo efectivo de promedio en cómputo anual.» Paragraph 2: the irregular distribution of the working time over the year. Paragraph 3: twelve hours between one working day and the next; «El número de horas ordinarias de trabajo efectivo no podrá ser superior a nueve diarias», unless a collective agreement or an agreement with the workers' representatives distributes the daily time otherwise; and «Los trabajadores menores de dieciocho años no podrán realizar más de ocho horas diarias de trabajo efectivo», training and work for other employers included. Paragraphs 4 to 6: the break, how the time is counted, the calendar. Paragraph 7: the Government may widen or limit the working time for sectors and kinds of work. Paragraph 8: the adaptation of the working time to family life. The wordings of 8 March 2019, 30 June 2023 and 26 November 2026 rewrite paragraph 8; that of 13 March 2019 rewrites paragraph 7 and adds paragraph 9, on the daily record. None changes paragraphs 1 to 3.
- Article 35, in one wording. Paragraph 1: «Tendrán la consideración de horas extraordinarias aquellas horas de trabajo que se realicen sobre la duración máxima de la jornada ordinaria de trabajo, fijada de acuerdo con el artículo anterior.» Paragraph 2: «El número de horas extraordinarias no podrá ser superior a ochenta al año», less in proportion for a worker whose yearly time is shorter; hours made up by rest within four months are not counted; and the Government may take away or lower the number for a time. Paragraph 3: the hours worked to prevent or repair extraordinary and urgent damage count neither for the ordinary time nor for the number of overtime hours. Paragraph 4: overtime is voluntary unless agreed. Paragraph 5: the record of each day.
- Article 36, in one wording. Paragraph 1: night work is work between ten at night and six in the morning; «La jornada de trabajo de los trabajadores nocturnos no podrá exceder de ocho horas diarias de promedio, en un periodo de referencia de quince días. Dichos trabajadores no podrán realizar horas extraordinarias.»; and who is a night worker. The other paragraphs are on pay, shifts, health and the rhythm of work.
- Article 6, in one wording: «Se prohíbe la admisión al trabajo a los menores de dieciséis años.»; workers under 18 may do no night work; and «Se prohíbe realizar horas extraordinarias a los menores de dieciocho años.»

## Points the text leaves open

The reader did not settle these, and wrote the cases so that they hold either way.

- Whether the nine ordinary hours a day of article 34.3 belong to the normal working time and to the start of overtime. The text gives them as a limit of the ordinary hours of a day that an agreement may move. The cases say that the normal working time and the start of overtime have forty hours a week, and nothing but that and the nine hours a day.
- The most that the standard worker may work. The text gives forty hours a week of ordinary time on a yearly average and eighty hours of overtime a year, with hours that do not count for either, and no one figure for both together. The cases say only that the maximum is not the ordinary limits alone, and has no eight hours a day. They hold for no rule, for an answer left open and for a list with the eighty hours.
- How the cell writes that a worker under 18 or a night worker may do no overtime: as a start of overtime that does not apply, as the same start with a maximum that leaves no room, or otherwise. The cases say that the maximum of each has eight hours a day, and that neither gets the answer of the standard worker.
- Whether the forty hours a week are part of the maximum of a worker under 18 or of a night worker. They follow from the ordinary time and the ban on overtime read together, and no case pins them.
- A child under 16, whom article 6.1 keeps from work, with the exception of public shows in article 6.4. The case says only that the answer is not that of the standard worker.
- A night worker under 18, whom article 6.2 keeps from night work. No case is on that worker.
- The averages: forty hours a week over the year, and eight hours a day over fifteen days. The topic leaves the period out of the answer, and no case is on it.
- The hours of article 35.3, the power of the Government in articles 34.7, 35.2 and 36.1, part-time workers and training contracts, who may do no overtime under articles 12 and 11: the standard worker works full time in no sector treated apart, and no case is on them.

## Cases

Twenty-five cases, written from the text alone:

- the day before the Statute is outside the cell, and its first day inside (2);
- the standard worker on the first day: the normal working time has forty hours a week, and nothing but that and nine hours a day (2); overtime starts beyond forty hours a week, and nothing but that and nine hours a day (2); the maximum is not the ordinary limits alone, and has no eight hours a day (2);
- workers under 18 on the first day: the maximum of a worker of 17 and of one of 16 has eight hours a day (2); a worker of 17 does not get the standard worker's answer, and workers of 18 and of 64 do (3); a child of 15 does not (1);
- the night worker on the first day: the maximum has eight hours a day, and the answer is not that of a worker by day (2);
- six days a week change nothing (1);
- each later wording of article 34 leaves the standard worker's answer as it was: 8 March 2019, 13 March 2019, 30 June 2023 and 26 November 2026 (4);
- the end of 2026: forty hours a week of normal time, overtime beyond forty hours a week, and eight hours a day at most for a worker of 17 and for a night worker (4).

Before the encoding was opened the cases were checked against four stand-ins of the reader's own for the cell: all twenty-five hold against three that answer in ways the text allows, and nine fail against one made wrong on purpose.

## After the encoding was read

All twenty-five cases hold, and they are in `Cases.lean` as they were written. Nothing in the cases or in the sections above changed after the encoding was read. The commit that holds the provisions, those sections and the cases was made before the encoding was opened, and it is the first of this review's two commits.

The cell answers as the cases expected. It has one version, from 13 November 2015. For a worker of 18 or over who is no night worker, the normal working time is nine hours a day and forty hours a week, overtime starts beyond forty hours a week, and the maximum is `noRule`, resting on two searches. A worker under 18 and a night worker each have eight hours a day and forty hours a week as the normal working time and as the maximum, and the same start of overtime as every worker. The exception for workers under 18 prevails over the one for night workers.

Six things in the cell's answer are pinned by no case of the reader's. They make no case fail, and each is a point the reader's notes had left open:

- The nine hours a day. The cell lists them in the normal working time and not in the start of overtime, and its notes leave to a person whether work beyond nine ordinary hours of a day is overtime. The reader's cases hold with the nine hours in either list or in neither.
- The maximum of the standard worker. The cell answers `noRule`: its notes say that the eighty hours of article 35.2 cap overtime in a year, with hours that do not count, and are no total that the answer can hold. The reader's two cases on that maximum hold for it and would hold for other answers.
- The normal working time of a worker under 18 and of a night worker: eight hours a day and forty hours a week. No case of the reader's is on it.
- The start of overtime for those two workers, forty hours a week, the same as for every worker: the cell's notes say that article 35.1 says what overtime is and that articles 6.3 and 36.1 only bar these workers from working it. No case of the reader's is on it.
- The forty hours a week in the maximum of those two workers. The reader's cases pin the eight hours a day alone.
- A night worker under 18, for whom the cell lets the exception for workers under 18 prevail, citing article 6.2, and a child under 16, whom the cell puts under the same exception as every worker under 18. The reader's case on a child of 15 says only that the answer is not the standard worker's.

The reader saw nothing in the text that the cell's notes do not take up.

## Mismatches

None.

## Provisions that only one side found

The cell cites nine quotes from four snapshots: articles 6, 34, 35 and 36 of the Workers' Statute, each in the wording of 13 November 2015. The reader listed all four. The reader alone listed five more, and `review.toml` says of each why it bears on the rule or does not: article 40 of the Constitution and the four later wordings of article 34. The cell's notes quote or name all five and come to the same view of each. No provision that the cell cites is missing from the reader's list.

The cell's notes also quote articles 12 and 37 of the Workers' Statute, which the reader read only in part; the words quoted are in the lines read.

## Citations

Each of the cell's nine quotes was searched for, whole, in its snapshot at the pinned commit `9d06deb7375a`. All nine are there once as written.

- `ordinary`: the second paragraph of article 34.1. It supports the forty hours a week of the normal working time and, with `extra`, of the start of overtime.
- `daily`: the second paragraph of article 34.3. It supports the nine hours a day of the normal working time.
- `minors`: the third paragraph of article 34.3. It supports the eight hours a day of a worker under 18.
- `extra`: the first sentence of article 35.1. It supports that overtime is work beyond the maximum ordinary working time.
- `minorsExtra` and `minorsNight`: article 6.3 and the opening of article 6.2. They support that a worker under 18 may work no overtime, and that the exception for workers under 18 prevails over the one for night workers.
- `night`, `nightDefined` and `nightTime`: three passages of article 36.1. They support the eight hours a day of a night worker, the ban on overtime, and who is a night worker.

The three quotes of article 34 are once in each of its four later wordings too, so the one version needs no other. The version cites each provision in the wording in force on its first day.

The first search that the encoding lists was run again at `9d06deb7375a`, over the 33 norms. In the Workers' Statute it names the 24 provisions that the cell's notes list. It names snapshots of 17 norms in all: the Statute, the Social Security Act and 15 others, as the notes say. The reader read the hits in the Statute at articles 6, 11, 12, 23, 34, 35, 36, 37, 47, 53 and 84 and did not read the others, so the reader did not check that none of them states the most a worker may work.

## The mutation check

`owl review --mutants` found sixteen places to change and made eight changes: the condition of each of the two exceptions turned round, and six of the hours of those exceptions one up. All eight were caught. The check runs the cell's cases and this review's against each change.

This review's twenty-five cases alone were then run against copies of the encoding in a folder outside the checkout, each with one change, thirty in all: the first day one day later; the age of 18 as 17 and as 19; the condition of the night worker turned round; and each of the thirteen numbers of hours one up and one down. They notice fourteen. The sixteen they do not notice are in the two exceptions: the eight hours a day and the forty hours a week of the normal working time, the forty hours a week of the start of overtime, and the forty hours a week of the maximum, of a worker under 18 and of a night worker. The reader's cases on those two workers pin only the eight hours a day of the maximum. Cases that pin the normal working time and the start of overtime of each, and the forty hours a week in the maximum of each, would have caught them; the reader had left those points open.

The cell's own cases, run alone in the same way, notice all thirty.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated text, and each says `authentic: false`.
- That no provision in the mirror states the most a worker may work, overtime included, on which the cell's `noRule` rests: the reader read the provisions named above and not every hit of the cell's search.
- The law in force before 13 November 2015, which the mirror does not hold, and the day the Statute came into force beyond the mirror's record.
- The decrees that the Government may make under articles 34.7, 35.2 and 36.1, and the rules of the special employment relationships. The mirror holds none, and the reader read none anywhere else.
- The days of the later wordings of article 34, which are the mirror's.
- Articles 11, 12, 23, 37, 47, 53 and 84 of the Workers' Statute beyond the lines that the searches name, and the snapshots of the Social Security Act.
- Independence: the cell and this reading are from the same account, and the reader had read the same author's minimum-wage cell, which rests on the same Statute.
