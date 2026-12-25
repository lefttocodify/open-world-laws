# Cuba's supreme audit body: review 637

## Read before the cases

The topic's module, Core's appointment, tenure, actor and step types, the cell's `cell.toml` and
`Local.lean`, and the texts below in the mirror at the pin. Not the cell's `Encoding.lean`,
`Cases.lean`, `NOTES.md` or reviews, and I have read no earlier revision of this cell.

What I had seen of it: a list of the files that a fetch had changed on `main`, with a count of lines
for each, three of them this cell's. `Local.lean` names the three settings, so those classes were not
found blind. The blind provisions and cases were written before the review job assigned the issue.

## Provisions found

- Ley 107 of 2009, from 1 August 2009: article 4, the Contralor General takes instructions from the
  Council of State; article 5, the accounts to the Assembly or the Council; article 40.1, elected
  with no term by the Assembly, or failing it by the Council, on its President's proposal; article
  46, how the holder ceases; ninth special provision, the exceptional situations.
- Constitution of 2019, from 10 April 2019: articles 109 f), 122 k), 128 f), 161, 162, 163 and 218.
  Article 122 k) lets the Council of State only suspend the Contralor General between sessions.
- Ley 131, articles 194 and 236; Ley 136, articles 57 and 108.
- Ley 158 of 2022, from 30 May 2023: articles 44, 52, 73 and 74 and the second special provision.

## Cases

Twenty, written from the text before the encoding was read: the day before the covered period;
who proposes, who elects, no term and no confirmation; to whom the body accounts; that removal is
not ruled out; and that the Assembly takes no step where the Council of State elects in its place or
during an exceptional situation. The cases on the election take any election, decision or majority
vote of the legislature.

## Mismatches

Four blind cases failed, and all are withdrawn as mine. `r637_no_term_2023` took the silence of the
Ley 158/2022 on a term for a tenure with none, where it is no written rule.
`r637_reports_assembly_2019` and `r637_reports_president_2021` expected a settled list of recipients
between the Constitution of 2019 and the Ley 158, where the place of the Council of State beside the
Assembly and the President is open; a list cannot be settled in part. `r637_reports_2026` expected
two recipients, and missed articles 76.2 and 78 a) of the Ley 158, which add the Council of State
and the Council of Ministers. The blind cases were committed as `a81ff540` before the encoding was
read, and that commit was squashed into this one, since its four cases do not build.

## Citations

Each of the 37 quotes in `Encoding.lean` is in the snapshot it names, spaces aside, and says what
the cell takes from it. From 16 January 2020 the cell counts the Assembly's majority in valid votes
on article 108 of the Ley No. 131/2019, which sets the majority of the ordinary vote; the vote to
elect or revoke is secret by article 22. The cell's notes state the choice, and no case of mine
turns on it.

## Classes

The three settings of `Local`, which I did not find blind. I found no other class with a different
answer.

## Not checked

The Reglamentos of the two laws on the Contraloría, the Reglamento of the Council of State and the
laws on exceptional situations, which the mirror does not hold, and the official scans. The quotes
were compared with the mirror's text only. The wordings, but those of the Constitution of 1976, are
held from the gazette's first publication, so a change by a norm that does not name the provision
would not show; the Constitution of 1976 is held in the words of its official print of 2003.

## After reading the encoding

My blind list missed articles 76 and 78 of the Ley 158, and with them two of its four recipients.
Nine cases named `r637_after_` were added: the President among the recipients of 2009, the
recipients left to a person in 2019 and 2023, three of the four of 2026, the silence on a term, and
two branches.
