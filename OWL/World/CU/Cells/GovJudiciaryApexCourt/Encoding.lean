import OWL.World.CU.Cells.GovJudiciaryApexCourt.Local

/-!
# Cuba's apex court: the encoding

The court is the Tribunal Supremo Popular. The National Assembly elects its President, its other
professional judges and its lay judges. Under the Ley No. 82 of 1997 the president of the Consejo
de Estado, who was the head of state until 9 April 2019, proposes the court's President and
Vice-Presidents, and a commission the lay judges. The other professional judges enter by a
competition, and the court's President proposes them; the Sala de lo Militar has a joint proposal
of its own. Whether a judge of a lower court must sit that competition too is left to a person until
31 December 2021. The professional judges have no term, and the lay judges five years. From 10 April
2019 the Constitution gives the proposal of the court's President to the President of the Republic,
and has the Consejo de Estado elect all the other judges between the Assembly's sessions; whether
the Assembly must ratify those elections is left to a person. The Ley No. 131/2019 says by what
majorities both bodies vote, and the Ley 140/2021 replaces the law of 1997.
-/

namespace OWL.World.CU.Cells.GovJudiciaryApexCourt

open OWL OWL.Topics.Gov.Judiciary.ApexCourt.V1

/-- Constitution of 1976, article 74 of the print since 1992: the president of the Consejo de Estado
is the head of state. -/
def k74 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-72"
    version := "1992-07-13", language := "es"
    quote := "El Presidente del Consejo de Estado es jefe de Estado y jefe de Gobierno." }

/-- Constitution of 1976, article 75 m) of the print since 1992: the National Assembly elects the
judges of the court. -/
def k75 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-73"
    version := "1992-07-13", language := "es"
    quote := "elegir al Presidente, a los Vicepresidentes y a los demás Jueces del Tribunal \
      Supremo Popular" }

/-- Constitution of 1976, article 101 of the print since 1992: the Consejo de Defensa Nacional
directs the country in a war or an emergency. -/
def k101 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-101-de-1992"
    version := "1992-07-13", language := "es"
    quote := "se constituye y prepara desde tiempo de paz para dirigir el país en las \
      condiciones de estado de guerra, durante la guerra, la movilización general o el \
      estado de emergencia. La ley regula su organización y funciones." }

/-- Constitution of 1976, article 126 of the print since 1992: who may revoke a judge. -/
def k126 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-129"
    version := "1992-07-13", language := "es"
    quote := "La facultad de revocación de los jueces corresponde al órgano que los elige." }

/-- Reglamento of the National Assembly of 1996, article 47: the Assembly sits with more than half
of all the deputies. -/
def r47 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-47"
    version := "1996-12-27", language := "es"
    quote := "el Presidente declara iniciada la misma si está presente más de la mitad del número \
      total de diputados que la integran" }

/-- Reglamento of the National Assembly of 1996, article 52: its decisions pass by a simple majority
of votes. -/
def r52 : Cite :=
  { source := "CU", provision := "go-1996-o48-reglamento-p758/articulo-52"
    version := "1996-12-27", language := "es"
    quote := "las leyes y acuerdos de la Asamblea Nacional del Poder Popular, salvo cuando se \
      refieren a la reforma de la Constitución, se adoptan por mayoría simple de votos" }

/-- Ley No. 75/1994, article 13: the courts during an exceptional situation. -/
def d13 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-13"
    version := "1995-02-24", language := "es"
    quote := "Los Tribunales y la Fiscalía se organizan y funcionan conforme a lo establecido en \
      la referida legislación especial y según las disposiciones complementarias que, con ese \
      propósitos, adopte el Consejo de Defensa Nacional" }

/-- Ley No. 75/1994, article 25: the highest organ of state power during an exceptional situation.
-/
def d25 : Cite :=
  { source := "CU", provision := "go-1995-o1-ley-75/articulo-25"
    version := "1995-02-24", language := "es"
    quote := "El Consejo de Defensa Nacional durante las situaciones excepcionales es el máximo \
      órgano de poder estatal y político" }

/-- Ley No. 82/1997, article 12: the law on the military courts governs the military judges. -/
def l12 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-12"
    version := "1998-01-01", language := "es"
    quote := "la elección, designación, revocación y responsabilidad de los jueces militares, \
      están determinadas por la Ley de los Tribunales Militares" }

/-- Ley No. 82/1997, article 17: who sits on the court. -/
def l17 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-17"
    version := "1998-01-01", language := "es"
    quote := "El Tribunal Supremo Popular se integra por su Presidente, Vicepresidentes, \
      Presidentes de Sala y demás jueces profesionales y legos" }

/-- Ley No. 82/1997, article 19: the court's Consejo de Gobierno approves the proposals for its
professional judges. -/
def l19approves : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-19"
    version := "1998-01-01", language := "es"
    quote := "evaluar y aprobar las propuestas a la Asamblea Nacional del Poder Popular, para la \
      elección de los jueces profesionales del Tribunal Supremo Popular" }

/-- Ley No. 82/1997, article 19: that council decides the number of judicial posts. -/
def l19posts : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-19"
    version := "1998-01-01", language := "es"
    quote := "decidir las estructuras y plantillas de cargos jurisdiccionales y del personal \
      auxiliar de los Tribunales Populares" }

/-- Ley No. 82/1997, article 20: the court's President proposes once that council has approved, and
jointly with the Minister for the Sala de lo Militar. -/
def l20 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-20"
    version := "1998-01-01", language := "es"
    quote := "las candidaturas para la elección de los jueces profesionales de los Tribunales \
      Populares, una vez aprobadas por el Consejo de Gobierno de ese Tribunal. En el caso de los \
      jueces profesionales y legos de la Sala de lo Militar del Tribunal Supremo, la propuesta se \
      hace conjuntamente con el Ministro de las Fuerzas Armadas Revolucionarias" }

/-- Ley No. 82/1997, article 42: a professional judge has passed the competition. -/
def l42 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-42"
    version := "1998-01-01", language := "es"
    quote := "los candidatos deben además hallarse en la relación de aspirantes aprobados en los \
      ejercicios de oposición que a ese efecto convoque el Consejo de Gobierno del Tribunal \
      Supremo Popular" }

/-- Ley No. 82/1997, article 42.5: what the competition is asked for. -/
def l42entry : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-42"
    version := "1998-01-01", language := "es"
    quote := "Para el ingreso a los Tribunales, como juez profesional" }

/-- Ley No. 82/1997, article 42: the President and Vice-Presidents need no competition. -/
def l42except : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-42"
    version := "1998-01-01", language := "es"
    quote := "Se exceptúan de ello los cargos de Presidente y Vicepresidentes del Tribunal \
      Supremo Popular y de los Tribunales Provinciales Populares" }

/-- Ley No. 82/1997, article 42: the court's President may exceptionally propose candidates without
the competition. -/
def l42direct : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-42"
    version := "1998-01-01", language := "es"
    quote := "el Presidente del Tribunal Supremo Popular podrá proponer candidatos al órgano \
      elector, prescindiendo de los requisitos a que se contraen los apartados 2 y 5 del presente \
      artículo" }

/-- Ley No. 82/1997, article 45: the President and Vice-Presidents. -/
def l45heads : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-45"
    version := "1998-01-01", language := "es"
    quote := "El Presidente y los Vicepresidentes del Tribunal Supremo Popular son elegidos por \
      la Asamblea Nacional del Poder Popular, a propuesta del Presidente del Consejo de Estado" }

/-- Ley No. 82/1997, article 45: the chamber presidents and other professional judges. -/
def l45judges : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-45"
    version := "1998-01-01", language := "es"
    quote := "Los Presidentes y demás jueces profesionales que deben integrar las Salas del \
      Tribunal Supremo Popular, son elegidos por la Asamblea Nacional del Poder Popular, a \
      propuesta del Presidente del Tribunal Supremo Popular" }

/-- Ley No. 82/1997, article 45: the judges of the Sala de lo Militar. -/
def l45military : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-45"
    version := "1998-01-01", language := "es"
    quote := "el Presidente y demás jueces profesionales y legos que deben integrar la Sala de lo \
      Militar del Tribunal Supremo Popular, son elegidos a propuesta conjunta del Ministro de las \
      Fuerzas Armadas Revolucionarias y del Presidente del Tribunal Supremo Popular" }

/-- Ley No. 82/1997, article 48: the assemblies may exceptionally elect judges without the
competition. -/
def l48 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-48"
    version := "1998-01-01", language := "es"
    quote := "excepcionalmente, pueden elegir jueces profesionales a propuesta del Presidente del \
      Tribunal Supremo Popular, prescindiendo de los requisitos a que se contraen los apartados 2 \
      y 5 del artículo 42" }

/-- Ley No. 82/1997, article 49: the lay judges are elected from the candidatures of a commission.
-/
def l49 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-49"
    version := "1998-01-01", language := "es"
    quote := "son elegidos por las respectivas Asambleas del Poder Popular, de las candidaturas \
      que al efecto les presenten las Comisiones de Selección de Candidatos y de Elaboración de \
      Candidaturas de Jueces Legos, en las instancias Nacional, Provincial y Municipal" }

/-- Ley No. 82/1997, article 50: how many lay judges are proposed. -/
def l50 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-50"
    version := "1998-01-01", language := "es"
    quote := "se ajusta a la cifra que cubra las necesidades reales de cada Tribunal, \
      incrementada en un 20 %, el que constituye la reserva de jueces legos del Tribunal de que \
      se trate" }

/-- Ley No. 82/1997, article 52: the professional judges have no term. -/
def l52 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-52"
    version := "1998-01-01", language := "es"
    quote := "Los jueces profesionales titulares y jueces profesionales suplentes permanentes, \
      son elegidos sin sujeción a término de mandato" }

/-- Ley No. 82/1997, article 52: the lay judges serve five years. -/
def l52lay : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-52"
    version := "1998-01-01", language := "es"
    quote := "los legos de todos los Tribunales Populares son elegidos por un período de cinco \
      años" }

/-- Ley No. 82/1997, article 52: a vacancy is filled for what is left of the mandate. -/
def l52vacancy : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-52"
    version := "1998-01-01", language := "es"
    quote := "Las vacantes que ocurran dentro del término del mandato a que se refieren los \
      apartados 2 y 3, son cubiertas sólo por el término que reste del período de mandato" }

/-- Ley No. 82/1997, article 54: what that law calls a promotion. -/
def l54 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-54"
    version := "1998-01-01", language := "es"
    quote := "un juez profesional titular o suplente permanente de los Tribunales de la misma \
      provincia es designado por el Consejo de Gobierno del Tribunal Supremo Popular" }

/-- Ley No. 82/1997, article 56: a demotion is for the judges of the courts of a province. -/
def l56 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-56"
    version := "1998-01-01", language := "es"
    quote := "la designación por el Consejo de Gobierno del Tribunal Supremo Popular, de un juez \
      profesional titular o suplente permanente de los Tribunales Populares de una provincia, \
      para ocupar en esos propios Tribunales" }

/-- Ley No. 82/1997, article 67: a judge is revoked only for a listed cause. -/
def l67causes : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-67"
    version := "1998-01-01", language := "es"
    quote := "Los jueces solamente pueden ser revocados en los casos siguientes" }

/-- Ley No. 82/1997, article 67: who revokes, and who moves it. -/
def l67 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-67"
    version := "1998-01-01", language := "es"
    quote := "La revocación de los jueces puede ser acordada en cualquier momento por el órgano \
      que los eligió, bien por propia iniciativa o a instancia del Presidente del Tribunal \
      Supremo Popular" }

/-- Ley No. 82/1997, article 67: the elector hears the court's President first. -/
def l67hears : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-67"
    version := "1998-01-01", language := "es"
    quote := "El órgano elector, antes de acordar la revocación de algún juez, si procede por \
      propia iniciativa, oye el parecer del Presidente del Tribunal Supremo Popular" }

/-- Ley No. 82/1997, article 74: the disciplinary measures for a professional judge, with no
demotion among them. -/
def l74 : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/articulo-74"
    version := "1998-01-01", language := "es"
    quote := "Al juez profesional que incurra en causal de corrección disciplinaria puede \
      aplicársele alguna de las medidas siguientes" }

/-- Ley No. 82/1997, first special provision: the law applies to the judges of the Sala de lo
Militar in coordination with the Minister. -/
def l1special : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/disposicion-especial-primera"
    version := "1998-01-01", language := "es"
    quote := "debe entenderse que se cumple en coordinación con el Ministro de las Fuerzas \
      Armadas Revolucionarias, dada la condición de militares en servicio activo de dichos jueces" }

/-- Ley No. 82/1997, second final provision: the lay judges elected under the Ley No. 70 of 1990
serve out their mandate. -/
def l2final : Cite :=
  { source := "CU", provision := "go-1997-ex8-ley-82/disposicion-final-segunda"
    version := "1998-01-01", language := "es"
    quote := "se mantienen en el ejercicio de sus funciones judiciales, por el término que les \
      resta por cumplir de ese mandato, según lo establecido al efecto por la precitada Ley" }

/-- Decreto-Ley No. 195/1999, article 5: the commission proposes the lay judges. -/
def e5 : Cite :=
  { source := "CU", provision := "go-1999-o52-decreto-ley-195/articulo-5"
    version := "1999-12-25", language := "es"
    quote := "Los jueces legos son elegidos por la asamblea del Poder Popular del territorio en \
      que vayan a ejercer su función judicial, a propuesta de la Comisión de Selección de \
      Candidatura de jueces legos" }

/-- Decreto-Ley No. 195/1999, article 23: who sets the number of lay judges. -/
def e23 : Cite :=
  { source := "CU", provision := "go-1999-o52-decreto-ley-195/articulo-23"
    version := "1999-12-25", language := "es"
    quote := "La cantidad de jueces legos a que se refiere el apartado anterior será determinada \
      por acuerdo de los consejos de Gobierno del Tribunal Supremo Popular o del Tribunal \
      Provincial Popular, según sea el caso" }

/-- Constitution of 2019, article 109: the National Assembly elects the court's President. -/
def c109president : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "elige al Presidente del Tribunal Supremo Popular, al Fiscal General de la República \
      y al Contralor General de la República" }

/-- Constitution of 2019, article 109: the National Assembly elects the other judges. -/
def c109judges : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "elige a los vicepresidentes y a los magistrados del Tribunal Supremo Popular, así \
      como a los jueces legos de esta instancia" }

/-- Constitution of 2019, article 109: the National Assembly revokes those it elects. -/
def c109revoke : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-109"
    version := "2019-04-10", language := "es"
    quote := "revoca o sustituye a las personas elegidas o designadas por ella" }

/-- Constitution of 2019, article 110: the Assembly decides by a simple majority of votes. -/
def c110 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-110"
    version := "2019-04-10", language := "es"
    quote := "las leyes y acuerdos que emite, salvo las excepciones previstas en la Constitución, \
      se adoptan por mayoría simple de votos" }

/-- Constitution of 2019, article 110: the Assembly sits with more than half of its members. -/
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

/-- Constitution of 2019, article 122: the Consejo de Estado elects and revokes between sessions. -/
def c122 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-122"
    version := "2019-04-10", language := "es"
    quote := "elegir, designar, suspender, revocar o sustituir, entre uno y otro período de \
      sesiones de la Asamblea Nacional del Poder Popular, a quienes deban ocupar los cargos que \
      le corresponde a esta decidir" }

/-- Constitution of 2019, article 122: the Consejo de Estado may only suspend the court's President.
-/
def c122only : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-122"
    version := "2019-04-10", language := "es"
    quote := "Al Presidente del Tribunal Supremo Popular, al Fiscal General de la República, al \
      Contralor General de la República y al Presidente del Consejo Electoral Nacional, solo los \
      puede suspender del ejercicio de sus responsabilidades" }

/-- Constitution, article 122 k), second paragraph: the Consejo de Estado reports to the Assembly on
those it elects or revokes. -/
def c122report : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-122"
    version := "2019-04-10", language := "es"
    quote := "En todos los casos, da cuenta a la Asamblea Nacional del Poder Popular en su \
      sesión más próxima, a los efectos que corresponda" }

/-- Constitution of 2019, article 123: the Consejo de Estado decides by a simple majority of its
members. -/
def c123 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-123"
    version := "2019-04-10", language := "es"
    quote := "Todas las decisiones del Consejo de Estado son adoptadas por el voto favorable de \
      la mayoría simple de sus integrantes" }

/-- Constitution of 2019, article 125: the President of the Republic is the head of state. -/
def c125 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-125"
    version := "2019-04-10", language := "es"
    quote := "El Presidente de la República es el Jefe del Estado" }

/-- Constitution of 2019, article 128: the President of the Republic proposes the election and the
revocation of the court's President. -/
def c128 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-128"
    version := "2019-04-10", language := "es"
    quote := "proponer a la Asamblea Nacional del Poder Popular o al Consejo de Estado, según \
      corresponda, la elección, designación, suspensión, revocación o sustitución en sus \
      funciones del Primer Ministro, del Presidente del Tribunal Supremo Popular" }

/-- Constitution of 2019, article 148: the court is the highest judicial authority. -/
def c148 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-148"
    version := "2019-04-10", language := "es"
    quote := "El Tribunal Supremo Popular ejerce la máxima autoridad judicial y sus decisiones \
      son definitivas" }

/-- Constitution of 2019, article 149: who elects the judges of the court. -/
def c149 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-149"
    version := "2019-04-10", language := "es"
    quote := "Los magistrados y jueces legos del Tribunal Supremo Popular son elegidos por la \
      Asamblea Nacional del Poder Popular o, en su caso, por el Consejo de Estado" }

/-- Constitution of 2019, article 150: no judge leaves without a legal cause. -/
def c150 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-150"
    version := "2019-04-10", language := "es"
    quote := "son inamovibles en su condición mientras no concurran causas legales para el cese o \
      revocación en sus funciones" }

/-- Constitution of 2019, article 155: the organ that elects revokes. -/
def c155 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-155"
    version := "2019-04-10", language := "es"
    quote := "La facultad de revocación de los magistrados y jueces corresponde al órgano que los \
      elige" }

/-- Constitution of 2019, article 218: the Consejo de Defensa Nacional during an exceptional or
disaster situation. -/
def c218 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-218"
    version := "2019-04-10", language := "es"
    quote := "Durante las situaciones excepcionales y de desastre dirige al país y asume las \
      atribuciones que le corresponden a los órganos del Estado, con excepción de la facultad \
      constituyente" }

/-- Ley No. 131/2019, article 21: the Assembly revokes those it elected. -/
def n21 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-21"
    version := "2020-01-16", language := "es"
    quote := "revoca o sustituye a las personas que en su día eligió o designó de conformidad con \
      lo previsto en el artículo precedente" }

/-- Ley No. 131/2019, article 22: the Assembly elects and revokes by a direct and secret vote. -/
def n22 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-22"
    version := "2020-01-16", language := "es"
    quote := "Cuando la Asamblea Nacional del Poder Popular ejerce las atribuciones de elegir o \
      revocar, lo hace mediante votación directa y secreta de los diputados" }

/-- Ley No. 131/2019, article 108: what majority passes a proposal in the Assembly. -/
def n108 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-108"
    version := "2020-01-16", language := "es"
    quote := "se considera aprobada la propuesta si obtiene el cincuenta (50) por ciento más uno \
      (1) de los votos válidos emitidos por los diputados presentes" }

/-- Ley No. 131/2019, article 188.1: the Consejo de Estado submits its agreements to the Assembly's
ratification. -/
def n188 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-188"
    version := "2020-01-16", language := "es"
    quote := "en cada sesión de la Asamblea Nacional somete a la ratificación de esta los \
      decretos-leyes y acuerdos adoptados" }

/-- Ley No. 131/2019, article 236: the Assembly and the Consejo de Estado cease during an
exceptional or disaster situation. -/
def n236 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-236"
    version := "2020-01-16", language := "es"
    quote := "cesan en sus funciones, al decretarse las situaciones excepcionales y de desastres, \
      de conformidad con lo previsto en la Constitución de la República y asume sus funciones el \
      Consejo de Defensa Nacional" }

/-- Ley No. 131/2019, article 262.1: the Consejo de Estado decides by decree-laws and agreements,
and by what majority. -/
def n262 : Cite :=
  { source := "CU", provision := "goc-2020-49-ex6/articulo-262"
    version := "2020-01-16", language := "es"
    quote := "El Consejo de Estado adopta sus decisiones mediante decretos-leyes y acuerdos que \
      se aprueban por el voto favorable de la mayoría simple de sus integrantes." }

/-- Ley No. 131/2019, article 308: the Consejo de Estado elects and revokes the court's other
judges. -/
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

/-- Ley 140/2021, article 24: the courts during an exceptional situation. -/
def t24 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-24"
    version := "2022-01-01", language := "es"
    quote := "Los tribunales, durante las situaciones excepcionales, imparten justicia en \
      correspondencia con la legislación especial dictada al efecto" }

/-- Ley 140/2021, article 24: the courts during a situation of disaster. -/
def t24disaster : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-24"
    version := "2022-01-01", language := "es"
    quote := "En situaciones de desastres, actúan a tenor de la legislación ordinaria, con las \
      adecuaciones que correspondan" }

/-- Ley 140/2021, article 27: who sits on the court. -/
def t27 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-27"
    version := "2022-01-01", language := "es"
    quote := "El Tribunal Supremo Popular se integra por su Presidente, vicepresidentes, \
      presidentes de sala y de las secciones de estas, en su caso, demás magistrados, jueces \
      legos y jueces asistentes" }

/-- Ley 140/2021, article 28: how the court's Consejo de Gobierno decides. -/
def t28 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-28"
    version := "2022-01-01", language := "es"
    quote := "sesiona con la presencia de todos sus integrantes y adopta sus decisiones por \
      mayoría simple de votos" }

/-- Ley 140/2021, article 29: that council approves the number of posts. -/
def t29posts : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-29"
    version := "2022-01-01", language := "es"
    quote := "determinar la integración de las estructuras judiciales y de apoyo, y aprobar las \
      plantillas de los tribunales" }

/-- Ley 140/2021, article 29: that council approves the proposals for every other magistrate. -/
def t29approves : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-29"
    version := "2022-01-01", language := "es"
    quote := "evaluar y aprobar las propuestas para la elección de los vicepresidentes, \
      presidentes de sala o sección y magistrados del Tribunal Supremo Popular a presentar ante \
      la Asamblea Nacional del Poder Popular o el Consejo de Estado" }

/-- Ley 140/2021, article 32: the court's President proposes their election and revocation. -/
def t32 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-32"
    version := "2022-01-01", language := "es"
    quote := "las candidaturas para la elección de los vicepresidentes, presidentes de sala o \
      sección y magistrados del Tribunal Supremo Popular, una vez aprobadas por el Consejo de \
      Gobierno de ese órgano, y la revocación, cuando corresponda" }

/-- Ley 140/2021, article 35: the Consejo de Gobierno sets the number of judges in each chamber. -/
def t35 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-35"
    version := "2022-01-01", language := "es"
    quote := "Las salas de justicia se integran por su presidente, magistrados, jueces legos, \
      jueces asistentes, en su caso, y secretarios judiciales, en el número que se determine por \
      el Consejo de Gobierno del Tribunal Supremo Popular" }

/-- Ley 140/2021, article 58: a disciplinary proceeding and one of revocation are named apart. -/
def t58 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-58"
    version := "2022-01-01", language := "es"
    quote := "recibir las garantías del debido proceso al ser sometido a procedimiento \
      disciplinario o de revocación" }

/-- Ley 140/2021, article 68: entry and promotion start from the results of a competition. -/
def t68 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-68"
    version := "2022-01-01", language := "es"
    quote := "Los procedimientos para el ingreso en la carrera judicial, los traslados y las \
      promociones se inician, como regla, a partir de los resultados obtenidos en los concursos \
      de oposición y de mérito convocados por el Consejo de Gobierno del Tribunal Supremo Popular" }

/-- Ley 140/2021, article 68: the Consejo de Gobierno may exceptionally approve an entry without it.
-/
def t68direct : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-68"
    version := "2022-01-01", language := "es"
    quote := "el Consejo de Gobierno del Tribunal Supremo Popular puede aprobar ingresos, \
      traslados y promociones, sin convocar los ejercicios a que se refiere el apartado anterior" }

/-- Ley 140/2021, article 69: the President and Vice-Presidents need no competition. -/
def t69 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-69"
    version := "2022-01-01", language := "es"
    quote := "Se exceptúan los cargos de presidente y vicepresidentes del Tribunal Supremo \
      Popular" }

/-- Ley 140/2021, article 77: the Consejo de Gobierno may promote a revocation for a marked loss of
capacity. -/
def t77 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-77"
    version := "2022-01-01", language := "es"
    quote := "Promover su revocación o revocarlo, según corresponda, una vez agotadas las \
      posibilidades de preparación" }

/-- Ley 140/2021, article 77: the trade union is heard first. -/
def t77hears : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-77"
    version := "2022-01-01", language := "es"
    quote := "Antes de proceder en la forma que determina el apartado anterior, se escucha el \
      criterio de la organización sindical" }

/-- Ley 140/2021, article 78: the magistrates have no term. -/
def t78 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-78"
    version := "2022-01-01", language := "es"
    quote := "Los magistrados y jueces profesionales se eligen sin sujeción a término de mandato" }

/-- Ley 140/2021, article 79: the court's President. -/
def t79president : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-79"
    version := "2022-01-01", language := "es"
    quote := "El Presidente del Tribunal Supremo Popular es elegido por la Asamblea Nacional del \
      Poder Popular, a propuesta del Presidente de la República" }

/-- Ley 140/2021, article 79: the other magistrates. -/
def t79judges : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-79"
    version := "2022-01-01", language := "es"
    quote := "Los vicepresidentes, presidentes de salas o secciones y magistrados del Tribunal \
      Supremo Popular se eligen por la Asamblea Nacional del Poder Popular o el Consejo de \
      Estado, en su caso, a propuesta del Presidente del Tribunal Supremo Popular" }

/-- Ley 140/2021, article 79: those who hold the offices of direction are magistrates. -/
def t79magistrate : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-79"
    version := "2022-01-01", language := "es"
    quote := "La elección en los cargos de dirección judicial a que se refieren los apartados \
      anteriores comporta la condición de magistrado" }

/-- Ley 140/2021, article 105: the court's President opens the disciplinary file. -/
def t105 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-105"
    version := "2022-01-01", language := "es"
    quote := "Por el Presidente del Tribunal Supremo Popular, cuando los inculpados sean \
      presidentes de salas, secciones o magistrados de este órgano" }

/-- Ley 140/2021, article 111: a definitive demotion moves a magistrate to a lower post or court. -/
def t111 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-111"
    version := "2022-01-01", language := "es"
    quote := "Se considera democión definitiva la medida disciplinaria dispuesta por el Consejo \
      de Gobierno del Tribunal Supremo Popular que implica el movimiento de un magistrado o juez \
      profesional para un cargo de inferior jerarquía al que venía desempeñando o en un tribunal \
      de inferior instancia o categoría" }

/-- Ley 140/2021, article 110: a demotion needs a grave fault. -/
def t110 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-110"
    version := "2022-01-01", language := "es"
    quote := "La democión procede ante infracciones de la disciplina calificadas como graves o \
      muy graves" }

/-- Ley 140/2021, article 112: the elector is heard before a definitive demotion. -/
def t112 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-112"
    version := "2022-01-01", language := "es"
    quote := "Si procede de oficio, escucha previamente el parecer de la Asamblea Nacional del \
      Poder Popular o el Consejo de Estado" }

/-- Ley 140/2021, article 120: the causes to revoke a magistrate. -/
def t120causes : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-120"
    version := "2022-01-01", language := "es"
    quote := "Los magistrados y jueces profesionales pueden ser revocados por" }

/-- Ley 140/2021, article 120: who revokes a magistrate, and who moves it. -/
def t120 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-120"
    version := "2022-01-01", language := "es"
    quote := "La revocación de los magistrados y jueces profesionales puede ser acordada en \
      cualquier momento por el órgano que los eligió, por iniciativa propia o a instancia del \
      Presidente del Tribunal Supremo Popular" }

/-- Ley 140/2021, article 120: the elector hears the court's President first. -/
def t120hears : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-120"
    version := "2022-01-01", language := "es"
    quote := "Si procede por iniciativa propia, escucha el parecer del Presidente del Tribunal \
      Supremo Popular, antes de acordar la revocación" }

/-- Ley 140/2021, article 121: the disciplinary power is kept apart from a revocation. -/
def t121 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-121"
    version := "2022-01-01", language := "es"
    quote := "La solicitud para tramitar la revocación suspende el plazo para el ejercicio de la \
      potestad disciplinaria, el que se reanuda una vez concluido el proceso revocatorio" }

/-- Ley 140/2021, article 126: who elects the lay judges. -/
def t126 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-126"
    version := "2022-01-01", language := "es"
    quote := "Los jueces legos del Tribunal Supremo Popular son elegidos por la Asamblea Nacional \
      del Poder Popular o por el Consejo de Estado, en su caso" }

/-- Ley 140/2021, article 127: the lay judges are elected for five years. -/
def t127 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-127"
    version := "2022-01-01", language := "es"
    quote := "Los jueces legos son electos por las asambleas correspondientes para un mandato de \
      cinco años" }

/-- Ley 140/2021, article 128: commissions draw up the candidatures of the lay judges. -/
def t128 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-128"
    version := "2022-01-01", language := "es"
    quote := "disponen la creación de las comisiones de candidaturas nacional y municipales, \
      respectivamente, para que elaboren y les presenten los proyectos de candidaturas de los \
      jueces legos del Tribunal Supremo Popular" }

/-- Ley 140/2021, article 142: the court's President asks for the revocation of a lay judge. -/
def t142 : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-142"
    version := "2022-01-01", language := "es"
    quote := "La revocación se solicita por el Presidente del Tribunal Supremo Popular al órgano \
      elector" }

/-- Ley 140/2021, article 142: an assembly may revoke a lay judge on its own motion. -/
def t142own : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/articulo-142"
    version := "2022-01-01", language := "es"
    quote := "pueden revocar, de oficio y por las causas que esta Ley establece, a los jueces \
      legos que hayan elegido; en tal caso, se escucha el parecer del Presidente del Tribunal \
      Supremo Popular" }

/-- Ley 140/2021, second transitional provision: proceedings and moves of judges begun before 1
January 2022. -/
def t2transitional : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/disposicion-transitoria-segunda"
    version := "2022-01-01", language := "es"
    quote := "Los procedimientos disciplinarios y los movimientos de jueces iniciados con \
      anterioridad a la entrada en vigor de esta Ley continúan tramitándose conforme a la ley a \
      cuyo amparo comenzaron hasta su culminación" }

/-- Ley 140/2021, third transitional provision: the lay judges in office on 1 January 2022. -/
def t3transitional : Cite :=
  { source := "CU", provision := "goc-2021-1070-o137/disposicion-transitoria-tercera"
    version := "2022-01-01", language := "es"
    quote := "se consideran electos a todos los efectos legales y sus mandatos se tienen por \
      prorrogados hasta que se elijan los que deban sustituirlos" }

/-- How many lay judges the court has, before the Decreto-Ley No. 195/1999. -/
def layNumber : Blocker :=
  .human l50 "necesidades reales de cada Tribunal"
    "How many lay judges the court has. Article 50.6 of the Ley No. 82 fits the number proposed \
    to the real needs of each court, with a reserve of a fifth more, and does not say who works \
    it out. On one reading the commission that draws up the candidature does. On the other the \
    court's Consejo de Gobierno does, since article 19.1 p) has it decide the number of judicial \
    posts."

/-- The term of a lay judge elected to a vacancy, which the tenure cannot write as a number. -/
def remainder : Blocker :=
  .fact "how much of the five-year mandate was left when the lay judge was elected to the vacancy, \
    which is the whole term that article 52.4 of the Ley No. 82 gives"

/-- The lay judges elected under the law before that of 1997, which the mirror does not hold. -/
def lawOf1990 : Blocker :=
  .gap "the Ley No. 70 of 12 July 1990, Ley de los Tribunales Populares, which the Ley No. 82 \
    repeals: who proposed the lay judges elected under it, and how long the mandate was that the \
    second final provision of the Ley No. 82 lets them serve out, and which the text mirror does \
    not hold"

/-- How a judge of the Sala de lo Militar is removed under the Ley No. 82. -/
def militaryRemoval : Blocker :=
  .human l1special "en coordinación con el Ministro de las Fuerzas Armadas Revolucionarias"
    "What part the Minister of the Revolutionary Armed Forces has in the removal of a judge of \
    the Sala de lo Militar. Article 67 has the elector revoke, on its own motion or at the \
    instance of the court's President, and names no rule for these judges, so the first special \
    provision has it carried out in coordination with the Minister. That can be read as the \
    Minister's agreement, without which the removal does not go on, or as an opinion that is \
    heard and does not bind."

/-- The law on the military courts, which the mirror does not hold. -/
def militaryLaw : Blocker :=
  .gap "the Ley de los Tribunales Militares, to which article 12.3 of the Ley No. 82 leaves the \
    election, designation and revocation of the military judges: whether it reaches the judges of \
    the Sala de lo Militar of the Tribunal Supremo Popular, and how it has them removed, and \
    which the text mirror does not hold"

/-- Who proposes the Vice-Presidents between the Constitution of 2019 and the Ley 140/2021. -/
def viceProposer : Blocker :=
  .human l45heads "a propuesta del Presidente del Consejo de Estado"
    "Who proposes the Vice-Presidents of the court. The Ley No. 82 was not yet repealed, and has \
    the president of the Consejo de Estado propose them. But it was written before the \
    Constitution of 2019, which has the President of the Republic propose the court's President \
    (article 128 f) and says nothing of who proposes the Vice-Presidents. On one reading the \
    words of the law still hold, and the council's president is the one of article 121, who \
    presides over the Assembly. On the other, the proposal passed to the President of the \
    Republic, with that of the court's President: until 9 April 2019 the council's president was \
    the head of state, by article 74 of the Constitution of 1976, and since then the President of \
    the Republic is, by article 125."

/-- Whether a judge who already sits in a lower court needs the competition, under the Ley No. 82.
-/
def sittingJudge : Blocker :=
  .human l42entry "el ingreso a los Tribunales, como juez profesional"
    "Whether a professional judge who already sits in a lower court must pass the competition to \
    be elected to this court. Article 42.5 of the Ley No. 82 asks for it of those who enter the \
    courts as professional judges. On one reading every election to this court is such an entry, \
    since the article excepts only the presidents and vice-presidents that it names: the judge \
    sits the competition, the court's Consejo de Gobierno approves, the proposal follows and the \
    elector elects. On the other the judge entered the courts long before, so whoever may propose \
    names them without an examination. Articles 54 and 55 have promotions follow a competition \
    too, but only those within the courts of one province, which that council designates. Article \
    19.1 w) speaks of competitions for entries or promotions, and does not say which need one."

/-- Whether the Assembly must ratify what the Consejo de Estado elects between sessions, on the
Constitution alone. -/
def ratification : Blocker :=
  .human c120 "se someten a la ratificación de la Asamblea Nacional"
    "Whether the National Assembly must ratify, at its next session, the election of a judge of \
    the court by the Consejo de Estado. Article 120 of the Constitution submits to that \
    ratification the agreements that the Consejo de Estado adopts. On one reading the election is \
    such an agreement. On the other it stands by itself, since articles 122 k) and 149 give the \
    Consejo de Estado the power to elect, and of these very elections article 122 k) says that it \
    reports to the Assembly, «a los efectos que corresponda»."

/-- Whether the Assembly must ratify what the Consejo de Estado elects between sessions, since the
Ley No. 131/2019. -/
def ratificationSince2020 : Blocker :=
  .human n188 "somete a la ratificación de esta los decretos-leyes y acuerdos adoptados"
    "Whether the National Assembly must ratify, at its next session, the election of a judge of \
    the court by the Consejo de Estado. Article 120 of the Constitution and article 188.1 of the \
    Ley No. 131/2019 submit to that ratification the agreements that the Consejo de Estado \
    adopts, and article 262.1 of that law has it adopt all its decisions by decree-laws and \
    agreements. On one reading the election is one of them. On the other it stands by itself: of \
    these very elections article 122 k) of the Constitution and article 308.5 of the law say only \
    that the Consejo de Estado reports to the Assembly, «a los efectos que corresponda», while \
    article 258 f) says so in words where a designation by that council is subject to \
    ratification."

/-- The bench during an exceptional situation, until the Constitution of 2019. -/
def situation : Blocker :=
  .human d13 "conforme a lo establecido en la referida legislación especial"
    "Whether the Consejo de Defensa Nacional elects and removes the judges of the court during an \
    exceptional situation, on whose proposal, and how the bench is made up. The special \
    legislation and what that council adopts then set how the courts are organised and work, and \
    article 25 makes it the highest organ of state power. But neither article names the election \
    of judges: it can be read as a part of the organisation, or as left with those whom the Ley \
    No. 82 names. Article 101 of the Constitution of 1976 has that council direct the country in \
    a war, a general mobilization or an emergency, and leaves its functions to the law."

/-- The same, under the Constitution of 2019. -/
def situation2019 : Blocker :=
  .human c218 "asume las atribuciones que le corresponden a los órganos del Estado"
    "Whether the Consejo de Defensa Nacional elects and removes the judges of the court during an \
    exceptional or disaster situation, on whose proposal, and how the bench is made up. To elect \
    and revoke them is a power of the National Assembly and the Consejo de Estado, and the \
    Consejo de Defensa Nacional takes on the powers of the organs of the State, all but the \
    constituent one. But article 149 names the Assembly and the Consejo de Estado alone, so the \
    election can also be read to wait until the situation ends."

/-- The same, since the Ley No. 131/2019. -/
def situation2020 : Blocker :=
  .human n236 "asume sus funciones el Consejo de Defensa Nacional"
    "Whether the Consejo de Defensa Nacional elects and removes the judges of the court during an \
    exceptional or disaster situation, on whose proposal, and how the bench is made up. The \
    National Assembly and the Consejo de Estado cease their functions, and the Consejo de Defensa \
    Nacional takes them on. But article 149 of the Constitution names the Assembly and the \
    Consejo de Estado alone, so the election can also be read to wait until the situation ends."

/-- The same, since the Ley 140/2021. -/
def situation2022 : Blocker :=
  .human n236 "asume sus funciones el Consejo de Defensa Nacional"
    "Whether the Consejo de Defensa Nacional elects and removes the judges of the court during an \
    exceptional or disaster situation, on whose proposal, and how the bench is made up. The \
    National Assembly and the Consejo de Estado cease their functions in both, and the Consejo de \
    Defensa Nacional takes them on. But article 149 of the Constitution names the Assembly and \
    the Consejo de Estado alone, so the election can also be read to wait until the situation \
    ends. For a situation of disaster, article 24.2 of the Ley 140 has the courts act under the \
    ordinary legislation, with the adaptations that fit, which supports the reading that the \
    ordinary electors remain. For an exceptional situation, article 24.1 sends the courts to \
    special legislation."

/-- The special legislation that the mirror does not hold, until the Constitution of 2019. -/
def specialRules : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De la \
    Defensa Nacional, has the Consejo de Estado approve, and the special legislation for the \
    courts that article 13 of that law refers to, so far as each was in force from 1 January 1998 \
    to 9 April 2019: whether they say who proposes, elects and removes the judges of the court \
    during such a situation, and which the text mirror does not hold"

/-- The special legislation that the mirror does not hold, since the Constitution of 2019. -/
def specialRules2019 : Blocker :=
  .gap "the Reglamento del Consejo de Defensa Nacional, which article 27 of the Ley No. 75, De la \
    Defensa Nacional, has the Consejo de Estado approve, the special legislation for the courts \
    that article 13 of that law refers to, and the laws on the exceptional situations and on the \
    situations of disaster that articles 222 and 223 of the Constitution call for, so far as each \
    is in force on or after 10 April 2019 and is not the Ley No. 75: whether they say who \
    proposes, elects and removes the judges of the court during such a situation, and which the \
    text mirror does not hold"

/-- More than half of the votes cast: a simple majority of votes. -/
def halfOfVotes : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }

/-- More than half of the valid votes, as the Ley No. 131/2019 counts a majority in the Assembly. -/
def halfOfValid : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }

/-- More than half of all the members. -/
def halfOfMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- All the members. -/
def everyMember : VoteThreshold :=
  { share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }

/-- The Assembly votes to revoke, by a simple majority of the votes, with its quorum. -/
def assemblyVote : Step := .vote .legislature [halfOfVotes] [halfOfMembers]

/-- The Assembly votes to revoke, by the majority of the Ley No. 131/2019 and with its quorum. -/
def assemblyVote2020 : Step := .vote .legislature [halfOfValid] [halfOfMembers]

/-- The Consejo de Estado votes to revoke, by more than half of its members. -/
def councilVote : Step := .vote (.other "Consejo de Estado") [halfOfMembers]

/-- The court's Consejo de Gobierno decides, with all its members present. -/
def courtVote : Step := .vote .judicialCouncil [halfOfVotes] [everyMember]

/-- The President of the Republic proposes. -/
def presidentMoves : Step := .initiative [.actor .headOfState]

/-- The court's President proposes a candidate, or asks for a revocation. -/
def chiefMoves : Step := .initiative [.actor (.other "Presidente del Tribunal Supremo Popular")]

/-- The court's Consejo de Gobierno promotes the revocation. -/
def courtMoves : Step := .initiative [.actor .judicialCouncil]

/-- The elector hears the court's President, whose opinion does not bind. -/
def chiefHeard : Step := .consultation (.other "Presidente del Tribunal Supremo Popular")

/-- The trade union is heard. -/
def unionHeard : Step := .consultation (.other "organización sindical")

/-- The ways to remove the court's President from 10 April 2019. -/
def presidentRemovals2019 : List Removal :=
  [.forCause [presidentMoves, assemblyVote], .forCause [chiefHeard, assemblyVote]]

/-- The same, since the Ley No. 131/2019 says how the Assembly votes. -/
def presidentRemovals2020 : List Removal :=
  [.forCause [presidentMoves, assemblyVote2020], .forCause [chiefHeard, assemblyVote2020]]

/-- The ways to remove the court's President since the Ley 140/2021. -/
def presidentRemovals2022 : List Removal :=
  [.forCause [presidentMoves, assemblyVote2020], .forCause [chiefHeard, assemblyVote2020],
   .forCause [unionHeard, courtMoves, assemblyVote2020]]

/-- The ways to remove a lay judge since the Ley 140/2021. -/
def layRemovals2022 : List Removal :=
  [.forCause [chiefMoves, assemblyVote2020],
   .forCause [chiefHeard, assemblyVote2020], .forCause [chiefMoves, councilVote]]

/-- The ways to remove a judge, the court's President among them, until 9 April 2019. -/
def removals1998 : List Removal :=
  [.forCause [chiefMoves, assemblyVote], .forCause [chiefHeard, assemblyVote]]

/-- The ways to remove a judge, the court's President apart, from 10 April 2019. -/
def removals2019 : List Removal :=
  [.forCause [chiefMoves, assemblyVote], .forCause [chiefHeard, assemblyVote],
   .forCause [chiefMoves, councilVote], .forCause [chiefHeard, councilVote]]

/-- The same, since the Ley No. 131/2019 says how each body votes. -/
def removals2020 : List Removal :=
  [.forCause [chiefMoves, assemblyVote2020],
   .forCause [chiefHeard, assemblyVote2020],
   .forCause [chiefMoves, councilVote], .forCause [chiefHeard, councilVote]]

/-- The ways to remove a Vice-President since the Ley 140/2021. -/
def viceRemovals2022 : List Removal :=
  [.forCause [chiefMoves, assemblyVote2020],
   .forCause [chiefHeard, assemblyVote2020],
   .forCause [chiefMoves, councilVote], .forCause [chiefHeard, councilVote],
   .forCause [unionHeard, courtMoves, assemblyVote2020],
   .forCause [unionHeard, courtMoves, councilVote]]

/-- The ways to remove a chamber or section president or another magistrate since the Ley 140/2021:
those for a Vice-President, and the definitive demotion. -/
def judgeRemovals2022 : List Removal :=
  [.forCause [chiefMoves, assemblyVote2020],
   .forCause [chiefHeard, assemblyVote2020],
   .forCause [chiefMoves, councilVote], .forCause [chiefHeard, councilVote],
   .forCause [unionHeard, courtMoves, assemblyVote2020],
   .forCause [unionHeard, courtMoves, councilVote],
   .forCause [chiefMoves, .consultation .legislature, courtVote],
   .forCause [chiefMoves, .consultation (.other "Consejo de Estado"), courtVote]]

/-- The commission that draws up the candidature of the lay judges, under the Ley No. 82. -/
def commission : Nomination :=
  .only [.actor (.other "Comisión Nacional de Selección de Candidatos y de Elaboración de \
    Candidaturas de Jueces Legos")]

/-- The Minister and the court's President, in one joint proposal. -/
def jointly : Nomination :=
  .only [.actor (.other "Ministro de las Fuerzas Armadas Revolucionarias y Presidente del \
    Tribunal Supremo Popular, en propuesta conjunta")]

/-- The Minister and the court's President propose a candidate in one joint proposal. -/
def jointMoves : Step :=
  .initiative [.actor (.other "Ministro de las Fuerzas Armadas Revolucionarias y Presidente del \
    Tribunal Supremo Popular, en propuesta conjunta")]

/-- The steps from the competition to the election by the Assembly, under the Ley No. 82. -/
def competitionSteps1998 : List Step :=
  [.examination .judicialCouncil, .decision .judicialCouncil, chiefMoves,
   .elect .legislature]

/-- The same, with the Consejo de Estado as elector. -/
def competitionSteps1998ByCouncil : List Step :=
  [.examination .judicialCouncil, .decision .judicialCouncil, chiefMoves,
   .elect (.other "Consejo de Estado")]

/-- The same steps for the Sala de lo Militar, with the joint proposal and the Assembly. -/
def jointSteps1998 : List Step :=
  [.examination .judicialCouncil, .decision .judicialCouncil, jointMoves,
   .elect .legislature]

/-- The same, with the Consejo de Estado as elector. -/
def jointSteps1998ByCouncil : List Step :=
  [.examination .judicialCouncil, .decision .judicialCouncil, jointMoves,
   .elect (.other "Consejo de Estado")]

/-- The steps from the competition to the election by the Assembly, under the Ley 140/2021. -/
def competitionSteps2022 : List Step :=
  [.examination .judicialCouncil, courtVote, chiefMoves,
   .elect .legislature]

/-- The same, with the Consejo de Estado as elector. -/
def competitionSteps2022ByCouncil : List Step :=
  [.examination .judicialCouncil, courtVote, chiefMoves,
   .elect (.other "Consejo de Estado")]

/-- The term of a lay judge under the Ley No. 82, by how the seat came to be filled. -/
def layTerm1998 : Lay → Outcome Tenure
  | .ordinary => .determined { term := some { count := 5, unit := .year } } [l52lay]
  | .vacancy => .undetermined [remainder]
  | .heldOver => .undetermined [lawOf1990]

/-- Who proposed a lay judge under the Ley No. 82, by how the seat came to be filled. -/
def layProposer1998 : Lay → Outcome Nomination
  | .ordinary => .determined commission [l49]
  | .vacancy => .determined commission [l49]
  | .heldOver => .undetermined [lawOf1990]

/-- The same, for a lay judge of the Sala de lo Militar. -/
def militaryLayProposer1998 : Lay → Outcome Nomination
  | .ordinary => .determined jointly [l45military, l20]
  | .vacancy => .determined jointly [l45military, l20]
  | .heldOver => .undetermined [lawOf1990]

/-- The term of a lay judge under the Ley 140/2021, by how the seat came to be filled. -/
def layTerm2022 : Lay → Outcome Tenure
  | .ordinary => .determined { term := some { count := 5, unit := .year } } [t127]
  | .vacancy => .determined { term := some { count := 5, unit := .year } } [t127]
  | .heldOver => .undetermined
      [.fact "the day on which the lay judges who replace those in office on 1 January 2022 are \
        elected, until which the third transitional provision of the Ley 140/2021 prolongs their \
        mandates"]

/-- The court's President, until 9 April 2019. -/
def president1998 : Route :=
  { seats := .determined (.exactly 1) [l17]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [l45heads, k74, l42except]
        appoint := .determined [.elect .legislature] [l45heads, k75]
        confirm := .determined [] [l45heads]
        term := .determined {} [l52]
        remove := .determined removals1998 [l67causes, l67, l67hears, k126, r52, r47] } }

/-- The Vice-Presidents, until 9 April 2019. -/
def vice1998 : Route :=
  { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [l45heads, k74, l42except]
        appoint := .determined [.elect .legislature] [l45heads, k75]
        confirm := .determined [] [l45heads]
        term := .determined {} [l52]
        remove := .determined removals1998 [l67causes, l67, l67hears, k126, r52, r47] } }

/-- The chamber presidents and the other professional judges, until 9 April 2019. -/
def judges1998 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [l42direct, l45judges, l48, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined .application [l42]
          appoint := if l.entry == .direct then
                .determined [.decision .judicialCouncil, .elect .legislature]
                [l42direct, l45judges, l48, k75, l19approves, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined competitionSteps1998 [l42, l45judges, k75, l19approves, l20]
          confirm := .determined [] [l45judges]
          term := .determined {} [l52]
          remove := .determined removals1998 [l67causes, l67, l67hears, k126, r52, r47] } }

/-- The president and the other professional judges of the Sala de lo Militar, until 9 April 2019.
-/
def military1998 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined jointly [l42direct, l45military, l48, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined .application [l42]
          appoint := if l.entry == .direct then
                .determined [.decision .judicialCouncil, .elect .legislature]
                [l42direct, l45judges, l45military, l48, k75, l19approves, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined jointSteps1998
                [l42, l45judges, l45military, k75, l19approves, l20]
          confirm := .determined [] [l45military]
          term := .determined {} [l52]
          remove := .undetermined [militaryRemoval, militaryLaw] } }

/-- The lay judges, until 24 December 1999. -/
def lay1998 : Local → Route :=
  fun l =>
    { seats := .undetermined [layNumber]
      appointment :=
        { nominate := layProposer1998 l.lay
          appoint := .determined [.elect .legislature] [l49, k75]
          confirm := .determined [] [l49]
          term := layTerm1998 l.lay
          remove := .determined removals1998 [l67causes, l67, l67hears, k126, r52, r47] } }

/-- The lay judges of the Sala de lo Militar, until 24 December 1999. -/
def militaryLay1998 : Local → Route :=
  fun l =>
    { seats := .undetermined [layNumber]
      appointment :=
        { nominate := militaryLayProposer1998 l.lay
          appoint := .determined [.elect .legislature] [l45judges, l45military, k75]
          confirm := .determined [] [l45military]
          term := layTerm1998 l.lay
          remove := .undetermined [militaryRemoval, militaryLaw] } }

/-- The lay judges, from 25 December 1999 to 9 April 2019. -/
def lay1999 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := layProposer1998 l.lay
          appoint := .determined [.elect .legislature] [l49, k75]
          confirm := .determined [] [l49]
          term := layTerm1998 l.lay
          remove := .determined removals1998 [l67causes, l67, l67hears, k126, r52, r47] } }

/-- The lay judges of the Sala de lo Militar, from 25 December 1999 to 9 April 2019. -/
def militaryLay1999 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := militaryLayProposer1998 l.lay
          appoint := .determined [.elect .legislature] [l45judges, l45military, k75]
          confirm := .determined [] [l45military]
          term := layTerm1998 l.lay
          remove := .undetermined [militaryRemoval, militaryLaw] } }

/-- The court's President, from 10 April 2019 to 15 January 2020. -/
def president2019 : Route :=
  { seats := .determined (.exactly 1) [l17]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [c128, c125]
        appoint := .determined [.elect .legislature] [c109president, c122only]
        confirm := .determined [] [c109president]
        term := .determined {} [l52]
        remove := .determined presidentRemovals2019
            [c109revoke, c150, c155, c128, c122only, l67causes, l67, l67hears, c110,
             c110quorum] } }

/-- The Vice-Presidents elected by the Assembly, from 10 April 2019 to 15 January 2020. -/
def vice2019 : Route :=
  { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
    appointment :=
      { nominate := .undetermined [viceProposer]
        appoint := .determined [.elect .legislature] [c109judges, c149]
        confirm := .determined [] [c149]
        term := .determined {} [l52]
        remove := .determined removals2019
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, c110, c110quorum] } }

/-- The chamber presidents and the other professional judges elected by the Assembly, from 10 April
2019 to 15 January 2020. -/
def judges2019 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [l42direct, l45judges, l48, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined .application [l42]
          appoint := if l.entry == .direct then
                .determined [.decision .judicialCouncil, .elect .legislature]
                [c109judges, c149, l42direct, l48, l19approves, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined competitionSteps1998
                [c109judges, c149, l42, l45judges, l19approves, l20]
          confirm := .determined [] [c149]
          term := .determined {} [l52]
          remove := .determined removals2019
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, c110, c110quorum] } }

/-- The professional judges of the Sala de lo Militar elected by the Assembly, from 10 April 2019 to
15 January 2020. -/
def military2019 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined jointly [l42direct, l45military, l48, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined .application [l42]
          appoint := if l.entry == .direct then
                .determined [.decision .judicialCouncil, .elect .legislature]
                [c109judges, c149, l42direct, l48, l19approves, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined jointSteps1998
                [c109judges, c149, l42, l45military, l19approves, l20]
          confirm := .determined [] [c149]
          term := .determined {} [l52]
          remove := .undetermined [militaryRemoval, militaryLaw] } }

/-- The lay judges elected by the Assembly, from 10 April 2019 to 15 January 2020. -/
def lay2019 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := layProposer1998 l.lay
          appoint := .determined [.elect .legislature] [c109judges, c149]
          confirm := .determined [] [c149]
          term := layTerm1998 l.lay
          remove := .determined removals2019
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, c110, c110quorum] } }

/-- The lay judges of the Sala de lo Militar elected by the Assembly, from 10 April 2019 to 15
January 2020. -/
def militaryLay2019 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := militaryLayProposer1998 l.lay
          appoint := .determined [.elect .legislature] [c109judges, c149]
          confirm := .determined [] [c149]
          term := layTerm1998 l.lay
          remove := .undetermined [militaryRemoval, militaryLaw] } }

/-- The Vice-Presidents elected by the Consejo de Estado, from 10 April 2019 to 15 January 2020. -/
def viceByCouncil2019 : Route :=
  { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
    appointment :=
      { nominate := .undetermined [viceProposer]
        appoint := .determined [.elect (.other "Consejo de Estado")] [c122, c149]
        confirm := .undetermined [ratification]
        term := .determined {} [l52]
        remove := .determined removals2019
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, c110, c110quorum] } }

/-- The chamber presidents and the other professional judges elected by the Consejo de Estado, from
10 April 2019 to 15 January 2020. -/
def judgesByCouncil2019 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [l42direct, l45judges, l48, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined .application [l42]
          appoint := if l.entry == .direct then
                .determined [.decision .judicialCouncil, .elect (.other "Consejo de Estado")]
                [c122, c149, l42direct, l48, l19approves, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined competitionSteps1998ByCouncil
                [c122, c149, l42, l45judges, l19approves, l20]
          confirm := .undetermined [ratification]
          term := .determined {} [l52]
          remove := .determined removals2019
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, c110, c110quorum] } }

/-- The professional judges of the Sala de lo Militar elected by the Consejo de Estado, from 10
April 2019 to 15 January 2020. -/
def militaryByCouncil2019 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined jointly [l42direct, l45military, l48, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined .application [l42]
          appoint := if l.entry == .direct then
                .determined [.decision .judicialCouncil, .elect (.other "Consejo de Estado")]
                [c122, c149, l42direct, l48, l19approves, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined jointSteps1998ByCouncil
                [c122, c149, l42, l45military, l19approves, l20]
          confirm := .undetermined [ratification]
          term := .determined {} [l52]
          remove := .undetermined [militaryRemoval, militaryLaw] } }

/-- The lay judges elected by the Consejo de Estado, from 10 April 2019 to 15 January 2020. -/
def layByCouncil2019 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := layProposer1998 l.lay
          appoint := .determined [.elect (.other "Consejo de Estado")] [c122, c149]
          confirm := .undetermined [ratification]
          term := layTerm1998 l.lay
          remove := .determined removals2019
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, c110, c110quorum] } }

/-- The lay judges of the Sala de lo Militar elected by the Consejo de Estado, from 10 April 2019 to
15 January 2020. -/
def militaryLayByCouncil2019 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := militaryLayProposer1998 l.lay
          appoint := .determined [.elect (.other "Consejo de Estado")] [c122, c149]
          confirm := .undetermined [ratification]
          term := layTerm1998 l.lay
          remove := .undetermined [militaryRemoval, militaryLaw] } }

/-- The court's President, from 16 January 2020 to 31 December 2021. -/
def president2020 : Route :=
  { seats := .determined (.exactly 1) [l17]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState]) [c128, c125]
        appoint := .determined [.elect .legislature] [c109president, c122only, n22]
        confirm := .determined [] [c109president]
        term := .determined {} [l52]
        remove := .determined presidentRemovals2020
            [c109revoke, c150, c155, c128, c122only, l67causes, l67, l67hears, n21, n22,
             n108, c110quorum] } }

/-- The Vice-Presidents elected by the Assembly, from 16 January 2020 to 31 December 2021. -/
def vice2020 : Route :=
  { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
    appointment :=
      { nominate := .undetermined [viceProposer]
        appoint := .determined [.elect .legislature] [c109judges, c149, n22]
        confirm := .determined [] [c149]
        term := .determined {} [l52]
        remove := .determined removals2020
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21, n22,
             n108, c110quorum] } }

/-- The chamber presidents and the other professional judges elected by the Assembly, from 16
January 2020 to 31 December 2021. -/
def judges2020 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [l42direct, l45judges, l48, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined .application [l42]
          appoint := if l.entry == .direct then
                .determined [.decision .judicialCouncil, .elect .legislature]
                [c109judges, c149, n22, l42direct, l48, l19approves, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined competitionSteps1998
                [c109judges, c149, n22, l42, l45judges, l19approves, l20]
          confirm := .determined [] [c149]
          term := .determined {} [l52]
          remove := .determined removals2020
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21, n22,
             n108, c110quorum] } }

/-- The professional judges of the Sala de lo Militar elected by the Assembly, from 16 January 2020
to 31 December 2021. -/
def military2020 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined jointly [l42direct, l45military, l48, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined .application [l42]
          appoint := if l.entry == .direct then
                .determined [.decision .judicialCouncil, .elect .legislature]
                [c109judges, c149, n22, l42direct, l48, l19approves, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined jointSteps1998
                [c109judges, c149, n22, l42, l45military, l19approves, l20]
          confirm := .determined [] [c149]
          term := .determined {} [l52]
          remove := .undetermined [militaryRemoval, militaryLaw] } }

/-- The lay judges elected by the Assembly, from 16 January 2020 to 31 December 2021. -/
def lay2020 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := layProposer1998 l.lay
          appoint := .determined [.elect .legislature] [c109judges, c149, n22]
          confirm := .determined [] [c149]
          term := layTerm1998 l.lay
          remove := .determined removals2020
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21, n22,
             n108, c110quorum] } }

/-- The lay judges of the Sala de lo Militar elected by the Assembly, from 16 January 2020 to 31
December 2021. -/
def militaryLay2020 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := militaryLayProposer1998 l.lay
          appoint := .determined [.elect .legislature] [c109judges, c149, n22]
          confirm := .determined [] [c149]
          term := layTerm1998 l.lay
          remove := .undetermined [militaryRemoval, militaryLaw] } }

/-- The Vice-Presidents elected by the Consejo de Estado, from 16 January 2020 to 31 December 2021.
-/
def viceByCouncil2020 : Route :=
  { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
    appointment :=
      { nominate := .undetermined [viceProposer]
        appoint := .determined [.elect (.other "Consejo de Estado")] [c122, c149, n308]
        confirm := .undetermined [ratificationSince2020]
        term := .determined {} [l52]
        remove := .determined removals2020
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21, n22,
             n108, c110quorum] } }

/-- The chamber presidents and the other professional judges elected by the Consejo de Estado, from
16 January 2020 to 31 December 2021. -/
def judgesByCouncil2020 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [l42direct, l45judges, l48, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined .application [l42]
          appoint := if l.entry == .direct then
                .determined [.decision .judicialCouncil, .elect (.other "Consejo de Estado")]
                [c122, c149, n308, l42direct, l48, l19approves, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined competitionSteps1998ByCouncil
                [c122, c149, n308, l42, l45judges, l19approves, l20]
          confirm := .undetermined [ratificationSince2020]
          term := .determined {} [l52]
          remove := .determined removals2020
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21, n22,
             n108, c110quorum] } }

/-- The professional judges of the Sala de lo Militar elected by the Consejo de Estado, from 16
January 2020 to 31 December 2021. -/
def militaryByCouncil2020 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined jointly [l42direct, l45military, l48, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined .application [l42]
          appoint := if l.entry == .direct then
                .determined [.decision .judicialCouncil, .elect (.other "Consejo de Estado")]
                [c122, c149, n308, l42direct, l48, l19approves, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge]
              else
                .determined jointSteps1998ByCouncil
                [c122, c149, n308, l42, l45military, l19approves, l20]
          confirm := .undetermined [ratificationSince2020]
          term := .determined {} [l52]
          remove := .undetermined [militaryRemoval, militaryLaw] } }

/-- The lay judges elected by the Consejo de Estado, from 16 January 2020 to 31 December 2021. -/
def layByCouncil2020 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := layProposer1998 l.lay
          appoint := .determined [.elect (.other "Consejo de Estado")] [c122, c149, n308]
          confirm := .undetermined [ratificationSince2020]
          term := layTerm1998 l.lay
          remove := .determined removals2020
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21, n22,
             n108, c110quorum] } }

/-- The lay judges of the Sala de lo Militar elected by the Consejo de Estado, from 16 January 2020
to 31 December 2021. -/
def militaryLayByCouncil2020 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := militaryLayProposer1998 l.lay
          appoint := .determined [.elect (.other "Consejo de Estado")] [c122, c149, n308]
          confirm := .undetermined [ratificationSince2020]
          term := layTerm1998 l.lay
          remove := .undetermined [militaryRemoval, militaryLaw] } }

/-- The court's President, since 1 January 2022. -/
def president2022 : Route :=
  { seats := .determined (.exactly 1) [t27]
    appointment :=
      { nominate := .determined (.only [.actor .headOfState])
            [t79president, c128, c125, t69]
        appoint := .determined [.elect .legislature]
            [t79president, c109president, c122only, n22]
        confirm := .determined [] [t79president]
        term := .determined {} [t78, t79magistrate]
        remove := .determined presidentRemovals2022
            [c109revoke, c150, c155, c128, c122only, t79magistrate, t120causes, t120, t120hears,
             t77, t77hears, n21, n22, n108, c110quorum] } }

/-- The Vice-Presidents elected by the Assembly, since 1 January 2022. -/
def vice2022 : Route :=
  { seats := .delegated (.body .judicialCouncil) [t29posts, t27]
    appointment :=
      { nominate := .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
            [t79judges, t32, t69]
        appoint := .determined [courtVote, .elect .legislature]
            [t79judges, c109judges, c149, n22, t29approves, t28]
        confirm := .determined [] [t79judges]
        term := .determined {} [t78, t79magistrate]
        remove := .determined viceRemovals2022
            [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77, t77hears,
             n21, n22, n108, c110quorum, n308, n262] } }

/-- The chamber and section presidents and the other magistrates elected by the Assembly, since 1
January 2022. -/
def judges2022 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t35, t29posts]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [t68direct, t79judges, t32]
              else
                .determined .application [t68, t69]
          appoint := if l.entry == .direct then
                .determined [courtVote, .elect .legislature]
                [t79judges, c109judges, c149, n22, t68direct, t29approves, t28]
              else
                .determined competitionSteps2022
                [t79judges, c109judges, c149, n22, t68, t69, t32, t29approves, t28]
          confirm := .determined [] [t79judges]
          term := .determined {} [t78]
          remove := .determined judgeRemovals2022
            [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77, t77hears,
             n21, n22, n108, c110quorum, n308, n262, t105, t110, t111, t112, t28] } }

/-- The chamber and section presidents and the other magistrates elected by the Assembly, in a
disciplinary proceeding begun before 1 January 2022. -/
def judgesProceeding : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t35, t29posts]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [t68direct, t79judges, t32]
              else
                .determined .application [t68, t69]
          appoint := if l.entry == .direct then
                .determined [courtVote, .elect .legislature]
                [t79judges, c109judges, c149, n22, t68direct, t29approves, t28]
              else
                .determined competitionSteps2022
                [t79judges, c109judges, c149, n22, t68, t69, t32, t29approves, t28]
          confirm := .determined [] [t79judges]
          term := .determined {} [t78]
          remove := .determined viceRemovals2022
            [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77, t77hears,
             n21, n22, n108, c110quorum, n308, n262, t2transitional, t121, t58, l74, l56] } }

/-- The lay judges elected by the Assembly, since 1 January 2022. -/
def lay2022 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t35, t29posts]
      appointment :=
        { nominate := .determined (.only [.actor (.other "Comisión Nacional de Candidatura")])
            [t128]
          appoint := .determined [.elect .legislature] [t126, c109judges, c149, n22]
          confirm := .determined [] [t126]
          term := layTerm2022 l.lay
          remove := .determined layRemovals2022
            [t142, t142own, t120causes, c109revoke, c122, c123, c150, c155, n21, n22, n108,
             c110quorum, n308, n262] } }

/-- The Vice-Presidents elected by the Consejo de Estado, since 1 January 2022. -/
def viceByCouncil2022 : Route :=
  { seats := .delegated (.body .judicialCouncil) [t29posts, t27]
    appointment :=
      { nominate := .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
            [t79judges, t32, t69]
        appoint := .determined [courtVote, .elect (.other "Consejo de Estado")]
            [t79judges, c122, c149, n308, t29approves, t28]
        confirm := .undetermined [ratificationSince2020]
        term := .determined {} [t78, t79magistrate]
        remove := .determined viceRemovals2022
            [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77, t77hears,
             n21, n22, n108, c110quorum, n308, n262] } }

/-- The chamber and section presidents and the other magistrates elected by the Consejo de Estado,
since 1 January 2022. -/
def judgesByCouncil2022 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t35, t29posts]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [t68direct, t79judges, t32]
              else
                .determined .application [t68, t69]
          appoint := if l.entry == .direct then
                .determined [courtVote, .elect (.other "Consejo de Estado")]
                [t79judges, c122, c149, n308, t68direct, t29approves, t28]
              else
                .determined competitionSteps2022ByCouncil
                [t79judges, c122, c149, n308, t68, t69, t32, t29approves, t28]
          confirm := .undetermined [ratificationSince2020]
          term := .determined {} [t78]
          remove := .determined judgeRemovals2022
            [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77, t77hears,
             n21, n22, n108, c110quorum, n308, n262, t105, t110, t111, t112, t28] } }

/-- The chamber and section presidents and the other magistrates elected by the Consejo de Estado,
in a disciplinary proceeding begun before 1 January 2022. -/
def judgesProceedingByCouncil : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t35, t29posts]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [t68direct, t79judges, t32]
              else
                .determined .application [t68, t69]
          appoint := if l.entry == .direct then
                .determined [courtVote, .elect (.other "Consejo de Estado")]
                [t79judges, c122, c149, n308, t68direct, t29approves, t28]
              else
                .determined competitionSteps2022ByCouncil
                [t79judges, c122, c149, n308, t68, t69, t32, t29approves, t28]
          confirm := .undetermined [ratificationSince2020]
          term := .determined {} [t78]
          remove := .determined viceRemovals2022
            [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77, t77hears,
             n21, n22, n108, c110quorum, n308, n262, t2transitional, t121, t58, l74, l56] } }

/-- The lay judges elected by the Consejo de Estado, since 1 January 2022. -/
def layByCouncil2022 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t35, t29posts]
      appointment :=
        { nominate := .determined (.only [.actor (.other "Comisión Nacional de Candidatura")])
            [t128]
          appoint := .determined [.elect (.other "Consejo de Estado")]
            [t126, c122, c149, n308]
          confirm := .undetermined [ratificationSince2020]
          term := layTerm2022 l.lay
          remove := .determined layRemovals2022
            [t142, t142own, t120causes, c109revoke, c122, c123, c150, c155, n21, n22, n108,
             c110quorum, n308, n262] } }

/-- The bench, until 24 December 1999. -/
def bench1998 : Local → List Route :=
  fun l =>
    [president1998, vice1998, judges1998 l, military1998 l, lay1998 l, militaryLay1998 l]

/-- The bench, from 25 December 1999 to 9 April 2019. -/
def bench1999 : Local → List Route :=
  fun l =>
    [president1998, vice1998, judges1998 l, military1998 l, lay1999 l, militaryLay1999 l]

/-- The bench from 10 April 2019 to 15 January 2020, with the Assembly electing. -/
def bench2019 : Local → List Route :=
  fun l =>
    [president2019, vice2019, judges2019 l, military2019 l, lay2019 l, militaryLay2019 l]

/-- The bench from 10 April 2019 to 15 January 2020, with the Consejo de Estado electing all but the
court's President. -/
def benchByCouncil2019 : Local → List Route :=
  fun l =>
    [president2019, viceByCouncil2019, judgesByCouncil2019 l, militaryByCouncil2019 l,
     layByCouncil2019 l, militaryLayByCouncil2019 l]

/-- The bench from 16 January 2020 to 31 December 2021, with the Assembly electing. -/
def bench2020 : Local → List Route :=
  fun l =>
    [president2020, vice2020, judges2020 l, military2020 l, lay2020 l, militaryLay2020 l]

/-- The bench from 16 January 2020 to 31 December 2021, with the Consejo de Estado electing all but
the court's President. -/
def benchByCouncil2020 : Local → List Route :=
  fun l =>
    [president2020, viceByCouncil2020, judgesByCouncil2020 l, militaryByCouncil2020 l,
     layByCouncil2020 l, militaryLayByCouncil2020 l]

/-- The bench since 1 January 2022, with the Assembly electing. -/
def bench2022 : Local → List Route :=
  fun l =>
    [president2022, vice2022, judges2022 l, lay2022 l]

/-- The bench in a disciplinary proceeding begun before 1 January 2022, with the Assembly electing.
-/
def benchProceeding : Local → List Route :=
  fun l =>
    [president2022, vice2022, judgesProceeding l, lay2022 l]

/-- The bench since 1 January 2022, with the Consejo de Estado electing all but the court's
President. -/
def benchByCouncil2022 : Local → List Route :=
  fun l =>
    [president2022, viceByCouncil2022, judgesByCouncil2022 l, layByCouncil2022 l]

/-- The bench in a disciplinary proceeding begun before 1 January 2022, with the Consejo de Estado
electing all but the court's President. -/
def benchProceedingByCouncil : Local → List Route :=
  fun l =>
    [president2022, viceByCouncil2022, judgesProceedingByCouncil l, layByCouncil2022 l]

/-- A lay judge elected to a vacancy, until 24 December 1999. -/
def vacancy1998 : Exception Local Answer :=
  { name := "lay-vacancy"
    summary := "A lay judge is elected to a vacancy, for what is left of the mandate."
    basis := [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes,
       l67, r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74,
       k75, k126]
    applies := fun _ l => l.lay == .vacancy && !(l.elector == .exceptional)
      && l.entry == .competition
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1998 l)
            [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
             r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74,
             k75, k126] }
        [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
         r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74,
         k75, k126] }

/-- A lay judge elected under the Ley No. 70 of 1990, until 24 December 1999. -/
def heldOver1998 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge elected under the law of 1990 serves out that mandate."
    basis := [l2final, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
       r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75,
       k126]
    applies := fun _ l => l.lay == .heldOver && !(l.elector == .exceptional)
      && l.entry == .competition
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1998 l)
            [l2final, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
             r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74,
             k75, k126] }
        [l2final, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47,
         r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75,
         k126] }

/-- A lay judge elected to a vacancy, from 25 December 1999 to 9 April 2019. -/
def vacancy1999 : Exception Local Answer :=
  { name := "lay-vacancy"
    summary := "A lay judge is elected to a vacancy, for what is left of the mandate."
    basis := [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes,
       l67, r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5,
       e23, k74, k75, k126]
    applies := fun _ l => l.lay == .vacancy && !(l.elector == .exceptional)
      && l.entry == .competition
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1999 l)
            [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
             r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5,
             e23, k74, k75, k126] }
        [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
         r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23,
         k74, k75, k126] }

/-- A lay judge elected under the Ley No. 70 of 1990, from 25 December 1999 to 9 April 2019. -/
def heldOver1999 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge elected under the law of 1990 serves out that mandate."
    basis := [l2final, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
       r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23,
       k74, k75, k126]
    applies := fun _ l => l.lay == .heldOver && !(l.elector == .exceptional)
      && l.entry == .competition
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1999 l)
            [l2final, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
             r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5,
             e23, k74, k75, k126] }
        [l2final, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47,
         r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74,
         k75, k126] }

/-- The Consejo de Estado elects between sessions, from 10 April 2019 to 15 January 2020. -/
def council2019 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elects all but the President, between sessions."
    basis := [l42direct, l48, l52vacancy, l2final, l42, l12, l1special, c109president,
       c109judges, c109revoke, c110, c110quorum, c122, c122only, c123, c125, c128, c148, c149,
       c150, c155, l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52,
       l52lay, l67causes, l67, l67hears, e23, l42entry, l54, c120, c122report]
    applies := fun _ l => l.elector == .council
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchByCouncil2019 l)
            [l42direct, l48, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
             c109revoke, c110, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150,
             c155, l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52,
             l52lay, l67causes, l67, l67hears, e23, l42entry, l54, c120, c122report] }
        [l42direct, l48, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
         c109revoke, c110, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155,
         l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
         l67causes, l67, l67hears, e23, l42entry, l54, c120, c122report] }

/-- A lay judge elected to a vacancy, from 10 April 2019 to 15 January 2020. -/
def vacancy2019 : Exception Local Answer :=
  { name := "lay-vacancy"
    summary := "A lay judge is elected to a vacancy, for what is left of the mandate."
    basis := [l52vacancy, l42, l12, l1special, c109president, c109judges, c109revoke, c110,
       c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves,
       l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
       l67hears, e23]
    applies := fun _ l => l.lay == .vacancy && l.elector == .assembly && l.entry == .competition
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2019 l)
            [l52vacancy, l42, l12, l1special, c109president, c109judges, c109revoke, c110,
             c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17,
             l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
             l67causes, l67, l67hears, e23] }
        [l52vacancy, l42, l12, l1special, c109president, c109judges, c109revoke, c110, c110quorum,
         c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts,
         l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23] }

/-- A lay judge elected under the Ley No. 70 of 1990, from 10 April 2019 to 15 January 2020. -/
def heldOver2019 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge elected under the law of 1990 serves out that mandate."
    basis := [l2final, l42, l12, l1special, c109president, c109judges, c109revoke, c110,
       c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves,
       l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
       l67hears, e23]
    applies := fun _ l => l.lay == .heldOver && l.elector == .assembly && l.entry == .competition
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2019 l)
            [l2final, l42, l12, l1special, c109president, c109judges, c109revoke, c110,
             c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17,
             l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
             l67causes, l67, l67hears, e23] }
        [l2final, l42, l12, l1special, c109president, c109judges, c109revoke, c110, c110quorum,
         c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts,
         l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23] }

/-- The Consejo de Estado elects between sessions, from 16 January 2020 to 31 December 2021. -/
def council2020 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elects all but the President, between sessions."
    basis := [l42direct, l48, l52vacancy, l2final, l42, l12, l1special, c109president,
       c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150,
       c155, l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
       l67causes, l67, l67hears, e23, n21, n22, n108, n262, n308, l42entry, l54, c120,
       c122report, n188, n308report]
    applies := fun _ l => l.elector == .council
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchByCouncil2020 l)
            [l42direct, l48, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
             c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155,
             l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
             l67causes, l67, l67hears, e23, n21, n22, n108, n262, n308, l42entry, l54, c120,
             c122report, n188, n308report] }
        [l42direct, l48, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
         c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17,
         l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
         l67causes, l67, l67hears, e23, n21, n22, n108, n262, n308, l42entry, l54, c120,
         c122report, n188, n308report] }

/-- A lay judge elected to a vacancy, from 16 January 2020 to 31 December 2021. -/
def vacancy2020 : Exception Local Answer :=
  { name := "lay-vacancy"
    summary := "A lay judge is elected to a vacancy, for what is left of the mandate."
    basis := [l52vacancy, l42, l12, l1special, c109president, c109judges, c109revoke,
       c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves,
       l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
       l67hears, e23, n21, n22, n108, n262, n308]
    applies := fun _ l => l.lay == .vacancy && l.elector == .assembly && l.entry == .competition
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2020 l)
            [l52vacancy, l42, l12, l1special, c109president, c109judges, c109revoke, c110quorum,
             c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts,
             l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears,
             e23, n21, n22, n108, n262, n308] }
        [l52vacancy, l42, l12, l1special, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
         l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, n21,
         n22, n108, n262, n308] }

/-- A lay judge elected under the Ley No. 70 of 1990, from 16 January 2020 to 31 December 2021. -/
def heldOver2020 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge elected under the law of 1990 serves out that mandate."
    basis := [l2final, l42, l12, l1special, c109president, c109judges, c109revoke, c110quorum,
       c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
       l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, n21,
       n22, n108, n262, n308]
    applies := fun _ l => l.lay == .heldOver && l.elector == .assembly && l.entry == .competition
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2020 l)
            [l2final, l42, l12, l1special, c109president, c109judges, c109revoke, c110quorum,
             c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts,
             l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears,
             e23, n21, n22, n108, n262, n308] }
        [l2final, l42, l12, l1special, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
         l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, n21,
         n22, n108, n262, n308] }

/-- The Consejo de Estado elects between sessions, since 1 January 2022. -/
def council2022 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elects all but the President, between sessions."
    basis := [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
       c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
       t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
       t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
       t142, t142own, c120, c122report, n188, n308report]
    applies := fun _ l => l.elector == .council && l.began == .current
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchByCouncil2022 l)
            [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
             t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32,
             t35, t78, t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126,
             t127, t128, t142, t142own, c120, c122report, n188, n308report] }
        [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
         t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35,
         t78, t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
         t128, t142, t142own, c120, c122report, n188, n308report] }

/-- A disciplinary proceeding begun before 1 January 2022, which can end in no demotion. -/
def proceeding2022 : Exception Local Answer :=
  { name := "earlier-proceeding"
    summary := "A disciplinary proceeding begun before the Ley 140 can end in no demotion."
    basis := [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president,
       c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150,
       c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111,
       t112, t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate,
       t120causes, t120, t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188,
       n308report]
    applies := fun _ l => l.began == .proceeding && !(l.elector == .exceptional)
    outcome := fun _ l =>
      .determined
        { routes := .determined (if l.elector == .council then benchProceedingByCouncil l
            else benchProceeding l)
            [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president,
             c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149,
             c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105,
             t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president, t79judges,
             t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own, c120,
             c122report, n188, n308report] }
        [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president,
         c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150,
         c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111,
         t112, t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate,
         t120causes, t120, t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188,
         n308report] }

/-- A professional judge chosen without the competition, in the version of 1998. -/
def direct1998 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [l42direct, l48, l52vacancy, l2final, l17, l45heads, l45judges, l45military, l49,
       l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
       l67hears, l42, l42except, k74, k75, k126]
    applies := fun _ l => l.entry == .direct && !(l.elector == .exceptional)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1998 l)
            [l42direct, l48, l52vacancy, l2final, l17, l45heads, l45judges, l45military, l49,
             l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
             l67hears, l42, l42except, k74, k75, k126] }
        [l42direct, l48, l52vacancy, l2final, l17, l45heads, l45judges, l45military, l49, l52,
         l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears,
         l42, l42except, k74, k75, k126] }

/-- A professional judge of a lower court is elected to this one, in the version of 1998. -/
def sitting1998 : Exception Local Answer :=
  { name := "sitting-judge"
    summary := "The judge elected already sits in a lower court."
    basis := [l42entry, l54, l52vacancy, l2final, l17, l45heads, l45judges, l45military, l49,
       l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
       l67hears, l42, l42except, k74, k75, k126]
    applies := fun _ l => l.entry == .sitting && !(l.elector == .exceptional)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1998 l)
            [l42entry, l54, l52vacancy, l2final, l17, l45heads, l45judges, l45military, l49, l52,
             l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
             l67hears, l42, l42except, k74, k75, k126] }
        [l42entry, l54, l52vacancy, l2final, l17, l45heads, l45judges, l45military, l49, l52,
         l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears,
         l42, l42except, k74, k75, k126] }

/-- A professional judge chosen without the competition, in the version of 1999. -/
def direct1999 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [l42direct, l48, l52vacancy, l2final, l17, l45heads, l45judges, l45military, l49,
       l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
       l67hears, l42, l42except, e5, e23, k74, k75, k126]
    applies := fun _ l => l.entry == .direct && !(l.elector == .exceptional)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1999 l)
            [l42direct, l48, l52vacancy, l2final, l17, l45heads, l45judges, l45military, l49,
             l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
             l67hears, l42, l42except, e5, e23, k74, k75, k126] }
        [l42direct, l48, l52vacancy, l2final, l17, l45heads, l45judges, l45military, l49, l52,
         l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears,
         l42, l42except, e5, e23, k74, k75, k126] }

/-- A professional judge of a lower court is elected to this one, in the version of 1999. -/
def sitting1999 : Exception Local Answer :=
  { name := "sitting-judge"
    summary := "The judge elected already sits in a lower court."
    basis := [l42entry, l54, l52vacancy, l2final, l17, l45heads, l45judges, l45military, l49,
       l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
       l67hears, l42, l42except, e5, e23, k74, k75, k126]
    applies := fun _ l => l.entry == .sitting && !(l.elector == .exceptional)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1999 l)
            [l42entry, l54, l52vacancy, l2final, l17, l45heads, l45judges, l45military, l49, l52,
             l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
             l67hears, l42, l42except, e5, e23, k74, k75, k126] }
        [l42entry, l54, l52vacancy, l2final, l17, l45heads, l45judges, l45military, l49, l52,
         l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears,
         l42, l42except, e5, e23, k74, k75, k126] }

/-- A professional judge chosen without the competition, in the version of 2019. -/
def direct2019 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [l42direct, l48, l52vacancy, l2final, l42, l12, l1special, c109president,
       c109judges, c109revoke, c110, c110quorum, c122, c122only, c123, c125, c128, c148, c149,
       c150, c155, l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52,
       l52lay, l67causes, l67, l67hears, e23]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2019 l)
            [l42direct, l48, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
             c109revoke, c110, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150,
             c155, l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52,
             l52lay, l67causes, l67, l67hears, e23] }
        [l42direct, l48, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
         c109revoke, c110, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155,
         l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
         l67causes, l67, l67hears, e23] }

/-- A professional judge of a lower court is elected to this one, in the version of 2019. -/
def sitting2019 : Exception Local Answer :=
  { name := "sitting-judge"
    summary := "The judge elected already sits in a lower court."
    basis := [l42entry, l54, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
       c109revoke, c110, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155,
       l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
       l67causes, l67, l67hears, e23]
    applies := fun _ l => l.entry == .sitting && l.elector == .assembly
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2019 l)
            [l42entry, l54, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
             c109revoke, c110, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150,
             c155, l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52,
             l52lay, l67causes, l67, l67hears, e23] }
        [l42entry, l54, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
         c109revoke, c110, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155,
         l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
         l67causes, l67, l67hears, e23] }

/-- A professional judge chosen without the competition, in the version of 2020. -/
def direct2020 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [l42direct, l48, l52vacancy, l2final, l42, l12, l1special, c109president,
       c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150,
       c155, l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
       l67causes, l67, l67hears, e23, n21, n22, n108, n262, n308]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2020 l)
            [l42direct, l48, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
             c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155,
             l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
             l67causes, l67, l67hears, e23, n21, n22, n108, n262, n308] }
        [l42direct, l48, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
         c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17,
         l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
         l67causes, l67, l67hears, e23, n21, n22, n108, n262, n308] }

/-- A professional judge of a lower court is elected to this one, in the version of 2020. -/
def sitting2020 : Exception Local Answer :=
  { name := "sitting-judge"
    summary := "The judge elected already sits in a lower court."
    basis := [l42entry, l54, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
       c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17,
       l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes,
       l67, l67hears, e23, n21, n22, n108, n262, n308]
    applies := fun _ l => l.entry == .sitting && l.elector == .assembly
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2020 l)
            [l42entry, l54, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
             c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155,
             l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
             l67causes, l67, l67hears, e23, n21, n22, n108, n262, n308] }
        [l42entry, l54, l52vacancy, l2final, l42, l12, l1special, c109president, c109judges,
         c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17,
         l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
         l67causes, l67, l67hears, e23, n21, n22, n108, n262, n308] }

/-- A magistrate chosen without the competition, since 1 January 2022. -/
def direct2022 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum,
       c122, c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
       t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
       t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
       t142, t142own]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly && l.began == .current
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2022 l)
            [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
             t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32,
             t35, t78, t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126,
             t127, t128, t142, t142own] }
        [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
         t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
         t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
         t142, t142own] }

/-- A lay judge in office on 1 January 2022, whose mandate is prolonged. -/
def heldOver2022 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge in office on 1 January 2022 stays until replaced."
    basis := [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only,
       c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69,
       t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
       t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own]
    applies := fun _ l => l.lay == .heldOver && l.elector == .assembly
      && !(l.entry == .direct) && l.began == .current
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2022 l)
            [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only,
             c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68,
             t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
             t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
             t128, t142, t142own] }
        [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123,
         c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
         t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
         t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own] }

/-- An exceptional situation, until 9 April 2019. -/
def exceptional1998 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional situation of the Ley de la Defensa Nacional has been declared."
    basis := [d13, d25, k101, l17, l45heads, l45judges, l49]
    applies := fun _ l => l.elector == .exceptional
    outcome := fun _ _ =>
      .determined
        { routes := .undetermined [situation, specialRules] }
        [d13, d25, k101, l17, l45heads, l45judges, l49] }

/-- An exceptional or disaster situation, from 10 April 2019 to 15 January 2020. -/
def exceptional2019 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c149, c218, d13]
    applies := fun _ l => l.elector == .exceptional
    outcome := fun _ _ =>
      .determined
        { routes := .undetermined [situation2019, specialRules2019] }
        [c149, c218, d13] }

/-- An exceptional or disaster situation, from 16 January 2020 to 31 December 2021. -/
def exceptional2020 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c149, c218, n236, d13]
    applies := fun _ l => l.elector == .exceptional
    outcome := fun _ _ =>
      .determined
        { routes := .undetermined [situation2020, specialRules2019] }
        [c149, c218, n236, d13] }

/-- An exceptional or disaster situation, since 1 January 2022. -/
def exceptional2022 : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c149, c218, n236, t24, t24disaster, d13]
    applies := fun _ l => l.elector == .exceptional
    outcome := fun _ _ =>
      .determined
        { routes := .undetermined [situation2022, specialRules2019] }
        [c149, c218, n236, t24, t24disaster, d13] }

/-- From 1 January 1998 to 24 December 1999: the Ley No. 82/1997. -/
def underLaw82 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1998, month := 1, day := 1 }
        stop := some { year := 1999, month := 12, day := 24 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47,
           r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75,
           k126]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench1998 l)
                [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47,
                 r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74,
                 k75, k126] }
            [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
             l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75,
             k126] }
    exceptions := [direct1998, sitting1998, vacancy1998, heldOver1998, exceptional1998] }

/-- From 25 December 1999 to 9 April 2019: with the Decreto-Ley No. 195/1999. -/
def underDecree195 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1999, month := 12, day := 25 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47,
           r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23,
           k74, k75, k126]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench1999 l)
                [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47,
                 r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5,
                 e23, k74, k75, k126] }
            [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
             l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74,
             k75, k126] }
    exceptions := [direct1999, sitting1999, vacancy1999, heldOver1999, exceptional1998] }

/-- From 10 April 2019 to 15 January 2020: the Constitution, with the Ley No. 82/1997. -/
def underConstitution : Rule Local Answer :=
  { inForce :=
      { start := { year := 2019, month := 4, day := 10 }
        stop := some { year := 2020, month := 1, day := 15 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [l42, l12, l1special, c109president, c109judges, c109revoke, c110, c110quorum,
           c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts,
           l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench2019 l)
                [l42, l12, l1special, c109president, c109judges, c109revoke, c110, c110quorum,
                 c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves,
                 l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes,
                 l67, l67hears, e23] }
            [l42, l12, l1special, c109president, c109judges, c109revoke, c110, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
             l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23] }
    exceptions := [council2019, direct2019, sitting2019, vacancy2019, heldOver2019,
                   exceptional2019] }

/-- From 16 January 2020 to 31 December 2021: with the Ley No. 131/2019. -/
def underLaw131 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2020, month := 1, day := 16 }
        stop := some { year := 2021, month := 12, day := 31 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [l42, l12, l1special, c109president, c109judges, c109revoke, c110quorum, c122,
           c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
           l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, n21,
           n22, n108, n262, n308]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench2020 l)
                [l42, l12, l1special, c109president, c109judges, c109revoke, c110quorum, c122,
                 c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts,
                 l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
                 l67hears, e23, n21, n22, n108, n262, n308] }
            [l42, l12, l1special, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
             l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23,
             n21, n22, n108, n262, n308] }
    exceptions := [council2020, direct2020, sitting2020, vacancy2020, heldOver2020,
                   exceptional2020] }

/-- From 1 January 2022: the Ley 140/2021, in place of the Ley No. 82/1997. -/
def sinceLaw140 : Rule Local Answer :=
  { inForce := { start := { year := 2022, month := 1, day := 1 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125,
           c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
           t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
           t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench2022 l)
                [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125,
                 c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69,
                 t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
                 t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
                 t128, t142, t142own] }
            [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128,
             c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
             t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
             t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142,
             t142own] }
    exceptions := [council2022, direct2022, heldOver2022, proceeding2022,
                   exceptional2022] }

/-- Cuba's apex court cell. The standard question is about an ordinary day, on which the Assembly
elects, about lay judges elected for a whole mandate under the law of that day, about
professional judges who come from outside the courts by the competition, and about proceedings begun
under that law. -/
def cell : Cell topic :=
  { jurisdiction := "CU"
    covers := { start := { year := 1998, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ =>
      { elector := .assembly, lay := .ordinary, entry := .competition, began := .current }
    versions := [underLaw82, underDecree195, underConstitution, underLaw131, sinceLaw140] }

end OWL.World.CU.Cells.GovJudiciaryApexCourt
