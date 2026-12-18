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

## After the encoding was read

All nineteen cases hold, and they are in `Cases.lean` as they were written. The cell answers as the reader's cases expected: no election of the head of state; eighteen for the Congress and for the Senate from 29 December 1978; the day of the vote from 21 June 1985; and, before that day, a day of reckoning left open.

One correction to the notes above. The reader did not read the Constitution's second additional provision before the cases, though search 1 named it: «La declaración de mayoría de edad contenida en el artículo 12 de esta Constitución no perjudica las situaciones amparadas por los derechos forales en el ámbito del Derecho privado.» The cell's notes quote it. It keeps what the civil law of some territories protects in private law, and the vote is not private law, so it gives no class of voter another age. That answers a doubt the reader had before the cases and had not written down: whether the civil law of a territory that has its own could make a person of age before eighteen for the vote.

## Mismatches

None.

## A point for a person: the gap before 21 June 1985

No case failed on it, and the reader's one case on the point was written to hold either way. It is here because the cell's words no longer match the mirror.

- The cell answers `reckoned` as undetermined from 29 December 1978 to 20 June 1985, with the gap `decree1977`: «the Real Decreto-ley 20/1977 of 18 March on electoral rules, the rules in force before the Constitution, which the Organic Law on the General Electoral Regime repealed and the text mirror does not hold: by which day a voter had to reach the age». Its notes say: "The mirror does not hold the Real Decreto-ley 20/1977", and its searches were made at the mirror's commit `9d06deb`.
- At the pinned commit `73bd99dad123` the mirror holds the decree, `boe-a-1977-7445`, as first published, from 24 March 1977, with a marker for each provision from 21 June 1985. So the gap's words, that the mirror does not hold it, are no longer true of the pin the cell is now checked at.
- What the decree says on the point. Article 2, paragraph Uno: «Serán electores todos los españoles mayores de edad incluidos en el Censo y que se hallen en pleno uso de sus derechos civiles y políticos.» Article 53, paragraph Uno: «El derecho a votar se acreditará por la inscripción en los ejemplares certificados de las listas del Censo y por la demostración de la identidad del elector.» Its fourth transitional provision: «La revisión del Censo proseguirá de acuerdo con las normas que ahora la rigen, y cuantas referencias se hacen al Censo Electoral en este Real Decreto-ley han de entenderse en el sentido de que se operará sobre el Censo en los términos reales en que se encuentre en el momento en que, según las presentes normas, haya de realizarse cada actuación.» No provision of the decree names a day by which the age must be reached (search 2 above, and a search of every provision of the decree for `censo`, made before the cases and not listed there).
- Two readings are open to whoever takes it up, and the reader does not choose between them. The topic reads a text that sets the age and names no day as the day of the vote, which would make `reckoned` determined, `onTheDay`, on article 2 of the decree, a wording as first published. Or the rules on the revision of the census, to which the decree's fourth transitional provision sends and which the mirror does not hold, may fix a day for the register, which would keep a gap, in other words: for those rules, and not for the decree.
- Either way an amendment of the cell is needed for the gap's words, and it would also let the first version cite the decree for the age, beside the Constitution. The reader writes no amendment, and has sent the point to the maintainer who assigned the reading.

## Provisions that only one side found

The cell cites twelve wordings of eleven provisions; the reader listed fourteen. Ten are on both lists. `review.toml` says of each of the other six why it bears on the cell or does not:

- only the reader: article 68 of the Constitution, its final provision, article 2 of the Real Decreto-ley 20/1977 and the repealing provision of the Organic Law 5/1985. The cell's notes quote all of them but the decree's article, which the mirror did not hold when the cell was written.
- only the cell: the Constitution's repealing provision, and article 1 of the electoral law in its wording of 4 April 1987.

## Citations

Each of the cell's twelve quotes was searched for, whole and with runs of white space taken as one space, in its snapshot at the pinned commit `73bd99dad123`. Each is there once, and each snapshot's status is `in-force`.

- `a1`, `a56`, `a57`: article 1.3 and the opening words of articles 56.1 and 57.1 of the Constitution. They support that the head of state is a hereditary monarch, so that no election chooses one: `headOfState` is not applicable in every version.
- `a12`: article 12, whole. It supports the figure, eighteen, in every version.
- `a69`: article 69.2. It supports that the Senators of each province are elected by the voters, so that the upper chamber has an election to answer for.
- `t8`: the eighth transitional provision, paragraph 3, whole. It supports that the Constitution's own rule on the age for the vote applies over the earlier rules, in the first version.
- `repeal`: the repealing provision, paragraph 3. The cell uses it to carry the age to every general election before 21 June 1985, and not only to one after a dissolution under article 115. The cell's notes put this under "Left to a person", and the reader reads the same age there by another road: the decree of 1977 gives the vote to Spaniards of age, and article 12 says when a Spaniard is of age.
- `l1`, `l1y1987`: article 1.1 a) of the electoral law, in the wordings of 21 June 1985 and 4 April 1987, the same words. They support that the law applies to the elections of Deputies and Senators.
- `l2`: article 2.1, wording of 21 June 1985. It supports the vote for Spaniards of age. The wording of 30 January 2011 keeps the paragraph, as the cell's notes say.
- `l85`, `l85y1991`: article 85.2 in its wordings of 21 June 1985 and 15 March 1991. Each names the day of the vote, and supports `onTheDay` in its version. The wordings of 24 March 1995 and 31 May 1997 keep the paragraph.

The days of the versions. The Constitution's final provision gives the day of publication, and the mirror dates it 29 December 1978. The electoral law's final provision gives the day after its publication, a day that has to be counted, so the cell takes the mirror's day, 21 June 1985, as `docs/cells.md` says. The mirror does not hold the Organic Law 8/1991, which reworded article 85 (`BOE-A-1991-6824` in the snapshot's `gazette`), so its own provisions on its first day could not be read; the manifest's norm entry gives it in force from 15 March 1991, the day the mirror dates the wording. The answer does not change on that day. The cell's notes do not say that this law's own provisions were not read.

## Classes

For each provision the reader's searches found and each the cell cites, the classes of person or case it gives a different answer to the topic's question:

- Article 85.2 of the electoral law, wording of 21 June 1985 to 14 March 1991, «Los inscritos como menores en el censo electoral»: they vote if they have reached eighteen on the day of the vote. The same age as any voter's; it is the text on which the cell's general branch, `general-election`, rests the day of reckoning. No different answer.
- Article 2.1 of the electoral law and article 2 of the decree of 1977, «los españoles mayores de edad»: no class is named beside them. The married, the emancipated and members of the armed forces, which the topic names, get no vote at a younger age in the texts read: the text gives these classes no different answer.
- Article 68.5 of the Constitution, Spaniards outside Spain: the same age.
- Article 69.5 of the Constitution, the Senators that the Autonomous Communities designate: the voters do not elect them, so there is no age to vote for them. The cell's notes say that `upperChamber` answers for the Senators the voters elect.
- The Constitution's second additional provision, the situations that the «derechos forales» protect «en el ámbito del Derecho privado»: it is about private law, and gives no voter another age.

No provision read gives a class of voter a different answer, so no class is "not encoded". The cell's `Local` has no fact, and its notes have no "Classes" section, having been merged before the rule that asks for one.

## The mutation check

`owl review --mutants`, the default run, found nine places to change and made eight changes. All eight were caught: the cell's first day one day later; the first days of the versions of 1985 and 1991 one day later; and five of the six ages, each one year up.

The reader's cases were also run alone, without the cell's own, against a copy of the encoding with each change, the ninth place included:

- each of the six ages, one year up: caught, by the case for that chamber on a day of that version;
- the cell's first day one day later: caught, by the three cases on 29 December 1978;
- the version of 1985 one day later: caught, by the two cases on 21 June 1985 that pin the day of reckoning and that nothing is open;
- the version of 1991 one day later: not noticed by the reader's cases. The answer is the same on both sides of 15 March 1991, and only the words it rests on change, so only a case that pins the citations can notice it, as the cell's own `reckoned_on_the_day_from_1991` and `reckoned_on_the_day_until_1991` do.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated text, and each says `authentic: false`; the decree of 1977 is held as first published.
- The rules on the revision of the census in force from 1978 to 1985, to which the fourth transitional provision of the decree of 1977 sends, and the Organic Law 8/1991: the mirror holds neither.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Fable 5.2, from the same account: two models of one family, and where they agree, the agreement of two models of one family is weaker evidence than that of two families.
