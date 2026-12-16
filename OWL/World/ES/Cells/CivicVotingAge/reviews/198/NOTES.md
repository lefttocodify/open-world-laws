# Spain's voting age: review 198

A dual-model reading, assigned by issue #198 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Civic/VotingAge/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 1, 12, 56, 57 and 69 of the Constitution, its eighth transitional provision and its repealing provision, and articles 1, 2 and 85 of the Organic Law 5/1985. The comment in `Local.lean` says that no text in the mirror gives a younger voter the vote in a general election. So the reader knew which articles the cell names, and that it has no exception, before the search.
- `docs/cells.md`, `skills/cross-read-cell`, `skills/find-sources` and `skills/write-cases`, for the rules. `docs/cells.md` says, as of its commit `87b0c11`, that Spain's constitutional cells cover from 29 December 1978 with gaps for the laws the Constitution left in force, such as the Real Decreto-ley 20/1977, and that most of Spain's cells that wait for that decree name it in the same words. It does not name this cell there. The reader took from it that this cell may have such a gap before 21 June 1985.
- The text mirror at the pinned commit `73bd99dad123`. Its folder `ES` holds 51 norms, among them the Constitution (`boe-a-1978-31229`), the Real Decreto-ley 20/1977 on electoral rules (`boe-a-1977-7445`), the Organic Law 5/1985 on the General Electoral Regime (`boe-a-1985-11672`), the Organic Law 2/1980 on referendums (`boe-a-1980-1564`) and the Civil Code (`boe-a-1889-4763`).

Seen before the cases: nothing of this cell's encoding, cases, notes or pull requests. This is the first reading of the session. The assignment, issue #198, was opened on 11 December 2026 and names only the cell and the kind. The session printed the subjects of `main`'s last three commits, which are about the documents and the ledger and name no cell. The reader's own notes from earlier sessions, on how to keep a reading blind, say nothing of this cell.

The searches of the mirror, in `ES` at `73bd99dad123`:

1. Every norm: `sufragio`, `electores`, `derecho de voto`, `derecho a votar`, `mayor de edad`, `mayores de edad`, `mayoría de edad`. Outside the Civil Code, the Penal Code and the Judiciary Act, the hits are in the Constitution, the decree of 1977, the electoral law, the referendum law, the laws on parties, the Organic Law 5/2000 and others that do not speak of who votes in a general election. Read in full: articles 1, 12, 13, 23, 56, 57, 66, 68 and 69 of the Constitution, its eighth transitional provision, its repealing provision and its final provision; articles 1, 2, 3, 53 and the fourth transitional and fourth final provisions of the decree of 1977; articles 1 to 5, 31, 32, 34, 35 and 85 of the electoral law in every wording the mirror holds, and its repealing and final provisions.
2. The electoral law, the decree of 1977 and the referendum law: `dieciocho`, `18 años`, `diecisiete`, `veintiún años`, `menor`, `menores de edad`, `edad`. Beyond the articles above, the hits are ages of others than voters (administrators, representatives of a candidacy, a board of the oldest and youngest members) and numbers of articles. Classes found: those entered on the census «como menores», article 85.2 as first worded, below.
3. The Constitution, the decree of 1977 and the electoral law: `emancipa`, `militar` and `fuerzas armadas`, for a vote at a younger age for the married or for members of the armed forces, which the topic names. `emancipa` names nothing. `militar` and `fuerzas armadas` name nothing in the decree, and in the electoral law articles 6 and 7 on who cannot stand, article 52 on campaigning, article 74, which has the Government secure the vote of «los ciudadanos que se encuentren cumpliendo el servicio militar», and article 144 on offences. None states an age. Classes found: none.
4. Every norm: `mayor edad empieza`, `mayoría de edad empieza`. The Civil Code's article 320 as worded from 17 November 1978, its article 315 from 8 June 1981 and its article 240 from 3 September 2021, each «La mayor edad empieza a los dieciocho años cumplidos»; before 17 November 1978 article 320 said twenty-one.
5. The norm entries of the manifest, `manifest/ES/norms/`, by title: `electoral`, `elecciones`, `sufragio`, `censo electoral`, `mayoría de edad`, `33/1978`. They record regulations and instructions on the census and the electoral process that the mirror does not hold, such as the Real Decreto 157/1996 on the monthly update of the census; no title suggests a rule on the age. No entry names the norm that reworded article 320 of the Civil Code in 1978.

## Provisions found

- The Constitution, article 12, wording of 29 December 1978, whole: «Los españoles son mayores de edad a los dieciocho años.» It is the Constitution's only statement of an age that bears on the vote.
- The Constitution, article 68, same wording. Paragraph 1: the Deputies are «elegidos por sufragio universal, libre, igual, directo y secreto, en los términos que establezca la ley». Paragraph 5: «Son electores y elegibles todos los españoles que estén en pleno uso de sus derechos políticos.» It states no age.
- The Constitution, article 69, same wording. Paragraph 2: «En cada provincia se elegirán cuatro Senadores por sufragio universal, libre, igual, directo y secreto por los votantes de cada una de ellas, en los términos que señale una ley orgánica.» Paragraph 5 has the Autonomous Communities designate further Senators, who are not elected by the voters. The wording of 20 May 2026 changes paragraph 3, on the islands, and keeps paragraph 2 word for word.
- The Constitution, eighth transitional provision, paragraph 3: after a dissolution under article 115, while articles 68 and 69 have not been developed by law, «serán de aplicación en las elecciones las normas vigentes con anterioridad», save, among other things, «lo dispuesto en la misma respecto a la edad para el voto». So the Constitution takes itself to settle the age for the vote, and applies it over the earlier rules. What it provides on the age is article 12.
- The Constitution, articles 1.3, 56.1 and 57.1: «La forma política del Estado español es la Monarquía parlamentaria»; «El Rey es el Jefe del Estado»; «La Corona de España es hereditaria en los sucesores de S. M. Don Juan Carlos I de Borbón». The head of state is not elected.
- The Constitution, final provision: it comes into force on the day its official text is published. The mirror dates every first wording 29 December 1978, the cell's first day in `cell.toml`.
- The Real Decreto-ley 20/1977, article 2, paragraph Uno, the wording as first published, dated 24 March 1977; the publisher's record lists no later change naming the provision: «Serán electores todos los españoles mayores de edad incluidos en el Censo y que se hallen en pleno uso de sus derechos civiles y políticos.» The mirror holds a marker for the article from 21 June 1985, the day the electoral law repealed the decree. These are the «normas vigentes con anterioridad» of the eighth transitional provision: the vote is for Spaniards of age, and from 29 December 1978 article 12 of the Constitution says when a Spaniard is of age.
- The Organic Law 5/1985, article 1.1 a), wording of 21 June 1985: the law applies «A las elecciones de Diputados y Senadores a Cortes Generales». The wording of 4 April 1987 adds the European Parliament and keeps letter a).
- The Organic Law 5/1985, article 2.1, wording of 21 June 1985: «El derecho de sufragio corresponde a los españoles mayores de edad que no estén comprendidos en ninguno de los supuestos previstos en el artículo siguiente.» The wording of 30 January 2011 adds a paragraph 3 on municipal elections and keeps paragraph 1.
- The Organic Law 5/1985, article 85.2, wording of 21 June 1985: «Los inscritos como menores en el censo electoral pueden ejercer su derecho de sufragio si en la fecha de la votación han cumplido ya dieciocho años.» It names the day: the day of the vote.
- The Organic Law 5/1985, article 85.2, wording of 15 March 1991: the certified lists of the census «contendrán exclusivamente los ciudadanos mayores de edad en la fecha de la votación». The day is still the day of the vote. The wordings of 24 March 1995 and 31 May 1997 keep the paragraph.
- The Organic Law 5/1985, repealing provision: «Quedan derogados el Real Decreto-ley 20/1977, de 18 de marzo, sobre normas electorales», with other laws. Its final provision brings the law into force the day after its publication, a day that has to be counted; the mirror dates the law 21 June 1985.

Read and not listed:

- The Constitution's articles 13 and 23, on foreigners and on the right to take part in public affairs, which state no age; its repealing provision, which repeals whatever opposes the Constitution and names no electoral rule.
- The Civil Code's articles 320 (from 17 November 1978), 315 (from 8 June 1981) and 240 (from 3 September 2021), which put majority at eighteen as article 12 of the Constitution does. The answer rests on article 12, which is the higher text and covers every day of the cell.
- Articles 31, 32, 34 and 35 of the electoral law, on the census. Article 35 has those who will reach eighteen in the following year entered «con la calificación de menor», so that the census holds them before they are of age; article 34 has each election use the census in force on the day it is called. Neither says that one who reaches eighteen after a day before the vote cannot vote: article 85.2 says the opposite in both wordings.
- Article 3 of the electoral law, on who lacks the vote, which is the topic `civic.voting-exclusions`.
- The Organic Law 2/1980 on referendums, which the topic leaves out.

## Classes found in the text

- Those entered on the census as minors, article 85.2 of the electoral law as worded from 21 June 1985 to 14 March 1991: they vote if they have reached eighteen on the day of the vote. This is the same age as everyone's, and it is the text that names the day of reckoning. No different answer.
- Married people and members of the armed forces, the classes the topic names: the texts read give neither a vote at a younger age. Article 2.1 of the electoral law and article 2 of the decree of 1977 give the vote to Spaniards of age and name no other class; the Civil Code's emancipation by marriage, article 315 before 8 June 1981 and articles 314 and 316 after, lets a minor act «como si fuera mayor» with limits, article 323, and does not make the minor of age.
- Spaniards abroad, article 68.5 of the Constitution and article 31.2 of the electoral law: the same age.
- The Senators that the Autonomous Communities designate, article 69.5: no vote of the voters, so no age.

No class of voter gets a different age in the texts read.

## Points the text leaves open

- The day of reckoning before 21 June 1985. The decree of 1977 gives the vote to those of age «incluidos en el Censo», and its fourth transitional provision has the census revised «de acuerdo con las normas que ahora la rigen», which the mirror does not hold. No text read names the day by which the age must be reached. The topic reads an age with no day named as the day of the vote. The reader's cases do not pin more than that: the one case on this point holds for the day of the vote and for an answer that leaves the day open.
- Whether the decree of 1977 applied to every election before the electoral law, or only where the eighth transitional provision sends to it. Its article 1 says its object is the first elections; the electoral law repealed it by name in 1985. Either way the age is eighteen from 29 December 1978, by article 12.

## Cases

Nineteen cases were written from the text alone, before the encoding was read:

- in 2026, the age for the Congress and for the Senate is eighteen, the age is reckoned on the day of the vote, there is no vote for the head of state, and nothing is left open;
- on 29 December 1978, the age for each chamber is eighteen and there is no vote for the head of state;
- 28 December 1978 is before the cell;
- in 1980, the age for each chamber is eighteen, and the day of reckoning is the day of the vote or is left open;
- on 20 June 1985 the age for the Congress is eighteen; on 21 June 1985 the age for each chamber is eighteen, the age is reckoned on the day of the vote, and nothing is left open;
- on 14 and 15 March 1991, each side of the second wording of article 85.2, the age is reckoned on the day of the vote.

Before the commit that holds them, the cases were type-checked against a stand-in cell written from this reading alone, with the cell's `Local` module built and nothing else of the cell.
