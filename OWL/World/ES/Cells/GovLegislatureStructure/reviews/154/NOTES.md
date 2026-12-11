# Spain's structure of the legislature: review 154

A dual-model reading, assigned by issue #154 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell.

This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Legislature/Structure/V1.lean`. It asks how many chambers the legislature has, how many seats each has and how long their members serve. The answer has two parts: the lower or only chamber, and the upper chamber as an outcome. A chamber has its seats, as Core's size, and its members' term, as Core's tenure. Of two chambers the lower is the one whose seats are shared out by population. Where no text fixes the number of seats, the seats are `noRule`. The topic leaves out how seats are shared out among districts, the staggered renewal of an upper chamber and the members who sit by right of another office.
- Core's `Size` in `OWL/Core/Count.lean`, `Tenure` in `OWL/Core/Tenure.lean`, `Duration` in `OWL/Core/Duration.lean` and the list of actors in `OWL/Core/Actor.lean`, and the lines of `docs/core.md` on a size.
- Zedland's cell of the same topic, its `Cases.lean` and the answer in its `Encoding.lean`, for the shape of an answer and of a case. Zedland's law is invented.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 66, 68, 69 and 141 of the Constitution and its eighth transitional provision, and articles 161, 162 and 165 of the Organic Law 5/1985 on the general electoral regime. The comment of `Local.lean` says that the Constitution makes up the Cortes Generales of the Congreso de los Diputados and the Senado. So the reader knew these provisions before the search.
- The skills `find-sources` and `cross-read-cell` on markers and on the records of what the mirror's import left out, which are new since the last reading.
- The text mirror at the pinned commit `9d06deb7375a`, whose folder `ES` holds 33 norms.

Seen before the cases: the same author's cells read for the earlier reviews in the same session, review 143 the last of them. The branch was started from `main` at `433b980` without listing `main`'s log, and the reader saw no subject line of the commit that added this cell. The cell's pull request and its description were not opened. To check the cases against stand-ins of the reader's own, the cell's `Local.lean` was built alone; the cell's `Encoding.lean` was not built or opened. The assignment gave no convention for this cell; the reader kept the one of the earlier readings, that where a law in force on a day is not in the mirror and the cell cannot know what it says, the cell's answer for those days is a gap that names it.

The search of the mirror, in every snapshot of the 33 norms in `ES` at `9d06deb7375a`, with `git grep`, by regular expression and without regard to case:

- `trescientos cincuenta|350 Diputados` names article 162 of the Organic Law 5/1985 (`boe-a-1985-11672`) and ten articles of the Organic Law 6/1985 of the Judiciary, the ten whose own number begins with those words.
- `n[uú]mero de Diputados|n[uú]mero (total |concreto )?de Senadores` names 18 provisions: article 74 of the Constitution; article 14 of the Organic Law 2/1980; four articles of the Standing Orders of the Congress and six of those of the Senate; and six provisions of the Organic Law 5/1985, articles 162 and 165 among them.
- `Senadores? (m[aá]s )?por cada mill[oó]n|para cada mill[oó]n` names article 165 of the Organic Law 5/1985. Article 69 of the Constitution has the same rule in the words «otro más por cada millón».
- `mandato de los (Diputados|Senadores)|mandato de (cuatro|4) años|elegido por cuatro años` names articles 68 and 69 of the Constitution, four articles of the Organic Law 5/1985 and article 46 of the Standing Orders of the Senate.
- `legislatura` names 19 provisions: eight of the Standing Orders of the Congress, nine of those of the Senate, article 5 of the Organic Law 3/1984 and article 9 of the Organic Law 5/1985.
- `Cortes Generales (est[aá]n|se) (formadas|componen)|C[aá]maras? (Alta|Baja)|bicameral` names nothing but article 66 of the Constitution, read directly.
- `Senadores? (designados|vitalicios|natos|por derecho propio)` names article 155 of the Organic Law 5/1985 and five provisions of the Standing Orders of the Senate, all for the Senators that the Comunidades Autónomas designate.

No snapshot of the Constitution or of the Organic Law 5/1985 is a marker, and the mirror's records of what its import left out list nothing for either. They list one version of article 23 of the Standing Orders of the Congress and the preamble of those of the Senate.

These were read in full. Of the Constitution: articles 66, 67, 68, 78, 115, 116 and 141, article 69 in its two wordings, and the eighth transitional provision. Of the Organic Law 5/1985: articles 161 and 165 in their two wordings, articles 162 and 166, the first transitional provision and the repealing and final provisions. Of the Standing Orders of the Congress: article 22 in its two wordings. Of the Standing Orders of the Senate: article 1 in its two wordings, article 18 in its three and article 46 in the first.

These were read only in part: the seventh additional provision of the Organic Law 5/1985, at the lines on article 162, and its article 155, at the lines on the designated Senators. The other provisions that the searches name were listed and not read.

The mirror's record gives the Constitution as published and in force on 29 December 1978, and the Organic Law 5/1985 as published on 20 June 1985 and in force from 21 June 1985, which is what its final provision says: «entrará en vigor al día siguiente de su publicación». The days of the later wordings are the mirror's: 20 May 2026 for article 69 of the Constitution, and 3 July 2026 for articles 161 and 165 of the Organic Law 5/1985.

## Provisions found

`review.toml` lists twenty-seven snapshots: ten of the Constitution, nine of the Organic Law 5/1985, two of the Standing Orders of the Congress and six of those of the Senate. What they say, for the question:

- Two chambers. Article 66.1 of the Constitution: «Las Cortes Generales representan al pueblo español y están formadas por el Congreso de los Diputados y el Senado.» Article 68.2 shares out the seats of the Congress «en proporción a la población», and article 69.1 says «El Senado es la Cámara de representación territorial.» So the Congress is the lower chamber of the topic and the Senate the upper.
- The seats of the Congress. Article 68.1 of the Constitution: «El Congreso se compone de un mínimo de 300 y un máximo de 400 Diputados», as the law sets. Article 162.1 of the Organic Law 5/1985, in its one wording: «El Congreso está formado por trescientos cincuenta Diputados.» Its repealing provision repeals «el Real Decreto-ley 20/1977, de 18 de marzo, sobre normas electorales», which the mirror does not hold.
- The term of the Congress. Article 68.4: «El Congreso es elegido por cuatro años. El mandato de los Diputados termina cuatro años después de su elección o el día de la disolución de la Cámara.» Article 22 of the Standing Orders of the Congress has a Diputado lose the seat when the mandate ends, «al expirar su plazo o disolverse la Cámara».
- The seats of the Senate. Article 69 of the Constitution: four Senators in each province (69.2); in the island provinces three for each of the larger islands and one for each of the others it names (69.3); two each for Ceuta and Melilla (69.4); and each Comunidad Autónoma designates «un Senador y otro más por cada millón de habitantes de su respectivo territorio» (69.5). Article 165 of the Organic Law 5/1985 says the same, and counts the designated Senators by the census in force at the last general election to the Senate. No text gives the Senate a number of members.
- The wordings of 2026. Article 69.3 of the Constitution named «Ibiza-Formentera» as one of the islands or groups with one Senator. In the wording of 20 May 2026 it names «Ibiza, Formentera» as two islands with one Senator each. Articles 161.2 and 165.2 of the Organic Law 5/1985 follow in the wording of 3 July 2026.
- The term of the Senate. Article 69.6, the same in both wordings: «El Senado es elegido por cuatro años. El mandato de los Senadores termina cuatro años después de su elección o el día de la disolución de la Cámara.» Article 18 of the Standing Orders of the Senate ends the mandate «al concluir la legislatura o ser disuelta la Cámara», and, for the designated Senators, also when their assembly says so. Article 1.2 speaks of Senators «designados para un período no coincidente con la legislatura del Senado», who show after each election that their designation stands, «de conformidad con la legislación correspondiente».
- The first chambers. The eighth transitional provision, paragraph 1: «Las Cámaras que han aprobado la presente Constitución asumirán, tras la entrada en vigor de la misma, las funciones y competencias que en ella se señalan, respectivamente, para el Congreso y el Senado, sin que en ningún caso su mandato se extienda más allá del 15 de junio de 1981.» Paragraph 3 has the rules in force before apply to an election until the law develops articles 68 and 69.
- Dissolution. Article 115 lets the President of the Government propose the dissolution of the Congress, of the Senate or of both, and article 78 keeps a Diputación Permanente of each chamber until the new Cortes are formed.

## Points the text leaves open

- The seats of the Congress before 21 June 1985. The Constitution gives a range and leaves the number to the law. The electoral rules of 1977, which the Organic Law 5/1985 repeals, are not in the mirror. Whether the cell answers with the range of article 68.1 or with a gap that names those rules, the text and the convention do not settle between them. The two cases on those days hold for the range and for an answer that gives no seats, and for nothing else.
- The chambers of 29 December 1978. They were elected before the Constitution, under rules that the mirror does not hold, and the transitional provision gives them the functions of the Congress and the Senate until 15 June 1981 at the latest. How many members they had and how long they were elected for, no text in the mirror says. The cases on the first day hold where the cell gives no answer.
- The number of Senators. It moves with the population of each Comunidad Autónoma, and the number of provinces that elect four is not said in one place. Whether the seats are `noRule`, a size with a least number, or undetermined for a fact, the text does not say and the topic's rule for silence does not clearly reach a number that a formula gives. No case says which. Three cases say only that, where the cell gives a size, it is not one exact number.
- The end of a mandate by dissolution. A tenure in Core may end with an actor's own term. Whether the dissolution of the chamber is that, the text does not say. The cases pin the four years and do not look at what else ends the tenure, except that one case says that no age and no limit of terms is set for a Diputado.
- The Senators that the Comunidades Autónomas designate. Article 69.6 gives every Senator four years. The Standing Orders of the Senate know of Senators designated for a period that is not the Senate's legislature, under legislation that the mirror does not hold. The cases on the Senate's term hold for four years and for an answer that gives no term.
- Ibiza and Formentera from 20 May to 2 July 2026. The Constitution gives each island a Senator from 20 May 2026, and the Organic Law 5/1985 says so only from 3 July 2026. No case turns on it, since no case gives the Senate a number.
- Whether a Diputado or a Senator may serve any number of terms. No text limits it. One case says so for the Congress at the end of 2026.

## Cases

Twenty-two cases, written from the text alone and committed with the provisions before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. Each case pins one point, on one day. Every case's name opens with `r154_`, so that none can be the name of one of the cell's own cases.

- The day before the Constitution was published is outside the cell's coverage, and the day it was published is inside.
- Before the Organic Law 5/1985, five cases, each of which holds where the cell gives no answer: the seats of the Congress, where given, are from 300 to 400, on 29 December 1978 and on 20 June 1985; its term, where given, is four years, on 29 December 1978 and on 1 January 1982; and there is an upper chamber on 29 December 1978.
- The seats of the Congress from 21 June 1985, five cases: exactly 350 on that day, on 1 January 2000, on 20 May 2026, on 3 July 2026 and at the end of 2026.
- The term of the Congress, three cases: four years on 21 June 1985 and at the end of 2026, and no age and no limit of terms at the end of 2026.
- Two chambers, two cases: there is an upper chamber on 21 June 1985 and at the end of 2026, described or left open with a blocker, and not written as absent.
- The term of the Senate, two cases: where the cell gives it, four years, on 21 June 1985 and at the end of 2026.
- The seats of the Senate, three cases: where the cell gives a size, it is not one exact number, on 21 June 1985, on 19 May 2026 and on 3 July 2026.

No case names a branch, the words of a blocker or a citation, and none gives the Senate a number of seats.

## After the encoding was read

All twenty-two cases hold, and they are in `Cases.lean` as they were written. Nothing in the cases or in the sections above changed after the encoding was read. The commit that holds the provisions, those sections and the cases, `831c897`, was made before the encoding was opened, and it is the first of this review's two commits.

The cell answers as the cases expected. It has two versions. Until 20 June 1985 the seats of the Congress are undetermined, with a gap that names the electoral rules of 1977, so the two cases on those days hold because the cell gives no seats. From 21 June 1985 the Congress has exactly 350 seats. On every day each chamber's term is four years, with no age and no limit of terms, and the upper chamber is described and not written as absent.

Three things in the cell's answer are pinned by no case of the reader's. They make no case fail, and each is a point the reader's notes had left open:

- The seats of the Senate. The cell writes them as undetermined on every day, with two gaps and a fact: the norms that fix which the provinces are, the Statutes of Autonomy, and the population of each Comunidad Autónoma, by the census of article 165.4 from 21 June 1985. Until 20 June 1985 it adds the gap for the electoral rules of 1977. The reader's notes left open whether the seats are `noRule`, a size or undetermined. The three cases on the point say only that they are not one exact number, and they hold because the cell gives no size.
- What else ends a mandate. The cell's tenure has the four years and nothing that ends with an actor, and its notes say that the end of the mandate by dissolution is left to the notes.
- The Senators that the Comunidades Autónomas designate. The cell gives the Senate's term as four years for every Senator, on article 69.6, and its notes say that the period of a designation is set by the Statutes of Autonomy, which the mirror does not hold. The gap for the Statutes is on the seats and not on the term. The reader's two cases on the Senate's term hold for four years and for an answer that gives no term.

One thing the reader saw in the text that the cell's notes do not take up. It changes no part of the answer:

- The cell's first search looks for a list of the provinces and finds none, and the cell's gap names the norms that fix which the provinces are. Article 162 of the Organic Law 5/1985 does give their number: of 350 Diputados, two go to each province, one each to Ceuta and Melilla, and «Los doscientos cuarenta y ocho Diputados restantes» are shared out by population, which leaves a hundred for the provinces, two each. The number of Senators still cannot be read from the text: no provision in the mirror says how many of the provinces are island provinces, which elect by island and not four each, or which the Comunidades Autónomas are.

## Mismatches

None.

## Provisions that only one side found

The cell cites fifteen quotes from eight snapshots: articles 66, 68, 69 and 141 of the Constitution and its eighth transitional provision, each in the wording of 29 December 1978, and articles 161, 162 and 165 of the Organic Law 5/1985 in the wording of 21 June 1985. The reader listed all eight. The reader alone listed nineteen more, and `review.toml` says of each why it bears on the rule or does not.

The cell's notes quote or name eight of the nineteen and come to the same view of each: the wordings of 2026 of article 69 of the Constitution and of articles 161 and 165 of the Organic Law 5/1985, that law's repealing and final provisions, and articles 1 and 18 of the Standing Orders of the Senate in their first wording, and article 115 of the Constitution inside a quote. They do not name eleven: articles 67, 78 and 116 of the Constitution, article 22 of the Standing Orders of the Congress in two wordings, article 166 and the first transitional provision of the Organic Law 5/1985, and, of the Standing Orders of the Senate, the later wordings of articles 1 and 18 and article 46. None of the eleven changes a part of the answer. No provision that the cell cites is missing from the reader's list.

The cell's notes also read what the reader did not list, in the mirror: the first transitional provision of the Organic Law 2/1980 on referendums, which names the electoral rules of 1977 as the ones applicable until the electoral law, and the final provision of the Constitution. Read for this review, each has the words the notes quote.

## Citations

Each of the cell's fifteen quotes was searched for, whole, in its snapshot at the pinned commit `9d06deb7375a`. All fifteen are there once as written.

- `c66`: article 66.1 of the Constitution. It supports two chambers.
- `c68seats`, `c68population` and `c68term`: paragraph 1, the last sentence of paragraph 2 and paragraph 4 of article 68. They support the range of 300 to 400 Diputados, that the Congress is the chamber shared out by population, and the four years.
- `c69territory`, `c69provinces`, `c69islands`, `c69cities`, `c69designated` and `c69term`: paragraphs 1, 2, 4, 5 and 6 of article 69 and part of paragraph 3. They support that the Senate is the other chamber, the parts that make up its number, and the four years. Each is once in the wording of 20 May 2026 too: the quote of paragraph 3 stops before the list of islands that the new wording changes.
- `c141`: the second sentence of article 141.1. It supports that the provinces are presupposed and their limits left to an organic law.
- `cdt8`: paragraph 3 of the eighth transitional provision, to the words «las normas vigentes con anterioridad». It supports that elections followed the earlier rules until the law developed articles 68 and 69.
- `l161`: the first sentence of article 161.1 of the Organic Law 5/1985; `l162`: article 162.1; `l165`: the last sentence of article 165.4. They support the provincial constituencies, the 350 Diputados and the census that counts the designated Senators. The quotes of articles 161 and 165 are once in the wordings of 3 July 2026 too.

Each version cites each provision in the wording in force on its first day.

The three searches that the cell's notes report were made at the pin of that time, `b09dbad`, over 29 norms. They were run again at that pin and at `9d06deb7375a`, over 33 norms. At the old pin each names what the notes say. At the new pin the first and the third name the same, and the second names one provision more, the single article of the law published as BOE-A-2015-8167, for the Tribunal Superior de Justicia de Andalucía; it lists no Comunidad Autónoma. No Statute of Autonomy and no list of provinces is among the 33 norms.

## The mutation check

`owl review --mutants` found seven places to change and made eight changes: the first day of each of the two versions, one day later; the 350 seats, one up; and the four years of each chamber in each version, one up, and those of the Congress in the first version one down as well. All eight were caught. The check runs the cell's cases and this review's against each change.

This review's twenty-two cases alone were then run against copies of the encoding in a folder outside the checkout, each with one change: the two first days one day later, the 350 seats one up and one down, and each of the four terms one year up and one year down, twelve in all. They notice ten. They do not notice the Senate's term in the first version, up or down: the reader's two cases on the Senate's term are on 21 June 1985 and at the end of 2026. A case that says that the Senators serve four years on 29 December 1978, where the cell gives the term, would have caught both.

The cell's own cases, run alone in the same way, notice all twelve.

## Not checked

- The quotes against the official editions of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The electoral rules of 1977, the Statutes of Autonomy and the norms that fix the provinces. The mirror holds none of them, and the reader read none anywhere else.
- How many members the chambers that approved the Constitution had, and the day they were dissolved.
- The days of the wordings of 2026, which are the mirror's.
- Article 155 and the seventh additional provision of the Organic Law 5/1985 beyond the lines named above, and the other provisions that the searches name and the notes above do not list as read.
