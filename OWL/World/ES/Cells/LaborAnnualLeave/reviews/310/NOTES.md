# Spain's annual leave: review 310

A dual-model reading, assigned by issue #310 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps: the sections down to "Cases" with the provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened, and the sections after it once the cases had been run. The sections from "The amendment" on were brought in step with the cell on 23 December 2026, once pull request 328 had amended it.

## Read before the cases

- The topic's module, `OWL/Topics/Labor/AnnualLeave/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The first names article 38 of the Workers' Statute and gives the first day as 13 November 2015. The second has no field, and says that article 38.1 sets one least length for every worker.
- `docs/cells.md`, which says that the cell covers from 13 November 2015, the day the mirror dates the Statute, since the mirror does not hold the text before it.
- The coordinator had said that the cell has no Classes section.
- The cell has an earlier review in its folder. The reader saw its number, 179, and opened none of its files.
- The text mirror at the pinned commit `73bd99dad123`, whose folder `ES` holds 51 norms.

Nothing else of the cell was seen, and `main`'s log was not listed.

The searches of the mirror, in `ES` at `73bd99dad123`, every norm:

1. `vacaciones`. The hits that set a length, or say who sets it, are article 38 of the Workers' Statute, articles 371 and 502 of the Organic Law 6/1985 on the Judiciary, and article 8 of the Real Decreto-ley 20/2012. The others are on pay, on contributions and benefits, on procedure, on courts' holidays and on collective agreements. The yearly decrees on the minimum wage, in their article 4, speak of «las vacaciones legales mínimas» and of the pay for them.
2. `treinta días naturales`, `días hábiles por año`, `permiso anual`, `descanso anual`, and `permisos` with `licencias`: also article 52 of the Ley 50/1981, on the prosecutors.
3. The scope of the Statute: its articles 1 and 2.
4. The titles in the manifest's norm records with `Estatuto Básico`, `Función Pública` or `relación laboral especial`: the laws on public servants, of the State and of the Communities. The mirror holds none of their texts.

## Provisions found

- The Constitution, article 40.2: the public authorities ensure rest, by «las vacaciones periódicas retribuidas» among others. It sets no length.
- The Workers' Statute, article 38.1, wording of 13 November 2015, the only one: the paid annual leave is the one agreed in a collective agreement or in the contract. «En ningún caso la duración será inferior a treinta días naturales.»
- The Statute, article 1.1: it applies to those who work of their own will for pay, for another and under their direction. Article 1.3 a) leaves out public officials, «que se regirá por las correspondientes normas legales y reglamentarias», and staff of the administrations under administrative or statutory rules. Article 2 lists the special employment relations, among them senior managers, household service, prisoners, professional athletes and artists. Its second paragraph asks only that their rules respect the basic rights the Constitution recognises.
- The Organic Law on the Judiciary, article 371.1, wording of 29 December 2012: judges and magistrates have «unas vacaciones retribuidas de veintidós días hábiles» in each calendar year, and Saturdays are not working days for it. Wording of 30 December 2018: the same, and one more working day at fifteen, twenty, twenty-five and thirty years of service, up to twenty-six.
- The same law, article 502.1, wording of 1 October 2015: the officials in the service of the courts have leave «en las mismas condiciones que las previstas a los funcionarios de la Administración General del Estado en su normativa».
- The Ley 50/1981, article 52: the prosecutors have the leave that regulation sets, inspired by the rules for judges.
- The Real Decreto-ley 20/2012, article 8, wording of 15 July 2012: it gave public officials twenty-two working days in the Basic Statute of the Public Employee. Wording of 1 November 2015: those paragraphs are repealed, and the third suspends agreements on leave beyond it, until 31 December 2022.

## Classes found in the text

- Judges and magistrates: twenty-two working days of a week of five, and from 30 December 2018 up to twenty-six by years of service. The mirror holds the length, and it is another answer than thirty calendar days. `Local.lean` has no field for them.
- Officials in the service of the courts, public officials and prosecutors: another law or regulation sets their leave, which the mirror does not hold. `Local.lean` has no field for them.
- The special employment relations of article 2: their own rules, which the mirror does not hold, govern them. The Statute does not say whether article 38 applies to them.
- Workers by age, by days a week and by years of service, workers with a disability, and those on fixed-term or part-time contracts: article 38 names none. The text gives these classes no different answer.
- Those who have worked less than a year: the topic leaves them out.

## Points the text leaves open

- Whether the topic's «worker» takes in one whom article 1.3 a) leaves out of the Statute. The topic says that a class of the sector goes in an exception, and that the standard worker is in the general case.

## Cases

Eleven cases were written from the text alone, before the encoding was read: the day before the first day; thirty calendar days on the first day, on both sides of 30 December 2018 and in 2026; the same for a worker of another age, another number of days a week and longer service; and that the answer is not the judges' twenty-two working days. No case can state the classes that `Local.lean` has no field for.

## After reading the encoding

This section tells of the cell as merged at `7597a8e3`, before the amendment. All eleven cases hold. The cell has one version, from 13 November 2015, and one branch, `statute`, «Any worker»: thirty calendar days, citing article 38.1 of the Workers' Statute.

Classes with no branch are findings sent to the coordinator:

- Judges and magistrates. Article 371.1 of the Organic Law on the Judiciary gives them «unas vacaciones retribuidas de veintidós días hábiles», with Saturdays not counted, and from 30 December 2018 one more day at fifteen, twenty, twenty-five and thirty years of service, up to twenty-six. The cell answers thirty calendar days for any worker. Its notes name the law among the hits, «on the leave of judges and court officials», and conclude that none gives more leave for an age or for longer service. From 30 December 2018 article 371.1 does, for judges.
- Officials in the service of the courts, public officials and prosecutors. Article 1.3 a) of the Statute leaves public officials out of it, and article 502.1 of the Organic Law and article 52 of the Ley 50/1981 send to rules that the mirror does not hold.
- The special employment relations of article 2 of the Statute, sent for a ruling: their own rules are not in the mirror, and the Statute does not say whether article 38 holds for them.

The cell's notes have no Classes section, and their searches were made on an earlier commit of the mirror, with 33 norms.

## The amendment

Pull request 328 gave each of the three classes its branch, on the fact `work`, and the cell a second version from 30 December 2018. The review now reads the cell on `main` at `0d2a1c43`. The eleven blind cases hold on the amended cell with no change.

Each new branch was read against the text:

- `judge`, from 13 November 2015 to 29 December 2018. Article 371.1 as worded from 29 December 2012 gives twenty-two working days, and its second paragraph keeps Saturdays out of them. Its extra days by years of service, in the wording of 5 November 2009, are gone from that of 2012. Article 373.7 as worded then speaks of leave for reconciling work and family and for gender violence, and not of the annual leave. So the figure stands, and the week of five days is the reading of the notes.
- `judge`, from 30 December 2018. Article 371.1 gives twenty-two days and up to twenty-six by years of service. Article 373.7, of the same day, gives judges «al menos» every right of the State's officials that improves theirs «en materia de conciliación, permisos, licencias y cualquier otro derecho reconocido en dicho ámbito». The last words are wide enough to take in the annual leave. Against that, article 371 rules the leave by itself and names «vacaciones», which article 373.7 does not, and article 373.7 is «sin perjuicio» of the judges' own statute. Neither article names the other. The reader finds, as the cell does, that the text does not settle it. Under the wide reading the answer also turns on the State officials' rules, which the mirror does not hold. So the `human` blocker and the gap are both right, and no figure could be given without choosing a reading.
- `public-staff`. Article 1.3 a) of the Statute leaves these staff to their own rules, article 502.1 of the Organic Law sends the court officials to the rules of the State's officials, and article 52 of the Ley 50/1981 sends the prosecutors to a regulation. The mirror holds none of the three, so the gap is right.
- `special-relationship`. Article 2.1 lists the relationships and article 2.2 speaks of «la regulación de dichas relaciones laborales», which the mirror does not hold, so the gap is right. The fact follows the wording of article 2.1 in force on the day, so the dockers and the artists' technical staff come in and go out with it, and the cell's notes give each period. The branch quotes the opening words of article 2.1, which are the same in every wording.

The four values of `work` exclude one another, so no two branches meet.

A point the notes do not name, where no answer changes: substitute judges and «magistrados suplentes», of articles 200, 201, 212 and 213 of the Organic Law. They are not of the judicial career, so they are not in `judge`. No provision that the search `vacaciones` finds names them, and article 201 leaves only their pay to regulation. If they are workers in the topic's sense, they are staff under rules the mirror does not hold.

## Cases written after the encoding was read

The six cases under "After the amendment" in `Cases.lean` were written after the encoding had been read, so they are not blind. They pin the judge's twenty-two days on the first day and on 29 December 2018, that the answer is open from 30 December 2018, and that it is open for public staff and for the special relationships on every side of the cell's days. All six hold.

## Mismatches

None. One case was changed in form after the encoding was read: `not_the_judges_length` compared with an answer that carried no citation, which Lean refuses, and now carries the words of article 371.1. What it states is the same. Since the blind commit would not build, the review is one commit.

## Citations

Each of the cell's 11 quotes was searched for in its snapshot at `73bd99dad123`, runs of white space taken as one space. Each is there once, and every snapshot is `in-force`. That of article 38.1 holds the thirty days, those of article 371.1 the judges' days, and the others support the branches as said above.

## Classes

- Judges and magistrates: `judge`, twenty-two working days until 29 December 2018 and undetermined from the next day.
- Officials of the courts, public officials and prosecutors: `public-staff`, undetermined.
- The special employment relations of article 2.1: `special-relationship`, undetermined.
- Workers by age, days a week and years of service, workers with a disability, and those on fixed-term or part-time contracts: no different answer.

## The mutation check

`owl review --mutants` on the amended cell found ten places and made eight changes: the thirty and the twenty-two days, the first day, the condition of each of the three branches in the first version, and those of `special-relationship` and `public-staff` in the second. All eight were caught. The run did not reach the condition of `judge` in the second version or its first day, which the cases on 29 and 30 December 2018 pin.

## Not checked

- The quote against the official edition of the Boletín Oficial del Estado: the mirror's snapshots are cut from the consolidated text.
- The laws on public officials, the decrees on the special employment relations, the regulation of the prosecutors' leave, and the Real Decreto Legislativo 1/1995: the mirror holds none.
- The files of the earlier review, 179, which the reader did not open.
- Independence beyond what this file says: two models of one family, whose agreement is weaker evidence than that of two families.
