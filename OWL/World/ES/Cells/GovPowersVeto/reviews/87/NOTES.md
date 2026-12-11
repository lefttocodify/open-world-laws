# Spain's veto: review 87

A dual-model reading, assigned by issue #87 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Powers/Veto/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 56 and 91 of the Constitution, and the comment in `Local.lean` says that article 91 binds the King for every law that the Cortes Generales pass. So the reader knew the two articles, and that the cell reads article 91 as a duty, before the search.
- Core's `OWL/Core/Period.lean`, for the unit `unqualifiedDay`, a day as the text counts it, which the assignment says to use where the text counts days without saying which.
- The text mirror at the pinned commit `1c07a1104f0f`. Its folder `ES` holds the Constitution (`boe-a-1978-31229`) and the organic law on religious freedom (`boe-a-1980-15955`), and nothing else.

Seen before the cases: the same author's cells read for reviews 64, 65, 74, 77, 79 and 80 earlier in the same session. The branch was started without listing `main`'s log and without printing any commit of `main`, so the subject line of the commit that added this cell was not seen. The cell's pull request, its description and its commit message were not opened.

The search of the mirror, in `ES` at `1c07a1104f0f`, every snapshot of both norms: `sancion`, `promulg`, `veto`, `vetar`, `devol`, `devuel`, `reconsider`, `nueva deliberación`, `objeci`, `negar`, `rehus`, `ratific`, `refrend`, `leyes aprobadas`, `inmediata publicación`, `quince días`, and for how days are counted `días naturales`, `naturales`, `hábil`, `cómputo`, `computar`, `se contarán` and `plazo de`. `devol`, `devuel`, `reconsider`, `nueva deliberación`, `negar`, `rehus`, `hábil`, `cómputo`, `computar` and `se contarán` named nothing. These were read in full: articles 56, 62, 64, 66, 86 to 92, 151, 152 and 167 of the Constitution and its final provision. The organic law on religious freedom names none of the terms on the sanction of laws and was read in full for review 79.

## Provisions found

All are of the Constitution, in the wording in force from 29 December 1978, in Castilian. The mirror holds no other wording of any of them.

- Article 91, whole: «El Rey sancionará en el plazo de quince días las leyes aprobadas por las Cortes Generales, y las promulgará y ordenará su inmediata publicación.» The verbs are in the future of command and leave the King no choice, and the article speaks of the laws that the Cortes Generales pass, without exception. No sentence in the mirror lets the King refuse a law, return it or ask for a new deliberation.
- Article 62 a): it belongs to the King to «Sancionar y promulgar las leyes». It names the function and sets no condition on it.
- Article 90.2: «El Senado en el plazo de dos meses, a partir del día de la recepción del texto, puede, mediante mensaje motivado, oponer su veto o introducir enmiendas al mismo.» This is the one veto the Constitution names. It is the Senate's, against a bill the Congress has passed, and the bill «no podrá ser sometido al Rey para sanción» until the Congress has dealt with it. It is a step in passing the law, before the law reaches the King, and not a veto of the head of state.
- Article 90.3: the Senate's two months become «veinte días naturales» for urgent bills. It is listed for the unit: where the Constitution means calendar days it says so here, and it does not say so in article 91.
- Article 56.3 and article 64: the King's acts are countersigned, lack validity without it, and those who countersign answer for them. They do not give the King, or the one who countersigns, a power to block a law.
- The final provision: the Constitution comes into force on the day of its publication. The mirror dates every first wording 29 December 1978, which is the cell's first day in `cell.toml`.

Read and not listed: articles 66 and 87 to 89, on who makes and proposes the laws; article 86, on decree-laws, which the Government makes and the Congress confirms; article 92, on the consultative referendum, which the King calls on the proposal of the President of the Government; articles 151.2 and 152.2, where the King sanctions and promulgates a statute of autonomy, with no period of its own; and article 167, on a reform of the Constitution. None lets the King block an ordinary law.

## Points the text leaves open

- The unit of the fifteen days. Article 91 says «quince días» and no more. No provision in the mirror says how the Constitution's periods of days are counted: `hábil`, `cómputo`, `computar` and `se contarán` name nothing, and `días naturales` names article 90.3 alone. So the reader's case gives fifteen days as the text counts them, `unqualifiedDay`, and does not make them calendar days.
- What the fifteen days are for. They are written for the sanction; the promulgation and the order to publish follow in the same sentence without a period of their own, save that the publication is «inmediata». The topic's `time` is how long the head of state has to promulgate or veto, and its own test of a monarch who must sanction within fifteen days answers fifteen days. The reader took fifteen days.
- From when the fifteen days run, and what follows if they pass without a sanction. The text says neither, and the topic does not ask.
- The mirror holds two norms for Spain. The standing orders of the chambers and any law on how laws are published are not in it.

## Cases

Ten cases were written from the text alone, before the encoding was read:

- the King has no veto, on a day in 2026: an empty list of kinds;
- the same on the first day;
- the King has neither a veto of the whole law nor of a part: the veto of article 90.2 is the Senate's;
- there is nothing to override, on the first day and in 2026: "not applicable";
- the time is fifteen days as the text counts them, on the first day and in 2026;
- the fifteen days are not written as calendar days, nor as working days of a week of five or of six;
- the answer leaves nothing open, on the first day and in 2026;
- 28 December 1978 is before the cell, and 29 December 1978 is not;
- 13 August 1980, the days of the Constitution's four later wordings, and a day in 2026, give the answer of the first day;
- the cell's own facts change nothing.
