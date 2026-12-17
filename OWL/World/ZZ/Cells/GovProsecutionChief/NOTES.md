# Zedland's chief prosecutor: reading notes

Zedland and its law are invented.

## What the text says

- Constitution, article 60: the Prosecutor General heads the public prosecution service, and the President appoints the Prosecutor General on the Government's proposal, after consulting the Judicial Council.
- Constitution, article 61: the Prosecutor General's term of office is that of a judge of the Supreme Court, and the Prosecutor General also leaves office when the Government that proposed them leaves office.
- Constitution, article 62: the President may dismiss the Prosecutor General for serious misconduct, on the Government's proposal.
- Constitution, article 63: the Minister of Justice may give the Prosecutor General general instructions on prosecution policy, in writing; no one may instruct the Prosecutor General in a particular case.

## Classes

- No provision read gives a class a different answer: Constitution, articles 52 and 60 to 63.
- The topic's module names no class.

## Choices

- The Government is the `cabinet`, the only mover of a nomination. The President appoints after consulting the Judicial Council, so the steps are a consultation and then the President's decision; the Council's opinion does not bind.
- Article 61 points at the term of a judge of the Supreme Court, so the cell takes Zedland's apex-court answer as a fact. Both routes to the Supreme Court serve the same term, so the apex-court answer's `tenure` gives it, taken with `Outcome.bind`, and the cell adds that it ends with the Government, `endsWith := some .cabinet`. The term cites article 61 first.
- Without the apex-court cell, the term is undetermined with the fact blocker `cell:ZZ:gov.judiciary.apex-court`. An apex-court answer that itself lacks the judge-selection cell passes that cell's fact blocker through, so the term shows what is missing two cells away.
- Dismissal for serious misconduct, on the Government's proposal, is a removal for cause in two steps.
- The Minister of Justice is a `minister`. General instructions on policy are `general`, and "no one may instruct" in a case is an empty `inCase`, citing it. That general instructions must be in writing is left out by version 1 of the topic.

## Searches

1. The constitution at `laws.zz.example`, for "prosecut", "Prosecutor General" and "instruct". No other text bears on the office.
2. Text mirror, ZZ at 73bd99d, every text, for the classes: Prosecutor General. It found: Constitution, articles 60 to 63. No class.

## Left to a person

Nothing.
