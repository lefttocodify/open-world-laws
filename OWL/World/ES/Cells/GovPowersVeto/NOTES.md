# Spain's veto: reading notes

## What the text says

- Constitución Española (`boe-a-1978-31229`), article 56.1, in the wording of 29 December 1978: the King is the head of state, the symbol of its unity and permanence.
- Article 91, in the wording of 29 December 1978: the King sanctions within fifteen days the laws that the Cortes Generales pass, promulgates them and orders their immediate publication.
- Article 62 a) lists sanctioning and promulgating the laws among the King's functions. The cell does not cite it: article 91 says the same and sets the time.
- Article 90 lets the Senate oppose its veto to a bill that the Congress has passed, and lets the Congress overcome it. That veto is the Senate's, not the head of state's, so the topic does not ask about it.
- The final provision says that the Constitution came into force on the day its official text was published in the Boletín Oficial del Estado.

## Choices

- Article 91 has the King sanction and promulgate every law that the Cortes Generales pass, and no article lets the King refuse a law or return it. So `kinds` is the empty list, citing article 91, and `override` is `notApplicable`, citing it too, as the topic says for a head of state with no veto.
- `time` is fifteen days as the text counts them, `{ count := 15, unit := .unqualifiedDay }`, determined and citing article 91. Article 91 does not say whether the fifteen days are calendar days or working days. Where the Constitution means calendar days it says so: article 90.3 shortens the Senate's two months to "veinte días naturales" for urgent bills. The searches below found no provision of the Constitution or of the Organic Law on religious freedom that says how a period of days is counted, so the unit is a day as the text counts it, and the cell does not borrow a counting rule from another field of law.
- The cell covers the Constitution from 29 December 1978, the day its final provision gives, as the mirror dates the wording of articles 56 and 91. The mirror holds no later wording of either article.
- The cell cites the text in Castilian (`es`), the language the mirror holds it in and the one `jurisdiction.toml` marks as authentic.

## Searches

- text mirror, ES at 1c07a11, `boe-a-1978-31229` and `boe-a-1980-15955`, every provision: veto, sanci, promulg, devol. On the point they found articles 62 a), 90 and 91 of the Constitution, and articles 151.4 and 152.2, under which the King also sanctions and promulgates statutes of autonomy. The other hits are penalties, in articles 9.3, 25, 45, 46 and 76, and the promulgation of decree-laws, in article 86, and of the Constitution itself, in the second and eighth transitional provisions. The Organic Law on religious freedom has no hit. No provision lets the King refuse a law or return it.
- text mirror, ES at 1c07a11, `boe-a-1978-31229` and `boe-a-1980-15955`, every provision, for a rule on how a period of days is counted: días naturales, días hábiles, hábil, naturales, cómputo, comput, contar, plazo, a partir de, and día and días as whole words.
  - "días naturales" found article 90.3 alone: the Senate's "veinte días naturales" for urgent bills. The other hits of "naturales" are natural resources and disasters, in articles 45, 132 and 135.
  - "días hábiles", "hábil", "cómputo" and "comput" found nothing.
  - "día" and "días" found periods of days in articles 68.6, 86.2, 90.3, 91, 113.3, 116.2, 116.3 and 167.3 and in the eighth transitional provision; days on which something starts or ends, in articles 68.4, 69.6, 90.2, 134.4 and 164.1 and in the final provision; and the order of the day, in article 73.2.
  - "plazo" found periods in articles 17, 82, 86, 90, 91, 99, 113, 116, 135, 143, 151 and 161 and in the fourth, sixth and seventh transitional provisions of the Constitution, and in the second transitional provision of the Organic Law.
  - "contar" and "a partir de" found when a period or a rule starts: in the sixth transitional provision, for the two months of article 151, and in articles 90.2, 99.5 and 164.1 and the eighth and ninth transitional provisions.

  None says whether a period of days is counted in calendar days or working days, or how a period of days is counted.

## Left to a person

- Nothing in the answer is left to a person's judgment.
- The quotes come from the consolidated text that the mirror holds, which the Boletín Oficial del Estado publishes for information. They were not compared with the official edition of 29 December 1978.
- The mirror holds the Constitution and the Organic Law on religious freedom for Spain, so no other law was read.
