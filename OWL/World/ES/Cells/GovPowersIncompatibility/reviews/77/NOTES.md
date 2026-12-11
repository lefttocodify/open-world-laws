# Spain's incompatible offices: review 77

A dual-model reading, assigned by issue #77 and done by Claude Fable 5.2 in Claude Code, from the account that wrote the cell. This file was written in two steps. The sections down to "Cases" were written with `review.toml`'s provisions and the cases, before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were opened. The sections after it were written once the cases had been run against the encoding.

## Read before the cases

- The topic's module, `OWL/Topics/Gov/Powers/Incompatibility/V1.lean`.
- The cell's `cell.toml` and `Local.lean`. The comment at the top of `cell.toml` names articles 70, 98, 127 and 159 of the Constitution, and the comment in `Local.lean` says that the Constitution settles each of the three pairs, so the reader knew both before the search.
- The first lines of the cases of Zedland's worked cell for the same topic, `OWL/World/ZZ/Cells/GovPowersIncompatibility/Cases.lean`, for the shape of a case.
- The text mirror at the pinned commit `1c07a1104f0f`. Its folder `ES` holds the Constitution (`boe-a-1978-31229`) and the organic law on religious freedom (`boe-a-1980-15955`).

Seen before the cases: the same author's cells on the head of state and on the dissolution of the legislature, read for reviews 64, 65 and 74 earlier in the same session. The branch was started without listing `main`'s log, so the subject line of the commit that added this cell was not seen. The cell's pull request, its description and its commit message were not opened.

The search of the mirror, in `ES` at `1c07a1104f0f`, every snapshot: `incompatib`, `inelegib`, `compatib`, `simult`, `acumul`, `Jueces`, `Magistrad`, `miembros del Gobierno`, `cargos públicos`, `función pública`, `mandato representativo`, `funciones representativas`, `Ministr`. These were read in full: articles 23, 67, 70, 98, 100, 103, 117, 122, 123, 124, 127, 136, 159 and 160 and the eighth transitional provision. The organic law on religious freedom was named only by `Ministr`, for the Ministry of Justice, and says nothing on these offices.

## Provisions found

All are of the Constitution, in the wording in force from 29 December 1978, in Castilian. The mirror holds no other wording of any of them.

- Article 70.1: «La ley electoral determinará las causas de inelegibilidad e incompatibilidad de los Diputados y Senadores, que comprenderán, en todo caso»: a) the members of the Constitutional Court; b) «los altos cargos de la Administración del Estado que determine la ley, con la excepción de los miembros del Gobierno»; d) «los Magistrados, Jueces y Fiscales en activo». The Constitution itself fixes that a judge in active service and a member of the Constitutional Court are among them, and takes the members of the Government out.
- Article 98.3: «Los miembros del Gobierno no podrán ejercer otras funciones representativas que las propias del mandato parlamentario, ni cualquier otra función pública que no derive de su cargo, ni actividad profesional o mercantil alguna.» The parliamentary mandate is the one representative function a member of the Government may hold. The bar on any other public function also keeps a member of the Government from being a judge.
- Article 98.4: «La ley regulará el estatuto e incompatibilidades de los miembros del Gobierno.» The mirror does not hold that law.
- Article 127.1: «Los Jueces y Magistrados así como los Fiscales, mientras se hallen en activo, no podrán desempeñar otros cargos públicos». A judge in active service may hold no other public office: neither a seat in the Cortes Generales nor membership of the Government.
- Article 127.2: «La ley establecerá el régimen de incompatibilidades de los miembros del poder judicial, que deberá asegurar la total independencia de los mismos.» An open standard, set for the law that the article calls for. The bar of paragraph 1 does not turn on it.
- Article 159.4: «La condición de miembro del Tribunal Constitucional es incompatible: con todo mandato representativo; con los cargos políticos o administrativos». A member of the Constitutional Court may hold neither a seat nor membership of the Government.
- The eighth transitional provision, paragraph 3: in the first elections, if no law yet develops articles 68 and 69, «se aplicará directamente lo previsto en el inciso segundo de la letra b) del apartado 1 del artículo 70», which is the exception for the members of the Government.
- The final provision: the Constitution comes into force on the day of its publication. The mirror dates every first wording 29 December 1978, which is the cell's first day in `cell.toml`.

Read and not listed, since each is about another office or another pair: article 67.1, on a seat in both chambers and in a regional assembly; article 103.3, on civil servants; article 122.2, on the members of the General Council of the Judiciary; article 136.3, on the members of the Court of Auditors; and article 60.2, on the King's tutor.

## Points the text leaves open

- The laws that articles 70.1, 98.4 and 127.2 call for are not in the mirror: the electoral law, the law on the members of the Government and the organic law of the judiciary. The reader took the three pairs as settled by the Constitution's own words, which a law cannot undo: the two bars on a judge are written in articles 127.1 and 159.4, and the exception for the members of the Government in articles 98.3 and 70.1 b). Whether a law adds anything on a member of the Government who sits in the Cortes Generales could not be read.
- Articles 127.1 and 70.1 d) speak of a judge «en activo». The topic's judge holds a permanent post, and the reader took that as a judge in active service. What becomes of a judge who leaves active service to take another office is not in the Constitution.

## Cases

Nine cases were written from the text alone, before the encoding was read:

- a member of the Government may sit in the Cortes Generales: `allowed`;
- for that pair the answer is neither `required` nor `barred`;
- a judge may not sit in the Cortes Generales: `barred`;
- a judge may not be a member of the Government: `barred`;
- the three answers on the first day;
- the answer leaves nothing open, and no point is left to a person;
- the day before the first day is outside what the cell covers, and the first day is not;
- the days of the Constitution's four later wordings in the mirror leave the answer as it was;
- the cell's rule turns on no fact of its own.
