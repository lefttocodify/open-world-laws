# Spain's exclusion from voting: review 170

A dual-model reading, assigned by issue #170 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell.

This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Civic/VotingExclusions/V1.lean`. It asks who is excluded from voting, among citizens of voting age, in a general election of the lower chamber. The answer is a narrowed one. Its headline is what the highest-ranking rule that gives the vote says: universal, naming no group left out, or qualified, where the rule itself withholds the vote from some or lets a lower law do so. Each kind on a checklist of nine is accounted for, by a provision found that leaves members of that group out of the vote or by the searches that found none. The effective answer lists the groups left out, each with the condition on which its members are: all of them, only those a court deprives of the vote in their own case, or those for whom a length reaches a duration. The topic leaves out how long an exclusion lasts after a sentence, which offences a conviction must be for, the vote of citizens of other countries, and an exclusion from standing that leaves the vote intact.
- Core's `Narrowed`, `Accounted` and `Effect` in `OWL/Core/Narrowed.lean`, and Core's `Group`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names article 68.5 of the Constitution and its eighth transitional provision, and articles 2, 3 and 137 of the Organic Law 5/1985 on the general electoral regime; the cell covers from 29 December 1978. `Local.lean` holds no fact.
- The text mirror at the pinned commit `9d06deb7375a`, whose folder `ES` holds 33 norms.

The reader read the same author's other cells for the earlier reviews, among them the two cells on the legislature, which rest on the same electoral law. From them the reader knew that those cells answer with a gap for the days before 21 June 1985, when the electoral rules of 1977 were in force. The branch was started from `main` at `f7ea2de` without listing `main`'s log, and the reader saw no subject line of the commit that added this cell. The cell's pull request and its description were not opened. To check the cases against stand-ins of the reader's own, the cell's `Local.lean` was built alone; the cell's `Encoding.lean` was not built or opened. The assignment gave no convention for this cell; the reader kept the one of the earlier readings, that where a law in force on a day is not in the mirror and the cell cannot know what it says, the cell's answer for those days is a gap, and the cases on those days hold for one.

The search of the mirror, with `git grep`, by regular expression and without regard to case. In every snapshot of the 33 norms in `ES` at `9d06deb7375a`:

- `sufragio activo` names snapshots of article 13 of the Constitution (`boe-a-1978-31229`); of articles 3, 137, 176 and 210 of the Organic Law 5/1985 (`boe-a-1985-11672`); of article 11 of `boe-a-1997-25336`; and of article 37 of the Workers' Statute, on leave to vote.
- `privaci[oó]n del derecho de sufragio|privados? del derecho de sufragio|carecen de derecho de sufragio` names article 3 of the Organic Law 5/1985 in its two wordings, and the article numbered 187 bis, which is on the right to stand.
- `derecho de sufragio` names 61 snapshots: of articles 13 and 68 of the Constitution; of 20 provisions of the Organic Law 5/1985; of sixteen articles of the Penal Code (`boe-a-1995-25444`), among them articles 39, 44 and 56; and of article 109 of `boe-a-2007-19880`.
- `pleno uso de sus derechos pol[ií]ticos|derechos pol[ií]ticos` names article 68 of the Constitution alone.

In the snapshots of the Constitution and of the Organic Law 5/1985, one search for each kind on the checklist:

- prisoners, `presos|reclusos|penados|privad[oa]s de libertad|penitenciari|prisi[oó]n`: articles 17, 25 and 149 of the Constitution, the penalties of the electoral offences in articles 138 to 150 of the Organic Law 5/1985, and its articles 30, 37 and 39, where the registry of convicted persons reports to the census office. None leaves prisoners as such out of the vote.
- the armed forces and the police, `militares|fuerzas armadas|fuerzas y cuerpos de seguridad|polic[ií]a`: twelve articles of the Constitution, and articles 6, 7, 52, 74, 92 and 144 of the Organic Law 5/1985. Article 6 keeps professional soldiers and police in active service from standing. Article 74 has the Government secure the vote of citizens doing military service.
- citizens by naturalisation, `naturaliza|nacionalidad adquirida|carta de naturaleza`: article 11 of the Constitution alone.
- ministers of religion, `ministros? de (culto|religi)|religios|clero|eclesi[aá]stic`: articles 16 and 27 of the Constitution alone.
- people who cannot read and write, `analfabet|leer y escribir|no sepan leer`: articles 26 and 87 of the Organic Law 5/1985. Article 26 is on who may sit at a polling station, and article 87 lets voters who cannot read be helped.
- people under guardianship, `incapaces|incapacidad|incapacitaci|tutela|curatela|discapacidad|psiqui[aá]tric`: seven articles of the Constitution and, of the Organic Law 5/1985, article 3 in its first wording, the eighth additional provision and nine other provisions, on help to vote, on vacancies and on the right to stand.
- citizens abroad, `residentes?[ -]ausentes|residan en el extranjero|fuera del territorio`: article 68 of the Constitution, and articles 31, 32, 36, 71, 75 and 190 and the seventh additional provision of the Organic Law 5/1985, on the census and on how they vote.

No snapshot of the Constitution or of the Organic Law 5/1985 is a marker, and the mirror's records of what its import left out list nothing for either. The mirror's records give the Constitution as in force from 29 December 1978, the Organic Law 5/1985 as published on 20 June 1985 and in force from 21 June 1985, and the Penal Code as in force from 24 May 1996.

These were read in full. Of the Constitution: articles 12, 23, 25 and 68, article 13 in its first wording, and the eighth transitional provision. Of the Organic Law 5/1985: articles 2, 3 and 137 in their two wordings each, articles 4 and 5, article 75 in its wordings of 1985, 2011 and 2022, the eighth additional provision, and the repealing and final provisions.

These were read only in part, at the lines that the searches name: articles 39, 44 and 56 of the Penal Code in the wordings that have the words; articles 6, 26, 30, 31, 37, 39, 72, 74, 87, 176, 187 bis and 210 and the seventh additional provision of the Organic Law 5/1985; and the second wording of article 13 of the Constitution. The other provisions that the searches name were listed and not read.

## Provisions found

The 20 snapshots in `review.toml`, from two norms.

- The Constitution. Article 12: Spaniards are of age at eighteen. Article 13: only Spaniards hold the rights of article 23, but for the vote in municipal elections. Article 23: the right to take part in public affairs through representatives chosen «por sufragio universal». Article 25.2: a person serving a prison sentence keeps the fundamental rights but those that the judgment, the sense of the penalty and the prison law limit. Article 68.1: the Congress is elected «por sufragio universal, libre, igual, directo y secreto, en los términos que establezca la ley». Article 68.5: «Son electores y elegibles todos los españoles que estén en pleno uso de sus derechos políticos.», and the law is to recognise the vote of Spaniards outside Spain. The eighth transitional provision: until the law, elections follow the earlier rules, with the Constitution's age for the vote.
- The Organic Law 5/1985. Article 2, in two wordings: the vote belongs to Spaniards of age who are in none of the cases of article 3, and needs an entry in the census; the wording of 30 January 2011 adds, for municipal elections, an entry in the census of Spaniards resident in Spain. Article 3, in two wordings. The first: «Carecen de derecho de sufragio» those sentenced by a final judgment to the penalty of loss of the vote, for the time of the sentence; those declared without capacity by a final judgment that expressly declares them unable to vote; and those held in a psychiatric hospital with a judge's leave, while it lasts, if the judge expressly declares them unable to vote. The wording of 7 December 2018 keeps the first letter and has the other two as «(Suprimida)». Articles 4 and 5: the vote is cast in person, and no one may be forced. Article 75, in three wordings: how the absent residents who live abroad vote. Article 137, in two wordings: every electoral offence carried, besides its own penalty, the special disqualification «para el derecho del sufragio activo y pasivo», and from 7 July 2021 for the right to stand alone. The eighth additional provision, from 7 December 2018: the limits on the vote set by a court under the two letters now gone are without effect. The repealing provision repeals the electoral rules of 1977, which the mirror does not hold. The final provision: in force the day after its publication.

## Points the text leaves open

The reader did not settle these, and wrote the cases so that they hold either way.

- The headline. Article 68.5 gives the vote to all Spaniards «que estén en pleno uso de sus derechos políticos», and articles 23 and 68.1 speak of universal suffrage, article 68.1 «en los términos que establezca la ley». Whether that is the topic's universal rule, which names no group left out, or its qualified one, which lets a lower law withhold the vote, the reader did not settle. The cases say only that the headline is an answer.
- The condition of the convicted. Article 3.1 a) leaves out those sentenced to the penalty of loss of the vote: a court deprives them in their own case, and until 6 July 2021 article 137 added that penalty to every electoral offence, so that everyone convicted of one lost the vote. The cases say that the convicted are found and listed, and nothing of the condition or of the effect.
- Prisoners. No provision read leaves prisoners as such out of the vote. A penalty of loss of the vote could go with a prison sentence under a penal code that the mirror does not hold for the years before 24 May 1996. The cases say nothing of prisoners, and hold with them in the list or not.
- Which penalty takes the vote away after 6 July 2021. Article 137 no longer does, and the lines of the Penal Code read name the right to stand and «cualquier otro derecho». Letter a) of article 3.1 stands, so the cases say that the provision is still found; they do not say that the convicted are still in the list after that day.
- Those held in a psychiatric hospital, of letter c) of the first wording of article 3.1: a group that the checklist does not name, or part of the people without legal capacity. The cases on the days before 7 December 2018 hold for both.
- The days before 21 June 1985. The electoral rules of 1977 and the penal code of those years are not in the mirror. The cases on those days hold where the cell gives no answer.

## Cases

Thirty-seven cases, written from the text alone:

- the day before the Constitution is outside the cell, and its first day inside (2);
- the headline is an answer: on the first day and on 20 June 1985 where the cell answers, and on 21 June 1985 and at the end of 2026 (4);
- 21 June 1985: the convicted are found and are in the list (2); people declared without legal capacity are found and are in the list, by a court where the cell gives the condition (3); citizens abroad are not found and are not in the list (2); soldiers, police, citizens by naturalisation, ministers of religion and people who cannot read are not found (5);
- 30 January 2011: citizens abroad are not in the list (1);
- 6 December 2018: people declared without legal capacity are still found and in the list (2);
- 7 December 2018: they are not found and not in the list (2); the convicted are found and in the list (2); and the list has no one else (1);
- 7 July 2021: the convicted are found (1);
- the end of 2026: the convicted are found (1); people declared without legal capacity are not found and not in the list (2); citizens abroad are not in the list (1); the list has no one but the convicted (1); and the other five kinds are not found (5).

Before the encoding was opened the cases were checked against three stand-ins of the reader's own for the cell: all thirty-seven hold against two that answer in ways the text allows, and fifteen fail against one made wrong on purpose.

## After the encoding was read

Thirty of the thirty-seven cases hold, and seven fail. The seven are recorded as mismatches below and have left `Cases.lean`; the thirty that hold are in it as they were written. Nothing else in the cases or in the sections above changed after the encoding was read. The provisions, those sections and the thirty-seven cases were committed before the encoding was opened, as `176601e` on `main` at `f7ea2de`. A commit with a case that fails cannot build, so that commit and the record are one commit in this review's pull request. `main` then moved to `621fe18`, with no change to the cell, the topic, Core or the pin, and the commit was made on it.

The cell has four versions, each with one branch:

- from 29 December 1978 to 20 June 1985 the whole answer is undetermined, with one gap that names the electoral rules of 1977 and the Penal Code of 1973;
- from 21 June 1985 to 23 May 1996 the whole answer is undetermined, with a gap that names the Penal Code of 1973;
- from 24 May 1996 to 6 December 2018 the headline is a qualified vote; the convicted and people under guardianship are found, and each narrows; the other seven kinds are searched for; and the list of those left out has the convicted, people under guardianship and those held in a psychiatric hospital with a judge's leave, a group of its own named in the words of article 3.1 c), each left out by a court;
- from 7 December 2018 the headline is the same, the convicted alone are found, and the list has them alone, left out by a court.

The seven cases that fail are all on 21 June 1985. They say that the headline is an answer, that the convicted and people declared without legal capacity are found and are in the list, the latter by a court, and that the list has no citizens abroad. The cell gives no answer at all on that day, so each of them fails. The mismatches below say why the cell's answer stands.

Six of the cases that hold are on 21 June 1985 too: those that say that citizens abroad, soldiers, police, citizens by naturalisation, ministers of religion and people who cannot read are not found. They hold only because the cell gives no answer on that day, and they pin nothing. The reader wrote them in a form that is false both where the cell answers that a kind is found and where the cell gives no answer, and had not meant the second.

Six things in the cell's answer are pinned by no case of the reader's. They make no case fail, and all but the last are points the reader's notes had left open:

- The headline. The cell answers a qualified vote, citing article 68.5. The reader's cases say only that the headline is an answer.
- The effect and the condition of the convicted. The cell writes that article 3.1 a) narrows the headline and does not suspend it, and that the convicted are left out by a court. No case of the reader's is on either.
- Prisoners. The cell writes them as searched for from 24 May 1996, and its notes say that article 3.1 a) turns on a penalty on the vote and not on custody. No case of the reader's is on them.
- Those held in a psychiatric hospital. The cell lists them from 24 May 1996 to 6 December 2018 as a group of its own, left out by a court. The reader's cases on those days hold with them in the list or not.
- The days of the versions. No case of the reader's tells 20 June 1985 from 21 June 1985, since the cell gives no answer on either, and none tells 23 May 1996 from 24 May 1996.
- The answer from 24 May 1996 to 6 December 2018. The reader's cases on those days say that people declared without legal capacity are found and listed on 6 December 2018, and that citizens abroad are not in the list on 30 January 2011. None says that the convicted are found or listed on those days, or that the other kinds are not found: the reader's cases on those points were on 21 June 1985.

One reading of the reader's differs from the cell's and changes no case. The reader's notes above say that article 137 took the vote for every electoral offence until 6 July 2021, which is what the mirror's two wordings of that article give. The cell's notes say that the words on the vote went on 24 May 1996: paragraph 1 f) of the repealing provision of the Penal Code of 1995 repeals the two words that name the active vote «del artículo 137 de la Ley Orgánica 5/1985, de 19 de junio, del Régimen Electoral General.» The reader read that provision after the encoding was opened. It is in the mirror, in its wordings of 24 May 1996 and 5 July 2010, as the cell's notes quote it. The reader's searches had not named it: it has neither `sufragio activo` nor `derecho de sufragio`, and the reader had read the Penal Code only at articles 39, 44 and 56. So the mirror holds two texts that do not agree on the years from 24 May 1996 to 6 July 2021, the wording of article 137 that it dates 21 June 1985 and the repeal. The cell follows the repeal and says so under what is left to a person. On either reading the convicted are found under article 3.1 a) from 24 May 1996, as the cell answers and as the reader's cases say from 7 December 2018.

One thing the reader saw in the text that the cell's notes do not take up. The cell's answer stops being a gap on 24 May 1996, the day the Penal Code of 1995 repealed the Code of 1973, and its notes leave to a person that someone sentenced under the earlier code could still be serving a penalty on the vote after that day, which they say the texts read do not show. The mirror holds the transitional provisions of the Penal Code of 1995, in their wording of 24 May 1996, and the cell's notes do not name them. The first: «Los delitos y faltas cometidos hasta el día de la entrada en vigor de este Código se juzgarán conforme al cuerpo legal y demás leyes penales especiales que se derogan. Una vez que entre en vigor el presente Código, si las disposiciones del mismo son más favorables para el reo, se aplicarán éstas.» The fifth has the courts review the final sentences that are being served, «aplicando la disposición más favorable considerada taxativamente y no por el ejercicio del arbitrio judicial», and the sixth names sentences that are not reviewed. So the text in the mirror says that the earlier code went on being applied after 24 May 1996 to what was done before that day, unless the new one was more favourable. Whether that makes some days after 24 May 1996 days on which the earlier code still bears on the answer, as it does until 23 May 1996, the reader did not settle: it turns on what the earlier code says, which the mirror does not hold. No case of the reader's is on it. The reader read the first to the sixth and the eleventh transitional provisions, after the encoding was opened, and did not read the other six.

## Mismatches

Seven, all on one point: the answer on 21 June 1985, the first day of the Organic Law 5/1985.

- `r170_constitution_gives_the_vote_on_21_june_1985`, withdrawn. The case expected the headline to be an answer.
- `r170_convicted_are_found_on_21_june_1985`, withdrawn. The case expected the convicted to be found.
- `r170_convicted_are_left_out_on_21_june_1985`, withdrawn. The case expected the convicted to be in the list of those left out.
- `r170_people_declared_incapable_are_found_on_21_june_1985`, withdrawn. The case expected people declared without legal capacity to be found.
- `r170_people_declared_incapable_are_left_out_on_21_june_1985`, withdrawn. The case expected them to be in the list.
- `r170_people_declared_incapable_are_left_out_by_a_court_on_21_june_1985`, withdrawn. The case expected an answer in which, where the list gives their condition, it is that a court leaves them out.
- `r170_citizens_abroad_are_not_left_out_on_21_june_1985`, withdrawn. The case expected an answer whose list has no citizens abroad.

Each case rests on words that the mirror holds in the wording in force on that day: article 68.5 of the Constitution, and letters a) and b) of article 3.1 of the Organic Law 5/1985. The cell's notes read those words as the cases do, and from 24 May 1996 the cell gives the answer that the cases expected. On 21 June 1985 the cell gives no answer: the whole answer is undetermined until 23 May 1996, with a gap that names the Penal Code published by the Decreto 3096/1973, which the mirror does not hold.

The mirror shows that the earlier code stood until then. The repealing provision of the Penal Code of 1995 repeals «El texto refundido del Código Penal publicado por el Decreto 3096/1973, de 14 de septiembre», and its seventh final provision brings the new code into force six months after its publication; the mirror's record gives 24 May 1996 as its first day. Article 3.1 a) leaves out those who serve a penalty that takes the vote, and until that day the earlier code set the penalties. The cell's notes say that without it prisoners cannot be accounted for as found or as searched for. An answer of this topic accounts for every kind on the checklist as one or the other, so the cell cannot give the headline or the other kinds and leave prisoners open.

The reader's notes, written before the cases, say the same of prisoners: that a penalty of loss of the vote could go with a prison sentence under a penal code that the mirror does not hold for the years before 24 May 1996. They also keep the convention of the earlier readings, that where a law in force on a day is not in the mirror and the cell cannot know what it says, the cell's answer for that day is a gap, and the cases on that day hold for one. The reader applied it to the days before 21 June 1985 and not to 21 June 1985, and wrote the seven cases in the form that needs an answer. Under the convention the cell's answer stands, and the seven cases are withdrawn. None of them says anything of the text that the cell's notes do not also say.

## Provisions that only one side found

The cell cites nine quotes from seven snapshots: article 68 and the eighth transitional provision of the Constitution; and, of the Organic Law 5/1985, article 2 in its two wordings, article 3 in its two wordings, and article 137 in its first wording. The reader listed all seven. The reader alone listed thirteen more, and `review.toml` says of each why it bears on the rule or does not: articles 12, 13, 23 and 25 of the Constitution; and, of the Organic Law 5/1985, articles 4 and 5, article 75 in three wordings, article 137 in its wording of 7 July 2021, the eighth additional provision, and the repealing and final provisions. The cell's notes quote or name ten of the thirteen and come to the same view of each. They do not name article 12 of the Constitution or articles 4 and 5 of the Organic Law 5/1985, none of which changes a part of the answer. No provision that the cell cites is missing from the reader's list.

The cell's notes rest on provisions that neither the encoding cites nor the reader listed: of the Penal Code of 1995, the repealing provision, the seventh final provision and articles 39, 41, 44, 45 and 56; and, of the Organic Law 5/1985, articles 74 and 87. The reader had read articles 39, 44 and 56 of the Penal Code and articles 74 and 87 of the Organic Law 5/1985 in part before the cases, and read the repealing provision and the seventh final provision after the encoding was opened. The words that the cell's notes quote from the two last are in the mirror as quoted.

## Citations

Each of the cell's nine quotes was searched for, whole, in its snapshot at the pinned commit `9d06deb7375a`. Seven are there once as written. The two of article 3.1 a), in the wordings of 21 June 1985 and of 7 December 2018, join the opening words of paragraph 1 and letter a), which the snapshot keeps on two lines; each is there once when a break of line counts as a space.

- `c68`: the first paragraph of article 68.5 of the Constitution. It supports the headline, a vote for the Spaniards in full use of their political rights.
- `cdt8`: paragraph 3 of the eighth transitional provision. It supports that elections followed the earlier rules until the electoral law.
- `l2y1985` and `l2y2011`: article 2.1 in its two wordings. They support that the vote belongs to Spaniards of age who are in none of the cases of article 3.
- `l3a1985` and `l3a2018`: article 3.1 a) in its two wordings. They support that the convicted are found, and are left out by a court.
- `l3b` and `l3c`: letters b) and c) of article 3.1 in the first wording. They support that people declared without legal capacity are found, and that they and those held in a psychiatric hospital are left out by a court, until 6 December 2018.
- `l137`: article 137 in its first wording. The cell cites it only in the version from 21 June 1985 to 23 May 1996, whose answer is the gap.

The quotes of article 2.1 and of article 3.1 a) are once in the other wording of their article too; those of letters b) and c) are not in the wording of 7 December 2018, and that of article 137 is not in the wording of 7 July 2021. Each version cites the wording in force on its first day, but for article 137, as said above.

The eight searches that the cell's notes list were run again at `9d06deb7375a`, over the 33 norms, without regard to case, the second with its words as whole words, and the second to the eighth only in the snapshots that have `sufragio`, `elector`, `voto` or `votar`. Each names the provisions that the cell's notes list for it, and no other. The reader read the hits in the Constitution and in the Organic Law 5/1985 named above, and did not read the hits in the other norms, so the reader did not check that none of them leaves a kind out of the vote.

## The mutation check

`owl review --mutants` found four places to change and made four changes: the first day of each of the four versions one day later, the version before it ending a day later. All four were caught. The check runs the cell's cases and this review's against each change.

This review's thirty cases alone were then run against copies of the encoding in a folder outside the checkout, each with one change, forty-one in all: the cell's first day one day later; the first day of each of the three later versions one day later and one day earlier; the headline of each of the two versions that answer turned to a universal vote; each kind on the checklist of those two versions turned from found to searched for or from searched for to found, and each effect from narrowing to suspending; each group taken out of the list, each condition turned from a court to all, the group of article 3.1 c) turned into prisoners, and people under guardianship and citizens abroad added to the list from 7 December 2018. They notice fifteen. The twenty-six they do not notice:

- the first days of 21 June 1985 and of 24 May 1996, each one day later and one day earlier (4);
- the headline of each version (2);
- each of the three effects, and each of the four conditions (7);
- in the version from 24 May 1996 to 6 December 2018: prisoners found, the convicted searched for, each of the six other kinds found, the convicted taken out of the list, and the group of article 3.1 c) taken out or turned into prisoners (11);
- in the version from 7 December 2018: prisoners found, and citizens abroad found (2).

The headline, the effects, the conditions, prisoners and the group of article 3.1 c) are points the reader had left open. Cases that say, on a day from 24 May 1996 to 6 December 2018, that the convicted are found and listed and that each of the six kinds from citizens abroad to people who cannot read is not found would have caught eight more, and a case that citizens abroad are not found at the end of 2026 one more; the reader's cases on those points were on 21 June 1985, where six hold only because the cell gives no answer and seven were withdrawn. A case that expects no answer on 23 May 1996 and one on 24 May 1996 would have caught the two changes of that day.

The cell's own cases, run alone in the same way, notice forty. The one they do not notice is the effect of the provision on people under guardianship, from 24 May 1996 to 6 December 2018, turned from narrowing to suspending.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated text, and each says `authentic: false`.
- The Penal Code of 1973, the electoral rules of 1977 and the penitentiary law that article 25.2 of the Constitution names. The mirror holds none, and the reader read none anywhere else.
- What the gazette entry that the snapshot of article 137 of 7 July 2021 links to is. The cell's notes say that a reviewer read it in the gazette, outside the mirror, and that it is a judgment of the Constitutional Court that changes no word of the article. The reader read only the mirror, whose records list no norm of that id.
- Which of the mirror's two texts on article 137 holds for the years from 24 May 1996 to 6 July 2021: the wording that keeps the words on the vote, or the repeal of 1996.
- Whether the earlier penal code still bears on the answer on days after 24 May 1996, under the transitional provisions of the Penal Code of 1995.
- That no norm in the mirror but the Constitution and the Organic Law 5/1985 leaves a kind on the checklist out of the vote: the reader's own searches for each kind were of those two norms, and of the cell's searches the reader read only the hits in them.
- The Penal Code of 1995 beyond the lines of articles 39, 44 and 56 that the searches name, its repealing provision, its seventh final provision and seven of its thirteen transitional provisions.
- The days of the wordings, which are the mirror's, and the days on which the Constitution, the Organic Law 5/1985 and the Penal Code came into force beyond the mirror's records and their own final provisions.
- Independence: the cell and this reading are from the same account, and the reader had read the same author's other cells, among them those that rest on the same electoral law.
