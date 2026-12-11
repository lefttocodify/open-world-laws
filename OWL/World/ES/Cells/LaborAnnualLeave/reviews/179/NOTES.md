# Spain's annual leave: review 179

A dual-model reading, assigned by issue #179 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell.

This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Labor/AnnualLeave/V1.lean`. It asks for the minimum paid annual leave of a worker aged 30 who works full time, five days a week, and has one full year of service. The answer is the paid leave that a year of service gives, as a duration in the law's own unit: calendar days, working days or weeks, never converted. With no written minimum the answer is `noRule`, and a minimum left to a body is `delegated`. More leave for young workers or for longer service is an exception in the cell's rule. The topic leaves out public holidays, leave that collective agreements add, pay during the leave, whether unused leave carries over, and leave in the first year.
- Core's `Duration` and `Period`, in `OWL/Core/Duration.lean` and `OWL/Core/Period.lean`: a day is a calendar day where the text says so, as «días naturales» does.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names article 38 of the Workers' Statute of 2015, and the cell covers from 13 November 2015. `Local.lean` holds no fact, and its comment says that article 38.1 sets one least length for every worker.
- The text mirror at the pinned commit `9d06deb7375a`, whose folder `ES` holds 33 norms.

The reader read the same author's other cells for the earlier reviews, among them the cells on working hours and on the minimum wage, which rest on the same Statute, for reviews 168 and 158. The branch was started from `main` at `00cdbc4` without listing `main`'s log, and the reader saw no subject line of the commit that added this cell. The cell's pull request and its description were not opened. To check the cases against stand-ins of the reader's own, the cell's `Local.lean` was built alone; the cell's `Encoding.lean` was not built or opened. The assignment gave no convention for this cell.

The search of the mirror, in every snapshot of the 33 norms in `ES` at `9d06deb7375a`, with `git grep`, by regular expression and without regard to case:

- `vacaci[oó]n` names snapshots of nine norms. In the Workers' Statute (`boe-a-2015-11430`) it names articles 15, 38, 52, 58 and 84. In the Constitution (`boe-a-1978-31229`) it names article 40. It names article 4 of each of the two decrees on the minimum wage (`boe-a-2026-3815`, `boe-a-2026-24189`); articles of the Organic Law 6/1985 on the Judiciary, on the leave of judges and of the staff of the courts; articles of the Social Security Act, on contributions and benefits for leave not taken; and one article each of the Civil Code, of `boe-a-1988-8678` and of `boe-a-2015-8167`.
- `permiso anual|descanso anual|vacaciones anuales|vacaciones retribuidas|vacaciones legales` names no norm that the first search does not.

The mirror's records of the norms, 1011 of them for Spain, were searched by title for `vacaciones` and `Estatuto de los Trabajadores`. No record is of a norm on annual leave. The record of the Workers' Statute gives it as published on 24 October 2015 and in force from 13 November 2015.

Article 38 has one wording in the mirror, of 13 November 2015, and its snapshot is no marker. The mirror's record of what its import left out of the Workers' Statute lists one wording of article 37 and nothing of article 38.

These were read in full: article 38 of the Workers' Statute, article 40 of the Constitution, and article 4 of each decree on the minimum wage, the last two for review 158 in the same session.

These were read only in part, at the lines that the search names: articles 15, 58 and 84 of the Workers' Statute, and the opening of the line of article 52, which is on absences that do not count for a dismissal. The hits in the Organic Law 6/1985, in the Social Security Act and in the three other norms were listed and not read, but for one line each of the Civil Code and of the Organic Law 6/1985, neither on a worker's leave.

## Provisions found

The 5 snapshots in `review.toml`, from four norms.

- The Workers' Statute, article 38, in its one wording. Paragraph 1: «El periodo de vacaciones anuales retribuidas, no sustituible por compensación económica, será el pactado en convenio colectivo o contrato individual. En ningún caso la duración será inferior a treinta días naturales.» Paragraph 2: the dates are agreed between employer and worker, and the labour court fixes them where they do not agree. Paragraph 3: the calendar of leave in each company, and leave that falls in a time of incapacity or of suspension of the contract is taken later. No paragraph gives another length to a class of workers.
- The Workers' Statute, article 58.3: «No se podrán imponer sanciones que consistan en la reducción de la duración de las vacaciones u otra minoración de los derechos al descanso del trabajador o multa de haber.» It protects the length and sets none.
- The Constitution, article 40.2: the public powers guarantee the necessary rest by, among other things, «las vacaciones periódicas retribuidas». It sets no length.
- Article 4.1 of each decree on the minimum wage, second paragraph: workers on short fixed-term contracts are paid the share of the minimum wage that corresponds «a las vacaciones legales mínimas». It is on pay and names the legal minimum without a figure.

## Points the text leaves open

The reader did not settle these, and no case is on them.

- A worker in a special employment relationship, or in a sector with rules of its own. The mirror holds no such rules, and the standard worker is in the general case.
- Leave in the first year, pay during the leave and leave that is carried over, which the topic leaves out.
- The law before 13 November 2015, which the mirror does not hold; the cell covers from that day.

The reader found nothing open in the answer for the standard worker: article 38.1 gives a floor of thirty calendar days in so many words, whatever an agreement or a contract says.

## Cases

Eleven cases, written from the text alone:

- the day before the Statute is outside the cell, and its first day inside (2);
- the standard worker has thirty calendar days on the first day, in 2020 and at the end of 2026 (3);
- on the first day the leave is counted in calendar days, and the figure is thirty (2);
- a worker of 17, a worker of 64, a worker with twenty years of service and a worker who works six days a week get what the standard worker gets (4).

Before the encoding was opened the cases were checked against three stand-ins of the reader's own for the cell: all eleven hold against one that answers thirty calendar days from 13 November 2015, six fail against one with twenty-two working days from 14 November 2015, and four against one with thirty-one days.
