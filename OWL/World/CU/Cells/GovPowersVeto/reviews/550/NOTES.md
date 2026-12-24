# Cuba's veto: review 550

## Read before the cases

The topic's module, the cell's `cell.toml` and `Local.lean`, `OWL/World/CU/SOURCES.md`, and the
texts below in the mirror at the pin. Not the cell's `Encoding.lean`, `Cases.lean`, `NOTES.md` or
reviews. `cell.toml` names the articles the cell rests on, and `Local.lean` says that no text in
the mirror gives the President a power to refuse or return a law, so neither was found blind.
The blind provisions and cases were first committed as `7f9b2e4d`, before the encoding was read;
that commit is squashed into this one, since three cases fail. The sections above "Mismatches" are
as written then, but for this sentence, and one line of `Cases.lean` was wrapped afterwards for
its length.

## Provisions found

- Constitution (`goc-2019-406-ex5`), from 10 April 2019: article 111 f), the President of the
  Assembly signs the laws; article 125, the President of the Republic is the head of state;
  article 128 d), the President of the Republic endorses the laws and orders their publication, in
  accordance with the law.
- Regulations of the Assembly of 1996 (`go-1996-o48-reglamento-p758`), article 5 d), until 15
  January 2020: the President of the Assembly signs the laws and orders their publication.
- Ley 131 (`goc-2020-49-ex6`), from 16 January 2020: article 34 i), 149 and 150, the law is signed
  by the President of the Assembly and sent to the President of the Republic; article 151.1, who
  has thirty working days to endorse it and order its publication.
- Ley 136 (`goc-2020-933-o89`), article 46, from 24 December 2020: the same thirty working days,
  counted from receipt.

No text read lets the head of state refuse a law, return it or ask for a new debate.

## Cases

Ten, written from the text alone before the encoding was read: the day before the covered period;
no veto and no override on the first day and in December 2026; no time settled on the first day
and on 15 January 2020; and thirty working days on 16 January 2020, 24 December 2020 and in
December 2026. The text does not say which days are working days, so the cases take a week of
five or of six.

## After reading the encoding

Seven of the ten blind cases hold and three failed, on one reading of mine, and are withdrawn.
Three cases named `r550_after_` were added, which are not blind: no time and no rule on 15 January
2020, and a time left to a person on 16 January 2020 and in December 2026. All three hold.

The default mutation run made three changes, each to the first day of a version, and the cell's and
this review's cases together caught all three.

## Mismatches

None stands against the cell. Withdrawn:

- `r550_thirty_days_from_law_131`, `r550_thirty_days_from_law_136` and `r550_thirty_days_2026`:
  they took a week of five or of six working days. No text read says whether Saturdays count.

## Citations

Each quotation of `Encoding.lean` is in its snapshot, as the quote check reads it, and supports the
part of the rule that rests on it.

## Classes

No provision read gives any class of case another answer. The cell's notes name an amnesty law, a
law put to a consultation, an urgent bill, an exceptional or disaster situation and a holder who
acts for the President; I compared Ley 131, articles 137, 236 and 242, and none speaks of a
refusal to endorse. A challenge of constitutionality that the President brings before the
Assembly (Ley 131, article 156.1 a); Ley 136, article 63) is neither a refusal to sign nor a
return, and no article read has it hold back the law. No class lacks a branch.

## Not checked

The Reglamento de Sesiones of 1983 and the rules of the National Defence Council, which the mirror
does not hold. The articles on a consultation or referendum. The mirror's copies against the
gazette's issues. The mutation run that changes every place was not run.
