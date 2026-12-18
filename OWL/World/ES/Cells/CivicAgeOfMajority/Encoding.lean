import OWL.World.ES.Cells.CivicAgeOfMajority.Local

/-!
# Spain's age of majority: the encoding

The Civil Code has set the age at eighteen since 17 November 1978: in article 320, from 8 June 1981
in article 315, and from 3 September 2021 in article 240. Since 29 December 1978, article 12 of the
Constitution says so too. The Code makes the law of a person's nationality govern their capacity,
and keeps the majority reached under an earlier personal law. It settles which nationality counts
for a person with two, and gives a person with none the law of their habitual residence. For a
Spaniard the «vecindad civil» chooses between the common civil law and a foral or special one,
under which the Code applies only in default of that law's own rule. The mirror holds none of the
foral or special laws. Under the common civil law, a person who reaches eighteen under another's
guard does not come of age as the standard person does: until 14 November 1983 they are in a state
that restricts their legal personality, and until 2 September 2021 they stay incapacitated. From 3
September 2021 they have a measure of support, and the text does not say whether they come of age
with full capacity.
-/

namespace OWL.World.ES.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- Civil Code, article 320, from 17 November 1978: eighteen. -/
def cc320 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-320", version := "1978-11-17"
    language := "es"
    quote := "La mayor edad empieza a los dieciocho años cumplidos." }

/-- Civil Code, article 320, from 17 November 1978: full capacity. -/
def cc320capacity : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-320", version := "1978-11-17"
    language := "es"
    quote := "El mayor de edad es capaz para todos los actos de la vida civil, salvo las \
      excepciones establecidas en casos especiales por este Código." }

/-- Civil Code, article 315, from 8 June 1981: eighteen. -/
def cc315 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-315", version := "1981-06-08"
    language := "es"
    quote := "La mayor edad empieza a los dieciocho años cumplidos." }

/-- Civil Code, article 322, from 8 June 1981: full capacity. -/
def cc322 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-322", version := "1981-06-08"
    language := "es"
    quote := "El mayor de edad es capaz para todos los actos de la vida civil, salvo las \
      excepciones establecidas en casos especiales por este Código." }

/-- Civil Code, article 240, from 3 September 2021: eighteen. -/
def cc240 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-240", version := "2021-09-03"
    language := "es"
    quote := "La mayor edad empieza a los dieciocho años cumplidos." }

/-- Civil Code, article 246, from 3 September 2021: full capacity. -/
def cc246 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-246", version := "2021-09-03"
    language := "es"
    quote := "El mayor de edad puede realizar todos los actos de la vida civil, salvo las \
      excepciones establecidas en casos especiales por este Código." }

/-- Civil Code, article 9.1, from 29 July 1974: the law of nationality governs capacity. -/
def cc9 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-9", version := "1974-07-29"
    language := "es"
    quote := "La ley personal correspondiente a las personas físicas es la determinada por su \
      nacionalidad. Dicha ley regirá la capacidad y el estado civil, los derechos y deberes de \
      familia y la sucesión por causa de muerte." }

/-- Civil Code, article 9.1, in the wording of 3 September 2021. -/
def cc9now : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-9", version := "2021-09-03"
    language := "es"
    quote := "La ley personal correspondiente a las personas físicas es la determinada por su \
      nacionalidad. Dicha ley regirá la capacidad y el estado civil, los derechos y deberes de \
      familia y la sucesión por causa de muerte." }

/-- Civil Code, article 13.2: elsewhere, the Code applies in default of the foral laws. -/
def cc13 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-13", version := "1974-07-29"
    language := "es"
    quote := "En lo demás, y con pleno respeto a los derechos especiales o forales de las \
      provincias o territorios en que están vigentes, regirá el Código Civil como derecho \
      supletorio, en defecto del que lo sea en cada una de aquéllas según sus normas \
      especiales." }

/-- Civil Code, article 14.1, from 29 July 1974: the «vecindad civil» decides. -/
def cc14 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-14", version := "1974-07-29"
    language := "es"
    quote := "La sujeción al derecho civil común o al especial o foral se determina por la \
      vecindad civil." }

/-- Civil Code, article 14.1, in the wording of 7 November 1990. -/
def cc14now : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-14", version := "1990-11-07"
    language := "es"
    quote := "La sujeción al derecho civil común o al especial o foral se determina por la \
      vecindad civil." }

/-- Civil Code, article 16.1, rule 1.ª, from 29 July 1974: the personal law between Spain's civil
laws. -/
def cc16 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-16", version := "1974-07-29"
    language := "es"
    quote := "Será ley personal la determinada por la vecindad civil." }

/-- Civil Code, article 16.1, rule 1.ª, in the wording of 7 November 1990. -/
def cc16now : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-16", version := "1990-11-07"
    language := "es"
    quote := "Será ley personal la determinada por la vecindad civil." }

/-- Constitution, article 12: Spaniards come of age at eighteen. -/
def a12 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-12", version := "1978-12-29"
    language := "es"
    quote := "Los españoles son mayores de edad a los dieciocho años." }

/-- Constitution, second additional provision: the situations that the foral laws cover. -/
def da2 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-adicional-segunda"
    version := "1978-12-29", language := "es"
    quote := "La declaración de mayoría de edad contenida en el artículo 12 de esta Constitución \
      no perjudica las situaciones amparadas por los derechos forales en el ámbito del Derecho \
      privado." }

/-- Constitution, article 149.1.8ª: civil legislation, and the foral civil laws. -/
def a149 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-149", version := "1978-12-29"
    language := "es"
    quote := "Legislación civil, sin perjuicio de la conservación, modificación y desarrollo por \
      las Comunidades Autónomas de los derechos civiles, forales o especiales, allí donde \
      existan." }

/-- Civil Code, article 9.1, from 29 July 1974: a change of personal law keeps the majority reached
under the one before. -/
def cc9change : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-9", version := "1974-07-29"
    language := "es"
    quote := "El cambio de ley personal no afectará a la mayoría de edad adquirida de conformidad \
      con la ley personal anterior." }

/-- Civil Code, article 9.1, in the wording of 3 September 2021: the same words. -/
def cc9changeNow : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-9", version := "2021-09-03"
    language := "es"
    quote := "El cambio de ley personal no afectará a la mayoría de edad adquirida de conformidad \
      con la ley personal anterior." }

/-- Civil Code, article 9.9, from 29 July 1974: a dual nationality that Spanish law provides for. -/
def cc9dual : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-9", version := "1974-07-29"
    language := "es"
    quote := "A los efectos de este capítulo, respecto de las situaciones de doble nacionalidad \
      previstas en las leyes españolas se estará a lo que determinen los tratados internacionales, \
      y, si nada estableciesen, será preferida la nacionalidad coincidente con la última \
      residencia habitual y, en su defecto, la última adquirida." }

/-- Civil Code, article 9.9, in the wording of 3 September 2021: the same words. -/
def cc9dualNow : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-9", version := "2021-09-03"
    language := "es"
    quote := "A los efectos de este capítulo, respecto de las situaciones de doble nacionalidad \
      previstas en las leyes españolas se estará a lo que determinen los tratados internacionales, \
      y, si nada estableciesen, será preferida la nacionalidad coincidente con la última \
      residencia habitual y, en su defecto, la última adquirida." }

/-- Civil Code, article 9.9, from 29 July 1974: two nationalities or more, none of them Spanish. -/
def cc9several : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-9", version := "1974-07-29"
    language := "es"
    quote := "Si ostentare dos o más nacionalidades y ninguna de ellas fuera la española" }

/-- Civil Code, article 9.9, in the wording of 3 September 2021: they go to article 9.10. -/
def cc9severalNow : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-9", version := "2021-09-03"
    language := "es"
    quote := "Si ostentare dos o más nacionalidades y ninguna de ellas fuera la española, se \
      estará a lo que establece el apartado siguiente." }

/-- Civil Code, article 9.10, from 29 July 1974: no nationality, or an undetermined one. -/
def cc9stateless : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-9", version := "1974-07-29"
    language := "es"
    quote := "Se considerará como ley personal de los que carecieren de nacionalidad o la tuvieren \
      indeterminada, la ley del lugar de su residencia habitual." }

/-- Civil Code, article 9.10, in the wording of 3 September 2021: the same words. -/
def cc9statelessNow : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-9", version := "2021-09-03"
    language := "es"
    quote := "Se considerará como ley personal de los que carecieren de nacionalidad o la tuvieren \
      indeterminada, la ley del lugar de su residencia habitual." }

/-- Civil Code, article 32, until 14 November 1983: the restrictions of legal personality. -/
def cc32 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-32", version := "1889-08-16"
    language := "es"
    quote := "La menor edad, la demencia o imbecilidad, la sordomudez, la prodigalidad y la \
      interdicción civil no son más que restricciones de la personalidad jurídica." }

/-- Civil Code, article 200, until 14 November 1983: the insane, and the deaf-mute who cannot read
and write, are under a tutela. -/
def cc200 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-200", version := "1889-08-16"
    language := "es"
    quote := "Los locos o dementes, aunque tengan intervalos lúcidos, y los sordomudos que no \
      sepan leer y escribir." }

/-- Civil Code, article 200, until 14 November 1983: so are the prodigal. -/
def cc200prodigal : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-200", version := "1889-08-16"
    language := "es"
    quote := "Los que por sentencia firme hubiesen sido declarados pródigos." }

/-- Civil Code, article 200, until 14 November 1983: and those serving civil interdiction. -/
def cc200interdiction : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-200", version := "1889-08-16"
    language := "es"
    quote := "Los que estuviesen sufriendo la pena de interdicción civil." }

/-- Civil Code, article 213, until 14 November 1983: a tutor for a person of age, after a
declaration. -/
def cc213 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-213", version := "1889-08-16"
    language := "es"
    quote := "No se puede nombrar tutor a los locos, dementes y sordomudos mayores de edad, sin \
      que preceda la declaración de que son incapaces para administrar sus bienes." }

/-- Civil Code, article 278, from 17 November 1978 to 14 November 1983: when such a tutela ends. -/
def cc278 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-278", version := "1978-11-17"
    language := "es"
    quote := "Por haber cesado la causa que la motivó, cuando se trata de incapaces, sujetos a \
      interdicción o pródigos." }

/-- Civil Code, article 171, from 8 June 1981: a parental authority kept past majority. -/
def cc171 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-171", version := "1981-06-08"
    language := "es"
    quote := "La patria potestad sobre los hijos que hubieren sido incapacitados por deficiencias \
      o anomalías psíquicas o por sordomudez, quedará prorrogada por ministerio de la Ley al \
      llegar aquéllos a la mayor edad." }

/-- Civil Code, article 171, from 8 June 1981: when it ends. -/
def cc171end : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-171", version := "1981-06-08"
    language := "es"
    quote := "Por haberse declarado la cesación de la incapacidad." }

/-- Civil Code, article 171, from 15 November 1983: the same, for every incapacitated child. -/
def cc171reformed : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-171", version := "1983-11-15"
    language := "es"
    quote := "La patria potestad sobre los hijos que hubieran sido incapacitados quedará \
      prorrogada, por ministerio de la Ley, al llegar aquéllos a la mayor edad." }

/-- Civil Code, article 222, from 15 November 1983: the incapacitated are under a tutela. -/
def cc222 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-222", version := "1983-11-15"
    language := "es"
    quote := "Los incapacitados, cuando la sentencia lo haya establecido." }

/-- Civil Code, article 276, from 15 November 1983: a minor's tutela does not end at eighteen after
an incapacitation. -/
def cc276 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-276", version := "1983-11-15"
    language := "es"
    quote := "Cuando el menor de edad cumple los dieciocho años, a menos que con anterioridad \
      hubiera sido judicialmente incapacitado." }

/-- Civil Code, article 278, from 15 November 1983: the tutor goes on, as the judgment says. -/
def cc278reformed : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-278", version := "1983-11-15"
    language := "es"
    quote := "Continuará el tutor en el ejercicio de su cargo si el menor sujeto a tutela hubiese \
      sido incapacitado antes de la mayoría de edad, conforme a lo dispuesto en la sentencia de \
      incapacitación." }

/-- Civil Code, article 286, from 15 November 1983: the prodigal are under a curatela. -/
def cc286 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-286", version := "1983-11-15"
    language := "es"
    quote := "Los declarados pródigos." }

/-- Civil Code, article 289, from 15 November 1983: the curatela of the incapacitated. -/
def cc289 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-289", version := "1983-11-15"
    language := "es"
    quote := "La curatela de los incapacitados tendrá por objeto la asistencia del curador para \
      aquellos actos que expresamente imponga la sentencia que la haya establecido." }

/-- Civil Code, article 250, from 3 September 2021: the measures of support. -/
def cc250 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-250", version := "2021-09-03"
    language := "es"
    quote := "Las medidas de apoyo para el ejercicio de la capacidad jurídica de las personas que \
      lo precisen son, además de las de naturaleza voluntaria, la guarda de hecho, la curatela y \
      el defensor judicial." }

/-- Civil Code, article 250, from 3 September 2021: what they do. -/
def cc250function : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-250", version := "2021-09-03"
    language := "es"
    quote := "La función de las medidas de apoyo consistirá en asistir a la persona con \
      discapacidad en el ejercicio de su capacidad jurídica en los ámbitos en los que sea preciso, \
      respetando su voluntad, deseos y preferencias." }

/-- Civil Code, article 254, from 3 September 2021: a measure set for when minority ends. -/
def cc254 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-254", version := "2021-09-03"
    language := "es"
    quote := "Cuando se prevea razonablemente en los dos años anteriores a la mayoría de edad que \
      un menor sujeto a patria potestad o a tutela pueda, después de alcanzada aquella, precisar \
      de apoyo en el ejercicio de su capacidad jurídica, la autoridad judicial podrá acordar, a \
      petición del menor, de los progenitores, del tutor o del Ministerio Fiscal, si lo estima \
      necesario, la procedencia de la adopción de la medida de apoyo que corresponda para cuando \
      concluya la minoría de edad." }

/-- Civil Code, article 269, from 3 September 2021: the acts in which a curator assists. -/
def cc269 : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-269", version := "2021-09-03"
    language := "es"
    quote := "La autoridad judicial determinará los actos para los que la persona requiere \
      asistencia del curador en el ejercicio de su capacidad jurídica atendiendo a sus concretas \
      necesidades de apoyo." }

/-- Civil Code, article 269, from 3 September 2021: the acts in which a curator represents them. -/
def cc269representation : Cite :=
  { source := "ES", provision := "boe-a-1889-4763/articulo-269", version := "2021-09-03"
    language := "es"
    quote := "Sólo en los casos excepcionales en los que resulte imprescindible por las \
      circunstancias de la persona con discapacidad, la autoridad judicial determinará en \
      resolución motivada los actos concretos en los que el curador habrá de asumir la \
      representación de la persona con discapacidad." }

/-- Eighteen years. -/
def eighteen : Answer := { age := { years := 18 } }

/-- The foral and special civil laws are not in the mirror. -/
def foralGap : Blocker :=
  .gap "the foral and special civil laws, which the text mirror does not hold: whether the \
    person's own civil law sets another age, failing which article 13.2 of the Civil Code applies \
    the Code's"

/-- The person's nationality decides whose law sets the age. -/
def nationality : Blocker :=
  .fact "the person's nationality, whose law article 9.1 of the Civil Code makes govern their \
    capacity"

/-- The personal law under which the person came of age, whose majority article 9.1 keeps. -/
def previous : Blocker :=
  .fact "the personal law under which the person came of age, before the one they have now, and \
    the age that it set: article 9.1 of the Civil Code keeps the majority reached under it"

/-- The treaties on dual nationality are not in the mirror. -/
def treaties : Blocker :=
  .gap "the treaties on dual nationality, which the text mirror does not hold, by which article \
    9.9 of the Civil Code first decides which nationality of a dual national counts"

/-- Where no treaty decides, the last habitual residence, or the nationality acquired last. -/
def lastResidence : Blocker :=
  .fact "the dual national's last habitual residence, or failing it the nationality they acquired \
    last, by which article 9.9 of the Civil Code chooses where no treaty decides, and the law of \
    the nationality it chooses"

/-- The habitual residence decides the personal law. -/
def residence : Blocker :=
  .fact "the place of the person's habitual residence, whose law article 9.10 of the Civil Code \
    makes their personal law"

/-- Until 14 November 1983: full capacity waits for the cause of the tutela to end. -/
def restriction : Blocker :=
  .human cc278 "Por haber cesado la causa que la motivó"
    "A person who reaches eighteen in a state other than minority that article 32 of the Civil \
    Code makes a restriction of legal personality does not come of age with full capacity while \
    the state lasts. Article 200 puts the insane, the deaf-mute who cannot read and write, the \
    prodigal and those serving civil interdiction under a tutela, which article 278 ends when its \
    cause ends, at whatever age that happens, if it does. An age cannot hold that answer, and \
    Core has no kind for an answer the text gives and a cell cannot write, so `human` stands in \
    for it."

/-- From 15 November 1983 to 2 September 2021: the judgment sets what the person may do. -/
def incapacitation : Blocker :=
  .human cc278reformed "conforme a lo dispuesto en la sentencia de incapacitación"
    "A person whom a court incapacitated before they came of age stays, at eighteen, under the \
    tutela or the parental authority that the law keeps, as the judgment of incapacitation says \
    (articles 171, 276 and 278), or under a curatela for the acts that the judgment names \
    (article 289); a person declared a prodigal stays under a curatela (article 286). Their \
    capacity is what the judgment leaves them, until a court ends the incapacitation, at whatever \
    age, if it does. An age cannot hold that answer, and Core has no kind for an answer the text \
    gives and a cell cannot write, so `human` stands in for it."

/-- From 3 September 2021: whether a person with a measure of support comes of age in full. -/
def support : Blocker :=
  .human cc250function "en los ámbitos en los que sea preciso"
    "A person who reaches eighteen with a measure of support is assisted in the exercise of their \
    legal capacity where they need it (article 250). A court names the acts in which a curator \
    assists them, and in exceptional cases those in which the curator represents them (article \
    269). The text does not say whether such a person comes of age with full capacity to act in \
    law on their own, which article 246 gives the person of age save the exceptions that the Code \
    sets in special cases."

/-- Before the Constitution: a Spaniard under a foral or special civil law. -/
def foralCode : Exception Local Answer :=
  { name := "foral"
    summary := "A Spaniard whose «vecindad civil» puts them under a foral or special civil law."
    basis := [cc13, cc14, cc16]
    applies := fun _ l => l.standing == .foral
    outcome := fun _ _ => .undetermined [foralGap] }

/-- Since the Constitution: a Spaniard under a foral or special civil law. -/
def foralConstitution : Exception Local Answer :=
  { name := "foral"
    summary := "A Spaniard whose «vecindad civil» puts them under a foral or special civil law."
    basis := [da2, a149, cc13, cc14, cc16]
    applies := fun _ l => l.standing == .foral
    outcome := fun _ _ => .undetermined [foralGap] }

/-- Since 3 September 2021: a Spaniard under a foral or special civil law. -/
def foralNow : Exception Local Answer :=
  { name := "foral"
    summary := "A Spaniard whose «vecindad civil» puts them under a foral or special civil law."
    basis := [da2, a149, cc13, cc14now, cc16now]
    applies := fun _ l => l.standing == .foral
    outcome := fun _ _ => .undetermined [foralGap] }

/-- Until 2 September 2021: a person who is not a Spaniard. -/
def foreignBefore : Exception Local Answer :=
  { name := "foreigner"
    summary := "A person who is not a Spaniard."
    basis := [cc9]
    applies := fun _ l => l.standing == .foreigner
    outcome := fun _ _ => .undetermined [nationality] }

/-- Since 3 September 2021: a person who is not a Spaniard. -/
def foreignNow : Exception Local Answer :=
  { name := "foreigner"
    summary := "A person who is not a Spaniard."
    basis := [cc9now]
    applies := fun _ l => l.standing == .foreigner
    outcome := fun _ _ => .undetermined [nationality] }

/-- Until 2 September 2021: a person who came of age under an earlier personal law. -/
def changedBefore : Exception Local Answer :=
  { name := "changed"
    summary := "A person who came of age under the personal law they had before the one they \
      have now."
    basis := [cc9, cc9change]
    applies := fun _ l => l.standing == .changed
    outcome := fun _ _ => .undetermined [previous] }

/-- Since 3 September 2021: a person who came of age under an earlier personal law. -/
def changedNow : Exception Local Answer :=
  { name := "changed"
    summary := "A person who came of age under the personal law they had before the one they \
      have now."
    basis := [cc9now, cc9changeNow]
    applies := fun _ l => l.standing == .changed
    outcome := fun _ _ => .undetermined [previous] }

/-- Until 2 September 2021: a Spaniard with a dual nationality that Spanish law provides for. -/
def dualBefore : Exception Local Answer :=
  { name := "dual"
    summary := "A Spaniard with another nationality, in a case of dual nationality that Spanish \
      law provides for."
    basis := [cc9, cc9dual]
    applies := fun _ l => l.standing == .dual
    outcome := fun _ _ => .undetermined [treaties, lastResidence] }

/-- Since 3 September 2021: a Spaniard with a dual nationality that Spanish law provides for. -/
def dualNow : Exception Local Answer :=
  { name := "dual"
    summary := "A Spaniard with another nationality, in a case of dual nationality that Spanish \
      law provides for."
    basis := [cc9now, cc9dualNow]
    applies := fun _ l => l.standing == .dual
    outcome := fun _ _ => .undetermined [treaties, lastResidence] }

/-- Until 2 September 2021: a person with two nationalities or more, none of them Spanish. -/
def severalBefore : Exception Local Answer :=
  { name := "several"
    summary := "A person with two nationalities or more, none of them Spanish."
    basis := [cc9several, cc9stateless]
    applies := fun _ l => l.standing == .several
    outcome := fun _ _ => .undetermined [residence] }

/-- Since 3 September 2021: a person with two nationalities or more, none of them Spanish. -/
def severalNow : Exception Local Answer :=
  { name := "several"
    summary := "A person with two nationalities or more, none of them Spanish."
    basis := [cc9severalNow, cc9statelessNow]
    applies := fun _ l => l.standing == .several
    outcome := fun _ _ => .undetermined [residence] }

/-- Until 2 September 2021: a person with no nationality, or an undetermined one. -/
def statelessBefore : Exception Local Answer :=
  { name := "stateless"
    summary := "A person with no nationality, or with one that is undetermined."
    basis := [cc9stateless]
    applies := fun _ l => l.standing == .stateless
    outcome := fun _ _ => .undetermined [residence] }

/-- Since 3 September 2021: a person with no nationality, or an undetermined one. -/
def statelessNow : Exception Local Answer :=
  { name := "stateless"
    summary := "A person with no nationality, or with one that is undetermined."
    basis := [cc9statelessNow]
    applies := fun _ l => l.standing == .stateless
    outcome := fun _ _ => .undetermined [residence] }

/-- Until 7 June 1981: a person who comes of age in a state that restricts legal personality. -/
def wardCode : Exception Local Answer :=
  { name := "ward"
    summary := "A Spaniard under the common civil law who comes of age in a state other than \
      minority that the Code makes a restriction of legal personality."
    basis := [cc32, cc200, cc200prodigal, cc200interdiction, cc213, cc278]
    applies := fun _ l => l.standing == .ward
    outcome := fun _ _ => .undetermined [restriction] }

/-- From 8 June 1981 to 14 November 1983: the same, and a parental authority kept past majority. -/
def wardParents : Exception Local Answer :=
  { name := "ward"
    summary := "A Spaniard under the common civil law who comes of age in a state other than \
      minority that the Code makes a restriction of legal personality."
    basis := [cc32, cc200, cc200prodigal, cc200interdiction, cc213, cc278, cc171, cc171end]
    applies := fun _ l => l.standing == .ward
    outcome := fun _ _ => .undetermined [restriction] }

/-- From 15 November 1983 to 2 September 2021: a person incapacitated before they came of age. -/
def wardIncapacitated : Exception Local Answer :=
  { name := "ward"
    summary := "A Spaniard under the common civil law whom a court incapacitated, or declared a \
      prodigal, before they came of age."
    basis := [cc171reformed, cc222, cc276, cc278reformed, cc286, cc289]
    applies := fun _ l => l.standing == .ward
    outcome := fun _ _ => .undetermined [incapacitation] }

/-- Since 3 September 2021: a person who comes of age with a measure of support. -/
def wardSupport : Exception Local Answer :=
  { name := "ward"
    summary := "A Spaniard under the common civil law who comes of age with a measure of support \
      for the exercise of their legal capacity."
    basis := [cc246, cc250, cc250function, cc254, cc269, cc269representation]
    applies := fun _ l => l.standing == .ward
    outcome := fun _ _ => .undetermined [support] }

/-- The Code alone, before the Constitution. -/
def since1978code : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 11, day := 17 },
                 stop := some { year := 1978, month := 12, day := 28 } }
    general :=
      { name := "common-civil-law"
        summary := "A Spaniard under the common civil law."
        basis := [cc320, cc320capacity]
        outcome := fun _ _ => .determined eighteen [cc320, cc320capacity] }
    exceptions :=
      [changedBefore, foreignBefore, severalBefore, statelessBefore, dualBefore, foralCode,
        wardCode] }

/-- The Constitution and article 320 of the Code. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1981, month := 6, day := 7 } }
    general :=
      { name := "common-civil-law"
        summary := "A Spaniard under the common civil law."
        basis := [a12, cc320, cc320capacity]
        outcome := fun _ _ => .determined eighteen [a12, cc320, cc320capacity] }
    exceptions :=
      [changedBefore, foreignBefore, severalBefore, statelessBefore, dualBefore,
        foralConstitution, wardCode] }

/-- The Constitution and article 315 of the Code, before the reform of the tutela. -/
def since1981 : Rule Local Answer :=
  { inForce := { start := { year := 1981, month := 6, day := 8 },
                 stop := some { year := 1983, month := 11, day := 14 } }
    general :=
      { name := "common-civil-law"
        summary := "A Spaniard under the common civil law."
        basis := [a12, cc315, cc322]
        outcome := fun _ _ => .determined eighteen [a12, cc315, cc322] }
    exceptions :=
      [changedBefore, foreignBefore, severalBefore, statelessBefore, dualBefore,
        foralConstitution, wardParents] }

/-- The Constitution and article 315 of the Code, after the reform of the tutela. -/
def since1983 : Rule Local Answer :=
  { inForce := { start := { year := 1983, month := 11, day := 15 },
                 stop := some { year := 2021, month := 9, day := 2 } }
    general :=
      { name := "common-civil-law"
        summary := "A Spaniard under the common civil law."
        basis := [a12, cc315, cc322]
        outcome := fun _ _ => .determined eighteen [a12, cc315, cc322] }
    exceptions :=
      [changedBefore, foreignBefore, severalBefore, statelessBefore, dualBefore,
        foralConstitution, wardIncapacitated] }

/-- The Constitution and article 240 of the Code. -/
def since2021 : Rule Local Answer :=
  { inForce := { start := { year := 2021, month := 9, day := 3 } }
    general :=
      { name := "common-civil-law"
        summary := "A Spaniard under the common civil law."
        basis := [a12, cc240, cc246]
        outcome := fun _ _ => .determined eighteen [a12, cc240, cc246] }
    exceptions :=
      [changedNow, foreignNow, severalNow, statelessNow, dualNow, foralNow, wardSupport] }

/-- Spain's age-of-majority cell. The standard person is a Spaniard under the common civil law. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 11, day := 17 } }
    Local := Local
    fromStandard := fun _ _ => { standing := .common }
    versions := [since1978code, since1978, since1981, since1983, since2021] }

end OWL.World.ES.Cells.CivicAgeOfMajority
