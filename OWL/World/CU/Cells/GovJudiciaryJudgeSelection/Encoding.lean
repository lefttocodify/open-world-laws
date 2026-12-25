import OWL.World.CU.Cells.GovJudiciaryJudgeSelection.Local

/-!
# Cuba's judge selection: the encoding

A professional judge enters by a competition that the Governing Council of the Supreme Court calls
and, from 2 February 1998, an examining board holds, is elected for no term, and is revoked only
for a cause of the law by the body that elected them. Under the Ley No. 82/1997 the Provincial
Assembly elects the judges of the municipal and provincial courts. The Constitution of 2019 ends
those assemblies when the governors and provincial councils take office. The Consejo de Estado set
that for 8 February 2020, in words published only on 25 March 2020, so from 8 February to 24 March
2020 who elects those judges is a gap. From 25 March 2020 the Acuerdo No. 24/2020 has the provincial
councils elect and remove them. From 1 January 2022, under the Ley No. 140/2021, the Governing
Council of the Supreme Court elects them. The exceptions are the judges chosen without the
competition, those of the provincial courts and of Isla de la Juventud while they are elected in
another way, the heads of the provincial courts and, from 2022, of the island's special court, the
judges, vice-presidents and President of the Supreme Court, from 19 January 2022 the graduates whose
final exercise counts as the competition and, from 1 February 2022, the vice-president who heads the
military courts, and an exceptional or disaster situation. In January 1998 who holds the competition
is left to a person. So is, until 9 April 2019, whether the Consejo de Estado elects and revokes the
judges of the Supreme Court between the National Assembly's sessions, and whether that Assembly had
to approve such an election afterwards. From 10 April 2019 the Assembly ratifies those whom the
council elects. From 27 December 2000 to 8 May 2003 the part of the Minister of the armed forces in
the election of the vice-president who heads the military courts is left to a person. So is, from
2022, whether the Governing Council may
promote the removal of the Supreme Court's President. A revocation begun before that year is left to
a person from 1 to 18 January 2022. From 19 January 2022 the Reglamento of that law keeps it under
the Ley No. 82, with one point left to a person, who acts for a provincial assembly; and it adds the
steps of a commission and of the councils to a proposal to elect or to revoke. That vice-president
is proposed after the Minister of the armed forces is heard; the part of the ministry in their
removal is left to a person until 12 June 2022. From the next day it is a hearing, and whether that
office may still be revoked for a loss of capacity is left to a person.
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

/-- Constitution of 1976, article 89: the Consejo de Estado represents the Assembly between its
sessions. -/
def h89 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-87"
    version := "1992-07-13", language := "es"
    quote := "la representa entre uno y otro período de sesiones" }

/-- Constitution of 1976, article 90 q): the powers of that council that other texts give. -/
def h90 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-88"
    version := "1992-07-13", language := "es"
    quote := "las demás que le confieran la Constitución y las leyes o le encomiende la Asamblea \
      Nacional del Poder Popular" }

/-- Reglamento of the National Assembly of 1996, article 97: the Consejo de Estado reports its
agreements at each session. -/
def r97 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-97"
    version := "1996-12-27", language := "es"
    quote := "en cada período de sesiones dará cuenta de los decretos-leyes y acuerdos adoptados" }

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

/-- Reglamento of the provincial assemblies of 1995, article 36: their quorum. -/
def u36 : Cite :=
  { source := "CU", provision := "go-1995-ex4-reglamento-p13/articulo-36"
    version := "1995-09-13", language := "es"
    quote := "Para que la Asamblea Provincial pueda celebrar sesión con validez se requiere la \
      presencia de más de la mitad del número total de delegados que la integran." }

/-- Reglamento of the provincial assemblies of 1995, article 45: how they decide. -/
def u45 : Cite :=
  { source := "CU", provision := "go-1995-ex4-reglamento-p13/articulo-45"
    version := "1995-09-13", language := "es"
    quote := "Los acuerdos se adoptan por mayoría de votos." }

/-- Reglamento of the municipal assemblies of 1995, article 45: how they decide. -/
def v45 : Cite :=
  { source := "CU", provision := "go-1995-ex4-reglamento-p22/articulo-45"
    version := "1995-09-13", language := "es"
    quote := "Los acuerdos se adoptan por mayoría de votos de los delegados presentes." }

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

/-- Ley No. 82/1997, fifth final provision: what it repeals beside the Ley No. 70. -/
def a5repeals : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/disposicion-final-quinta"
    version := "1998-01-01", language := "es"
    quote := "así como cuantas disposiciones se opongan a lo establecido en la presente Ley" }

/-- Reglamento of the Ley No. 70, Acuerdo No. 5/1991, article 96: who held the competition. -/
def y96 : Cite :=
  { source := "CU", provision := "go-1991-ex2-reglamento-p7/articulo-96"
    version := "1991-02-22", language := "es"
    quote := "El tribunal examinador constituirá la única autoridad competente para celebrar \
      los ejercicios de oposición" }

/-- Reglamento of the Ley No. 82, Acuerdo No. 46/1997, article 10: the Governing Council sits with
all its members. -/
def w10 : Cite :=
  { source := "CU", provision := "go-1998-o7-reglamento-p103/articulo-10"
    version := "1998-02-02", language := "es"
    quote := "Para las sesiones del Consejo de Gobierno es requisito la asistencia de la \
      totalidad de sus miembros, o de quienes deban sustituirlos por ausencia o impedimento \
      legítimo." }

/-- Reglamento of the Ley No. 82, Acuerdo No. 46/1997, article 11: how that council decides. -/
def w11 : Cite :=
  { source := "CU", provision := "go-1998-o7-reglamento-p103/articulo-11"
    version := "1998-02-02", language := "es"
    quote := "Los Acuerdos y demás decisiones se adoptan por mayoría simple de votos." }

/-- Reglamento of the Ley No. 82, Acuerdo No. 46/1997, article 93.1: the two competitions are the
ways into the courts and up in them. -/
def w93 : Cite :=
  { source := "CU", provision := "go-1998-o7-reglamento-p103/articulo-93"
    version := "1998-02-02", language := "es"
    quote := "constituyen las vías de ingreso y de promoción de jueces profesionales a los \
      Tribunales Populares" }

/-- Reglamento of the Ley No. 82, Acuerdo No. 46/1997, article 98.2: a promotion needs one of the
two competitions. -/
def w98 : Cite :=
  { source := "CU", provision := "go-1998-o7-reglamento-p103/articulo-98"
    version := "1998-02-02", language := "es"
    quote := "Para la promoción de un juez profesional titular o suplente permanente de un \
      Tribunal Popular, se requiere que el aspirante haya aprobado el ejercicio de oposición o \
      concurso de méritos" }

/-- Reglamento of the Ley No. 82, Acuerdo No. 46/1997, article 104: an examining board holds the
competitions, and nobody else. -/
def w104 : Cite :=
  { source := "CU", provision := "go-1998-o7-reglamento-p103/articulo-104"
    version := "1998-02-02", language := "es"
    quote := "El tribunal examinador constituye la única autoridad competente para celebrar \
      los ejercicios de oposición o los concursos de méritos y sus decisiones son inapelables" }

/-- Decreto-Ley No. 215/2000, article 2: one Vice-President heads the military courts. -/
def d2head : Cite :=
  { source := "CU", provision := "go-2000-o97-decreto-ley-215/articulo-2"
    version := "2000-12-27", language := "es"
    quote := "está a cargo de un Vicepresidente de este órgano, quien a la vez funge como jefe de \
      la misma" }

/-- Decreto-Ley No. 215/2000, article 2: that Vice-President is elected by the Ley No. 82. -/
def d2elect : Cite :=
  { source := "CU", provision := "go-2000-o97-decreto-ley-215/articulo-2"
    version := "2000-12-27", language := "es"
    quote := "se elige acorde a lo dispuesto en la Ley de los Tribunales Populares" }

/-- Decreto-Ley No. 215/2000, first final provision: its rules on the military judges are carried
out in coordination with the Minister. -/
def d1final : Cite :=
  { source := "CU", provision := "go-2000-o97-decreto-ley-215/disposicion-final-primera"
    version := "2000-12-27", language := "es"
    quote := "debe entenderse que se cumple en coordinación con el Ministro de las Fuerzas \
      Armadas Revolucionarias, dada la condición de militares en servicio activo de éstos" }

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

/-- Agreement of the Consejo de Estado of 13 December 2019, item PRIMERO: the day set for the
governors and the provincial councils to take office. It was published later, on 25 March 2020. -/
def o228 : Cite :=
  { source := "CU", provision := "goc-2020-228-o23/primero"
    version := "2020-03-25", language := "es"
    quote := "la toma de posesión de los gobernadores y vicegobernadores, así como la \
      constitución de los consejos provinciales del Poder Popular, se realice en todo el \
      territorio nacional el sábado 8 de febrero de 2020" }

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

/-- Acuerdo IX-50 of 2019 of the National Assembly: it ratifies the agreements that the Consejo de
Estado adopted from 8 July to 13 December 2019. -/
def ix50 : Cite :=
  { source := "CU", provision := "goc-2020-25-o2/precepto"
    version := "2020-01-13", language := "es"
    quote := "Ratificar los decretos-leyes y acuerdos adoptados por el Consejo de Estado" }

/-- The same agreement: those on the professional judges of this court are among them. -/
def ix50judges : Cite :=
  { source := "CU", provision := "goc-2020-25-o2/precepto"
    version := "2020-01-13", language := "es"
    quote := "movimientos de jueces profesionales del Tribunal Supremo Popular y de tribunales \
      militares, 14" }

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

/-- Reglamento of the Ley No. 140, article 1.2: what it says of a provincial court reaches the
special court of Isla de la Juventud. -/
def g1 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-1"
    version := "2022-01-19", language := "es"
    quote := "cuando en el presente Reglamento se alude al Tribunal Provincial Popular, se \
      considera incluido el Tribunal Especial Popular de Isla de la Juventud" }

/-- Reglamento of the Ley No. 140, article 19: the rules on sessions hold for the council of a
provincial court too. -/
def g19 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-19"
    version := "2022-01-19", language := "es"
    quote := "Las disposiciones de este Capítulo se aplican al Consejo de Gobierno del \
      Tribunal Supremo Popular y al de los tribunales provinciales populares." }

/-- Reglamento of the Ley No. 140, article 23.1: a Governing Council sits with all its members. -/
def g23 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-23"
    version := "2022-01-19", language := "es"
    quote := "Para las sesiones del Consejo de Gobierno se requiere la asistencia de la \
      totalidad de sus miembros o de quienes deban sustituirlos por ausencia o impedimento \
      legítimo" }

/-- Reglamento of the Ley No. 140, article 28.1: how a Governing Council decides. -/
def g28 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-28"
    version := "2022-01-19", language := "es"
    quote := "Los acuerdos se adoptan por mayoría simple de votos o por consenso." }

/-- Reglamento of the Ley No. 140, article 76.3: the Governing Council may count a final exercise as
the competition. -/
def g76 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-76"
    version := "2022-01-19", language := "es"
    quote := "El Consejo de Gobierno del Tribunal Supremo Popular puede equiparar el ejercicio \
      de culminación de estudios al concurso de oposición, en el caso de los egresados de las \
      facultades o carreras de Derecho, que hayan estado vinculados a los tribunales antes de su \
      graduación y aspiren a ingresar al sistema de tribunales de justicia, con la finalidad de \
      que sean electos como jueces profesionales titulares." }

/-- Reglamento of the Ley No. 140, article 78.1: the competition is an examination before an
examining board. -/
def g78 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-78"
    version := "2022-01-19", language := "es"
    quote := "El concurso de oposición consiste en un examen sobre distintas ramas del \
      Derecho, al que se someten los interesados ante el tribunal examinador previamente \
      designado" }

/-- Reglamento of the Ley No. 140, article 90: a commission evaluates each proposal to elect before
the elector has it. -/
def g90 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-90"
    version := "2022-01-19", language := "es"
    quote := "Las propuestas de elección de magistrados y jueces profesionales, antes de ser \
      presentadas al órgano elector, son evaluadas por la Comisión de Cuadros del Tribunal \
      Supremo Popular o del Tribunal Provincial Popular, respectivamente." }

/-- Reglamento of the Ley No. 140, article 166.1: the commission is heard where the judge holds a
post of direction. -/
def g166 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-166"
    version := "2022-01-19", language := "es"
    quote := "siempre que el magistrado o juez profesional implicado ocupe un cargo de \
      dirección en el sistema de tribunales de justicia, escuchan el parecer de la Comisión de \
      Cuadros que corresponda" }

/-- Reglamento of the Ley No. 140, article 172: the rules on the disciplinary file hold for a
revocation too. -/
def g172 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-172"
    version := "2022-01-19", language := "es"
    quote := "La democión definitiva y la revocación de magistrados y jueces profesionales se \
      atienen a las previsiones de los artículos del 152 al 171 de este Reglamento" }

/-- Reglamento of the Ley No. 140, article 175: the council of the provincial court approves the
proposal to revoke a professional judge. -/
def g175 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-175"
    version := "2022-01-19", language := "es"
    quote := "la propuesta de democión definitiva o de revocación se somete a la consideración \
      del Consejo de Gobierno del Tribunal Provincial Popular, en el plazo a que se refiere el \
      artículo anterior y, una vez aprobada, su presidente la remite, de conjunto con el \
      expediente disciplinario, al Presidente del Tribunal Supremo Popular, para que la someta \
      al conocimiento y la decisión del Consejo de Gobierno del máximo órgano de justicia" }

/-- Reglamento of the Ley No. 140, article 176.2: the Governing Council decides to ask for the
revocation of a magistrate, and the President sends the request. -/
def g176 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-176"
    version := "2022-01-19", language := "es"
    quote := "Si el Consejo de Gobierno decide solicitar la revocación de un magistrado, el \
      Presidente dirige una solicitud fundada a la Asamblea Nacional del Poder Popular o al \
      Consejo de Estado" }

/-- Reglamento of the Ley No. 140, article 180: the way that goes straight to the Governing Council
of the Supreme Court. -/
def g180 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-180"
    version := "2022-01-19", language := "es"
    quote := "somete dicha cuestión directamente al Consejo de Gobierno del Tribunal Supremo \
      Popular y, según lo acordado, procede en la forma que corresponda" }

/-- Reglamento of the Ley No. 140, first transitional provision: the revocations begun under the Ley
No. 82 go on under it. -/
def gtrans : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/disposicion-transitoria-primera"
    version := "2022-01-19", language := "es"
    quote := "Los procedimientos disciplinarios y las revocaciones, iniciados al amparo de la \
      Ley No. 82, de 11 de julio de 1997, «De los tribunales populares» y su Reglamento, \
      continúan tramitándose conforme a ellos hasta su culminación" }

/-- Ley No. 146/2021, article 23.2: the head of the Dirección de Tribunales Militares is elected as
the Ley No. 140 says. -/
def b23 : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-23"
    version := "2022-02-01", language := "es"
    quote := "Su elección y el orden de sustitución provisional se realiza conforme a lo \
      dispuesto en la Ley de los Tribunales de Justicia y su reglamento." }

/-- Ley No. 146/2021, article 61.1: these judges have no term. -/
def b61 : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-61"
    version := "2022-02-01", language := "es"
    quote := "Los magistrados y jueces profesionales se eligen sin sujeción a término de \
      mandato." }

/-- Ley No. 146/2021, article 62.1: the Minister is heard before the proposal of that vice-
president. -/
def b62 : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-62"
    version := "2022-02-01", language := "es"
    quote := "El vicepresidente del Tribunal Supremo Popular, jefe de la Dirección de \
      Tribunales Militares, es elegido por la Asamblea Nacional del Poder Popular o el Consejo \
      de Estado, en su caso, a propuesta del Presidente del Tribunal Supremo Popular, oído el \
      parecer del Ministro de las Fuerzas Armadas Revolucionarias." }

/-- Ley No. 146/2021, article 98: the causes of revocation are those of the Ley No. 140. -/
def b98 : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-98"
    version := "2022-02-01", language := "es"
    quote := "Los magistrados y jueces profesionales pueden ser revocados por las causales \
      establecidas en el Artículo 120 de la Ley de los Tribunales de Justicia." }

/-- Ley No. 146/2021, article 99.3: a revocation follows the Ley No. 140 and its Reglamento. -/
def b99 : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-99"
    version := "2022-02-01", language := "es"
    quote := "La tramitación, formalidades, plazos y términos para diligenciar la revocación \
      se regulan en la Ley de los Tribunales de Justicia y su reglamento." }

/-- Ley No. 146/2021, special provision: every proceeding on its judges is coordinated with the
ministry. -/
def bspecial : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/disposicion-especial-unica"
    version := "2022-02-01", language := "es"
    quote := "En lo que respecta a los magistrados y jueces profesionales, todos los trámites \
      se cumplen en coordinación con el Ministerio de las Fuerzas Armadas Revolucionarias, dada \
      la condición de militares en servicio activo de aquellos." }

/-- Ley No. 146/2021, second transitional provision: what began before it goes on under the earlier
law. -/
def btrans : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/disposicion-transitoria-segunda"
    version := "2022-02-01", language := "es"
    quote := "Los procedimientos disciplinarios y los movimientos de magistrados y jueces \
      profesionales iniciados con anterioridad a la entrada en vigor de esta Ley, continúan \
      tramitándose conforme a la ley a cuyo amparo comenzaron hasta su culminación" }

/-- Reglamento of the Ley No. 146, Acuerdo No. 426/2022, article 64.1 a): that President proposes,
once the Governing Council has agreed. -/
def q64 : Cite :=
  { source := "CU", provision := "goc-2022-652-o60/articulo-64"
    version := "2022-06-13", language := "es"
    quote := "El presidente del Tribunal Supremo Popular, en el caso del vicepresidente, jefe \
      de la Dirección de Tribunales Militares, presidente y magistrados de la Sala de lo Militar \
      de ese órgano de justicia, previo acuerdo de su Consejo de Gobierno" }

/-- Reglamento of the Ley No. 146, Acuerdo No. 426/2022, article 65: the commissions evaluate each
proposal first. -/
def q65 : Cite :=
  { source := "CU", provision := "goc-2022-652-o60/articulo-65"
    version := "2022-06-13", language := "es"
    quote := "Todas las propuestas son evaluadas, previamente, por las comisiones de cuadros \
      que corresponda; su tramitación se lleva a cabo por la Dirección de Tribunales Militares." }

/-- Reglamento of the Ley No. 146/2021, article 79: a discharge for a notable loss of capacity. -/
def q79 : Cite :=
  { source := "CU", provision := "goc-2022-652-o60/articulo-79"
    version := "2022-06-13", language := "es"
    quote := "promueve el licenciamiento, por interés de la institución, de los magistrados y \
      jueces profesionales que, no obstante su voluntad de permanecer en los tribunales \
      militares, reflejen una pérdida notable de sus capacidades" }

/-- Reglamento of the Ley No. 146, Acuerdo No. 426/2022, article 130.2: the ministry is heard before
the Governing Council decides. -/
def q130 : Cite :=
  { source := "CU", provision := "goc-2022-652-o60/articulo-130"
    version := "2022-06-13", language := "es"
    quote := "El Consejo de Gobierno del Tribunal Supremo Popular, antes de adoptar la \
      decisión de la democión definitiva o temporal, y la revocación de magistrados y jueces \
      profesionales, escucha el parecer del Ministerio de las Fuerzas Armadas Revolucionarias." }

/-- Reglamento of the Ley No. 146, Acuerdo No. 426/2022, article 130.3: that council decides to ask
for the revocation of a magistrate, and the President sends the request. -/
def q130asks : Cite :=
  { source := "CU", provision := "goc-2022-652-o60/articulo-130"
    version := "2022-06-13", language := "es"
    quote := "Si el Consejo de Gobierno decide solicitar la revocación de un magistrado, el \
      presidente dirige solicitud fundada a la Asamblea Nacional del Poder Popular o el Consejo \
      de Estado" }

/-- Reglamento of the Ley No. 146, Acuerdo No. 426/2022, article 131: the ministry is heard before a
request of the President too. -/
def q131 : Cite :=
  { source := "CU", provision := "goc-2022-652-o60/articulo-131"
    version := "2022-06-13", language := "es"
    quote := "oído, antes de proceder, el parecer del Ministerio de las Fuerzas Armadas \
      Revolucionarias" }

/-- Who elected and revoked once the provincial assemblies had ended, until 24 March 2020. -/
def seated : Blocker :=
  .gap "any act in force from 8 February to 24 March 2020 that said who elects and revokes the \
    judges of the provincial and municipal courts. The Ley No. 82 gives both to the provincial \
    assemblies, which the fourth transitional provision of the Constitution keeps until the \
    governors, the vice-governors and the provincial councils take office. The Consejo de Estado \
    set that for 8 February 2020, in an agreement published on 25 March 2020. The Acuerdo No. \
    24/2020 of the same council gives the election and the removal to the provincial councils, and \
    the text mirror holds it from that day of March; it holds no act for the days between"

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

/-- The same point on the court's President, once the Reglamento is in force. -/
def chiefRemovalByRules : Blocker :=
  .human g176 "decide solicitar la revocación de un magistrado"
    "Whether the Consejo de Gobierno of the Tribunal Supremo Popular may ask for the revocation \
    of the court's own President, from 19 January 2022. Article 128 f) of the Constitution has \
    the President of the Republic propose to the National Assembly the revocation of this office. \
    Article 77.1 a) of the Ley No. 140/2021 lets that council promote the revocation of the \
    magistrates for a notable loss of capacity, article 176.2 of its Reglamento has the council \
    decide to ask for the revocation of a magistrate and the court's President send the request, \
    and article 79.3 of the law makes the court's President one. On one reading article 128 f) \
    settles who proposes the revocation of this office, and the two articles reach the other \
    magistrates, whose revocation article 32.1 i) has the court's President propose. On the other \
    all stand, since neither article excepts anyone, and article 128 f) does not say that only the \
    President of the Republic may propose. Two other ways are not in doubt, each for a cause of \
    the law and by the vote of more than half of the valid votes in the Assembly, with more than \
    half of its members present: on the Assembly's own initiative, after hearing the court's \
    President, and on the proposal of the President of the Republic."

/-- What it is to act in coordination with the ministry, until a regulation says it. -/
def coordination : Blocker :=
  .human bspecial "en coordinación con el Ministerio de las Fuerzas Armadas Revolucionarias"
    "What part the ministry of the armed forces has, from 1 February to 12 June 2022, in the \
    revocation of the vice-president who heads the Dirección de Tribunales Militares. The \
    special provision of the Ley No. 146/2021 has every proceeding on these magistrates carried \
    out in coordination with it, and does not say how. On one reading the ministry is heard \
    before the Consejo de Gobierno of the Tribunal Supremo Popular decides to ask for the \
    revocation, as article 130.2 of the regulation says from 13 June 2022. On another its \
    agreement is needed for that request. On a third it is only kept informed, and the steps are \
    those of the Ley No. 140/2021 and its Reglamento, to which article 99.3 sends. The body that \
    elects revokes on every reading, by article 155 of the Constitution."

/-- Whether a loss of capacity is still a ground to revoke the vice-president who heads the military
courts. -/
def capacity : Blocker :=
  .human q79 "una pérdida notable de sus capacidades"
    "Whether the Governing Council of the Tribunal Supremo Popular may still promote, from 13 \
    June 2022, the revocation of the vice-president who heads the Dirección de Tribunales \
    Militares, for a notable loss of capacity. Article 77.1 of the Ley No. 140/2021 lets it \
    promote a revocation or a retirement for that cause, once the trade union is heard, and \
    article 9 of the Ley No. 146/2021 applies that law in all that is not opposed to its own \
    rules and regulation. Article 79 of the regulation has the council promote, for the same \
    cause, a discharge from the service. On one reading that is the rule of the military courts \
    for this cause, and it takes the place of article 77. On the other it takes the place of the \
    retirement alone, as article 107 of the Reglamento of the Ley No. 140/2021 rules the \
    retirement in almost the same words, beside the revocation that the law keeps for that \
    cause. The other ways are not in doubt. The body that elects, which is the National Assembly \
    or the Consejo de Estado, may revoke for a cause of the law by the vote of more than half: \
    on its own initiative, after hearing the court's President, or at the request of that \
    President, once the ministry of the armed forces is heard and the Governing Council has \
    voted."

/-- Which law governs a revocation of that vice-president begun in January 2022. -/
def januaryRevocation : Blocker :=
  .human btrans "los movimientos de magistrados y jueces profesionales"
    "Under which law a revocation of the vice-president who heads the Dirección de Tribunales \
    Militares goes on, if it began from 1 to 31 January 2022. The second transitional provision \
    of the Ley No. 146/2021 keeps the disciplinary proceedings and the moves begun before 1 \
    February 2022 under the law under which they began. On one reading a revocation is one of \
    them, and goes on under the Ley No. 140/2021 and its Reglamento, without the ministry of the \
    armed forces. On the other it is not, since articles 72.1 e) and 86 to 99 of the law treat \
    it apart, and the ministry has the part that the new rules give it. The second transitional \
    provision of the regulation names revocations, but only those begun under the Ley No. 97, \
    which leaves the choice of this vice-president to the law on the ordinary courts."

/-- Who acts for a provincial assembly, which no longer exists, in a revocation that goes on under
the Ley No. 82. -/
def assemblyGone : Blocker :=
  .human a67decides "órgano que los eligió"
    "Which body decides, from 19 January 2022, the revocation begun before that year of a judge \
    whom a provincial assembly elected. The Reglamento of the Ley No. 140/2021 has it go on under \
    the Ley No. 82, whose article 67.2 gives it to the body that elected the judge, on its own \
    initiative after hearing the President of the Tribunal Supremo Popular, or at the instance of \
    that President. The provincial assemblies no longer exist, and no text read names who acts for \
    them here. On one reading the Provincial Council does, to which the Acuerdo No. 24/2020 gave \
    the election and the removal of these judges until the new law. On the other the Consejo de \
    Gobierno of the Tribunal Supremo Popular does, which elects them since that law, and whose \
    first final provision deems the judges in office elected under it."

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

/-- The examining board holds the competition. -/
def boardExamines : Step := .examination (.other "tribunal examinador")

/-- The Minister of the armed forces is heard before the proposal. -/
def hearsMinister : Step := .consultation .minister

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

/-- The commission of the provincial court evaluates or is heard. -/
def hearsProvincialCommission : Step :=
  .consultation (.other "Comisión de Cuadros del Tribunal Provincial Popular")

/-- The commission of the Supreme Court evaluates or is heard. -/
def hearsSupremeCommission : Step :=
  .consultation (.other "Comisión de Cuadros del Tribunal Supremo Popular")

/-- The Governing Council of the provincial court votes, with all its members present. -/
def provincialCouncilVotes : Step := .vote provincialCouncil [halfOfVotes] [everyMember]

/-- The National Assembly votes, by a simple majority of the votes and with its quorum. -/
def assemblyVotes : Step := .vote .legislature [halfOfVotes] [halfOfMembers]

/-- The National Assembly votes, by the majority of the Ley No. 131/2019 and with its quorum. -/
def assemblyVotesSince2020 : Step := .vote .legislature [halfOfValid] [halfOfMembers]

/-- The National Assembly ratifies at its next session what the Consejo de Estado elected. -/
def ratified2019 : Outcome (List Step) :=
  .determined [assemblyVotes] [c120, ix50, ix50judges, c110, c110quorum]

/-- The same, since the Ley No. 131/2019 says how that Assembly votes. -/
def ratified2020 : Outcome (List Step) :=
  .determined [assemblyVotesSince2020] [c120, n188, n262, ix50, ix50judges, n108, c110quorum]

/-- The Consejo de Estado votes, by more than half of its members. -/
def stateCouncilVotes : Step := .vote stateCouncil [halfOfMembers]

/-- The Provincial Assembly votes, by a simple majority of the votes and with its quorum. -/
def provincialAssemblyVotes : Step := .vote provincialAssembly [halfOfVotes] [halfOfMembers]

/-- The Provincial Council votes, by more than half of its members. -/
def provinceVotes : Step := .vote councilOfProvince [halfOfMembers]

/-- The Municipal Assembly votes, by more than half of the delegates present and with its quorum. -/
def municipalityVotes : Step := .vote municipalAssembly [halfOfPresent] [halfOfMembers]

/-- What part the Minister has in the election of the vice-president who heads the military courts,
from 27 December 2000 to 8 May 2003. -/
def militaryViceElection : Blocker :=
  .human d1final "en coordinación con el Ministro de las Fuerzas Armadas Revolucionarias"
    "What part the Minister of the Revolutionary Armed Forces has in the election of the \
    vice-president who heads the Dirección de Tribunales Militares, from 27 December 2000 to 8 \
    May 2003. Article 2 of the Decreto-Ley No. 215 has this vice-president, an officer in active \
    service, elected as the Ley No. 82 says, on the proposal of the president of the Consejo de \
    Estado. Its first final provision has the rules of that decree-law on the judges carried out \
    in coordination with the Minister, where a rule makes no specific reference to it. On one \
    reading article 2 makes none, so the Minister takes part, by an opinion or by an agreement, \
    which the text does not say. On the other the reference to the Ley No. 82 is specific, and \
    article 45.1 of that law names no Minister for a vice-president."

/-- Whether the Consejo de Estado elects between the Assembly's sessions, until 9 April 2019. -/
def councilElects : Blocker :=
  .human h89 "la representa entre uno y otro período de sesiones"
    "Whether the Consejo de Estado could elect a judge of the Tribunal Supremo Popular, \
    professional or lay, between two sessions of the National Assembly, until 9 April 2019. On \
    one reading only the Assembly elects: article 75 m) of the Constitution of 1976 and articles \
    45 and 49 of the Ley No. 82 name it alone, and article 90 of that Constitution, which lists \
    the powers of the council, names no election of a judge. On the other the council elects in \
    its place: article 89 has it represent the Assembly between sessions, and it elected and \
    revoked such judges for years. Agreements of 2009, and most later ones, act as the Ley No. 82 \
    establishes, so the council took itself for the elector of that law. From December 2009 on \
    they name article 90 q) as their ground, which adds the powers that the Constitution and the \
    laws give it or that the Assembly entrusts to it. The steps before the election do not turn \
    on this."

/-- Whether the Assembly had to approve what the Consejo de Estado elected, until 9 April 2019. -/
def councilReports : Blocker :=
  .human r97 "dará cuenta de los decretos-leyes y acuerdos adoptados"
    "Whether the National Assembly had to approve afterwards the election of a judge of the \
    Tribunal Supremo Popular by the Consejo de Estado, until 9 April 2019, if that council could \
    elect. On one reading a report is enough: article 97 of the Reglamento of the Assembly of \
    1996 has the council report the agreements it adopted at each session, and no text asks for a \
    ratification. On the other the council only acts for the Assembly until it meets, and the \
    election, which article 75 m) of the Constitution of 1976 gives to the Assembly, needs its \
    approval to stand."

/-- Whether the Consejo de Estado revokes between the Assembly's sessions, until 9 April 2019. -/
def councilRevokes : Blocker :=
  .human h126 "corresponde al órgano que los elige"
    "Whether the Consejo de Estado could revoke a judge of the Tribunal Supremo Popular, \
    professional or lay, between two sessions of the National Assembly, until 9 April 2019. \
    Article 126 of the Constitution of 1976 and article 67.2 of the Ley No. 82 give the \
    revocation to the body that elects. On one reading that is the Assembly alone, which article \
    75 m) names, and article 90, which lists the powers of the council, names no revocation of a \
    judge. On the other the council revokes in its place: article 89 has it represent the \
    Assembly between sessions, and it elected and revoked such judges for years. In 2009 it \
    revoked one at the request of the court's President, as the Ley No. 82 establishes, so it \
    took itself for the elector of that law. From December 2009 on its agreements name article 90 \
    q) as their ground. The Assembly's own power is not in doubt: it may revoke for a cause of \
    article 67, by more than half of the votes cast with more than half of its members present, \
    on its own initiative after hearing the court's President, or at the instance of that \
    President."

/-- Whether the regulation of the law before that of 1997 still ruled in January 1998. -/
def regulationOf1990 : Blocker :=
  .human a5repeals "se opongan a lo establecido en la presente Ley"
    "Who held the competition for the professional judges from 1 January to 1 February 1998. \
    Article 42.5 of the Ley No. 82 names only the council that calls it. On one reading the \
    Reglamento of the Ley No. 70, the Acuerdo No. 5/1991, still ruled in what that law did not \
    oppose, until the first final provision of the Acuerdo No. 46/1997 repealed it by name on 2 \
    February 1998: an examining board held it, by article 96. On the other that regulation \
    fell on 1 January with the law it served, and its board with it, whose members the Minister \
    of Justice named, and no text says who held it. The other steps are not in doubt: the \
    Governing Council of the Tribunal Supremo Popular calls the competition and approves the \
    candidacy, the court's President proposes, and the election follows. For a municipal judge \
    the Provincial Assembly elects, after hearing the president of the Municipal Assembly."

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

/-- A municipal judge chosen without the competition, until 1 February 1998. -/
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

/-- A judge of a provincial court, until 1 February 1998. -/
def provincial1998 : Exception Local Answer :=
  { name := "provincial-judge"
    summary := "The judge sits in a provincial court."
    basis := [h108, a19, a20, a42, a42direct, a46provincial, a48, a52, a67, a67decides, a67hears,
       h126, a5repeals, y96]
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
              .undetermined [regulationOf1990]
          confirm := .determined [] [a46provincial]
          term := .determined {} [a52]
          remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
            .forCause [presidentProposes, provincialAssemblyVotes]]
              [h108, a67, a67decides, a67hears, h126] }
        [h108, a19, a20, a42, a42direct, a46provincial, a48, a52, a67, a67decides, a67hears,
         h126, a5repeals, y96] }

/-- The president or a vice-president of a provincial court, until 1 February 1998. -/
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

/-- A judge of Isla de la Juventud, until 1 February 1998. -/
def island1998 : Exception Local Answer :=
  { name := "island-judge"
    summary := "The judge sits in the courts of Isla de la Juventud."
    basis := [h108, a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears, h126,
       a5repeals, y96, v45]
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
              .undetermined [regulationOf1990]
          confirm := .determined [] [a46island]
          term := .determined {} [a52]
          remove := .determined [.forCause [hearsPresident, municipalityVotes],
            .forCause [presidentProposes, municipalityVotes]]
              [h108, a67, a67decides, a67hears, h126, v45] }
        [h108, a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears, h126,
         a5repeals, y96, v45] }

/-- A judge of the Supreme Court, until 1 February 1998. -/
def supreme1998 : Exception Local Answer :=
  { name := "supreme-judge"
    summary := "The judge sits in the Supreme Court, outside its military chamber."
    basis := [h75, r47, r52, a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67,
              a67decides, a67hears, h126, h89, h90, r97, a5repeals, y96]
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
                .undetermined [councilElects]
              else
                .undetermined [regulationOf1990, councilElects]
            else if l.direct then
              .determined [.decision .judicialCouncil, .elect .legislature]
                [h75, a19supreme, a20, a45judges, a48]
            else
              .undetermined [regulationOf1990]
          confirm :=
            if l.recess then
              .undetermined [councilReports]
            else
              .determined [] [a45judges]
          term := .determined {} [a52]
          remove := .undetermined [councilRevokes] }
        [h75, r47, r52, a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides,
         a67hears, h126, h89, h90, r97, a5repeals, y96] }

/-- A vice-president of the Supreme Court, until 1 February 1998. -/
def vice1998 : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court."
    basis := [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126, h89,
              h90, r97]
    applies := fun _ l => !l.exceptional &&
      (l.post == .supremeVice || l.post == .militaryVice)
    outcome := fun _ l =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [h74, a45]
          appoint :=
            if l.recess then
              .undetermined [councilElects]
            else
              .determined [.elect .legislature] [h75, a45]
          confirm :=
            if l.recess then
              .undetermined [councilReports]
            else
              .determined [] [a45]
          term := .determined {} [a52]
          remove := .undetermined [councilRevokes] }
        [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126, h89, h90, r97] }

/-- The President of the Supreme Court, until 1 February 1998. -/
def president1998 : Exception Local Answer :=
  { name := "supreme-president"
    summary := "The judge is the President of the Supreme Court."
    basis := [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126, h89,
              h90, r97]
    applies := fun _ l => !l.exceptional && l.post == .supremePresident
    outcome := fun _ l =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [h74, a45]
          appoint :=
            if l.recess then
              .undetermined [councilElects]
            else
              .determined [.elect .legislature] [h75, a45]
          confirm :=
            if l.recess then
              .undetermined [councilReports]
            else
              .determined [] [a45]
          term := .determined {} [a52]
          remove := .undetermined [councilRevokes] }
        [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126, h89, h90, r97] }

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

/-- From 1 January to 1 February 1998: the Ley No. 82/1997, before its Reglamento. -/
def underLaw82 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1998, month := 1, day := 1 }
        stop := some { year := 1998, month := 2, day := 1 } }
    general :=
      { name := "municipal-judge"
        summary := "A judge of a municipal court who enters by the competition."
        basis := [h108, a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, h126,
                  a5repeals, y96]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [a42]
              appoint := .undetermined [regulationOf1990]
              confirm := .determined [] [a46]
              term := .determined {} [a52]
              remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
                .forCause [presidentProposes, provincialAssemblyVotes]]
                  [h108, a67, a67decides, a67hears, h126] }
            [h108, a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, h126, a5repeals,
             y96] }
    exceptions := [direct1998, provincial1998, head1998, island1998, supreme1998, vice1998,
      president1998, exceptional1998] }

/-- A municipal judge chosen without the competition, from 2 February 1998 to 9 April 2019. -/
def directRegulated : Exception Local Answer :=
  { name := "without-competition"
    summary := "The judge is chosen exceptionally without the competition."
    basis := [h108, a19, a20, a42direct, a46, a46hears, a48, a52, a67, a67decides, a67hears, h126,
       w10, w11]
    applies := fun _ l => !l.exceptional && l.post == .municipal && l.direct
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42direct, a48]
          appoint := .determined [councilVotes, hearsMunicipality,
            .elect provincialAssembly]
              [a19, a20, a46, a46hears, a48, w10, w11]
          confirm := .determined [] [a46]
          term := .determined {} [a52]
          remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
            .forCause [presidentProposes, provincialAssemblyVotes]]
              [h108, a67, a67decides, a67hears, h126] }
        [h108, a19, a20, a42direct, a46, a46hears, a48, a52, a67, a67decides, a67hears, h126, w10,
         w11] }

/-- A judge of a provincial court, from 2 February 1998 to 9 April 2019. -/
def provincialRegulated : Exception Local Answer :=
  { name := "provincial-judge"
    summary := "The judge sits in a provincial court."
    basis := [h108, a19, a20, a42, a42direct, a46provincial, a48, a52, a67, a67decides, a67hears,
       h126, w10, w11, w93, w98, w104]
    applies := fun _ l => !l.exceptional && l.post == .provincial
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42, w93, w98]
          appoint :=
            if l.direct then
              .determined [councilVotes, .elect provincialAssembly]
                [a19, a20, a46provincial, a48, w10, w11]
            else
              .determined [boardExamines, councilVotes,
                presidentProposes,
                .elect provincialAssembly]
                [a19, a20, a42, a46provincial, w10, w11, w104]
          confirm := .determined [] [a46provincial]
          term := .determined {} [a52]
          remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
            .forCause [presidentProposes, provincialAssemblyVotes]]
              [h108, a67, a67decides, a67hears, h126] }
        [h108, a19, a20, a42, a42direct, a46provincial, a48, a52, a67, a67decides, a67hears, h126,
         w10, w11, w93, w98, w104] }

/-- The president or a vice-president of a provincial court, from 2 February 1998 to 9 April
2019. -/
def headRegulated : Exception Local Answer :=
  { name := "provincial-head"
    summary := "The judge is the president or a vice-president of a provincial court."
    basis := [h108, a19, a20, a42heads, a46provincial, a52, a67, a67decides, a67hears, h126, w10,
       w11]
    applies := fun _ l => !l.exceptional && l.post == .provincialHead
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42heads, a46provincial]
          appoint := .determined [councilVotes, .elect provincialAssembly]
              [a19, a20, a42heads, a46provincial, w10, w11]
          confirm := .determined [] [a46provincial]
          term := .determined {} [a52]
          remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
            .forCause [presidentProposes, provincialAssemblyVotes]]
              [h108, a67, a67decides, a67hears, h126] }
        [h108, a19, a20, a42heads, a46provincial, a52, a67, a67decides, a67hears, h126, w10, w11] }

/-- A judge of Isla de la Juventud, from 2 February 1998 to 9 April 2019. -/
def islandRegulated : Exception Local Answer :=
  { name := "island-judge"
    summary := "The judge sits in the courts of Isla de la Juventud."
    basis := [h108, a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears, h126,
       w10, w11, w93, w98, w104, v45]
    applies := fun _ l => !l.exceptional && (l.post == .island || l.post == .islandHead)
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42, w93, w98]
          appoint :=
            if l.direct then
              .determined [councilVotes, .elect municipalAssembly]
                [a19, a20, a46island, a48, w10, w11]
            else
              .determined [boardExamines, councilVotes,
                presidentProposes,
                .elect municipalAssembly]
                [a19, a20, a42, a46island, w10, w11, w104]
          confirm := .determined [] [a46island]
          term := .determined {} [a52]
          remove := .determined [.forCause [hearsPresident, municipalityVotes],
            .forCause [presidentProposes, municipalityVotes]]
              [h108, a67, a67decides, a67hears, h126, v45] }
        [h108, a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears, h126, w10,
         w11, w93, w98, w104, v45] }

/-- A judge of the Supreme Court, from 2 February 1998 to 9 April 2019. -/
def supremeRegulated : Exception Local Answer :=
  { name := "supreme-judge"
    summary := "The judge sits in the Supreme Court, outside its military chamber."
    basis := [h75, r47, r52, a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67,
              a67decides, a67hears, h126, h89, h90, r97, w10, w11, w93, w98, w104]
    applies := fun _ l => !l.exceptional && l.post == .supreme
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42, w93, w98]
          appoint :=
            if l.recess then
              .undetermined [councilElects]
            else if l.direct then
              .determined [councilVotes, .elect .legislature]
                [h75, a19supreme, a20, a45judges, a48, w10, w11]
            else
              .determined [boardExamines, councilVotes,
                presidentProposes,
                .elect .legislature]
                [h75, a19supreme, a20, a42, a45judges, w10, w11, w104]
          confirm :=
            if l.recess then
              .undetermined [councilReports]
            else
              .determined [] [a45judges]
          term := .determined {} [a52]
          remove := .undetermined [councilRevokes] }
        [h75, r47, r52, a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides,
         a67hears, h126, h89, h90, r97, w10, w11, w93, w98, w104] }

/-- A vice-president of the Supreme Court, from 2 February 1998 to 26 December 2000 and
from 9 May 2003 to 9 April 2019. -/
def viceRegulated : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court."
    basis := [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126, h89,
              h90, r97]
    applies := fun _ l => !l.exceptional &&
      (l.post == .supremeVice || l.post == .militaryVice)
    outcome := fun _ l =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [h74, a45]
          appoint :=
            if l.recess then
              .undetermined [councilElects]
            else
              .determined [.elect .legislature] [h75, a45]
          confirm :=
            if l.recess then
              .undetermined [councilReports]
            else
              .determined [] [a45]
          term := .determined {} [a52]
          remove := .undetermined [councilRevokes] }
        [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126, h89, h90, r97] }

/-- A vice-president of the Supreme Court, other than the one who heads the military courts, from 27
December 2000 to 8 May 2003. -/
def viceAlone2000 : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court, not of its military courts."
    basis := [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126, h89,
              h90, r97]
    applies := fun _ l => !l.exceptional && l.post == .supremeVice
    outcome := fun _ l =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [h74, a45]
          appoint :=
            if l.recess then
              .undetermined [councilElects]
            else
              .determined [.elect .legislature] [h75, a45]
          confirm :=
            if l.recess then
              .undetermined [councilReports]
            else
              .determined [] [a45]
          term := .determined {} [a52]
          remove := .undetermined [councilRevokes] }
        [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126, h89, h90, r97] }

/-- The vice-president who heads the military courts, from 27 December 2000 to 8 May 2003. -/
def militaryVice2000 : Exception Local Answer :=
  { name := "military-vice-president"
    summary := "The judge is the vice-president who heads the Dirección de Tribunales Militares."
    basis := [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126, h89,
              h90, r97, d2head, d2elect, d1final]
    applies := fun _ l => !l.exceptional && l.post == .militaryVice
    outcome := fun _ l =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [h74, a45, d2elect]
          appoint :=
            if l.recess then
              .undetermined [militaryViceElection, councilElects]
            else
              .undetermined [militaryViceElection]
          confirm :=
            if l.recess then
              .undetermined [councilReports]
            else
              .determined [] [a45, d2elect]
          term := .determined {} [a52]
          remove := .undetermined [councilRevokes] }
        [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126, h89,
         h90, r97, d2head, d2elect, d1final] }

/-- The President of the Supreme Court, from 2 February 1998 to 9 April 2019. -/
def presidentRegulated : Exception Local Answer :=
  { name := "supreme-president"
    summary := "The judge is the President of the Supreme Court."
    basis := [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126, h89,
              h90, r97]
    applies := fun _ l => !l.exceptional && l.post == .supremePresident
    outcome := fun _ l =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [h74, a45]
          appoint :=
            if l.recess then
              .undetermined [councilElects]
            else
              .determined [.elect .legislature] [h75, a45]
          confirm :=
            if l.recess then
              .undetermined [councilReports]
            else
              .determined [] [a45]
          term := .determined {} [a52]
          remove := .undetermined [councilRevokes] }
        [h74, h75, r47, r52, a42heads, a45, a52, a67, a67decides, a67hears, h126, h89, h90, r97] }

/-- From 2 February 1998 to 26 December 2000: the Ley No. 82/1997 with its Reglamento. -/
def underRegulation : Rule Local Answer :=
  { inForce :=
      { start := { year := 1998, month := 2, day := 2 }
        stop := some { year := 2000, month := 12, day := 26 } }
    general :=
      { name := "municipal-judge"
        summary := "A judge of a municipal court who enters by the competition."
        basis := [h108, a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, h126, w10,
           w11, w93, w98, w104]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [a42, w93, w98]
              appoint := .determined [boardExamines, councilVotes,
                presidentProposes,
                hearsMunicipality, .elect provincialAssembly]
                  [a19, a20, a42, a46, a46hears, w10, w11, w104]
              confirm := .determined [] [a46]
              term := .determined {} [a52]
              remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
                .forCause [presidentProposes, provincialAssemblyVotes]]
                  [h108, a67, a67decides, a67hears, h126] }
            [h108, a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, h126, w10, w11,
             w93, w98, w104] }
    exceptions := [directRegulated, provincialRegulated, headRegulated, islandRegulated,
      supremeRegulated, viceRegulated,
      presidentRegulated, exceptional1998] }

/-- From 27 December 2000 to 8 May 2003: the same, with the Decreto-Ley No. 215/2000 on the military
courts. -/
def underDecree215 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2000, month := 12, day := 27 }
        stop := some { year := 2003, month := 5, day := 8 } }
    general :=
      { name := "municipal-judge"
        summary := "A judge of a municipal court who enters by the competition."
        basis := [h108, a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, h126, w10,
           w11, w93, w98, w104]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [a42, w93, w98]
              appoint := .determined [boardExamines, councilVotes,
                presidentProposes,
                hearsMunicipality, .elect provincialAssembly]
                  [a19, a20, a42, a46, a46hears, w10, w11, w104]
              confirm := .determined [] [a46]
              term := .determined {} [a52]
              remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
                .forCause [presidentProposes, provincialAssemblyVotes]]
                  [h108, a67, a67decides, a67hears, h126] }
            [h108, a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, h126, w10, w11,
             w93, w98, w104] }
    exceptions := [directRegulated, provincialRegulated, headRegulated, islandRegulated,
      supremeRegulated, viceAlone2000, militaryVice2000,
      presidentRegulated, exceptional1998] }

/-- From 9 May 2003 to 9 April 2019: the same, once the Ley No. 97/2002 has replaced that
decree-law. -/
def underLaw97 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2003, month := 5, day := 9 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "municipal-judge"
        summary := "A judge of a municipal court who enters by the competition."
        basis := [h108, a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, h126, w10,
           w11, w93, w98, w104]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [a42, w93, w98]
              appoint := .determined [boardExamines, councilVotes,
                presidentProposes,
                hearsMunicipality, .elect provincialAssembly]
                  [a19, a20, a42, a46, a46hears, w10, w11, w104]
              confirm := .determined [] [a46]
              term := .determined {} [a52]
              remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
                .forCause [presidentProposes, provincialAssemblyVotes]]
                  [h108, a67, a67decides, a67hears, h126] }
            [h108, a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, h126, w10, w11,
             w93, w98, w104] }
    exceptions := [directRegulated, provincialRegulated, headRegulated, islandRegulated,
      supremeRegulated, viceRegulated,
      presidentRegulated, exceptional1998] }

/-- A municipal judge chosen without the competition, from 10 April 2019 to 7 February 2020. -/
def directConstitution : Exception Local Answer :=
  { name := "without-competition"
    summary := "The judge is chosen exceptionally without the competition."
    basis := [a19, a20, a42direct, a46, a46hears, a48, a52, a67, a67decides, a67hears, c149law,
       c150, c155, c4trans, o228, w10, w11, u36, u45]
    applies := fun _ l => !l.exceptional && l.post == .municipal && l.direct
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42direct, a48]
          appoint := .determined [councilVotes, hearsMunicipality,
            .elect provincialAssembly]
              [a19, a20, a46, a46hears, a48, c149law, c4trans, o228, w10, w11]
          confirm := .determined [] [a46, c4trans, o228]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
            .forCause [presidentProposes, provincialAssemblyVotes]]
              [a67, a67decides, a67hears, c150, c155, c4trans, o228, u36, u45] }
        [a19, a20, a42direct, a46, a46hears, a48, a52, a67, a67decides, a67hears, c149law, c150,
         c155, c4trans, o228, w10, w11, u36, u45] }

/-- A judge of a provincial court, from 10 April 2019 to 7 February 2020. -/
def provincialConstitution : Exception Local Answer :=
  { name := "provincial-judge"
    summary := "The judge sits in a provincial court."
    basis := [a19, a20, a42, a42direct, a46provincial, a48, a52, a67, a67decides, a67hears, c149law,
       c150, c155, c4trans, o228, w10, w11, w93, w98, w104, u36, u45]
    applies := fun _ l => !l.exceptional && l.post == .provincial
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42, w93, w98]
          appoint :=
            if l.direct then
              .determined [councilVotes, .elect provincialAssembly]
                [a19, a20, a46provincial, a48, c149law, c4trans, o228, w10, w11]
            else
              .determined [boardExamines, councilVotes,
                presidentProposes,
                .elect provincialAssembly]
                [a19, a20, a42, a46provincial, c149law, c4trans, o228, w10, w11, w104]
          confirm := .determined [] [a46provincial, c4trans, o228]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
            .forCause [presidentProposes, provincialAssemblyVotes]]
              [a67, a67decides, a67hears, c150, c155, c4trans, o228, u36, u45] }
        [a19, a20, a42, a42direct, a46provincial, a48, a52, a67, a67decides, a67hears, c149law,
         c150, c155, c4trans, o228, w10, w11, w93, w98, w104, u36, u45] }

/-- The president or a vice-president of a provincial court, from 10 April 2019 to 7 February
2020. -/
def headConstitution : Exception Local Answer :=
  { name := "provincial-head"
    summary := "The judge is the president or a vice-president of a provincial court."
    basis := [a19, a20, a42heads, a46provincial, a52, a67, a67decides, a67hears, c149law, c150,
       c155, c4trans, o228, w10, w11, u36, u45]
    applies := fun _ l => !l.exceptional && l.post == .provincialHead
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42heads, a46provincial]
          appoint := .determined [councilVotes, .elect provincialAssembly]
              [a19, a20, a42heads, a46provincial, c149law, c4trans, o228, w10, w11]
          confirm := .determined [] [a46provincial, c4trans, o228]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
            .forCause [presidentProposes, provincialAssemblyVotes]]
              [a67, a67decides, a67hears, c150, c155, c4trans, o228, u36, u45] }
        [a19, a20, a42heads, a46provincial, a52, a67, a67decides, a67hears, c149law, c150, c155,
         c4trans, o228, w10, w11, u36, u45] }

/-- A judge of Isla de la Juventud, from 10 April 2019 to 15 January 2020. -/
def islandConstitution : Exception Local Answer :=
  { name := "island-judge"
    summary := "The judge sits in the courts of Isla de la Juventud."
    basis := [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears, c149law,
       c150, c155, c190, w10, w11, w93, w98, w104, v45]
    applies := fun _ l => !l.exceptional && (l.post == .island || l.post == .islandHead)
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42, w93, w98]
          appoint :=
            if l.direct then
              .determined [councilVotes, .elect municipalAssembly]
                [a19, a20, a46island, a48, c149law, w10, w11]
            else
              .determined [boardExamines, councilVotes,
                presidentProposes,
                .elect municipalAssembly]
                [a19, a20, a42, a46island, c149law, w10, w11, w104]
          confirm := .determined [] [a46island]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, municipalityVotes],
            .forCause [presidentProposes, municipalityVotes]]
              [a67, a67decides, a67hears, c150, c155, c190, v45] }
        [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears, c149law, c150,
         c155, c190, w10, w11, w93, w98, w104, v45] }

/-- A judge of the Supreme Court, from 10 April 2019 to 15 January 2020. -/
def supremeConstitution : Exception Local Answer :=
  { name := "supreme-judge"
    summary := "The judge sits in the Supreme Court, outside its military chamber."
    basis := [a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides, a67hears,
       c109judges, c109revoke, c110, c110quorum, c120, c122, c122report, c123, c149, c150, c155,
       w10, w11, w93, w98, w104, ix50, ix50judges]
    applies := fun _ l => !l.exceptional && l.post == .supreme
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42, w93, w98]
          appoint :=
            if l.recess then
              if l.direct then
                .determined [councilVotes, .elect stateCouncil]
                  [a19supreme, a20, a45judges, a48, c122, c149, w10, w11]
              else
                .determined [boardExamines, councilVotes,
                  presidentProposes,
                  .elect stateCouncil]
                  [a19supreme, a20, a42, a45judges, c122, c149, w10, w11, w104]
            else

              if l.direct then
                .determined [councilVotes, .elect .legislature]
                  [a19supreme, a20, a45judges, a48, c109judges, c149, w10, w11]
              else
                .determined [boardExamines, councilVotes,
                  presidentProposes,
                  .elect .legislature]
                  [a19supreme, a20, a42, a45judges, c109judges, c149, w10, w11, w104]
          confirm :=
            if l.recess then
              ratified2019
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
         c109judges, c109revoke, c110, c110quorum, c120, c122, c122report, c123, c149, c150, c155,
         w10, w11, w93, w98, w104, ix50, ix50judges] }

/-- A vice-president of the Supreme Court, from 10 April 2019 to 15 January 2020. -/
def viceConstitution : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court."
    basis := [a42heads, a45, a52, a67, a67decides, a67hears, c109judges, c109revoke, c110,
       c110quorum, c120, c122, c122report, c123, c150, c155, ix50, ix50judges]
    applies := fun _ l => !l.exceptional &&
      (l.post == .supremeVice || l.post == .militaryVice)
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
              ratified2019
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
         c120, c122, c122report, c123, c150, c155, ix50, ix50judges] }

/-- The President of the Supreme Court, from 10 April 2019 to 15 January 2020. -/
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

/-- An exceptional or disaster situation, from 10 April 2019 to 15 January 2020. -/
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

/-- From 10 April 2019 to 15 January 2020: the Constitution, with the Ley No. 82 and the provincial
assemblies. -/
def underConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "municipal-judge"
        summary := "A judge of a municipal court who enters by the competition."
        basis := [a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, c149law, c150, c155,
           c4trans, o228, w10, w11, w93, w98, w104, u36, u45]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [a42, w93, w98]
              appoint := .determined [boardExamines, councilVotes,
                presidentProposes,
                hearsMunicipality, .elect provincialAssembly]
                  [a19, a20, a42, a46, a46hears, c149law, c4trans, o228, w10, w11, w104]
              confirm := .determined [] [a46, c4trans, o228]
              term := .determined {} [a52, c150]
              remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
                .forCause [presidentProposes, provincialAssemblyVotes]]
                  [a67, a67decides, a67hears, c150, c155, c4trans, o228, u36, u45] }
            [a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, c149law, c150, c155,
             c4trans, o228, w10, w11, w93, w98, w104] }
    exceptions := [directConstitution, provincialConstitution, headConstitution, islandConstitution,
      supremeConstitution, viceConstitution, presidentConstitution, exceptionalConstitution] }

/-- A municipal judge chosen without the competition, from 8 February to 24 March 2020. -/
def direct2020 : Exception Local Answer :=
  { name := "without-competition"
    summary := "The judge is chosen exceptionally without the competition."
    basis := [a42direct, a46, a48, a52, c150, c4trans, o228, e252]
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
        [a42direct, a46, a48, a52, c150, c4trans, o228, e252] }

/-- A judge of a provincial court, from 8 February to 24 March 2020. -/
def provincial2020 : Exception Local Answer :=
  { name := "provincial-judge"
    summary := "The judge sits in a provincial court."
    basis := [a42, a42direct, a46provincial, a48, a52, c150, c4trans, o228, e252, w93, w98]
    applies := fun _ l => !l.exceptional && l.post == .provincial
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42, w93, w98]
          appoint := .undetermined [seated]
          confirm := .undetermined [seated]
          term := .determined {} [a52, c150]
          remove := .undetermined [seated] }
        [a42, a42direct, a46provincial, a48, a52, c150, c4trans, o228, e252, w93, w98] }

/-- The president or a vice-president of a provincial court, from 8 February to 24 March 2020. -/
def head2020 : Exception Local Answer :=
  { name := "provincial-head"
    summary := "The judge is the president or a vice-president of a provincial court."
    basis := [a42heads, a46provincial, a52, c150, c4trans, o228, e252]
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
        [a42heads, a46provincial, a52, c150, c4trans, o228, e252] }

/-- A judge of Isla de la Juventud, from 16 January to 24 March 2020. -/
def island2020 : Exception Local Answer :=
  { name := "island-judge"
    summary := "The judge sits in the courts of Isla de la Juventud."
    basis := [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears, c149law,
       c150, c155, m44, m60, w10, w11, w93, w98, w104]
    applies := fun _ l => !l.exceptional && (l.post == .island || l.post == .islandHead)
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42, w93, w98]
          appoint :=
            if l.direct then
              .determined [councilVotes, .elect municipalAssembly]
                [a19, a20, a46island, a48, c149law, w10, w11]
            else
              .determined [boardExamines, councilVotes,
                presidentProposes,
                .elect municipalAssembly]
                [a19, a20, a42, a46island, c149law, w10, w11, w104]
          confirm := .determined [] [a46island]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, municipalityVotes],
            .forCause [presidentProposes, municipalityVotes]]
              [a67, a67decides, a67hears, c150, c155, m44, m60] }
        [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears, c149law, c150,
         c155, m44, m60, w10, w11, w93, w98, w104] }

/-- A judge of the Supreme Court, from 16 January to 24 March 2020. -/
def supreme2020 : Exception Local Answer :=
  { name := "supreme-judge"
    summary := "The judge sits in the Supreme Court, outside its military chamber."
    basis := [a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides, a67hears,
       c109judges, c109revoke, c110quorum, c120, c122, c122report, c123, c149, c150, c155, n18, n21,
       n108, n188, n262, n308, n308report, w10, w11, w93, w98, w104, ix50, ix50judges]
    applies := fun _ l => !l.exceptional && l.post == .supreme
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42, w93, w98]
          appoint :=
            if l.recess then
              if l.direct then
                .determined [councilVotes, .elect stateCouncil]
                  [a19supreme, a20, a45judges, a48, c122, c149, n308, w10, w11]
              else
                .determined [boardExamines, councilVotes,
                  presidentProposes,
                  .elect stateCouncil]
                  [a19supreme, a20, a42, a45judges, c122, c149, n308, w10, w11, w104]
            else

              if l.direct then
                .determined [councilVotes, .elect .legislature]
                  [a19supreme, a20, a45judges, a48, c109judges, c149, w10, w11]
              else
                .determined [boardExamines, councilVotes,
                  presidentProposes,
                  .elect .legislature]
                  [a19supreme, a20, a42, a45judges, c109judges, c149, w10, w11, w104]
          confirm :=
            if l.recess then
              ratified2020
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
         n21, n108, n188, n262, n308, n308report, w10, w11, w93, w98, w104, ix50, ix50judges] }

/-- A vice-president of the Supreme Court, from 16 January to 24 March 2020. -/
def vice2020 : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court."
    basis := [a42heads, a45, a52, a67, a67decides, a67hears, c109judges, c109revoke, c110quorum,
       c120, c122, c122report, c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report, ix50,
       ix50judges]
    applies := fun _ l => !l.exceptional &&
      (l.post == .supremeVice || l.post == .militaryVice)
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
              ratified2020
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
         c122, c122report, c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report, ix50,
         ix50judges] }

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

/-- From 16 January to 7 February 2020: with the Leyes No. 131 and No. 132 of 2019, and still the
provincial assemblies. -/
def underLaw131 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2020, month := 2, day := 7 } }
    general :=
      { name := "municipal-judge"
        summary := "A judge of a municipal court who enters by the competition."
        basis := [a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, c149law, c150, c155,
           c4trans, o228, w10, w11, w93, w98, w104, u36, u45]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [a42, w93, w98]
              appoint := .determined [boardExamines, councilVotes,
                presidentProposes,
                hearsMunicipality, .elect provincialAssembly]
                  [a19, a20, a42, a46, a46hears, c149law, c4trans, o228, w10, w11, w104]
              confirm := .determined [] [a46, c4trans, o228]
              term := .determined {} [a52, c150]
              remove := .determined [.forCause [hearsPresident, provincialAssemblyVotes],
                .forCause [presidentProposes, provincialAssemblyVotes]]
                  [a67, a67decides, a67hears, c150, c155, c4trans, o228, u36, u45] }
            [a19, a20, a42, a46, a46hears, a52, a67, a67decides, a67hears, c149law, c150, c155,
             c4trans, o228, w10, w11, w93, w98, w104] }
    exceptions := [directConstitution, provincialConstitution, headConstitution, island2020,
      supreme2020, vice2020, president2020, exceptional2020] }

/-- From 8 February to 24 March 2020: the governors and the provincial councils have taken office,
and no text held says who elects in the place of the provincial assemblies. -/
def withoutElector : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 2, day := 8 }
        stop := some { year := 2020, month := 3, day := 24 } }
    general :=
      { name := "municipal-judge"
        summary := "A judge of a municipal court who enters by the competition."
        basis := [a42, a46, a52, c150, c4trans, o228, e252, w93, w98]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [a42, w93, w98]
              appoint := .undetermined [seated]
              confirm := .undetermined [seated]
              term := .determined {} [a52, c150]
              remove := .undetermined [seated] }
            [a42, a46, a52, c150, c4trans, o228, e252, w93, w98] }
    exceptions := [direct2020, provincial2020, head2020, island2020, supreme2020, vice2020,
      president2020, exceptional2020] }

/-- A municipal judge chosen without the competition, from 25 March 2020 to 31 December 2021. -/
def directAgreement : Exception Local Answer :=
  { name := "without-competition"
    summary := "The judge is chosen exceptionally without the competition."
    basis := [a19, a20, a42direct, a46hears, a52, a67, c149law, c150, c155, c182, k1, w10, w11]
    applies := fun _ l => !l.exceptional && l.post == .municipal && l.direct
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42direct, k1]
          appoint := .determined [councilVotes, hearsMunicipality,
            .elect councilOfProvince]
              [a19, a20, a46hears, c149law, k1, w10, w11]
          confirm := .determined [] [k1]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [presidentProposes, provinceVotes]]
              [a67, c150, c155, c182, k1] }
        [a19, a20, a42direct, a46hears, a52, a67, c149law, c150, c155, c182, k1, w10, w11] }

/-- A judge of a provincial court, from 25 March 2020 to 31 December 2021. -/
def provincialAgreement : Exception Local Answer :=
  { name := "provincial-judge"
    summary := "The judge sits in a provincial court."
    basis := [a19, a20, a42, a42direct, a52, a67, c149law, c150, c155, c182, k1, w10, w11, w93,
       w98, w104]
    applies := fun _ l => !l.exceptional && l.post == .provincial
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, k1]
            else
              .determined .application [a42, w93, w98]
          appoint :=
            if l.direct then
              .determined [councilVotes, .elect councilOfProvince]
                [a19, a20, c149law, k1, w10, w11]
            else
              .determined [boardExamines, councilVotes,
                presidentProposes,
                .elect councilOfProvince]
                [a19, a20, a42, c149law, k1, w10, w11, w104]
          confirm := .determined [] [k1]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [presidentProposes, provinceVotes]]
              [a67, c150, c155, c182, k1] }
        [a19, a20, a42, a42direct, a52, a67, c149law, c150, c155, c182, k1, w10, w11, w93, w98,
         w104] }

/-- The president or a vice-president of a provincial court,
  from 25 March 2020 to 31 December 2021.
-/
def headAgreement : Exception Local Answer :=
  { name := "provincial-head"
    summary := "The judge is the president or a vice-president of a provincial court."
    basis := [a19, a20, a42heads, a52, a67, c149law, c150, c155, c182, k1, w10, w11]
    applies := fun _ l => !l.exceptional && l.post == .provincialHead
    outcome := fun _ _ =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [a42heads, k1]
          appoint := .determined [councilVotes, .elect councilOfProvince]
              [a19, a20, a42heads, c149law, k1, w10, w11]
          confirm := .determined [] [k1]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [presidentProposes, provinceVotes]]
              [a67, c150, c155, c182, k1] }
        [a19, a20, a42heads, a52, a67, c149law, c150, c155, c182, k1, w10, w11] }

/-- A judge of Isla de la Juventud, from 25 March 2020 to 31 December 2021. -/
def islandAgreement : Exception Local Answer :=
  { name := "island-judge"
    summary := "The judge sits in the courts of Isla de la Juventud."
    basis := [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears, c149law,
       c150, c155, m44, m60, w10, w11, w93, w98, w104]
    applies := fun _ l => !l.exceptional && (l.post == .island || l.post == .islandHead)
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42, w93, w98]
          appoint :=
            if l.direct then
              .determined [councilVotes, .elect municipalAssembly]
                [a19, a20, a46island, a48, c149law, w10, w11]
            else
              .determined [boardExamines, councilVotes,
                presidentProposes,
                .elect municipalAssembly]
                [a19, a20, a42, a46island, c149law, w10, w11, w104]
          confirm := .determined [] [a46island]
          term := .determined {} [a52, c150]
          remove := .determined [.forCause [hearsPresident, municipalityVotes],
            .forCause [presidentProposes, municipalityVotes]]
              [a67, a67decides, a67hears, c150, c155, m44, m60] }
        [a19, a20, a42, a42direct, a46island, a48, a52, a67, a67decides, a67hears, c149law, c150,
         c155, m44, m60, w10, w11, w93, w98, w104] }

/-- A judge of the Supreme Court, from 25 March 2020 to 31 December 2021. -/
def supremeAgreement : Exception Local Answer :=
  { name := "supreme-judge"
    summary := "The judge sits in the Supreme Court, outside its military chamber."
    basis := [a19supreme, a20, a42, a42direct, a45judges, a48, a52, a67, a67decides, a67hears,
       c109judges, c109revoke, c110quorum, c120, c122, c122report, c123, c149, c150, c155, n18, n21,
       n108, n188, n262, n308, n308report, w10, w11, w93, w98, w104, ix50, ix50judges]
    applies := fun _ l => !l.exceptional && l.post == .supreme
    outcome := fun _ l =>
      .determined
        { nominate :=
            if l.direct then
              .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [a42direct, a48]
            else
              .determined .application [a42, w93, w98]
          appoint :=
            if l.recess then
              if l.direct then
                .determined [councilVotes, .elect stateCouncil]
                  [a19supreme, a20, a45judges, a48, c122, c149, n308, w10, w11]
              else
                .determined [boardExamines, councilVotes,
                  presidentProposes,
                  .elect stateCouncil]
                  [a19supreme, a20, a42, a45judges, c122, c149, n308, w10, w11, w104]
            else

              if l.direct then
                .determined [councilVotes, .elect .legislature]
                  [a19supreme, a20, a45judges, a48, c109judges, c149, w10, w11]
              else
                .determined [boardExamines, councilVotes,
                  presidentProposes,
                  .elect .legislature]
                  [a19supreme, a20, a42, a45judges, c109judges, c149, w10, w11, w104]
          confirm :=
            if l.recess then
              ratified2020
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
         n21, n108, n188, n262, n308, n308report, w10, w11, w93, w98, w104, ix50, ix50judges] }

/-- A vice-president of the Supreme Court, from 25 March 2020 to 31 December 2021. -/
def viceAgreement : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court."
    basis := [a42heads, a45, a52, a67, a67decides, a67hears, c109judges, c109revoke, c110quorum,
       c120, c122, c122report, c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report, ix50,
       ix50judges]
    applies := fun _ l => !l.exceptional &&
      (l.post == .supremeVice || l.post == .militaryVice)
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
              ratified2020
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
         c122, c122report, c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report, ix50,
         ix50judges] }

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
        basis := [a19, a20, a42, a46hears, a52, a67, c149law, c150, c155, c182, k1, w10, w11, w93,
           w98, w104]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [a42, w93, w98]
              appoint := .determined [boardExamines, councilVotes,
                presidentProposes,
                hearsMunicipality, .elect councilOfProvince]
                  [a19, a20, a42, a46hears, c149law, k1, w10, w11, w104]
              confirm := .determined [] [k1]
              term := .determined {} [a52, c150]
              remove := .determined [.forCause [presidentProposes, provinceVotes]]
                  [a67, c150, c155, c182, k1] }
            [a19, a20, a42, a46hears, a52, a67, c149law, c150, c155, c182, k1, w10, w11, w93, w98,
             w104] }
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
            if (l.began == .byAssembly || l.began == .byCouncil) then
              .undetermined [earlierRevocation]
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
    basis := [c149law, c150, c155, j11, j28, j29decides, j68, j68direct, j69, j74, j77, j77hears,
       j78, j80heads, j80hears, j120, j120hears, j2trans, w104]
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
              .determined [boardExamines, .consultation provincialCouncil,
                presidentProposes, .elect .judicialCouncil]
                [c149law, j68, j69, j80heads, j80hears, w104]
          confirm := .determined [] [j80heads]
          term := .determined {} [c150, j74, j78]
          remove :=
            if (l.began == .byAssembly || l.began == .byCouncil) then
              .undetermined [earlierRevocation]
            else
              .determined [.forCause [hearsPresident, hearsProvince, councilVotes],
             .forCause [presidentProposes, councilVotes],
             .forCause [hearsPresident, hearsProvince, hearsUnion, councilVotes]]
              [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears] }
        [c149law, c150, c155, j11, j28, j29decides, j68, j68direct, j69, j74, j77, j77hears, j78,
         j80heads, j80hears, j120, j120hears, j2trans, w104] }

/-- The president or a vice-president of the special court of Isla de la Juventud, from
2022. -/
def islandHead2022 : Exception Local Answer :=
  { name := "island-head"
    summary := "The judge is the president or a vice-president of the special court of Isla de la \
      Juventud."
    basis := [c149law, c150, c155, j11, j28, j29decides, j37, j68, j68direct, j69, j74, j77,
       j77hears, j78, j80heads, j80hears, j120, j120hears, j2trans, w104]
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
              .determined [boardExamines, .consultation provincialCouncil,
                presidentProposes, .elect .judicialCouncil]
                [c149law, j37, j68, j69, j80heads, j80hears, w104]
          confirm := .determined [] [j37, j80heads]
          term := .determined {} [c150, j74, j78]
          remove :=
            if (l.began == .byAssembly || l.began == .byCouncil) then
              .undetermined [earlierRevocation]
            else
              .determined [.forCause [hearsPresident, hearsProvince, councilVotes],
             .forCause [presidentProposes, councilVotes],
             .forCause [hearsPresident, hearsProvince, hearsUnion, councilVotes]]
              [c150, c155, j11, j28, j29decides, j37, j77, j77hears, j120, j120hears] }
        [c149law, c150, c155, j11, j28, j29decides, j37, j68, j68direct, j69, j74, j77, j77hears,
         j78, j80heads, j80hears, j120, j120hears, j2trans, w104] }

/-- A judge of the Supreme Court, from 2022. -/
def supreme2022 : Exception Local Answer :=
  { name := "supreme-judge"
    summary := "The judge sits in the Supreme Court, outside its military chamber."
    basis := [c109judges, c109revoke, c110quorum, c120, c122, c122report, c123, c149, c150, c155,
       n18, n21, n108, n188, n262, n308, n308report, j11, j28, j29, j68, j68direct, j69, j74, j77,
       j77hears, j78, j79judges, j120, j120hears, j2trans, w104, ix50, ix50judges]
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
                .determined [boardExamines, councilVotes,
                  presidentProposes, .elect stateCouncil]
                  [c122, c149, n308, j28, j29, j68, j79judges, w104]
              else
                .determined [boardExamines, councilVotes,
                  presidentProposes, .elect .legislature]
                  [c109judges, c149, j28, j29, j68, j79judges, w104]
          confirm :=
            if l.recess then
              ratified2020
            else
              .determined [] [c149, j79judges]
          term := .determined {} [c150, j74, j78]
          remove :=
            if (l.began == .byAssembly || l.began == .byCouncil) then
              .undetermined [earlierRevocation]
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
         j77hears, j78, j79judges, j120, j120hears, j2trans, w104, ix50, ix50judges] }

/-- A vice-president of the Supreme Court, from 2022. -/
def vice2022 : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court."
    basis := [c109judges, c109revoke, c110quorum, c120, c122, c122report, c123, c150, c155, n18,
       n21, n108, n188, n262, n308, n308report, j11, j28, j29, j69, j74, j77, j77hears, j78,
       j79judges, j120, j120hears, j2trans, ix50, ix50judges]
    applies := fun _ l => !l.exceptional &&
      (l.post == .supremeVice || l.post == .militaryVice)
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
              ratified2020
            else
              .determined [] [j79judges]
          term := .determined {} [c150, j74, j78]
          remove :=
            if (l.began == .byAssembly || l.began == .byCouncil) then
              .undetermined [earlierRevocation]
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
         n108, n188, n262, n308, n308report, j11, j28, j29, j69, j74, j77, j77hears, j78, j79judges,
         j120, j120hears, j2trans, ix50, ix50judges] }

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
            if (l.began == .byAssembly || l.began == .byCouncil) then
              .undetermined [chiefRemoval, earlierRevocation]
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
    basis := [c149law, c150, j68, j74, j78, j80, j2trans, w104]
    applies := fun _ l => !l.exceptional && !l.direct &&
      (l.began == .byAssembly || l.began == .byCouncil) &&
      (l.post == .municipal || l.post == .provincial || l.post == .island)
    outcome := fun _ _ =>
      .determined
        { nominate := .determined .application [j68]
          appoint := .determined [boardExamines,
            .initiative [.actor provincialCouncil], .elect .judicialCouncil]
              [c149law, j68, j80, w104]
          confirm := .determined [] [j80]
          term := .determined {} [c150, j74, j78]
          remove := .undetermined [earlierRevocation] }
        [c149law, c150, j68, j74, j78, j80, j2trans, w104] }

/-- From 1 to 18 January 2022: the Ley No. 140/2021 before its Reglamento. -/
def sinceLaw140 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 1, day := 1 }
        stop := some { year := 2022, month := 1, day := 18 } }
    general :=
      { name := "professional-judge"
        summary := "A judge of a municipal or provincial court who enters by the competition."
        basis := [c149law, c150, c155, j11, j28, j29decides, j68, j74, j77, j77hears, j78, j80,
           j120, j120hears, w104]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [j68]
              appoint := .determined [boardExamines,
                .initiative [.actor provincialCouncil],
                .elect .judicialCouncil]
                  [c149law, j68, j80, w104]
              confirm := .determined [] [j80]
              term := .determined {} [c150, j74, j78]
              remove := .determined [.forCause [hearsPresident, hearsProvince, councilVotes],
             .forCause [presidentProposes, councilVotes],
             .forCause [hearsPresident, hearsProvince, hearsUnion, councilVotes]]
                  [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears] }
            [c149law, c150, c155, j11, j28, j29decides, j68, j74, j77, j77hears, j78, j80, j120,
             j120hears, w104] }
    exceptions := [direct2022, earlier2022, head2022, islandHead2022, supreme2022, vice2022,
      president2022, exceptional2022] }

/-- The ways to revoke a judge of a municipal or provincial court since the Reglamento. -/
def judgeRemovals : List Removal :=
  [.forCause [hearsPresident, hearsProvince, councilVotes],
   .forCause [provincialCouncilVotes, presidentProposes, councilVotes],
   .forCause [presidentProposes, councilVotes],
   .forCause [hearsPresident, hearsProvince, hearsUnion, councilVotes]]

/-- The same, where the judge holds a post of direction. -/
def directorRemovals : List Removal :=
  [.forCause [hearsPresident, hearsProvince, councilVotes],
   .forCause [hearsProvincialCommission, provincialCouncilVotes, presidentProposes, councilVotes],
   .forCause [presidentProposes, councilVotes],
   .forCause [hearsPresident, hearsProvince, hearsUnion, councilVotes]]

/-- The ways to revoke a magistrate since the Reglamento. -/
def magistrateRemovals : List Removal :=
  [.forCause [hearsPresident, assemblyVotesSince2020],
   .forCause [councilVotes, presidentProposes, assemblyVotesSince2020],
   .forCause [hearsUnion, councilVotes, presidentProposes, assemblyVotesSince2020],
   .forCause [hearsPresident, stateCouncilVotes],
   .forCause [councilVotes, presidentProposes, stateCouncilVotes],
   .forCause [hearsUnion, councilVotes, presidentProposes, stateCouncilVotes]]

/-- The same, where the magistrate holds a post of direction. -/
def magistrateDirectorRemovals : List Removal :=
  [.forCause [hearsPresident, assemblyVotesSince2020],
   .forCause [hearsSupremeCommission, councilVotes, presidentProposes, assemblyVotesSince2020],
   .forCause [councilVotes, presidentProposes, assemblyVotesSince2020],
   .forCause [hearsUnion, councilVotes, presidentProposes, assemblyVotesSince2020],
   .forCause [hearsPresident, stateCouncilVotes],
   .forCause [hearsSupremeCommission, councilVotes, presidentProposes, stateCouncilVotes],
   .forCause [councilVotes, presidentProposes, stateCouncilVotes],
   .forCause [hearsUnion, councilVotes, presidentProposes, stateCouncilVotes]]

/-- The ways to revoke a judge of the Supreme Court in a revocation begun under the Ley No. 82. -/
def supremeRemovalsBegun : List Removal :=
  [.forCause [hearsPresident, assemblyVotesSince2020],
   .forCause [presidentProposes, assemblyVotesSince2020],
   .forCause [hearsPresident, stateCouncilVotes],
   .forCause [presidentProposes, stateCouncilVotes]]

/-- The same for a judge whom a Provincial Council elected. -/
def provinceRemovalsBegun : List Removal :=
  [.forCause [hearsPresident, provinceVotes], .forCause [presidentProposes, provinceVotes]]

/-- The same for a judge of Isla de la Juventud. -/
def islandRemovalsBegun : List Removal :=
  [.forCause [hearsPresident, municipalityVotes],
   .forCause [presidentProposes, municipalityVotes]]

/-- A judge of a provincial or municipal court chosen without a competition,
  from 19 January 2022. -/
def directRules : Exception Local Answer :=
  { name := "without-competition"
    summary := "The judge is chosen exceptionally without the competition."
    basis := [a67, a67decides, a67hears, c149law, c150, c155, c182, m44, m60, j11, j28,
       j29decides, j68direct, j74, j77, j77hears, j78, j80, j120, j120hears, g19, g23, g28, g90,
       g166, g172, g175, g180, gtrans]
    applies := fun _ l => !l.exceptional && l.direct &&
      (l.post == .municipal || l.post == .provincial || l.post == .island)
    outcome := fun _ l =>
      .determined
        { nominate :=
            .determined
              (.only [.actor (.other "Consejo de Gobierno del Tribunal Provincial Popular")])
              [j68direct, j80]
          appoint := .determined [hearsProvincialCommission, .elect .judicialCouncil]
                  [c149law, j68direct, j80, g90]
          confirm := .determined [] [j80]
          term := .determined {} [c150, j74, j78]
          remove :=
            if l.post == .island && (l.began == .byAssembly || l.began == .byCouncil) then
              .determined islandRemovalsBegun
                [a67, a67decides, a67hears, c150, c155, m44, m60, gtrans]
            else if l.began == .byAssembly then
              .undetermined [assemblyGone]
            else if l.began == .byCouncil then
              .determined provinceRemovalsBegun
                [a67, a67decides, a67hears, c150, c155, c182, gtrans]
            else if l.directs then
              .determined directorRemovals
                [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears, g19, g23, g28,
                 g172, g175, g180, g166]
            else
              .determined judgeRemovals
                [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears, g19, g23, g28,
                 g172, g175, g180] }
        [a67, a67decides, a67hears, c149law, c150, c155, c182, m44, m60, j11, j28, j29decides,
         j68direct, j74, j77, j77hears, j78, j80, j120, j120hears, g19, g23, g28, g90, g166, g172,
         g175, g180, gtrans] }

/-- The president or a vice-president of a provincial court, from 19 January 2022. -/
def headRules : Exception Local Answer :=
  { name := "provincial-head"
    summary := "The judge is the president or a vice-president of a provincial court."
    basis := [a67, a67decides, a67hears, c149law, c150, c155, c182, j11, j28, j29decides, j68,
       j68direct, j69, j74, j77, j77hears, j78, j80heads, j80hears, j120, j120hears, g19, g23, g28,
       g90, g166, g172, g175, g180, gtrans, g78]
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
              .determined [.consultation provincialCouncil, hearsProvincialCommission,
                .elect .judicialCouncil]
                [c149law, j68direct, j80heads, j80hears, g90]
            else
              .determined [boardExamines, .consultation provincialCouncil,
                hearsProvincialCommission, presidentProposes, .elect .judicialCouncil]
                [c149law, j68, j69, j80heads, j80hears, g90, g78]
          confirm := .determined [] [j80heads]
          term := .determined {} [c150, j74, j78]
          remove :=
            if l.began == .byAssembly then
              .undetermined [assemblyGone]
            else if l.began == .byCouncil then
              .determined provinceRemovalsBegun
                [a67, a67decides, a67hears, c150, c155, c182, gtrans]
            else
              .determined directorRemovals
                [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears, g19, g23, g28,
                 g172, g175, g180, g166] }
        [a67, a67decides, a67hears, c149law, c150, c155, c182, j11, j28, j29decides, j68,
         j68direct, j69, j74, j77, j77hears, j78, j80heads, j80hears, j120, j120hears, g19, g23,
         g28, g90, g166, g172, g175, g180, gtrans, g78] }

/-- The president or a vice-president of the special court of Isla de la Juventud, from
19 January 2022. -/
def islandHeadRules : Exception Local Answer :=
  { name := "island-head"
    summary := "The judge is the president or a vice-president of the special court of Isla de la \
      Juventud."
    basis := [a67, a67decides, a67hears, c149law, c150, c155, m44, m60, j11, j28, j29decides, j37,
       j68, j68direct, j69, j74, j77, j77hears, j78, j80heads, j80hears, j120, j120hears, g1, g19,
       g23, g28, g90, g166, g172, g175, g180, gtrans, g78]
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
              .determined [.consultation provincialCouncil, hearsProvincialCommission,
                .elect .judicialCouncil]
                [c149law, j37, j68direct, j80heads, j80hears, g90, g1]
            else
              .determined [boardExamines, .consultation provincialCouncil,
                hearsProvincialCommission, presidentProposes, .elect .judicialCouncil]
                [c149law, j37, j68, j69, j80heads, j80hears, g90, g1, g78]
          confirm := .determined [] [j37, j80heads]
          term := .determined {} [c150, j74, j78]
          remove :=
            if (l.began == .byAssembly || l.began == .byCouncil) then
              .determined islandRemovalsBegun
                [a67, a67decides, a67hears, c150, c155, m44, m60, gtrans]
            else
              .determined directorRemovals
                [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears, g19, g23, g28,
                 g172, g175, g180, j37, g1, g166] }
        [a67, a67decides, a67hears, c149law, c150, c155, m44, m60, j11, j28, j29decides, j37, j68,
         j68direct, j69, j74, j77, j77hears, j78, j80heads, j80hears, j120, j120hears, g1, g19,
         g23, g28, g90, g166, g172, g175, g180, gtrans, g78] }

/-- A judge of the Supreme Court, from 19 January 2022. -/
def supremeRules : Exception Local Answer :=
  { name := "supreme-judge"
    summary := "The judge sits in the Supreme Court, outside its military chamber."
    basis := [a67, a67decides, a67hears, c109judges, c109revoke, c110quorum, c120, c122, c122report,
       c123, c149, c150, c155, n18, n21, n108, n188, n262, n308, n308report, j11, j28, j29, j68,
       j68direct, j69, j74, j77, j77hears, j78, j79judges, j120, j120hears, g23, g28, g90, g166,
       g172, g176, g180, gtrans, g78, ix50, ix50judges]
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
                .determined [councilVotes, hearsSupremeCommission, .elect stateCouncil]
                  [c122, c149, n308, j28, j29, j68direct, j79judges, g90]
              else
                .determined [councilVotes, hearsSupremeCommission, .elect .legislature]
                  [c109judges, c149, j28, j29, j68direct, j79judges, g90]
            else

              if l.recess then
                .determined [boardExamines, councilVotes, hearsSupremeCommission,
                  presidentProposes, .elect stateCouncil]
                  [c122, c149, n308, j28, j29, j68, j79judges, g90, g78]
              else
                .determined [boardExamines, councilVotes, hearsSupremeCommission,
                  presidentProposes, .elect .legislature]
                  [c109judges, c149, j28, j29, j68, j79judges, g90, g78]
          confirm :=
            if l.recess then
              ratified2020
            else
              .determined [] [c149, j79judges]
          term := .determined {} [c150, j74, j78]
          remove :=
            if (l.began == .byAssembly || l.began == .byCouncil) then
              .determined supremeRemovalsBegun
                [a67, a67decides, a67hears, c109revoke, c110quorum, c122, c123, c150, c155, n18,
                 n21, n108, n308, gtrans]
            else if l.directs then
              .determined magistrateDirectorRemovals
                [c109revoke, c110quorum, c122, c123, c150, c155, n18, n21, n108, n308, j11, j28,
                 j77, j77hears, j120, j120hears, g23, g28, g172, g176, g180, g166]
            else
              .determined magistrateRemovals
                [c109revoke, c110quorum, c122, c123, c150, c155, n18, n21, n108, n308, j11, j28,
                 j77, j77hears, j120, j120hears, g23, g28, g172, g176, g180] }
        [a67, a67decides, a67hears, c109judges, c109revoke, c110quorum, c120, c122, c122report,
         c123, c149, c150, c155, n18, n21, n108, n188, n262, n308, n308report, j11, j28, j29, j68,
         j68direct, j69, j74, j77, j77hears, j78, j79judges, j120, j120hears, g23, g28, g90, g166,
         g172, g176, g180, gtrans, g78, ix50, ix50judges] }

/-- A vice-president of the Supreme Court, from 19 January 2022. -/
def viceRules : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court."
    basis := [a67, a67decides, a67hears, c109judges, c109revoke, c110quorum, c120, c122, c122report,
       c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report, j11, j28, j29, j69, j74, j77,
       j77hears, j78, j79judges, j120, j120hears, g23, g28, g90, g166, g172, g176, g180, gtrans,
       ix50, ix50judges]
    applies := fun _ l => !l.exceptional &&
      (l.post == .supremeVice || l.post == .militaryVice)
    outcome := fun _ l =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [j69, j79judges]
          appoint :=
            if l.recess then
              .determined [councilVotes, hearsSupremeCommission, .elect stateCouncil]
                [c122, n308, j28, j29, j79judges, g90]
            else
              .determined [councilVotes, hearsSupremeCommission, .elect .legislature]
                [c109judges, j28, j29, j79judges, g90]
          confirm :=
            if l.recess then
              ratified2020
            else
              .determined [] [j79judges]
          term := .determined {} [c150, j74, j78]
          remove :=
            if (l.began == .byAssembly || l.began == .byCouncil) then
              .determined supremeRemovalsBegun
                [a67, a67decides, a67hears, c109revoke, c110quorum, c122, c123, c150, c155, n18,
                 n21, n108, n308, gtrans]
            else
              .determined magistrateDirectorRemovals
                [c109revoke, c110quorum, c122, c123, c150, c155, n18, n21, n108, n308, j11, j28,
                 j77, j77hears, j120, j120hears, g23, g28, g172, g176, g180, g166] }
        [a67, a67decides, a67hears, c109judges, c109revoke, c110quorum, c120, c122, c122report,
         c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report, j11, j28, j29, j69, j74,
         j77, j77hears, j78, j79judges, j120, j120hears, g23, g28, g90, g166, g172, g176, g180,
         gtrans, ix50, ix50judges] }

/-- A vice-president of the Supreme Court, other than the one who heads the military courts, from 1
February 2022. -/
def viceAlone : Exception Local Answer :=
  { name := "supreme-vice-president"
    summary := "The judge is a vice-president of the Supreme Court, not of its military courts."
    basis := [a67, a67decides, a67hears, c109judges, c109revoke, c110quorum, c120, c122, c122report,
       c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report, j11, j28, j29, j69, j74, j77,
       j77hears, j78, j79judges, j120, j120hears, g23, g28, g90, g166, g172, g176, g180, gtrans,
       ix50, ix50judges]
    applies := fun _ l => !l.exceptional && l.post == .supremeVice
    outcome := fun _ l =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [j69, j79judges]
          appoint :=
            if l.recess then
              .determined [councilVotes, hearsSupremeCommission, .elect stateCouncil]
                [c122, n308, j28, j29, j79judges, g90]
            else
              .determined [councilVotes, hearsSupremeCommission, .elect .legislature]
                [c109judges, j28, j29, j79judges, g90]
          confirm :=
            if l.recess then
              ratified2020
            else
              .determined [] [j79judges]
          term := .determined {} [c150, j74, j78]
          remove :=
            if (l.began == .byAssembly || l.began == .byCouncil) then
              .determined supremeRemovalsBegun
                [a67, a67decides, a67hears, c109revoke, c110quorum, c122, c123, c150, c155, n18,
                 n21, n108, n308, gtrans]
            else
              .determined magistrateDirectorRemovals
                [c109revoke, c110quorum, c122, c123, c150, c155, n18, n21, n108, n308, j11, j28,
                 j77, j77hears, j120, j120hears, g23, g28, g172, g176, g180, g166] }
        [a67, a67decides, a67hears, c109judges, c109revoke, c110quorum, c120, c122, c122report,
         c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report, j11, j28, j29, j69, j74,
         j77, j77hears, j78, j79judges, j120, j120hears, g23, g28, g90, g166, g172, g176, g180,
         gtrans, ix50, ix50judges] }

/-- The vice-president who heads the military courts, from 1 February to 12 June 2022. -/
def militaryViceLaw : Exception Local Answer :=
  { name := "military-vice-president"
    summary := "The judge is the vice-president who heads the Dirección de Tribunales Militares."
    basis := [a67, a67decides, a67hears, c109judges, c109revoke, c110quorum, c120, c122, c122report,
       c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report, j28, j29, j69, j79judges,
       g90, gtrans, b23, b61, b62, bspecial, btrans, ix50, ix50judges]
    applies := fun _ l => !l.exceptional && l.post == .militaryVice
    outcome := fun _ l =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [j69, j79judges, b62]
          appoint :=
            if l.recess then
              .determined [councilVotes, hearsSupremeCommission, hearsMinister, .elect stateCouncil]
                [c122, n308, j28, j29, j79judges, g90, b23, b62]
            else
              .determined [councilVotes, hearsSupremeCommission, hearsMinister,
                .elect .legislature]
                [c109judges, j28, j29, j79judges, g90, b23, b62]
          confirm :=
            if l.recess then
              ratified2020
            else
              .determined [] [j79judges]
          term := .determined {} [c150, b61]
          remove :=
            if l.began == .byAssembly || l.began == .byCouncil then
              .determined supremeRemovalsBegun
                [a67, a67decides, a67hears, c109revoke, c110quorum, c122, c123, c150, c155, n18,
                 n21, n108, n308, gtrans]
            else if l.began == .inJanuary then
              .undetermined [januaryRevocation, coordination]
            else
              .undetermined [coordination] }
        [a67, a67decides, a67hears, c109judges, c109revoke, c110quorum, c120, c122, c122report,
         c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report, j28, j29, j69, j79judges,
         g90, gtrans, b23, b61, b62, bspecial, btrans, ix50, ix50judges] }

/-- The vice-president who heads the military courts, from 13 June 2022. -/
def militaryViceRules : Exception Local Answer :=
  { name := "military-vice-president"
    summary := "The judge is the vice-president who heads the Dirección de Tribunales Militares."
    basis := [a67, a67decides, a67hears, c109judges, c109revoke, c110quorum, c120, c122, c122report,
       c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report, j11, j28, j29, j69, j77,
       j77hears, j79judges, j120, j120hears, g23, g28, g90, g180, gtrans, b23, b61, b62, b98, b99,
       btrans, q64, q65, q79, q130, q130asks, q131, ix50, ix50judges]
    applies := fun _ l => !l.exceptional && l.post == .militaryVice
    outcome := fun _ l =>
      .determined
        { nominate :=
            .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [j69, j79judges, b62]
          appoint :=
            if l.recess then
              .determined [councilVotes, hearsSupremeCommission, hearsMinister, .elect stateCouncil]
                [c122, n308, j28, j29, j79judges, g90, b23, b62, q64, q65]
            else
              .determined [councilVotes, hearsSupremeCommission, hearsMinister,
                .elect .legislature]
                [c109judges, j28, j29, j79judges, g90, b23, b62, q64, q65]
          confirm :=
            if l.recess then
              ratified2020
            else
              .determined [] [j79judges]
          term := .determined {} [c150, b61]
          remove :=
            if l.began == .byAssembly || l.began == .byCouncil then
              .determined supremeRemovalsBegun
                [a67, a67decides, a67hears, c109revoke, c110quorum, c122, c123, c150, c155, n18,
                 n21, n108, n308, gtrans]
            else if l.began == .inJanuary then
              .undetermined [januaryRevocation, capacity]
            else
              .undetermined [capacity] }
        [a67, a67decides, a67hears, c109judges, c109revoke, c110quorum, c120, c122, c122report,
         c123, c150, c155, n18, n21, n108, n188, n262, n308, n308report, j11, j28, j29, j69, j77,
         j77hears, j79judges, j120, j120hears, g23, g28, g90, g180, gtrans, b23, b61, b62, b98, b99,
         btrans, q64, q65, q79, q130, q130asks, q131, ix50, ix50judges] }

/-- The President of the Supreme Court, from 19 January 2022. -/
def presidentRules : Exception Local Answer :=
  { name := "supreme-president"
    summary := "The judge is the President of the Supreme Court."
    basis := [a67, a67decides, a67hears, c109, c109revoke, c110quorum, c122only, c125, c128, c150,
       c155, n18, n21, n108, j11, j28, j69, j74, j77, j77hears, j78, j79, j120, j120hears, gtrans]
    applies := fun _ l => !l.exceptional && l.post == .supremePresident
    outcome := fun _ l =>
      .determined
        { nominate := .determined (.only [.actor .headOfState]) [c125, c128, j69, j79]
          appoint := .determined [.elect .legislature] [c109, c122only, j79]
          confirm := .determined [] [c109, j79]
          term := .determined {} [c150, j74, j78]
          remove :=
            if (l.began == .byAssembly || l.began == .byCouncil) then
              .determined [.forCause [hearsPresident, assemblyVotesSince2020],
                .forCause [.initiative [.actor .headOfState], assemblyVotesSince2020]]
                [a67, a67decides, a67hears, c109revoke, c110quorum, c122only, c125, c128, c150,
                 c155, n18, n21, n108, gtrans]
            else
              .undetermined [chiefRemovalByRules] }
        [a67, a67decides, a67hears, c109, c109revoke, c110quorum, c122only, c125, c128, c150, c155,
         n18, n21, n108, j11, j28, j69, j74, j77, j77hears, j78, j79, j120, j120hears, gtrans] }

/-- An exceptional or disaster situation, from 19 January 2022. -/
def exceptionalRules : Exception Local Answer :=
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
def earlierRules : Exception Local Answer :=
  { name := "earlier-revocation"
    summary := "The revocation of the judge began before the Ley No. 140 came into force."
    basis := [a67, a67decides, a67hears, c149law, c150, c155, c182, m44, m60, j68, j74, j78, j80,
       g90, gtrans, g78]
    applies := fun _ l => !l.exceptional && !l.direct &&
      (l.began == .byAssembly || l.began == .byCouncil) &&
      (l.post == .municipal && !l.graduate || l.post == .provincial || l.post == .island)
    outcome := fun _ l =>
      .determined
        { nominate := .determined .application [j68]
          appoint := .determined [boardExamines,
            hearsProvincialCommission, .initiative [.actor provincialCouncil],
              .elect .judicialCouncil]
              [c149law, j68, j80, g90, g78]
          confirm := .determined [] [j80]
          term := .determined {} [c150, j74, j78]
          remove :=
            if l.post == .island then
              .determined islandRemovalsBegun
                [a67, a67decides, a67hears, c150, c155, m44, m60, gtrans]
            else if l.began == .byAssembly then
              .undetermined [assemblyGone]
            else
              .determined provinceRemovalsBegun
                [a67, a67decides, a67hears, c150, c155, c182, gtrans] }
        [a67, a67decides, a67hears, c149law, c150, c155, c182, m44, m60, j68, j74, j78, j80, g90,
         gtrans, g78] }

/-- A graduate whose final exercise the Governing Council counts as the competition, in a municipal
court, from 19 January 2022. -/
def graduateRules : Exception Local Answer :=
  { name := "equated-exercise"
    summary := "The judge is a graduate whose final exercise counts as the competition."
    basis := [a67, a67decides, a67hears, c149law, c150, c155, c182, j11, j28, j29decides, j74,
       j77, j77hears, j78, j80, j120, j120hears, g19, g23, g28, g76, g90, g166, g172, g175, g180,
       gtrans]
    applies := fun _ l => !l.exceptional && !l.direct && l.graduate && l.post == .municipal
    outcome := fun _ l =>
      .determined
        { nominate := .determined .application [g76]
          appoint := .determined [councilVotes, hearsProvincialCommission,
            .initiative [.actor provincialCouncil], .elect .judicialCouncil]
              [c149law, j28, j80, g23, g28, g76, g90]
          confirm := .determined [] [j80]
          term := .determined {} [c150, j74, j78]
          remove :=
            if l.began == .byAssembly then
              .undetermined [assemblyGone]
            else if l.began == .byCouncil then
              .determined provinceRemovalsBegun
                [a67, a67decides, a67hears, c150, c155, c182, gtrans]
            else if l.directs then
              .determined directorRemovals
                [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears, g19, g23, g28,
                 g172, g175, g180, g166]
            else
              .determined judgeRemovals
                [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears, g19, g23, g28,
                 g172, g175, g180] }
        [a67, a67decides, a67hears, c149law, c150, c155, c182, j11, j28, j29decides, j74, j77,
         j77hears, j78, j80, j120, j120hears, g19, g23, g28, g76, g90, g166, g172, g175, g180,
         gtrans] }

/-- A judge who holds a post of direction in a municipal or provincial court other than its head,
and entered by the competition, from 19 January 2022. -/
def directorRules : Exception Local Answer :=
  { name := "post-of-direction"
    summary := "The judge also presides a chamber, a section or a municipal court."
    basis := [c149law, c150, c155, j11, j28, j29decides, j68, j74, j77, j77hears, j78, j80, j120,
       j120hears, g19, g23, g28, g90, g166, g172, g175, g180, g78]
    applies := fun _ l => !l.exceptional && !l.direct && l.directs &&
      !(l.began == .byAssembly || l.began == .byCouncil) &&
      (l.post == .municipal && !l.graduate || l.post == .provincial || l.post == .island)
    outcome := fun _ _ =>
      .determined
        { nominate := .determined .application [j68]
          appoint := .determined [boardExamines,
            hearsProvincialCommission, .initiative [.actor provincialCouncil],
              .elect .judicialCouncil]
              [c149law, j68, j80, g90, g78]
          confirm := .determined [] [j80]
          term := .determined {} [c150, j74, j78]
          remove := .determined directorRemovals
            [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears, g19, g23, g28, g172,
             g175, g180, g166] }
        [c149law, c150, c155, j11, j28, j29decides, j68, j74, j77, j77hears, j78, j80, j120,
         j120hears, g19, g23, g28, g90, g166, g172, g175, g180, g78] }

/-- From 19 to 31 January 2022: the Ley No. 140/2021 with its Reglamento. -/
def underRules : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 1, day := 19 }
        stop := some { year := 2022, month := 1, day := 31 } }
    general :=
      { name := "professional-judge"
        summary := "A judge of a municipal or provincial court who enters by the competition."
        basis := [c149law, c150, c155, j11, j28, j29decides, j68, j74, j77, j77hears, j78, j80,
           j120, j120hears, g19, g23, g28, g90, g172, g175, g180, g78]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [j68]
              appoint := .determined [boardExamines,
                hearsProvincialCommission, .initiative [.actor provincialCouncil],
                .elect .judicialCouncil]
                  [c149law, j68, j80, g90, g78]
              confirm := .determined [] [j80]
              term := .determined {} [c150, j74, j78]
              remove := .determined judgeRemovals
                  [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears, g19, g23, g28,
                   g172, g175, g180] }
            [c149law, c150, c155, j11, j28, j29decides, j68, j74, j77, j77hears, j78, j80, j120,
             j120hears, g19, g23, g28, g90, g172, g175, g180, g78] }
    exceptions := [directRules, graduateRules, earlierRules, headRules, islandHeadRules,
      supremeRules, viceRules, presidentRules, directorRules, exceptionalRules] }

/-- From 1 February to 12 June 2022: the same, with the Ley No. 146/2021 on the military courts. -/
def underMilitaryLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 2, day := 1 }
        stop := some { year := 2022, month := 6, day := 12 } }
    general :=
      { name := "professional-judge"
        summary := "A judge of a municipal or provincial court who enters by the competition."
        basis := [c149law, c150, c155, j11, j28, j29decides, j68, j74, j77, j77hears, j78, j80,
           j120, j120hears, g19, g23, g28, g90, g172, g175, g180, g78]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [j68]
              appoint := .determined [boardExamines,
                hearsProvincialCommission, .initiative [.actor provincialCouncil],
                .elect .judicialCouncil]
                  [c149law, j68, j80, g90, g78]
              confirm := .determined [] [j80]
              term := .determined {} [c150, j74, j78]
              remove := .determined judgeRemovals
                  [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears, g19, g23, g28,
                   g172, g175, g180] }
            [c149law, c150, c155, j11, j28, j29decides, j68, j74, j77, j77hears, j78, j80, j120,
             j120hears, g19, g23, g28, g90, g172, g175, g180, g78] }
    exceptions := [directRules, graduateRules, earlierRules, headRules, islandHeadRules,
      supremeRules, viceAlone, militaryViceLaw, presidentRules, directorRules,
      exceptionalRules] }

/-- From 13 June 2022: the same, with the regulation of the Ley No. 146. -/
def sinceMilitaryRules : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 6, day := 13 } }
    general :=
      { name := "professional-judge"
        summary := "A judge of a municipal or provincial court who enters by the competition."
        basis := [c149law, c150, c155, j11, j28, j29decides, j68, j74, j77, j77hears, j78, j80,
           j120, j120hears, g19, g23, g28, g90, g172, g175, g180, g78]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [j68]
              appoint := .determined [boardExamines,
                hearsProvincialCommission, .initiative [.actor provincialCouncil],
                .elect .judicialCouncil]
                  [c149law, j68, j80, g90, g78]
              confirm := .determined [] [j80]
              term := .determined {} [c150, j74, j78]
              remove := .determined judgeRemovals
                  [c150, c155, j11, j28, j29decides, j77, j77hears, j120, j120hears, g19, g23, g28,
                   g172, g175, g180] }
            [c149law, c150, c155, j11, j28, j29decides, j68, j74, j77, j77hears, j78, j80, j120,
             j120hears, g19, g23, g28, g90, g172, g175, g180, g78] }
    exceptions := [directRules, graduateRules, earlierRules, headRules, islandHeadRules,
      supremeRules, viceAlone, militaryViceRules, presidentRules, directorRules,
      exceptionalRules] }

/-- Cuba's judge selection cell. The standard judge sits in a municipal court and enters by the
competition, while the National Assembly is in session. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1998, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ =>
      { post := .municipal, direct := false, recess := false, exceptional := false,
        began := .current, directs := false, graduate := false }
    versions := [underLaw82, underRegulation, underDecree215, underLaw97, underConstitution,
      underLaw131, withoutElector, underAgreement, sinceLaw140, underRules, underMilitaryLaw,
      sinceMilitaryRules] }

end OWL.World.CU.Cells.GovJudiciaryJudgeSelection
