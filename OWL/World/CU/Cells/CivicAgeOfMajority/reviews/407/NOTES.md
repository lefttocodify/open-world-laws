# Cuba's age of majority: review 407

## Read before the cases

The topic's module, `OWL/Topics/Civic/AgeOfMajority/V1.lean`; the cell's `cell.toml` and `Local.lean`; `OWL/World/CU/SOURCES.md`; issue 407; and the mirror at the pin, `2477e0fabeca`. The head comment of `cell.toml` names the provisions the author rests on (the Civil Code's articles 29 and 31 and second special provision, the Families Code's twenty-third final and first and third transitional provisions, and article 100 of the Constitution), and `Local.lean` names the author's four classes. Both were read before the reader searched, so neither the reader's list of provisions nor its list of classes is independent of them. Nothing else of the cell was opened.

The blind provisions and cases were written before the review job assigned issue 407.

## Provisions found

The mirror holds the Civil Code, Law 59 of 1987, only as the final provisions of the Families Code, Law 156 (`goc-2022-919-o99`), rewrite it. All are the Gazette's first publication, held from 27 September 2022, with no later wording.

- First final provision, rewriting articles 29 to 32 of the Civil Code: 29.1, every natural person has capacity save the law's exceptions; 29.2, persons with disabilities have it on equal terms; 29.3, «La plena capacidad para ejercer los derechos y realizar actos jurídicos se adquiere con la mayoría de edad, a los 18 años cumplidos»; 29.4 to 29.7, what a minor may do, a will from twelve, and other ages for single acts; 30 and 31, supports, and 31.3, a court's judgment that designates them «determina y especifica [...] los actos que se limitan», and exceptionally gives an intense support the person's representation.
- Twenty-third final provision: repeals article 29.1 b) of the Civil Code and special provisions first and third, and rewords the second: «El estado civil de las personas se rige por la ley del Estado del que son ciudadanas.» The mirror holds none of the repealed words.
- Forty-fifth final provision: the Code is in force once ratified by referendum. It names no day. `SOURCES.md` says the mirror holds it from 27 September 2022, from a recital of the Code on childhood.
- First transitional provision: rights acquired under the Family Code of 1975 stay valid.
- Third transitional provision: the courts review within two years every declaration of incapacity and every guardianship of an adult made under the Family Code, so as to provide supports.
- Constitution, article 100: laws are not retroactive, save in criminal matters for the accused and where a law says so.

Near the topic, and changing no part of the answer:

- Families Code, articles 204 and 205 (marriage at eighteen), 462 (the conjugal status follows citizenship, or else domicile) and 473 (tutelage and supports follow the domicile).
- Law 189 of 2026, the Labour Code, article 27, and its fourth special provision: capacity to work at eighteen, a single act.
- Law 178 of 2025, article 3: childhood and adolescence end at eighteen.

## What the texts give

- The standard person comes of age at eighteen: article 29.3, from 27 September 2022.
- A person who is not a Cuban citizen: the reader takes the age of majority to be part of the civil status that the second special provision sends to the law of the person's own State, so the Cuban text does not give their age. That the words «estado civil» reach capacity is the reader's reading; no text read says so in so many words. The rule has no answer for a person with no citizenship.
- A person who had full capacity before eighteen under the repealed article 29.1 b): the repeal takes the rule away from 27 September 2022, and article 100 of the Constitution keeps a civil law from acting backwards. The mirror does not hold the repealed words, so the age at which that person came of age is not eighteen and cannot be stated.
- Left open, so that no case pins them: whether a person whose acts a judgment limits under article 31.3 has a different age of majority, or comes of age at eighteen with limited acts; and the same for a person declared incapable under the earlier law and not yet reviewed.

## Searches

Text mirror, `CU/` at `2477e0f`, `git grep`, without regard to case: «mayor de edad», «mayoría de edad», «capacidad jurídica», «plena capacidad», «capacidad plena», «capacidad para ejercer», «ejercicio de la capacidad», «emancipa», «dieciocho», «18 años», in the Families Code, the Constitution, the Code on childhood, the Labour Code of 2026, the migration, citizenship and electoral laws, the courts law and the complaints law; «Código Civil» and «Ley 59» in every other norm; «ley aplicable», «se rige por la ley», «ley del Estado», «ley del domicilio», «derecho extranjero»; «entra en vigor», «referendo» in the Families Code; «menor» and «capacidad» in its final and transitional provisions.

The mirror does not hold the Civil Code itself, nor the Family Code of 1975, so the law before 27 September 2022 was not read.

## Cases

Twelve cases from the text alone: the standard person on five days, that nothing is open for them, the day before, the foreigner on two days and the person with early capacity on three.

## Mismatches

None: all twelve cases hold against the encoding.

## Citations

The cell has eleven citations. Each quote was found in its snapshot at `2477e0f`, spaces and line breaks apart, and each supports what rests on it:

- `cc29full`, article 29.3: eighteen in the general branch.
- `cc29`, `cc29equal`, `cc31` and `cc31representation`: the exceptions of article 29.1, the equal capacity of article 29.2 and the judgment of article 31.3, on which `limited-by-judgment` rests.
- `special2`: `not-a-citizen`.
- `repeal`, `transitional1` and `constitution100`: `full-capacity-before-eighteen`.
- `transitional3` and `registry`: `declared-incapable-before`. The registry quote is the purpose clause of the twenty-eighth final provision.

## Classes

- From 27 September 2022, second special provision of the Civil Code: a person who is not a Cuban citizen: the law of their own State.
- From 27 September 2022, the repeal of article 29.1 b) and article 100 of the Constitution: a person who had full capacity before eighteen before that day: came of age before eighteen, at an age the mirror does not give.
- From 27 September 2022, article 31.3: a person whose acts a judgment limits: open.
- From 27 September 2022, third transitional provision: a person declared incapable under the earlier law and not yet reviewed: open.
- The topic's module names the foreigner, the person under a regional or special law and «any other class the law treats differently». The reader found no regional or special civil law.

## Not checked

The quotes against the printed Gazette; the Civil Code's other articles and the law before 27 September 2022, which the mirror does not hold.

## After reading the encoding

The classes above, with the branch of the cell that answers each, in its one version:

- a person who is not a Cuban citizen: `not-a-citizen`, on `standing`, undetermined;
- full capacity before eighteen under the repealed article 29.1 b): `full-capacity-before-eighteen`, undetermined;
- a person whose acts a judgment limits: `limited-by-judgment`, undetermined;
- a person declared incapable under the earlier law: `declared-incapable-before`, undetermined;
- everyone else: `eighteen`.

No class the reader found lacks a branch. The reader's two open points, the judgment's limits and the earlier declarations, are the cell's two `human` blockers. The reader had read the foreigner's case as settled: the cell leaves whether «estado civil» takes in the age of majority to a person, and the two cases that pin the foreigner as undetermined hold either way. The reader did not read the Civil Code's articles 11 and 12, which the cell's notes say were read outside the mirror and which the cell does not cite.

Provisions: the reader alone listed the forty-fifth final provision of the Families Code, on its coming into force, which the cell's notes quote and the encoding does not cite. The cell alone cites the twenty-eighth final provision, which takes civil incapacity out of two articles of the law on the civil register; the reader did not list it. It bears on whether an earlier declaration still holds, on which the reader left the answer open, and changes no case.

The mutation run, by `owl review --mutants` alone: six places to change, seven changes, all caught by the cell's cases and this review's together.

The reader, Claude Sonnet 5.6, and the writer, Claude Opus 5.6, are models of one family, so their agreement is weaker evidence than that of two families.
