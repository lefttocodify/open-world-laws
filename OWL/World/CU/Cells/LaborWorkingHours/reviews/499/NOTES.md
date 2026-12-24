# Cuba's working hours: review 499

## Read before the cases

The topic's module, `OWL/Topics/Labor/WorkingHours/V1.lean`; the cell's `cell.toml` and `Local.lean`; `OWL/World/CU/SOURCES.md`; issue 499; Core's types for a time rate and an outcome; Spain's working hours cases and the reader's own cases of review 408, for the form of a case; and the mirror at the pin, `a6b3a6371a17`.

The reading is less than independent in two ways. `Local.lean`, read before the reader searched, lists seventeen arrangements, cites the provisions for them and dates some of them, so neither the classes nor much of the provision list is independent of the author. And the same reader has read, whole, the author's cells of annual leave and of the minimum wage, which set apart many of the same classes, and had told the maintainer of article 28.2 of Law 118/2014, which this cell was then amended to take up. Nothing else of this cell was opened.

The blind provisions and cases were written before the review job assigned issue 499.

## Provisions found

- Law 116 of 2013, the Labour Code (`go-2014-ex29-ley-116`), held from 18 June 2014, the last day its clause allows, a counted day; repealed by the Code of 2026. Article 9 a): a worker is a Cuban or a permanent resident. Articles 87 and 89: eight hours a day, five days a week, up to one hour more on some days, and forty to forty-four a week. Article 65: at fifteen and sixteen, no more than seven a day or forty a week, and no work on rest days. Article 22: capacity at seventeen. Article 86: exceptional regimes. Article 88: reduced days for exposure to harm and for the young. Articles 27 and 31: part time. Articles 72 and 74: work for a natural person, eight a day, at most forty-four a week. Articles 61, 118 and 121: overtime and who need not work it. Article 8 and the fourth final provision: foreign investment, and the armed forces.
- Decree 326 (`go-2014-ex29-decreto-326`), with the Code. Article 14: a medical commission rules a shorter day for a person with a disability or a graduate of special education. Articles 105 and 106: professional drivers. Article 122: approval of reduced days. Article 147: work that is not paid as overtime.
- Law 105, article 49 c): a partially invalid worker's hours are reduced.
- Law 118 of 2014, articles 27 and 28.2, held from 28 June 2014, a day from a chamber of commerce that no official text states: some posts of persons who are not permanent residents have the regime that the enterprise's bodies or the parties determine.
- The Constitution of 2019, article 67, from 10 April 2019: a working day of eight hours, and other days and regimes where the law allows.
- Resolution 29 of 2020, item Decimonoveno, from 1 January to 15 September 2021: drivers who habitually work over eight hours are paid for a month of 240 hours, overtime included.
- Law 189 of 2026 (`goc-2026-540-o78`), from 25 September 2026, counted. Articles 3 and 429: whom it applies to. Article 7: adaptations in foreign investment may not affect the workers' rights. Article 35: disability and special education. Articles 54 and 61: part time and students. Article 133.3: under eighteen, no work over seven hours a day or forty a week, and no overtime. Article 177: who need not work overtime. Article 203 c): temporary reduction. Articles 218 to 220, 224, 227 and 229: regimes, shifts, the working day, reduced days and overtime. Article 300 c): partial invalidity. Articles 441 to 445 and 449: work abroad and seafarers. Articles 460 and 461: drivers. The fifth special provision keeps those of seventeen at work, with the protection of their age; the tenth leaves the armed forces to their ministries. The final provisions repeal Law 116 and Decree 326 and date the Code.

## What the texts give

- The standard worker: a day of eight hours under both codes, and a week that the entity sets between forty and forty-four. No figure caps the whole of working time: the limits on overtime are on what may be required.
- Fifteen and sixteen, under Law 116: seven and forty. Under eighteen, from 25 September 2026: seven and forty, overtime included.
- Exceptional regimes, exposure, part time, disability, special education, partial invalidity: no figure for the normal time.
- Drivers: at most nine hours of driving a day. Work for a natural person: eight a day.
- The armed forces: left to the two ministries.
- From 25 September 2026: shifts average eight and forty-four; an agreed reduction for professional activities or for economic reasons, and seafarers on foreign ships, have no figure.
- A non-resident: outside the Code of 2013; under the Code of 2026 only in five classifications. A post of article 28.2: the bodies' regime until the new Code.

Left open, so that no case pins them: the weekly figure and the start of overtime of the standard worker; work abroad; a person who is not a permanent resident once the Constitution gives every working person an eight-hour day; and whether article 28.2 still frees a post from the Code's hours after 25 September 2026, beyond what article 7 keeps.

## Cases

Twenty-seven, written from the text alone: the day before the cell; the standard worker on the first day, in 2020 and under the Code of 2026; the ages of fifteen, sixteen, seventeen and eighteen; each arrangement of `Local`; and the posts of article 28.2 on both sides of 28 June 2014 and of 25 September 2026. Twenty-six hold and are the cases of this review. One was withdrawn, below, and no case was written in its place, so no case of this review pins the professional driver.

Two cases did not compile as first committed, since a line was broken before `.any`. They were laid out again after the encoding was read, their statements unchanged, and both hold.

The cases were first committed alone, as `e0408fff`, before the encoding was read. That commit and the record were then joined into one, because a commit with a failing case does not build.

Several cases ask only that the cell give no figure, which a delegated answer, an undetermined one and no rule all meet. The cell's own cases pin which of them it is.

## Mismatches

One case failed and is withdrawn, a fault of the case: `r499_professional_driver` took nine hours of driving for the most a driver may work.

## Citations

The cell has sixty-four citations. Each quote was found in its snapshot at `a6b3a6371a17`, spaces and line breaks apart, and each supports what rests on it.

## Classes

Each class, with the branch of the cell that gives its answer:

- Under fifteen, who may not work (Law 116, articles 2 d) and 22; Law 189, article 11 i)): `under-fifteen`. The reader's search missed this class.
- Fifteen and sixteen, until 24 September 2026 (Law 116, article 65): seven and forty, `fifteen-or-sixteen`.
- Fifteen to seventeen, from 25 September 2026 (Law 189, article 133.3): seven and forty, `fifteen-to-seventeen`.
- Exceptional regimes (Law 116, article 86; Law 189, article 218.2): `exceptional-regime`.
- Reduced hours for exposure (Law 116, article 88; Law 189, article 224.1 a)): `health-exposure`.
- Part time, students in term among them (Law 116, articles 27 and 31; Law 189, articles 54 and 61): `part-time`.
- A shorter time ruled by a medical commission (Decree 326, article 14; Law 189, article 35): `medical-ruling`, and from 25 September 2026 `part-time` for a person with a disability.
- Partial invalidity (Law 105, article 49 c); Law 189, article 300 c)): `partial-invalidity`.
- Professional drivers (Decree 326, article 105; Law 189, article 460): `professional-driver`.
- Work for a natural person, until 24 September 2026 (Law 116, articles 72 to 74): `natural-person-employer`.
- The armed forces and the Ministry of the Interior (Law 116, fourth final provision; Law 189, tenth special provision): `armed-institutions`.
- From 25 September 2026, shifts (article 219.3): `shift-work`; reduced hours for professional activities (article 224.1 c)): `professional-reduction`; a temporary reduction (article 203 c)): `temporary-reduction`; seafarers on foreign ships (article 449): `seafarer`; work abroad (articles 444 and 445): `working-abroad`.
- Persons who are not permanent residents, until 24 September 2026 (Law 116, articles 4 and 9 a)): `not-permanent-resident`; a post of article 28.2 of Law 118, from 28 June 2014: `foreign-investment-post`.
- A foreigner under none of the five classifications, from 25 September 2026 (Law 189, article 3.2): `unlisted-foreigner`.

## Not checked

The quotes against the printed Gazette; the law before 18 June 2014, which is outside the cell; the specific rules that the codes send some classes to, Law 77 of 1995 and the Regulation of Law 118, which the mirror does not hold; and what the Minister of Labour and the heads of entities have approved as reduced or exceptional hours. The National Assembly approved a new law of foreign investment on 18 December 2026, as `SOURCES.md` says; no publication of it was found, and nothing here rests on it.

## After reading the encoding

The reader's reading and the cell's agree on every class the reader pinned but the driver's most, on the eight-hour day, on the seven and forty hours of the young and on the answer for the posts of article 28.2. No fault was found.

Where the cell goes further than the reading: it has the class of those under fifteen; it gives 44 hours as the week; it delegates the start of overtime to the collective agreement; and it answers `noRule` for the most. The reader had left the week and the start of overtime unpinned, and agrees with the last.

Points for a person, neither of which the reader counts as a fault:

- Both codes let the week be set between forty and forty-four hours, and the cell gives forty-four. Its notes say why and name the other reading.
- Article 99 of Law 189 leaves the treatment of workers in exceptional situations to a specific norm, which the mirror does not hold. The text does not say that the hours change, and the cell has no branch for it; its notes leave it to a person.

The searches of the cell's notes were made at `54cce84b`. The reader's were made at `a6b3a6371a17`, three norms later, and found no working time in the three.

The reader, Claude Sonnet 5.6, and the writer, Claude Opus 5.6, are models of one family, so their agreement is weaker evidence than that of two families.

`owl review --mutants`, run alone, made 8 changes of the 55 places the encoding has; the cases of the cell and of this review caught all 8.
