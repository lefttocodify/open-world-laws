# Spain's incompatible offices: reading notes

## What the text says

- Constitución Española (`boe-a-1978-31229`), article 70.1, in the wording of 29 December 1978: the electoral law determines the causes of ineligibility and incompatibility of Deputies and Senators, which include in every case a) the members of the Tribunal Constitucional; b) the high offices of the State Administration that the law determines, except the members of the Government; c) the Defensor del Pueblo; d) the Magistrados, Jueces and Fiscales in active service; e) professional soldiers and members of the security forces and the police in active service; and f) the members of the electoral boards.
- Article 98: the Government is made up of the President, the Vice-Presidents where there are any, the Ministers and the other members that the law establishes (98.1). Its members may exercise no representative function but those of the parliamentary mandate, no other public function that does not derive from their office, and no professional or commercial activity (98.3). The law regulates their status and incompatibilities (98.4).
- Article 127: judges and magistrates, and prosecutors, may not hold other public offices or belong to political parties or trade unions while they are in active service (127.1). The law establishes the incompatibilities of the members of the judiciary, which must ensure their full independence (127.2).
- Article 159.4: membership of the Tribunal Constitucional is incompatible with any representative mandate; with political or administrative offices; with leading functions in a political party or a trade union, and employment in their service; with the judicial and prosecutorial careers; and with any professional or commercial activity. In all else, its members have the incompatibilities of the members of the judiciary.
- Article 117.3: the power to judge belongs only to the courts that the laws determine. Article 123.1: the Tribunal Supremo is the highest judicial body in every order, except in matters of constitutional guarantees.
- Article 110.2: the members of the Government have access to the sessions of the chambers and of their committees, and may be heard in them.
- The eighth transitional provision, 3: at a dissolution under article 115 before articles 68 and 69 were developed by law, the earlier electoral rules applied, except that on ineligibility and incompatibility the second clause of article 70.1 b) applied directly. It is spent.
- The final provision says that the Constitution came into force on the day its official text was published in the Boletín Oficial del Estado.

## Choices

- `ministerInLegislature` is `allowed`. Article 98.3 bars the members of the Government from every representative function except those of the parliamentary mandate, which lets them hold a seat in either chamber, and article 70.1 b) excepts them from the high offices that the electoral law must make incompatible with a seat. The eighth transitional provision applied that exception directly at the first elections. No article requires a member of the Government to sit: articles 99 and 100, on how the President and the other members are chosen, ask for no seat, and article 110.2 gives the members of the Government access to the sessions of both chambers as members of the Government. So the pair is `allowed`, not `required`.
- `judgeInLegislature` is `barred`. Article 70.1 d) puts the judges in active service among the causes of ineligibility and incompatibility that the electoral law must include in every case. Whether the electoral law makes it a cause of ineligibility, so that a judge may not stand, or of incompatibility, so that a judge who is elected must give up one office, one person may not hold both.
- `judgeInGovernment` is `barred`. Article 127.1 bars judges in active service from any other public office ("otros cargos públicos"). The cell reads membership of the Government as a public office: article 98.3 calls it the member's "cargo", and article 70.1 b) names the members of the Government as an exception among the "altos cargos de la Administración del Estado". Article 98.3 bars the same pair from the other side, since it bars a member of the Government from any public function that does not derive from that office, and article 117.3 gives the power to judge to the courts alone.
- The topic's judge holds a permanent post. Articles 70.1 d) and 127.1 bar judges in active service ("en activo"), which the cell reads as the judge in a post. The statuses that take a judge out of active service belong to the organic law of the judiciary of article 122.1, which the mirror does not hold.
- Whichever court is the topic's apex court, the answer is the same. The Tribunal Supremo is the highest judicial body under article 123.1, and its judges are Magistrados, whom articles 70.1 d) and 127.1 bar. Article 159.4 sets the members of the Tribunal Constitucional apart from the members of the judiciary, and with article 70.1 a) bars them from a seat ("todo mandato representativo") and from political offices ("los cargos políticos"), which the cell reads as including membership of the Government.
- The electoral law of article 70.1 and the laws of articles 98.4 and 127.2 may say more about these offices, and the mirror holds none of them. The cell answers from the Constitution's own words, which settle each pair.
- Version 1 of the topic leaves out the other incompatibilities that these articles list: those of prosecutors (articles 70.1 d) and 127.1), of the Defensor del Pueblo, the armed forces, the police and the electoral boards (article 70.1 c), e) and f)), of a seat in both chambers or in a regional assembly (article 67.1), the private work of the members of the Government (article 98.3), and the tutor of a King who is a minor (article 60.2).
- The cell covers the Constitution from 29 December 1978, the day its final provision gives, as the mirror dates the wording of articles 70, 98, 127 and 159. The mirror holds no later wording of any of them.
- The cell cites the text in Castilian (`es`), the language the mirror holds it in and the one `jurisdiction.toml` marks as authentic.

## Searches

- text mirror, ES at 1c07a11, `boe-a-1978-31229`, every provision:
  - incompatib: articles 60, 70, 98, 103, 122, 127, 136 and 159, and the eighth transitional provision. Articles 70, 98, 127 and 159 are cited. Articles 60.2 (the tutor of a King who is a minor), 103.3 (civil servants), 122.2 (the members of the Consejo General del Poder Judicial) and 136.3 (the members of the Tribunal de Cuentas) speak of offices outside the topic.
  - en activo: articles 70 and 127.
  - cargos públicos: articles 23.2 (the right of access to public offices) and 127.1.
  - cargos políticos, mandato representativo: article 159.4.
  - mandato parlamentario: article 98.3.
  - miembros del Gobierno: articles 62, 70, 98, 100, 102 and 110. Only 70.1 b) and 98.3 speak of another office that a member of the Government may hold.
  - Jueces, Magistrad: articles 70, 117, 118, 122, 126, 127, 136 and 159. Only 70.1 d), 127.1 and 159.4 speak of a seat or a political office held by a judge. Articles 122.3 and 159.2 choose members of the Consejo General del Poder Judicial and of the Tribunal Constitucional from among judges, which are offices outside the topic.
  - acumular, simultánea: articles 60.1 and 67.1, neither on these pairs.
- text mirror, ES at 1c07a11, `boe-a-1980-15955`, the Organic Law on religious freedom, every provision: the same words, and cargo and Gobierno. "cargo" found article 1.2 alone, which bars religious grounds for keeping anyone from a public office, not one office held with another; "Gobierno" found the final provision alone, on the law's regulations; the other words found nothing.

## Left to a person

- Nothing in the answer is left to a person's judgment.
- The quotes come from the consolidated text that the mirror holds, which the Boletín Oficial del Estado publishes for information. They were not compared with the official edition of 29 December 1978.
- The mirror holds the Constitution and the Organic Law on religious freedom for Spain, so the electoral law and the laws of articles 98.4, 122.1 and 127.2 were not read.
