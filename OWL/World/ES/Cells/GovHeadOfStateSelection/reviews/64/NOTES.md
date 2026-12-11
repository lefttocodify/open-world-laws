# Spain's selection of the head of state: review 64

A dual-model reading, assigned by issue #64 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell. This file was written in two steps. The sections down to "Cases" were written and committed with `review.toml`'s provisions and the twelve cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/HeadOfState/Selection/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 56, 57 and 66 of the Constitution, so the reader knew those three numbers before the search.
- Spain's `SOURCES.md` and `jurisdiction.toml`.
- Zedland's worked cell for the same topic, `OWL/World/ZZ/Cells/GovHeadOfStateSelection/`, and the worked review `OWL/World/ZZ/Cells/LaborMinimumWage/reviews/1/`, for the shape of a case.
- The text mirror at the pinned commit `f0969ee5be89`. Its folder `ES` holds one instrument, the Constitution (`boe-a-1978-31229`), in 188 snapshots: every provision in its wording of 29 December 1978, and a later wording of articles 13, 135, 49 and 69.

Seen before the cases without being opened: the subject line of the commit that added the cell, «encode the hereditary Crown», which the session printed with the state of the branch when it started. It says no more than the first words of article 57.1. The cell's pull request, its description and the body of its commit message were not opened.

The search of the mirror, in `ES` at `f0969ee5be89`, every snapshot: `Rey`, `Corona`, `Jefe del Estado`, `Jefatura`, `Monarqu`, `Regen`, `Príncipe`, `suces`, `heredi`, `Título II`, `trono`, `proclama`, `abdica`, `dinast`, `candidat`. It named 29 snapshots. These were read in full: articles 1, 56 to 66, 72, 74, 79, 81 and 166 to 169, the repealing provision, the final provision and the sixth transitional provision. The other snapshots it named speak of the King's acts in other offices' affairs, such as article 99 on the President of the Government, and not of how the King comes to the Crown.

## Provisions found

All are of the Constitution, in the wording in force from 29 December 1978, in Castilian. The mirror holds no other wording of any of them.

- Article 1.3: «La forma política del Estado español es la Monarquía parlamentaria.»
- Article 56.1: «El Rey es el Jefe del Estado». The office the topic asks about is the King's.
- Article 57.1: «La Corona de España es hereditaria en los sucesores de S. M. Don Juan Carlos I de Borbón», and then the order of succession, which version 1 of the topic leaves out. The method is `hereditary`, and the topic makes nomination and vetting not applicable for an office that passes by birth.
- Article 57.3: «Extinguidas todas las líneas llamadas en Derecho, las Cortes Generales proveerán a la sucesión en la Corona en la forma que más convenga a los intereses de España.» This is the fact of the cell's `Local.lean`. The text names the body and names no form: it does not say that the Cortes Generales elect a King, who may put a name forward, or that any body approves one.
- Article 57.4: a person with a right to the succession who marries against the express prohibition of the King and of the Cortes Generales is excluded, with their descendants. It takes a person out of the order of succession, and it is not an approval of a candidate before a vote.
- Article 57.5: abdications, renunciations and any doubt of fact or of law in the order of succession «se resolverán por una ley orgánica». The mirror holds no organic law.
- Article 59: the Regency, for a King who is a minor or whom the Cortes Generales recognise as unable to exercise his authority. Paragraph 5: «La Regencia se ejercerá por mandato constitucional y siempre en nombre del Rey.» The King stays the head of state, so the Regency is not a way of choosing one.
- Article 61.1: «El Rey, al ser proclamado ante las Cortes Generales, prestará juramento». The King is proclaimed before the Cortes Generales; the article gives them no vote on him.
- Article 66.1: the Cortes Generales «están formadas por el Congreso de los Diputados y el Senado». They are the legislature as a whole.
- Article 74.1: «Las Cámaras se reunirán en sesión conjunta para ejercer las competencias no legislativas que el Título II atribuye expresamente a las Cortes Generales.» Title II is the Crown's, so this is how the Cortes Generales would act under article 57.3, unless they act by a law.
- The repealing provision, paragraph 1, repeals «la Ley de Sucesión en la Jefatura del Estado, de 26 de julio de 1947». The earlier law on the succession does not stand beside article 57.
- The final provision: «Esta Constitución entrará en vigor el mismo día de la publicación de su texto oficial en el boletín oficial del Estado.» The mirror dates every first wording 29 December 1978, which is the cell's first day in `cell.toml`.

Read and not listed, since they do not bear on how the King comes to the Crown: articles 58, 60, 62 to 65, 72, 79, 81 and 166 to 169. Article 168 sets the procedure to amend Title II, which is another topic's question.

## Cases

Twelve cases were written from the text alone, before the encoding was read:

- the standard question on the first day and in December 2026: the method is `hereditary`;
- nomination and vetting are not applicable for the standard question;
- the standard answer leaves nothing open;
- the day before the first day is outside what the cell covers, and the first day is not;
- the standard question is the question with a line left;
- the days of the Constitution's four later wordings in the mirror leave the answer as it was;
- once every line is extinct: the method is not `hereditary`, and the answer is not the standard one;
- once every line is extinct: the method is left to the Cortes Generales, `delegated` to the legislature. This is the reader's reading of «en la forma que más convenga a los intereses de España». The text does not say that the Cortes Generales elect, so the reader did not write `indirect .legislature`;
- once every line is extinct: no mover and no vetting body is determined. The case does not say which of the other outcomes each is, since the reader found two readings the text allows: left to the Cortes Generales with the form, or no rule;
- once every line is extinct: the answer is the same on the first day as in December 2026.

No case was written on the Regency, on article 57.4 or on article 57.5: the cell's `Local.lean` has no fact for them.

## After the encoding was read

Ten of the twelve cases hold, and they are in `Cases.lean`. Two failed, were withdrawn and are recorded in `review.toml`. With the two cases, the citation of article 57.3 that only they used left `Cases.lean`. Nothing else in the cases changed after the encoding was read.

The commit that held the twelve cases as they were first written, `2d9f28b`, could not build, since two of its cases do not hold. It was squashed into this review's one commit, and no branch keeps it. The two cases are in `review.toml`, each with its statement word for word.

## Mismatches

- `cortes_generales_provide_once_lines_are_extinct`, withdrawn. The case expected a determined answer whose `method` is `delegated` to the legislature. The cell answers `.delegated (.body .legislature)` for the whole answer, so the case, which looked inside a determined answer, found none.
- `no_text_names_a_mover_or_a_vetting_body`, withdrawn. The case expected a determined answer in which `nominate` is not determined and `vetting` names no body. The cell's whole answer is delegated, so there was no determined answer to look inside.

Both readings take article 57.3 the same way: the Cortes Generales say how the next holder is chosen, and the text does not say that they elect one. They differ in where the delegation is written. The text speaks of «la forma», which is the method, who puts a name forward and who approves it alike, and sets none of them apart, so the cell's answer rests on the text and the cases' shape did not. No amendment is asked for.

## Provisions that only one side found

The cell cites articles 56, 57 and 66, and the reader listed all three. The reader also listed article 1, article 59, article 61, article 74, the repealing provision and the final provision, which the cell does not cite. `review.toml` says of each why it does or does not bear on the rule. The cell's notes read articles 59 and 61 and both provisions and come to the same view of them; they do not name article 1 or article 74.

The cell cites paragraph 2 of article 66, «Las Cortes Generales ejercen la potestad legislativa del Estado», to say that the Cortes Generales are the legislature. The reader relied on paragraph 1 of the same article, on the two chambers. Both are in the one snapshot.

## Citations

Each of the cell's five quotes was searched for, whole, in its snapshot at the pinned commit, and each is there once:

- `a56`, article 56.1: «El Rey es el Jefe del Estado, símbolo de su unidad y permanencia». It supports that the office is the King's.
- `a57`, article 57.1, first sentence. It supports `method := hereditary`.
- `a57order`, article 57.1, second sentence: «La sucesión en el trono seguirá el orden regular de primogenitura y representación». With `a57`, it supports that nomination and vetting are not applicable: the order settles who succeeds.
- `a57extinct`, article 57.3, whole. It supports the exception and its delegation.
- `a66`, article 66.2. It supports reading the Cortes Generales as Core's `legislature`.

The search that the cell's notes report was run again with the same six words, and named the same six snapshots: articles 56, 57, 59, 61 and 116 and the repealing provision.

## The mutation check

`owl review --mutants` found two places to change, and both changes were caught:

- the condition of `lines-extinct`, negated. Article 57.3 speaks only once every line is extinct, and article 57.1 otherwise. Among this review's cases, `crown_by_birth_on_the_day_of_publication`, `crown_by_birth_in_december_2026` and `extinct_lines_end_the_succession_by_birth` no longer hold under it.
- the first day, one day later. The final provision brings the Constitution into force on the day of its publication, which the mirror dates 29 December 1978. Among this review's cases, `crown_by_birth_on_the_day_of_publication` and `eve_of_publication_is_not_covered` no longer hold under it.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated text, and each says `authentic: false`.
- Whether an organic law under article 57.5, or any act of the Cortes Generales under article 57.3, exists. The mirror holds the Constitution alone for Spain, and nothing outside the mirror was read.
- That the mirror's date for the first wording, 29 December 1978, is the day of publication. The final provision gives no date, and the date is the mirror's.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Fable 5.2, from the same account: two models of one family, which is the weaker case of a dual-model reading.
