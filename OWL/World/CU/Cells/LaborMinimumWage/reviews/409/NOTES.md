# Cuba's minimum wage: review 409

## Read before the cases

The topic's module, `OWL/Topics/Labor/MinimumWage/V1.lean`; the cell's `cell.toml` and `Local.lean`; `OWL/World/CU/SOURCES.md`; issue 409; and the mirror at the pin, `3885d116a8c0`.

Two things make the reading less than independent. The head comment of `cell.toml` names the instruments the author rests on, and `Local.lean` names the author's four kinds of week, its hourly fact and its five regimes, so neither the list of provisions nor the list of classes is independent of them. And the notes of Cuba's annual leave cell, read for another review, say that the armed institutions, prisoners and seafarers stand apart in this cell. Nothing else of the cell was opened.

The blind provisions and cases were written before the review job assigned issue 409 as a cross-read.

The first reading found that the cell gave a temporary resident the general answer before 25 September 2026, where the text has two readings. The maintainer opened dispute #435 on it, and pull request 444 changed the cell. This review reads the cell as changed, at the mirror's pin `a4f30a454a7e`. The reader had read the first revision whole, and wrote no part of the change. Before it opened the changed `Encoding.lean`, `Cases.lean` and `NOTES.md`, it read the changed `Local.lean` and the provisions on who the codes cover again, and added eight cases. Those eight are not blind to the classes: `Local.lean` names the two new regimes and says on which days each is set apart.

## Provisions found

The Labour Code of 2013, Law 116 (`go-2014-ex29-ley-116`), and Decree 326 are held from 18 June 2014, a day counted as the last that the Code's final provision allows. The Labour Code of 2026, Law 189 (`goc-2026-540-o78`), is held from 25 September 2026, counted from its publication. No official text read states either day.

- Law 116, articles 4 and 9 a): the Code and its word «trabajador» cover Cubans and permanent residents. Article 79: a temporary resident, foreign or stateless, needs a permit to work. Decree 326, article 107, says who may employ one, and article 224 a) makes it an infringement to employ a foreigner who is not a permanent resident without the permit.
- Law 189, article 3: the Code applies to Cubans and to foreigners under five migratory classifications.
- Law 116, article 110: full-time workers are paid the monthly minimum wage; part-time workers in proportion to the time worked.
- Law 116, article 113: the Council of Ministers approves the minimum wage.
- Law 116, article 74 b): a natural person who employs pays no less than the minimum, in proportion to the time worked.
- Law 116, fourth final provision: the ministries of the armed forces and of the interior approve the pay rules of their military and civilian workers.
- Decree 326, article 14: a shorter day that a medical commission orders is paid by the hours worked.
- Decree 326, article 126 c): the minimum wage is that of the first group of the wage scale.
- Resolution 29 of 2020 (`goc-2020-794-ex69`), in force from 1 January 2021: item Primero, «el salario mínimo del país en 2100 pesos mensuales»; item Segundo, the scale, whose first group is 2100 for 44 hours a week and 1910 for 40.
- Resolution 14 of 2026 (`goc-2026-393-o60`), from 1 July 2026: 3210 pesos a month, and 16 pesos 84 centavos an hour for a wage by the hour; it sets aside item Primero of Resolution 29.
- Law 189, article 248: the Council of Ministers fixes the minimum each year; no full-time worker, «con independencia del sector o forma de gestión», is paid less; part-time pay is proportional.
- Law 189, article 35.2: a graduate of special education whose ordered shorter day pays less than the minimum is guaranteed the minimum.
- Law 189, article 55.2: part-time pay is no less than the minimum in proportion to the hours.
- Law 189, article 425: a natural person who employs pays no less than the minimum.
- Law 189, article 430: pay in foreign investment is no less than the scale's for each post.
- Law 189, articles 446 and 447: the Code governs prisoners' work in listed matters, pay not among them, and a specific rule sets the rest.
- Law 189, article 449: seafarers on foreign ships are in a special relation under specific rules.
- Law 189, tenth special provision: as the fourth final provision of Law 116, for the two ministries.

Near the topic: Law 116, article 88, and Law 189, article 453 (cooperatives' hired workers are paid no less than the minimum); Law 189, article 269 (the hourly system); Resolution 29, item Sexto (additional payments).

## What the texts give

- The standard worker: 2100 pesos a month from 1 January 2021, 3210 from 1 July 2026. Before 2021 the mirror holds no figure.
- A wage earned by the hour from 1 July 2026: 16.84 pesos an hour.
- Part-time work: in proportion to the time worked, which the question does not give. A shorter day ordered by a medical commission is the same under Decree 326.
- From 25 September 2026, the graduate of special education on such a day: the whole minimum.
- From 25 September 2026, a full week of 40 hours: the minimum, by article 248.2.
- Until 24 September 2026, the military and civilian workers of the two ministries: their pay rules are the ministries' own, which the mirror does not hold.
- Left open, so that no case pins them:
  - a 40-hour week before 25 September 2026, since item Segundo gives the first group 1910 pesos where item Primero gives the country 2100;
  - a wage by the hour before 1 July 2026, when the texts read state a monthly figure and no hourly one;
  - foreign investment, where the floor is the scale's for each post beside the country's minimum;
  - a seafarer and, from 25 September 2026, the two ministries, where the specific rules are not held and article 248.2 says «con independencia del sector»;
  - a prisoner;
  - December 2020, since Resolution 29 applies its rates from 1 December with the pay made in January and is in force from 1 January.
- A foreigner without permanent residence before 25 September 2026: Law 116 gives the right to the minimum to its «trabajadores», who are Cubans and permanent residents (articles 4 and 9 a)). Resolutions 29 and 14 set the minimum of the country, or of its scale, with no word on residence. The reader leaves open whether such a person has it. From that day those under the five classifications of article 3.2 of Law 189 have the common answer, and for the rest the same two readings stand.

## Searches

Text mirror, `CU/` at `3885d11`, `git grep`, without regard to case: «salario mínimo» in every norm; in the two labour codes, Decree 326 and the two resolutions, «horaria», «por hora», «40 horas», «educación especial», «peritaje», «jornada inferior», «jornada reducida», «extranjer», «inversi», «militar», «gente de mar», «cooperativ»; in every norm, pay beside «privados de libertad» and «reclus».

The mirror does not hold the specific rules of the two ministries, of seafarers or of the prisons, the foreign investment law, the minimum wage before 2021, or the wording of Resolution 29's scale after 15 September 2021.

At `a4f30a454a7e` the mirror holds Laws 72 and 75, the regulation P-758, Decree-Law 248 and `goc-2022-734-o74` besides; «salario mínimo» is in none of them.

## Cases

Written from the text alone: the standard worker on seven days of the two rates, the day before the cell and a day before 2021, the hourly rate on two days, part-time work under each code, the ordered shorter day under each code, a 40-hour week under the new code and the two ministries under the old one.

Seventeen cases were written for the first revision. Sixteen hold, and one was withdrawn, below.

Eight were added for the changed cell: a foreigner who is not a permanent resident in 2022, on the first day of 3210 pesos, paid by the hour that day and on the last day of Law 116, then on the first day of Law 189 and paid by the hour under it; and one under none of the five classifications under each code. All hold, so the encoding passes the 24 cases that stand.

## Mismatches

One case failed and is withdrawn: `r409_forty_hours_new` asked for 3210 pesos for a full week of 40 hours from 25 September 2026, and the cell answers `undetermined`. The case pinned one reading of an open point. Article 248.2 of Law 189 keeps a full-time wage from falling below the country's minimum, but item Primero of Resolution 14 of 2026 speaks of «el salario mínimo de la escala del país», and the scale has had its own column for 40 hours, with a lower first group. The reader had held the same point open for the days before. The cell's reading is the better one.

## Citations

The changed cell has thirty-one citations. Each quote was found in its snapshot at `a4f30a454a7e`, spaces and line breaks apart, and each supports what rests on it.

## Classes

Each class, with the branch of the cell that gives its answer:

- A part-time worker (Law 116, article 110; Law 189, articles 55.2 and 248.3), and until 24 September 2026 a person on a shorter day that a medical commission orders (Decree 326, article 14): a proportion of the minimum, `part-time`.
- From 25 September 2026, a graduate of special education on such a day (Law 189, article 35.2): the whole minimum, `special-education`.
- From 1 July 2026, a wage earned by the hour (Resolution 14, item Segundo): 16.84 pesos an hour, `hourly-rate`.
- A full week of 40 hours, from 1 December 2020: two readings, `forty-hours`.
- From 25 September 2026, foreign investment (Law 189, article 430.1): the scale's wage for the post, `foreign-investment`.
- From 25 September 2026, prisoners (Law 189, articles 446 and 447) and seafarers on foreign ships (article 449.1): undetermined, `prisoner` and `seafarer`.
- The military and civilian workers of the two ministries (Law 116, fourth final provision; Law 189, tenth special provision): undetermined, `armed-institutions`.
- Until 24 September 2026, a foreigner or a person without citizenship who is not a permanent resident (Law 116, articles 4 and 9 a)): two readings, `not-permanent-resident`. Dispute #435 and pull request 444 gave it this branch.
- Since 25 September 2026, such a foreigner under one of the five classifications (Law 189, article 3.2): the common regime, in the general branch and the exceptions that reach any worker.
- Since 25 September 2026, a foreigner under none of the five (Law 189, article 3): two readings, `unlisted-foreigner`.

## Not checked

The quotes against the printed Gazette; the law before 18 June 2014, which is outside the cell; the specific rules that the codes send some classes to, which the mirror does not hold.

## After reading the encoding

The reader's reading and the cell's agree on every class that has a branch, and on the figures of 2100, 3210 and 16.84 pesos. The cell starts 2100 pesos on 1 December 2020, by the second final provision of Resolution 29, where the reader had left December 2020 open; the cell's notes give the clause and both days.

The cell's notes record that Resolution 15 of 2026 (`GOC-2026-394-O60`), the budgeted sector's scale from 1 July 2026, is not in the mirror and has been asked for in lefttocodify/open-world-texts#165.

The mutation run, by `owl review --mutants` alone on the changed cell: thirty-two places to change, eight changes, all caught by the cell's cases and this review's together.

The reader, Claude Sonnet 5.6, and the writer, Claude Opus 5.6, are models of one family, so their agreement is weaker evidence than that of two families.
