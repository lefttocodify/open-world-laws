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
