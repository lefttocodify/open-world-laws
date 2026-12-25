import OWL.World.CU.Cells.GovJudiciaryJudgeSelection.Local

/-!
# Cuba's judge selection: the encoding

A professional judge enters by a competition that the Governing Council of the Supreme Court calls,
is elected for no term, and is revoked only for a cause of the law by the body that elected them.
Under the Ley No. 82/1997 the Provincial Assembly elects the judges of the municipal and provincial
courts. The Constitution of 2019 ends those assemblies when the governors and provincial councils
take office, on a day the mirror does not give, so from 13 July 2019 to 24 March 2020 who elects
those judges is a gap. From 25 March 2020 the Acuerdo No. 24/2020 has the provincial councils elect
and remove them. From 1 January 2022, under the Ley No. 140/2021, the Governing Council of the
Supreme Court elects them. The exceptions are the judges chosen without the competition, those of
the provincial courts and of Isla de la Juventud while they are elected in another way, the heads
of the provincial courts and, from 2022, of the island's special court, the judges, vice-presidents
and President of the Supreme Court, and an exceptional or disaster situation. Whether the National
Assembly must ratify the judges of the Supreme Court whom the Consejo de Estado elects between its
sessions, from 10 April 2019, is left to a person. So are, from 2022, whether the Governing Council
may promote the removal of the Supreme Court's President, and under which law a revocation begun
before that year goes on.
-/

namespace OWL.World.CU.Cells.GovJudiciaryJudgeSelection

open OWL OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-- Constitution of 1976, article 74 of the print since 1992: the president of the Consejo de Estado
is the head of state. -/
def h74 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-72"
    version := "1992-07-13", language := "es"
    quote := "El Presidente del Consejo de Estado es jefe de Estado y jefe de Gobierno." }

/-- Constitution of 1976, article 75 m) of the print since 1992: the National Assembly elects the
judges of the Supreme Court. -/
def h75 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-73"
    version := "1992-07-13", language := "es"
    quote := "elegir al Presidente, a los Vicepresidentes y a los demás Jueces del Tribunal \
      Supremo Popular" }

/-- Constitution of 1976, article 101 of the print since 1992: the Consejo de Defensa Nacional
directs the country in a war or an emergency. -/
def h101 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-101-de-1992"
    version := "1992-07-13", language := "es"
    quote := "se constituye y prepara desde tiempo de paz para dirigir el país en las \
      condiciones de estado de guerra, durante la guerra, la movilización general o el \
      estado de emergencia. La ley regula su organización y funciones." }

/-- Constitution of 1976, article 108 of the print since 1992: the quorum and the majority of the
provincial and municipal assemblies. -/
def h108 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-108"
    version := "1992-07-13", language := "es"
    quote := "En las sesiones de las Asambleas Locales del Poder Popular se requiere para su \
      validez la presencia de más de la mitad del número total de sus integrantes. Sus \
      acuerdos se adoptan por mayoría simple de votos." }

/-- Constitution of 1976, article 126 of the print since 1992: who may revoke a judge. -/
def h126 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-129"
    version := "1992-07-13", language := "es"
    quote := "La facultad de revocación de los jueces corresponde al órgano que los elige." }

/-- Ley No. 75/1994, article 13: the courts during an exceptional situation. -/
def d13 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-13"
    version := "1995-02-24", language := "es"
    quote := "Los Tribunales y la Fiscalía se organizan y funcionan conforme a lo establecido \
      en la referida legislación especial y según las disposiciones complementarias que, con \
      ese propósitos, adopte el Consejo de Defensa Nacional" }

/-- Ley No. 75/1994, article 25: the highest organ of state power during an exceptional situation.
-/
def d25 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-25"
    version := "1995-02-24", language := "es"
    quote := "El Consejo de Defensa Nacional durante las situaciones excepcionales es el \
      máximo órgano de poder estatal y político" }

/-- Reglamento of the National Assembly of 1996, article 47: the Assembly sits with more than half
of all the deputies. -/
def r47 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-47"
    version := "1996-12-27", language := "es"
    quote := "el Presidente declara iniciada la misma si está presente más de la mitad del \
      número total de diputados que la integran" }

/-- Reglamento of the National Assembly of 1996,
  article 52: its decisions pass by a simple majority
of votes. -/
def r52 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-52"
    version := "1996-12-27", language := "es"
    quote := "las leyes y acuerdos de la Asamblea Nacional del Poder Popular, salvo cuando se \
      refieren a la reforma de la Constitución, se adoptan por mayoría simple de votos" }

/-- Ley No. 82/1997, article 19.1 m): the Governing Council of the Supreme Court approves the
candidacies for the provincial and municipal courts. -/
def a19 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-19"
    version := "1998-01-01", language := "es"
    quote := "conocer y aprobar las propuestas de candidaturas de jueces profesionales de los \
      Tribunales Provinciales y Municipales Populares, que le sean elevadas por los Consejos \
      de Gobierno de los Tribunales Provinciales Populares" }

/-- Ley No. 82/1997,
  article 19.1 l): the same council approves the proposals for the Supreme Court.
-/
def a19supreme : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-19"
    version := "1998-01-01", language := "es"
    quote := "evaluar y aprobar las propuestas a la Asamblea Nacional del Poder Popular, para \
      la elección de los jueces profesionales del Tribunal Supremo Popular" }

/-- Ley No. 82/1997, article 20 n): the President of the Supreme Court proposes the candidacies to
the assemblies. -/
def a20 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-20"
    version := "1998-01-01", language := "es"
    quote := "proponer a la Asamblea Nacional del Poder Popular y a las Asambleas Provinciales \
      del Poder Popular, respectivamente, las candidaturas para la elección de los jueces \
      profesionales de los Tribunales Populares, una vez aprobadas por el Consejo de Gobierno \
      de ese Tribunal" }

/-- Ley No. 82/1997, article 42.5: whoever enters the courts as a judge has passed the competition.
-/
def a42 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-42"
    version := "1998-01-01", language := "es"
    quote := "los candidatos deben además hallarse en la relación de aspirantes aprobados en \
      los ejercicios de oposición que a ese efecto convoque el Consejo de Gobierno del \
      Tribunal Supremo Popular" }

/-- Ley No. 82/1997, article 42.5: the presidents and vice-presidents who need no competition. -/
def a42heads : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-42"
    version := "1998-01-01", language := "es"
    quote := "Se exceptúan de ello los cargos de Presidente y Vicepresidentes del Tribunal \
      Supremo Popular y de los Tribunales Provinciales Populares." }

/-- Ley No. 82/1997, article 42.6: exceptionally, candidates who did not pass the competition. -/
def a42direct : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-42"
    version := "1998-01-01", language := "es"
    quote := "excepcionalmente, el Presidente del Tribunal Supremo Popular podrá proponer \
      candidatos al órgano elector, prescindiendo de los requisitos a que se contraen los \
      apartados 2 y 5 del presente artículo" }

/-- Ley No. 82/1997, article 45.1: who elects the President and Vice-presidents of the Supreme
Court. -/
def a45 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-45"
    version := "1998-01-01", language := "es"
    quote := "El Presidente y los Vicepresidentes del Tribunal Supremo Popular son elegidos \
      por la Asamblea Nacional del Poder Popular, a propuesta del Presidente del Consejo de \
      Estado." }

/-- Ley No. 82/1997, article 45.2: who elects the other judges of the Supreme Court. -/
def a45judges : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-45"
    version := "1998-01-01", language := "es"
    quote := "son elegidos por la Asamblea Nacional del Poder Popular, a propuesta del \
      Presidente del Tribunal Supremo Popular" }

/-- Ley No. 82/1997, article 46.2: the Provincial Assembly elects the judges of the municipal
courts. -/
def a46 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-46"
    version := "1998-01-01", language := "es"
    quote := "Los Presidentes y demás jueces profesionales de los Tribunales Municipales \
      Populares, son elegidos por las respectivas Asambleas Provinciales del Poder Popular." }

/-- Ley No. 82/1997, article 46.2: it first hears the president of the Municipal Assembly. -/
def a46hears : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-46"
    version := "1998-01-01", language := "es"
    quote := "En todo caso, y previo a la elección, se oye por ésta el parecer del Presidente \
      de la Asamblea Municipal del Poder Popular del territorio al que debe destinarse el juez \
      de que se trate." }

/-- Ley No. 82/1997, article 46.1: who elects the judges of the provincial courts. -/
def a46provincial : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-46"
    version := "1998-01-01", language := "es"
    quote := "Los Presidentes, Vicepresidentes, Presidentes de Sala y demás jueces \
      profesionales de los Tribunales Provinciales Populares, son elegidos por las respectivas \
      Asambleas Provinciales del Poder Popular, a propuesta del Presidente del Tribunal \
      Supremo Popular." }

/-- Ley No. 82/1997, article 46.3: who elects the judges of Isla de la Juventud. -/
def a46island : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-46"
    version := "1998-01-01", language := "es"
    quote := "son elegidos por la Asamblea Municipal del Poder Popular, correspondiente a ese \
      territorio, a propuesta del Presidente del Tribunal Supremo Popular" }

/-- Ley No. 82/1997, article 48: the assemblies may elect judges without the competition. -/
def a48 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-48"
    version := "1998-01-01", language := "es"
    quote := "Las Asambleas del Poder Popular, excepcionalmente, pueden elegir jueces \
      profesionales a propuesta del Presidente del Tribunal Supremo Popular, prescindiendo de \
      los requisitos a que se contraen los apartados 2 y 5 del artículo 42." }

/-- Ley No. 82/1997, article 52.1: judges are elected for no term. -/
def a52 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-52"
    version := "1998-01-01", language := "es"
    quote := "Los jueces profesionales titulares y jueces profesionales suplentes permanentes, \
      son elegidos sin sujeción a término de mandato." }

/-- Ley No. 82/1997, article 67.1: judges are revoked only for the listed causes. -/
def a67 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-67"
    version := "1998-01-01", language := "es"
    quote := "Los jueces solamente pueden ser revocados en los casos siguientes" }

/-- Ley No. 82/1997, article 67.2: who revokes, and at whose instance. -/
def a67decides : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-67"
    version := "1998-01-01", language := "es"
    quote := "La revocación de los jueces puede ser acordada en cualquier momento por el \
      órgano que los eligió, bien por propia iniciativa o a instancia del Presidente del \
      Tribunal Supremo Popular." }

/-- Ley No. 82/1997, article 67.3: whom the body hears when it acts on its own initiative. -/
def a67hears : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-67"
    version := "1998-01-01", language := "es"
    quote := "El órgano elector, antes de acordar la revocación de algún juez, si procede por \
      propia iniciativa, oye el parecer del Presidente del Tribunal Supremo Popular." }

/-- Constitution, article 109 f): the National Assembly elects the President of the Supreme Court.
-/
def c109 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "elige al Presidente del Tribunal Supremo Popular, al Fiscal General de la \
      República y al Contralor General de la República" }

/-- Constitution, article 109 h): the National Assembly elects the other judges of the Supreme
Court. -/
def c109judges : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "elige a los vicepresidentes y a los magistrados del Tribunal Supremo Popular, \
      así como a los jueces legos de esta instancia" }

/-- Constitution, article 109 j): the National Assembly revokes those it elected. -/
def c109revoke : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "revoca o sustituye a las personas elegidas o designadas por ella" }

/-- Constitution, article 110 a): the Assembly's decisions pass by a simple majority of votes. -/
def c110 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-110"
    version := "2019-04-10", language := "es"
    quote := "las leyes y acuerdos que emite, salvo las excepciones previstas en la \
      Constitución, se adoptan por mayoría simple de votos" }

/-- Constitution, article 110 c): the Assembly sits with more than half of all the deputies. -/
def c110quorum : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-110"
    version := "2019-04-10", language := "es"
    quote := "para celebrar sus sesiones se requiere la presencia de más de la mitad del \
      número total de los diputados que la integran" }

/-- Constitution, article 120, second paragraph: the Assembly is to ratify the agreements of the
Consejo de Estado. -/
def c120 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-120"
    version := "2019-04-10", language := "es"
    quote := "Los decretos-leyes y acuerdos que adopte el Consejo de Estado se someten a la \
      ratificación de la Asamblea Nacional en la sesión más próxima." }

/-- Constitution, article 122 k): the Consejo de Estado elects and revokes between the sessions of
the Assembly. -/
def c122 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-122"
    version := "2019-04-10", language := "es"
    quote := "elegir, designar, suspender, revocar o sustituir, entre uno y otro período de \
      sesiones de la Asamblea Nacional del Poder Popular, a quienes deban ocupar los cargos \
      que le corresponde a esta decidir" }

/-- Constitution, article 122 k): it may only suspend the President of the Supreme Court. -/
def c122only : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-122"
    version := "2019-04-10", language := "es"
    quote := "Al Presidente del Tribunal Supremo Popular, al Fiscal General de la República, \
      al Contralor General de la República y al Presidente del Consejo Electoral Nacional, \
      solo los puede suspender del ejercicio de sus responsabilidades." }

/-- Constitution, article 122 k), second paragraph: the Consejo de Estado reports to the Assembly on
those it elects or revokes. -/
def c122report : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-122"
    version := "2019-04-10", language := "es"
    quote := "En todos los casos, da cuenta a la Asamblea Nacional del Poder Popular en su \
      sesión más próxima, a los efectos que corresponda" }

/-- Constitution, article 123: how the Consejo de Estado decides. -/
def c123 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-123"
    version := "2019-04-10", language := "es"
    quote := "Todas las decisiones del Consejo de Estado son adoptadas por el voto favorable \
      de la mayoría simple de sus integrantes." }

/-- Constitution, article 125: the President of the Republic is the head of state. -/
def c125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125"
    version := "2019-04-10", language := "es"
    quote := "El Presidente de la República es el Jefe del Estado." }

/-- Constitution, article 128 f): the President of the Republic proposes the election and the
revocation of the President of the Supreme Court. -/
def c128 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-128"
    version := "2019-04-10", language := "es"
    quote := "proponer a la Asamblea Nacional del Poder Popular o al Consejo de Estado, según \
      corresponda, la elección, designación, suspensión, revocación o sustitución en sus \
      funciones del Primer Ministro, del Presidente del Tribunal Supremo Popular" }

/-- Constitution, article 149: who elects the judges of the Supreme Court. -/
def c149 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-149"
    version := "2019-04-10", language := "es"
    quote := "Los magistrados y jueces legos del Tribunal Supremo Popular son elegidos por la \
      Asamblea Nacional del Poder Popular o, en su caso, por el Consejo de Estado." }

/-- Constitution, article 149: the election of the other judges is left to the law. -/
def c149law : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-149"
    version := "2019-04-10", language := "es"
    quote := "La ley determina la elección de los demás jueces." }

/-- Constitution, article 150: judges keep their posts unless the law gives a cause. -/
def c150 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-150"
    version := "2019-04-10", language := "es"
    quote := "son inamovibles en su condición mientras no concurran causas legales para el \
      cese o revocación en sus funciones" }

/-- Constitution, article 155: the body that elects a judge revokes them. -/
def c155 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-155"
    version := "2019-04-10", language := "es"
    quote := "La facultad de revocación de los magistrados y jueces corresponde al órgano que \
      los elige." }

/-- Constitution, article 182: how a Provincial Council decides. -/
def c182 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-182"
    version := "2019-04-10", language := "es"
    quote := "Sus decisiones son adoptadas por el voto favorable de la mayoría simple de sus \
      integrantes." }

/-- Constitution, article 190: how a Municipal Assembly sits and decides. -/
def c190 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-190"
    version := "2019-04-10", language := "es"
    quote := "se requiere para su validez la presencia de más de la mitad del número total de \
      sus integrantes. Sus acuerdos se adoptan por mayoría simple de votos." }

/-- Constitution, article 218: the Consejo de Defensa Nacional during an exceptional or disaster
situation. -/
def c218 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-218"
    version := "2019-04-10", language := "es"
    quote := "Durante las situaciones excepcionales y de desastre dirige al país y asume las \
      atribuciones que le corresponden a los órganos del Estado, con excepción de la facultad \
      constituyente." }

/-- Constitution, fourth transitional provision: the provincial assemblies stay until the governors
and the provincial councils take office. -/
def c4trans : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/disposicion-transitoria-cuarta"
    version := "2019-04-10", language := "es"
    quote := "Las asambleas provinciales del Poder Popular se mantienen en sus funciones hasta \
      tanto tomen posesión de sus cargos los gobernadores, vicegobernadores y los consejos \
      provinciales." }

/-- Ley No. 127/2019, article 252.1: when the governors take office. -/
def e252 : Cite :=
  { source := "CU", provision := "goc-2019-735-o60/articulo-252"
    version := "2019-07-13", language := "es"
    quote := "Los gobernadores y vicegobernadores provinciales elegidos toman posesión de sus \
      cargos ante el representante del Consejo de Estado designado al efecto, en la fecha \
      fijada por este" }

/-- Ley No. 132/2019, article 44: the quorum of a Municipal Assembly. -/
def m44 : Cite :=
  { source := "CU", provision := "goc-2020-48-ex5/articulo-44"
    version := "2020-01-16", language := "es"
    quote := "se requiere para su validez la presencia de más de la mitad del número total de \
      sus integrantes" }

/-- Ley No. 132/2019, article 60.2: the majority in a Municipal Assembly. -/
def m60 : Cite :=
  { source := "CU", provision := "goc-2020-48-ex5/articulo-60"
    version := "2020-01-16", language := "es"
    quote := "Los acuerdos y ordenanzas que aprueba la Asamblea Municipal, se adoptan por \
      mayoría de votos de los delegados presentes." }

/-- Ley No. 131/2019, article 18.1: the Assembly's decisions pass by a simple majority of votes. -/
def n18 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-18"
    version := "2020-01-16", language := "es"
    quote := "que se aprueban por mayoría simple de votos, salvo las excepciones previstas en \
      la Constitución de la República" }

/-- Ley No. 131/2019, article 21: the Assembly revokes those it elected. -/
def n21 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-21"
    version := "2020-01-16", language := "es"
    quote := "revoca o sustituye a las personas que en su día eligió o designó de conformidad \
      con lo previsto en el artículo precedente" }

/-- Ley No. 131/2019, article 108: when the Assembly passes a proposal. -/
def n108 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-108"
    version := "2020-01-16", language := "es"
    quote := "se considera aprobada la propuesta si obtiene el cincuenta (50) por ciento más \
      uno (1) de los votos válidos emitidos por los diputados presentes" }

/-- Ley No. 131/2019, article 188.1: the Consejo de Estado submits its agreements to the Assembly's
ratification. -/
def n188 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-188"
    version := "2020-01-16", language := "es"
    quote := "en cada sesión de la Asamblea Nacional somete a la ratificación de esta los \
      decretos-leyes y acuerdos adoptados" }

/-- Ley No. 131/2019, article 236.1: the Assembly and the Consejo de Estado cease during an
exceptional or disaster situation. -/
def n236 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-236"
    version := "2020-01-16", language := "es"
    quote := "cesan en sus funciones, al decretarse las situaciones excepcionales y de \
      desastres, de conformidad con lo previsto en la Constitución de la República y asume sus \
      funciones el Consejo de Defensa Nacional" }

/-- Ley No. 131/2019, article 262.1: the Consejo de Estado decides by decree-laws and agreements. -/
def n262 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-262"
    version := "2020-01-16", language := "es"
    quote := "El Consejo de Estado adopta sus decisiones mediante decretos-leyes y acuerdos que \
      se aprueban por el voto favorable de la mayoría simple de sus integrantes." }

/-- Ley No. 131/2019, article 308.2 b): the Consejo de Estado elects or revokes the judges of the
Supreme Court between sessions. -/
def n308 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-308"
    version := "2020-01-16", language := "es"
    quote := "los vicepresidentes, magistrados y jueces legos del Tribunal Supremo Popular" }

/-- Ley No. 131/2019, article 308.5: the Consejo de Estado reports to the Assembly on those it
elects or revokes. -/
def n308report : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-308"
    version := "2020-01-16", language := "es"
    quote := "En todos los casos da cuenta a la Asamblea Nacional a los efectos que corresponda." }

/-- Acuerdo No. 24/2020 of the Consejo de Estado, item PRIMERO: until the new law on the courts,
  the
provincial councils elect and remove the judges of the provincial and municipal courts. -/
def k1 : Cite :=
  { source := "CU", provision := "goc-2020-245-o23/primero"
    version := "2020-03-25", language := "es"
    quote := "la elección y cese en sus funciones de los presidentes, vicepresidentes, \
      presidentes de salas, y jueces profesionales de los tribunales provinciales populares, y \
      los presidentes y jueces profesionales de los tribunales municipales populares, se \
      realice por los Consejos Provinciales respectivos, a propuesta del Presidente del \
      Tribunal Supremo Popular" }

/-- Ley No. 140/2021, article 11.2: judges leave office only for the causes of the law. -/
def j11 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-11"
    version := "2022-01-01", language := "es"
    quote := "Los magistrados y jueces son inamovibles en su condición y solo pueden ser \
      suspendidos, cesados o revocados en sus funciones cuando concurran las causas \
      establecidas en esta Ley." }

/-- Ley No. 140/2021, article 24.1: the courts during an exceptional situation. -/
def j24 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-24"
    version := "2022-01-01", language := "es"
    quote := "Los tribunales, durante las situaciones excepcionales, imparten justicia en \
      correspondencia con la legislación especial dictada al efecto." }

/-- Ley No. 140/2021, article 24.2: the courts during a disaster situation. -/
def j24disaster : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-24"
    version := "2022-01-01", language := "es"
    quote := "En situaciones de desastres, actúan a tenor de la legislación ordinaria, con las \
      adecuaciones que correspondan." }

/-- Ley No. 140/2021, article 28.4: how the Governing Council of the Supreme Court decides. -/
def j28 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-28"
    version := "2022-01-01", language := "es"
    quote := "sesiona con la presencia de todos sus integrantes y adopta sus decisiones por \
      mayoría simple de votos" }

/-- Ley No. 140/2021, article 29.1 ñ): the same council approves the proposals for the Supreme
Court. -/
def j29 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-29"
    version := "2022-01-01", language := "es"
    quote := "evaluar y aprobar las propuestas para la elección de los vicepresidentes, \
      presidentes de sala o sección y magistrados del Tribunal Supremo Popular a presentar \
      ante la Asamblea Nacional del Poder Popular o el Consejo de Estado" }

/-- Ley No. 140/2021, article 29.1 v): the same council revokes the judges of the provincial and
municipal courts. -/
def j29decides : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-29"
    version := "2022-01-01", language := "es"
    quote := "decidir sobre la revocación y la renuncia de los presidentes, vicepresidentes, \
      presidentes de sala o sección y jueces profesionales de los tribunales provinciales y \
      municipales populares" }

/-- Ley No. 140/2021, article 37.3: the rules of the provincial courts apply to the special court of
Isla de la Juventud. -/
def j37 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-37"
    version := "2022-01-01", language := "es"
    quote := "en el municipio especial de Isla de la Juventud, existe un Tribunal Especial \
      Popular, al que son aplicables las disposiciones establecidas para el Tribunal Provincial \
      Popular, en lo pertinente." }

/-- Ley No. 140/2021, article 68.1: entry starts, as a rule, from the competitions. -/
def j68 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-68"
    version := "2022-01-01", language := "es"
    quote := "Los procedimientos para el ingreso en la carrera judicial, los traslados y las \
      promociones se inician, como regla, a partir de los resultados obtenidos en los \
      concursos de oposición y de mérito convocados por el Consejo de Gobierno del Tribunal \
      Supremo Popular" }

/-- Ley No. 140/2021, article 68.2: exceptionally, entry without a competition. -/
def j68direct : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-68"
    version := "2022-01-01", language := "es"
    quote := "Excepcionalmente, en atención a las necesidades del servicio judicial, el \
      Consejo de Gobierno del Tribunal Supremo Popular puede aprobar ingresos, traslados y \
      promociones, sin convocar los ejercicios a que se refiere el apartado anterior." }

/-- Ley No. 140/2021, article 69.2: the posts outside the competitions. -/
def j69 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-69"
    version := "2022-01-01", language := "es"
    quote := "Se exceptúan los cargos de presidente y vicepresidentes del Tribunal Supremo \
      Popular." }

/-- Ley No. 140/2021, article 74: a judge of pension age may go on. -/
def j74 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-74"
    version := "2022-01-01", language := "es"
    quote := "Al cumplir la edad para la jubilación, dispuesta en la legislación general de \
      seguridad social, el magistrado o juez profesional puede: a) Continuar en sus funciones \
      judiciales" }

/-- Ley No. 140/2021, article 77.1 a): revocation for a notable loss of capacity. -/
def j77 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-77"
    version := "2022-01-01", language := "es"
    quote := "Promover su revocación o revocarlo, según corresponda, una vez agotadas las \
      posibilidades de preparación" }

/-- Ley No. 140/2021, article 77.2: the union is heard first. -/
def j77hears : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-77"
    version := "2022-01-01", language := "es"
    quote := "Antes de proceder en la forma que determina el apartado anterior, se escucha el \
      criterio de la organización sindical." }

/-- Ley No. 140/2021, article 78.1: judges are elected for no term. -/
def j78 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-78"
    version := "2022-01-01", language := "es"
    quote := "Los magistrados y jueces profesionales se eligen sin sujeción a término de \
      mandato." }

/-- Ley No. 140/2021, article 79.1: who elects the President of the Supreme Court. -/
def j79 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-79"
    version := "2022-01-01", language := "es"
    quote := "El Presidente del Tribunal Supremo Popular es elegido por la Asamblea Nacional \
      del Poder Popular, a propuesta del Presidente de la República." }

/-- Ley No. 140/2021, article 79.2: who elects the other judges of the Supreme Court. -/
def j79judges : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-79"
    version := "2022-01-01", language := "es"
    quote := "Los vicepresidentes, presidentes de salas o secciones y magistrados del Tribunal \
      Supremo Popular se eligen por la Asamblea Nacional del Poder Popular o el Consejo de \
      Estado, en su caso, a propuesta del Presidente del Tribunal Supremo Popular." }

/-- Ley No. 140/2021,
  article 80.3: who elects the judges of the provincial and municipal courts. -/
def j80 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-80"
    version := "2022-01-01", language := "es"
    quote := "Los presidentes y vicepresidentes, presidentes de salas y secciones, y jueces \
      profesionales del resto de los tribunales se eligen por el Consejo de Gobierno del \
      Tribunal Supremo Popular, a propuesta del Consejo de Gobierno de los tribunales \
      provinciales populares, remitida por sus presidentes." }

/-- Ley No. 140/2021, article 80.1: who elects the presidents and vice-presidents of the provincial
courts. -/
def j80heads : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-80"
    version := "2022-01-01", language := "es"
    quote := "Los presidentes y vicepresidentes de los tribunales provinciales populares son \
      elegidos por el Consejo de Gobierno del Tribunal Supremo Popular, a propuesta de su \
      Presidente." }

/-- Ley No. 140/2021, article 80.2: the provincial court's council is heard first. -/
def j80hears : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-80"
    version := "2022-01-01", language := "es"
    quote := "el Presidente del Tribunal Supremo Popular escucha previamente el parecer del \
      Consejo de Gobierno del Tribunal Provincial Popular respectivo" }

/-- Ley No. 140/2021, article 120.2: who revokes, and at whose instance. -/
def j120 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-120"
    version := "2022-01-01", language := "es"
    quote := "La revocación de los magistrados y jueces profesionales puede ser acordada en \
      cualquier momento por el órgano que los eligió, por iniciativa propia o a instancia del \
      Presidente del Tribunal Supremo Popular." }

/-- Ley No. 140/2021, article 120.3: whom the body hears when it acts on its own initiative. -/
def j120hears : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-120"
    version := "2022-01-01", language := "es"
    quote := "Si procede por iniciativa propia, escucha el parecer del Presidente del Tribunal \
      Supremo Popular, antes de acordar la revocación; cuando esta corresponda al Consejo de \
      Gobierno del máximo órgano de justicia, se interesa, además, previamente, el criterio \
      del presidente del tribunal provincial popular al que pertenezca el juez profesional." }

/-- Ley No. 140/2021, second transitional provision: what goes on under the earlier law. -/
def j2trans : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/disposicion-transitoria-segunda"
    version := "2022-01-01", language := "es"
    quote := "Los procedimientos disciplinarios y los movimientos de jueces iniciados con \
      anterioridad a la entrada en vigor de esta Ley continúan tramitándose conforme a la ley a \
      cuyo amparo comenzaron hasta su culminación" }

/-- The day the provincial assemblies ended, and who elected after it, until the agreement of 2020.
-/
def seated : Blocker :=
  .gap "the day on which the governors, the vice-governors and the provincial councils took \
    office, until which the fourth transitional provision of the Constitution keeps the \
    provincial assemblies, and which article 252.1 of the Ley No. 127/2019 leaves to the \
    representative of the Consejo de Estado to fix; and any act in force before 25 March 2020, \
    the day from which the mirror holds the Acuerdo No. 24/2020 of the Consejo de Estado, that \
    said who elects and revokes the judges of the provincial and municipal courts once those \
    assemblies had ended; the text mirror holds neither"

/-- Who proposes the vice-presidents of the Supreme Court between the Constitution of 2019 and the
law of 2021. -/
def proposer : Blocker :=
  .human a45 "a propuesta del Presidente del Consejo de Estado"
    "Who proposes the vice-presidents of the Tribunal Supremo Popular from 10 April 2019 to 31 \
    December 2021. Article 45.1 of the Ley No. 82 was not yet repealed and gives the proposal \
    to the president of the Consejo de Estado. On one reading its words still hold, and that \
    president is the one of article 121 of the Constitution, who presides over the National \
    Assembly. On the other, they meant the head of state, whom article 74 of the Constitution \
    of 1976 made that president until 9 April 2019, and the proposal passed to the President of \
    the Republic; but article 128 f) of the Constitution gives that office the proposal of the \
    President of the court alone."

/-- Whether the Assembly must ratify what the Consejo de Estado elects between sessions, on the
Constitution alone. -/
def ratification : Blocker :=
  .human c120 "se someten a la ratificación de la Asamblea Nacional"
    "Whether the National Assembly must ratify, at its next session, the election of a judge of \
    the Tribunal Supremo Popular by the Consejo de Estado. Article 120 of the Constitution \
    submits to that ratification the agreements that the Consejo de Estado adopts. On one \
    reading the election is such an agreement. On the other it stands by itself, since articles \
    122 k) and 149 give the Consejo de Estado the power to elect, and of these very elections \
    article 122 k) says that it reports to the Assembly, «a los efectos que corresponda»."

/-- Whether the Assembly must ratify what the Consejo de Estado elects between sessions, since the
Ley No. 131/2019. -/
def ratificationSince2020 : Blocker :=
  .human n188 "somete a la ratificación de esta los decretos-leyes y acuerdos adoptados"
    "Whether the National Assembly must ratify, at its next session, the election of a judge of \
    the Tribunal Supremo Popular by the Consejo de Estado. Article 120 of the Constitution and \
    article 188.1 of the Ley No. 131/2019 submit to that ratification the agreements that the \
    Consejo de Estado adopts, and article 262.1 of that law has it adopt all its decisions by \
    decree-laws and agreements. On one reading the election is one of them. On the other it \
    stands by itself: of these very elections article 122 k) of the Constitution and article \
    308.5 of the law say only that the Consejo de Estado reports to the Assembly, «a los efectos \
    que corresponda», while article 258 f) says so in words where a designation by that council \
    is subject to ratification."

/-- Whether the Governing Council may promote the removal of the court's own President, since the
Ley No. 140/2021. -/
def chiefRemoval : Blocker :=
  .human j77 "Promover su revocación o revocarlo, según corresponda"
    "Whether the Consejo de Gobierno of the Tribunal Supremo Popular may promote the revocation of \
    the court's own President for a notable loss of capacity, from 1 January 2022. Article 128 f) \
    of the Constitution has the President of the Republic propose to the National Assembly the \
    revocation of this office. Article 77.1 a) of the Ley No. 140/2021 lets that council promote \
    the revocation of the magistrates, and article 79.3 makes the court's President one. On one \
    reading article 128 f) settles who proposes the revocation of this office, and article 77 \
    reaches the other magistrates, whose revocation article 32.1 i) has the court's President \
    propose. On the other both stand, since article 77 excepts no one, and article 128 f) does \
    not say that only the President of the Republic may propose. Two other ways are not in doubt, \
    each for a cause of the law and by the vote of more than half of the valid votes in the \
    Assembly, with more than half of its members present: on the Assembly's own initiative, after \
    hearing the court's President, and on the proposal of the President of the Republic."

/-- Under which law a revocation begun before the Ley No. 140/2021 goes on. -/
def earlierRevocation : Blocker :=
  .human j2trans "Los procedimientos disciplinarios y los movimientos de jueces"
    "Under which law a revocation begun before 1 January 2022 goes on. The second transitional \
    provision of the Ley No. 140/2021 keeps the earlier law for the disciplinary proceedings \
    begun before that day. On one reading a revocation is one of them, and goes on under article \
    67 of the Ley No. 82: the body that elected the judge decides, on its own initiative after \
    hearing the President of the Tribunal Supremo Popular, or at the instance of that President. \
    On the other it is not one, since articles 58 d) and 121.2 of the Ley No. 140 name the two \
    apart, and it goes on under the rules of that law on revocation."

/-- The regulation of the Ley No. 140/2021, which the mirror does not hold. -/
def regulation : Blocker :=
  .gap "the Reglamento of the Ley No. 140/2021, the Acuerdo No. 87/2022 of the Consejo de Gobierno \
    of the Tribunal Supremo Popular, GOC-2022-100-EX9, in force from 19 January 2022, whose first \
    transitional provision says under which law the revocations begun under the Ley No. 82 go on, \
    and which the text mirror does not hold"

/-- More than half of the votes cast: a simple majority of votes. -/
def halfOfVotes : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }

/-- More than half of the valid votes,
  as the Ley No. 131/2019 counts a majority in the Assembly. -/
def halfOfValid : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }

/-- More than half of the members present. -/
def halfOfPresent : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }

/-- More than half of all the members. -/
def halfOfMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- Every member. -/
def everyMember : VoteThreshold :=
  { share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }

/-- The President of the Supreme Court. -/
def courtPresident : Actor := .other "Presidente del Tribunal Supremo Popular"

/-- The Governing Council of a provincial court. -/
def provincialCouncil : Actor := .other "Consejo de Gobierno del Tribunal Provincial Popular"

/-- The Provincial Assembly. -/
def provincialAssembly : Actor := .other "Asamblea Provincial del Poder Popular"

/-- The Provincial Council, which the governor presides over. -/
def councilOfProvince : Actor := .other "Consejo Provincial"

/-- The Municipal Assembly, here of Isla de la Juventud. -/
def municipalAssembly : Actor := .other "Asamblea Municipal del Poder Popular"

/-- The Consejo de Estado. -/
def stateCouncil : Actor := .other "Consejo de Estado"

/-- The president of the Municipal Assembly is heard. -/
def hearsMunicipality : Step :=
  .consultation (.other "Presidente de la Asamblea Municipal del Poder Popular")

/-- The President of the Supreme Court is heard. -/
def hearsPresident : Step := .consultation courtPresident

/-- The president of the provincial court is heard. -/
def hearsProvince : Step := .consultation (.other "Presidente del Tribunal Provincial Popular")

/-- The union is heard. -/
def hearsUnion : Step := .consultation (.other "organización sindical")

/-- The President of the Supreme Court proposes. -/
def presidentProposes : Step := .initiative [.actor courtPresident]

/-- The Governing Council of the Supreme Court votes, with all its members present. -/
def councilVotes : Step := .vote .judicialCouncil [halfOfVotes] [everyMember]

/-- The Governing Council of the Supreme Court promotes a revocation. -/
def councilPromotes : Step := .initiative [.actor .judicialCouncil]

/-- The National Assembly votes, by a simple majority of the votes and with its quorum. -/
def assemblyVotes : Step := .vote .legislature [halfOfVotes] [halfOfMembers]

/-- The National Assembly votes, by the majority of the Ley No. 131/2019 and with its quorum. -/
def assemblyVotesSince2020 : Step := .vote .legislature [halfOfValid] [halfOfMembers]

/-- The Consejo de Estado votes, by more than half of its members. -/
def stateCouncilVotes : Step := .vote stateCouncil [halfOfMembers]

/-- The Provincial Assembly votes, by a simple majority of the votes and with its quorum. -/
def provincialAssemblyVotes : Step := .vote provincialAssembly [halfOfVotes] [halfOfMembers]

/-- The Provincial Council votes, by more than half of its members. -/
def provinceVotes : Step := .vote councilOfProvince [halfOfMembers]

/-- The Municipal Assembly votes, by a simple majority of the votes and with its quorum. -/
def municipalityVotes : Step := .vote municipalAssembly [halfOfVotes] [halfOfMembers]

/-- The Municipal Assembly votes, by the majority of the Ley No. 132/2019 and with its quorum. -/
def municipalityVotesSince2020 : Step := .vote municipalAssembly [halfOfPresent] [halfOfMembers]

/-- The choice of judges during an exceptional situation, until the Constitution of 2019. -/
def situation : Blocker :=
  .human d13 "conforme a lo establecido en la referida legislación especial"
    "Whether the Consejo de Defensa Nacional elects and removes the judges during an \
    exceptional situation, and on whose proposal. The special legislation and what that \
    council adopts then set how the courts are organised and work, and article 25 makes it the \
    highest organ of state power. But neither article names the election of judges: it can be \
    read as a part of the organisation, or as left with those whom the Ley No. 82 names. \
    Article 101 of the Constitution of 1976 has that council direct the country in a war, a \
    general mobilization or an emergency, and leaves its functions to the law."

/-- The same, under the Constitution of 2019. -/
def situation2019 : Blocker :=
  .human c218 "asume las atribuciones que le corresponden a los órganos del Estado"
    "Whether the Consejo de Defensa Nacional elects and removes the judges during an \
    exceptional or disaster situation, and on whose proposal. That council takes on the powers \
    of the organs of the State, all but the constituent one, and to elect and revoke judges is \
    a power of some of them. But article 149 of the Constitution names the Assembly and the \
    Consejo de Estado, and leaves the other judges to the law, so the election can also be \
    read to wait until the situation ends."

/-- The same, since the Ley No. 131/2019. -/
def situation2020 : Blocker :=
  .human n236 "asume sus funciones el Consejo de Defensa Nacional"
    "Whether the Consejo de Defensa Nacional elects and removes the judges during an \
    exceptional or disaster situation, and on whose proposal. The National Assembly and the \
    Consejo de Estado cease their functions, that council takes them on, and article 218 of \
    the Constitution gives it the powers of the organs of the State. But article 149 of the \
    Constitution names the Assembly and the Consejo de Estado, and leaves the other judges to \
    the law, so the election can also be read to wait until the situation ends."

/-- The same, since the Ley No. 140/2021. -/
def situation2022 : Blocker :=
  .human c218 "asume las atribuciones que le corresponden a los órganos del Estado"
    "Whether the Consejo de Defensa Nacional elects and removes the judges during an \
    exceptional or disaster situation, and on whose proposal. That council takes on the powers \
    of the organs of the State, and by article 236.1 of the Ley No. 131 the functions of the \
    National Assembly and the Consejo de Estado. But no text read has the Governing Council of \
    the Tribunal Supremo Popular cease, and article 24.2 of the Ley No. 140 has the courts act \
    in disaster situations by the ordinary legislation, with the adjustments that apply, so \
    those whom that law names can also be read to go on electing."

/-- The special legislation that the mirror does not hold, until the Constitution of 2019. -/
def specialRules : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De \
    la Defensa Nacional, has the Consejo de Estado approve, and the special legislation for \
    the courts that article 13 of that law refers to, so far as each was in force from 1 \
    January 1998 to 9 April 2019: whether they say who proposes, elects and removes judges \
    during such a situation, and which the text mirror does not hold"

/-- The special legislation that the mirror does not hold, since the Constitution of 2019. -/
def specialRules2019 : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De \
    la Defensa Nacional, has the Consejo de Estado approve, the special legislation for the \
    courts that article 13 of that law refers to, and the laws on the exceptional situations \
    and on the situations of disaster that articles 222 and 223 of the Constitution call for, \
    so far as each is in force on or after 10 April 2019 and is not the Ley No. 75: whether \
    they say who proposes, elects and removes judges during such a situation, and which the \
    text mirror does not hold"

/-- A municipal judge chosen without the competition, from 1998 to 9 April 2019. -/
def direct1998 : Exception Local Answer :=
  { name := "without-competition"
    summary := "The judge is chosen exceptionally without the competition."
    basis := [h108, a19, a20, a42direct, a46, a46hears, a48, a52, a67, a67decides, a67hears,
       h126]
    applies := fun _ l => !l.exceptional && l.post == .municipal && l.direct
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42direct, a48]
          appoint := .determined [.decision .judicialCouncil, hearsMunicipality,
            .elect provincialAssembly]
              [a19, a20, a46, a46hears, a48]
          confirm := .determined [] [a46]
          term := .determined {} [a52]
          remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
            .forCause [presidentProposes, provincialAssemblyVotes]]
              [h108, a67, a67decides, a67hears, h126] }
        [h108, a19, a20, a42direct, a46, a46hears, a48, a52, a67, a67decides, a67hears, h126] }

/-- A judge of a provincial court, from 1998 to 9 April 2019. -/
def provincial1998 : Exception Local Answer :=
  { name := "provincial-judge"
    summary := "The judge sits in a provincial court."
    basis := [h108, a19, a20, a42, a42direct, a46provincial, a48, a52, a67, a67decides, a67hears,
       h126]
    applies := fun _ l => !l.exceptional && l.post == .provincial
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint :=
            if l.direct then
              .determined [.decision .judicialCouncil, .elect provincialAssembly]
                [a19, a20, a46provincial, a48]
            else
              .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                presidentProposes,
                .elect provincialAssembly]
                [a19, a20, a42, a46provincial]
          confirm := .determined [] [a46provincial]
          term := .determined {} [a52]
          remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
            .forCause [presidentProposes, provincialAssemblyVotes]]
              [h108, a67, a67decides, a67hears, h126] }
        [h108, a19, a20, a42, a42direct, a46provincial, a48, a52, a67, a67decides, a67hears,
         h126] }

/-- The president or a vice-president of a provincial court, from 1998 to 9 April 2019. -/
def head1998 : Exception Local Answer :=
  { name := "provincial-head"
    summary := "The judge is the president or a vice-president of a provincial court."
    basis := [h108, a19, a20, a42heads, a46provincial, a52, a67, a67decides, a67hears, h126]
    applies := fun _ l => !l.exceptional && l.post == .provincialHead
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42heads, a46provincial]
          appoint := .determined [.decision .judicialCouncil, .elect provincialAssembly]
              [a19, a20, a42heads, a46provincial]
          confirm := .determined [] [a46provincial]
          term := .determined {} [a52]
          remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
            .forCause [presidentProposes, provincialAssemblyVotes]]
              [h108, a67, a67decides, a67hears, h126] }
        [h108, a19, a20, a42heads, a46provincial, a52, a67, a67decides, a67hears, h126] }

/-- A judge of Isla de la Juventud, from 1998 to 9 April 2019. -/
def island1998 : Exception Local Answer :=
  { name := "island-judge"
    summary := "The judge sits in the courts of Isla de la Juventud."
    basis := [h108, a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears,
       h126]
    applies := fun _ l => !l.exceptional && (l.post == .island || l.post == .islandHead)
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint :=
            if l.direct then
              .determined [.decision .judicialCouncil, .elect municipalAssembly]
                [a19, a20, a46island, a48]
            else
              .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                presidentProposes,
                .elect municipalAssembly]
                [a19, a20, a42, a46island]
          confirm := .determined [] [a46island]
          term := .determined {} [a52]
          remove := .determined [.forCause [hearsPresident, municipalityVotes],
            .forCause [presidentProposes, municipalityVotes]]
              [h108, a67, a67decides, a67hears, h126] }
        [h108, a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears, h126] }

/-- A judge of the Supreme Court, from 1998 to 9 April 2019. -/
def supreme1998 : Exception Local Answer :=
  { name := "supreme-judge"
    summary := "The judge sits in the Supreme Court, outside its military chamber."
    basis := [h75, r47, r52, a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67,
       a67decides, a67hears, h126]
    applies := fun _ l => !l.exceptional && l.post == .supreme
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint :=
            if l.direct then
              .determined [.decision .judicialCouncil, .elect .legislature]
                [h75, a19supreme, a20, a45judges, a48]
            else
              .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                presidentProposes,
                .elect .legislature]
                [h75, a19supreme, a20, a42, a45judges]
          confirm := .determined [] [a45judges]
          term := .determined {} [a52]
          remove := .determined [.forCause [hearsPresident, assemblyVotes],
            .forCause [presidentProposes, assemblyVotes]]
              [r47, r52, a67, a67decides, a67hears, h126] }
        [h75, r47, r52, a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides,
         a67hears, h126] }

/-- A vice-president of the Supreme Court, from 1998 to 9 April 2019. -/
def vice1998 : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court."
    basis := [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126]
    applies := fun _ l => !l.exceptional && l.post == .supremeVice
    outcome := fun _ _ =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [h74, a45]
          appoint := .determined [.elect .legislature] [h75, a45]
          confirm := .determined [] [a45]
          term := .determined {} [a52]
          remove := .determined [.forCause [hearsPresident, assemblyVotes],
            .forCause [presidentProposes, assemblyVotes]]
              [r47, r52, a67, a67decides, a67hears, h126] }
        [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126] }

/-- The President of the Supreme Court, from 1998 to 9 April 2019. -/
def president1998 : Exception Local Answer :=
  { name := "supreme-president"
    summary := "The judge is the President of the Supreme Court."
    basis := [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126]
    applies := fun _ l => !l.exceptional && l.post == .supremePresident
    outcome := fun _ _ =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [h74, a45]
          appoint := .determined [.elect .legislature] [h75, a45]
          confirm := .determined [] [a45]
          term := .determined {} [a52]
          remove := .determined [.forCause [hearsPresident, assemblyVotes],
            .forCause [presidentProposes, assemblyVotes]]
              [r47, r52, a67, a67decides, a67hears, h126] }
        [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126] }

/-- An exceptional situation, from 1998 to 9 April 2019. -/
def exceptional1998 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation, or from 2019 one of disaster too, lasts in the country."
    basis := [d13, d25, h101, a52]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { nominate := .undetermined [situation, specialRules]
          appoint := .undetermined [situation, specialRules]
          confirm := .undetermined [situation, specialRules]
          term := .determined {} [a52]
          remove := .undetermined [situation, specialRules] }
        [d13, d25, h101, a52] }

/-- From 1 January 1998 to 9 April 2019: the Ley No. 82/1997 alone. -/
def underLaw82 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1998, month := 1, day := 1 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "municipal-judge"
        summary := "A judge of a municipal court who enters by the competition."
        basis := [h108, a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, h126]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [a42]
              appoint := .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                presidentProposes,
                hearsMunicipality, .elect provincialAssembly]
                  [a19, a20, a42, a46, a46hears]
              confirm := .determined [] [a46]
              term := .determined {} [a52]
              remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
                .forCause [presidentProposes, provincialAssemblyVotes]]
                  [h108, a67, a67decides, a67hears, h126] }
            [h108, a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, h126] }
    exceptions := [direct1998, provincial1998, head1998, island1998, supreme1998, vice1998,
      president1998, exceptional1998] }

/-- A municipal judge chosen without the competition, from 10 April to 12 July 2019. -/
def directConstitution : Exception Local Answer :=
  { name := "without-competition"
    summary := "The judge is chosen exceptionally without the competition."
    basis := [a19, a20, a42direct, a46, a46hears, a48, a52, a67, a67decides, a67hears,
       c149law, c150, c155, c4trans]
    applies := fun _ l => !l.exceptional && l.post == .municipal && l.direct
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42direct, a48]
          appoint := .determined [.decision .judicialCouncil, hearsMunicipality,
            .elect provincialAssembly]
              [a19, a20, a46, a46hears, a48, c149law, c4trans]
          confirm := .determined [] [a46, c4trans]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, .decision provincialAssembly],
            .forCause [presidentProposes, .decision provincialAssembly]]
              [a67, a67decides, a67hears, c150, c155, c4trans] }
        [a19, a20, a42direct, a46, a46hears, a48, a52, a67, a67decides, a67hears,
         c149law, c150, c155, c4trans] }

/-- A judge of a provincial court, from 10 April to 12 July 2019. -/
def provincialConstitution : Exception Local Answer :=
  { name := "provincial-judge"
    summary := "The judge sits in a provincial court."
    basis := [a19, a20, a42, a42direct, a46provincial, a48, a52, a67, a67decides, a67hears,
       c149law, c150, c155, c4trans]
    applies := fun _ l => !l.exceptional && l.post == .provincial
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint :=
            if l.direct then
              .determined [.decision .judicialCouncil, .elect provincialAssembly]
                [a19, a20, a46provincial, a48, c149law, c4trans]
            else
              .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                presidentProposes,
                .elect provincialAssembly]
                [a19, a20, a42, a46provincial, c149law, c4trans]
          confirm := .determined [] [a46provincial, c4trans]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, .decision provincialAssembly],
            .forCause [presidentProposes, .decision provincialAssembly]]
              [a67, a67decides, a67hears, c150, c155, c4trans] }
        [a19, a20, a42, a42direct, a46provincial, a48, a52, a67, a67decides,
         a67hears, c149law, c150, c155, c4trans] }

/-- The president or a vice-president of a provincial court, from 10 April to 12 July 2019. -/
def headConstitution : Exception Local Answer :=
  { name := "provincial-head"
    summary := "The judge is the president or a vice-president of a provincial court."
    basis := [a19, a20, a42heads, a46provincial, a52, a67, a67decides, a67hears, c149law,
       c150, c155, c4trans]
    applies := fun _ l => !l.exceptional && l.post == .provincialHead
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42heads, a46provincial]
          appoint := .determined [.decision .judicialCouncil, .elect provincialAssembly]
              [a19, a20, a42heads, a46provincial, c149law, c4trans]
          confirm := .determined [] [a46provincial, c4trans]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, .decision provincialAssembly],
            .forCause [presidentProposes, .decision provincialAssembly]]
              [a67, a67decides, a67hears, c150, c155, c4trans] }
        [a19, a20, a42heads, a46provincial, a52, a67, a67decides, a67hears, c149law,
         c150, c155, c4trans] }

/-- A judge of Isla de la Juventud, from 10 April to 12 July 2019. -/
def islandConstitution : Exception Local Answer :=
  { name := "island-judge"
    summary := "The judge sits in the courts of Isla de la Juventud."
    basis := [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears,
       c149law, c150, c155, c190]
    applies := fun _ l => !l.exceptional && (l.post == .island || l.post == .islandHead)
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint :=
            if l.direct then
              .determined [.decision .judicialCouncil, .elect municipalAssembly]
                [a19, a20, a46island, a48, c149law]
            else
              .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                presidentProposes,
                .elect municipalAssembly]
                [a19, a20, a42, a46island, c149law]
          confirm := .determined [] [a46island]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, municipalityVotes],
            .forCause [presidentProposes, municipalityVotes]]
              [a67, a67decides, a67hears, c150, c155, c190] }
        [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears,
         c149law, c150, c155, c190] }

/-- A judge of the Supreme Court, from 10 April to 12 July 2019. -/
def supremeConstitution : Exception Local Answer :=
  { name := "supreme-judge"
    summary := "The judge sits in the Supreme Court, outside its military chamber."
    basis := [a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides, a67hears,
       c109judges, c109revoke, c110, c110quorum, c120, c122, c122report, c123, c149, c150, c155]
    applies := fun _ l => !l.exceptional && l.post == .supreme
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint :=
            if l.recess then

              if l.direct then
                .determined [.decision .judicialCouncil, .elect stateCouncil]
                  [a19supreme, a20, a45judges, a48, c122, c149]
              else
                .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                  presidentProposes,
                  .elect stateCouncil]
                  [a19supreme, a20, a42, a45judges, c122, c149]
            else

              if l.direct then
                .determined [.decision .judicialCouncil, .elect .legislature]
                  [a19supreme, a20, a45judges, a48, c109judges, c149]
              else
                .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                  presidentProposes,
                  .elect .legislature]
                  [a19supreme, a20, a42, a45judges, c109judges, c149]
          confirm :=
            if l.recess then
              .undetermined [ratification]
            else
              .determined [] [a45judges, c109judges, c149]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, assemblyVotes],
            .forCause [presidentProposes, assemblyVotes],
             .forCause [hearsPresident, stateCouncilVotes],
             .forCause [presidentProposes, stateCouncilVotes]]
              [a67, a67decides, a67hears, c109revoke, c110, c110quorum, c122, c123,
               c150, c155] }
        [a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides, a67hears,
         c109judges, c109revoke, c110, c110quorum, c120, c122, c122report, c123, c149, c150,
         c155] }

/-- A vice-president of the Supreme Court, from 10 April to 12 July 2019. -/
def viceConstitution : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court."
    basis := [a42heads, a45, a52, a67, a67decides, a67hears, c109judges, c109revoke, c110,
       c110quorum, c120, c122, c122report, c123, c150, c155]
    applies := fun _ l => !l.exceptional && l.post == .supremeVice
    outcome := fun _ l =>
      .determined
        { nominate := .undetermined [proposer]
          appoint :=
            if l.recess then
              .determined [.elect stateCouncil] [c122]
            else
              .determined [.elect .legislature] [a45, c109judges]
          confirm :=
            if l.recess then
              .undetermined [ratification]
            else
              .determined [] [a45, c109judges]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, assemblyVotes],
            .forCause [presidentProposes, assemblyVotes],
             .forCause [hearsPresident, stateCouncilVotes],
             .forCause [presidentProposes, stateCouncilVotes]]
              [a67, a67decides, a67hears, c109revoke, c110, c110quorum, c122, c123,
               c150, c155] }
        [a42heads, a45, a52, a67, a67decides, a67hears, c109judges, c109revoke, c110, c110quorum,
         c120, c122, c122report, c123, c150, c155] }

/-- The President of the Supreme Court, from 10 April to 12 July 2019. -/
def presidentConstitution : Exception Local Answer :=
  { name := "supreme-president"
    summary := "The judge is the President of the Supreme Court."
    basis := [a42heads, a52, a67, a67decides, a67hears, c109, c109revoke, c110, c110quorum,
       c122only, c125, c128, c150, c155]
    applies := fun _ l => !l.exceptional && l.post == .supremePresident
    outcome := fun _ _ =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [c125, c128]
          appoint := .determined [.elect .legislature] [c109, c122only]
          confirm := .determined [] [c109]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, assemblyVotes],
            .forCause [.initiative [.actor .headOfState], assemblyVotes]]
              [a67, a67decides, a67hears, c109revoke, c110, c110quorum, c122only, c125, c128,
               c150, c155] }
        [a42heads, a52, a67, a67decides, a67hears, c109, c109revoke, c110, c110quorum, c122only,
         c125, c128, c150, c155] }

/-- An exceptional or disaster situation, from 10 April to 12 July 2019. -/
def exceptionalConstitution : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation, or from 2019 one of disaster too, lasts in the country."
    basis := [d13, a52, c149, c150, c218]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { nominate := .undetermined [situation2019, specialRules2019]
          appoint := .undetermined [situation2019, specialRules2019]
          confirm := .undetermined [situation2019, specialRules2019]
          term := .determined {} [a52, c150]
          remove := .undetermined [situation2019, specialRules2019] }
        [d13, a52, c149, c150, c218] }

/-- From 10 April to 12 July 2019: the Constitution, with the Ley No. 82 and the provincial
assemblies. -/
def underConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2019, month := 7, day := 12 } }
    general :=
      { name := "municipal-judge"
        summary := "A judge of a municipal court who enters by the competition."
        basis := [a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, c149law,
           c150, c155, c4trans]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [a42]
              appoint := .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                presidentProposes,
                hearsMunicipality, .elect provincialAssembly]
                  [a19, a20, a42, a46, a46hears, c149law, c4trans]
              confirm := .determined [] [a46, c4trans]
              term := .determined {} [a52, c150]
              remove := .determined [.forCause [hearsPresident, .decision provincialAssembly],
                .forCause [presidentProposes, .decision provincialAssembly]]
                  [a67, a67decides, a67hears, c150, c155, c4trans] }
            [a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, c149law,
             c150, c155, c4trans] }
    exceptions := [directConstitution, provincialConstitution, headConstitution,
      islandConstitution,
      supremeConstitution, viceConstitution, presidentConstitution,
      exceptionalConstitution] }

/-- A municipal judge chosen without the competition, from 13 July 2019 to 15 January 2020. -/
def directGovernors : Exception Local Answer :=
  { name := "without-competition"
    summary := "The judge is chosen exceptionally without the competition."
    basis := [a42direct, a46, a48, a52, c150, c4trans, e252]
    applies := fun _ l => !l.exceptional && l.post == .municipal && l.direct
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42direct, a48]
          appoint := .undetermined [seated]
          confirm := .undetermined [seated]
          term := .determined {} [a52, c150]
          remove := .undetermined [seated] }
        [a42direct, a46, a48, a52, c150, c4trans, e252] }

/-- A judge of a provincial court, from 13 July 2019 to 15 January 2020. -/
def provincialGovernors : Exception Local Answer :=
  { name := "provincial-judge"
    summary := "The judge sits in a provincial court."
    basis := [a42, a42direct, a46provincial, a48, a52, c150, c4trans, e252]
    applies := fun _ l => !l.exceptional && l.post == .provincial
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint := .undetermined [seated]
          confirm := .undetermined [seated]
          term := .determined {} [a52, c150]
          remove := .undetermined [seated] }
        [a42, a42direct, a46provincial, a48, a52, c150, c4trans, e252] }

/-- The president or a vice-president of a provincial court, from 13 July 2019 to 15 January 2020.
-/
def headGovernors : Exception Local Answer :=
  { name := "provincial-head"
    summary := "The judge is the president or a vice-president of a provincial court."
    basis := [a42heads, a46provincial, a52, c150, c4trans, e252]
    applies := fun _ l => !l.exceptional && l.post == .provincialHead
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42heads, a46provincial]
          appoint := .undetermined [seated]
          confirm := .undetermined [seated]
          term := .determined {} [a52, c150]
          remove := .undetermined [seated] }
        [a42heads, a46provincial, a52, c150, c4trans, e252] }

/-- A judge of Isla de la Juventud, from 13 July 2019 to 15 January 2020. -/
def islandGovernors : Exception Local Answer :=
  { name := "island-judge"
    summary := "The judge sits in the courts of Isla de la Juventud."
    basis := [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears,
       c149law, c150, c155, c190]
    applies := fun _ l => !l.exceptional && (l.post == .island || l.post == .islandHead)
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint :=
            if l.direct then
              .determined [.decision .judicialCouncil, .elect municipalAssembly]
                [a19, a20, a46island, a48, c149law]
            else
              .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                presidentProposes,
                .elect municipalAssembly]
                [a19, a20, a42, a46island, c149law]
          confirm := .determined [] [a46island]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, municipalityVotes],
            .forCause [presidentProposes, municipalityVotes]]
              [a67, a67decides, a67hears, c150, c155, c190] }
        [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears,
         c149law, c150, c155, c190] }

/-- A judge of the Supreme Court, from 13 July 2019 to 15 January 2020. -/
def supremeGovernors : Exception Local Answer :=
  { name := "supreme-judge"
    summary := "The judge sits in the Supreme Court, outside its military chamber."
    basis := [a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides, a67hears,
       c109judges, c109revoke, c110, c110quorum, c120, c122, c122report, c123, c149, c150, c155]
    applies := fun _ l => !l.exceptional && l.post == .supreme
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint :=
            if l.recess then

              if l.direct then
                .determined [.decision .judicialCouncil, .elect stateCouncil]
                  [a19supreme, a20, a45judges, a48, c122, c149]
              else
                .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                  presidentProposes,
                  .elect stateCouncil]
                  [a19supreme, a20, a42, a45judges, c122, c149]
            else

              if l.direct then
                .determined [.decision .judicialCouncil, .elect .legislature]
                  [a19supreme, a20, a45judges, a48, c109judges, c149]
              else
                .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                  presidentProposes,
                  .elect .legislature]
                  [a19supreme, a20, a42, a45judges, c109judges, c149]
          confirm :=
            if l.recess then
              .undetermined [ratification]
            else
              .determined [] [a45judges, c109judges, c149]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, assemblyVotes],
            .forCause [presidentProposes, assemblyVotes],
             .forCause [hearsPresident, stateCouncilVotes],
             .forCause [presidentProposes, stateCouncilVotes]]
              [a67, a67decides, a67hears, c109revoke, c110, c110quorum, c122, c123,
               c150, c155] }
        [a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides, a67hears,
         c109judges, c109revoke, c110, c110quorum, c120, c122, c122report, c123, c149, c150,
         c155] }

/-- A vice-president of the Supreme Court, from 13 July 2019 to 15 January 2020. -/
def viceGovernors : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court."
    basis := [a42heads, a45, a52, a67, a67decides, a67hears, c109judges, c109revoke, c110,
       c110quorum, c120, c122, c122report, c123, c150, c155]
    applies := fun _ l => !l.exceptional && l.post == .supremeVice
    outcome := fun _ l =>
      .determined
        { nominate := .undetermined [proposer]
          appoint :=
            if l.recess then
              .determined [.elect stateCouncil] [c122]
            else
              .determined [.elect .legislature] [a45, c109judges]
          confirm :=
            if l.recess then
              .undetermined [ratification]
            else
              .determined [] [a45, c109judges]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, assemblyVotes],
            .forCause [presidentProposes, assemblyVotes],
             .forCause [hearsPresident, stateCouncilVotes],
             .forCause [presidentProposes, stateCouncilVotes]]
              [a67, a67decides, a67hears, c109revoke, c110, c110quorum, c122, c123,
               c150, c155] }
        [a42heads, a45, a52, a67, a67decides, a67hears, c109judges, c109revoke, c110, c110quorum,
         c120, c122, c122report, c123, c150, c155] }

/-- The President of the Supreme Court, from 13 July 2019 to 15 January 2020. -/
def presidentGovernors : Exception Local Answer :=
  { name := "supreme-president"
    summary := "The judge is the President of the Supreme Court."
    basis := [a42heads, a52, a67, a67decides, a67hears, c109, c109revoke, c110, c110quorum,
       c122only, c125, c128, c150, c155]
    applies := fun _ l => !l.exceptional && l.post == .supremePresident
    outcome := fun _ _ =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [c125, c128]
          appoint := .determined [.elect .legislature] [c109, c122only]
          confirm := .determined [] [c109]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, assemblyVotes],
            .forCause [.initiative [.actor .headOfState], assemblyVotes]]
              [a67, a67decides, a67hears, c109revoke, c110, c110quorum, c122only, c125, c128,
               c150, c155] }
        [a42heads, a52, a67, a67decides, a67hears, c109, c109revoke, c110, c110quorum, c122only,
         c125, c128, c150, c155] }

/-- An exceptional or disaster situation, from 13 July 2019 to 15 January 2020. -/
def exceptionalGovernors : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation, or from 2019 one of disaster too, lasts in the country."
    basis := [d13, a52, c149, c150, c218]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { nominate := .undetermined [situation2019, specialRules2019]
          appoint := .undetermined [situation2019, specialRules2019]
          confirm := .undetermined [situation2019, specialRules2019]
          term := .determined {} [a52, c150]
          remove := .undetermined [situation2019, specialRules2019] }
        [d13, a52, c149, c150, c218] }

/-- From 13 July 2019 to 15 January 2020: the governors can be elected, and the provincial
assemblies end on a day the mirror does not give. -/
def untilGovernors : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 7, day := 13 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "municipal-judge"
        summary := "A judge of a municipal court who enters by the competition."
        basis := [a42, a46, a52, c150, c4trans, e252]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [a42]
              appoint := .undetermined [seated]
              confirm := .undetermined [seated]
              term := .determined {} [a52, c150]
              remove := .undetermined [seated] }
            [a42, a46, a52, c150, c4trans, e252] }
    exceptions := [directGovernors, provincialGovernors, headGovernors, islandGovernors,
      supremeGovernors, viceGovernors, presidentGovernors, exceptionalGovernors] }

/-- A municipal judge chosen without the competition, from 16 January to 24 March 2020. -/
def direct2020 : Exception Local Answer :=
  { name := "without-competition"
    summary := "The judge is chosen exceptionally without the competition."
    basis := [a42direct, a46, a48, a52, c150, c4trans, e252]
    applies := fun _ l => !l.exceptional && l.post == .municipal && l.direct
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42direct, a48]
          appoint := .undetermined [seated]
          confirm := .undetermined [seated]
          term := .determined {} [a52, c150]
          remove := .undetermined [seated] }
        [a42direct, a46, a48, a52, c150, c4trans, e252] }

/-- A judge of a provincial court, from 16 January to 24 March 2020. -/
def provincial2020 : Exception Local Answer :=
  { name := "provincial-judge"
    summary := "The judge sits in a provincial court."
    basis := [a42, a42direct, a46provincial, a48, a52, c150, c4trans, e252]
    applies := fun _ l => !l.exceptional && l.post == .provincial
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint := .undetermined [seated]
          confirm := .undetermined [seated]
          term := .determined {} [a52, c150]
          remove := .undetermined [seated] }
        [a42, a42direct, a46provincial, a48, a52, c150, c4trans, e252] }

/-- The president or a vice-president of a provincial court, from 16 January to 24 March 2020. -/
def head2020 : Exception Local Answer :=
  { name := "provincial-head"
    summary := "The judge is the president or a vice-president of a provincial court."
    basis := [a42heads, a46provincial, a52, c150, c4trans, e252]
    applies := fun _ l => !l.exceptional && l.post == .provincialHead
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42heads, a46provincial]
          appoint := .undetermined [seated]
          confirm := .undetermined [seated]
          term := .determined {} [a52, c150]
          remove := .undetermined [seated] }
        [a42heads, a46provincial, a52, c150, c4trans, e252] }

/-- A judge of Isla de la Juventud, from 16 January to 24 March 2020. -/
def island2020 : Exception Local Answer :=
  { name := "island-judge"
    summary := "The judge sits in the courts of Isla de la Juventud."
    basis := [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears,
       c149law, c150, c155, m44, m60]
    applies := fun _ l => !l.exceptional && (l.post == .island || l.post == .islandHead)
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint :=
            if l.direct then
              .determined [.decision .judicialCouncil, .elect municipalAssembly]
                [a19, a20, a46island, a48, c149law]
            else
              .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                presidentProposes,
                .elect municipalAssembly]
                [a19, a20, a42, a46island, c149law]
          confirm := .determined [] [a46island]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, municipalityVotesSince2020],
            .forCause [presidentProposes, municipalityVotesSince2020]]
              [a67, a67decides, a67hears, c150, c155, m44, m60] }
        [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears,
         c149law, c150, c155, m44, m60] }

/-- A judge of the Supreme Court, from 16 January to 24 March 2020. -/
def supreme2020 : Exception Local Answer :=
  { name := "supreme-judge"
    summary := "The judge sits in the Supreme Court, outside its military chamber."
    basis := [a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides, a67hears,
       c109judges, c109revoke, c110quorum, c120, c122, c122report, c123, c149, c150, c155, n18,
       n21, n108, n188, n262, n308, n308report]
    applies := fun _ l => !l.exceptional && l.post == .supreme
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint :=
            if l.recess then

              if l.direct then
                .determined [.decision .judicialCouncil, .elect stateCouncil]
                  [a19supreme, a20, a45judges, a48, c122, c149, n308]
              else
                .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                  presidentProposes,
                  .elect stateCouncil]
                  [a19supreme, a20, a42, a45judges, c122, c149, n308]
            else

              if l.direct then
                .determined [.decision .judicialCouncil, .elect .legislature]
                  [a19supreme, a20, a45judges, a48, c109judges, c149]
              else
                .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                  presidentProposes,
                  .elect .legislature]
                  [a19supreme, a20, a42, a45judges, c109judges, c149]
          confirm :=
            if l.recess then
              .undetermined [ratificationSince2020]
            else
              .determined [] [a45judges, c109judges, c149]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, assemblyVotesSince2020],
            .forCause [presidentProposes, assemblyVotesSince2020],
             .forCause [hearsPresident, stateCouncilVotes],
             .forCause [presidentProposes, stateCouncilVotes]]
              [a67, a67decides, a67hears, c109revoke, c110quorum, c122, c123, c150,
               c155, n18, n21, n108, n308] }
        [a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides, a67hears,
         c109judges, c109revoke, c110quorum, c120, c122, c122report, c123, c149, c150, c155, n18,
         n21, n108, n188, n262, n308, n308report] }

/-- A vice-president of the Supreme Court, from 16 January to 24 March 2020. -/
def vice2020 : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court."
    basis := [a42heads, a45, a52, a67, a67decides, a67hears, c109judges, c109revoke, c110quorum,
       c120, c122, c122report, c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report]
    applies := fun _ l => !l.exceptional && l.post == .supremeVice
    outcome := fun _ l =>
      .determined
        { nominate := .undetermined [proposer]
          appoint :=
            if l.recess then
              .determined [.elect stateCouncil] [c122, n308]
            else
              .determined [.elect .legislature] [a45, c109judges]
          confirm :=
            if l.recess then
              .undetermined [ratificationSince2020]
            else
              .determined [] [a45, c109judges]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, assemblyVotesSince2020],
            .forCause [presidentProposes, assemblyVotesSince2020],
             .forCause [hearsPresident, stateCouncilVotes],
             .forCause [presidentProposes, stateCouncilVotes]]
              [a67, a67decides, a67hears, c109revoke, c110quorum, c122, c123, c150,
               c155, n18, n21, n108, n308] }
        [a42heads, a45, a52, a67, a67decides, a67hears, c109judges, c109revoke, c110quorum, c120,
         c122, c122report, c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report] }

/-- The President of the Supreme Court, from 16 January to 24 March 2020. -/
def president2020 : Exception Local Answer :=
  { name := "supreme-president"
    summary := "The judge is the President of the Supreme Court."
    basis := [a42heads, a52, a67, a67decides, a67hears, c109, c109revoke, c110quorum, c122only,
       c125, c128, c150, c155, n18, n21, n108]
    applies := fun _ l => !l.exceptional && l.post == .supremePresident
    outcome := fun _ _ =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [c125, c128]
          appoint := .determined [.elect .legislature] [c109, c122only]
          confirm := .determined [] [c109]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, assemblyVotesSince2020],
            .forCause [.initiative [.actor .headOfState], assemblyVotesSince2020]]
              [a67, a67decides, a67hears, c109revoke, c110quorum, c122only, c125, c128, c150,
               c155, n18, n21, n108] }
        [a42heads, a52, a67, a67decides, a67hears, c109, c109revoke, c110quorum, c122only, c125,
         c128, c150, c155, n18, n21, n108] }

/-- An exceptional or disaster situation, from 16 January to 24 March 2020. -/
def exceptional2020 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation, or from 2019 one of disaster too, lasts in the country."
    basis := [d13, a52, c149, c150, c218, n236]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { nominate := .undetermined [situation2020, specialRules2019]
          appoint := .undetermined [situation2020, specialRules2019]
          confirm := .undetermined [situation2020, specialRules2019]
          term := .determined {} [a52, c150]
          remove := .undetermined [situation2020, specialRules2019] }
        [d13, a52, c149, c150, c218, n236] }

/-- From 16 January to 24 March 2020: with the Leyes No. 131 and No. 132 of 2019. -/
def underLaw131 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2020, month := 3, day := 24 } }
    general :=
      { name := "municipal-judge"
        summary := "A judge of a municipal court who enters by the competition."
        basis := [a42, a46, a52, c150, c4trans, e252]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [a42]
              appoint := .undetermined [seated]
              confirm := .undetermined [seated]
              term := .determined {} [a52, c150]
              remove := .undetermined [seated] }
            [a42, a46, a52, c150, c4trans, e252] }
    exceptions := [direct2020, provincial2020, head2020, island2020, supreme2020, vice2020,
      president2020, exceptional2020] }

/-- A municipal judge chosen without the competition, from 25 March 2020 to 31 December 2021. -/
def directAgreement : Exception Local Answer :=
  { name := "without-competition"
    summary := "The judge is chosen exceptionally without the competition."
    basis := [a19, a20, a42direct, a46hears, a52, a67, c149law, c150, c155, c182, k1]
    applies := fun _ l => !l.exceptional && l.post == .municipal && l.direct
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42direct, k1]
          appoint := .determined [.decision .judicialCouncil, hearsMunicipality,
            .elect councilOfProvince]
              [a19, a20, a46hears, c149law, k1]
          confirm := .determined [] [k1]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [presidentProposes, provinceVotes]]
              [a67, c150, c155, c182, k1] }
        [a19, a20, a42direct, a46hears, a52, a67, c149law, c150, c155, c182, k1] }

/-- A judge of a provincial court, from 25 March 2020 to 31 December 2021. -/
def provincialAgreement : Exception Local Answer :=
  { name := "provincial-judge"
    summary := "The judge sits in a provincial court."
    basis := [a19, a20, a42, a42direct, a52, a67, c149law, c150, c155, c182, k1]
    applies := fun _ l => !l.exceptional && l.post == .provincial
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, k1]
            else
              .determined .application [a42]
          appoint :=
            if l.direct then
              .determined [.decision .judicialCouncil, .elect councilOfProvince]
                [a19, a20, c149law, k1]
            else
              .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                presidentProposes,
                .elect councilOfProvince]
                [a19, a20, a42, c149law, k1]
          confirm := .determined [] [k1]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [presidentProposes, provinceVotes]]
              [a67, c150, c155, c182, k1] }
        [a19, a20, a42, a42direct, a52, a67, c149law, c150, c155, c182, k1] }

/-- The president or a vice-president of a provincial court,
  from 25 March 2020 to 31 December 2021.
-/
def headAgreement : Exception Local Answer :=
  { name := "provincial-head"
    summary := "The judge is the president or a vice-president of a provincial court."
    basis := [a19, a20, a42heads, a52, a67, c149law, c150, c155, c182, k1]
    applies := fun _ l => !l.exceptional && l.post == .provincialHead
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42heads, k1]
          appoint := .determined [.decision .judicialCouncil, .elect councilOfProvince]
              [a19, a20, a42heads, c149law, k1]
          confirm := .determined [] [k1]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [presidentProposes, provinceVotes]]
              [a67, c150, c155, c182, k1] }
        [a19, a20, a42heads, a52, a67, c149law, c150, c155, c182, k1] }

/-- A judge of Isla de la Juventud, from 25 March 2020 to 31 December 2021. -/
def islandAgreement : Exception Local Answer :=
  { name := "island-judge"
    summary := "The judge sits in the courts of Isla de la Juventud."
    basis := [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears,
       c149law, c150, c155, m44, m60]
    applies := fun _ l => !l.exceptional && (l.post == .island || l.post == .islandHead)
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint :=
            if l.direct then
              .determined [.decision .judicialCouncil, .elect municipalAssembly]
                [a19, a20, a46island, a48, c149law]
            else
              .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                presidentProposes,
                .elect municipalAssembly]
                [a19, a20, a42, a46island, c149law]
          confirm := .determined [] [a46island]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, municipalityVotesSince2020],
            .forCause [presidentProposes, municipalityVotesSince2020]]
              [a67, a67decides, a67hears, c150, c155, m44, m60] }
        [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears,
         c149law, c150, c155, m44, m60] }

/-- A judge of the Supreme Court, from 25 March 2020 to 31 December 2021. -/
def supremeAgreement : Exception Local Answer :=
  { name := "supreme-judge"
    summary := "The judge sits in the Supreme Court, outside its military chamber."
    basis := [a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides, a67hears,
       c109judges, c109revoke, c110quorum, c120, c122, c122report, c123, c149, c150, c155, n18,
       n21, n108, n188, n262, n308, n308report]
    applies := fun _ l => !l.exceptional && l.post == .supreme
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42]
          appoint :=
            if l.recess then

              if l.direct then
                .determined [.decision .judicialCouncil, .elect stateCouncil]
                  [a19supreme, a20, a45judges, a48, c122, c149, n308]
              else
                .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                  presidentProposes,
                  .elect stateCouncil]
                  [a19supreme, a20, a42, a45judges, c122, c149, n308]
            else

              if l.direct then
                .determined [.decision .judicialCouncil, .elect .legislature]
                  [a19supreme, a20, a45judges, a48, c109judges, c149]
              else
                .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                  presidentProposes,
                  .elect .legislature]
                  [a19supreme, a20, a42, a45judges, c109judges, c149]
          confirm :=
            if l.recess then
              .undetermined [ratificationSince2020]
            else
              .determined [] [a45judges, c109judges, c149]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, assemblyVotesSince2020],
            .forCause [presidentProposes, assemblyVotesSince2020],
             .forCause [hearsPresident, stateCouncilVotes],
             .forCause [presidentProposes, stateCouncilVotes]]
              [a67, a67decides, a67hears, c109revoke, c110quorum, c122, c123, c150,
               c155, n18, n21, n108, n308] }
        [a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides, a67hears,
         c109judges, c109revoke, c110quorum, c120, c122, c122report, c123, c149, c150, c155, n18,
         n21, n108, n188, n262, n308, n308report] }

/-- A vice-president of the Supreme Court, from 25 March 2020 to 31 December 2021. -/
def viceAgreement : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court."
    basis := [a42heads, a45, a52, a67, a67decides, a67hears, c109judges, c109revoke, c110quorum,
       c120, c122, c122report, c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report]
    applies := fun _ l => !l.exceptional && l.post == .supremeVice
    outcome := fun _ l =>
      .determined
        { nominate := .undetermined [proposer]
          appoint :=
            if l.recess then
              .determined [.elect stateCouncil] [c122, n308]
            else
              .determined [.elect .legislature] [a45, c109judges]
          confirm :=
            if l.recess then
              .undetermined [ratificationSince2020]
            else
              .determined [] [a45, c109judges]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, assemblyVotesSince2020],
            .forCause [presidentProposes, assemblyVotesSince2020],
             .forCause [hearsPresident, stateCouncilVotes],
             .forCause [presidentProposes, stateCouncilVotes]]
              [a67, a67decides, a67hears, c109revoke, c110quorum, c122, c123, c150,
               c155, n18, n21, n108, n308] }
        [a42heads, a45, a52, a67, a67decides, a67hears, c109judges, c109revoke, c110quorum, c120,
         c122, c122report, c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report] }

/-- The President of the Supreme Court, from 25 March 2020 to 31 December 2021. -/
def presidentAgreement : Exception Local Answer :=
  { name := "supreme-president"
    summary := "The judge is the President of the Supreme Court."
    basis := [a42heads, a52, a67, a67decides, a67hears, c109, c109revoke, c110quorum, c122only,
       c125, c128, c150, c155, n18, n21, n108]
    applies := fun _ l => !l.exceptional && l.post == .supremePresident
    outcome := fun _ _ =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [c125, c128]
          appoint := .determined [.elect .legislature] [c109, c122only]
          confirm := .determined [] [c109]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, assemblyVotesSince2020],
            .forCause [.initiative [.actor .headOfState], assemblyVotesSince2020]]
              [a67, a67decides, a67hears, c109revoke, c110quorum, c122only, c125, c128, c150,
               c155, n18, n21, n108] }
        [a42heads, a52, a67, a67decides, a67hears, c109, c109revoke, c110quorum, c122only, c125,
         c128, c150, c155, n18, n21, n108] }

/-- An exceptional or disaster situation, from 25 March 2020 to 31 December 2021. -/
def exceptionalAgreement : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation, or from 2019 one of disaster too, lasts in the country."
    basis := [d13, a52, c149, c150, c218, n236]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { nominate := .undetermined [situation2020, specialRules2019]
          appoint := .undetermined [situation2020, specialRules2019]
          confirm := .undetermined [situation2020, specialRules2019]
          term := .determined {} [a52, c150]
          remove := .undetermined [situation2020, specialRules2019] }
        [d13, a52, c149, c150, c218, n236] }

/-- From 25 March 2020, the day from which the mirror holds the Acuerdo No. 24/2020, to 31 December
2021: the provincial councils elect. -/
def underAgreement : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 3, day := 25 }
        stop := some { year := 2021, month := 12, day := 31 } }
    general :=
      { name := "municipal-judge"
        summary := "A judge of a municipal court who enters by the competition."
        basis := [a19, a20, a42, a46hears, a52, a67, c149law, c150, c155, c182, k1]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [a42]
              appoint := .determined [.examination .judicialCouncil, .decision .judicialCouncil,
                presidentProposes,
                hearsMunicipality, .elect councilOfProvince]
                  [a19, a20, a42, a46hears, c149law, k1]
              confirm := .determined [] [k1]
              term := .determined {} [a52, c150]
              remove := .determined [.forCause [presidentProposes, provinceVotes]]
                  [a67, c150, c155, c182, k1] }
            [a19, a20, a42, a46hears, a52, a67, c149law, c150, c155, c182, k1] }
    exceptions := [directAgreement, provincialAgreement, headAgreement, islandAgreement,
      supremeAgreement, viceAgreement, presidentAgreement, exceptionalAgreement] }

/-- A judge of a provincial or municipal court chosen without a competition, from 2022. -/
def direct2022 : Exception Local Answer :=
  { name := "without-competition"
    summary := "The judge is chosen exceptionally without the competition."
    basis := [c149law, c150, c155, j11, j28, j29decides, j68direct, j74, j77, j77hears,
       j78, j80, j120, j120hears, j2trans]
    applies := fun _ l => !l.exceptional && l.direct &&
      (l.post == .municipal || l.post == .provincial || l.post == .island)
    outcome := fun _ l =>
      .determined
        { nominate :=
            .determined
              (.only [.actor (.other "Consejo de Gobierno del Tribunal Provincial Popular")])
              [j68direct, j80]
          appoint := .determined [.elect .judicialCouncil] [c149law, j68direct, j80]
          confirm := .determined [] [j80]
          term := .determined {} [c150, j74, j78]
          remove :=
            if l.earlier then
              .undetermined [earlierRevocation, regulation]
            else
              .determined [.forCause [hearsPresident, hearsProvince, councilVotes],
             .forCause [presidentProposes, councilVotes],
             .forCause [hearsPresident, hearsProvince, hearsUnion, councilVotes]]
              [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears] }
        [c149law, c150, c155, j11, j28, j29decides, j68direct, j74, j77, j77hears,
         j78, j80, j120, j120hears, j2trans] }

/-- The president or a vice-president of a provincial court, from 2022. -/
def head2022 : Exception Local Answer :=
  { name := "provincial-head"
    summary := "The judge is the president or a vice-president of a provincial court."
    basis := [c149law, c150, c155, j11, j28, j29decides, j68, j68direct, j69, j74, j77,
       j77hears, j78, j80heads, j80hears, j120, j120hears, j2trans]
    applies := fun _ l => !l.exceptional && l.post == .provincialHead
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [j68direct, j80heads]
            else
              .determined .application [j68, j69]
          appoint :=
            if l.direct then
              .determined [.consultation provincialCouncil, .elect .judicialCouncil]
                [c149law, j68direct, j80heads, j80hears]
            else
              .determined [.examination .judicialCouncil, .consultation provincialCouncil,
                presidentProposes, .elect .judicialCouncil]
                [c149law, j68, j69, j80heads, j80hears]
          confirm := .determined [] [j80heads]
          term := .determined {} [c150, j74, j78]
          remove :=
            if l.earlier then
              .undetermined [earlierRevocation, regulation]
            else
              .determined [.forCause [hearsPresident, hearsProvince, councilVotes],
             .forCause [presidentProposes, councilVotes],
             .forCause [hearsPresident, hearsProvince, hearsUnion, councilVotes]]
              [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears] }
        [c149law, c150, c155, j11, j28, j29decides, j68, j68direct, j69, j74, j77,
         j77hears, j78, j80heads, j80hears, j120, j120hears, j2trans] }

/-- The president or a vice-president of the special court of Isla de la Juventud, from
2022. -/
def islandHead2022 : Exception Local Answer :=
  { name := "island-head"
    summary := "The judge is the president or a vice-president of the special court of Isla de la \
      Juventud."
    basis := [c149law, c150, c155, j11, j28, j29decides, j37, j68, j68direct, j69, j74,
       j77, j77hears, j78, j80heads, j80hears, j120, j120hears, j2trans]
    applies := fun _ l => !l.exceptional && l.post == .islandHead
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [j37, j68direct, j80heads]
            else
              .determined .application [j68, j69]
          appoint :=
            if l.direct then
              .determined [.consultation provincialCouncil, .elect .judicialCouncil]
                [c149law, j37, j68direct, j80heads, j80hears]
            else
              .determined [.examination .judicialCouncil, .consultation provincialCouncil,
                presidentProposes, .elect .judicialCouncil]
                [c149law, j37, j68, j69, j80heads, j80hears]
          confirm := .determined [] [j37, j80heads]
          term := .determined {} [c150, j74, j78]
          remove :=
            if l.earlier then
              .undetermined [earlierRevocation, regulation]
            else
              .determined [.forCause [hearsPresident, hearsProvince, councilVotes],
             .forCause [presidentProposes, councilVotes],
             .forCause [hearsPresident, hearsProvince, hearsUnion, councilVotes]]
              [c150, c155, j11, j28, j29decides, j37, j77, j77hears, j120, j120hears] }
        [c149law, c150, c155, j11, j28, j29decides, j37, j68, j68direct, j69, j74,
         j77, j77hears, j78, j80heads, j80hears, j120, j120hears, j2trans] }

/-- A judge of the Supreme Court, from 2022. -/
def supreme2022 : Exception Local Answer :=
  { name := "supreme-judge"
    summary := "The judge sits in the Supreme Court, outside its military chamber."
    basis := [c109judges, c109revoke, c110quorum, c120, c122, c122report, c123, c149, c150, c155,
       n18, n21, n108, n188, n262, n308, n308report, j11, j28, j29, j68, j68direct, j69, j74,
       j77, j77hears, j78, j79judges, j120, j120hears, j2trans]
    applies := fun _ l => !l.exceptional && l.post == .supreme
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [j68direct, j79judges]
            else
              .determined .application [j68, j69]
          appoint :=
            if l.direct then

              if l.recess then
                .determined [councilVotes, .elect stateCouncil]
                  [c122, c149, n308, j28, j29, j68direct, j79judges]
              else
                .determined [councilVotes, .elect .legislature]
                  [c109judges, c149, j28, j29, j68direct, j79judges]
            else

              if l.recess then
                .determined [.examination .judicialCouncil, councilVotes,
                  presidentProposes, .elect stateCouncil]
                  [c122, c149, n308, j28, j29, j68, j79judges]
              else
                .determined [.examination .judicialCouncil, councilVotes,
                  presidentProposes, .elect .legislature]
                  [c109judges, c149, j28, j29, j68, j79judges]
          confirm :=
            if l.recess then
              .undetermined [ratificationSince2020]
            else
              .determined [] [c149, j79judges]
          term := .determined {} [c150, j74, j78]
          remove :=
            if l.earlier then
              .undetermined [earlierRevocation, regulation]
            else
              .determined [.forCause [hearsPresident, assemblyVotesSince2020],
             .forCause [presidentProposes, assemblyVotesSince2020],
             .forCause [hearsUnion, councilPromotes, assemblyVotesSince2020],
             .forCause [hearsPresident, stateCouncilVotes],
             .forCause [presidentProposes, stateCouncilVotes],
             .forCause [hearsUnion, councilPromotes, stateCouncilVotes]]
              [c109revoke, c110quorum, c122, c123, c150, c155, n18, n21, n108, n308,
               j11, j28, j77, j77hears, j120, j120hears] }
        [c109judges, c109revoke, c110quorum, c120, c122, c122report, c123, c149, c150, c155, n18,
         n21, n108, n188, n262, n308, n308report, j11, j28, j29, j68, j68direct, j69, j74, j77,
         j77hears, j78, j79judges, j120, j120hears, j2trans] }

/-- A vice-president of the Supreme Court, from 2022. -/
def vice2022 : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court."
    basis := [c109judges, c109revoke, c110quorum, c120, c122, c122report, c123, c150, c155, n18,
       n21, n108, n188, n262, n308, n308report, j11, j28, j29, j69, j74, j77, j77hears, j78,
       j79judges, j120, j120hears, j2trans]
    applies := fun _ l => !l.exceptional && l.post == .supremeVice
    outcome := fun _ l =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [j69, j79judges]
          appoint :=
            if l.recess then
              .determined [councilVotes, .elect stateCouncil]
                [c122, n308, j28, j29, j79judges]
            else
              .determined [councilVotes, .elect .legislature]
                [c109judges, j28, j29, j79judges]
          confirm :=
            if l.recess then
              .undetermined [ratificationSince2020]
            else
              .determined [] [j79judges]
          term := .determined {} [c150, j74, j78]
          remove :=
            if l.earlier then
              .undetermined [earlierRevocation, regulation]
            else
              .determined [.forCause [hearsPresident, assemblyVotesSince2020],
             .forCause [presidentProposes, assemblyVotesSince2020],
             .forCause [hearsUnion, councilPromotes, assemblyVotesSince2020],
             .forCause [hearsPresident, stateCouncilVotes],
             .forCause [presidentProposes, stateCouncilVotes],
             .forCause [hearsUnion, councilPromotes, stateCouncilVotes]]
              [c109revoke, c110quorum, c122, c123, c150, c155, n18, n21, n108, n308,
               j11, j28, j77, j77hears, j120, j120hears] }
        [c109judges, c109revoke, c110quorum, c120, c122, c122report, c123, c150, c155, n18, n21,
         n108, n188, n262, n308, n308report, j11, j28, j29, j69, j74, j77, j77hears, j78,
         j79judges, j120, j120hears, j2trans] }

/-- The President of the Supreme Court, from 2022. -/
def president2022 : Exception Local Answer :=
  { name := "supreme-president"
    summary := "The judge is the President of the Supreme Court."
    basis := [c109, c109revoke, c110quorum, c122only, c125, c128, c150, c155, n18, n21, n108,
       j11, j28, j69, j74, j77, j77hears, j78, j79, j120, j120hears, j2trans]
    applies := fun _ l => !l.exceptional && l.post == .supremePresident
    outcome := fun _ l =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [c125, c128, j69, j79]
          appoint := .determined [.elect .legislature] [c109, c122only, j79]
          confirm := .determined [] [c109, j79]
          term := .determined {} [c150, j74, j78]
          remove :=
            if l.earlier then
              .undetermined [chiefRemoval, earlierRevocation, regulation]
            else
              .undetermined [chiefRemoval] }
        [c109, c109revoke, c110quorum, c122only, c125, c128, c150, c155, n18, n21, n108, j11,
         j28, j69, j74, j77, j77hears, j78, j79, j120, j120hears, j2trans] }

/-- An exceptional or disaster situation, from 2022. -/
def exceptional2022 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation, or from 2019 one of disaster too, lasts in the country."
    basis := [d13, c149, c150, c218, n236, j24, j24disaster, j74, j78]
    applies := fun _ l => l.exceptional
    outcome := fun _ _ =>
      .determined
        { nominate := .undetermined [situation2022, specialRules2019]
          appoint := .undetermined [situation2022, specialRules2019]
          confirm := .undetermined [situation2022, specialRules2019]
          term := .determined {} [c150, j74, j78]
          remove := .undetermined [situation2022, specialRules2019] }
        [d13, c149, c150, c218, n236, j24, j24disaster, j74, j78] }

/-- A revocation begun before 2022 of a judge of a provincial or municipal court who entered by the
competition. -/
def earlier2022 : Exception Local Answer :=
  { name := "earlier-revocation"
    summary := "The revocation of the judge began before the Ley No. 140 came into force."
    basis := [c149law, c150, j68, j74, j78, j80, j2trans]
    applies := fun _ l => !l.exceptional && !l.direct && l.earlier &&
      (l.post == .municipal || l.post == .provincial || l.post == .island)
    outcome := fun _ _ =>
      .determined
        { nominate := .determined .application [j68]
          appoint := .determined [.examination .judicialCouncil,
            .initiative [.actor provincialCouncil], .elect .judicialCouncil]
              [c149law, j68, j80]
          confirm := .determined [] [j80]
          term := .determined {} [c150, j74, j78]
          remove := .undetermined [earlierRevocation, regulation] }
        [c149law, c150, j68, j74, j78, j80, j2trans] }

/-- From 1 January 2022: the Ley No. 140/2021. -/
def sinceLaw140 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 1, day := 1 } }
    general :=
      { name := "professional-judge"
        summary := "A judge of a municipal or provincial court who enters by the competition."
        basis := [c149law, c150, c155, j11, j28, j29decides, j68, j74, j77, j77hears, j78,
           j80, j120, j120hears]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [j68]
              appoint := .determined [.examination .judicialCouncil,
                .initiative [.actor provincialCouncil],
                .elect .judicialCouncil]
                  [c149law, j68, j80]
              confirm := .determined [] [j80]
              term := .determined {} [c150, j74, j78]
              remove := .determined [.forCause [hearsPresident, hearsProvince, councilVotes],
             .forCause [presidentProposes, councilVotes],
             .forCause [hearsPresident, hearsProvince, hearsUnion, councilVotes]]
                  [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears] }
            [c149law, c150, c155, j11, j28, j29decides, j68, j74, j77, j77hears,
             j78, j80, j120, j120hears] }
    exceptions := [direct2022, earlier2022, head2022, islandHead2022, supreme2022, vice2022,
      president2022, exceptional2022] }

/-- Cuba's judge selection cell. The standard judge sits in a municipal court and enters by the
competition, while the National Assembly is in session. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1998, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ =>
      { post := .municipal, direct := false, recess := false, exceptional := false,
        earlier := false }
    versions := [underLaw82, underConstitution, untilGovernors, underLaw131, underAgreement,
      sinceLaw140] }

end OWL.World.CU.Cells.GovJudiciaryJudgeSelection
