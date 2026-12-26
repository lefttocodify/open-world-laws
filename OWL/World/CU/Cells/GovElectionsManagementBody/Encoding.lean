import OWL.World.CU.Cells.GovElectionsManagementBody.Local

/-!
# Cuba's election management body: the encoding

Until 9 April 2019 the electoral commissions of the Ley No. 72 of 1992 run the elections, with the
Comisión Electoral Nacional at their head. The Consejo de Estado designates its seventeen members by
a vote when it calls elections, and it ceases when its work is done; no text held says who proposes
them, and how they may be removed is left to a person. The Constitution of 2019 gives the elections
to a permanent organ, the Consejo Electoral Nacional, whose members the National Assembly or,
between its sessions, the Consejo de Estado elects and revokes. The Ley Electoral, in force from 13
July 2019, gives it twenty-one members for five years: a president, a vice-president and a
secretary, whom the President of the Republic proposes, and eighteen others, whom the president of
the council proposes. The Ley No. 131/2019 and the Ley No. 136/2020 add to who elects between
sessions and to who proposes, and leave to a person who elects the vice-president and the secretary
between sessions, as the Ley Electoral does. The Assembly ratifies what the Consejo de Estado elects
between its sessions. The first council was elected in 2019 on another proposal. What holds during
an exceptional or disaster situation is left to a person.
-/

namespace OWL.World.CU.Cells.GovElectionsManagementBody

open OWL OWL.Topics.Gov.Elections.ManagementBody.V1

/-- Ley No. 72, article 16: the electoral commissions organise, direct and validate the elections.
-/
def l16 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-16"
    version := "1992-11-02", language := "es"
    quote := "Para organizar, dirigir y validar los procesos electorales que se celebren a fin de \
      cubrir los cargos electivos en los órganos del Poder Popular, así como su constitución, y \
      para la realización de referendos se crean las Comisiones Electorales siguientes: a) \
      Comisión Electoral Nacional, que dicta las normas y dispone lo necesario" }

/-- Ley No. 72, article 19: the commissions cease once their objectives are met. -/
def l19 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-19"
    version := "1992-11-02", language := "es"
    quote := "Las Comisiones Electorales cesan en sus funciones una vez cumplidos los objetivos \
      para los cuales fueron creadas" }

/-- Ley No. 72, article 20: who sits on the national commission. -/
def l20 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-20"
    version := "1992-11-02", language := "es"
    quote := "está integrada por un Presidente, un Vicepresidente, un Secretario y catorce (14) \
      vocales" }

/-- Ley No. 72, article 21: the Consejo de Estado designates the national commission. -/
def l21 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-21"
    version := "1992-11-02", language := "es"
    quote := "El Consejo de Estado una vez que dicta la convocatoria a elecciones designa a la \
      Comisión Electoral Nacional." }

/-- Ley No. 72, article 22 k): the national commission verifies the election of the deputies and
reports the results. -/
def l22 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-22"
    version := "1992-11-02", language := "es"
    quote := "verificar la validez de la elección de los Diputados a la Asamblea Nacional del \
      Poder Popular, practicar el escrutinio nacional en los casos de referendos y los cómputos \
      en las elecciones e informar los resultados al Consejo de Estado" }

/-- Ley No. 72, article 32: whoever designated a member relieves them if they are nominated as a
candidate. -/
def l32 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-32"
    version := "1992-11-02", language := "es"
    quote := "este debe ser relevado en esas funciones por quien lo designó" }

/-- Ley No. 72, article 123: the municipal commissions make the final count and proclaim the
deputies. -/
def l123 : Cite :=
  { source := "CU", provision := "go-1992-ex9-ley-72/articulo-123"
    version := "1992-11-02", language := "es"
    quote := "las Comisiones Electorales Municipales realizan el cómputo final de la votación y \
      proclaman los Delegados a las Asambleas Provinciales y los Diputados a la Asamblea Nacional \
      del Poder Popular que han resultado electos" }

/-- Constitution of 1976, article 91 of the print since 1992: the Consejo de Estado decides by a
simple majority of its members. -/
def e91 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-89"
    version := "1992-07-13", language := "es"
    quote := "Todas las decisiones del Consejo de Estado son adoptadas por el voto favorable de \
      la mayoría simple de sus integrantes." }

/-- Constitution of 1976, article 101 of the print since 1992: the Consejo de Defensa Nacional
directs the country in a war or an emergency. -/
def e101 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-101-de-1992"
    version := "1992-07-13", language := "es"
    quote := "se constituye y prepara desde tiempo de paz para dirigir el país en las \
      condiciones de estado de guerra, durante la guerra, la movilización general o el \
      estado de emergencia. La ley regula su organización y funciones." }

/-- Ley No. 75, article 25: the Consejo de Defensa Nacional during the exceptional situations. -/
def d25 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-25"
    version := "1995-02-24", language := "es"
    quote := "El Consejo de Defensa Nacional durante las situaciones excepcionales es el máximo \
      órgano de poder estatal y político" }

/-- Constitution, article 109 g): the National Assembly elects the members of the council. -/
def c109 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "elige al Presidente y a los demás integrantes del Consejo Electoral Nacional" }

/-- Constitution, article 109 j): the National Assembly revokes or replaces those it elected. -/
def c109revoke : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "revoca o sustituye a las personas elegidas o designadas por ella" }

/-- Constitution, article 110 a): the Assembly's decisions pass by a simple majority of votes. -/
def c110 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-110"
    version := "2019-04-10", language := "es"
    quote := "las leyes y acuerdos que emite, salvo las excepciones previstas en la Constitución, \
      se adoptan por mayoría simple de votos" }

/-- Constitution, article 110 c): the Assembly sits with more than half of all the deputies. -/
def c110quorum : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-110"
    version := "2019-04-10", language := "es"
    quote := "para celebrar sus sesiones se requiere la presencia de más de la mitad del número \
      total de los diputados que la integran" }

/-- Constitution, article 120, second paragraph: the Assembly is to ratify the agreements of the
Consejo de Estado. -/
def c120 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-120"
    version := "2019-04-10", language := "es"
    quote := "Los decretos-leyes y acuerdos que adopte el Consejo de Estado se someten a la \
      ratificación de la Asamblea Nacional en la sesión más próxima." }

/-- Constitution, article 122 k): between sessions the Consejo de Estado elects and revokes in the
place of the Assembly. -/
def c122 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-122"
    version := "2019-04-10", language := "es"
    quote := "elegir, designar, suspender, revocar o sustituir, entre uno y otro período de \
      sesiones de la Asamblea Nacional del Poder Popular, a quienes deban ocupar los cargos que \
      le corresponde a esta decidir" }

/-- Constitution, article 122 k): the president of the council it may only suspend. -/
def c122president : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-122"
    version := "2019-04-10", language := "es"
    quote := "al Presidente del Consejo Electoral Nacional, solo los puede suspender del \
      ejercicio de sus responsabilidades" }

/-- Constitution, article 122 k), second paragraph: the Consejo de Estado reports to the Assembly on
those it elects or revokes. -/
def c122report : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-122"
    version := "2019-04-10", language := "es"
    quote := "En todos los casos, da cuenta a la Asamblea Nacional del Poder Popular en su \
      sesión más próxima, a los efectos que corresponda" }

/-- Constitution, article 123: the Consejo de Estado decides by a simple majority of its members. -/
def c123 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-123"
    version := "2019-04-10", language := "es"
    quote := "Todas las decisiones del Consejo de Estado son adoptadas por el voto favorable de \
      la mayoría simple de sus integrantes." }

/-- Constitution, article 128 f): the President of the Republic proposes the election and the
revocation of the council's president. -/
def c128 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-128"
    version := "2019-04-10", language := "es"
    quote := "proponer a la Asamblea Nacional del Poder Popular o al Consejo de Estado, según \
      corresponda, la elección, designación, suspensión, revocación o sustitución en sus \
      funciones del Primer Ministro, del Presidente del Tribunal Supremo Popular, del Fiscal \
      General de la República, del Contralor General de la República, del Presidente del Consejo \
      Electoral Nacional" }

/-- Constitution, article 211: the council organises, directs and supervises the elections. -/
def c211 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-211"
    version := "2019-04-10", language := "es"
    quote := "El Consejo Electoral Nacional es el órgano del Estado que tiene como misión \
      fundamental organizar, dirigir y supervisar las elecciones" }

/-- Constitution, article 212: the council reports the result to the nation. -/
def c212 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-212"
    version := "2019-04-10", language := "es"
    quote := "una vez culminado cada proceso electoral, informa de su resultado a la nación" }

/-- Constitution, article 213, first paragraph: who sits on the council. -/
def c213 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-213"
    version := "2019-04-10", language := "es"
    quote := "El Consejo Electoral Nacional está integrado por el Presidente, el Vicepresidente, \
      el Secretario y los vocales previstos en la ley." }

/-- Constitution, article 213, second paragraph: who elects and revokes the members. -/
def c213elected : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-213"
    version := "2019-04-10", language := "es"
    quote := "Los integrantes del Consejo Electoral Nacional son elegidos y revocados, según \
      corresponda, por la Asamblea Nacional del Poder Popular o, en su caso, por el Consejo de \
      Estado." }

/-- Constitution, article 214: the law regulates how the electoral authorities are made up and
designated. -/
def c214 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-214"
    version := "2019-04-10", language := "es"
    quote := "La organización, funcionamiento, integración y designación de las autoridades \
      electorales, a todos los niveles, se regula en la ley." }

/-- Constitution, article 218, second paragraph: the Consejo de Defensa Nacional takes on the powers
of the organs of the State. -/
def c218 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-218"
    version := "2019-04-10", language := "es"
    quote := "Durante las situaciones excepcionales y de desastre dirige al país y asume las \
      atribuciones que le corresponden a los órganos del Estado, con excepción de la facultad \
      constituyente." }

/-- Constitution, first transitional provision: a new Ley Electoral is to regulate the election of
the members of the council. -/
def transitional1 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/disposicion-transitoria-primera"
    version := "2019-04-10", language := "es"
    quote := "la Asamblea Nacional del Poder Popular aprueba una nueva Ley Electoral, en la que \
      regule la elección de los diputados a la Asamblea Nacional, su Presidente, Vicepresidente y \
      Secretario; el Consejo de Estado, el Presidente y Vicepresidente de la República, los \
      miembros del Consejo Electoral Nacional" }

/-- Ley Electoral of 2019, article 27.1: the members serve five years. -/
def e27 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-27"
    version := "2019-07-13", language := "es"
    quote := "sus miembros se eligen o designan según corresponda por un período de cinco (5) \
      años" }

/-- Ley Electoral of 2019, article 34.1: the council organises, directs and supervises the
elections. -/
def e34 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-34"
    version := "2019-07-13", language := "es"
    quote := "El Consejo Electoral Nacional es el órgano del Estado que tiene como misión \
      fundamental organizar, dirigir y supervisar las elecciones" }

/-- Ley Electoral of 2019, article 35 l): the council publishes the results. -/
def e35 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-35"
    version := "2019-07-13", language := "es"
    quote := "hacer público el resultado preliminar y final de las elecciones" }

/-- Ley Electoral of 2019, article 36.1: twenty-one members. -/
def e36 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-36"
    version := "2019-07-13", language := "es"
    quote := "El Consejo Electoral Nacional se compone de veintiún (21) miembros electos por la \
      Asamblea Nacional del Poder Popular o el Consejo de Estado según corresponda; lo integran \
      un presidente, un vicepresidente, un secretario y dieciocho (18) vocales." }

/-- Ley Electoral of 2019, article 36.2: how the president, the vice-president and the secretary are
elected. -/
def e36chairs : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-36"
    version := "2019-07-13", language := "es"
    quote := "El presidente, vicepresidente y secretario son electos por la Asamblea Nacional del \
      Poder Popular a propuesta del presidente de la República" }

/-- Ley Electoral of 2019, article 36.2: how the other members are elected. -/
def e36others : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-36"
    version := "2019-07-13", language := "es"
    quote := "los demás integrantes se eligen por el mismo órgano o su Consejo de Estado, a \
      propuesta del presidente del Consejo Electoral Nacional una vez electo" }

/-- Ley Electoral of 2019, article 51 l): the municipal councils proclaim the deputies, once the
national one validates them. -/
def e51 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-51"
    version := "2019-07-13", language := "es"
    quote := "proclamar la elección de los diputados a la Asamblea Nacional del Poder Popular, a \
      los que, una vez validados por el Consejo Electoral Nacional, le expiden el certificado de \
      su elección" }

/-- Ley Electoral of 2019, article 227.1: the President of the Republic proposes three of the
members. -/
def e227 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-227"
    version := "2019-07-13", language := "es"
    quote := "El presidente de la República propone a la Asamblea Nacional del Poder Popular los \
      candidatos para la elección del presidente, vicepresidente y secretario del Consejo \
      Electoral Nacional." }

/-- Ley Electoral of 2019, article 227.2: the proposal is approved by a simple majority. -/
def e227vote : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-227"
    version := "2019-07-13", language := "es"
    quote := "se somete a votación pública y es aprobada por mayoría simple" }

/-- Ley Electoral of 2019, article 227.3: the election is by secret vote. -/
def e227secret : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-227"
    version := "2019-07-13", language := "es"
    quote := "La elección de estos cargos se realiza por el voto libre, igual, directo y secreto." }

/-- Ley Electoral of 2019, article 228.1: the council's president proposes the other members. -/
def e228 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-228"
    version := "2019-07-13", language := "es"
    quote := "El presidente del Consejo Electoral Nacional electo presenta a la Asamblea Nacional \
      del Poder Popular o al Consejo de Estado, según proceda, las propuestas del resto de los \
      miembros del Consejo Electoral Nacional." }

/-- Ley Electoral of 2019, article 228.2: their election follows the article before. -/
def e228same : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-228"
    version := "2019-07-13", language := "es"
    quote := "En esta elección se actúa conforme a lo establecido en el artículo anterior." }

/-- Ley Electoral of 2019, article 231.2: the Assembly elects a new vice-president at its next
session. -/
def e231 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-231"
    version := "2019-07-13", language := "es"
    quote := "la Asamblea Nacional del Poder Popular elige al sustituto en la sesión más próxima" }

/-- Ley Electoral of 2019, first transitional provision: how the first council is elected. -/
def t1 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/disposicion-transitoria-primera"
    version := "2019-07-13", language := "es"
    quote := "En el año 2019, serán elegidos por la Asamblea Nacional del Poder Popular, a \
      propuesta del presidente de los Consejos de Estado y de Ministros, el presidente y demás \
      integrantes del Consejo Electoral Nacional." }

/-- Ley No. 131/2019, article 18.1: the Assembly's decisions pass by a simple majority of votes. -/
def n18 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-18"
    version := "2020-01-16", language := "es"
    quote := "que se aprueban por mayoría simple de votos, salvo las excepciones previstas en la \
      Constitución de la República" }

/-- Ley No. 131/2019, article 20.1 g): the Assembly elects the members of the council. -/
def n20 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-20"
    version := "2020-01-16", language := "es"
    quote := "al presidente y demás integrantes del Consejo Electoral Nacional" }

/-- Ley No. 131/2019, article 21: the Assembly revokes or replaces those it elected. -/
def n21 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-21"
    version := "2020-01-16", language := "es"
    quote := "revoca o sustituye a las personas que en su día eligió o designó de conformidad con \
      lo previsto en el artículo precedente" }

/-- Ley No. 131/2019, article 22: the Assembly elects and revokes by direct and secret vote. -/
def n22 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-22"
    version := "2020-01-16", language := "es"
    quote := "Cuando la Asamblea Nacional del Poder Popular ejerce las atribuciones de elegir o \
      revocar, lo hace mediante votación directa y secreta de los diputados." }

/-- Ley No. 131/2019, article 108: when the Assembly passes a proposal. -/
def n108 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-108"
    version := "2020-01-16", language := "es"
    quote := "se considera aprobada la propuesta si obtiene el cincuenta (50) por ciento más uno \
      (1) de los votos válidos emitidos por los diputados presentes" }

/-- Ley No. 131/2019, article 181: the Assembly ratifies by its ordinary vote. -/
def n181 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-181"
    version := "2020-01-16", language := "es"
    quote := "decide en votación ordinaria si ratifica o no los decretos-leyes y acuerdos que se \
      le sometan" }

/-- Ley No. 131/2019, article 188.1: the Consejo de Estado submits its agreements to the Assembly's
ratification. -/
def n188 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-188"
    version := "2020-01-16", language := "es"
    quote := "en cada sesión de la Asamblea Nacional somete a la ratificación de esta los \
      decretos-leyes y acuerdos adoptados" }

/-- Ley No. 131/2019, article 236.1: the Assembly and the Consejo de Estado cease their functions
and the Consejo de Defensa Nacional takes them on. -/
def n236 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-236"
    version := "2020-01-16", language := "es"
    quote := "La Asamblea Nacional del Poder Popular y el Consejo de Estado cesan en sus \
      funciones, al decretarse las situaciones excepcionales y de desastres, de conformidad con \
      lo previsto en la Constitución de la República y asume sus funciones el Consejo de Defensa \
      Nacional." }

/-- Ley No. 131/2019, article 262.1: the Consejo de Estado decides by decree-laws and agreements. -/
def n262 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-262"
    version := "2020-01-16", language := "es"
    quote := "El Consejo de Estado adopta sus decisiones mediante decretos-leyes y acuerdos que \
      se aprueban por el voto favorable de la mayoría simple de sus integrantes." }

/-- Ley No. 131/2019, article 308.2 a): between sessions the Consejo de Estado elects or revokes the
members of the council. -/
def n308 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-308"
    version := "2020-01-16", language := "es"
    quote := "En razón de lo anterior, elige o revoca a: a) Los integrantes del Consejo Electoral \
      Nacional" }

/-- Ley No. 131/2019, article 308.5: the Consejo de Estado reports to the Assembly on those it
elects or revokes. -/
def n308report : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-308"
    version := "2020-01-16", language := "es"
    quote := "En todos los casos da cuenta a la Asamblea Nacional a los efectos que corresponda." }

/-- Ley No. 136/2020, article 23 f): the President of the Republic proposes the election and the
revocation of the council's president. -/
def p23 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-23"
    version := "2020-12-24", language := "es"
    quote := "proponer a la Asamblea Nacional del Poder Popular o al Consejo de Estado, según \
      corresponda, la elección, designación, suspensión, revocación o sustitución en sus \
      funciones del Primer Ministro, del Presidente del Tribunal Supremo Popular, del Fiscal \
      General de la República, del Contralor General de la República, del Presidente del Consejo \
      Electoral Nacional" }

/-- Ley No. 136/2020, article 24 p): the President of the Republic proposes the election and the
revocation of the vice-president and the secretary. -/
def p24 : Cite :=
  { source := "CU", provision := "goc-2020-933-o89/articulo-24"
    version := "2020-12-24", language := "es"
    quote := "proponer a la Asamblea Nacional del Poder Popular o al Consejo de Estado la \
      elección, suspensión o revocación del Vicepresidente y Secretario del Consejo Electoral \
      Nacional, según corresponda" }

/-- Acuerdo IX-50 of 2019 of the National Assembly: it ratifies the agreements that the Consejo de
Estado adopted from 8 July to 13 December 2019. -/
def ix50 : Cite :=
  { source := "CU", provision := "goc-2020-25-o2/precepto"
    version := "2020-01-13", language := "es"
    quote := "Ratificar los decretos-leyes y acuerdos adoptados por el Consejo de Estado" }

/-- Acuerdo IX-165 of the National Assembly: agreements that release and elect authorities of this
council are among those of 2022 that it ratifies. -/
def ix165 : Cite :=
  { source := "CU", provision := "goc-2023-254-o28/precepto"
    version := "2023-03-31", language := "es"
    quote := "cuatro (4) liberando y eligiendo a autoridades electorales del Consejo Electoral \
      Nacional" }

/-- The Consejo de Estado's own rules until 9 April 2019, which the mirror does not hold. -/
def ownRules : Blocker :=
  .gap "the rules of its own that article 90 p) of the Constitution of 1976 has the Consejo de \
    Estado approve, among them its agreement of 20 August 2018, Reglamento de funcionamiento \
    interno del Consejo de Estado, which the second final provision of the Ley No. 131/2019 \
    repeals, so far as each was in force from 2 November 1992 to 9 April 2019, and which the text \
    mirror does not hold: whether they say who proposes the members of the Comisión Electoral \
    Nacional to the Consejo de Estado, and how the Consejo de Estado may remove them"

/-- How the members of the national commission may be removed. -/
def relief : Blocker :=
  .human l32 "debe ser relevado en esas funciones por quien lo designó"
    "Whether the Consejo de Estado may remove a member of the Comisión Electoral Nacional for any \
    reason. Article 32 of the Ley No. 72 has whoever designated a member relieve them when they \
    are nominated as a candidate, and gives no other cause. On one reading the body that \
    designates may also relieve for other reasons, as article 22 e) has the national commission \
    replace the members of the provincial commissions, whom it designates, when that is called \
    for. On the other that cause is the only one, since no article gives the Consejo de Estado \
    such a power over the national commission. The Constitution of 1976 does not settle it: \
    article 90 names no such power, and article 68 c) lets those who are elected be revoked at \
    any time, and these members are designated."

/-- How long a member of the national commission serves, which the answer has no form for. -/
def untilDone : Blocker :=
  .human l19 "cesan en sus funciones una vez cumplidos los objetivos para los cuales fueron creadas"
    "How long a member of the Comisión Electoral Nacional serves. The text gives the end: the \
    commission ceases once it has met the objectives it was created for, and the Consejo de \
    Estado designates another when it next calls elections. That is neither a term in years, nor \
    an age, nor the end of another actor's term, the ends that the answer can hold. Core has no \
    kind for an answer the text gives and a cell cannot write, so `human` stands in for it."

/-- Who elects the vice-president and the secretary between sessions, under the Ley Electoral of
2019. -/
def recessElector : Blocker :=
  .human c122 "entre uno y otro período de sesiones de la Asamblea Nacional del Poder Popular"
    "Whether the Consejo de Estado elects the vice-president and the secretary of the Consejo \
    Electoral Nacional between two sessions of the National Assembly. Article 122 k) of the \
    Constitution lets it fill the posts that the Assembly decides, and of this council sets apart \
    only the president. But articles 36.2 and 227.1 of the Ley Electoral name the Assembly alone \
    for these two, and articles 231.2 and 231.3 have the Assembly elect a new one at its next \
    session, so the election can also be read to wait for that session. Whether another body \
    confirms goes with it: the Assembly ratifies what the Consejo de Estado elects, by article \
    120 of the Constitution, and no other body decides where the Assembly itself elects."

/-- Who elects the vice-president and the secretary between sessions, from the Ley No. 131/2019 to
the Ley No. 136/2020. -/
def recessElectorSince2020 : Blocker :=
  .human n308 "Los integrantes del Consejo Electoral Nacional"
    "Whether the Consejo de Estado elects the vice-president and the secretary of the Consejo \
    Electoral Nacional between two sessions of the National Assembly. Article 308.2 a) of the Ley \
    No. 131/2019 has it elect the members of this council then, without setting these two apart. \
    But articles 36.2 and 227.1 of the Ley Electoral name the Assembly alone for them, and \
    articles 231.2 and 231.3 have the Assembly elect a new one at its next session, so the \
    election can also be read to wait for that session. Whether another body confirms goes with \
    it: the Assembly ratifies what the Consejo de Estado elects, by article 120 of the \
    Constitution, and no other body decides where the Assembly itself elects."

/-- Who elects the vice-president and the secretary between sessions, since the Ley No. 136/2020. -/
def recessElectorSince136 : Blocker :=
  .human p24 "según corresponda"
    "Whether the Consejo de Estado elects the vice-president and the secretary of the Consejo \
    Electoral Nacional between two sessions of the National Assembly. Article 24 p) of the Ley \
    No. 136/2020 has the President of the Republic propose their election to the Assembly or to \
    the Consejo de Estado, and does not say which of the two elects, or when. Article 308.2 a) of \
    the Ley No. 131/2019 has the Consejo de Estado elect the members of this council between \
    sessions, without setting these two apart. But articles 36.2 and 227.1 of the Ley Electoral \
    name the Assembly alone for them, and articles 231.2 and 231.3 have the Assembly elect a new \
    one at its next session, so the election can also be read to wait for that session. Whether \
    another body confirms goes with it: the Assembly ratifies what the Consejo de Estado elects, \
    by article 120 of the Constitution, and no other body decides where the Assembly itself \
    elects."

/-- Who runs the elections in a war or an emergency, before the Ley No. 75. -/
def runner1992 : Blocker :=
  .human e101 "dirigir el país en las condiciones de estado de guerra"
    "Whether the electoral commissions still run the elections in a state of war, a war, a \
    general mobilisation or a state of emergency. The Consejo de Defensa Nacional then directs the \
    country, so it can be read to direct the elections too. But article 16 of the Ley No. 72 gives \
    them to the commissions with no exception, and article 101 of the Constitution of 1976 leaves \
    that council's functions to the law, so they can also be read to stay with the commissions."

/-- Who designates and removes the members in a war or an emergency, before the Ley No. 75. -/
def elector1992 : Blocker :=
  .human e101 "dirigir el país en las condiciones de estado de guerra"
    "Whether the Consejo de Defensa Nacional designates and removes the members of the Comisión \
    Electoral Nacional in a state of war, a war, a general mobilisation or a state of emergency. \
    It then directs the country, so it can be read to hold the Consejo de Estado's power to \
    designate them. But article 21 of the Ley No. 72 names the Consejo de Estado alone, and no \
    article of the Constitution of 1976 says that the Consejo de Estado ceases its functions, so \
    the power can also be read to stay with it."

/-- Who runs the elections during an exceptional situation, from the Ley No. 75 to the Constitution
of 2019. -/
def runner1995 : Blocker :=
  .human d25 "es el máximo órgano de poder estatal y político"
    "Whether the electoral commissions still run the elections during an exceptional situation. \
    The Consejo de Defensa Nacional is then the highest organ of state and political power, so it \
    can be read to direct the elections too. But article 16 of the Ley No. 72 gives them to the \
    commissions with no exception, and the Ley No. 75 does not name them, so they can also be read \
    to stay with the commissions."

/-- Who designates and removes the members during an exceptional situation, from the Ley No. 75 to
the Constitution of 2019. -/
def elector1995 : Blocker :=
  .human d25 "es el máximo órgano de poder estatal y político"
    "Whether the Consejo de Defensa Nacional designates and removes the members of the Comisión \
    Electoral Nacional during an exceptional situation. It is then the highest organ of state and \
    political power, so it can be read to hold the Consejo de Estado's power to designate them. \
    But article 21 of the Ley No. 72 names the Consejo de Estado alone, and articles 16, 19 and 22 \
    of the Ley No. 75 have the Consejo de Estado go on acting in such a situation, so the power \
    can also be read to stay with it."

/-- The law on such situations before the Ley No. 75, which the mirror does not hold. -/
def specialRules1992 : Blocker :=
  .gap "the law that regulated the organisation and functions of the Consejo de Defensa \
    Nacional, which article 101 of the Constitution of 1976 calls for, and the one on the \
    state of emergency, which its article 67 calls for, so far as each was in force from 2 \
    November 1992 to 23 February 1995: whether they say who runs the elections, and who proposes, \
    designates and removes the members of the Comisión Electoral Nacional, during such a \
    situation, and which the text mirror does not hold"

/-- The special rules for exceptional situations from the Ley No. 75 to 9 April 2019, which the
mirror does not hold. -/
def specialRules1995 : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, \
    De la Defensa Nacional, has the Consejo de Estado approve, and any other special \
    legislation for exceptional situations that article 13 of that law refers to, so far as \
    each was in force from 24 February 1995 to 9 April 2019: whether they say who runs the \
    elections, and who proposes, designates and removes the members of the Comisión Electoral \
    Nacional, during such a situation, and which the text mirror does not hold"

/-- Who runs the elections during an exceptional or disaster situation. -/
def runner : Blocker :=
  .human c218 "asume las atribuciones que le corresponden a los órganos del Estado"
    "Whether the Consejo Electoral Nacional still runs the elections during an exceptional or \
    disaster situation. Article 211 of the Constitution calls it an organ of the State, and the \
    Consejo de Defensa Nacional takes on the powers of the organs of the State, all but the \
    constituent one. But article 212 gives the Consejo Electoral Nacional functional independence \
    from any other organ, and no provision read names it among the bodies that cease."

/-- Who elects and revokes the members during an exceptional or disaster situation, on the
Constitution alone. -/
def elector : Blocker :=
  .human c218 "asume las atribuciones que le corresponden a los órganos del Estado"
    "Whether the Consejo de Defensa Nacional elects and revokes the members of the Consejo \
    Electoral Nacional during an exceptional or disaster situation. To elect and revoke them is a \
    power of the National Assembly and the Consejo de Estado, and the Consejo de Defensa Nacional \
    takes on the powers of the organs of the State, all but the constituent one. But article 213 \
    names the Assembly and the Consejo de Estado alone, so it can also be read to wait until the \
    situation ends."

/-- Who elects and revokes the members during an exceptional or disaster situation, since the Ley
No. 131/2019. -/
def electorSince2020 : Blocker :=
  .human n236 "asume sus funciones el Consejo de Defensa Nacional"
    "Whether the Consejo de Defensa Nacional elects and revokes the members of the Consejo \
    Electoral Nacional during an exceptional or disaster situation. The National Assembly and the \
    Consejo de Estado cease their functions, to elect and revoke these members among them, and \
    the Consejo de Defensa Nacional takes them on. But article 213 of the Constitution names the \
    Assembly and the Consejo de Estado alone, so it can also be read to wait until the situation \
    ends."

/-- Who proposes the members during such a situation. -/
def proposer : Blocker :=
  .human c218 "asume las atribuciones que le corresponden a los órganos del Estado"
    "Whether, if the Consejo de Defensa Nacional elects the members of the Consejo Electoral \
    Nacional during an exceptional or disaster situation, those who propose them on an ordinary \
    day still do. The provisions on the proposals are written for an election by the National \
    Assembly or the Consejo de Estado."

/-- The rules on the Consejo de Defensa Nacional and on disaster situations that the mirror does not
hold. -/
def councilRules : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De la \
    Defensa Nacional, has the Consejo de Estado approve; the special legislation for exceptional \
    situations that article 13 of that law refers to; the laws that articles 219, 222 and 223 of \
    the Constitution call for, on that council, on the exceptional situations and on the \
    situations of disaster; and, until 18 January 2023, the Directiva 1 of the President of that \
    council of 8 April 2010, on the reduction of disasters: so far as each is in force on or \
    after 10 April 2019 and is not the Ley No. 75, whether they say who runs the elections, and \
    who proposes, elects and revokes the members of the Consejo Electoral Nacional, during an \
    exceptional or disaster situation, and which the text mirror does not hold"

/-- More than half of the votes cast: a simple majority of votes. -/
def halfOfVotes : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }

/-- More than half of the valid votes, as the Ley No. 131/2019 counts a majority in the Assembly. -/
def halfOfValid : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }

/-- More than half of all the members. -/
def halfOfMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- The Assembly votes on one name, by a simple majority of the votes, with its quorum. -/
def assemblyVote : Step := .vote .legislature [halfOfVotes] [halfOfMembers]

/-- The Assembly votes on one name, by the majority and the quorum of the Ley No. 131/2019. -/
def assemblyVoteSince2020 : Step := .vote .legislature [halfOfValid] [halfOfMembers]

/-- The Consejo de Estado votes on one name, by a simple majority of its members. -/
def councilVote : Step := .vote (.other "Consejo de Estado") [halfOfMembers]

/-- The National Assembly ratifies at its next session what the Consejo de Estado elected. -/
def ratified2019 : Outcome (List Step) :=
  .determined [assemblyVote] [c120, c110, c110quorum]

/-- The same, under the Ley Electoral of 2019. -/
def ratifiedLaw127 : Outcome (List Step) :=
  .determined [assemblyVote] [c120, ix50, c110, c110quorum]

/-- The same, since the Ley No. 131/2019 says how that Assembly votes. -/
def ratifiedLaw131 : Outcome (List Step) :=
  .determined [assemblyVoteSince2020] [c120, n188, n262, n181, ix50, n108, c110quorum]

/-- The same, since the Ley No. 136/2020. -/
def ratifiedLaw136 : Outcome (List Step) :=
  .determined [assemblyVoteSince2020] [c120, n188, n262, n181, ix50, ix165, n108, c110quorum]

/-- The President of the Republic proposes. -/
def presidentMoves : Step := .initiative [.actor .headOfState]

/-- Under the Ley No. 72, the seventeen members of the national commission. -/
def commission : Route :=
  { seats := .determined (.exactly 17) [l20]
    appointment :=
      { nominate := .undetermined [ownRules]
        appoint := .determined [councilVote] [l21, e91]
        confirm := .determined [] [l21]
        term := .undetermined [untilDone]
        remove := .undetermined [relief, ownRules] } }

/-- The same seats in a war or an emergency, before the Ley No. 75. -/
def commissionSituation1992 : Route :=
  { seats := .determined (.exactly 17) [l20]
    appointment :=
      { nominate := .undetermined [ownRules, specialRules1992]
        appoint := .undetermined [elector1992, specialRules1992]
        confirm := .undetermined [elector1992, specialRules1992]
        term := .undetermined [untilDone]
        remove := .undetermined [elector1992, specialRules1992, relief, ownRules] } }

/-- The same seats during an exceptional situation, from the Ley No. 75 on. -/
def commissionSituation1995 : Route :=
  { seats := .determined (.exactly 17) [l20]
    appointment :=
      { nominate := .undetermined [ownRules, specialRules1995]
        appoint := .undetermined [elector1995, specialRules1995]
        confirm := .undetermined [elector1995, specialRules1995]
        term := .undetermined [untilDone]
        remove := .undetermined [elector1995, specialRules1995, relief, ownRules] } }

/-- Under the Constitution alone, the council's president. -/
def chair2019 : Route :=
  { seats := .determined (.exactly 1) [c213]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [c128]
        appoint := .determined [.elect .legislature] [c109, c213elected]
        confirm := .determined [] [c213elected]
        term := .delegated (.body .legislature) [c214, transitional1]
        remove := .determined [.atWill [presidentMoves, assemblyVote]]
          [c109revoke, c213elected, c110, c110quorum, c128, c122president] } }

/-- Under the Constitution alone, the vice-president and the secretary. -/
def deputies2019 : Route :=
  { seats := .determined (.exactly 2) [c213]
    appointment :=
      { nominate := .delegated (.body .legislature) [c214, transitional1]
        appoint := .determined [.elect .legislature] [c109, c213elected]
        confirm := .determined [] [c213elected]
        term := .delegated (.body .legislature) [c214, transitional1]
        remove := .determined [.atWill [assemblyVote], .atWill [councilVote]]
          [c109revoke, c213elected, c110, c110quorum, c122, c123] } }

/-- Under the Constitution alone, the other members, as many as the law says. -/
def vocales2019 : Route :=
  { seats := .delegated (.body .legislature) [c213, transitional1]
    appointment :=
      { nominate := .delegated (.body .legislature) [c214, transitional1]
        appoint := .determined [.elect .legislature] [c109, c213elected]
        confirm := .determined [] [c213elected]
        term := .delegated (.body .legislature) [c214, transitional1]
        remove := .determined [.atWill [assemblyVote], .atWill [councilVote]]
          [c109revoke, c213elected, c110, c110quorum, c122, c123] } }

/-- Under the Constitution alone, the vice-president and the secretary elected between sessions. -/
def deputiesRecess2019 : Route :=
  { seats := .determined (.exactly 2) [c213]
    appointment :=
      { nominate := .delegated (.body .legislature) [c214, transitional1]
        appoint := .determined [.elect (.other "Consejo de Estado")] [c122, c213elected]
        confirm := ratified2019
        term := .delegated (.body .legislature) [c214, transitional1]
        remove := .determined [.atWill [assemblyVote], .atWill [councilVote]]
          [c109revoke, c213elected, c110, c110quorum, c122, c123] } }

/-- Under the Constitution alone, the other members elected between sessions. -/
def vocalesRecess2019 : Route :=
  { seats := .delegated (.body .legislature) [c213, transitional1]
    appointment :=
      { nominate := .delegated (.body .legislature) [c214, transitional1]
        appoint := .determined [.elect (.other "Consejo de Estado")] [c122, c213elected]
        confirm := ratified2019
        term := .delegated (.body .legislature) [c214, transitional1]
        remove := .determined [.atWill [assemblyVote], .atWill [councilVote]]
          [c109revoke, c213elected, c110, c110quorum, c122, c123] } }

/-- Under the Constitution alone, the council's president, during an exceptional or disaster
situation. -/
def chairSituation2019 : Route :=
  { seats := .determined (.exactly 1) [c213]
    appointment :=
      { nominate := .undetermined [proposer, councilRules]
        appoint := .undetermined [elector, councilRules]
        confirm := .undetermined [elector, councilRules]
        term := .delegated (.body .legislature) [c214, transitional1]
        remove := .undetermined [elector, councilRules] } }

/-- Under the Constitution alone, the vice-president and the secretary, during such a situation. -/
def deputiesSituation2019 : Route :=
  { seats := .determined (.exactly 2) [c213]
    appointment :=
      { nominate := .delegated (.body .legislature) [c214, transitional1]
        appoint := .undetermined [elector, councilRules]
        confirm := .undetermined [elector, councilRules]
        term := .delegated (.body .legislature) [c214, transitional1]
        remove := .undetermined [elector, councilRules] } }

/-- Under the Constitution alone, the other members, during such a situation. -/
def vocalesSituation2019 : Route :=
  { seats := .delegated (.body .legislature) [c213, transitional1]
    appointment :=
      { nominate := .delegated (.body .legislature) [c214, transitional1]
        appoint := .undetermined [elector, councilRules]
        confirm := .undetermined [elector, councilRules]
        term := .delegated (.body .legislature) [c214, transitional1]
        remove := .undetermined [elector, councilRules] } }

/-- Under the Ley Electoral of 2019, the council's president. -/
def chairLaw127 : Route :=
  { seats := .determined (.exactly 1) [e36]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [c128, e36chairs, e227]
        appoint := .determined [assemblyVote, .elect .legislature]
          [c109, c213elected, e36chairs, e227vote, e227secret, c110, c110quorum]
        confirm := .determined [] [c213elected, e36chairs]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [presidentMoves, assemblyVote]]
          [c109revoke, c213elected, c110, c110quorum, c128, c122president] } }

/-- Under the Ley Electoral of 2019, the vice-president and the secretary. -/
def deputiesLaw127 : Route :=
  { seats := .determined (.exactly 2) [e36]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [e36chairs, e227]
        appoint := .determined [assemblyVote, .elect .legislature]
          [c109, c213elected, e36chairs, e227vote, e227secret, c110, c110quorum]
        confirm := .determined [] [c213elected, e36chairs]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVote], .atWill [councilVote]]
          [c109revoke, c213elected, c110, c110quorum, c122, c123] } }

/-- Under the Ley Electoral of 2019, the other eighteen members. -/
def vocalesLaw127 : Route :=
  { seats := .determined (.exactly 18) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente del Consejo Electoral Nacional")]) [e36others, e228]
        appoint := .determined [assemblyVote, .elect .legislature]
          [c109, c213elected, e36others, e228same, e227vote, e227secret, c110, c110quorum]
        confirm := .determined [] [c213elected, e36others]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVote], .atWill [councilVote]]
          [c109revoke, c213elected, c110, c110quorum, c122, c123] } }

/-- Under the Ley Electoral of 2019, the vice-president and the secretary elected between sessions.
-/
def deputiesRecessLaw127 : Route :=
  { seats := .determined (.exactly 2) [e36]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [e36chairs, e227]
        appoint := .undetermined [recessElector]
        confirm := .undetermined [recessElector]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVote], .atWill [councilVote]]
          [c109revoke, c213elected, c110, c110quorum, c122, c123] } }

/-- Under the Ley Electoral of 2019, the other eighteen members elected between sessions. -/
def vocalesRecessLaw127 : Route :=
  { seats := .determined (.exactly 18) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente del Consejo Electoral Nacional")]) [e36others, e228]
        appoint := .determined [councilVote, .elect (.other "Consejo de Estado")]
          [c122, c213elected, e36others, e228, e228same, e227vote, e227secret, c123]
        confirm := ratifiedLaw127
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVote], .atWill [councilVote]]
          [c109revoke, c213elected, c110, c110quorum, c122, c123] } }

/-- Under the Ley Electoral of 2019, the first council's president, elected in 2019. -/
def chairFirstLaw127 : Route :=
  { seats := .determined (.exactly 1) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente de los Consejos de Estado y de Ministros")]) [t1]
        appoint := .determined [assemblyVote, .elect .legislature]
          [t1, e227vote, e227secret, c110, c110quorum]
        confirm := .determined [] [t1]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [presidentMoves, assemblyVote]]
          [c109revoke, c213elected, c110, c110quorum, c128, c122president] } }

/-- Under the Ley Electoral of 2019, the first council's vice-president and secretary, elected in
2019. -/
def deputiesFirstLaw127 : Route :=
  { seats := .determined (.exactly 2) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente de los Consejos de Estado y de Ministros")]) [t1]
        appoint := .determined [assemblyVote, .elect .legislature]
          [t1, e227vote, e227secret, c110, c110quorum]
        confirm := .determined [] [t1]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVote], .atWill [councilVote]]
          [c109revoke, c213elected, c110, c110quorum, c122, c123] } }

/-- Under the Ley Electoral of 2019, the first council's other eighteen members, elected in 2019. -/
def vocalesFirstLaw127 : Route :=
  { seats := .determined (.exactly 18) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente de los Consejos de Estado y de Ministros")]) [t1]
        appoint := .determined [assemblyVote, .elect .legislature]
          [t1, e228same, e227vote, e227secret, c110, c110quorum]
        confirm := .determined [] [t1]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVote], .atWill [councilVote]]
          [c109revoke, c213elected, c110, c110quorum, c122, c123] } }

/-- Since the Ley No. 131/2019, the council's president. -/
def chairLaw131 : Route :=
  { seats := .determined (.exactly 1) [e36]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [c128, e36chairs, e227]
        appoint := .determined [assemblyVoteSince2020, .elect .legislature]
          [c109, c213elected, n20, e36chairs, e227vote, e227secret, n22, n18, n108, c110quorum]
        confirm := .determined [] [c213elected, e36chairs]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [presidentMoves, assemblyVoteSince2020]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c128, c122president] } }

/-- Since the Ley No. 131/2019, the vice-president and the secretary. -/
def deputiesLaw131 : Route :=
  { seats := .determined (.exactly 2) [e36]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [e36chairs, e227]
        appoint := .determined [assemblyVoteSince2020, .elect .legislature]
          [c109, c213elected, n20, e36chairs, e227vote, e227secret, n22, n18, n108, c110quorum]
        confirm := .determined [] [c213elected, e36chairs]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVoteSince2020], .atWill [councilVote]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c122, c123, n308] } }

/-- Since the Ley No. 131/2019, the other eighteen members. -/
def vocalesLaw131 : Route :=
  { seats := .determined (.exactly 18) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente del Consejo Electoral Nacional")]) [e36others, e228]
        appoint := .determined [assemblyVoteSince2020, .elect .legislature]
          [c109, c213elected, n20, e36others, e228same, e227vote, e227secret, n22, n18, n108,
           c110quorum]
        confirm := .determined [] [c213elected, e36others]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVoteSince2020], .atWill [councilVote]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c122, c123, n308] } }

/-- Since the Ley No. 131/2019, the vice-president and the secretary elected between sessions. -/
def deputiesRecessLaw131 : Route :=
  { seats := .determined (.exactly 2) [e36]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [e36chairs, e227]
        appoint := .undetermined [recessElectorSince2020]
        confirm := .undetermined [recessElectorSince2020]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVoteSince2020], .atWill [councilVote]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c122, c123, n308] } }

/-- Since the Ley No. 131/2019, the other eighteen members elected between sessions. -/
def vocalesRecessLaw131 : Route :=
  { seats := .determined (.exactly 18) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente del Consejo Electoral Nacional")]) [e36others, e228]
        appoint := .determined [councilVote, .elect (.other "Consejo de Estado")]
          [c122, c213elected, e36others, e228, e228same, e227vote, e227secret, c123, n308]
        confirm := ratifiedLaw131
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVoteSince2020], .atWill [councilVote]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c122, c123, n308] } }

/-- Since the Ley No. 131/2019, the first council's president, elected in 2019. -/
def chairFirstLaw131 : Route :=
  { seats := .determined (.exactly 1) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente de los Consejos de Estado y de Ministros")]) [t1]
        appoint := .determined [assemblyVote, .elect .legislature]
          [t1, e227vote, e227secret, c110, c110quorum]
        confirm := .determined [] [t1]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [presidentMoves, assemblyVoteSince2020]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c128, c122president] } }

/-- Since the Ley No. 131/2019, the first council's vice-president and secretary, elected in 2019.
-/
def deputiesFirstLaw131 : Route :=
  { seats := .determined (.exactly 2) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente de los Consejos de Estado y de Ministros")]) [t1]
        appoint := .determined [assemblyVote, .elect .legislature]
          [t1, e227vote, e227secret, c110, c110quorum]
        confirm := .determined [] [t1]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVoteSince2020], .atWill [councilVote]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c122, c123, n308] } }

/-- Since the Ley No. 131/2019, the first council's other eighteen members, elected in 2019. -/
def vocalesFirstLaw131 : Route :=
  { seats := .determined (.exactly 18) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente de los Consejos de Estado y de Ministros")]) [t1]
        appoint := .determined [assemblyVote, .elect .legislature]
          [t1, e228same, e227vote, e227secret, c110, c110quorum]
        confirm := .determined [] [t1]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVoteSince2020], .atWill [councilVote]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c122, c123, n308] } }

/-- Since the Ley No. 136/2020, the council's president. -/
def chairLaw136 : Route :=
  { seats := .determined (.exactly 1) [e36]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [c128, e36chairs, e227, p23]
        appoint := .determined [assemblyVoteSince2020, .elect .legislature]
          [c109, c213elected, n20, e36chairs, e227vote, e227secret, n22, n18, n108, c110quorum]
        confirm := .determined [] [c213elected, e36chairs]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [presidentMoves, assemblyVoteSince2020]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c128, c122president, p23] } }

/-- Since the Ley No. 136/2020, the vice-president and the secretary. -/
def deputiesLaw136 : Route :=
  { seats := .determined (.exactly 2) [e36]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [e36chairs, e227, p24]
        appoint := .determined [assemblyVoteSince2020, .elect .legislature]
          [c109, c213elected, n20, e36chairs, e227vote, e227secret, n22, n18, n108, c110quorum]
        confirm := .determined [] [c213elected, e36chairs]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined
          [.atWill [presidentMoves, assemblyVoteSince2020], .atWill [presidentMoves, councilVote]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c122, c123, n308, p24] } }

/-- Since the Ley No. 136/2020, the other eighteen members. -/
def vocalesLaw136 : Route :=
  { seats := .determined (.exactly 18) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente del Consejo Electoral Nacional")]) [e36others, e228]
        appoint := .determined [assemblyVoteSince2020, .elect .legislature]
          [c109, c213elected, n20, e36others, e228same, e227vote, e227secret, n22, n18, n108,
           c110quorum]
        confirm := .determined [] [c213elected, e36others]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVoteSince2020], .atWill [councilVote]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c122, c123, n308] } }

/-- Since the Ley No. 136/2020, the vice-president and the secretary elected between sessions. -/
def deputiesRecessLaw136 : Route :=
  { seats := .determined (.exactly 2) [e36]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [e36chairs, e227, p24]
        appoint := .undetermined [recessElectorSince136]
        confirm := .undetermined [recessElectorSince136]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined
          [.atWill [presidentMoves, assemblyVoteSince2020], .atWill [presidentMoves, councilVote]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c122, c123, n308, p24] } }

/-- Since the Ley No. 136/2020, the other eighteen members elected between sessions. -/
def vocalesRecessLaw136 : Route :=
  { seats := .determined (.exactly 18) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente del Consejo Electoral Nacional")]) [e36others, e228]
        appoint := .determined [councilVote, .elect (.other "Consejo de Estado")]
          [c122, c213elected, e36others, e228, e228same, e227vote, e227secret, c123, n308]
        confirm := ratifiedLaw136
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVoteSince2020], .atWill [councilVote]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c122, c123, n308] } }

/-- Since the Ley No. 136/2020, the first council's president, elected in 2019. -/
def chairFirstLaw136 : Route :=
  { seats := .determined (.exactly 1) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente de los Consejos de Estado y de Ministros")]) [t1]
        appoint := .determined [assemblyVote, .elect .legislature]
          [t1, e227vote, e227secret, c110, c110quorum]
        confirm := .determined [] [t1]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [presidentMoves, assemblyVoteSince2020]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c128, c122president, p23] } }

/-- Since the Ley No. 136/2020, the first council's vice-president and secretary, elected in 2019.
-/
def deputiesFirstLaw136 : Route :=
  { seats := .determined (.exactly 2) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente de los Consejos de Estado y de Ministros")]) [t1]
        appoint := .determined [assemblyVote, .elect .legislature]
          [t1, e227vote, e227secret, c110, c110quorum]
        confirm := .determined [] [t1]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined
          [.atWill [presidentMoves, assemblyVoteSince2020], .atWill [presidentMoves, councilVote]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c122, c123, n308, p24] } }

/-- Since the Ley No. 136/2020, the first council's other eighteen members, elected in 2019. -/
def vocalesFirstLaw136 : Route :=
  { seats := .determined (.exactly 18) [e36]
    appointment :=
      { nominate := .determined
          (.only [.actor (.other "presidente de los Consejos de Estado y de Ministros")]) [t1]
        appoint := .determined [assemblyVote, .elect .legislature]
          [t1, e228same, e227vote, e227secret, c110, c110quorum]
        confirm := .determined [] [t1]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .determined [.atWill [assemblyVoteSince2020], .atWill [councilVote]]
          [c109revoke, c213elected, n21, n22, n18, n108, c110quorum, c122, c123, n308] } }

/-- Under the Ley Electoral of 2019, the council's president, during an exceptional or disaster
situation. -/
def chairSituationLaw127 : Route :=
  { seats := .determined (.exactly 1) [e36]
    appointment :=
      { nominate := .undetermined [proposer, councilRules]
        appoint := .undetermined [elector, councilRules]
        confirm := .undetermined [elector, councilRules]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .undetermined [elector, councilRules] } }

/-- Under the Ley Electoral of 2019, the vice-president and the secretary, during such a situation.
-/
def deputiesSituationLaw127 : Route :=
  { seats := .determined (.exactly 2) [e36]
    appointment :=
      { nominate := .undetermined [proposer, councilRules]
        appoint := .undetermined [elector, councilRules]
        confirm := .undetermined [elector, councilRules]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .undetermined [elector, councilRules] } }

/-- Under the Ley Electoral of 2019, the other members, during such a situation. -/
def vocalesSituationLaw127 : Route :=
  { seats := .determined (.exactly 18) [e36]
    appointment :=
      { nominate := .undetermined [proposer, councilRules]
        appoint := .undetermined [elector, councilRules]
        confirm := .undetermined [elector, councilRules]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .undetermined [elector, councilRules] } }

/-- Since the Ley No. 131/2019, the council's president, during an exceptional or disaster
situation. -/
def chairSituationLaw131 : Route :=
  { seats := .determined (.exactly 1) [e36]
    appointment :=
      { nominate := .undetermined [proposer, councilRules]
        appoint := .undetermined [electorSince2020, councilRules]
        confirm := .undetermined [electorSince2020, councilRules]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .undetermined [electorSince2020, councilRules] } }

/-- Since the Ley No. 131/2019, the vice-president and the secretary, during such a situation. -/
def deputiesSituationLaw131 : Route :=
  { seats := .determined (.exactly 2) [e36]
    appointment :=
      { nominate := .undetermined [proposer, councilRules]
        appoint := .undetermined [electorSince2020, councilRules]
        confirm := .undetermined [electorSince2020, councilRules]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .undetermined [electorSince2020, councilRules] } }

/-- Since the Ley No. 131/2019, the other members, during such a situation. -/
def vocalesSituationLaw131 : Route :=
  { seats := .determined (.exactly 18) [e36]
    appointment :=
      { nominate := .undetermined [proposer, councilRules]
        appoint := .undetermined [electorSince2020, councilRules]
        confirm := .undetermined [electorSince2020, councilRules]
        term := .determined { term := some { count := 5, unit := .year } } [e27]
        remove := .undetermined [electorSince2020, councilRules] } }

/-- A war, a general mobilisation or an emergency, before the Ley No. 75. -/
def situation1992 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "A war, a general mobilisation or a state of emergency lasts."
    basis := [l16, l20, l21, e101]
    applies := fun _ l => l.setting == .exceptional
    outcome := fun _ _ =>
      .determined
        { body := .undetermined [runner1992, specialRules1992]
          routes := .determined [commissionSituation1992] [l20, l21] }
        [l16, l20, l21, e101] }

/-- An exceptional situation, under the Ley No. 75. -/
def situation1995 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation of the Ley de la Defensa Nacional has been declared."
    basis := [l16, l20, l21, e101, d25]
    applies := fun _ l => l.setting == .exceptional
    outcome := fun _ _ =>
      .determined
        { body := .undetermined [runner1995, specialRules1995]
          routes := .determined [commissionSituation1995] [l20, l21] }
        [l16, l20, l21, e101, d25] }

/-- Members elected between two sessions of the Assembly, under the Constitution alone. -/
def recess2019 : Exception Local Answer :=
  { name := "between-sessions"
    summary := "The members elected between two sessions of the National Assembly."
    basis := [c109, c109revoke, c110, c110quorum, c120, c122, c122president, c122report, c123, c128,
      c211, c212, c213, c213elected, c214, transitional1]
    applies := fun _ l => l.setting == .recess
    outcome := fun _ _ =>
      .determined
        { body := .determined .electionBody [c211, c212]
          routes := .determined [chair2019, deputiesRecess2019, vocalesRecess2019]
            [c213, c213elected, c122, c122president] }
        [c109, c109revoke, c110, c110quorum, c120, c122, c122president, c122report, c123, c128,
         c211, c212, c213, c213elected, c214, transitional1] }

/-- An exceptional or disaster situation, under the Constitution alone. -/
def situation2019 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c211, c212, c213, c213elected, c214, c218, transitional1]
    applies := fun _ l => l.setting == .exceptional
    outcome := fun _ _ =>
      .determined
        { body := .undetermined [runner, councilRules]
          routes := .determined [chairSituation2019, deputiesSituation2019, vocalesSituation2019]
            [c213, c218] }
        [c211, c212, c213, c213elected, c214, c218, transitional1] }

/-- Members elected between two sessions of the Assembly, under the Ley Electoral of 2019. -/
def recessLaw127 : Exception Local Answer :=
  { name := "between-sessions"
    summary := "The members elected between two sessions of the National Assembly."
    basis := [c109, c109revoke, c110, c110quorum, c120, c122, c122president, c122report, c123, c128,
      c211, c212, c213elected, e27, e34, e35, e36, e36chairs, e36others, e51, e227, e227vote,
      e227secret, e228, e228same, e231, ix50]
    applies := fun _ l => l.setting == .recess
    outcome := fun _ _ =>
      .determined
        { body := .determined .electionBody [c211, c212, e34, e35, e51]
          routes := .determined [chairLaw127, deputiesRecessLaw127, vocalesRecessLaw127]
            [e36, c213elected, c122, c122president] }
        [c109, c109revoke, c110, c110quorum, c120, c122, c122president, c122report, c123, c128,
         c211, c212, c213elected, e27, e34, e35, e36, e36chairs, e36others, e51, e227, e227vote,
         e227secret, e228, e228same, e231, ix50] }

/-- The first council, elected in 2019, under the Ley Electoral of 2019. -/
def firstLaw127 : Exception Local Answer :=
  { name := "first-council"
    summary := "The members of the first Consejo Electoral Nacional, elected in 2019."
    basis := [c109revoke, c110, c110quorum, c122, c122president, c123, c128, c211, c212,
      c213elected, e27, e34, e35, e36, e51, e227vote, e227secret, e228same, t1]
    applies := fun _ l => l.setting == .founding
    outcome := fun _ _ =>
      .determined
        { body := .determined .electionBody [c211, c212, e34, e35, e51]
          routes := .determined [chairFirstLaw127, deputiesFirstLaw127, vocalesFirstLaw127]
            [t1, e36] }
        [c109revoke, c110, c110quorum, c122, c122president, c123, c128, c211, c212, c213elected,
         e27, e34, e35, e36, e51, e227vote, e227secret, e228same, t1] }

/-- Members elected between two sessions of the Assembly, since the Ley No. 131/2019. -/
def recessLaw131 : Exception Local Answer :=
  { name := "between-sessions"
    summary := "The members elected between two sessions of the National Assembly."
    basis := [c109, c109revoke, c110quorum, c120, c122, c122president, c122report, c123, c128, c211,
      c212, c213elected, e27, e34, e35, e36, e36chairs, e36others, e51, e227, e227vote, e227secret,
      e228, e228same, e231, n18, n20, n21, n22, n108, n188, n262, n308, n308report, n181, ix50]
    applies := fun _ l => l.setting == .recess
    outcome := fun _ _ =>
      .determined
        { body := .determined .electionBody [c211, c212, e34, e35, e51]
          routes := .determined [chairLaw131, deputiesRecessLaw131, vocalesRecessLaw131]
            [e36, c213elected, c122, c122president, n308] }
        [c109, c109revoke, c110quorum, c120, c122, c122president, c122report, c123, c128, c211,
         c212, c213elected, e27, e34, e35, e36, e36chairs, e36others, e51, e227, e227vote,
         e227secret, e228, e228same, e231, n18, n20, n21, n22, n108, n188, n262, n308, n308report,
         n181, ix50] }

/-- The first council, elected in 2019, since the Ley No. 131/2019. -/
def firstLaw131 : Exception Local Answer :=
  { name := "first-council"
    summary := "The members of the first Consejo Electoral Nacional, elected in 2019."
    basis := [c109revoke, c110, c110quorum, c122, c122president, c123, c128, c211, c212,
      c213elected, e27, e34, e35, e36, e51, e227vote, e227secret, e228same, t1, n18, n21, n22, n108,
      n308]
    applies := fun _ l => l.setting == .founding
    outcome := fun _ _ =>
      .determined
        { body := .determined .electionBody [c211, c212, e34, e35, e51]
          routes := .determined [chairFirstLaw131, deputiesFirstLaw131, vocalesFirstLaw131]
            [t1, e36] }
        [c109revoke, c110, c110quorum, c122, c122president, c123, c128, c211, c212, c213elected,
         e27, e34, e35, e36, e51, e227vote, e227secret, e228same, t1, n18, n21, n22, n108, n308] }

/-- Members elected between two sessions of the Assembly, since the Ley No. 136/2020. -/
def recessLaw136 : Exception Local Answer :=
  { name := "between-sessions"
    summary := "The members elected between two sessions of the National Assembly."
    basis := [c109, c109revoke, c110quorum, c120, c122, c122president, c122report, c123, c128, c211,
      c212, c213elected, e27, e34, e35, e36, e36chairs, e36others, e51, e227, e227vote, e227secret,
      e228, e228same, e231, n18, n20, n21, n22, n108, n188, n262, n308, n308report, p23, p24, n181,
      ix50, ix165]
    applies := fun _ l => l.setting == .recess
    outcome := fun _ _ =>
      .determined
        { body := .determined .electionBody [c211, c212, e34, e35, e51]
          routes := .determined [chairLaw136, deputiesRecessLaw136, vocalesRecessLaw136]
            [e36, c213elected, c122, c122president, n308, p24] }
        [c109, c109revoke, c110quorum, c120, c122, c122president, c122report, c123, c128, c211,
         c212, c213elected, e27, e34, e35, e36, e36chairs, e36others, e51, e227, e227vote,
         e227secret, e228, e228same, e231, n18, n20, n21, n22, n108, n188, n262, n308, n308report,
         p23, p24, n181, ix50, ix165] }

/-- The first council, elected in 2019, since the Ley No. 136/2020. -/
def firstLaw136 : Exception Local Answer :=
  { name := "first-council"
    summary := "The members of the first Consejo Electoral Nacional, elected in 2019."
    basis := [c109revoke, c110, c110quorum, c122, c122president, c123, c128, c211, c212,
      c213elected, e27, e34, e35, e36, e51, e227vote, e227secret, e228same, t1, n18, n21, n22, n108,
      n308, p23, p24]
    applies := fun _ l => l.setting == .founding
    outcome := fun _ _ =>
      .determined
        { body := .determined .electionBody [c211, c212, e34, e35, e51]
          routes := .determined [chairFirstLaw136, deputiesFirstLaw136, vocalesFirstLaw136]
            [t1, e36] }
        [c109revoke, c110, c110quorum, c122, c122president, c123, c128, c211, c212, c213elected,
         e27, e34, e35, e36, e51, e227vote, e227secret, e228same, t1, n18, n21, n22, n108, n308,
         p23, p24] }

/-- An exceptional or disaster situation, under the Ley Electoral of 2019. -/
def situationLaw127 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c211, c212, c213elected, c218, e27, e36, e36chairs, e36others]
    applies := fun _ l => l.setting == .exceptional
    outcome := fun _ _ =>
      .determined
        { body := .undetermined [runner, councilRules]
          routes := .determined [chairSituationLaw127, deputiesSituationLaw127,
              vocalesSituationLaw127]
            [e36, c218] }
        [c211, c212, c213elected, c218, e27, e36, e36chairs, e36others] }

/-- An exceptional or disaster situation, since the Ley No. 131/2019. -/
def situationLaw131 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c211, c212, c213elected, c218, e27, e36, e36chairs, e36others, n236]
    applies := fun _ l => l.setting == .exceptional
    outcome := fun _ _ =>
      .determined
        { body := .undetermined [runner, councilRules]
          routes := .determined [chairSituationLaw131, deputiesSituationLaw131,
              vocalesSituationLaw131]
            [e36, c218, n236] }
        [c211, c212, c213elected, c218, e27, e36, e36chairs, e36others, n236] }

/-- From the Ley No. 72 to the day before the Ley No. 75. -/
def underLaw72 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1992, month := 11, day := 2 }
        stop := some { year := 1995, month := 2, day := 23 } }
    general :=
      { name := "national-commission"
        summary := "The general elections to the National Assembly, on an ordinary day, run by the \
          electoral commissions."
        basis := [l16, l20, l21, l22, l123, e91]
        outcome := fun _ _ =>
          .determined
            { body := .determined .electionBody [l16, l22, l123]
              routes := .determined [commission]
                [l20, l21] }
            [l16, l20, l21, l22, l123, e91] }
    exceptions := [situation1992] }

/-- From the Ley No. 75 to the day before the Constitution of 2019. That law changes
only what is said of the exceptional situations. -/
def underLaw75 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1995, month := 2, day := 24 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "national-commission"
        summary := "The general elections to the National Assembly, on an ordinary day, run by the \
          electoral commissions."
        basis := [l16, l20, l21, l22, l123, e91]
        outcome := fun _ _ =>
          .determined
            { body := .determined .electionBody [l16, l22, l123]
              routes := .determined [commission]
                [l20, l21] }
            [l16, l20, l21, l22, l123, e91] }
    exceptions := [situation1995] }

/-- From the Constitution to the day before the Ley Electoral of 2019. -/
def underConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "national-council"
        summary := "The general elections to the National Assembly, on an ordinary day, by a body \
          whose members the Assembly elects while it sits."
        basis := [c109, c109revoke, c110, c110quorum, c122, c122president, c123, c128, c211, c212,
          c213, c213elected, c214, transitional1]
        outcome := fun _ _ =>
          .determined
            { body := .determined .electionBody [c211, c212]
              routes := .determined [chair2019, deputies2019, vocales2019]
                [c213, c213elected] }
            [c109, c109revoke, c110, c110quorum, c122, c122president, c123, c128, c211, c212, c213,
             c213elected, c214, transitional1] }
    exceptions := [recess2019, situation2019] }

/-- From the Ley Electoral of 2019 to the day before the Ley No. 131/2019. -/
def underLaw127 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 13 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "national-council"
        summary := "The general elections to the National Assembly, on an ordinary day, by a body \
          whose members the Assembly elects while it sits."
        basis := [c109, c109revoke, c110, c110quorum, c122, c122president, c123, c128, c211, c212,
          c213elected, e27, e34, e35, e36, e36chairs, e36others, e51, e227, e227vote, e227secret,
          e228, e228same]
        outcome := fun _ _ =>
          .determined
            { body := .determined .electionBody [c211, c212, e34, e35, e51]
              routes := .determined [chairLaw127, deputiesLaw127, vocalesLaw127]
                [e36, e36chairs, e36others] }
            [c109, c109revoke, c110, c110quorum, c122, c122president, c123, c128, c211, c212,
             c213elected, e27, e34, e35, e36, e36chairs, e36others, e51, e227, e227vote, e227secret,
             e228, e228same] }
    exceptions := [recessLaw127, firstLaw127, situationLaw127] }

/-- From the Ley No. 131/2019 to the day before the Ley No. 136/2020. -/
def underLaw131 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2020, month := 12, day := 23 } }
    general :=
      { name := "national-council"
        summary := "The general elections to the National Assembly, on an ordinary day, by a body \
          whose members the Assembly elects while it sits."
        basis := [c109, c109revoke, c110quorum, c122, c122president, c123, c128, c211, c212,
          c213elected, e27, e34, e35, e36, e36chairs, e36others, e51, e227, e227vote, e227secret,
          e228, e228same, n18, n20, n21, n22, n108, n308]
        outcome := fun _ _ =>
          .determined
            { body := .determined .electionBody [c211, c212, e34, e35, e51]
              routes := .determined [chairLaw131, deputiesLaw131, vocalesLaw131]
                [e36, e36chairs, e36others] }
            [c109, c109revoke, c110quorum, c122, c122president, c123, c128, c211, c212, c213elected,
             e27, e34, e35, e36, e36chairs, e36others, e51, e227, e227vote, e227secret, e228,
             e228same, n18, n20, n21, n22, n108, n308] }
    exceptions := [recessLaw131, firstLaw131, situationLaw131] }

/-- Since the Ley No. 136/2020, on the President and the Vice President of the Republic. -/
def sinceLaw136 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 12, day := 24 } }
    general :=
      { name := "national-council"
        summary := "The general elections to the National Assembly, on an ordinary day, by a body \
          whose members the Assembly elects while it sits."
        basis := [c109, c109revoke, c110quorum, c122, c122president, c123, c128, c211, c212,
          c213elected, e27, e34, e35, e36, e36chairs, e36others, e51, e227, e227vote, e227secret,
          e228, e228same, n18, n20, n21, n22, n108, n308, p23, p24]
        outcome := fun _ _ =>
          .determined
            { body := .determined .electionBody [c211, c212, e34, e35, e51]
              routes := .determined [chairLaw136, deputiesLaw136, vocalesLaw136]
                [e36, e36chairs, e36others] }
            [c109, c109revoke, c110quorum, c122, c122president, c123, c128, c211, c212, c213elected,
             e27, e34, e35, e36, e36chairs, e36others, e51, e227, e227vote, e227secret, e228,
             e228same, n18, n20, n21, n22, n108, n308, p23, p24] }
    exceptions := [recessLaw136, firstLaw136, situationLaw131] }

/-- Cuba's election-management-body cell. The standard question is about an ordinary day on which
the National Assembly sits, so it is in no exception. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1992, month := 11, day := 2 } }
    Local := Local
    fromStandard := fun _ _ => { setting := .session }
    versions := [underLaw72, underLaw75, underConstitution, underLaw127, underLaw131, sinceLaw136] }

end OWL.World.CU.Cells.GovElectionsManagementBody
