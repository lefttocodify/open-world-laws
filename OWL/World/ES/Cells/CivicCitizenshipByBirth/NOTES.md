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
    - 17.2: filiation or birth in Spain determined after the age of eighteen gives a right to opt within two years.
  - 1889: "1.º Las personas nacidas en territorio español." and "2.º Los hijos de padre o madre españoles, aunque hayan nacido fuera de España.", with the parents' option of article 18 for birth in Spain to foreign parents. That wording was not in force on any day the cell covers.

## Choices

- The cell covers from 29 December 1978, the day the Constitution came into force: its final provision brings it into force on the day of its publication, and the mirror dates it that day. Versions follow the mirror's days: 29 December 1978, article 17 as worded in 1954; 19 August 1982; and 7 January 1991.
- The cell does not reach back, although the mirror holds the Civil Code from 1889. Before 29 December 1978 other laws stood beside the Code, among them those that paragraph 1 of the repealing provision repeals "en tanto en cuanto no estuvieran ya derogadas", such as the Fuero de los Españoles of 17 July 1945. The mirror holds none of them, so the cell cannot say what they added to article 17 or took from it.
- `throughFather` is true in every version: "Los hijos de padre español" in 1954, then the child of "padre o madre españoles". `throughMother` is true from 19 August 1982 on the same words.
- `throughMother`, from 29 December 1978 to 18 August 1982: the topic's mother is a citizen and its father is not, and article 17 as worded in 1954 makes such a child Spanish only "cuando no sigan la nacionalidad del padre". The answer is undetermined, with two blockers:
  - a `fact` blocker: whether the law of the father's nationality gives the child that nationality, which the question does not give;
  - a `human` blocker: whether that condition, which the child of a Spanish father does not meet, is opposed to article 14, and so was repealed from 29 December 1978 by paragraph 3 of the repealing provision. Core's `human` blocker holds one citation, so the blocker cites paragraph 3, and the branch's basis cites article 14 beside it.
  - If a person answers the second question yes, the first is moot: the father's law no longer matters. A case pins 29 December 1978 and 18 August 1982: the answer is undetermined, neither true nor false.
- `soil` is `conditional` in every version. As worded in 1954, both foreign parents must have been born in Spain and have lived there at the birth; from 19 August 1982, one parent must have been born in Spain. Each wording also excepts the children of foreign diplomats, a condition on the parents' status:
  - 1954: "Exceptúanse los hijos de extranjeros adscritos al servicio diplomático."
  - 1982: "Se exceptúan los hijos de padre o madre extranjeros adscritos al servicio diplomático o consular."
  - 1991: "Se exceptúan los hijos de funcionario diplomático o consular acreditado en España."
  The cell cites each wording's paragraph whole, the exception included.
- The topic's child born abroad has a parent who is a citizen and was born on the territory. No wording of article 17 since 1954 turns on where that parent, or the child, was born, so the answers stand for any such child.
- The mirror does not hold the laws that gave article 17 its wordings of 1954, 1982 and 1991, so their own transitional provisions were not read. Each version answers by the wording in force on the day asked.
- The cell cites the Constitution and the Code in Castilian (`es`), the language the mirror holds them in.
- These are near the topic and change no part of the answer:
  - the rules for foundlings and for children of unknown or undetermined filiation (1954 "Cuarto"; 1982, 4; 1991, 17.1 d)), which the topic leaves out;
  - the rules for a child born in Spain who would otherwise have no nationality (1982, 3; 1991, 17.1 c)), which only prevent statelessness and do not make `soil` conditional;
  - filiation determined after birth (the last paragraph of 1982, and 17.2 of 1991), and the options of articles 18 to 20 and adoption, which are acquisition after birth;
  - article 11.2 and 11.3 of the Constitution: a Spaniard of origin may not be deprived of nationality, and the State may make treaties of dual nationality.

## Searches

1. Text mirror, ES at 9d06deb, all 33 norms it holds, every provision and wording: "Son españoles", "españoles de origen", "nacidos en España". They find article 17 of the Civil Code alone, in its four wordings for the first, those of 1982 and 1991 for the second, and those from 1954 for the third.
2. Text mirror, ES at 9d06deb, all 33 norms it holds, every provision and wording: "nacionalidad española". Beside the Civil Code and article 11 of the Constitution, it finds provisions of the Ley 50/1981 (Ministerio Fiscal), the Ley Orgánica 5/1985 (Régimen Electoral General), the Ley Orgánica 6/1985 (Poder Judicial) and the Ley Orgánica 7/2015 that amends it, the Ley 39/2007 (carrera militar), the Ley 14/2013 and the General Social Security Act. They make Spanish nationality a condition or a ground of jurisdiction, and none says who is Spanish at birth. The names are the manifest's titles.
3. Text mirror, ES at 9d06deb, the manifest: the laws that gave article 17 its wordings. It records the Ley 18/1990 (BOE-A-1990-30520) with no text, and neither BOE-A-1954-10882 nor BOE-A-1982-19493.

## Left to a person

- From 29 December 1978 to 18 August 1982, whether the condition "cuando no sigan la nacionalidad del padre" of article 17, as worded in 1954, is opposed to article 14 of the Constitution and so was repealed by paragraph 3 of its repealing provision. A yes makes the father's law moot.
- On those days, unless that condition was repealed, the child of a Spanish mother and a foreign father turns on the law of the father's nationality, which the question does not give.
- The mirror does not hold the laws behind the wordings of 1954, 1982 and 1991, so the cell could not read their own transitional provisions, such as any rule for children born before a wording's day.
- The mirror holds the publisher's consolidated texts, not the official editions, and the cell could not compare them. The cell uses the days the mirror dates each wording.
