import OWL.World.ES.Cells.CivicDirectDemocracy.Local

/-!
# Spain's direct democracy: the encoding

Article 87.3 of the Constitution lets voters propose a law to the Cortes Generales with at least
500,000 signatures, outside the matters it names, and leaves the forms and requirements of this
popular initiative to an organic law. Until the Organic Law 3/1984, from 16 April 1984, the
device is left to the Cortes Generales. From then a proposal with the signatures goes to the
Government, for its view on taking it into consideration, and to the plenary of the Congreso de
los Diputados, which votes on whether to take it into consideration, and from 28 May 2006 the
Congress must put it on the plenary's agenda within six months. Article 79 gives the vote its
majority and its quorum. A proposal that would raise the budget's credits or
lower its revenue needs the Government's consent first, under article 134.6 and the Congress's
Standing Orders. Where the Bureau of the Congress finds a «causa mayor», article 7.3 of the Organic
Law extends the period to gather the signatures by three months. No text lets voters call a vote
of the voters:
under article 92 the King calls a consultative referendum on the proposal of the President of
the Government, with the Congress's authorisation, and article 166 leaves an amendment of the
Constitution to the initiatives of article 87.1 and 87.2. Article 168 sends a total revision of
the Constitution, and a partial one that touches the parts it names, to a referendum.
-/

namespace OWL.World.ES.Cells.CivicDirectDemocracy

open OWL OWL.Topics.Civic.DirectDemocracy.V1

/-- Constitution, article 87.3, first sentence: the popular initiative, left to an organic
law. -/
def c87law : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-87", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica regulará las formas de ejercicio y requisitos de la iniciativa \
      popular para la presentación de proposiciones de ley." }

/-- Constitution, article 87.3, second sentence: at least 500,000 signatures. -/
def c87signatures : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-87", version := "1978-12-29"
    language := "es"
    quote := "En todo caso se exigirán no menos de 500.000 firmas acreditadas." }

/-- Constitution, article 87.3, third sentence: the matters on which the initiative may not be
used. -/
def c87excluded : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-87", version := "1978-12-29"
    language := "es"
    quote := "No procederá dicha iniciativa en materias propias de ley orgánica, tributarias o de \
      carácter internacional, ni en lo relativo a la prerrogativa de gracia." }

/-- Constitution, article 92.2: the King calls a consultative referendum, on the President's
proposal and with the Congress's authorisation. -/
def c92 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-92", version := "1978-12-29"
    language := "es"
    quote := "El referéndum será convocado por el Rey, mediante propuesta del Presidente del \
      Gobierno, previamente autorizada por el Congreso de los Diputados." }

/-- Constitution, article 166: an amendment is proposed only as article 87.1 and 87.2 say. -/
def c166 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-166", version := "1978-12-29"
    language := "es"
    quote := "La iniciativa de reforma constitucional se ejercerá en los términos previstos en \
      los apartados 1 y 2 del artículo 87." }

/-- Constitution, article 168.1: a total revision, or a partial one that touches the parts it
names. -/
def c168revision : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-168", version := "1978-12-29"
    language := "es"
    quote := "Cuando se propusiere la revisión total de la Constitución o una parcial que afecte \
      al Título preliminar, al Capítulo segundo, Sección primera del Título I, o al Título II" }

/-- Constitution, article 168.3: the referendum that ratifies it. -/
def c168referendum : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-168", version := "1978-12-29"
    language := "es"
    quote := "Aprobada la reforma por las Cortes Generales, será sometida a referéndum para su \
      ratificación." }

/-- Constitution, article 79.1: the quorum. -/
def c79quorum : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-79", version := "1978-12-29"
    language := "es"
    quote := "Para adoptar acuerdos, las Cámaras deben estar reunidas reglamentariamente y con \
      asistencia de la mayoría de sus miembros." }

/-- Constitution, article 79.2: the majority. -/
def c79majority : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-79", version := "1978-12-29"
    language := "es"
    quote := "Dichos acuerdos, para ser válidos, deberán ser aprobados por la mayoría de los \
      miembros presentes" }

/-- Constitution, article 81.1: the laws that are organic. -/
def c81 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-81", version := "1978-12-29"
    language := "es"
    quote := "Son leyes orgánicas las relativas al desarrollo de los derechos fundamentales y de \
      las libertades públicas, las que aprueben los Estatutos de Autonomía y el régimen electoral \
      general y las demás previstas en la Constitución." }

/-- Constitution, article 8.2: the bases of the military organisation. -/
def c8 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-8", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica regulará las bases de la organización militar conforme a los \
      principios de la presente Constitución." }

/-- Constitution, article 54: the Defensor del Pueblo. -/
def c54 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-54", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica regulará la institución del Defensor del Pueblo" }

/-- Constitution, article 55.2: the suspension of rights for persons named, in investigations
of armed bands or terrorists. -/
def c55 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-55", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica podrá determinar la forma y los casos en los que, de forma \
      individual y con la necesaria intervención judicial y el adecuado control parlamentario, \
      los derechos reconocidos en los artículos 17, apartado 2, y 18, apartados 2 y 3, pueden \
      ser suspendidos para personas determinadas" }

/-- Constitution, article 57.5: abdications, renunciations and doubts in the order of
succession to the Crown. -/
def c57 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-57", version := "1978-12-29"
    language := "es"
    quote := "Las abdicaciones y renuncias y cualquier duda de hecho o de derecho que ocurra en el \
      orden de sucesión a la Corona se resolverán por una ley orgánica." }

/-- Constitution, article 69.2: the election of the Senators of each province. -/
def c69 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-69", version := "1978-12-29"
    language := "es"
    quote := "En cada provincia se elegirán cuatro Senadores por sufragio universal, libre, \
      igual, directo y secreto por los votantes de cada una de ellas, en los términos que señale \
      una ley orgánica." }

/-- Constitution, article 92.3: the kinds of referendum. -/
def c92kinds : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-92", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica regulará las condiciones y el procedimiento de las distintas \
      modalidades de referéndum previstas en esta Constitución." }

/-- Constitution, article 93: the treaties that confer powers on an international
organisation. -/
def c93 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-93", version := "1978-12-29"
    language := "es"
    quote := "Mediante ley orgánica se podrá autorizar la celebración de tratados por los que se \
      atribuya a una organización o institución internacional el ejercicio de competencias \
      derivadas de la Constitución." }

/-- Constitution, article 104.2: the security forces. -/
def c104 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-104", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica determinará las funciones, principios básicos de actuación y \
      estatutos de las Fuerzas y Cuerpos de seguridad." }

/-- Constitution, article 107: the Consejo de Estado. -/
def c107 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-107", version := "1978-12-29"
    language := "es"
    quote := "El Consejo de Estado es el supremo órgano consultivo del Gobierno. Una ley orgánica \
      regulará su composición y competencia." }

/-- Constitution, article 116.1: the states of alarm, exception and siege. -/
def c116 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-116", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica regulará los estados de alarma, de excepción y de sitio, y las \
      competencias y limitaciones correspondientes." }

/-- Constitution, article 122.1: the courts and the judges. -/
def c122 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-122", version := "1978-12-29"
    language := "es"
    quote := "La ley orgánica del poder judicial determinará la constitución, funcionamiento y \
      gobierno de los Juzgados y Tribunales" }

/-- Constitution, article 131.1: the planning of the general economic activity. -/
def c131 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-131", version := "1978-12-29"
    language := "es"
    quote := "El Estado, mediante ley, podrá planificar la actividad económica general" }

/-- Constitution, article 134.1: the General State Budget. -/
def c134 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-134", version := "1978-12-29"
    language := "es"
    quote := "Corresponde al Gobierno la elaboración de los Presupuestos Generales del Estado y a \
      las Cortes Generales, su examen, enmienda y aprobación." }

/-- Constitution, article 134.6: a proposal that would raise the credits or lower the budget's
revenue needs the Government's consent. -/
def c134consent : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-134", version := "1978-12-29"
    language := "es"
    quote := "Toda proposición o enmienda que suponga aumento de los créditos o disminución de los \
      ingresos presupuestarios requerirá la conformidad del Gobierno para su tramitación." }

/-- Constitution, article 136.4: the Tribunal de Cuentas. -/
def c136 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-136", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica regulará la composición, organización y funciones del Tribunal de \
      Cuentas." }

/-- Constitution, article 141.1: the limits of the provinces. -/
def c141 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-141", version := "1978-12-29"
    language := "es"
    quote := "Cualquier alteración de los límites provinciales habrá de ser aprobada por las \
      Cortes Generales mediante ley orgánica." }

/-- Constitution, article 144: the Cortes Generales' powers over the forming of Autonomous
Communities. -/
def c144 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-144", version := "1978-12-29"
    language := "es"
    quote := "Las Cortes Generales, mediante ley orgánica, podrán, por motivos de interés \
      nacional:" }

/-- Constitution, article 147.3: the amendment of the Statutes of Autonomy. -/
def c147 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-147", version := "1978-12-29"
    language := "es"
    quote := "La reforma de los Estatutos se ajustará al procedimiento establecido en los mismos y \
      requerirá, en todo caso, la aprobación por las Cortes Generales, mediante ley orgánica." }

/-- Constitution, article 148.1 22.ª: the Autonomous Communities' powers over the local
police. -/
def c148 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-148", version := "1978-12-29"
    language := "es"
    quote := "La coordinación y demás facultades en relación con las policías locales en los \
      términos que establezca una ley orgánica." }

/-- Constitution, article 149.1 29.ª: the police of the Autonomous Communities. -/
def c149 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-149", version := "1978-12-29"
    language := "es"
    quote := "Seguridad pública, sin perjuicio de la posibilidad de creación de policías por las \
      Comunidades Autónomas en la forma que se establezca en los respectivos Estatutos en el \
      marco de lo que disponga una ley orgánica." }

/-- Constitution, article 150.2: the transfer or delegation of the State's powers to the
Autonomous Communities. -/
def c150 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-150", version := "1978-12-29"
    language := "es"
    quote := "El Estado podrá transferir o delegar en las Comunidades Autónomas, mediante ley \
      orgánica, facultades correspondientes a materia de titularidad estatal" }

/-- Constitution, article 151.1: the referendum that ratifies the initiative of the process of
autonomy. -/
def c151 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-151", version := "1978-12-29"
    language := "es"
    quote := "dicha iniciativa sea ratificada mediante referéndum por el voto afirmativo de la \
      mayoría absoluta de los electores de cada provincia en los términos que establezca una ley \
      orgánica." }

/-- Constitution, article 152.1: the Tribunal Superior de Justicia of an Autonomous
Community. -/
def c152 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-152", version := "1978-12-29"
    language := "es"
    quote := "Todo ello de conformidad con lo previsto en la ley orgánica del poder judicial y \
      dentro de la unidad e independencia de éste." }

/-- Constitution, article 157.3: the financial powers of the Autonomous Communities. -/
def c157 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-157", version := "1978-12-29"
    language := "es"
    quote := "Mediante ley orgánica podrá regularse el ejercicio de las competencias financieras \
      enumeradas en el precedente apartado 1" }

/-- Constitution, article 161.1 d): the Constitutional Court's other matters. -/
def c161 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-161", version := "1978-12-29"
    language := "es"
    quote := "De las demás materias que le atribuyan la Constitución o las leyes orgánicas." }

/-- Constitution, article 162.2: who may bring the other proceedings before the Constitutional
Court. -/
def c162 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-162", version := "1978-12-29"
    language := "es"
    quote := "En los demás casos, la ley orgánica determinará las personas y órganos \
      legitimados." }

/-- Constitution, article 165: the Constitutional Court. -/
def c165 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-165", version := "1978-12-29"
    language := "es"
    quote := "Una ley orgánica regulará el funcionamiento del Tribunal Constitucional, el \
      estatuto de sus miembros, el procedimiento ante el mismo y las condiciones para el \
      ejercicio de las acciones." }

/-- Constitution, fourth additional provision: the Audiencias Territoriales of an Autonomous
Community. -/
def cda4 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-adicional-cuarta"
    version := "1978-12-29", language := "es"
    quote := "los Estatutos de Autonomía respectivos podrán mantener las existentes, distribuyendo \
      las competencias entre ellas, siempre de conformidad con lo previsto en la ley orgánica del \
      poder judicial" }

/-- Constitution, fifth transitional provision: Ceuta and Melilla as Autonomous
Communities. -/
def cdt5 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/disposicion-transitoria-quinta"
    version := "1978-12-29", language := "es"
    quote := "Las ciudades de Ceuta y Melilla podrán constituirse en Comunidades Autónomas si así \
      lo deciden sus respectivos Ayuntamientos, mediante acuerdo adoptado por la mayoría absoluta \
      de sus miembros y así lo autorizan las Cortes Generales, mediante una ley orgánica" }

/-- Organic Law 3/1984, article 2: the matters excluded from the popular initiative. -/
def l2 : Cite :=
  { source := "ES", provision := "boe-a-1984-7249/articulo-2", version := "1984-04-16"
    language := "es"
    quote := "Están excluidas de la iniciativa legislativa popular las siguientes materias: 1. Las \
      que, según la Constitución, son propias de Leyes Orgánicas. 2. Las de naturaleza \
      tributaria. 3. Las de carácter internacional. 4. Las referentes a la prerrogativa de \
      gracia. 5. Las mencionadas en los artículos 131 y 134.1 de la Constitución." }

/-- Organic Law 3/1984, article 3.1, as first worded: at least 500,000 voters. -/
def l3y1984 : Cite :=
  { source := "ES", provision := "boe-a-1984-7249/articulo-3", version := "1984-04-16"
    language := "es"
    quote := "La iniciativa popular se ejerce mediante la presentación de proposiciones de Ley \
      suscritas por las firmas de, al menos, 500.000 electores" }

/-- Organic Law 3/1984, article 3.1, from 28 May 2006: at least 500,000 voters. -/
def l3y2006 : Cite :=
  { source := "ES", provision := "boe-a-1984-7249/articulo-3", version := "2006-05-28"
    language := "es"
    quote := "La iniciativa popular se ejerce mediante la presentación de proposiciones de Ley \
      suscritas por las firmas de, al menos, 500.000 electores" }

/-- Organic Law 3/1984, article 7.3, as first worded: six months to gather the signatures. -/
def l7y1984 : Cite :=
  { source := "ES", provision := "boe-a-1984-7249/articulo-7", version := "1984-04-16"
    language := "es"
    quote := "El procedimiento de recogida de firmas deberá finalizar con la entrega a las Juntas \
      Electorales Provinciales de las firmas recogidas, en el plazo de seis meses a contar desde \
      la notificación a que se refiere el apartado anterior." }

/-- Organic Law 3/1984, article 7.3, from 28 May 2006: nine months to gather the signatures. -/
def l7y2006 : Cite :=
  { source := "ES", provision := "boe-a-1984-7249/articulo-7", version := "2006-05-28"
    language := "es"
    quote := "El procedimiento de recogida de firmas deberá finalizar con la entrega a la Junta \
      Electoral Central de las firmas recogidas, en el plazo de nueve meses a contar desde la \
      notificación a que se refiere el apartado anterior." }

/-- Organic Law 3/1984, article 7.3, as first worded: the Bureau of the Congress may extend the
period by three months. -/
def l7y1984extension : Cite :=
  { source := "ES", provision := "boe-a-1984-7249/articulo-7", version := "1984-04-16"
    language := "es"
    quote := "Este plazo podrá ser prorrogado por tres meses cuando concurra causa mayor apreciada \
      por la Mesa del Congreso." }

/-- Organic Law 3/1984, article 7.3, from 28 May 2006: the Bureau of the Congress may extend the
period by three months. -/
def l7y2006extension : Cite :=
  { source := "ES", provision := "boe-a-1984-7249/articulo-7", version := "2006-05-28"
    language := "es"
    quote := "Este plazo podrá ser prorrogado por tres meses cuando concurra una causa mayor \
      apreciada por la Mesa del Congreso." }

/-- Organic Law 3/1984, article 13.1, as first worded: the proposal may go on the plenary's
agenda. -/
def l13y1984 : Cite :=
  { source := "ES", provision := "boe-a-1984-7249/articulo-13", version := "1984-04-16"
    language := "es"
    quote := "la Mesa ordenará la publicación de la proposición que quedará en condiciones de ser \
      incluida en el orden del día del Pleno para su toma en consideración." }

/-- Organic Law 3/1984, article 13.1, from 28 May 2006: the proposal must go on the plenary's
agenda within six months. -/
def l13y2006 : Cite :=
  { source := "ES", provision := "boe-a-1984-7249/articulo-13", version := "2006-05-28"
    language := "es"
    quote := "la Mesa ordenará la publicación de la Proposición, que deberá ser incluida en el \
      orden del día del Pleno en el plazo máximo de seis meses para su toma en consideración." }

/-- The Congress's Standing Orders, article 126.5: the plenary's vote on taking a proposal into
consideration. -/
def r126 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-126", version := "1982-02-24"
    language := "es"
    quote := "preguntará si la Cámara toma o no en consideración la proposición de ley de que se \
      trate." }

/-- The Congress's Standing Orders, article 126.2: the proposal goes to the Government, for its
view on taking it into consideration, and for its consent where it would raise the credits or
lower the budget's revenue. -/
def r126consent : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-126", version := "1982-02-24"
    language := "es"
    quote := "Ejercitada la iniciativa, la Mesa del Congreso ordenará la publicación de la \
      proposición de ley y su remisión al Gobierno para que manifieste su criterio respecto a la \
      toma en consideración, así como su conformidad o no a la tramitación si implicara aumento \
      de los créditos o disminución de los ingresos presupuestarios." }

/-- The Congress's Standing Orders, article 126.2: every proposal goes to the Government, for its
view on taking it into consideration. -/
def r126criterion : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-126", version := "1982-02-24"
    language := "es"
    quote := "su remisión al Gobierno para que manifieste su criterio respecto a la toma en \
      consideración" }

/-- The Congress's Standing Orders, article 126.3: after thirty days without an express refusal,
the proposal can go on the plenary's agenda. -/
def r126silence : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-126", version := "1982-02-24"
    language := "es"
    quote := "Transcurridos treinta días sin que el Gobierno hubiera negado expresamente su \
      conformidad a la tramitación, la proposición de ley quedará en condiciones de ser incluida \
      en el orden del día del Pleno para su toma en consideración." }

/-- The Congress's Standing Orders, article 127: a proposal of popular initiative follows
article 126. -/
def r127 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-127", version := "1982-02-24"
    language := "es"
    quote := "Las proposiciones de ley de las Comunidades Autónomas y las de iniciativa popular \
      serán examinadas por la Mesa del Congreso a efectos de verificar el cumplimiento de los \
      requisitos legalmente establecidos. Si los cumplen, su tramitación se ajustará a lo \
      previsto en el artículo anterior" }

/-- Where the law was searched for a way for voters to force a vote of the voters, and for
what. -/
abbrev searches : List String :=
  ["text mirror, ES at b09dbad, the 29 norms, every provision and wording: referéndum, \
    referendum, consulta popular, consultas populares",
   "text mirror, ES at b09dbad, the 29 norms, every provision and wording: iniciativa popular, \
    iniciativa legislativa popular, iniciativas legislativas populares, firmas"]

/-- More than half of the members present. -/
def majorityOfPresent : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }

/-- More than half of all the members, present. -/
def majorityOfAllMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- The matters on which the popular initiative may not be used: those of an organic law, read
through to the matters each article of the Constitution leaves to one, and those article 87.3,
article 166 and article 2 of the Organic Law 3/1984 name. -/
def excluded : Outcome (List Matter) :=
  .determined
    [.rights, .regions, .elections, .defence, .institutions, .courts, .treaties,
      .other "la iniciativa popular", .other "las distintas modalidades de referéndum",
      .other "las Fuerzas y Cuerpos de seguridad",
      .other "los estados de alarma, de excepción y de sitio", .tax,
      .other "de carácter internacional", .amnesty, .budget,
      .other "planificar la actividad económica general", .constitution .anyPart]
    [c87excluded, c81, c8, c54, c55, c57, c69, c87law, c92kinds, c93, c104, c107, c116, c122,
      c136, c141, c144, c147, c148, c149, c150, c151, c152, c157, c161, c162, c165, cda4, cdt5,
      c166, l2, c131, c134]

/-- The amendments that go to the voters: a total revision, and a partial one that touches the
parts article 168.1 names. -/
def mandatory : Outcome (List Matter) :=
  .determined
    [.constitution .whole, .constitution (.part "Título preliminar"),
      .constitution (.part "Capítulo segundo, Sección primera del Título I"),
      .constitution (.part "Título II")]
    [c168revision, c168referendum]

/-- Before the Organic Law 3/1984: the popular initiative is left to the Cortes Generales. -/
def since1978 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1978, month := 12, day := 29 }
        stop := some { year := 1984, month := 4, day := 15 } }
    general :=
      { name := "voters"
        summary := "Voters acting by themselves, before the Organic Law 3/1984."
        basis := [c87law, c92, c166, c168revision, c168referendum]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { initiative := .noRule searches [c92, c166]
              referendum := .noRule searches [c92, c166]
              agenda := .delegated (.body .legislature) [c87law]
              mandatory := mandatory }
            [c87law, c92, c166, c168revision, c168referendum] } }

/-- Under the Organic Law 3/1984 as first worded, a proposal that would raise the budget's credits
or lower its revenue: the Government's view and its consent come before the plenary's vote. Where
the Bureau of the Congress has extended the period too, it has nine months, as `extended-period`
does. -/
def consent1984 : Exception Local Answer :=
  { name := "government-consent"
    summary := "Voters acting by themselves, on a proposal that would raise the budget's credits \
      or lower its revenue, under the Organic Law 3/1984 as first worded."
    basis := [c134consent, r126consent, r126silence, r127, c87signatures, l3y1984, l7y1984,
      l7y1984extension, l13y1984, r126, c79quorum, c79majority, c87excluded, l2, c166, c92,
      c168revision, c168referendum]
    searched := searches
    applies := fun _ l => l.budgetary
    outcome := fun _ l =>
      .determined
        { initiative := .noRule searches [c92, c166]
          referendum := .noRule searches [c92, c166]
          agenda :=
            .determined
              { signatures := .determined (.number 500000) [c87signatures, l3y1984]
                period :=
                  if l.extended then
                    .determined { count := 9, unit := .month }
                      [l7y1984, l7y1984extension]
                  else .determined { count := 6, unit := .month } [l7y1984]
                steps :=
                  .determined
                    [.consultation .cabinet, .decision .cabinet,
                      .vote .lowerChamber [majorityOfPresent] [majorityOfAllMembers]]
                    [c134consent, r126consent, r126silence, r127, l13y1984, r126, c79quorum,
                      c79majority]
                excluded := excluded }
              [c87signatures, l3y1984, l7y1984, c134consent, r126consent, r126silence, r127,
                l13y1984, r126, c87excluded, l2]
          mandatory := mandatory }
        [c134consent, r126consent, r126silence, r127, c87signatures, l3y1984, l7y1984, l13y1984,
          r126, c79quorum, c79majority, c87excluded, l2, c166, c92, c168revision,
          c168referendum] }

/-- Under the Organic Law 3/1984 from 28 May 2006, a proposal that would raise the budget's
credits or lower its revenue: the Government's view and its consent come before the six months
and the plenary's vote. Where the Bureau of the Congress has extended the period too, it has twelve
months, as `extended-period` does. -/
def consent2006 : Exception Local Answer :=
  { name := "government-consent"
    summary := "Voters acting by themselves, on a proposal that would raise the budget's credits \
      or lower its revenue, under the Organic Law 3/1984 as worded from 28 May 2006."
    basis := [c134consent, r126consent, r126silence, r127, c87signatures, l3y2006, l7y2006,
      l7y2006extension, l13y2006, r126, c79quorum, c79majority, c87excluded, l2, c166, c92,
      c168revision, c168referendum]
    searched := searches
    applies := fun _ l => l.budgetary
    outcome := fun _ l =>
      .determined
        { initiative := .noRule searches [c92, c166]
          referendum := .noRule searches [c92, c166]
          agenda :=
            .determined
              { signatures := .determined (.number 500000) [c87signatures, l3y2006]
                period :=
                  if l.extended then
                    .determined { count := 12, unit := .month }
                      [l7y2006, l7y2006extension]
                  else .determined { count := 9, unit := .month } [l7y2006]
                steps :=
                  .determined
                    [.consultation .cabinet, .decision .cabinet,
                      .deadline { count := 6, unit := .month } .unstated,
                      .vote .lowerChamber [majorityOfPresent] [majorityOfAllMembers]]
                    [c134consent, r126consent, r126silence, r127, l13y2006, r126, c79quorum,
                      c79majority]
                excluded := excluded }
              [c87signatures, l3y2006, l7y2006, c134consent, r126consent, r126silence, r127,
                l13y2006, r126, c87excluded, l2]
          mandatory := mandatory }
        [c134consent, r126consent, r126silence, r127, c87signatures, l3y2006, l7y2006, l13y2006,
          r126, c79quorum, c79majority, c87excluded, l2, c166, c92, c168revision,
          c168referendum] }

/-- Under the Organic Law 3/1984 as first worded, a proposal whose period the Bureau of the
Congress has extended: six months and three more, nine months to gather the signatures. A proposal
that would also raise the budget's credits or lower its revenue is `government-consent`, which
gives the same nine months. -/
def extended1984 : Exception Local Answer :=
  { name := "extended-period"
    summary := "Voters acting by themselves, on a proposal whose period to gather the signatures \
      the Bureau of the Congress has extended, under the Organic Law 3/1984 as first worded."
    basis := [c87signatures, l3y1984, l7y1984, l7y1984extension, l13y1984, r126criterion, r126,
      r127, c79quorum, c79majority, c87excluded, l2, c166, c92, c168revision, c168referendum]
    searched := searches
    applies := fun _ l => l.extended && !l.budgetary
    outcome := fun _ _ =>
      .determined
        { initiative := .noRule searches [c92, c166]
          referendum := .noRule searches [c92, c166]
          agenda :=
            .determined
              { signatures := .determined (.number 500000) [c87signatures, l3y1984]
                period := .determined { count := 9, unit := .month } [l7y1984, l7y1984extension]
                steps :=
                  .determined
                    [.consultation .cabinet,
                      .vote .lowerChamber [majorityOfPresent] [majorityOfAllMembers]]
                    [r126criterion, l13y1984, r126, r127, c79quorum, c79majority]
                excluded := excluded }
              [c87signatures, l3y1984, l7y1984, l7y1984extension, l13y1984, r126criterion, r126,
                r127, c87excluded, l2]
          mandatory := mandatory }
        [c87signatures, l3y1984, l7y1984, l7y1984extension, l13y1984, r126criterion, r126, r127,
          c79quorum, c79majority, c87excluded, l2, c166, c92, c168revision, c168referendum] }

/-- The Organic Law 3/1984 as first worded: the proposal goes to the Government for its view,
and to the plenary's vote on taking it into consideration, which no text obliges the Congress to
hold. -/
def since1984 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1984, month := 4, day := 16 }
        stop := some { year := 2006, month := 5, day := 27 } }
    general :=
      { name := "voters"
        summary := "Voters acting by themselves, under the Organic Law 3/1984 as first worded."
        basis := [c87signatures, l3y1984, l7y1984, l13y1984, r126criterion, r126, r127, c79quorum,
          c79majority, c87excluded, l2, c166, c92, c168revision, c168referendum]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { initiative := .noRule searches [c92, c166]
              referendum := .noRule searches [c92, c166]
              agenda :=
                .determined
                  { signatures := .determined (.number 500000) [c87signatures, l3y1984]
                    period := .determined { count := 6, unit := .month } [l7y1984]
                    steps :=
                      .determined
                        [.consultation .cabinet,
                          .vote .lowerChamber [majorityOfPresent] [majorityOfAllMembers]]
                        [r126criterion, l13y1984, r126, r127, c79quorum, c79majority]
                    excluded := excluded }
                  [c87signatures, l3y1984, l7y1984, l13y1984, r126criterion, r126, r127,
                    c87excluded, l2]
              mandatory := mandatory }
            [c87signatures, l3y1984, l7y1984, l13y1984, r126criterion, r126, r127, c79quorum,
              c79majority, c87excluded, l2, c166, c92, c168revision, c168referendum] }
    exceptions := [consent1984, extended1984] }

/-- Under the Organic Law 3/1984 from 28 May 2006, a proposal whose period the Bureau of the
Congress has extended: nine months and three more, twelve months to gather the signatures. A
proposal that would also raise the budget's credits or lower its revenue is `government-consent`,
which gives the same twelve months. -/
def extended2006 : Exception Local Answer :=
  { name := "extended-period"
    summary := "Voters acting by themselves, on a proposal whose period to gather the signatures \
      the Bureau of the Congress has extended, under the Organic Law 3/1984 as worded from 28 May \
      2006."
    basis := [c87signatures, l3y2006, l7y2006, l7y2006extension, l13y2006, r126criterion, r126,
      r127, c79quorum, c79majority, c87excluded, l2, c166, c92, c168revision, c168referendum]
    searched := searches
    applies := fun _ l => l.extended && !l.budgetary
    outcome := fun _ _ =>
      .determined
        { initiative := .noRule searches [c92, c166]
          referendum := .noRule searches [c92, c166]
          agenda :=
            .determined
              { signatures := .determined (.number 500000) [c87signatures, l3y2006]
                period := .determined { count := 12, unit := .month } [l7y2006, l7y2006extension]
                steps :=
                  .determined
                    [.consultation .cabinet, .deadline { count := 6, unit := .month } .unstated,
                      .vote .lowerChamber [majorityOfPresent] [majorityOfAllMembers]]
                    [r126criterion, l13y2006, r126, r127, c79quorum, c79majority]
                excluded := excluded }
              [c87signatures, l3y2006, l7y2006, l7y2006extension, l13y2006, r126criterion, r126,
                r127, c87excluded, l2]
          mandatory := mandatory }
        [c87signatures, l3y2006, l7y2006, l7y2006extension, l13y2006, r126criterion, r126, r127,
          c79quorum, c79majority, c87excluded, l2, c166, c92, c168revision, c168referendum] }

/-- The Organic Law 3/1984 from 28 May 2006: nine months to gather the signatures, the
Government's view, and the plenary must take the proposal up within six months. -/
def since2006 : Rule Local Answer :=
  { inForce := { start := { year := 2006, month := 5, day := 28 } }
    general :=
      { name := "voters"
        summary := "Voters acting by themselves, under the Organic Law 3/1984 as worded from \
          28 May 2006."
        basis := [c87signatures, l3y2006, l7y2006, l13y2006, r126criterion, r126, r127, c79quorum,
          c79majority, c87excluded, l2, c166, c92, c168revision, c168referendum]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { initiative := .noRule searches [c92, c166]
              referendum := .noRule searches [c92, c166]
              agenda :=
                .determined
                  { signatures := .determined (.number 500000) [c87signatures, l3y2006]
                    period := .determined { count := 9, unit := .month } [l7y2006]
                    steps :=
                      .determined
                        [.consultation .cabinet, .deadline { count := 6, unit := .month } .unstated,
                          .vote .lowerChamber [majorityOfPresent] [majorityOfAllMembers]]
                        [r126criterion, l13y2006, r126, r127, c79quorum, c79majority]
                    excluded := excluded }
                  [c87signatures, l3y2006, l7y2006, l13y2006, r126criterion, r126, r127,
                    c87excluded, l2]
              mandatory := mandatory }
            [c87signatures, l3y2006, l7y2006, l13y2006, r126criterion, r126, r127, c79quorum,
              c79majority, c87excluded, l2, c166, c92, c168revision, c168referendum] }
    exceptions := [consent2006, extended2006] }

/-- Spain's direct democracy cell. The standard question asks about a proposal that would neither
raise the budget's credits nor lower its revenue, and whose period no one has extended. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { budgetary := false, extended := false }
    versions := [since1978, since1984, since2006] }

end OWL.World.ES.Cells.CivicDirectDemocracy
