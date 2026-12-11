# Spain's selection of the head of state: reading notes

## What the text says

- Constitución Española (`boe-a-1978-31229`), article 56.1, in the wording of 29 December 1978: the King is the head of state, the symbol of its unity and permanence.
- Article 57.1, in the wording of 29 December 1978: the Crown of Spain is hereditary in the successors of Juan Carlos I, and the succession to the throne follows the regular order of primogeniture and representation, which the article sets out by line, degree, sex and age.
- Article 57.3: once every line called by law is extinct, the Cortes Generales provide for the succession to the Crown in the way that best suits the interests of Spain.
- Article 57.4: a person with a right to the succession who marries against the express prohibition of the King and of the Cortes Generales is excluded from it, with their descendants.
- Article 57.5: abdications, renunciations and any doubt of fact or of law in the order of succession are resolved by an organic law.
- Article 61.1: the King, on being proclaimed before the Cortes Generales, swears an oath.
- Article 66: the Cortes Generales are formed by the Congreso de los Diputados and the Senado, and hold the legislative power of the State.
- The derogatory provision repeals, among other laws, the Ley de Sucesión en la Jefatura del Estado of 26 July 1947.
- The final provision says that the Constitution came into force on the day its official text was published in the Boletín Oficial del Estado.

## Choices

- `method` is `hereditary`, citing article 57.1. As the topic says for an office that passes by birth, `nominate` and `vetting` are `notApplicable`, citing the text that settles the succession: article 57.1, its first sentence and the order of succession.
- Article 57.3 is an exception, on the local fact `extinct`: whether every line called by law is extinct. It leaves the succession to the Cortes Generales "en la forma que más convenga a los intereses de España", without saying whether they choose a holder, set a new order or do something else. So the whole answer is `delegated` to the legislature, citing article 57.3 and article 66.2, which makes the Cortes Generales the legislature; the cell does not guess at `indirect`.
- The standard question is in no exception: `fromStandard` gives `extinct := false`, the case article 57.1 speaks to.
- Version 1 of the topic leaves out the order of succession to a crown. So the cell does not encode article 57.1's order, the exclusions of article 57.4 or the organic law of article 57.5. Article 57.4's prohibition shapes who is in line; it is not an approval of a candidate, so it is not `vetting`. Nor is the proclamation of article 61.1, which gives the Cortes Generales no approval of the successor.
- A Regent of article 59 acts in the King's name and is not the head of state, so the cell does not turn on a regency.
- The cell covers the Constitution from 29 December 1978, the day its final provision gives, as the mirror dates the wording of articles 56, 57 and 66. The mirror holds no later wording of any of them.
- The cell cites the text in Castilian (`es`), the language the mirror holds it in and the one `jurisdiction.toml` marks as authentic.

## Searches

- text mirror, ES at f0969ee, `boe-a-1978-31229`, every provision: Corona, sucesión, sucesor, heredero, hereditari, proclama. They found articles 56, 57, 59 and 61, the derogatory provision, and article 116, whose hit is the proclamation of a state of exception. None but article 57 says how the King is chosen.

## Left to a person

- The quotes come from the consolidated text that the mirror holds, which the Boletín Oficial del Estado publishes for information. They were not compared with the official edition of 29 December 1978.
- The organic law that article 57.5 calls for, on abdications and doubts in the order of succession, is not in the mirror. The cell does not read it, since the topic leaves the order of succession out.
- The mirror holds only the Constitution for Spain, so no other law was read.
