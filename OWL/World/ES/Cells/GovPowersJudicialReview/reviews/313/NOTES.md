# Spain's review of laws: review 313

A dual-model reading, assigned by issue #313 and done by Claude Opus 5.6 in Claude Code, from the maintainer's account. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Powers/JudicialReview/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names the articles the cell cites, and `Local.lean` names three kinds of statute and the days on which the prior appeal reaches each. So the reader knew those articles and those days before the search.
- `docs/cells.md`, `docs/core.md` and the skills, for the rules, and Core's modules.
- The text mirror at the pinned commit `73bd99dad123`.

That the cell has an earlier review, 107, was seen from its folder's name, and it was not opened. `main`'s log was not listed for this cell. The reader had read Spain's apex court cell for review 192, which is on the Tribunal Supremo and the Court's members, and learned nothing there of this cell's answer.

The searches of the mirror, in `ES` at `73bd99dad123`:

1. Every norm: `inconstitucional` and `Tribunal Constitucional`. Outside the Constitution and the Court's organic law, the hits that bear on the question are article 29 of the Organic Law 3/1981 on the Defensor del Pueblo, article 5 of the Judiciary Act and article 2 of the Law 50/1997 on the Government.
2. Every norm: `recurso previo`, `cuestión de inconstitucionalidad`, `autonomía local`.
3. Read in every wording the mirror holds: articles 1, 2, 4, 10, 27 to 29, 31 to 33, 35 to 40, 42, 45, 46, 55, 59 to 62, 66, 67, 73 and 75 bis to 80 of the Court's organic law, and its additional and transitional provisions; articles 53, 87, 95, 123, 152 and 161 to 165 of the Constitution, with its repealing provision; articles 5 to 7 of the Judiciary Act.

## Provisions found

- The Constitution, from 29 December 1978. Article 161.1 a): the Constitutional Court hears the appeal against laws. Article 162.1 a): the President of the Government, the Defensor del Pueblo, fifty Deputies, fifty Senators, the executives of the Comunidades Autónomas and, where it applies, their assemblies. Article 163: a court that doubts a law it must apply puts the question to the Court. Article 164: a ruling that a law is unconstitutional has «plenos efectos frente a todos», and the rest of the law stays in force. Article 162.2 leaves the movers «en los demás casos» to the organic law.
- The Court's organic law, from 25 October 1979. Articles 31, 32 and 35: the appeal from the law's publication, by the same movers, and the question by a court. The regions may appeal against laws of the State that may affect their own sphere. Article 39.1: the ruling declares the law void.
- Article 79 in its first wording, to 7 June 1985: an appeal against the final text of a draft statute of autonomy or organic law, by whoever may appeal against such a law in force. It is repealed from 8 June 1985.
- Article 79 from 24 September 2015: an appeal against the final text of a draft statute of autonomy, or of a proposed reform of one, by whoever may appeal against a statute of autonomy.
- Articles 75 bis and 75 ter, from 12 May 1999: the conflict in defence of local autonomy against laws of the State or of a region, by the one municipality or province the law is for, or by a number of either. The ruling binds everyone; by 75 quinquies.6 a law is declared unconstitutional by a second ruling, if the Court puts the question to itself.
- The third and fourth additional provisions, from 12 May 1999: islands count as provinces; in the Basque Country the Juntas Generales and the Diputaciones Forales may bring the same conflict. The fifth, from 12 March 2010: these bodies may bring a conflict in defence of foral autonomy against laws of the State.
- The fifth transitional provision, from 25 October 1979: in Navarre the standing of the regions goes to the Diputación and the Parlamento Foral.
- Article 55.2: a chamber of the Court that finds, in a person's appeal for amparo, that the law applied breaks a fundamental right raises the question to the plenary.
- Article 5 of the Judiciary Act, from 3 July 1985: a court refers a law that it cannot read in accordance with the Constitution.

## Classes found in the text

- An ordinary statute: the standard question.
- A draft organic law, from 25 October 1979 to 7 June 1985: a prior appeal.
- A draft statute of autonomy, on those days and from 24 September 2015: a prior appeal.
- A law older than the Constitution: the Constitution's repealing provision, paragraph 3, repeals whatever is contrary to it. The text does not say who finds the repeal. `Local` has no value for such a law.
- A law whose only addressee is one municipality or province, or that applies to several: the movers of article 75 ter. A condition on the mover's standing, which the topic leaves to the notes.
- A law that applies to the Basque Country: its foral bodies. The same.
- Treaties, regulations, the chambers' Standing Orders, decree-laws, regional laws and the foral tax rules: not statutes of the Cortes Generales.

## Points the text leaves open

- Whether the plenary's own question, by articles 55.2 and 75 quinquies.6, makes the Court a mover, and whether a person's amparo makes the person one. No case pins either.
- Whether the regions may bring the prior appeal: article 32.2 gives them standing against laws that may affect their own sphere, and article 79 refers to who may appeal against such laws. No case pins it.
- What the absence of a prior appeal is, no rule or an empty list, and before 25 October 1979 whether it is left to the organic law. The cases pin only that no mover is listed.
- How the local bodies are named as movers. One case pins only that the answer changes on 12 May 1999.
- Whether an ordinary court may set aside a law older than the Constitution.
- Whether Navarre's two bodies are among the regions or apart.

## Cases

Twenty-six cases were written from the text alone, before the encoding was read: the day before the cell; the first day; the Court's organic law on its first day; the prior appeal for each kind of statute, on each side of each day it changes; the conflict of 12 May 1999; the movers in 2026; and three things that the text does not say: that the Government as a body may appeal, that forty-nine Deputies may, and that the kind of statute matters once it is in force.

Before the commit that holds them, the cases were type-checked against an empty stand-in cell, with the cell's `Local` module built and nothing else of the cell.

## After the encoding was read

All twenty-six cases hold, and they are in `Cases.lean` as they were written.

Where the reader had left a point open, the cell answers so:

- The Court is not a mover for the question its plenary puts to itself, and the person who brings an amparo is not one either: by article 55.2 the Court raises the question, not the person.
- The regions may bring the prior appeal, with the condition of article 32.2 in the notes.
- Without a prior appeal, `before` is no rule, on the searches. Before 25 October 1979 it is delegated to the legislature, on articles 161.1 d) and 165 of the Constitution.
- The local bodies are the municipality or province that a law alone addresses, the Juntas Generales and the Diputaciones Forales. Those that need a share of their number and of the population are a gap, since a mover of Core cannot hold such a share.
- Navarre's two bodies are not named apart. The notes list the provision.

The reader finds each of these supported by the text. The earlier review, 107, was read after the cases. The two points it raised, on the fifth additional provision's third paragraph and on the sole addressee of article 75 ter.1 a), are now in the encoding.

## Mismatches

None.

## Provisions that only one side found

None of the author's: every snapshot the cell cites is in the reader's list. Twenty of the reader's; `review.toml` says why each does not change the answer.

## Citations

Each of the cell's twenty-nine quotes was searched for in its snapshot at the pinned commit, with runs of white space taken as one space. Each is there, and no snapshot is a marker. Each quote supports what rests on it:

- Articles 161 and 164 of the Constitution and 39.1 of the Court's organic law: the one court, and that its ruling strikes the law down for everyone.
- Articles 162.1 a) and 163 of the Constitution and 29.1, 32 and 35.1 of the organic law: the six movers against a law in force.
- Articles 161.1 d), 162.2 and 165 of the Constitution: what is left to the organic law before 25 October 1979.
- Articles 2.1 e), 31 and 79 of the organic law, in each wording: the prior appeal, whom it is open to, and that it reaches no other statute.
- Articles 75 bis.1 and 75 ter.1 a), and the fourth and fifth additional provisions: the local and the foral bodies.

## Classes

- An ordinary statute: the general branch of each version.
- A draft organic law, and a draft statute of autonomy, from 25 October 1979 to 7 June 1985: `organic-law`.
- A draft statute of autonomy or of its reform, from 24 September 2015: `statute-of-autonomy`.
- An organic law from 8 June 1985, and a statute of autonomy from then to 23 September 2015: the general branch, with no prior appeal.
- A law with one local addressee, or that applies to the Basque Country: movers of the general branch, with their conditions in the notes.
- A law older than the Constitution: no branch, and the notes do not speak of it. See the next section.

## Points for a maintainer to judge

- Laws older than the Constitution. Its repealing provision, paragraph 3, says that «quedan derogadas cuantas disposiciones se opongan a lo establecido en esta Constitución». If a court may find that repeal by itself, such a law has a second reviewing body, the ordinary courts. No text in the mirror says who finds it. The texts that do speak of such laws give them the same answer as any other: article 163 has no exception for them, and the second transitional provision of the Court's organic law opens the appeal against «Leyes» earlier than the Court. So the reader sees no different answer in the text and no fault in the encoding. Whether case law gives one is outside the mirror. The notes could name the class and say why it has no branch.

## Points the cell's notes could say

- Article 75 quinquies.5: the first ruling in a conflict in defence of local autonomy says whether that autonomy was harmed, and does not void the law. The notes quote it, and do not say why `courts` has no second entry with `declare` from 12 May 1999. The text gives the reason: by 75 quinquies.6 the declaration that the law is unconstitutional is a ruling of its own, with the ordinary effects.
- The fifth transitional provision gives the regions' standing to Navarre's Diputación and Parlamento Foral. The notes list it and do not say that the cell counts them within `regions`.

## The mutation check

`owl review --mutants`, the default run, found eighteen places to change and made eight changes. All eight were caught.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated texts, and each says `authentic: false`.
- The laws that repealed article 79 in 1985 and wrote it again in 2015, which the mirror does not hold, for transitional rules of their own.
- The day the Court was first constituted, which the mirror does not give.
- The case law on laws older than the Constitution.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Opus 5.6: two models of one family, and where they agree, the agreement of two models of one family is weaker evidence than that of two families.
