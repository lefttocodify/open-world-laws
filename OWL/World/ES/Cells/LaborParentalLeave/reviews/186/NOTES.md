# Spain's parental leave: review 186

A dual-model reading, assigned by issue #186 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell.

This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Labor/ParentalLeave/V1.lean`. It asks how many weeks of paid leave a mother and a father get at the birth of one child at full term, both employees who meet every condition. The answer is three outcomes, each a list of parts in the order they are taken, a part being how long it lasts and what is paid: `mother`, the leave the mother may take and the other parent may not; `otherParent`, the leave the other parent may take and the mother may not; and `shared`, the leave either may take. Leave reserved to one parent within a longer entitlement is in that parent's field, and only the rest in `shared`. A parent whom no written rule gives leave of their own is `noRule`, and so is `shared` where none gives leave the parents may share. Longer leave for more than one child or for a premature birth is an exception in the cell's rule. The topic leaves out adoption, leave for a child's illness and for older children, unpaid leave, leave taken part time or spread out and the time within which it must be taken, who pays, the conditions of contribution, and the self-employed.
- Core's `Duration`, `Ratio`, `Rate` and `Outcome`, and `Cell.fire` and `Cell.standard`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names article 48 of the Workers' Statute of 2015, its seventh and thirteenth transitional provisions, and the General Social Security Act of 2015, and the cell covers from 13 November 2015. `Local.lean` holds four facts: how many children are born, a child's disability, a newborn's stay in hospital for more than seven days, and a parent's pay above the maximum contribution base. Its comments name articles 48.4 and 48.6 of the Statute and article 19.2 of the Act, and say that the last fact keeps the cell from giving the pay. The reader had these in mind when the cases were written.
- The coordinator's note with the assignment: the cell has ten versions and exceptions for several births, a disability, a hospital stay and pay above the contribution ceiling.
- The text mirror at the pinned commit `9d06deb7375a`, whose folder `ES` holds 33 norms.

The reader read the same author's other cells for the earlier reviews. The branch was started from `main` at `23c1804` without listing `main`'s log, and the reader saw no subject line of the commit that added this cell. The cell's pull request and its description were not opened. To check the cases against stand-ins of the reader's own, the cell's `Local.lean` was built alone; the cell's `Encoding.lean` was not built or opened.

The search of the mirror, in every snapshot of the 33 norms in `ES` at `9d06deb7375a`, with `git grep`, by regular expression and without regard to case:

- `maternidad|paternidad|nacimiento y cuidado|permiso parental|progenitor` names snapshots of eight norms: 115 of the General Social Security Act (`boe-a-2015-11724`), 112 of the Civil Code, 49 of the Workers' Statute (`boe-a-2015-11430`), 13 of the Organic Law 6/1985 on the Judiciary, and fewer of four other norms.
- `Ley 9/2009`, with regard to case, names one snapshot: the seventh transitional provision of the Workers' Statute.
- In the General Social Security Act, `nacimiento y cuidado de menor|prestaci[oó]n por (maternidad|paternidad)|subsidio por (maternidad|paternidad)` names, among its additional and transitional provisions, the thirty-second, forty-eighth, forty-ninth and fifty-second additional provisions and the thirty-second transitional provision.
- In the Workers' Statute, `art[ií]culo 48|suspensi[oó]n del contrato por (maternidad|paternidad|nacimiento)` names, among its additional and transitional provisions, the nineteenth additional provision and the seventh and thirteenth transitional provisions.

The mirror dates eight wordings of article 48 of the Statute: 13 November 2015, 5 July 2018, 1 April 2019, 2 March 2023, 30 June 2023, 1 May 2025, 31 July 2025 and 26 November 2026. It dates the thirteenth transitional provision 8 March 2019, and the wordings of articles 177 to 185 of the Act that follow the reform of 2019 on 8 March 2019 too. The folder `ES` holds no Social Security Act earlier than the one of 2015, whose first day is 2 January 2016, and no budget law.

These were read in full: paragraphs 4 to 8 of article 48 as first worded and paragraphs 4 to 8 as worded on 1 April 2019; each other wording of article 48 as its differences from the wording before it; the seventh and thirteenth transitional provisions of the Statute; articles 177 in its five wordings, 179 in its three, 183 and 185 as first worded and 185 as worded on 5 July 2018; and the thirty-second transitional provision of the Act.

These were read only in part: paragraphs 1 to 3 of article 48, which are on other suspensions and were not read but where a later wording changes them; article 37 of the Statute at paragraph 3 b) of its wordings of 13 November 2015 and 8 March 2019; article 45.1 d) in three wordings; the opening of article 48 bis; article 19 of the Act at its paragraphs 1 and 2; the opening of articles 178 and 184; the differences between the wordings of articles 178, 181 and 182; and the opening of article 183 as worded on 8 March 2019, which from that day is on another benefit. The nineteenth additional provision of the Statute and the four additional provisions of the Act that the searches name were not read. The hits in the Civil Code, the Organic Law 6/1985 and the other norms were not read: the search words are common in family law, and the Organic Law is on judges and the staff of the courts.

## Provisions found

The 26 snapshots in `review.toml`, from two norms.

- The Workers' Statute, article 48.4, as first worded. At a birth «la suspensión tendrá una duración de dieciséis semanas ininterrumpidas, ampliables en el supuesto de parto múltiple en dos semanas más por cada hijo a partir del segundo». Six weeks right after the birth are the mother's compulsory rest. Where both parents work, the mother «podrá optar por que el otro progenitor disfrute de una parte determinada e ininterrumpida del periodo de descanso posterior al parto». Where a newborn stays in hospital for more than seven days, «el periodo de suspensión se ampliará en tantos días como el nacido se encuentre hospitalizado, con un máximo de trece semanas adicionales». Paragraph 6: two weeks more for a child with a disability, which the parents share as they choose where both work.
- Article 48.7, as first worded: the suspension for paternity lasts «durante cuatro semanas ininterrumpidas», with two days more for each child from the second, and at a birth it is the other parent's alone. The seventh transitional provision: «En tanto no entre en vigor la Ley 9/2009, de 6 de octubre», the length «será de trece días ininterrumpidos». Article 37.3 b), as first worded, also gives a paid absence of «Dos días por el nacimiento de hijo»; the wording of 8 March 2019 drops those words.
- Article 48.7, wording of 5 July 2018: «durante cinco semanas».
- Article 48, wording of 1 April 2019. Paragraph 4: the birth «suspenderá el contrato de trabajo de la madre biológica durante 16 semanas», six of them compulsory right after the birth, and the contract of the other parent for 16 weeks, six of them compulsory. «Este derecho es individual de la persona trabajadora sin que pueda transferirse su ejercicio al otro progenitor.» The rule on a hospital stay stays. Paragraph 6: for a child with a disability the suspension «tendrá una duración adicional de dos semanas, una para cada uno de los progenitores», and the same for each child after the first at a multiple birth.
- The thirteenth transitional provision, dated 8 March 2019: paragraphs 4, 5 and 6 of that wording apply step by step. From the entry into force of the Real Decreto-ley 6/2019, at a birth, «el otro progenitor contará con un periodo de suspensión total de ocho semanas», the first two right after the birth, and «La madre biológica podrá ceder al otro progenitor un periodo de hasta cuatro semanas de su periodo de suspensión de disfrute no obligatorio». From 1 January 2020, «el otro progenitor contará con un periodo de suspensión total de doce semanas», the first four right after the birth, and the mother may give «un periodo de hasta dos semanas». «A partir de 1 de enero de 2021, cada progenitor disfrutará de igual periodo de suspensión del contrato de trabajo».
- Article 48, wordings of 2 March 2023, 30 June 2023 and 1 May 2025: no change to the lengths at a birth of one child to two parents.
- Article 48.4, wording of 31 July 2025: the birth suspends each parent's contract «durante diecinueve semanas»: six compulsory weeks right after the birth, eleven weeks until the child is twelve months old, and two weeks that may be taken «hasta que el hijo o la hija cumpla los ocho años». The right stays each worker's own.
- Article 48.4, wording of 26 November 2026: «durante veinte semanas», the last part being three weeks.
- The General Social Security Act, article 179.1, in three wordings: the benefit is «un subsidio equivalente al 100 por ciento de la base reguladora correspondiente». Article 177, in five wordings, gives it during the rests of paragraphs 4, 5 and 6 of article 48 of the Statute. Articles 183 and 185 as first worded give a benefit for paternity during the suspension of article 48.7, worked out as article 179 says.
- Article 19.2 of the Act: the contribution bases «tendrán como tope máximo las cuantías fijadas para cada año por la correspondiente Ley de Presupuestos Generales del Estado».
- The Act's final provision: it comes into force on 2 January 2016. Its thirty-second transitional provision is on when the benefit of the weeks that are not compulsory is paid.

## Points the text leaves open

The reader did not settle these, and no case pins them.

- The other parent's leave from 2 January 2016 to 31 March 2019. It is thirteen days or four weeks, and five weeks from 5 July 2018, as the Law 9/2009 has or has not come into force, and the mirror does not hold that law or the day. One case says that the cell gives the other parent no list on 2 January 2016; no case is on the days from 5 July 2018 to 31 March 2019. The two paid days of article 37.3 b) come before it until 7 March 2019.
- The days from 8 March 2019 to 31 March 2019. The mirror dates the thirteenth transitional provision and the new words of the Act's articles 8 March 2019, and the new wording of article 48 on 1 April 2019. The transitional provision counts from the entry into force of the Real Decreto-ley 6/2019, which the mirror does not hold. No case is on those days.
- Whether the weeks that may be taken until the child is eight, two from 31 July 2025 and three from 26 November 2026, are within the topic's question, which leaves out leave for older children and also leaves out the time within which leave must be taken. The cases on those days take the whole length or seventeen weeks.
- Whether, from 1 January 2021, `shared` is `noRule`, an empty list or something else: the text says in so many words that the right cannot be passed on. The cases say only that the cell gives no leave there.
- How a list is cut into parts where the pay is one. The cases take a leave whole or cut where the text cuts it.
- Multiple births and a child's disability from 1 April 2019 to 31 December 2020, while the thirteenth transitional provision applies paragraph 6 step by step and names neither.
- Two local facts together.
- The pay before 2 January 2016, under a Social Security Act that the mirror does not hold; and the pay of a parent above the maximum contribution base, which a budget law sets and the mirror does not hold. The cases say only that the cell gives no list there.
- A cap on the pay of a parent below the maximum base: the cases write the pay as 100 per cent with no cap.

## Cases

Thirty cases, written from the text alone:

- no list on the day before the Statute, and none from 13 November 2015 to 1 January 2016 for want of the pay (2);
- on 2 January 2016: six weeks the mother's own, ten weeks shared, no list for the other parent; twins and a disability each add two weeks to the shared leave (5);
- on 5 July 2018 the mother's and the shared leave stay (1);
- on 1 April 2019: twelve weeks the mother's own, four shared, eight the other parent's; the same on 31 December 2019 (4);
- on 1 January 2020 and on 31 December 2020: fourteen weeks, two and twelve (2);
- on 1 January 2021: sixteen weeks the mother's own, sixteen the other parent's, no leave shared, and local facts with one child and nothing else give the standard answer (4);
- on 1 January 2021: twins add a week to each parent, triplets two, a disability one; a hospital stay leaves the length open; pay above the ceiling leaves the pay open (5);
- on 30 July 2025 sixteen weeks each; on 31 July 2025 nineteen each or seventeen, no longer sixteen, and no leave shared; on 25 November 2026 not yet twenty (5);
- on 26 November 2026 twenty weeks each or seventeen, and no longer nineteen (2).

Before the encoding was opened the cases were checked against two stand-ins of the reader's own for the cell. All thirty hold against one that follows the reading above. Twenty-two fail against one that answers sixteen weeks for each parent on every day and for every local fact.

## After the encoding was read

All thirty cases hold, and they are in `Cases.lean` as they were written. Nothing in the cases or in the sections above changed after the encoding was read. The commit that holds the provisions, those sections and the cases was made before the encoding was opened, and it is the first of this review's two commits.

The cell answers as the cases expected. It has ten versions, each with a general branch and, but for the first, six exceptions: twins, triplets, four or more children, a disability, a hospital stay and pay above the ceiling. Each parent's leave is one part, paid at 100 per cent with no cap.

- 13 November 2015 to 1 January 2016: the three fields undetermined, with a gap that names the Social Security Act of 1994, and for the other parent the Law 9/2009 as well.
- 2 January 2016 to 4 July 2018: six weeks for the mother, ten shared, and the other parent undetermined with the gap on the Law 9/2009.
- 5 July 2018 to 7 March 2019: the same, and five weeks for the other parent.
- 8 to 31 March 2019: six weeks and ten, and the other parent undetermined with a gap that names the Real Decreto-ley 6/2019.
- 1 April 2019 to 31 December 2019: twelve weeks, four shared, eight for the other parent. In 2020: fourteen, two and twelve.
- 1 January 2021 to 30 July 2025, in two versions that answer alike, the second from 30 June 2023: sixteen weeks each, and `shared` is `noRule`.
- From 31 July 2025 nineteen weeks each, and from 26 November 2026 twenty.

Where the reader left a point open, the cell goes as follows. It counts the weeks that may be taken until the child is eight, so its answer is nineteen and twenty weeks, not seventeen. It gives `shared` as `noRule` from 1 January 2021. It gives the pay with no cap and has pay above the ceiling wait for the budget laws.

Points that no case of the reader's pins:

- The other parent's five weeks from 5 July 2018 to 7 March 2019. Here the reader reads the text otherwise than the cell. The seventh transitional provision of the Statute has one wording in the mirror, with no end, and it says that the leave of the first paragraph of article 48.7 is thirteen days «En tanto no entre en vigor la Ley 9/2009, de 6 de octubre». The cell has the other parent wait for that law's first day until 4 July 2018 and no longer from 5 July 2018, when article 48.7 says «durante cinco semanas», and its notes do not say why the wait ends there. The mirror does not say that the Law 9/2009 had come into force by 5 July 2018. The reader would have left that field undetermined on those days too, with the same gap. It is no mismatch, since the reader wrote no case on it; it is for the coordinator.
- The two paid days of article 37.3 b) of the Statute until 7 March 2019. The cell's notes name them among what is left to a person; the list of five weeks does not hold them.
- The answer from 8 to 31 March 2019, and the day the version of 30 June 2023 starts, on either side of which the cell answers alike.
- The cell's first day: the reader's case on 13 November 2015 says only that no list can be written there.
- Four or more children; twins, triplets and a disability outside 2 January 2016 and 1 January 2021; the two `human` blockers on whether the week of article 48.6 adds to the other parent's eight or twelve weeks in 2019 and 2020; and two local facts together, where the cell answers with Core's conflict.

## Mismatches

None.

## Provisions that only one side found

The cell cites 43 quotes from 15 snapshots, and the reader listed 14 of them. The cell alone cites one: article 19 of the Act as worded on 1 January 2024, for pay above the ceiling from that day. The reader read it after the cases: its paragraph 2 keeps the words the cell quotes.

The reader alone listed twelve, and `review.toml` says of each why it bears on the rule or does not: article 37 of the Statute in two wordings; article 48 as worded on 2 March 2023 and on 1 May 2025; article 177 of the Act in five wordings; article 183 as first worded; the Act's final provision; and its thirty-second transitional provision. The cell's notes name or describe all of them.

## Citations

Each of the cell's 43 quotes was searched for, whole, in its snapshot at the pinned commit `9d06deb7375a`. Each is there once as written. The quotes of article 48 give the figures the answer rests on in each wording: sixteen weeks and the six after the birth, the part the mother may pass on, the five weeks, sixteen weeks for each parent, nineteen and twenty. The quotes of the thirteenth transitional provision give the eight and twelve weeks and the four and two that the mother may give. The quotes of articles 179 and 185 of the Act give the 100 per cent. Each version cites the wording in force on its days.

The first search that the cell's notes list was run again at `9d06deb7375a`, over the 33 norms, word by word. It names what the notes say: in the Statute articles 37, 45, 48, 48 bis, 53, 55 and 85 and the thirteenth transitional provision; in the Act articles 38 and 82 and the twelfth additional provision; and provisions of ten other norms, among them article 373 of the Organic Law 6/1985. The reader read the hits in article 48, in the thirteenth transitional provision and at the opening of article 48 bis, and did not read the others, so the reader did not check for itself that none of them gives the parents leave to share from 1 January 2021.

## The mutation check

`owl review --mutants` found 246 places to change and made 8 changes: the cell's first day one day later; the conditions of the twins and of the triplets of 2016 turned round; and five figures of those two exceptions, three lengths and two shares of pay, one unit up. All 8 were caught. The check runs the cell's cases and this review's against each change.

This review's thirty cases alone were then run against copies of the encoding in a folder outside the checkout, each with one change, 57 in all: the first day one day later; each of the nine later versions starting a day later and a day earlier; twenty-nine lengths one week off, in the general branches of every version but the first and in the exceptions for twins, triplets and a disability of 2016 and of 2021; the other parent given four weeks on 2 January 2016, and two shared weeks given on 1 January 2021; and seven conditions of exceptions of 2016 and of 2021 switched off. They notice 45 and miss 12: the first day; the version of 2 January 2016 a day earlier; the versions of 5 July 2018 and of 8 March 2019 a day later and a day earlier; the version of 1 April 2019 a day earlier; the version of 30 June 2023 a day later and a day earlier; the other parent's five weeks of 5 July 2018 as six; and the mother's six weeks and the ten shared weeks of 8 to 31 March 2019. These are the points listed above that no case pins.

The cell's own cases, run alone in the same way, were run against the first fifteen of these changes only, since each run took more than two minutes: the first day, and the versions up to that of 30 June 2023 a day later and a day earlier. They notice thirteen and miss the two on the version of 30 June 2023, on either side of which the cell answers alike. The other 42 changes were not run against the cell's own cases.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated texts and say `authentic: false`.
- The Law 9/2009 and the day it came into force, the Real Decreto-ley 6/2019, the Social Security Act of 1994 and the budget laws: the mirror holds none, and the reader read none anywhere else.
- The law in force before 13 November 2015, and the day the Statute came into force beyond the mirror's record.
- Paragraphs 1 to 3 of article 48 where no later wording changes them; article 37 of the Statute beyond paragraph 3 b); articles 178, 180 to 182 and 184 of the Act beyond their openings and the differences between their wordings; the nineteenth additional provision of the Statute and the four additional provisions of the Act that the search names.
- That no provision in the mirror gives the parents leave to share from 1 January 2021, beyond article 48 and its transitional provisions.
- Adoption, single parents, the death of a parent or of the child, and the self-employed, which are outside the standard question.
- The cell's own cases against 42 of the 57 single changes, as the section above says.
- Independence: the cell and this reading are from the same account, and the reader had read the same author's other cells on the Statute and on the Act.
