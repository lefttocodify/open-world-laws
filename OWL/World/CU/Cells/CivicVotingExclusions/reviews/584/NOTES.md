# Cuba's exclusion from voting: review 584

## Read before the cases

- The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md` and `texts-pin.toml`, and the texts of the mirror at pin `1ce210c26b544b0ff2639213c1130153c4553120`.
- `Local.lean` says which Penal Code a sentence falls under, that each code keeps its own offences unless a later one is more favourable, and that until 28 November 2022 an offence under the Ley 62 answers as the current code. The cases use its names.
- This reader did not read an earlier revision of the cell, and opened no review folder of it.
- A git status shown to the reader on 24 December 2026 listed the commit title "fix(CU:civic.voting-exclusions): read the migration decree".
- A note in the memory that the workers of this account share records the coordinator's rulings on an earlier review 584: where two texts in force ask different things for one act and meeting one does not break the other, both apply, with a court's power to suspend a penalty as the example; and a court's power to lift an exclusion that comes with the sentence does not stop the condition `all`. The reader saw it before writing the cases, so the cases on prisoners are not blind to that ruling.
- The cases were checked before this commit against a stand-in cell that answers nothing, not against the cell.

## Provisions found

- Constitution of 2019 (`goc-2019-406-ex5`), article 204: every citizen with legal capacity takes part in elections. Article 205: the vote at sixteen, except those whose legal capacity a court has restricted by reason of disability, those a court has disqualified, and those who do not meet the residence the law asks. Article 206: the electoral register.
- Ley 72 (`go-1992-ex9-ley-72`), until 12 July 2019: article 6, two years of permanent residence and capacity; article 7, the mentally incapacitated declared by a court, those sentenced to prison even on parole, those serving a sanction subsidiary to prison, and those deprived of political rights.
- Ley 127 (`goc-2019-735-o60`), from 13 July 2019: article 7, two years of effective residence; article 8, those restricted by a court, those disqualified by a court and those without the residence; article 9, how residence is determined; first final provision, the repeal of the Ley 72.
- Penal Code of 1987 (`go-1987-es3-ley-62`): article 3, which law applies in time; article 37, the loss of the vote with every prison sentence, which a court may extend by up to five years.
- Penal Code of 1979 (`go-1979-o3-ley-21`): article 37, the same rule; first final provision, the repeal of the Código de Defensa Social, which the mirror does not hold.
- Penal Code of 2022 (`goc-2022-861-o93`), from 29 November 2022: article 3, which law applies in time; article 42, the loss of the vote always with prison or internment, at the court's choice with sanctions served at liberty, and its suspension; first final provision, the repeal of the Ley 62.
- Ley de Ejecución Penal (`goc-2022-862-o94`), articles 64, 65, 160 and 161: the loss runs with the main sanction, the register enforces it, and the court may suspend it.

No provision was found that leaves out members of the armed forces or police, naturalised citizens, ministers of religion or those who cannot read. The vote of foreigners is left out, as the topic says.

## Cases

17 cases, written from the text alone and committed before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. All 17 hold. They cover the headline; prisoners under the Ley 72, the Ley 127 and the Penal Code of 2022, and under the codes of 1987 and 1979; the class of the Código de Defensa Social; the convicted a court deprives of the vote; those whose capacity a court restricts; those without the residence; and the groups with no provision. Where a second reading of a condition is open, a case only says that the group is listed. No case covers the citizens who emigrated or the penalties in place of imprisonment, which the reading did not find.

`--mutants` made 8 changes to the encoding, at 10 places it could change, and the cases caught all 8.

## Mismatches

None.

## Citations

The cell's 43 citations quote words that are in their snapshots, and each supports the part of the rule that rests on it.

## Classes

The topic's answer lists the groups left out, on the three versions from 10 April 2019, 13 July 2019 and 29 November 2022.

- Sentenced to imprisonment, in prison: all, in every version; `citizens-over-sixteen`, group `prisoners`.
- Sentenced to it and out of prison: all, unless a court suspends the loss from 29 November 2022; a group of its own.
- Under a penalty in place of imprisonment: open to a person until 28 November 2022; a group of its own.
- Those a court deprives of the vote beyond the sentence, or with a sanction served at liberty: `byCourt`, group `convicted`.
- Capacity restricted by a court: all; group `underGuardianship`.
- Without two years of residence: all; a group of its own.
- Citizens abroad: open to a person; group `abroad`.
- Emigrated, until 12 July 2019: all; a group of its own.
- Sentenced for an offence still under the code of 1987 or of 1979: branches `code-of-1987` and `code-of-1979`. Under the Código de Defensa Social: a gap, `code-of-1936`.
- Members of the forces and police, naturalised citizens, ministers of religion and those who cannot read: no provision leaves them out.

The reader found no class without a branch.

## Points for a person

The cell's notes list under "Left to a person" three points that the encoding answers with `all`: a conditionally suspended sentence under the codes of 1987 and 1979, a partial restriction of capacity, and article 160 of the Ley 152/2022 for a person still in prison. The reader holds none of them a fault. Article 37.2 of each code reaches every case in which imprisonment is imposed, and article 57 suspends the prison sentence only; article 205 a) of the Constitution names a restriction of the exercise of capacity without asking how far it goes; and the point on article 160 is the one the coordinator's earlier ruling settles.

## Not checked

The reader did not read the Ley 1312, the Decreto 26/1978, the register rules of the Decreto-Ley 248/2007 or article 28 of the Civil Code before the cases, and did not check the Ley 21's quotes against the print of 1979. The mirror does not hold the Código de Defensa Social.
