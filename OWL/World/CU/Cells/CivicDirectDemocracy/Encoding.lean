import OWL.World.CU.Cells.CivicDirectDemocracy.Local

/-!
# Cuba's direct democracy: the encoding

Article 164 k) of the Constitution of 2019 gives the initiative of the laws to the citizens, where
at least ten thousand voters use it, and article 227 f) gives them the initiative to reform the
Constitution, with at least fifty thousand. Both go to the Asamblea Nacional del Poder Popular. The
Assembly's rules of 1996, until 15 January 2020, and then Ley 131/2019 give the steps that follow,
and neither says whether the Assembly must vote. No provision held lets voters call a vote of the
voters: the Assembly calls a referendum, under Ley 72/1992, then Ley 127/2019, and the Assembly's
own rules. Article 228 of the Constitution sends the reforms it names to the voters, article 80 of
the rules of 1996 added a total reform until 15 January 2020, and the eleventh transitional
provision of the Constitution sent them the project of a family code, which they ratified in 2022.
-/

namespace OWL.World.CU.Cells.CivicDirectDemocracy

open OWL OWL.Topics.Civic.DirectDemocracy.V1

/-- Constitution, article 108 v): the Assembly calls the referendums. -/
def c108 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-108", version := "2019-04-10"
    language := "es"
    quote := "disponer la convocatoria a referendos o a plebiscitos en los casos previstos en la \
      Constitución y en otros que la propia Asamblea considere procedente" }

/-- Constitution, article 164 k): ten thousand voters may propose a law. -/
def c164 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-164", version := "2019-04-10"
    language := "es"
    quote := "a los ciudadanos. En este caso será requisito indispensable que ejerciten la \
      iniciativa como mínimo diez mil electores." }

/-- Constitution, article 164, last paragraph: the procedure is left to the law. -/
def c164law : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-164", version := "2019-04-10"
    language := "es"
    quote := "La ley establece el procedimiento para hacer efectivo su ejercicio." }

/-- Constitution, article 204: the citizens take part in referendums as the law says. -/
def c204 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-204", version := "2019-04-10"
    language := "es"
    quote := "a participar, con ese propósito, en la forma prevista en la ley, en elecciones \
      periódicas, plebiscitos y referendos populares" }

/-- Constitution, article 218, second paragraph: the Consejo de Defensa Nacional takes on the powers
of the State's organs, save the constituent power. -/
def c218 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-218", version := "2019-04-10"
    language := "es"
    quote := "Durante las situaciones excepcionales y de desastre dirige al país y asume las \
      atribuciones que le corresponden a los órganos del Estado, con excepción de la facultad \
      constituyente." }

/-- Constitution, article 222: the law regulates the effects of the exceptional situations. -/
def c222 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-222", version := "2019-04-10"
    language := "es"
    quote := "La ley regula la forma en que se declaran las situaciones excepcionales, sus \
      efectos y terminación." }

/-- Constitution, article 223: the law regulates the effects of the disaster situations. -/
def c223 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-223", version := "2019-04-10"
    language := "es"
    quote := "La ley regula lo concerniente al establecimiento, efectos y terminación de las \
      situaciones de desastre." }

/-- Constitution, article 226: only the Assembly reforms the Constitution, by two thirds. -/
def c226 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-226", version := "2019-04-10"
    language := "es"
    quote := "Esta Constitución solo puede ser reformada por la Asamblea Nacional del Poder \
      Popular mediante acuerdo adoptado, en votación nominal, por una mayoría no inferior a las \
      dos terceras partes del número total de sus integrantes." }

/-- Constitution, article 227 f): fifty thousand voters may propose a reform. -/
def c227 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-227", version := "2019-04-10"
    language := "es"
    quote := "los ciudadanos, mediante petición dirigida a la Asamblea Nacional del Poder \
      Popular, suscrita ante el Consejo Electoral Nacional, como mínimo por cincuenta mil \
      electores." }

/-- Constitution, article 227, last paragraph: the procedure is left to the law. -/
def c227law : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-227", version := "2019-04-10"
    language := "es"
    quote := "La ley establece el procedimiento, los requisitos y garantías para su solicitud y \
      realización." }

/-- Constitution, article 228: the reforms that the voters ratify. -/
def c228 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-228", version := "2019-04-10"
    language := "es"
    quote := "Cuando la reforma se refiera a la integración y funciones de la Asamblea Nacional \
      del Poder Popular o del Consejo de Estado, a las atribuciones o al período de mandato del \
      Presidente de la República, a los derechos, deberes y garantías consagrados en la \
      Constitución, se requiere, además, la ratificación por el voto favorable de la mayoría de \
      los electores en referendo convocado a tales efectos." }

/-- Constitution, article 229: the two pronouncements that can never be reformed. -/
def c229 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-229", version := "2019-04-10"
    language := "es"
    quote := "En ningún caso resultan reformables los pronunciamientos sobre la irrevocabilidad \
      del sistema socialista establecido en el Artículo 4, y la prohibición de negociar bajo las \
      circunstancias previstas en el inciso a) del Artículo 16." }

/-- Constitution, eleventh transitional provision: the referendum on the family code. -/
def cfamily : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/disposicion-transitoria-decimoprimera"
    version := "2019-04-10", language := "es"
    quote := "la Asamblea Nacional del Poder Popular dispondrá, en el plazo de dos años de \
      vigencia de la Constitución, iniciar el proceso de consulta popular y referendo del \
      proyecto de Código de Familia" }

/-- Ley 72/1992, article 162: the Assembly calls the referendum, on the reforms that the
Constitution sends to it and on what the Assembly itself decides. -/
def e162 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-162", version := "1992-11-02"
    language := "es"
    quote := "Por medio del referendo que convoca la Asamblea Nacional del Poder Popular, los \
      ciudadanos con derecho electoral, expresan si ratifican o no los proyectos de leyes de \
      Reforma Constitucional que según la Constitución requieren ser sometidos a ese proceso y \
      otros proyectos de disposiciones jurídicas que acuerde la propia Asamblea." }

/-- Ley 75/1994, article 13: special legislation applies during the exceptional situations. -/
def d13 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-13", version := "1995-02-24"
    language := "es"
    quote := "Durante las situaciones excepcionales, se aplica la legislación especial \
      establecida" }

/-- Ley 75/1994, article 25: the Consejo de Defensa Nacional is the highest organ during them. -/
def d25 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-25", version := "1995-02-24"
    language := "es"
    quote := "El Consejo de Defensa Nacional durante las situaciones excepcionales es el máximo \
      órgano de poder estatal y político" }

/-- Reglamento of 1996, article 62 h): ten thousand citizens who are voters may propose a law. -/
def r62 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-62"
    version := "1996-12-27", language := "es"
    quote := "a los ciudadanos. En este caso será requisito indispensable que ejerciten la \
      iniciativa diez mil ciudadanos, por lo menos, que tengan la condición de electores." }

/-- Reglamento of 1996, article 71: the President of the Assembly decides whether a bill goes on the
draft order of the day. -/
def r71 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-71"
    version := "1996-12-27", language := "es"
    quote := "Recibido el proyecto por el Presidente de la Asamblea Nacional después de analizado \
      por las Comisiones pertinentes éste determina sobre su inclusión en el proyecto del orden \
      del día." }

/-- Reglamento of 1996, article 77: the deputies vote on the bill once it has been debated. -/
def r77 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-77"
    version := "1996-12-27", language := "es"
    quote := "Terminado el debate de un proyecto, se somete a votación en su conjunto, y resulta \
      aprobado si a su favor vota la mayoría simple de los diputados presentes." }

/-- Reglamento of 1996, article 80, first paragraph: the President of the Assembly decides whether a
project of reform goes on the order of the day. -/
def r80order : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-80"
    version := "1996-12-27", language := "es"
    quote := "Emitido el dictamen, se traslada conjuntamente con el proyecto al Presidente de la \
      Asamblea Nacional que decidirá su posible inclusión en el orden del día de la sesión \
      correspondiente." }

/-- Reglamento of 1996, article 80, second paragraph: the reforms that the voters ratify, a total
one among them. -/
def r80 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-80"
    version := "1996-12-27", language := "es"
    quote := "Si la reforma es total, o se refiere a la integración y facultades de la Asamblea \
      Nacional o de su Consejo de Estado, o a derechos y deberes consagrados en la Constitución, \
      requiere además, su ratificación por el voto favorable de la mayoría de los ciudadanos con \
      derecho electoral, en referendo convocado al efecto por la propia Asamblea." }

/-- Reglamento of 1996, article 110: the Assembly decides what goes to a referendum. -/
def r110 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-110"
    version := "1996-12-27", language := "es"
    quote := "Tomado el acuerdo por la Asamblea Nacional de someter a referendo los casos \
      previstos en la Constitución de la República y los que la propia Asamblea considere \
      procedente, se envía copia certificada del mismo al Consejo de Estado, para que disponga la \
      tramitación correspondiente." }

/-- Ley 127/2019, article 256: the Assembly calls the referendum. -/
def l256 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-256", version := "2019-07-13"
    language := "es"
    quote := "El Referendo se convoca por la Asamblea Nacional del Poder Popular; en este los \
      ciudadanos con derecho electoral, mediante el voto libre, igual, directo y secreto expresan \
      si ratifican, aprueban, modifican o derogan determinada disposición jurídica" }

/-- Ley 131/2019, article 117 k): ten thousand voters may propose a law. -/
def l117 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-117", version := "2020-01-16"
    language := "es"
    quote := "a los ciudadanos. En este caso será requisito indispensable que ejerciten la \
      iniciativa como mínimo diez mil (10 000) electores." }

/-- Ley 131/2019, article 124.1: the President of the Assembly lets the project go on, returns it or
rejects it. -/
def l124 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-124", version := "2020-01-16"
    language := "es"
    quote := "El presidente de la Asamblea Nacional a partir de los criterios recibidos del \
      anteproyecto de ley, decide: a) Su pertinencia y darles curso a las siguientes fases del \
      procedimiento legislativo; b) devolverlo al promovente por considerar que en su contenido \
      se aprecian insuficiencias subsanables; y c) rechazarlo por incumplimiento de los \
      requisitos establecidos para el ejercicio de la iniciativa de ley." }

/-- Ley 131/2019, article 134: the Consejo de Estado proposes that the project go to the plenary, or
returns it. -/
def l134 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-134", version := "2020-01-16"
    language := "es"
    quote := "El Consejo de Estado, de estimarlo conveniente, propone la presentación del \
      proyecto de ley en sesión plenaria de la Asamblea Nacional para su debate o puede acordar \
      su devolución por considerarlo con insuficiencias" }

/-- Ley 131/2019, article 146: the deputies vote on the project once it has been debated. -/
def l146 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-146", version := "2020-01-16"
    language := "es"
    quote := "Concluido el debate se somete el proyecto de ley en su conjunto, así como los \
      dictámenes emitidos por las comisiones, a la decisión de los diputados mediante votación \
      ordinaria, en los casos que corresponda." }

/-- Ley 131/2019, article 213: the Assembly decides to hold a referendum. -/
def l213 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-213", version := "2020-01-16"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular acuerda mediante votación ordinaria realizar \
      consulta popular, referendo o plebiscito, según el caso." }

/-- Ley 131/2019, article 214: who may ask for a referendum. The citizens are not on the list. -/
def l214 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-214", version := "2020-01-16"
    language := "es"
    quote := "La convocatoria a consultas populares, referendos y plebiscitos, pueden ser \
      interesada por: a) El presidente de la República; b) los diputados; c) el Consejo de \
      Estado; d) el Consejo de Ministros; e) el Consejo Nacional de la Central de Trabajadores de \
      Cuba y las direcciones nacionales de las demás organizaciones de masas y sociales; y f) las \
      comisiones permanentes de la Asamblea Nacional." }

/-- Ley 131/2019, article 236.1: the Assembly ceases in its functions in the exceptional
situations. -/
def l236ceases : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-236", version := "2020-01-16"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular y el Consejo de Estado cesan en sus \
      funciones, al decretarse las situaciones excepcionales y de desastres, de conformidad con \
      lo previsto en la Constitución de la República y asume sus funciones el Consejo de Defensa \
      Nacional." }

/-- Ley 131/2019, article 236.2: no constituent power during the exceptional situations. -/
def l236reform : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-236", version := "2020-01-16"
    language := "es"
    quote := "Durante las situaciones excepcionales y de desastre, la potestad constituyente no \
      puede ejercerse." }

/-- Ley 131/2019, article 239: an amnesty is granted by a law. -/
def l239 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-239", version := "2020-01-16"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular tiene la atribución constitucional de \
      conceder amnistías, mediante ley que adopta en votación ordinaria." }

/-- Ley 131/2019, article 241.1: who may ask for an amnesty. The citizens are not on the list. -/
def l241 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-241", version := "2020-01-16"
    language := "es"
    quote := "Están legitimados para solicitar la concesión de amnistías: a) El presidente de la \
      República; b) el Consejo de Estado; y c) el Consejo de Ministros." }

/-- Ley 131/2019, article 244 f): fifty thousand voters may propose a reform. -/
def l244 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-244", version := "2020-01-16"
    language := "es"
    quote := "los ciudadanos, mediante petición dirigida a la Asamblea Nacional del Poder \
      Popular, suscrita ante el Consejo Electoral Nacional, como mínimo por cincuenta mil \
      electores." }

/-- Ley 131/2019, article 247: a request of reform follows the legislative procedure. -/
def l247 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-247", version := "2020-01-16"
    language := "es"
    quote := "La Asamblea Nacional del Poder Popular tramita, en lo pertinente, la solicitud de \
      Reforma Constitucional conforme al procedimiento legislativo previsto en esta ley." }

/-- Ley 131/2019, article 248.1: the Assembly's vote on the reform. -/
def l248 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-248", version := "2020-01-16"
    language := "es"
    quote := "La Asamblea Nacional, al adoptar el acuerdo que decide sobre la pertinencia de la \
      Reforma Constitucional lo realiza mediante votación nominal, acordado por una mayoría no \
      inferior a las dos terceras partes del número total de sus integrantes." }

/-- Ley 131/2019, article 248.2: a rejected request is not taken up again. -/
def l248again : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-248", version := "2020-01-16"
    language := "es"
    quote := "Si la decisión adoptada fuere la de rechazar la solicitud de reforma \
      constitucional, la misma no será aceptada nuevamente a trámites, aun cuando se interese por \
      otros actores con similares objetivos." }

/-- Ley 131/2019, article 249: the reforms that the voters ratify. -/
def l249 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-249", version := "2020-01-16"
    language := "es"
    quote := "De conformidad con lo establecido en el artículo 228 de la Constitución de la \
      República, si la reforma se refiere a la integración y funciones de la Asamblea Nacional \
      del Poder Popular o del Consejo de Estado, a las atribuciones o al período de mandato del \
      presidente de la República, a los derechos, deberes y garantías consagrados en la \
      Constitución, se requiere, además, la ratificación por el voto favorable de la mayoría de \
      los electores en referendo convocado al efecto por la propia Asamblea." }

/-- Código de las Familias, forty-fifth final provision: in force once ratified in the referendum
that the Constitution asked for. -/
def f45 : Cite :=
  { source := "CU", provision := "goc-2022-919-o99/disposicion-final-cuadragesimoquinta"
    version := "2022-09-27", language := "es"
    quote := "El presente Código entra en vigor una vez ratificado en el Referendo Popular a que \
      se somete por mandato constitucional." }

/-- Where the law was searched for a way for voters to force a vote, and for a time to gather
signatures. -/
abbrev searches : List String :=
  ["text mirror, CU at 4946b5e, the 57 norms, every provision and wording: referendo, referéndum, \
    plebiscito, consulta popular, consultas populares",
   "text mirror, CU at 4946b5e, the 57 norms, every provision and wording: iniciativa, diez mil, \
    10 000, cincuenta mil, 50 000, firmas, recogida de, recolección, electores"]

/-- Until Ley 131/2019: the rules of the Assembly's sessions, which the mirror does not hold. -/
def sessions : Blocker :=
  .gap "the Reglamento de Sesiones de la Asamblea Nacional del Poder Popular of 3 January 1983, to \
    which article 76 of the Reglamento of 1996 leaves the debate and which the second final \
    provision of Ley 131/2019 repeals, so far as it was in force from 10 April 2019 to 15 January \
    2020, and which the text mirror does not hold: whether it has the Assembly take up and vote \
    on a proposal that voters make"

/-- Until Ley 131/2019: the laws on the exceptional and disaster situations that Ley 75/1994 is not,
and that the mirror does not hold. -/
def situations : Blocker :=
  .gap "the special legislation that article 13 of Ley 75/1994 applies during the exceptional \
    situations, and the law that regulates the disaster situations under article 223 of the \
    Constitution, as in force from 10 April 2019 to 15 January 2020, which the text mirror does \
    not hold: what becomes of a proposal that voters make to the Assembly while one of those \
    situations lasts"

/-- Until Ley 131/2019: whether the President of the Assembly may keep a bill of the voters off the
order of the day. -/
def inclusion : Blocker :=
  .human r71 "éste determina sobre su inclusión en el proyecto del orden del día"
    "Whether the President of the Assembly must put a bill of the voters that meets the \
      requirements on the draft order of the day, or may leave it out. Article 68 lets a \
      committee recommend that a bill be rejected, and article 48 has the Assembly approve the \
      order of the day. No text read says that the Assembly must take up and vote on a bill of \
      the voters. What follows a debate is settled: article 77 puts the bill to the vote, and a \
      simple majority of the deputies present passes it."

/-- Until Ley 131/2019: whether the President of the Assembly may keep a reform that voters propose
off the order of the day. -/
def possible : Blocker :=
  .human r80order "decidirá su posible inclusión en el orden del día"
    "Whether the President of the Assembly may keep a reform that at least fifty thousand voters \
      propose off the order of the day, or decides only on which session takes it up. No text \
      read says that the Assembly must vote on it. What adopts the reform is settled: a named \
      vote of at least two thirds of all the deputies, under article 226 of the Constitution, \
      and then a referendum where the reform is total or on a matter of article 228 of the \
      Constitution or article 80 of the Reglamento of 1996."

/-- Until Ley 131/2019: whether a bill of the voters goes to the Consejo de Defensa Nacional, goes
on in the Assembly or waits, while an exceptional or disaster situation lasts. -/
def assumed : Blocker :=
  .human c218 "asume las atribuciones que le corresponden a los órganos del Estado"
    "Whether, while an exceptional or disaster situation lasts, before Ley 131/2019, a bill of at \
      least ten thousand voters goes to the Consejo de Defensa Nacional, which takes on the \
      powers of the State's organs, goes on in the Assembly, or waits until the situation ends. \
      Ley 75/1994, de la Defensa Nacional, makes that council the highest organ of the State \
      then, and still has the Assembly act on the situation itself. No text read speaks of a bill."

/-- Until Ley 131/2019: whether the Assembly can use the constituent power, which the Consejo de
Defensa Nacional does not take, while an exceptional or disaster situation lasts. -/
def meanwhile : Blocker :=
  .human c218 "con excepción de la facultad constituyente"
    "Whether the Assembly can vote on a reform that voters propose while an exceptional or \
      disaster situation lasts, before Ley 131/2019. Article 218 keeps the constituent power from \
      the Consejo de Defensa Nacional, which can mean that the Assembly goes on using it, or that \
      no one does until the situation ends. Ley 75/1994, de la Defensa Nacional, makes that \
      council the highest organ of the State then, and does not speak of a reform."

/-- Whether the President of the Assembly may stop a bill of the voters by its «pertinencia». -/
def relevance : Blocker :=
  .human l124 "Su pertinencia"
    "Whether the President of the Assembly must let a bill that meets the requirements go on, or \
      may stop it for not being pertinent. The text names one ground to reject it, that the \
      requirements are not met, and one to return it, that it has faults that can be mended, and \
      also has the President decide its pertinence. No text read says that the Assembly must take \
      up and vote on a bill of the voters."

/-- Whether the Consejo de Estado may keep a bill of the voters from the plenary. -/
def suitability : Blocker :=
  .human l134 "de estimarlo conveniente"
    "Whether the Consejo de Estado must send a bill of the voters to the plenary once its faults \
      are mended, or may keep it back. Article 136 lets the President of the Assembly choose the \
      period of sessions of the debate and sets no limit. What follows a debate is settled: \
      article 146 puts the bill to the deputies' ordinary vote, which article 108 passes with \
      fifty per cent plus one of the valid votes of the deputies present."

/-- Which of the acts of the legislative procedure come before the vote on a reform. -/
def pertinent : Blocker :=
  .human l247 "en lo pertinente"
    "Which acts of the legislative procedure a request of reform goes through, and so whether the \
      President of the Assembly or the Consejo de Estado may keep a request of the voters from \
      the Assembly's vote. No text read says that the Assembly must take it up. What adopts the \
      reform is settled: a named vote of at least two thirds of all the deputies, under article \
      226 of the Constitution, and then a referendum where the reform is on a matter of its \
      article 228."

/-- Article 248.2 of Ley 131/2019 stops a request already rejected, which the topic's answer has no
form for. -/
def refused : Blocker :=
  .human l248again "no será aceptada nuevamente a trámites"
    "Article 248.2 does not let a request of reform that the Assembly rejected be taken up again, \
      even at the instance of others with similar aims, and gives no day on which that ends, so \
      no number of voters can put it to the Assembly. The text gives that answer, and the topic's \
      answer has no form for a device that is barred. Core has no kind for an answer the text \
      gives and a cell cannot write, so `human` stands in for it. When the aims are similar is \
      for a person to judge."

/-- Article 236.2 of Ley 131/2019 stops every reform for a time, which the topic's answer has no
form for. -/
def suspended : Blocker :=
  .human l236reform "la potestad constituyente no puede ejercerse"
    "Article 236.2 lets no one use the constituent power during the exceptional and disaster \
      situations, so the Assembly cannot vote on a reform that voters propose while one lasts. \
      The text gives that answer, and the topic's answer has no form for a device that is \
      suspended. Core has no kind for an answer the text gives and a cell cannot write, so \
      `human` stands in for it."

/-- Whether a bill of the voters goes to the Consejo de Defensa Nacional or waits. -/
def replaced : Blocker :=
  .human l236ceases "asume sus funciones el Consejo de Defensa Nacional"
    "Whether, while the Assembly has ceased in its functions, a bill of at least ten thousand \
      voters goes to the Consejo de Defensa Nacional, which takes those functions on, or waits \
      until the Assembly resumes them under article 237. The Assembly itself cannot vote on it \
      while the situation lasts. No text read says which."

/-- The reforms that article 228 of the Constitution sends to the voters, in its words. -/
def reforms : List Matter :=
  [.constitution
      (.part "la integración y funciones de la Asamblea Nacional del Poder Popular o del Consejo \
        de Estado"),
    .constitution
      (.part "las atribuciones o el período de mandato del Presidente de la República"),
    .constitution
      (.part "los derechos, deberes y garantías consagrados en la Constitución")]

/-- The reforms of article 228, and the project of a family code, which the eleventh transitional
provision sends to a referendum. -/
def reformsAndFamily : List Matter :=
  [.constitution
      (.part "la integración y funciones de la Asamblea Nacional del Poder Popular o del Consejo \
        de Estado"),
    .constitution
      (.part "las atribuciones o el período de mandato del Presidente de la República"),
    .constitution
      (.part "los derechos, deberes y garantías consagrados en la Constitución"),
    .other "el proyecto de Código de Familia"]

/-- The reforms of article 228, a total reform, which article 80 of the Reglamento of 1996 adds, and
the project of a family code. -/
def totalToo : List Matter :=
  [.constitution .whole,
    .constitution
      (.part "la integración y funciones de la Asamblea Nacional del Poder Popular o del Consejo \
        de Estado"),
    .constitution
      (.part "las atribuciones o el período de mandato del Presidente de la República"),
    .constitution
      (.part "los derechos, deberes y garantías consagrados en la Constitución"),
    .other "el proyecto de Código de Familia"]

/-- What goes to the voters until Ley 131/2019. -/
def mandatory2019 : Outcome (List Matter) := .determined totalToo [c228, r80, cfamily]

/-- What goes to the voters under Ley 131/2019, until the family code was ratified. -/
def mandatory2020 : Outcome (List Matter) := .determined reformsAndFamily [c228, l249, cfamily]

/-- What goes to the voters once the family code was ratified. -/
def mandatory2022 : Outcome (List Matter) := .determined reforms [c228, l249]

/-- A bill of the voters under the Reglamento of 1996. -/
def bill1996 : Outcome Device :=
  .determined
    { signatures := .determined (.number 10000) [c164, r62]
      period := .noRule searches [c164, r62]
      steps := .undetermined [inclusion, sessions]
      excluded := .determined [.constitution .anyPart] [c164, r62, c226, c227] }
    [c164, c164law, r62, r71, r77]

/-- A reform that voters propose under the Reglamento of 1996. -/
def proposal1996 : Outcome Device :=
  .determined
    { signatures := .determined (.number 50000) [c227]
      period := .noRule searches [c227, c227law]
      steps := .undetermined [possible, sessions]
      excluded :=
        .determined
          [.constitution
              (.part "la irrevocabilidad del sistema socialista establecido en el Artículo 4"),
            .constitution
              (.part "la prohibición de negociar bajo las circunstancias previstas en el inciso \
                a) del Artículo 16")]
          [c229] }
    [c227, c227law, r80order, r80]

/-- A bill of the voters under Ley 131/2019. -/
def bill : Outcome Device :=
  .determined
    { signatures := .determined (.number 10000) [c164, l117]
      period := .noRule searches [c164, l117]
      steps := .undetermined [relevance, suitability]
      excluded :=
        .determined [.constitution .anyPart, .amnesty] [c164, c226, c227, l244, l239, l241] }
    [c164, l117, l124, l134, l146]

/-- A reform that voters propose under Ley 131/2019. -/
def proposal : Outcome Device :=
  .determined
    { signatures := .determined (.number 50000) [c227, l244]
      period := .noRule searches [c227, l244]
      steps := .undetermined [pertinent]
      excluded :=
        .determined
          [.constitution
              (.part "la irrevocabilidad del sistema socialista establecido en el Artículo 4"),
            .constitution
              (.part "la prohibición de negociar bajo las circunstancias previstas en el inciso \
                a) del Artículo 16")]
          [c229] }
    [c227, l244, l247, l248]

/-- Under Ley 131/2019, no way for voters to force a vote of the voters. -/
def noVote : Outcome Device := .noRule searches [c108, l256, l213, l214]

/-- Under Ley 72/1992 and the Reglamento of 1996, no way for voters to force a vote of the
voters. -/
def noVote1992 : Outcome Device := .noRule searches [c108, e162, r110]

/-- Under Ley 127/2019 and the Reglamento of 1996, no way for voters to force a vote of the
voters. -/
def noVote2019 : Outcome Device := .noRule searches [c108, l256, r110]

/-- The rule from 10 April 2019, when the Constitution came into force. -/
def since2019 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "bill"
        summary := "Voters acting by themselves, who propose a law, under Ley 72/1992 and the \
          Reglamento of 1996."
        basis := [c108, c204, e162, r110, c164, c164law, r62, r71, r77, c226, c227, c228, r80,
          cfamily]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { initiative := noVote1992
              referendum := noVote1992
              agenda := bill1996
              mandatory := mandatory2019 }
            [c164, r62, c228, r80, cfamily] }
    exceptions :=
      [{ name := "constitutional-reform"
         summary := "Voters acting by themselves, who propose a reform of the Constitution, \
           under Ley 72/1992 and the Reglamento of 1996."
         basis := [c108, c204, e162, r110, c227, c227law, r80order, c229, c228, r80, cfamily]
         searched := searches
         applies := fun _ l => l.reform && !l.exceptional
         outcome := fun _ _ =>
           .determined
             { initiative := noVote1992
               referendum := noVote1992
               agenda := proposal1996
               mandatory := mandatory2019 }
             [c227, c228, r80, cfamily] },
       { name := "exceptional-situation"
         summary := "Voters acting by themselves during an exceptional situation or a disaster \
           situation, under Ley 72/1992 and the Reglamento of 1996."
         basis := [c108, c204, e162, r110, c218, c222, c223, d13, d25, c228, r80, cfamily]
         searched := searches
         applies := fun _ l => l.exceptional
         outcome := fun _ l =>
           .determined
             { initiative := noVote1992
               referendum := noVote1992
               agenda :=
                 if l.reform then .undetermined [meanwhile, situations]
                 else .undetermined [assumed, situations]
               mandatory := mandatory2019 }
             [c218, c222, c223, d13, d25, c228, r80, cfamily] }] }

/-- The rule from 13 July 2019, when Ley 127/2019 came into force. -/
def sinceElectoralLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 13 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "bill"
        summary := "Voters acting by themselves, who propose a law, under Ley 127/2019 and \
          the Reglamento of 1996."
        basis := [c108, c204, l256, r110, c164, c164law, r62, r71, r77, c226, c227, c228, r80,
          cfamily]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { initiative := noVote2019
              referendum := noVote2019
              agenda := bill1996
              mandatory := mandatory2019 }
            [c164, r62, c228, r80, cfamily] }
    exceptions :=
      [{ name := "constitutional-reform"
         summary := "Voters acting by themselves, who propose a reform of the Constitution, under \
           Ley 127/2019 and the Reglamento of 1996."
         basis := [c108, c204, l256, r110, c227, c227law, r80order, c229, c228, r80, cfamily]
         searched := searches
         applies := fun _ l => l.reform && !l.exceptional
         outcome := fun _ _ =>
           .determined
             { initiative := noVote2019
               referendum := noVote2019
               agenda := proposal1996
               mandatory := mandatory2019 }
             [c227, c228, r80, cfamily] },
       { name := "exceptional-situation"
         summary := "Voters acting by themselves during an exceptional situation or a disaster \
           situation, under Ley 127/2019 and the Reglamento of 1996."
         basis := [c108, c204, l256, r110, c218, c222, c223, d13, d25, c228, r80, cfamily]
         searched := searches
         applies := fun _ l => l.exceptional
         outcome := fun _ l =>
           .determined
             { initiative := noVote2019
               referendum := noVote2019
               agenda :=
                 if l.reform then .undetermined [meanwhile, situations]
                 else .undetermined [assumed, situations]
               mandatory := mandatory2019 }
             [c218, c222, c223, d13, d25, c228, r80, cfamily] }] }

/-- The rule from 16 January 2020, when Ley 131/2019 came into force. -/
def sinceAssemblyLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2022, month := 9, day := 26 } }
    general :=
      { name := "bill"
        summary := "Voters acting by themselves, who propose a law, under Ley 131/2019."
        basis := [c108, l256, l213, l214, c164, l117, l124, l134, l146, c226, c227, l244, l239,
          l241, c228, l249, cfamily]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { initiative := noVote
              referendum := noVote
              agenda := bill
              mandatory := mandatory2020 }
            [c164, l117, c228, l249, cfamily] }
    exceptions :=
      [{ name := "constitutional-reform"
         summary := "Voters acting by themselves, who propose a reform of the Constitution that \
           the Assembly has not rejected before, under Ley 131/2019."
         basis := [c108, l256, l213, l214, c226, c227, l244, l247, l248, c229, c228, l249, cfamily]
         searched := searches
         applies := fun _ l => l.reform && !l.rejectedBefore && !l.exceptional
         outcome := fun _ _ =>
           .determined
             { initiative := noVote
               referendum := noVote
               agenda := proposal
               mandatory := mandatory2020 }
             [c227, l244, c228, l249, cfamily] },
       { name := "rejected-before"
         summary := "Voters acting by themselves, who propose a reform of the Constitution that \
           the Assembly already rejected, or one with similar aims."
         basis := [c108, l256, l213, l214, l248again, c228, l249, cfamily]
         searched := searches
         applies := fun _ l => l.reform && l.rejectedBefore && !l.exceptional
         outcome := fun _ _ =>
           .determined
             { initiative := noVote
               referendum := noVote
               agenda := .undetermined [refused]
               mandatory := mandatory2020 }
             [l248again, c228, l249, cfamily] },
       { name := "exceptional-situation"
         summary := "Voters acting by themselves during an exceptional situation or a disaster \
           situation, under Ley 131/2019."
         basis := [c108, l256, l213, l214, c218, l236ceases, l236reform, c228, l249, cfamily]
         searched := searches
         applies := fun _ l => l.exceptional
         outcome := fun _ l =>
           .determined
             { initiative := noVote
               referendum := noVote
               agenda :=
                 if l.reform then .undetermined [suspended] else .undetermined [replaced]
               mandatory := mandatory2020 }
             [c218, l236ceases, l236reform, c228, l249, cfamily] }] }

/-- The rule from 27 September 2022, when the family code that the voters ratified came into
force. -/
def sinceFamilyCode : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 9, day := 27 } }
    general :=
      { name := "bill"
        summary := "Voters acting by themselves, who propose a law, once the family code was \
          ratified."
        basis := [c108, l256, l213, l214, c164, l117, l124, l134, l146, c226, c227, l244, l239,
          l241, c228, l249, f45]
        searched := searches
        outcome := fun _ _ =>
          .determined
            { initiative := noVote
              referendum := noVote
              agenda := bill
              mandatory := mandatory2022 }
            [c164, l117, c228, l249, f45] }
    exceptions :=
      [{ name := "constitutional-reform"
         summary := "Voters acting by themselves, who propose a reform of the Constitution that \
           the Assembly has not rejected before, once the family code was ratified."
         basis := [c108, l256, l213, l214, c226, c227, l244, l247, l248, c229, c228, l249, f45]
         searched := searches
         applies := fun _ l => l.reform && !l.rejectedBefore && !l.exceptional
         outcome := fun _ _ =>
           .determined
             { initiative := noVote
               referendum := noVote
               agenda := proposal
               mandatory := mandatory2022 }
             [c227, l244, c228, l249, f45] },
       { name := "rejected-before"
         summary := "Voters acting by themselves, who propose a reform of the Constitution that \
           the Assembly already rejected, or one with similar aims, once the family code was \
           ratified."
         basis := [c108, l256, l213, l214, l248again, c228, l249, f45]
         searched := searches
         applies := fun _ l => l.reform && l.rejectedBefore && !l.exceptional
         outcome := fun _ _ =>
           .determined
             { initiative := noVote
               referendum := noVote
               agenda := .undetermined [refused]
               mandatory := mandatory2022 }
             [l248again, c228, l249, f45] },
       { name := "exceptional-situation"
         summary := "Voters acting by themselves during an exceptional situation or a disaster \
           situation, once the family code was ratified."
         basis := [c108, l256, l213, l214, c218, l236ceases, l236reform, c228, l249, f45]
         searched := searches
         applies := fun _ l => l.exceptional
         outcome := fun _ l =>
           .determined
             { initiative := noVote
               referendum := noVote
               agenda :=
                 if l.reform then .undetermined [suspended] else .undetermined [replaced]
               mandatory := mandatory2022 }
             [c218, l236ceases, l236reform, c228, l249, f45] }] }

/-- Cuba's direct democracy cell. The standard question is about voters who propose a law, on an
ordinary day. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 2019, month := 4, day := 10 } }
    Local := Local
    fromStandard := fun _ _ => { reform := false, rejectedBefore := false, exceptional := false }
    versions := [since2019, sinceElectoralLaw, sinceAssemblyLaw, sinceFamilyCode] }

end OWL.World.CU.Cells.CivicDirectDemocracy
