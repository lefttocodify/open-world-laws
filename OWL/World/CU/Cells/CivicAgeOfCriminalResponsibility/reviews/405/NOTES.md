# Cuba's age of criminal responsibility: review 405

## Read before the cases

The topic's module, `OWL/Topics/Civic/AgeOfCriminalResponsibility/V1.lean`; the cell's `cell.toml` and `Local.lean`; `OWL/World/CU/SOURCES.md`; issue 405; and the mirror at the pin, `2477e0fabeca`. The head comment of `Local.lean` already says how the author splits article 18.2: the first of its three cases as the topic's two ages, the other two as facts. The reader read it before reading the article, so its reading of that split is not independent of the author's wording. Nothing else of the cell was opened.

The blind provisions and cases were written before the review job assigned issue 405.

## Provisions found

All are cited as the mirror holds them: the Gazette's first publication, `authentic: false`, with no later wording held.

- Penal Code, Law 151 (`goc-2022-861-o93`), from 29 November 2022:
  - article 18.1: responsibility is asked of a natural person who has turned sixteen at the time of the act;
  - article 18.2: of a person of sixteen and under eighteen only if a) the acts affect «bienes jurídicos con especial connotación», b) the person uses means or ways that show contempt for human life or shows notorious disrespect for the rights of others, or c) the person repeats offences;
  - article 18.3 and 18.4: how sentences may be reduced, which sets no age of responsibility;
  - first final provision: repeals the Penal Code of 1987, Law 62, which the mirror does not hold;
  - second final provision: in force ninety days after publication. The clause gives a counted day. `SOURCES.md` says the mirror takes 29 November 2022 from a recital of an instruction of the Supreme Court, not from a count.
- Code on childhood, adolescence and youth, Law 178 (`goc-2026-128-o11`), from 28 January 2026:
  - article 95.3: those under sixteen may not be charged, tried or declared criminally responsible;
  - article 93.2: an act of one under sixteen that breaks the criminal law is met with reintegration programmes and protective and educational measures, which the topic's version leaves out;
  - eleventh final provision: in force on 28 January 2026, a calendar day.

Near the topic, and changing no part of the answer:

- Law 151, article 22: who does not understand the act because of a mental disorder is exempt. It turns on the person's state at the time of the act, not on age.
- Law 151, article 4.6: offences of foreign diplomats excluded from the courts by treaty go by the diplomatic path. It is no age rule.
- Law 151, articles 34.6, 51.4, 73 and 88: what sentences those under eighteen may get.
- Law 151, article 329.4: who employed a child under seventeen with authorisation is not responsible; the age is the victim's.
- Law 178, article 3: childhood ends at eighteen, and a doubt whether a person is under eighteen is resolved as under. It presumes an age, not an absence of responsibility.
- Law 178, articles 94, 95.1, 95.2, 95.4, 96 and 170 to 172: the rights and sanctions of those of sixteen to eighteen who are accused, and the adolescent justice subsystem.

## What the texts give

- The minimum is sixteen: article 18.1, and from 28 January 2026 article 95.3 of Law 178 too.
- The age for every offence is eighteen for the standard question: between sixteen and eighteen the Code asks responsibility only in the three cases of article 18.2, so an offence outside the first, committed by a person in neither of the others, is not answered for.
- Which offences affect «bienes jurídicos con especial connotación» is not said: no text read defines the words, the Code's annex included. The point decides which offences a person of sixteen answers for, not either of the two ages.
- For a person in case b) or c) the age for every offence is sixteen, since neither case turns on the offence.
- Presumption: no text read sets one, so it is "no rule", as the topic says of silence.

## Searches

Text mirror, `CU/` at `2477e0f`, `git grep`, without regard to case: «responsabilidad penal», «penalmente», «inimputab», «imputab», «edad penal», «responsable penal», «capacidad penal»; ages written in words or figures followed by «años», in Law 151, Law 178 and the Constitution; «menor de edad», «adolescente» near «penal», «delito», «infracción» and «sanción», «justicia penal»; «mayor de edad», «especial connotación», «reiterativ»; and «presum» in Law 151, Law 178 and the Constitution, whose hits are the presumption of innocence (Constitution article 95 c), Law 178 article 94.2 f), the presumption of minority of Law 178 article 3.4, and three clauses of Law 151 (articles 50, 203 and 293) on other matters.

The mirror holds no code of criminal procedure (Law 143), no law on military offences (Law 22) and not Decree-Law 64 of 1982 on the care of children with behaviour disorders, whose article 11 Law 178 repeals. No text read says that any of them sets an age of responsibility.

## Cases

Nineteen cases from the text alone: the three parts of the standard answer, the first day and the day before it, the day Law 178 comes into force and the day before, and the two facts of `Local.lean`, alone and together, on the first day, in 2024 and in 2026.

## Mismatches

None: all nineteen cases hold against the encoding.

## Citations

The cell has three citations. Each quote was found in its snapshot at `2477e0f`, spaces and line breaks apart, and each supports what rests on it:

- `p18`, article 18.1 of Law 151: the minimum of sixteen.
- `p18cases`, article 18.2: eighteen for every offence in the general branch, read with 18.1, and sixteen in `sixteen-for-every-offence`.
- `n95`, article 95.3 of Law 178: the minimum from 28 January 2026. The quote ends at the semicolon; what follows it sends those under sixteen to reintegration programmes, which the topic leaves out.

## Classes

- From 29 November 2022, article 18.2 b) of Law 151: a person of sixteen or seventeen who uses means or ways that show contempt for human life, or notorious disrespect for the rights of others: every offence from sixteen.
- From 29 November 2022, article 18.2 c): a person of sixteen or seventeen who repeats offences: every offence from sixteen.
- From 29 November 2022, article 18.2 a): an offence that affects goods of special weight: answered from sixteen. It is a class of offence, not of person, and the standard answer's two ages state it.
- The topic's module names no class.

## Not checked

The quotes against the printed Gazette; the Penal Code of 1987 and the law before 29 November 2022, which is outside the cell.

## After reading the encoding

The classes above, with the branch that answers each in both versions:

- article 18.2 b), on `contempt`: `sixteen-for-every-offence`;
- article 18.2 c), on `reiterative`: `sixteen-for-every-offence`;
- article 18.2 a), a class of offence: `eighteen-for-every-offence`, whose `minimum` of sixteen and `general` of eighteen state it.

No class the reader found lacks a branch, and the reader found no class the cell lacks. The cell's notes list more provisions read near the topic than the reader did; none of them changes an age. The reader did not reread articles 147, 199.6, 282.2, 288, 299.2, 342, 363.3, 369.5 and 433 of Law 151, which the cell's notes give as grounds of exemption that turn on the case and not on age.

Provisions only the reader listed: the first and second final provisions of Law 151, and article 93 and the eleventh final provision of Law 178. The cell's notes quote or name each, and the encoding cites none. None changes the answer.

The mutation run, by `owl review --mutants` alone: twelve places to change, eight changes, all eight caught by the cell's cases and this review's together. The other four places were not changed.

The reader, Claude Sonnet 5.6, and the writer, Claude Opus 5.6, are models of one family, so their agreement is weaker evidence than that of two families.
