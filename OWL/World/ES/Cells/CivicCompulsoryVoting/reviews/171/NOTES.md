# Spain's compulsory voting: review 171

A dual-model reading, assigned by issue #171 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell.

This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Civic/CompulsoryVoting/V1.lean`. It asks whether voting is required, and what the penalty is, of a registered citizen aged 30 who does not vote in a general election of the lower chamber and gives no excuse. The answer is a duty: compulsory, with the penalties for a first failure, the age from which the duty ends and the groups excused; or voluntary. Voting is a duty only where a written rule makes it one. Where none does, the answer is voluntary, citing the provision that gives the right to vote. The topic leaves out a duty only to register, elections other than those of the legislature, and whether penalties are imposed in practice.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 23.1 and 68.5 of the Constitution, its eighth transitional provision, and articles 2 and 5 of the Organic Law 5/1985 on the general electoral regime; the cell covers from 29 December 1978. `Local.lean` holds no fact.
- Core's `Outcome`, in `OWL/Core/Outcome.lean`.
- The text mirror at the pinned commit `9d06deb7375a`, whose folder `ES` holds 33 norms.

The reader read the same author's other cells for the earlier reviews, among them the cell on exclusion from voting, for review 170, which rests on the same articles of the Constitution and of the electoral law. From it the reader knew that that cell answers with a gap for the days before 21 June 1985, when the electoral rules of 1977 were in force, and with a gap until 23 May 1996 for the Penal Code of 1973. The branch was started from `main` at `3eee8c8` without listing `main`'s log, and the reader saw no subject line of the commit that added this cell. The cell's pull request and its description were not opened. To check the cases against stand-ins of the reader's own, the cell's `Local.lean` was built alone; the cell's `Encoding.lean` was not built or opened. The assignment gave no convention for this cell; the reader kept the one of the earlier readings, that where a law in force on a day is not in the mirror and the cell cannot know what it says, the cell's answer for those days is a gap, and the cases on those days hold for one.

The search of the mirror, with `git grep`, by regular expression and without regard to case. In every snapshot of the 33 norms in `ES` at `9d06deb7375a`:

- `voto obligatorio|sufragio obligatorio|obligaci[oó]n de votar|deber de votar|obligad[oa]s? a votar|obligatoriedad del voto` names nothing.
- `obligado o coaccionado` names article 5 of the Organic Law 5/1985 (`boe-a-1985-11672`) alone.
- `deber c[ií]vico|derecho y (el )?deber|deber de (emitir|ejercer)|ejercicio obligatorio|voto es (libre|obligatorio|un deber)|deber(á|án) votar|tienen el deber de` names articles 3, 30 and 35 of the Constitution (`boe-a-1978-31229`), on the language, the defence of Spain and work, and snapshots of three other norms, which were listed and not read.
- `deber inexcusable` names article 37 of the Workers' Statute (`boe-a-2015-11430`) in each of its sixteen wordings, article 1 of the Civil Code, on judges, and one article of the Organic Law 6/1985, on the members of the General Council of the Judiciary.
- `abstenci[oó]n|abstenerse de votar|no votar|dejar de votar|dejen de votar` names snapshots of twelve norms. In the Organic Law 5/1985 it names articles 146 and 197; article 197 is on a motion of censure in a town council. The hits in the other eleven norms were listed and not read: by the norms they are in, the reader took them to be on judges, prosecutors and members of bodies who stand aside, and did not check it.

In the snapshots of the Constitution and of the Organic Law 5/1985:

- `obligatori|obligaci[oó]n|obligad` names, of the Organic Law 5/1985, article 5; article 27, under which the posts at a polling station are compulsory; article 32, under which the entry in the census is; and provisions on what town halls, consulates, the media, the boards, the members of a polling station, the parties and the members of the chambers must do. The reader read each hit at its line: none obliges a voter to vote.
- `multa|sanci[oó]n|sancionad` names seventeen provisions of the Organic Law 5/1985: article 19, on the fines that the electoral boards impose, articles 132, 134 and 136, and thirteen of the offences and infractions of articles 139 to 153. The reader searched them for a line that names both a penalty and a voter: none punishes a voter who does not vote.
- `voluntariamente|voluntario` names article 3 of the Organic Law 5/1985 in its wording of 7 December 2018, and articles 6 and 96, which are on other things.
- `sufragio`, in the Constitution, names articles 13, 23, 68, 69, 140 and 152.

No snapshot of the Constitution or of the Organic Law 5/1985 is a marker, and the mirror's records of what its import left out list nothing for either. For the Workers' Statute they list one wording of article 37, of 23 October 2026, of two of that day, the later of which the mirror keeps. The mirror's records give the Constitution as in force from 29 December 1978, the Organic Law 5/1985 as in force from 21 June 1985, and the Workers' Statute as in force from 13 November 2015.

These were read in full. Of the Constitution: articles 23 and 68 and the eighth transitional provision. Of the Organic Law 5/1985: articles 2 and 3 in their two wordings each, articles 4 and 5, article 146 in its two wordings, article 153 in its four wordings, and the repealing and final provisions. Articles 23 and 68, the transitional provision, articles 2 to 5 and the repealing and final provisions were read for review 170, in the same session.

These were read only in part: article 32 of the Organic Law 5/1985, at its first three paragraphs in each of its two wordings; article 37 of the Workers' Statute, at paragraph 3 in its wordings of 13 November 2015 and of 26 November 2026, and at the line of letter d) in the other fourteen; and articles 6, 27, 96 and 197 and the offences of articles 139 to 150 of the Organic Law 5/1985, at the lines that the searches name.

## Provisions found

The 20 snapshots in `review.toml`, from three norms.

- The Constitution. Article 23.1: «Los ciudadanos tienen el derecho a participar en los asuntos públicos, directamente o por medio de representantes, libremente elegidos en elecciones periódicas por sufragio universal.» Article 68.1: the Congress is elected «por sufragio universal, libre, igual, directo y secreto, en los términos que establezca la ley». Article 68.5: «Son electores y elegibles todos los españoles que estén en pleno uso de sus derechos políticos.» The eighth transitional provision: until the law, elections follow the earlier rules. The Constitution speaks of a right, and no article of it makes the vote a duty.
- The Organic Law 5/1985. Article 2, in two wordings: «El derecho de sufragio corresponde a los españoles mayores de edad que no estén comprendidos en ninguno de los supuestos previstos en el artículo siguiente.» Article 4: the vote is cast in person, and once. Article 5, in its one wording: «Nadie puede ser obligado o coaccionado bajo ningún pretexto en el ejercicio de su derecho de sufragio, ni a revelar su voto.» Article 3.2, in the wording of 7 December 2018: «Toda persona podrá ejercer su derecho de sufragio activo, consciente, libre y voluntariamente, cualquiera que sea su forma de comunicarlo y con los medios de apoyo que requiera.» Article 32, in two wordings: «La inscripción en el censo electoral es obligatoria.», a duty to be on the register, which the town halls enter of their own motion, and none to vote. Article 146, in two wordings: it punishes those who by rewards ask for a vote or lead a voter to abstain, and those who with violence or intimidation press on voters «para que no usen de su derecho, lo ejerciten contra su voluntad o descubran el secreto de voto». Article 153, in four wordings: the electoral board fines every breach «de las normas obligatorias establecidas en la presente Ley» that is no offence; no norm of the law obliges a voter to vote. The repealing provision repeals the electoral rules of 1977, which the mirror does not hold. The final provision: in force the day after its publication.
- The Workers' Statute, article 37.3 d), in the wordings of 13 November 2015 and of 26 November 2026: the worker may be away from work with pay «Por el tiempo indispensable, para el cumplimiento de un deber inexcusable de carácter público y personal, comprendido el ejercicio del sufragio activo.» The same words are in each of the sixteen wordings of the article. The reader's reading: the provision gives a worker paid leave and binds the employer; it counts the time to vote with the time for a public duty, and puts no duty on a voter and no penalty on one who does not vote. Article 5 of the Organic Law 5/1985 says that no one may be obliged in the exercise of the right. The reader took the point as settled by those words and wrote the cases on it; a person may want to read it.

## Points the text leaves open

The reader did not settle these, and wrote the cases so that they hold either way.

- The days before 21 June 1985. The electoral rules of 1977, which the eighth transitional provision kept for elections, are not in the mirror, and the reader cannot know whether they made the vote a duty. The Constitution gives a right and makes no duty. The cases on those days hold where the cell answers that voting is voluntary and where it gives no answer; they say only that the cell does not call the law silent.
- Whether a law that the mirror does not hold bore on the question between 21 June 1985 and the end of 2026: a penal code before 24 May 1996, or the Workers' Statutes before 13 November 2015. The reader found no sign in the mirror that one did, and article 5 has stood in its one wording since 21 June 1985. The cases from that day say that voting is voluntary. If the cell answers a gap for some of those days, those cases fail.

## Cases

Twelve cases, written from the text alone:

- the day before the Constitution is outside the cell, and its first day inside (2);
- no duty on the first day and on 20 June 1985, where the cell answers (2), and the cell does not call the law silent on the first day (1);
- voting is voluntary on 21 June 1985, the first day of the Organic Law 5/1985 (1); on 30 January 2011, the day of the second wordings of articles 2 and 146 (1); on 12 and on 13 November 2015, the day before the Workers' Statute and its first day (2); on 6 and on 7 December 2018, the day before the second wording of article 3 and its first day (2); and at the end of 2026 (1).

The answer is one word from 21 June 1985, so seven of the cases say the same thing on seven days, each a day on which a text that bears on the question begins or the day before it.

Before the encoding was opened the cases were checked against three stand-ins of the reader's own for the cell: all twelve hold against two that answer in ways the text allows, one with a gap until 20 June 1985 and one that answers a voluntary vote from the first day, and six fail against one made wrong on purpose.

## After the encoding was read

All twelve cases hold, and they are in `Cases.lean` as they were written. Nothing in the cases or in the sections above changed after the encoding was read. The commit that holds the provisions, those sections and the cases was made before the encoding was opened, and it is the first of this review's two commits.

The cell answers as the cases expected. It has two versions, each with one branch. Until 20 June 1985 the whole answer is undetermined, with one gap that names the Real Decreto-ley 20/1977, which the mirror does not hold. From 21 June 1985 voting is voluntary, citing article 5 of the Organic Law 5/1985, article 2.1 and articles 23.1 and 68.5 of the Constitution.

Two things in the cell's answer are pinned by no case of the reader's. They make no case fail, and both are the one point the reader's notes had left open:

- The gap until 20 June 1985. The reader's two cases on those days hold for a gap and for a voluntary vote, and the third says only that the cell does not call the law silent.
- The day the answer begins, 21 June 1985. The reader's cases say that voting is voluntary on that day, and nothing of the day before.

The cell reads article 37.3 d) of the Workers' Statute as the reader did: it obliges the employer to grant the time and makes nobody vote. The cell does not cite it and has no version for it. The reader's second open point, a law that the mirror does not hold and that could bear on the days from 21 June 1985, the cell does not take as a gap: its answer is voluntary from that day. Its notes say that the mirror does not hold the earlier Workers' Statutes, and say nothing of the penal code before 24 May 1996.

Two things the reader saw in the text that the cell's notes do not take up. Neither changes the answer:

- Article 3.2 of the Organic Law 5/1985, in the wording of 7 December 2018, says in so many words that the vote is exercised «libre y voluntariamente». The cell's notes name article 3.2 only as first worded. The answer is voluntary from 21 June 1985 without it.
- Article 32.1 of the Organic Law 5/1985: «La inscripción en el censo electoral es obligatoria.» It is a duty only to be on the register, which the topic leaves out, and the cell's first search, which reads the sentences that name the vote, does not reach it.

## Mismatches

None.

## Provisions that only one side found

The cell cites five quotes from five snapshots: articles 23 and 68 and the eighth transitional provision of the Constitution, and articles 2 and 5 of the Organic Law 5/1985, each in its first wording. The reader listed all five. The reader alone listed fifteen more, and `review.toml` says of each why it bears on the rule or does not: of the Organic Law 5/1985, the second wording of article 2, article 3 in the wording of 7 December 2018, article 4, article 32 in two wordings, article 146 in two, article 153 in four, and the repealing and final provisions; and article 37 of the Workers' Statute in two wordings.

The cell's notes quote or name eleven of the fifteen and come to the same view of each. They do not name four: article 3 in the wording of 7 December 2018, article 4 and the two wordings of article 32. None of the four changes the answer. No provision that the cell cites is missing from the reader's list.

## Citations

Each of the cell's five quotes was searched for, whole, in its snapshot at the pinned commit `9d06deb7375a`. All five are there once as written.

- `c23`: article 23.1 of the Constitution. It supports that the citizens have a right to take part through representatives elected by universal suffrage.
- `c68`: the first paragraph of article 68.5. It supports who the electors are.
- `cdt8`: the opening of paragraph 3 of the eighth transitional provision. It supports that elections followed the earlier rules until the electoral law, on which the gap rests.
- `l5`: article 5 of the Organic Law 5/1985. It supports that voting is voluntary: no one may be obliged in the exercise of the right.
- `l2`: article 2.1. It supports that the vote is a right of the Spaniards of age.

The quote of article 2.1 is once in the wording of 30 January 2011 too, and article 5 has one wording, so the version from 21 June 1985 needs no other. Each version cites each provision in the wording in force on its first day.

The three searches that the cell's notes list were run again at `9d06deb7375a`, over the 33 norms, without regard to case, reading as a sentence each stretch of text between full stops, semicolons, colons or line breaks. The first names the provisions that the notes list, and no other. The second names articles 19, 143, 144, 145, 147, 149, 150 and 153 of the Organic Law 5/1985 and articles 304 bis and 558 of the Penal Code, as the notes say. The third names snapshots of twelve norms, among them article 146 of the Organic Law 5/1985. Of the hits of the three searches the reader read those in the Organic Law 5/1985 and in the Workers' Statute, at the lines that the searches name, and did not read the hits in the other norms, so the reader did not check that none of them makes voting a duty or punishes a voter.

## The mutation check

`owl review --mutants` found two places to change and made two changes: the first day of each of the two versions one day later. Both were caught. The check runs the cell's cases and this review's against each change.

This review's twelve cases alone were then run against copies of the encoding in a folder outside the checkout, each with one change, seven in all: the cell's first day one day later; the first day of the second version one day later and one day earlier; the answer from 21 June 1985 turned into a duty with no penalty, and into a gap; and the answer until 20 June 1985 turned into a voluntary vote, and into no written rule. They notice five. The two they do not notice are the second version from 20 June 1985 and a voluntary vote before 21 June 1985: the reader's cases on those days hold for a voluntary vote and for a gap, the point the reader had left open. A case that expects no answer on 20 June 1985 would have caught both.

The cell's own cases, run alone in the same way, notice all seven.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated text, and each says `authentic: false`.
- The electoral rules of 1977, the Workers' Statutes before 13 November 2015 and the penal code before 24 May 1996. The mirror holds none, and the reader read none anywhere else. So the reader could not check that no law in force from 21 June 1985 made voting a duty; article 5 of the Organic Law 5/1985 has said since that day that no one may be obliged.
- That no norm in the mirror but the Constitution, the Organic Law 5/1985 and the Workers' Statute bears on the question: the reader's searches of all 33 norms name no other, and the reader did not read their hits in the other norms.
- Articles 27, 32 and 37 beyond the paragraphs read, and the offences of articles 139 to 150 of the Organic Law 5/1985 beyond the lines that the searches name.
- The days of the wordings, which are the mirror's.
- Independence: the cell and this reading are from the same account, and the reader had read the same author's cell on exclusion from voting, which rests on the same texts, for review 170.
