# Spain's citizenship by birth: reading notes

## What the text says

- The Constitution (`boe-a-1978-31229`), one wording in the mirror, dated 29 December 1978. Its final provision: "Esta Constitución entrará en vigor el mismo día de la publicación de su texto oficial en el boletín oficial del Estado".
  - Article 11.1: "La nacionalidad española se adquiere, se conserva y se pierde de acuerdo con lo establecido por la ley."
  - Article 14: "Los españoles son iguales ante la ley, sin que pueda prevalecer discriminación alguna por razón de nacimiento, raza, sexo, religión, opinión o cualquier otra condición o circunstancia personal o social."
  - The repealing provision, paragraph 1, repeals the Ley 1/1977 "así como, en tanto en cuanto no estuvieran ya derogadas por la anteriormente mencionada Ley", other laws it names, among them "el Fuero de los Españoles, de 17 de julio de 1945". Paragraph 3: "Asimismo quedan derogadas cuantas disposiciones se opongan a lo establecido en esta Constitución."
- The Civil Code (`boe-a-1889-4763`), article 17, in four wordings in the mirror: 16 August 1889, 5 August 1954, 19 August 1982 and 7 January 1991. The mirror gives the gazette of the last three as BOE-A-1954-10882, BOE-A-1982-19493 and BOE-A-1990-30520. Its manifest names the last "Ley 18/1990, de 17 de diciembre, sobre reforma del Código Civil en materia de nacionalidad", in force from 7 January 1991, and holds no text of it; it records neither of the other two.
  - 1954, in force on 29 December 1978. "Son españoles:"
    - "Primero. Los hijos de padre español."
    - "Segundo. Los hijos de madre española aunque el padre sea extranjero, cuando no sigan la nacionalidad del padre."
    - "Tercero. Los nacidos en España de padres extranjeros, si éstos hubieran nacido en España y en ella estuviesen domiciliados al tiempo del nacimiento. Exceptúanse los hijos de extranjeros adscritos al servicio diplomático."
    - "Cuarto. Los nacidos en España de padres desconocidos", a rule for foundlings.
  - 19 August 1982. "Son españoles de origen:"
    - "1. Los hijos de padre o madre españoles."
    - "2. Los nacidos en España de padres extranjeros si, al menos uno de éstos, hubiera nacido también en España. Se exceptúan los hijos de padre o madre extranjeros adscritos al servicio diplomático o consular."
    - 3 and 4: children born in Spain who would otherwise have no nationality, and children of unknown parents.
    - A last paragraph: "La determinación legal de la filiación respecto del padre o madre españoles producirá automáticamente la adquisición de la nacionalidad española de origen."
  - 7 January 1991. Article 17.1, "Son españoles de origen:"
    - "a) Los nacidos de padre o madre españoles."
    - "b) Los nacidos en España de padres extranjeros si, al menos, uno de ellos hubiera nacido también en España. Se exceptúan los hijos de funcionario diplomático o consular acreditado en España."
    - c) and d): children born in Spain who would otherwise have no nationality, and children whose filiation is not determined.
    - 17.2: "La filiación o el nacimiento en España, cuya determinación se produzca después de los dieciocho años de edad, no son por sí solos causa de adquisición de la nacionalidad española. El interesado tiene entonces derecho a optar por la nacionalidad española de origen en el plazo de dos años a contar desde aquella determinación."
  - 1889: "1.º Las personas nacidas en territorio español." and "2.º Los hijos de padre o madre españoles, aunque hayan nacido fuera de España.", with the parents' option of article 18 for birth in Spain to foreign parents. That wording was not in force on any day the cell covers.

## Classes

- Until 18 August 1982, article 17, «Tercero», as worded in 1954, "Exceptúanse los hijos de extranjeros adscritos al servicio diplomático.": birth in Spain gives the child of foreign diplomats nothing, so `soil` is `none`: `diplomatic`, on `service`.
- Until 18 August 1982, the child of a foreign consul: the wording of 1954 excepts diplomats only, so the text gives this class no different answer.
- From 19 August 1982 to 6 January 1991, article 17.2, "Se exceptúan los hijos de padre o madre extranjeros adscritos al servicio diplomático o consular.": `soil` is `none`: `diplomatic-or-consular` from 19 August 1982 to 6 January 1991, on `service`.
- From 7 January 1991, article 17.1 b), "Se exceptúan los hijos de funcionario diplomático o consular acreditado en España.": `soil` is `none`: `diplomatic-or-consular` from 7 January 1991, on `service`.
- From 7 January 1991, article 17.2: a person whose filiation, or birth in Spain, is determined after the age of eighteen is not Spanish by that alone, "no son por sí solos causa de adquisición de la nacionalidad española", and has an option instead, so `soil` is `none` and `throughMother` and `throughFather` are false: `late-determination`, on `late`.
- From 19 August 1982 to 6 January 1991, a filiation determined later: the last paragraph of article 17 makes it give the nationality "automáticamente", so the text gives this class no different answer.
- Until 18 August 1982, article 17, «Segundo», as worded in 1954: the child of a Spanish mother and a foreign father of whom it is known that they do not follow the father's nationality is Spanish, whatever the Constitution did to the condition, so `throughMother` is true: `apart-from-father`, on `apart`.
- Until 18 August 1982, the child of a Spanish mother and a foreign father who follows the father's nationality, or of whom it is not known: undetermined, on the `human` point of the repeal and, where the father's law is not known, on the `fact`: `wording-1954`.
- The classes the topic names:
  - children born out of wedlock, adopted children, and children who would otherwise be stateless or are of unknown parents, which version 1 leaves out: article 17 in each wording and articles 18 to 20 were read, and the text gives this class no different answer within the topic's question.

## Choices

- The cell covers from 29 December 1978, the day the Constitution came into force: its final provision brings it into force on the day of its publication, and the mirror dates it that day. Versions follow the mirror's days: 29 December 1978, article 17 as worded in 1954; 19 August 1982; and 7 January 1991.
- The cell does not reach back, although the mirror holds the Civil Code from 1889. Before 29 December 1978 other laws stood beside the Code, among them those that paragraph 1 of the repealing provision repeals "en tanto en cuanto no estuvieran ya derogadas", such as the Fuero de los Españoles of 17 July 1945. The mirror holds none of them, so the cell cannot say what they added to article 17 or took from it.
- `throughFather` is true in every version: "Los hijos de padre español" in 1954, then the child of "padre o madre españoles". `throughMother` is true from 19 August 1982 on the same words.
- `throughMother`, from 29 December 1978 to 18 August 1982: the topic's mother is a citizen and its father is not, and article 17 as worded in 1954 makes such a child Spanish only "cuando no sigan la nacionalidad del padre". The answer is undetermined, with two blockers:
  - a `fact` blocker: whether the law of the father's nationality gives the child that nationality, which the question does not give;
  - a `human` blocker: whether that condition, which the child of a Spanish father does not meet, is opposed to article 14, and so was repealed from 29 December 1978 by paragraph 3 of the repealing provision. Core's `human` blocker holds one citation, so the blocker cites paragraph 3, and the branch's basis cites article 14 beside it.
  - If a person answers the second question yes, the first is moot: the father's law no longer matters. A case pins 29 December 1978 and 18 August 1982: the answer is undetermined, neither true nor false.
- `soil` is `conditional` in every version for the standard child. As worded in 1954, both foreign parents must have been born in Spain and have lived there at the birth; from 19 August 1982, one parent must have been born in Spain. The general branch cites each wording's paragraph whole.
- This amendment follows review 213, which found three classes with no branch. Each is now an exception on a fact of `Local` that is false for the standard child, so the standard answer does not change on any day:
  - `service`, an enumerated fact: `ordinary`, `diplomatic` or `consular`. Each wording excepts the children of foreign diplomats: 1954, "Exceptúanse los hijos de extranjeros adscritos al servicio diplomático."; 1982, "Se exceptúan los hijos de padre o madre extranjeros adscritos al servicio diplomático o consular."; 1991, "Se exceptúan los hijos de funcionario diplomático o consular acreditado en España." For them `soil` is `none`, citing the sentence, and the rest of the answer is that of the general branch. The consul's child is excepted from 19 August 1982, when the words add «o consular».
  - `late`: from 7 January 1991, article 17.2. A filiation or a birth in Spain determined after eighteen is "no son por sí solos causa de adquisición", so `soil` is `none` and both descent fields are false, citing 17.2. The option of 17.2 is the person's own act after the determination, not a registration that the parents make, so the topic does not count it. Before 7 January 1991 no wording gives this class a different answer: the wording of 1982 makes a later filiation give the nationality "automáticamente", and that of 1954 says nothing.
  - `apart`: until 18 August 1982, the child of a Spanish mother of whom it is known that they do not follow the foreign father's nationality meets article 17, «Segundo», on any reading of the Constitution, so `throughMother` is true, citing «Segundo». Where it is not known, the general branch keeps the `fact` blocker on the father's law.
- The exceptions are written to exclude one another. The topic's two children differ: the child born in Spain has no parent who is a citizen, and the child born abroad has one. So the child of a Spanish mother is not the child of foreign parents that the service exception speaks of, and `apart-from-father` comes before `diplomatic`. From 1991, `late-determination` comes before `diplomatic-or-consular`: both give nothing from birth in Spain, and 17.2 speaks of the whole nationality.
- The topic's child born abroad has a parent who is a citizen and was born on the territory. No wording of article 17 since 1954 turns on where that parent, or the child, was born, so the answers stand for any such child.
- The mirror does not hold the laws that gave article 17 its wordings of 1954, 1982 and 1991, so their own transitional provisions were not read. Each version answers by the wording in force on the day asked.
- The cell cites the Constitution and the Code in Castilian (`es`), the language the mirror holds them in.
- These are near the topic and change no part of the answer:
  - the rules for foundlings and for children of unknown or undetermined filiation (1954 "Cuarto"; 1982, 4; 1991, 17.1 d)), which the topic leaves out;
  - the rules for a child born in Spain who would otherwise have no nationality (1982, 3; 1991, 17.1 c)), which only prevent statelessness and do not make `soil` conditional;
  - the options of articles 18 to 20 and adoption, which are acquisition after birth;
  - article 11.2 and 11.3 of the Constitution: a Spaniard of origin may not be deprived of nationality, and the State may make treaties of dual nationality.

## Searches

1. Text mirror, ES at 9d06deb, all 33 norms it holds, every provision and wording: "Son españoles", "españoles de origen", "nacidos en España". They find article 17 of the Civil Code alone, in its four wordings for the first, those of 1982 and 1991 for the second, and those from 1954 for the third.
2. Text mirror, ES at 9d06deb, all 33 norms it holds, every provision and wording: "nacionalidad española". Beside the Civil Code and article 11 of the Constitution, it finds provisions of the Ley 50/1981 (Ministerio Fiscal), the Ley Orgánica 5/1985 (Régimen Electoral General), the Ley Orgánica 6/1985 (Poder Judicial) and the Ley Orgánica 7/2015 that amends it, the Ley 39/2007 (carrera militar), the Ley 14/2013 and the General Social Security Act. They make Spanish nationality a condition or a ground of jurisdiction, and none says who is Spanish at birth. The names are the manifest's titles.
3. Text mirror, ES at 9d06deb, the manifest: the laws that gave article 17 its wordings. It records the Ley 18/1990 (BOE-A-1990-30520) with no text, and neither BOE-A-1954-10882 nor BOE-A-1982-19493.
4. Text mirror, ES at 73bd99d, all 51 norms it holds, every provision and wording, for classes the answer treats differently: "españoles de origen|Son españoles" finds article 17 alone, in its four wordings; "nacidos en España" finds article 17 as worded from 1954; "servicio diplomático|diplomático o consular" finds article 17 as worded from 1954, and articles 22, 26, 51, 65, 725, 734 to 736 and 1012 of the Civil Code and articles 28 and 60 of the VAT law (`boe-a-1992-28740`), which deal with residence for naturalisation, marriage, wills and tax exemptions and give no nationality at birth; "después de los dieciocho años" finds article 17.2 as worded from 1991, and article 225 of the General Social Security Act (`boe-a-2015-11724`), on orphans' pensions. Classes found: the children of foreign diplomatic or consular staff, in each wording; a filiation or birth in Spain determined after eighteen, from 1991. Review 213 adds the child of a Spanish mother who does not follow the father's nationality, from «Segundo» as worded in 1954.

## Left to a person

- From 29 December 1978 to 18 August 1982, whether the condition "cuando no sigan la nacionalidad del padre" of article 17, as worded in 1954, is opposed to article 14 of the Constitution and so was repealed by paragraph 3 of its repealing provision. A yes makes the father's law moot.
- On those days, unless that condition was repealed, the child of a Spanish mother and a foreign father turns on the law of the father's nationality, which the question does not give.
- The cell reads the service exceptions as speaking of a parent in a foreign State's service in Spain. The wording of 1991 says "acreditado en España"; those of 1954 and 1982 say "adscritos al servicio diplomático" and do not name the place. Whether they reach a parent in a foreign service posted elsewhere, whose child is born in Spain, is left to a person. The wording of 1954 speaks of "los hijos de extranjeros adscritos"; the cell reads it as reaching a child of whom a foreign parent is in the service.
- From 7 January 1991, the cell reads the option of article 17.2 as acquisition after birth that the topic does not count, so a person whose filiation or birth in Spain is determined after eighteen is not a citizen by birth. A reader could take the option's nationality «de origen» otherwise.
- The mirror does not hold the laws behind the wordings of 1954, 1982 and 1991, so the cell could not read their own transitional provisions, such as any rule for children born before a wording's day.
- The mirror holds the publisher's consolidated texts, not the official editions, and the cell could not compare them. The cell uses the days the mirror dates each wording.
