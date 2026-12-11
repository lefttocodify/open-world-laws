# Spain's minimum wage: review 158

A dual-model reading, assigned by issue #158 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell.

This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Labor/MinimumWage/V1.lean`. It asks for the statutory minimum wage of an adult worker, and the standard worker is aged 30. The answer is a rate: an amount per hour, day, week, month or year, in the law's own unit, and a cell never converts between periods. With no written general minimum the answer is `noRule`; a rate left to a wage board or to another tier is `delegated`. A lower rate for a class of workers is an exception in the cell's rule.
- Core's `Money`, `Rate` and `Period`, in `OWL/Core/Money.lean` and `OWL/Core/Period.lean`. An amount is in the minor unit. A rate per day is per `day`, whichever day it is, unless the text says working days.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names article 27 of the Workers' Statute of 2015 and the Real Decretos 126/2026 and 1013/2026, and the cell covers from 13 November 2015. `Local.lean` holds three facts: whether the salary is fixed by days, and otherwise by months; whether the contract is for a fixed term with services to one company of no more than 120 days; and whether the worker is a domestic employee who works by the hour and lives out.
- `docs/core.md` and `docs/cells.md`, at the lines on a cell's versions, and `docs/lint.md` at its table of forms. None says how a cell answers for a day that a later text reaches back to.
- The text mirror at the pinned commit `9d06deb7375a`, whose folder `ES` holds 33 norms.

Seen before the cases, and it matters here: while review 155 was on its branch, a listing of that branch's last commits showed the subject line of the commit that added this cell, which says that it encodes the minimum wage of 2026 and 2027. So the reader knew before these cases that the cell gives figures for those two years. The reader knew nothing of how it answers for the days before 2026, nor for the first weeks of 2026.

The reader also read the same author's other cells for the earlier reviews. The branch was started from `main` at `5ffa5c2` without listing `main`'s log. The cell's pull request and its description were not opened. To check the cases against stand-ins of the reader's own, the cell's `Local.lean` was built alone; the cell's `Encoding.lean` was not built or opened. The assignment said that the figures are in two royal decrees that the mirror holds, and to read every figure and its unit from the mirror. It gave no convention for this cell; the reader kept the one of the earlier readings, that where a law in force on a day is not in the mirror and the cell cannot know what it says, the cell's answer for those days is a gap, and the cases on those days hold for one.

The search of the mirror, in every snapshot of the 33 norms in `ES` at `9d06deb7375a`, with `git grep`, by regular expression and without regard to case:

- `salarios? m[ií]nimos?` names 73 snapshots. Twelve are of the two decrees: articles 1 to 4, the transitional provision and the third final provision of each. Thirteen are of the Workers' Statute (`boe-a-2015-11430`): article 11 in five wordings, articles 26 and 32, article 27 in two wordings and article 33 in four. Two are the two wordings of the twentieth additional provision of `boe-a-2013-10074`. The other 46 are snapshots of twenty provisions of the Social Security Act (`boe-a-2015-11724`).
- `salario m[ií]nimo interprofesional` names 69 of the same snapshots, and none that the first search does not.
- `1620/2011|28/2018`, for the two norms that the decrees name, names article 4 and the transitional provision of each decree, article 33 of the Workers' Statute in its wording of 9 September 2022 and article 267 of the Social Security Act. The mirror holds neither norm.

The mirror's records of the norms, 1011 of them for Spain, were searched by title for `salario mínimo`, `1620/2011`, `28/2018` and `Estatuto de los Trabajadores`. Two records are of decrees that fix the minimum wage: the Real Decreto 126/2026, published on 19 February 2026 and in force from 20 February 2026, and the Real Decreto 1013/2026, published on 19 November 2026, in force from 1 January 2027 and marked as not yet in force. The record of the Workers' Statute gives it as published on 24 October 2015 and in force from 13 November 2015. No record is of a decree that fixes the minimum wage for a year before 2026, and the mirror holds none.

No snapshot of the two decrees or of the Workers' Statute is a marker. The mirror's records of what its import left out list nothing for either decree and, for the Workers' Statute, one wording of article 37.

These were read in full. Of the Real Decreto 126/2026 (`boe-a-2026-3815`), every snapshot: articles 1 to 4, the transitional provision and the three final provisions. Of the Real Decreto 1013/2026 (`boe-a-2026-24189`), every snapshot, the same eight, each beside the decree of 2026. Of the Workers' Statute: articles 2, 26 and 31, the single article of the decree that approves it, its repealing provision and its two final provisions, each in the wording of 13 November 2015, and article 27 in its two wordings. Of the Constitution, article 35.

These were read only in part: article 11 of the Workers' Statute in its five wordings, and articles 32 and 33 and the twentieth additional provision of `boe-a-2013-10074`, at the lines that name the minimum wage. The snapshots of the Social Security Act were listed and not read: by their place in that Act, the reader took them to use the minimum wage as a measure for contributions and benefits, and did not check it.

## Provisions found

The 31 snapshots in `review.toml`, from four norms.

- The Constitution, article 35: the right to «una remuneración suficiente», and a law is to regulate a statute of the workers.
- The Workers' Statute. Article 27, in two wordings: «El Gobierno fijará, previa consulta con las organizaciones sindicales y asociaciones empresariales más representativas, anualmente, el salario mínimo interprofesional», with what it takes into account, a revision every six months if the forecast of prices fails, and the rule that the revision leaves alone the salaries that are higher over the year. The wording of 2 March 2023 changes only paragraph 2, on what cannot be seized. Article 26: what salary is, and that pay in kind cannot lower «la cuantía íntegra en dinero del salario mínimo interprofesional». Article 31: two extra payments a year. Article 2: the domestic service is a special employment relationship. Article 11, in five wordings: the pay of a training contract cannot be less than the minimum wage «en proporción al tiempo de trabajo efectivo». The single article, the repealing provision and the final provisions: the approval of the text, what it repeals, the competence and the power to make regulations.
- The Real Decreto 126/2026. Article 1: the minimum wage for any activity, «sin distinción de sexo ni edad de las personas trabajadoras», is 40.70 euros a day or 1221 euros a month, «según el salario esté fijado por días o por meses»; it counts only pay in money, and is for the legal working time of each activity. Article 2: the supplements added to it. Article 3: how higher salaries absorb the rise, with a yearly figure of comparison, «sin que en ningún caso pueda considerarse una cuantía anual inferior a 17 094 euros». Article 4.1: workers on fixed-term contracts whose services to one company do not exceed 120 days get, with the minimum of article 1, the share of Sundays, holidays and the two extra payments, «sin que la cuantía del salario profesional pueda resultar inferior a 57,82 euros por jornada legal en la actividad». Article 4.2: domestic employees who work by the hour and live out have 9.55 euros «por hora efectivamente trabajada». Article 4.3 calls these «cuantías del salario mínimo por días u horas». The transitional provision: the new amounts do not reach the regional and local norms and the private contracts that use the minimum wage as a reference, which keep, during 2026, the amount «que estaba vigente a la entrada en vigor de este real decreto». The first two final provisions: the competence, and the minister's power to develop the decree. The third: in force the day after its publication, with effects «durante el período comprendido entre el 1 de enero y el 31 de diciembre de 2026», and payment of the minimum wage fixed in it from 1 January 2026.
- The Real Decreto 1013/2026. The same eight provisions with the figures of 2027: 42.87 euros a day or 1286 euros a month in article 1, 18 004 euros a year in article 3, 60.88 euros for the short contracts in article 4.1 and 10.06 euros an hour in article 4.2. Its third final provision: «entrará en vigor el 1 de enero de 2027 y surtirá efectos durante el período comprendido entre el 1 de enero y el 31 de diciembre de 2027».

## Points the text leaves open

The reader did not settle these, and wrote the cases so that they hold either way.

- The days from 13 November 2015 to 31 December 2025. Article 27 has the Government fix the minimum wage each year, and the mirror holds no decree for those years. The cases on those days say that the cell gives no figure and does not call the law silent. They hold for a gap, and also for an answer left to the Government by article 27; the reader's own reading is a gap, since the decree is written law of the same tier that the mirror does not hold.
- The days from 1 January to 19 February 2026. The Real Decreto 126/2026 came into force on 20 February 2026 and has its minimum wage paid «con efectos desde el 1 de enero de 2026». On those days another decree was in force, which the mirror does not hold, and the later text reaches back over them. Whether the answer for such a day is the figure that was in force on it or the figure that the later decree gives it is not for the text to say, and the reader found no rule of the project on it. The cases on those days hold for the figure of 2026 and for no figure.
- Whether the standard worker's salary is fixed by days or by months. Article 1 gives a figure for each, and the standard question says nothing on it. The cases on the standard question hold for either figure, and for no figure for want of that fact.
- The unit of the figure of article 4.1, «euros por jornada legal en la actividad». Article 4.3 counts it among the amounts «por días u horas». The cases pin the amount and say that the rate is not per hour, week, month or year; they do not say whether the cell writes the day as a day or as a working day.
- The yearly figure of article 3, 17 094 euros for 2026 and 18 004 euros for 2027. The decree gives it as the least amount to compare a year's salary with. The cell's local facts have no place for a salary counted by the year, and no case pins the figure.
- A worker in both of the classes of article 4: a domestic employee by the hour on a short fixed-term contract. No case is on that worker.
- The days after 31 December 2027. The decree for 2027 has effects until that day, and no text in the mirror says what follows. No case is on those days.
- A worker on a training contract. Article 11 of the Workers' Statute keeps the pay at or above the minimum wage in proportion to the time worked, which is no figure of its own. No case is on it.

## Cases

Twenty-nine cases, written from the text alone:

- no figure, and no silence of the law, before 2026: the standard question on 13 November 2015 and on 31 December 2025, a salary fixed by days and a domestic employee in June 2020, and a short contract on 31 December 2025 (5);
- the first weeks of 2026: the monthly figure of 2026 or none on 1 January, the daily figure or none on 19 February, and no silence of the law on 1 January (3);
- 2026, from the day the decree came into force: 1221 euros a month and 40.70 euros a day on 20 February and on 31 December (4); 57.82 euros for a day of work on a short contract, on 20 February, in June with a salary fixed by months, and on 31 December (3); 9.55 euros an hour for a domestic employee, on 20 February and on 31 December (2); the standard question in June, one of the two figures of article 1 or none (1); and ages 18 and 64 as the standard worker (1);
- 2027: 1286 euros a month and 42.87 euros a day on 1 January and on 31 December (4); 60.88 euros for a day of work on a short contract, on 1 January and on 31 December (2); 10.06 euros an hour for a domestic employee, on 1 January and on 31 December (2); the standard question in June (1); and ages 18 and 64 as the standard worker (1).

Before the encoding was opened the cases were checked against four stand-ins of the reader's own for the cell. All twenty-nine hold against two that answer in ways the text allows: one with a gap until 19 February 2026 and the short contract's figure per day, and one that leaves the years before 2026 to the Government, gives the figures of 2026 from 1 January and writes the short contract's figure per working day. Eleven fail against one that calls the law silent before 2026 and has a wrong unit and a wrong figure, and seventeen against one with a figure before 2026 and six wrong amounts.

## After the encoding was read

Against the cell at `5ffa5c2`, the commit that `review.toml` names, twenty-seven of the twenty-nine cases held and two failed. The two are recorded as mismatches below, each ended `fixed`: the encoding was wrong, the cell's writer changed it in the amendment of pull request #180, and both cases stay in `Cases.lean`. Against the cell on `main` with that amendment all twenty-nine hold. Nothing in the cases or in the sections above changed after the encoding was read. The provisions, those sections and the twenty-nine cases were committed before the encoding was opened, as `80fde9e` on `main` at `5ffa5c2`. A commit with a case that fails cannot build, so the reader kept that commit local until the amendment was on `main`, and then made it and the record one commit on `main` at `6ece5f2`. Between the two commits of `main` the cell changed only by the amendment.

The cell has four versions:

- from 13 November 2015 to 19 February 2026 the whole answer is undetermined, with one gap for the decrees by which the Government fixed the minimum wage for those days, which the mirror does not hold;
- from 20 February to 31 December 2026 the general branch is a salary fixed by months, 1221 euros a month, with three exceptions: a salary fixed by days, 40.70 euros a day; a short fixed-term contract, 57.82 euros a day; and a domestic employee who works by the hour and lives out, 9.55 euros an hour;
- from 1 January to 31 December 2027 the same branches with 1286 euros a month, 42.87 euros a day, 60.88 euros a day and 10.06 euros an hour;
- from 1 January 2028 the answer is left to the Government, citing article 27.1.

The short contract prevails over the salary fixed by days and, since the amendment, so does the domestic employee by the hour.

Six things in the cell's answer are pinned by no case of the reader's. They make no case fail, and each is a point the reader's notes had left open:

- The days from 13 November 2015 to 31 December 2025: a gap. The reader's cases on those days say that the cell gives no figure and does not call the law silent, and would hold for an answer left to the Government too.
- The days from 1 January to 19 February 2026: the cell puts them in the gap, since it cites the decree from the day it came into force, and its notes leave the point to a person. The reader's cases on those days hold for the figure of 2026 and for no figure.
- The standard question. The cell takes the standard worker's salary as fixed by months, and its notes say why: only the monthly figure covers the whole pay period. The reader's cases on the standard question hold for either figure of article 1 and for no figure.
- The unit of the short contract's figure. The cell writes «por jornada legal en la actividad» as a rate per day. The reader's cases say that the rate is not per hour, week, month or year.
- A domestic employee by the hour on a short fixed-term contract. The cell answers Core's conflict, a gap, since neither decree says which figure prevails. No case of the reader's is on that worker.
- The days from 1 January 2028: left to the Government. No case of the reader's is on those days.

The yearly figure of article 3 is in no part of the cell's answer, and the cell's notes call it a term of comparison and no rate of pay; the reader's notes had left it open, and no case is on it.

The reader saw nothing else in the text that the cell's notes do not take up.

## Mismatches

Two, on one point: a domestic employee who works by the hour and lives out, and whose salary is fixed by days.

- `r158_domestic_hourly_figure_on_31_december_2026`, fixed by pull request #180. The case expected 9.55 euros an hour on 31 December 2026.
- `r158_domestic_hourly_figure_on_31_december_2027`, fixed by pull request #180. The case expected 10.06 euros an hour on 31 December 2027.

Each case gives the cell the three local facts `{ byDays := true, shortContract := false, hourlyDomestic := true }`. At `5ffa5c2` the cell answered the branch `conflict` for both: undetermined, with Core's gap that the exceptions `by-days` and `hourly-domestic` apply together and the text does not say which prevails.

The text does say. Article 4.2 of each decree fixes the minimum of that class of worker with no condition on how the salary is fixed: «el salario mínimo de dichas empleadas y empleados de hogar será de 9,55 euros por hora efectivamente trabajada» for 2026, and «será para 2027 de 10,06 euros por hora efectivamente trabajada» for 2027. The cell gave the hourly figure to the same worker where the salary is fixed by months. With a salary fixed by days the worker got no figure only because the cell writes the daily figure of article 1 as an exception and the monthly one as the general branch. The cell had an entry of precedence for `short-contract` over `by-days` and none for `hourly-domestic` over `by-days`, and its notes said nothing of the pair.

The reader reported the two cases to the coordinator and did not change the cell. The coordinator ruled that the cell was wrong on both and ordered the amendment from the cell's writer. Pull request #180 adds, in the versions of 2026 and of 2027, the entry `hourly-domestic` over `by-days`, citing article 4.2, with a case for each year and a line in the cell's notes. The reader read the amendment's change to the encoding and to the notes on `main`, and both cases hold against it.

## Provisions that only one side found

The cell cites twelve quotes from eight snapshots: article 27 of the Workers' Statute in its two wordings, and articles 1 and 4 and the third final provision of each decree. The reader listed all eight. The reader alone listed twenty-three more, and `review.toml` says of each why it bears on the rule or does not: article 35 of the Constitution; of the Workers' Statute, the single article of the decree that approves it, articles 2, 26 and 31, article 11 in five wordings, the repealing provision and the two final provisions; and of each decree, articles 2 and 3, the transitional provision and the first two final provisions.

The cell's notes quote or name thirteen of the twenty-three and come to the same view of each: articles 11 and 26 and the repealing provision of the Workers' Statute, and articles 2 and 3 and the transitional provision of each decree. They do not name ten: article 35 of the Constitution; the single article, articles 2 and 31 and the two final provisions of the Workers' Statute; and the first two final provisions of each decree. None of the ten changes a part of the answer. No provision that the cell cites is missing from the reader's list.

## Citations

Each of the cell's twelve quotes was searched for, whole, in its snapshot at the pinned commit `9d06deb7375a`. All twelve are there once as written. The amendment added no quote.

- `fixes` and `fixes2023`: article 27.1 in its two wordings. They support that the Government fixes the minimum wage each year: the gap until 19 February 2026, and the answer left to the Government from 1 January 2028.
- `rate2026` and `rate2027`: the first paragraph of article 1 of each decree. They support the monthly and the daily figure of each year.
- `daily2026` and `daily2027`: the third paragraph of article 1. They support that the daily figure leaves out Sundays and holidays.
- `short2026` and `short2027`: article 4.1. They support the figure of the short contracts and that it prevails over the daily figure.
- `domestic2026` and `domestic2027`: article 4.2. They support the hourly figure of the domestic employees and, since the amendment, that it prevails over the daily figure.
- `effects2026` and `effects2027`: the third final provision of each decree. They support the days of the two versions.

Every figure in the encoding was read against its quote: 1221 and 1286 euros a month, 40.70 and 42.87 euros a day, 57.82 and 60.88 euros, and 9.55 and 10.06 euros an hour. The quote of article 27.1 is once in the other wording of the article too. Each version cites each provision in the wording in force on its first day. The cell's notes say that the decree of 2026 writes its monthly figure with a narrow no-break space and that of 2027 with a plain space; the snapshots have them so.

The three searches that the cell's notes list were run again at `9d06deb7375a`. The first names the provisions that the notes list. The second names what the notes say, and none of its hits names a decree of another year. The third, of the titles of the 1011 records, names the two decrees. The reader did not read the hits of the first search in the Social Security Act, so the reader did not check that none of them sets a figure of pay.

## The mutation check

`owl review --mutants` found eighteen places to change and made eight changes: the condition of each of the three exceptions of 2026 and of the salary fixed by days of 2027 turned round, and the daily, the short-contract and the hourly figure of 2026 and the daily figure of 2027 one cent up. All eight were caught. The check runs the cell's cases and this review's against each change, on `main` with the amendment.

This review's twenty-nine cases alone were then run against copies of the encoding in a folder outside the checkout, each with one change, forty-one in all: the cell's first day one day later; the first day of each of the three later versions one day later and one day earlier; each of the eight figures one cent up and one cent down; the period of each of the eight figures changed; the condition of each of the six exceptions turned round; and each of the four entries of precedence taken out. They notice thirty-eight. The three they do not notice:

- the cell's first day as 14 November 2015: the reader's cases on 13 November 2015 say only that the cell gives no figure, which is so outside the cell too;
- the decree of 2026 from 19 February 2026: the reader's case on that day holds for the figure and for none, a point the reader had left open;
- the decree of 2027 until 1 January 2028: no case of the reader's is on a day after 31 December 2027.

A case that the first day is inside the cell, and one that expects no figure of 2027 on 1 January 2028, would have caught the first and the third. The two cases that failed are the only ones of the reader's that notice the entry `hourly-domestic` over `by-days` taken out, one for each year.

The cell's own cases, run alone in the same way, notice all forty-one.

## Not checked

- The quotes and the figures against the official edition of the Boletín Oficial del Estado, and against any correction of errors. The mirror's snapshots are cut from the consolidated text, and each says `authentic: false`.
- The decrees that fixed the minimum wage for the days before 20 February 2026, the Real Decreto 1620/2011 on domestic service and the Real Decreto-ley 28/2018. The mirror holds none, and the reader read none anywhere else.
- Whether the Real Decreto 1013/2026 comes into force as it says: the mirror's record was made before 1 January 2027 and marks the decree as not yet in force.
- The days of the wordings, which are the mirror's, and the day of publication of each decree beyond the mirror's record.
- Articles 32 and 33 of the Workers' Statute and the twentieth additional provision of the Law 14/2013 beyond the lines that name the minimum wage, and the snapshots of the Social Security Act, which were listed and not read.
- Blindness to the cell's subject: before the cases the reader had seen the subject line of the commit that added the cell, as said above.
- Independence: the cell and this reading are from the same account, and the reader had read the same author's other cells.
