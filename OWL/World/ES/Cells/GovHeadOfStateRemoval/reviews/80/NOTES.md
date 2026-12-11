# Spain's removal of the head of state: review 80

A dual-model reading, assigned by issue #80 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/HeadOfState/Removal/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` says that the Constitution sets no way to remove the King and names articles 56 and 59, and the comment in `Local.lean` says that no text sets a way to remove the King. So the reader knew the cell's answer in outline, and the two articles, before the search.
- The first lines of the cases of Zedland's worked cell for the same topic, `OWL/World/ZZ/Cells/GovHeadOfStateRemoval/Cases.lean`, for the shape of a case.
- The text mirror at the pinned commit `1c07a1104f0f`. Its folder `ES` holds the Constitution (`boe-a-1978-31229`) and the organic law on religious freedom (`boe-a-1980-15955`), and nothing else.

Seen before the cases, by accident: the subject line of the commit that added this cell, "record no way to remove the King". The reader did not list `main`'s log, but printed the last two commits of the branch of review 79 after squashing it, and the second of them was `main`'s head, which was this cell's commit. The line says what the comment in `cell.toml` says, and no more. Also seen: the same author's cells read for reviews 64, 65, 74, 77 and 79 earlier in the same session, among them the two other cells on the head of state. The cell's pull request, its description and the body of its commit message were not opened.

The search of the mirror, in `ES` at `1c07a1104f0f`, every snapshot of both norms: `destit`, `destron`, `remoci`, `remov`, `separa`, `cese`, `cesa`, `depon`, `depos`, `revoc`, `vacante`, `pérdida`, `perder`, `exclu`, `inhabilit`, `incapaci`, `imposibilidad`, `inviolab`, `responsab`, `acusaci`, `traición`, `abdic`, `renunci`, `Regen`, `tutor`, `Corona`, `dinastía`, `Jefe del Estado`, `Jefatura`, `refrend` and the word `Rey`. `destit`, `destron`, `remoci`, `cese`, `depon`, `depos`, `revoc` and `vacante` named nothing. These were read in full: articles 1, 56 to 65, 74, 102 and 168 of the Constitution and its final provision. The organic law on religious freedom names the King nowhere and was read in full for review 79.

## Provisions found

All are of the Constitution, in the wording in force from 29 December 1978, in Castilian. The mirror holds no other wording of any of them.

- Article 56.1: «El Rey es el Jefe del Estado». The office exists, so the question applies.
- Article 56.3: «La persona del Rey es inviolable y no está sujeta a responsabilidad. Sus actos estarán siempre refrendados en la forma establecida en el artículo 64». The King answers for nothing. The words do not speak of ending his time in office.
- Article 64.2: «De los actos del Rey serán responsables las personas que los refrenden.» Responsibility for the King's acts lies with those who countersign them.
- Article 57.5: «Las abdicaciones y renuncias y cualquier duda de hecho o de derecho que ocurra en el orden de sucesión a la Corona se resolverán por una ley orgánica.» The topic says that an abdication is not a removal. The mirror does not hold such an organic law.
- Article 57.4: persons with a right to succeed who marry against the express prohibition of the King and of the Cortes Generales «quedarán excluidas en la sucesión a la Corona». It is about those who may succeed, not about the King who reigns.
- Article 59.2: «Si el Rey se inhabilitare para el ejercicio de su autoridad y la imposibilidad fuere reconocida por las Cortes Generales, entrará a ejercer inmediatamente la Regencia el Príncipe heredero de la Corona, si fuere mayor de edad.» And article 59.5: «La Regencia se ejercerá por mandato constitucional y siempre en nombre del Rey.» The Cortes Generales recognise that the King cannot exercise his authority, and what follows is a Regency in his name: the King stays King. The topic leaves out of version 1 a regency, "where another person exercises the office while the holder keeps it".
- Article 102: the criminal responsibility of «el Presidente y los demás miembros del Gobierno», with a charge of treason brought on the initiative of a quarter of the Congress and approved by its absolute majority. It does not name the King.
- The final provision: the Constitution comes into force on the day of its publication. The mirror dates every first wording 29 December 1978, which is the cell's first day in `cell.toml`.

Read and not listed: article 1.3, which makes the State a parliamentary monarchy; articles 58, 60, 61, 62, 63 and 65, on the consort, the King's tutor, the oath, the King's functions and his household; article 74.1, which has the chambers sit together for what Title II gives the Cortes Generales; and article 168, on a reform of the Constitution that touches Title II, which changes the text and removes no one under it.

## Points the text leaves open

- Whether article 56.3 rules removal out. The topic asks for an empty list where the text rules removal out "in so many words", and "no rule" where the text says nothing. Article 56.3 says that the King is inviolable and answers for nothing, and has no word on removing him. The topic's own test of a parliamentary monarchy whose monarch is inviolable and whose text sets no way gives "no rule". The reader took "no rule".
- Whether the recognition of article 59.2 is a removal. The topic counts as a removal "another body's declaration that the holder can no longer serve", and leaves a regency out. Under article 59 the King does not cease to be King, so the reader took it as a regency and not as a way. The text does not say by what vote the Cortes Generales recognise the impossibility, nor what ends the Regency.
- The organic law of article 57.5 is not in the mirror. Whether it says anything beyond abdications, renunciations and doubts in the order of succession could not be read.
- A "no rule" answer says that no written rule was found in the two norms the mirror holds. It rests on the searches above and on nothing else.

## Cases

Nine cases were written from the text alone, before the encoding was read. Two of them are written to hold wherever the cell writes its "no rule", for the ways or for the whole answer, since that is a matter of the encoding's shape and not of the law:

- no text sets a way to remove the King, on a day in 2026: "no rule";
- the same on the first day;
- the answer is not an empty list of ways, on the first day and in 2026;
- the answer determines no way, on the first day and in 2026: neither the recognised incapacity of article 59.2 nor the charge of article 102 is one;
- the answer is not delegated to the legislature, in 2026: the organic law of article 57.5 is on abdications;
- the answer leaves nothing open, on the first day and in 2026;
- 28 December 1978 is before the cell, and 29 December 1978 is not;
- 13 August 1980, the days of the Constitution's four later wordings, and a day in 2026, give the answer of the first day;
- the cell's own facts change nothing.

## After the encoding was read

All nine cases hold, and they are in `Cases.lean` as they were written. Nothing in the cases changed after the encoding was read.

## Mismatches

None.

The cell answers "no rule" for the whole answer, on its searches, and keeps articles 56.3, 59.2 and 59.5 as evidence. The reader's cases expected "no rule", not an empty list, not a determined way and not a delegation, and each holds.

Two points where the cell and the reader read the text alike, which a person may want to look at since both readings are of one model family:

- Article 59.2 is taken as a regency and not as a way to remove the King, since article 59.5 has the Regency exercised «siempre en nombre del Rey». The topic counts as a removal a body's declaration that the holder can no longer serve, and leaves a regency out. Nothing in the text says that the King ceases to be King, and nothing says what ends the Regency.
- Article 56.3 is taken as evidence of silence and not as words that rule removal out. The topic's own test of a parliamentary monarchy whose monarch is inviolable gives "no rule".

## Provisions that only one side found

The cell cites articles 56 and 59 as evidence, and the reader listed both. The reader also listed articles 57, 64 and 102 and the final provision, which the cell does not cite. `review.toml` says of each why it does not bear on the answer. The cell's notes read articles 57 and 64 and the final provision and come to the same view, and its search for `acusaci` found article 102.

## Citations

Each of the cell's three quotes was searched for, whole, in its snapshot at the pinned commit `1c07a1104f0f`, and each is there once:

- `a56`, the first sentence of article 56.3. As evidence it shows what the text says nearest to the point: the King is inviolable and answers for nothing. It sets no way and rules none out in words.
- `a59`, the first sentence of article 59.2. It shows that a King who cannot exercise his authority is met with a Regency.
- `a59name`, article 59.5, whole. It shows that the Regency is in the King's name, so the King keeps the office.

The cell's answer is "no rule" and rests on searches, so its branch has no basis and the three quotes are evidence only.

The two searches that `Encoding.lean` declares and the cell's notes report were run again at `1c07a1104f0f`, in both norms, term by term, and each named what the notes say: seven terms name nothing, `inhabilit` and `imposibilidad` name article 59 alone, `Rey` as a whole word names the articles the notes list, and `cesa` names article 101 and the ninth transitional provision as words of their own and otherwise only parts of words such as «necesario» and «procesal».

## The mutation check

`owl review --mutants` found one place to change, and the change was caught: the first day, one day later. Among this review's cases, `eve_of_the_constitution_is_before_the_removal_cell` and `no_way_on_the_day_of_publication` no longer hold under it.

The cell has no amount, no exception and one version, so nothing else was changed. The mutation check does not change a "no rule" into another answer; this review's cases pin that the answer is "no rule" and none of an empty list, a determined way or a delegation.

## Not checked

- The quotes against the official edition of the Boletín Oficial del Estado. The mirror's snapshots are cut from the consolidated text, and each says `authentic: false`.
- Whether a written rule outside the two norms in the mirror sets a way to remove the King. A "no rule" answer says that the searches of the mirror found none. The organic law that article 57.5 provides for is not in the mirror, and nothing outside the mirror was read.
- Whether an unwritten rule bears on the point. The text gives no sign of one, and none was looked for outside the text.
- Whether the reading is independent of the author's beyond what this file says. The cell was written with Claude Opus 5.5 and read with Claude Fable 5.2, from the same account: two models of one family, which is the weaker case of a dual-model reading. The reader knew the cell's answer in outline before the search, from the comment in `cell.toml` and from the commit's subject line, as said above.
