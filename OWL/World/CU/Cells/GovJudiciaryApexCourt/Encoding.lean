import OWL.World.CU.Cells.GovJudiciaryApexCourt.Local

/-!
# Cuba's apex court: the encoding

The court is the Tribunal Supremo Popular. The National Assembly elects its President, its other
professional judges and its lay judges. Under the Ley No. 82 of 1997 the president of the Consejo
de Estado, who was the head of state until 9 April 2019, proposes the court's President and
Vice-Presidents, and a commission the lay judges. The other professional judges enter by a
competition, which an examining board holds from 2 February 1998, and the court's President
proposes them; the Sala de lo Militar has a joint proposal of its own. Whether a judge of a lower
court must sit that competition too is left to a person in January 1998, before the Reglamento of
that law settles it. So is who holds it in that month, since the regulation of the law of 1990 may
have ended with that law. Until 9 April 2019, whether the Consejo de Estado elects and revokes these
judges between the Assembly's sessions is left to a person too. So is whether that Assembly had to
approve what the council elected. Until 8 May 2003 it is also left to a person whether a judge of
the Sala de lo Militar may be revoked without a cause, as the Ley No. 3 of 1977 can be read to say.
From 27 December 2000 to that day one Vice-President heads the military courts, by the Decreto-Ley
No. 215, and what part the Minister has in that election is left to a person. The professional
judges have no term, and the lay judges five
years. From 10 April 2019 the Constitution gives the proposal of the court's President to the
President of the Republic, and has the Consejo de Estado elect all the other judges between the
Assembly's sessions; the Assembly ratifies those elections at its next session. The Ley
No. 131/2019 says by what majorities both bodies vote, and the Ley 140/2021 replaces the law of
1997. Since then whether the Consejo de Gobierno may promote the removal of the court's President is
left to a person. So is, from 1 to 18 January 2022, under which law a revocation begun before that
year goes on: from the next day the Reglamento of the Ley 140 keeps it under the Ley No. 82. That
Reglamento also adds the steps of a commission and of the council to a proposal to elect or to
revoke a magistrate. From 1 February 2022 the Ley No. 146/2021 has the Minister of the armed forces
heard before the proposal of the Vice-President who heads the military courts and of the magistrates
of the Sala de lo Militar, and has the court and the ministry set the seats of that chamber
together. What part the ministry has in a removal is left to a person until 12 June 2022. From the
next day the regulation of that law makes it a hearing, and leaves open whether these judges may
still be revoked for a loss of capacity.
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

/-- Constitution of 1976, article 89: the Consejo de Estado represents the Assembly between its
sessions. -/
def k89 : Cite :=
  { source := "CU", provision := "go-1976-es2-constitucion-p3/articulo-87"
    version := "1992-07-13", language := "es"
    quote := "la representa entre uno y otro período de sesiones" }

/-- Constitution of 1976, article 90 q): the powers of that council that other texts give. -/
def k90 : Cite :=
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

/-- Ley No. 70/1990, article 44.3: who proposed and elected the lay judges of the court. -/
def s44lay : Cite :=
  { source := "CU", provision := "go-1990-exe25-ley-70/articulo-44"
    version := "1991-01-01", language := "es"
    quote := "los jueces legos del Tribunal Supremo Popular, son elegidos por la Asamblea \
      Nacional del Poder Popular, a propuesta del Ministro de Justicia." }

/-- Ley No. 70/1990, article 44.2: the same for the lay judges of the Sala de lo Militar. -/
def s44military : Cite :=
  { source := "CU", provision := "go-1990-exe25-ley-70/articulo-44"
    version := "1991-01-01", language := "es"
    quote := "los demás jueces profesionales y legos que deban integrarla, son elegidos por la \
      Asamblea Nacional del Poder Popular, a propuesta de los Ministros de las Fuerzas \
      Armadas Revolucionarias y de Justicia, conjuntamente" }

/-- Ley No. 70/1990, article 47.1: the mandate of every judge. -/
def s47 : Cite :=
  { source := "CU", provision := "go-1990-exe25-ley-70/articulo-47"
    version := "1991-01-01", language := "es"
    quote := "Los jueces profesionales y legos de todos los Tribunales Populares son elegidos \
      por un período de cinco años." }

/-- Ley No. 70/1990, article 47.2: the mandate of a judge elected to a vacancy or to a new post. -/
def s47rest : Cite :=
  { source := "CU", provision := "go-1990-exe25-ley-70/articulo-47"
    version := "1991-01-01", language := "es"
    quote := "Las vacantes que ocurran dentro del término del mandato, así como la creación de \
      nuevos cargos de jueces, son cubiertas sólo por el término que reste del período \
      del mandato." }

/-- Ley No. 82/1997, fifth final provision: what it repeals beside the Ley No. 70. -/
def l5repeals : Cite :=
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

/-- Ley No. 97/2002, article 12 d): who sets the number of judges of the Sala de lo Militar. -/
def m12 : Cite :=
  { source := "CU", provision := "go-2003-ex7-ley-97/articulo-12"
    version := "2003-05-09", language := "es"
    quote := "el número de los jueces profesionales y jueces legos de la Sala de lo Militar del \
      Tribunal Supremo Popular, oído el criterio del Presidente de dicho Tribunal." }

/-- Ley No. 3/1977, article 22 as changed by the Decreto-Ley No. 215/2000: the Assembly elects the
judges of the Sala de lo Militar on the joint proposal. -/
def f22 : Cite :=
  { source := "CU", provision := "go-1977-o30-ley-3/articulo-22"
    version := "2000-12-27", language := "es"
    quote := "son elegidos por la Asamblea Nacional del Poder Popular, a propuesta conjunta del \
      Ministro de las Fuerzas Armadas Revolucionarias y del Presidente del Tribunal Supremo \
      Popular" }

/-- Ley No. 3/1977, article 29: a military judge may be revoked at any time. -/
def f29 : Cite :=
  { source := "CU", provision := "go-1977-o30-ley-3/articulo-29"
    version := "1978-02-25", language := "es"
    quote := "El mandato de los Jueces militares puede ser revocado en todo tiempo, mediante \
      acuerdo del órgano al que incumbe legalmente su elección." }

/-- Decreto-Ley No. 215/2000, article 2: one Vice-President heads the military courts. -/
def j2head : Cite :=
  { source := "CU", provision := "go-2000-o97-decreto-ley-215/articulo-2"
    version := "2000-12-27", language := "es"
    quote := "está a cargo de un Vicepresidente de este órgano, quien a la vez funge como jefe de \
      la misma" }

/-- Decreto-Ley No. 215/2000, article 2: that Vice-President is elected by the Ley No. 82. -/
def j2elect : Cite :=
  { source := "CU", provision := "go-2000-o97-decreto-ley-215/articulo-2"
    version := "2000-12-27", language := "es"
    quote := "se elige acorde a lo dispuesto en la Ley de los Tribunales Populares" }

/-- Decreto-Ley No. 215/2000, first final provision: its rules on the military judges are carried
out in coordination with the Minister. -/
def j1final : Cite :=
  { source := "CU", provision := "go-2000-o97-decreto-ley-215/disposicion-final-primera"
    version := "2000-12-27", language := "es"
    quote := "debe entenderse que se cumple en coordinación con el Ministro de las Fuerzas \
      Armadas Revolucionarias, dada la condición de militares en servicio activo de éstos" }

/-- Decreto-Ley No. 215/2000, second final provision: the Ley No. 82 fills what the Ley No. 3 leaves
out. -/
def j2final : Cite :=
  { source := "CU", provision := "go-2000-o97-decreto-ley-215/disposicion-final-segunda"
    version := "2000-12-27", language := "es"
    quote := "En todo lo que no se oponga a lo establecido en la Ley No. 3 de 8 de agosto de 1977, \
      Ley de los Tribunales Militares, tal como ha quedado modificada por este Decreto-Ley, serán \
      de aplicación supletoriamente, las disposiciones establecidas en la Ley No. 82" }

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

/-- Acuerdo IX-165 of the National Assembly: it ratifies two agreements that release and elect
chamber presidents of this court. -/
def ix165 : Cite :=
  { source := "CU", provision := "goc-2023-254-o28/precepto"
    version := "2023-03-31", language := "es"
    quote := "dos (2) para liberar y elegir a presidentes de Sala del Tribunal Supremo Popular" }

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

/-- Reglamento of the Ley 140, article 23.1: a Governing Council sits with all its members. -/
def g23 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-23"
    version := "2022-01-19", language := "es"
    quote := "Para las sesiones del Consejo de Gobierno se requiere la asistencia de la \
      totalidad de sus miembros o de quienes deban sustituirlos por ausencia o impedimento \
      legítimo" }

/-- Reglamento of the Ley 140, article 28.1: how a Governing Council decides. -/
def g28 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-28"
    version := "2022-01-19", language := "es"
    quote := "Los acuerdos se adoptan por mayoría simple de votos o por consenso." }

/-- Reglamento of the Ley 140, article 78.1: the competition is an examination before an examining
board. -/
def g78 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-78"
    version := "2022-01-19", language := "es"
    quote := "El concurso de oposición consiste en un examen sobre distintas ramas del \
      Derecho, al que se someten los interesados ante el tribunal examinador previamente \
      designado" }

/-- Reglamento of the Ley 140, article 90: a commission evaluates each proposal to elect before
the elector has it. -/
def g90 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-90"
    version := "2022-01-19", language := "es"
    quote := "Las propuestas de elección de magistrados y jueces profesionales, antes de ser \
      presentadas al órgano elector, son evaluadas por la Comisión de Cuadros del Tribunal \
      Supremo Popular o del Tribunal Provincial Popular, respectivamente." }

/-- Reglamento of the Ley 140, article 166.1: the commission is heard where the judge holds a
post of direction. -/
def g166 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-166"
    version := "2022-01-19", language := "es"
    quote := "siempre que el magistrado o juez profesional implicado ocupe un cargo de \
      dirección en el sistema de tribunales de justicia, escuchan el parecer de la Comisión de \
      Cuadros que corresponda" }

/-- Reglamento of the Ley 140, article 172: the rules on the disciplinary file hold for a
revocation too. -/
def g172 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-172"
    version := "2022-01-19", language := "es"
    quote := "La democión definitiva y la revocación de magistrados y jueces profesionales se \
      atienen a las previsiones de los artículos del 152 al 171 de este Reglamento" }

/-- Reglamento of the Ley 140, article 176.2: the Governing Council decides to ask for the
revocation of a magistrate, and the President sends the request. -/
def g176 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-176"
    version := "2022-01-19", language := "es"
    quote := "Si el Consejo de Gobierno decide solicitar la revocación de un magistrado, el \
      Presidente dirige una solicitud fundada a la Asamblea Nacional del Poder Popular o al \
      Consejo de Estado" }

/-- Reglamento of the Ley 140, article 180: the way that goes straight to the Governing Council
of the Supreme Court. -/
def g180 : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/articulo-180"
    version := "2022-01-19", language := "es"
    quote := "somete dicha cuestión directamente al Consejo de Gobierno del Tribunal Supremo \
      Popular y, según lo acordado, procede en la forma que corresponda" }

/-- Reglamento of the Ley 140, first transitional provision: the revocations begun under the Ley
No. 82 go on under it. -/
def gtrans : Cite :=
  { source := "CU", provision := "goc-2022-100-ex9/disposicion-transitoria-primera"
    version := "2022-01-19", language := "es"
    quote := "Los procedimientos disciplinarios y las revocaciones, iniciados al amparo de la \
      Ley No. 82, de 11 de julio de 1997, «De los tribunales populares» y su Reglamento, \
      continúan tramitándose conforme a ellos hasta su culminación" }

/-- Ley No. 146/2021, article 23.1: the head of the Dirección de Tribunales Militares is one of the
vice-presidents. -/
def b23head : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-23"
    version := "2022-02-01", language := "es"
    quote := "El jefe de la Dirección de Tribunales Militares es, a la vez, uno de los \
      vicepresidentes del Tribunal Supremo Popular" }

/-- Ley No. 146/2021, article 23.2: that office is elected as the Ley 140 says. -/
def b23 : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-23"
    version := "2022-02-01", language := "es"
    quote := "Su elección y el orden de sustitución provisional se realiza conforme a lo \
      dispuesto en la Ley de los Tribunales de Justicia y su reglamento." }

/-- Ley No. 146/2021, article 24: the court and the ministry decide together. -/
def b24 : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-24"
    version := "2022-02-01", language := "es"
    quote := "El Tribunal Supremo Popular, de conjunto con el Ministerio de las Fuerzas \
      Armadas Revolucionarias, determina" }

/-- Ley No. 146/2021, article 24 d): what they decide on the Sala de lo Militar. -/
def b24seats : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-24"
    version := "2022-02-01", language := "es"
    quote := "el número de magistrados y jueces legos de la Sala de lo Militar del Tribunal \
      Supremo Popular." }

/-- Ley No. 146/2021, article 55: what the entry of these judges goes by. -/
def b55 : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-55"
    version := "2022-02-01", language := "es"
    quote := "Los procedimientos para el ingreso en la carrera judicial, los traslados y las \
      promociones, se rigen por lo dispuesto en esta Ley, en correspondencia con los resultados, \
      el desarrollo y la superación alcanzados por los magistrados y jueces profesionales de los \
      tribunales militares" }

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

/-- Ley No. 146/2021, article 62.2: the same for the magistrates of the Sala de lo Militar and its
President. -/
def b62judges : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-62"
    version := "2022-02-01", language := "es"
    quote := "El Presidente de la Sala de lo Militar y magistrados del Tribunal Supremo \
      Popular se eligen por la Asamblea Nacional del Poder Popular o el Consejo de Estado, en su \
      caso, a propuesta del Presidente del Tribunal Supremo Popular, oído el parecer del \
      Ministro de las Fuerzas Armadas Revolucionarias." }

/-- Ley No. 146/2021, articles 89 and 90: the Governing Council of the court orders a definitive
demotion. -/
def b90 : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-90"
    version := "2022-02-01", language := "es"
    quote := "se disponen por el Consejo de Gobierno del Tribunal Supremo Popular, de oficio o \
      a instancia del Consejo de Gobierno del Tribunal Militar Territorial respectivo" }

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

/-- Ley No. 146/2021, article 104.1: who elects the lay judges of the Sala de lo Militar. -/
def b104 : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-104"
    version := "2022-02-01", language := "es"
    quote := "Los jueces legos de la Sala de lo Militar del Tribunal Supremo Popular son \
      elegidos por la Asamblea Nacional del Poder Popular o por el Consejo de Estado, en su \
      caso." }

/-- Ley No. 146/2021, article 105.1: the term of a lay judge. -/
def b105 : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-105"
    version := "2022-02-01", language := "es"
    quote := "Los jueces legos son electos por las asambleas del Poder Popular \
      correspondientes para un mandato de cinco años" }

/-- Ley No. 146/2021, article 106: commissions of the two ministries draw up the candidatures. -/
def b106 : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-106"
    version := "2022-02-01", language := "es"
    quote := "Los ministerios de las Fuerzas Armadas Revolucionarias y del Interior conforman \
      sus comisiones de candidaturas a los niveles en que deben funcionar con representación del \
      mando, las organizaciones políticas u otras que se determinen, para que elaboren y les \
      presenten los proyectos de candidaturas de los jueces legos del Tribunal Supremo Popular" }

/-- Ley No. 146/2021, article 110.3: the court's President asks for the revocation of a lay judge.
-/
def b110 : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-110"
    version := "2022-02-01", language := "es"
    quote := "La revocación se solicita por el Presidente del Tribunal Supremo Popular al \
      órgano elector." }

/-- Ley No. 146/2021, article 110.4: the assembly may revoke a lay judge on its own motion. -/
def b110own : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/articulo-110"
    version := "2022-02-01", language := "es"
    quote := "pueden revocar, de oficio y por las causas que esta Ley establece, a los jueces \
      legos que hayan elegido; en tal caso, se escucha el parecer del Presidente del Tribunal \
      Supremo Popular" }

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

/-- Ley No. 146/2021, third transitional provision: the lay judges in office stay until replaced. -/
def b3trans : Cite :=
  { source := "CU", provision := "goc-2022-105-ex11/disposicion-transitoria-tercera"
    version := "2022-02-01", language := "es"
    quote := "Los jueces legos que se encuentren en el ejercicio de sus cargos al entrar en \
      vigor esta Ley, se consideran electos a todos los efectos legales y sus mandatos se tienen \
      por prorrogados hasta que se elijan los que deban sustituirlos." }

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

/-- Reglamento of the Ley No. 146, Acuerdo No. 426/2022, article 128: the body that elects is heard
before a definitive demotion. -/
def q128 : Cite :=
  { source := "CU", provision := "goc-2022-652-o60/articulo-128"
    version := "2022-06-13", language := "es"
    quote := "De interesarse la aplicación de la democión definitiva de un magistrado, el \
      presidente del Tribunal Supremo Popular solicita el parecer de la Asamblea Nacional del \
      Poder Popular o del Consejo de Estado" }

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

/-- Whether the Governing Council may promote the removal of the court's own President, since the
Ley No. 140/2021. -/
def chiefRemoval : Blocker :=
  .human t77 "Promover su revocación o revocarlo, según corresponda"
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
  .human t2transitional "Los procedimientos disciplinarios y los movimientos de jueces"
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
    revocation of the vice-president who heads the Dirección de Tribunales Militares, or of a \
    magistrate of the Sala de lo Militar. The special provision of the Ley No. 146/2021 has \
    every proceeding on these magistrates carried out in coordination with it, and does not say \
    how. On one reading the ministry is heard before the Consejo de Gobierno of the Tribunal \
    Supremo Popular decides to ask for the revocation, as article 130.2 of the regulation says \
    from 13 June 2022. On another its agreement is needed for that request. On a third it is \
    only kept informed, and the steps are those of the Ley No. 140/2021 and its Reglamento, to \
    which article 99.3 sends. The body that elects revokes on every reading, by article 155 of \
    the Constitution."

/-- Whether a loss of capacity is still a ground to revoke the judges of the military chamber. -/
def capacity : Blocker :=
  .human q79 "una pérdida notable de sus capacidades"
    "Whether the Consejo de Gobierno of the Tribunal Supremo Popular may still promote, from 13 \
    June 2022, the revocation of the vice-president who heads the Dirección de Tribunales \
    Militares, or of a magistrate of the Sala de lo Militar, for a notable loss of capacity. \
    Article 77.1 of the Ley No. 140/2021 lets it promote a revocation or a retirement for that \
    cause, once the trade union is heard, and article 9 of the Ley No. 146/2021 applies that law \
    in all that is not opposed to its own rules and regulation. Article 79 of the regulation has \
    the council promote, for the same cause, a discharge from the service. On one reading that \
    is the rule of these judges for this cause, and it takes the place of article 77. On the \
    other it takes the place of the retirement alone, as article 107 of the Reglamento of the \
    Ley No. 140 rules the retirement in almost the same words, beside the revocation that the \
    law keeps for that cause. The other ways are not in doubt. The body that elects, which is \
    the National Assembly or the Consejo de Estado, may revoke for a cause of the law by the \
    vote of more than half: on its own initiative, after hearing the court's President, or at \
    the request of that President, once the ministry of the armed forces is heard and the \
    Consejo de Gobierno has voted. That council may also order the definitive demotion of a \
    magistrate, after hearing the body that elects and the ministry. In a proceeding begun in \
    January 2022 the demotion follows the Ley No. 140, without the ministry, and in one begun \
    before that year there is none."

/-- Which law governs a revocation of one of them begun in January 2022. -/
def januaryRevocation : Blocker :=
  .human btrans "los movimientos de magistrados y jueces profesionales"
    "Under which law a revocation of the vice-president who heads the Dirección de Tribunales \
    Militares, or of a magistrate of the Sala de lo Militar goes on, if it began from 1 to 31 \
    January 2022. The second transitional provision of the Ley No. 146/2021 keeps the \
    disciplinary proceedings and the moves begun before 1 February 2022 under the law under \
    which they began. On one reading a revocation is one of them, and goes on under the Ley No. \
    140/2021 and its Reglamento, without the ministry of the armed forces. On the other it is \
    not, since articles 72.1 e) and 86 to 99 of the law treat it apart, and the ministry has the \
    part that the new rules give it. The second transitional provision of the regulation names \
    revocations, but only those begun under the Ley No. 97, and does not say whether these are \
    among them."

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

/-- The term of a lay judge whom the law of 1990 had elected to a vacancy. -/
def remainderOf1990 : Blocker :=
  .fact "how much of the five-year mandate was left when the lay judge was elected to the vacancy \
    or to the new post, which is the whole term that article 47.2 of the Ley No. 70/1990 gives"

/-- Whether the regulation of the law before that of 1997 still ruled in January 1998. -/
def regulationOf1990 : Blocker :=
  .human l5repeals "se opongan a lo establecido en la presente Ley"
    "Who held the competition for the professional judges from 1 January to 1 February 1998. \
    Article 42.5 of the Ley No. 82 names only the council that calls it. On one reading the \
    Reglamento of the Ley No. 70, the Acuerdo No. 5/1991, still ruled in what that law did not \
    oppose, until the first final provision of the Acuerdo No. 46/1997 repealed it by name on 2 \
    February 1998: an examining board held it, by article 96. On the other that regulation \
    fell on 1 January with the law it served, and its board with it, whose members the Minister \
    of Justice named, and no text says who held it. The other steps are not in doubt: the \
    Consejo de Gobierno of the court calls the competition and approves the candidacy, the \
    court's President proposes, for the Sala de lo Militar together with the Minister of the \
    armed forces, and the election follows."

/-- How a judge of the Sala de lo Militar is removed under the Ley No. 82. -/
def militaryRemoval : Blocker :=
  .human l1special "en coordinación con el Ministro de las Fuerzas Armadas Revolucionarias"
    "What part the Minister of the Revolutionary Armed Forces has in the removal of a judge of \
    the Sala de lo Militar. Article 67 has the elector revoke, on its own motion or at the \
    instance of the court's President, and names no rule for these judges, so the first special \
    provision has it carried out in coordination with the Minister. Article 29 of the Ley No. 3 \
    of 1977, on the revocation of the military judges, names no Minister either. The \
    coordination can be read as the Minister's agreement, without which the removal does not go \
    on, or as an opinion that is heard and does not bind."

/-- Whether the Consejo de Estado elects between the Assembly's sessions, until 9 April 2019. -/
def councilElects : Blocker :=
  .human k89 "la representa entre uno y otro período de sesiones"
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
  .human k126 "corresponde al órgano que los elige"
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
    President. For the Sala de lo Militar the way to revoke is open on other points too, which \
    stand beside this one."

/-- Whether a judge of the Sala de lo Militar could be revoked without a cause, until 8 May 2003. -/
def militaryCause : Blocker :=
  .human f29 "puede ser revocado en todo tiempo"
    "Whether a judge of the Sala de lo Militar could be revoked without a cause, until 8 May 2003. \
    Article 29 of the Ley No. 3 of 1977 has the mandate of the military judges revoked at any \
    time by the body that elects them, and names no cause. Article 67 of the Ley No. 82 has \
    judges revoked only for four causes. On one reading article 29 governs: article 12.3 of the \
    Ley No. 82 leaves the revocation of the military judges to their own law, and from 27 \
    December 2000 the second final provision of the Decreto-Ley No. 215 applies the Ley No. 82 \
    only where it is not opposed to that law. On the other article 67 governs: it speaks of the \
    judges and excepts none, and the first special provision of the same law applies its rules on \
    judges to this chamber. Article 29 can then be read to say only when and by \
    whom, since article 67 has the causes beside the words «en cualquier momento»."

/-- What part the Minister has in a removal once the law of 2002 is in force. -/
def militaryRemoval2003 : Blocker :=
  .human l1special "en coordinación con el Ministro de las Fuerzas Armadas Revolucionarias"
    "What part the Minister of the Revolutionary Armed Forces has in the removal of a judge of \
    the Sala de lo Militar. Article 26 g) of the Ley No. 97 has the body that elected a military \
    judge revoke them, and only article 27.1, on the judges of the military courts, names a joint \
    proposal of the court's President and the Minister. The Ley No. 82 fills what that law leaves \
    out, and its first special provision asks for coordination with the Minister. That can be \
    read as the Minister's agreement, without which the removal does not go on, or as an opinion \
    that is heard and does not bind."

/-- The regulation of the law of 2002, which the mirror does not hold. -/
def militaryRules : Blocker :=
  .gap "the Reglamento of the Ley No. 97 of 21 December 2002, de los Tribunales Militares, which \
    the Consejo de Gobierno of the Tribunal Supremo Popular approved by its Acuerdo No. 310 of \
    23 October 2003, and any regulation that stood before it from 9 May 2003, until that law \
    ended on 31 January 2022, and since then for a revocation begun under it: whether it has \
    steps for the removal of a judge of the Sala de lo Militar; its text was not found"

/-- What part the Minister has in the election of the Vice-President who heads the military courts,
from 27 December 2000 to 8 May 2003. -/
def militaryViceElection : Blocker :=
  .human j1final "en coordinación con el Ministro de las Fuerzas Armadas Revolucionarias"
    "What part the Minister of the Revolutionary Armed Forces has in the election of the \
    Vice-President who heads the Dirección de Tribunales Militares, from 27 December 2000 to 8 \
    May 2003. Article 2 of the Decreto-Ley No. 215 has this Vice-President, an officer in active \
    service, elected as the Ley No. 82 says, on the proposal of the president of the Consejo de \
    Estado. Its first final provision has the rules of that decree-law on the judges carried out \
    in coordination with the Minister, where a rule makes no specific reference to it. On one \
    reading article 2 makes none, so the Minister takes part, by an opinion or by an agreement, \
    which the text does not say. On the other the reference to the Ley No. 82 is specific, and \
    article 45.1 of that law names no Minister for a Vice-President."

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

/-- The Assembly votes, by a simple majority of the votes, with its quorum. -/
def assemblyVote : Step := .vote .legislature [halfOfVotes] [halfOfMembers]

/-- The Assembly votes, by the majority of the Ley No. 131/2019 and with its quorum. -/
def assemblyVote2020 : Step := .vote .legislature [halfOfValid] [halfOfMembers]

/-- The Assembly ratifies at its next session what the Consejo de Estado elected. -/
def ratified2019 : Outcome (List Step) :=
  .determined [assemblyVote] [c120, ix50, ix50judges, c110, c110quorum]

/-- The same, since the Ley No. 131/2019 says how the Assembly votes. -/
def ratified2020 : Outcome (List Step) :=
  .determined [assemblyVote2020] [c120, n188, n262, ix50, ix50judges, n108, c110quorum]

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

/-- The examining board holds the competition. -/
def boardExamines : Step := .examination (.other "tribunal examinador")

/-- The Minister of the armed forces is heard before the proposal. -/
def ministerHeard : Step := .consultation .minister

/-- The commission of the court evaluates or is heard. -/
def commissionHeard : Step :=
  .consultation (.other "Comisión de Cuadros del Tribunal Supremo Popular")

/-- The ways to remove the court's President from 10 April 2019. -/
def presidentRemovals2019 : List Removal :=
  [.forCause [presidentMoves, assemblyVote], .forCause [chiefHeard, assemblyVote]]

/-- The same, since the Ley No. 131/2019 says how the Assembly votes. -/
def presidentRemovals2020 : List Removal :=
  [.forCause [presidentMoves, assemblyVote2020], .forCause [chiefHeard, assemblyVote2020]]

/-- The ways to remove a lay judge since the Ley 140/2021. -/
def layRemovals2022 : List Removal :=
  [.forCause [chiefMoves, assemblyVote2020],
   .forCause [chiefHeard, assemblyVote2020], .forCause [chiefMoves, councilVote]]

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

/-- The ways to revoke a magistrate who holds a post of direction, a Vice-President among them,
since the Reglamento of the Ley 140. -/
def directorRemovals : List Removal :=
  [.forCause [chiefHeard, assemblyVote2020],
   .forCause [commissionHeard, courtVote, chiefMoves, assemblyVote2020],
   .forCause [courtVote, chiefMoves, assemblyVote2020],
   .forCause [unionHeard, courtVote, chiefMoves, assemblyVote2020],
   .forCause [chiefHeard, councilVote],
   .forCause [commissionHeard, courtVote, chiefMoves, councilVote],
   .forCause [courtVote, chiefMoves, councilVote],
   .forCause [unionHeard, courtVote, chiefMoves, councilVote]]

/-- The same for a magistrate without such a post. -/
def magistrateRemovals : List Removal :=
  [.forCause [chiefHeard, assemblyVote2020],
   .forCause [courtVote, chiefMoves, assemblyVote2020],
   .forCause [unionHeard, courtVote, chiefMoves, assemblyVote2020],
   .forCause [chiefHeard, councilVote],
   .forCause [courtVote, chiefMoves, councilVote],
   .forCause [unionHeard, courtVote, chiefMoves, councilVote]]

/-- The ways to remove a chamber or section president since the Reglamento: those for a post of
direction, and the definitive demotion. -/
def chamberRemovals : List Removal :=
  [.forCause [chiefHeard, assemblyVote2020],
   .forCause [commissionHeard, courtVote, chiefMoves, assemblyVote2020],
   .forCause [courtVote, chiefMoves, assemblyVote2020],
   .forCause [unionHeard, courtVote, chiefMoves, assemblyVote2020],
   .forCause [chiefHeard, councilVote],
   .forCause [commissionHeard, courtVote, chiefMoves, councilVote],
   .forCause [courtVote, chiefMoves, councilVote],
   .forCause [unionHeard, courtVote, chiefMoves, councilVote],
   .forCause [commissionHeard, chiefMoves, .consultation .legislature, courtVote],
   .forCause [commissionHeard, chiefMoves, .consultation (.other "Consejo de Estado"), courtVote]]

/-- The same for the other magistrates. -/
def judgeRemovals : List Removal :=
  [.forCause [chiefHeard, assemblyVote2020],
   .forCause [courtVote, chiefMoves, assemblyVote2020],
   .forCause [unionHeard, courtVote, chiefMoves, assemblyVote2020],
   .forCause [chiefHeard, councilVote],
   .forCause [courtVote, chiefMoves, councilVote],
   .forCause [unionHeard, courtVote, chiefMoves, councilVote],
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

/-- The steps from the competition to the election by the Assembly, under the Ley No. 82 and its
Reglamento. -/
def competitionStepsRegulated : List Step :=
  [boardExamines, courtVote, chiefMoves,
   .elect .legislature]

/-- The same, with the Consejo de Estado as elector. -/
def competitionStepsRegulatedByCouncil : List Step :=
  [boardExamines, courtVote, chiefMoves,
   .elect (.other "Consejo de Estado")]

/-- The same steps for the Sala de lo Militar, with the joint proposal and the Assembly. -/
def jointStepsRegulated : List Step :=
  [boardExamines, courtVote, jointMoves,
   .elect .legislature]

/-- The same, with the Consejo de Estado as elector. -/
def jointStepsRegulatedByCouncil : List Step :=
  [boardExamines, courtVote, jointMoves,
   .elect (.other "Consejo de Estado")]

/-- The steps from the competition to the election by the Assembly, under the Ley 140/2021. -/
def competitionSteps2022 : List Step :=
  [boardExamines, courtVote, chiefMoves,
   .elect .legislature]

/-- The same, with the Consejo de Estado as elector. -/
def competitionSteps2022ByCouncil : List Step :=
  [boardExamines, courtVote, chiefMoves,
   .elect (.other "Consejo de Estado")]

/-- The Minister of Justice proposed the lay judges under the law of 1990. -/
def ministerOfJustice : Nomination := .only [.actor .minister]

/-- That Minister and the Minister of the armed forces together proposed those of the Sala de lo
Militar. -/
def ministersJointly : Nomination :=
  .only [.actor (.other "Ministros de las Fuerzas Armadas Revolucionarias y de Justicia, \
    conjuntamente")]

/-- The term of a lay judge under the Ley No. 82, by how the seat came to be filled. -/
def layTerm1998 : Lay → Outcome Tenure
  | .ordinary => .determined { term := some { count := 5, unit := .year } } [l52lay]
  | .vacancy => .undetermined [remainder]
  | .heldOver => .determined { term := some { count := 5, unit := .year } } [l2final, s47]
  | .heldOverVacancy => .undetermined [remainderOf1990]

/-- Who proposed a lay judge under the Ley No. 82, by how the seat came to be filled. -/
def layProposer1998 : Lay → Outcome Nomination
  | .ordinary => .determined commission [l49]
  | .vacancy => .determined commission [l49]
  | .heldOver => .determined ministerOfJustice [s44lay]
  | .heldOverVacancy => .determined ministerOfJustice [s44lay]

/-- The same, for a lay judge of the Sala de lo Militar. -/
def militaryLayProposer1998 : Lay → Outcome Nomination
  | .ordinary => .determined jointly [l45military, l20]
  | .vacancy => .determined jointly [l45military, l20]
  | .heldOver => .determined ministersJointly [s44military]
  | .heldOverVacancy => .determined ministersJointly [s44military]

/-- The term of a lay judge under the Ley 140/2021, by how the seat came to be filled. -/
def layTerm2022 : Lay → Outcome Tenure
  | .ordinary => .determined { term := some { count := 5, unit := .year } } [t127]
  | .vacancy => .determined { term := some { count := 5, unit := .year } } [t127]
  | .heldOver => .undetermined
      [.fact "the day on which the lay judges who replace those in office on 1 January 2022 are \
        elected, until which the third transitional provision of the Ley 140/2021 prolongs their \
        mandates"]
  | .heldOverVacancy => .undetermined
      [.fact "the day on which the lay judges who replace those in office on 1 January 2022 are \
        elected, until which the third transitional provision of the Ley 140/2021 prolongs their \
        mandates"]

/-- The court's President, until 9 April 2019. -/
def president1998 : Local → Route :=
  fun l =>
    { seats := .determined (.exactly 1) [l17]
      appointment :=
        { nominate := .determined (.only [.actor .headOfState]) [l45heads, k74, l42except]
          appoint := if l.elector == .council then
              .undetermined [councilElects]
            else
              .determined [.elect .legislature] [l45heads, k75]
          confirm := if l.elector == .council then
              .undetermined [councilReports]
            else
              .determined [] [l45heads]
          term := .determined {} [l52]
          remove := .undetermined [councilRevokes] } }

/-- The Vice-Presidents, until 9 April 2019. -/
def vice1998 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
      appointment :=
        { nominate := .determined (.only [.actor .headOfState]) [l45heads, k74, l42except]
          appoint := if l.elector == .council then
              .undetermined [councilElects]
            else
              .determined [.elect .legislature] [l45heads, k75]
          confirm := if l.elector == .council then
              .undetermined [councilReports]
            else
              .determined [] [l45heads]
          term := .determined {} [l52]
          remove := .undetermined [councilRevokes] } }

/-- The Vice-President who heads the military courts, from 27 December 2000 to 8 May 2003. -/
def militaryVice2000 : Local → Route :=
  fun l =>
    { seats := .determined (.exactly 1) [j2head]
      appointment :=
        { nominate := .determined (.only [.actor .headOfState])
            [j2elect, l45heads, k74, l42except]
          appoint := if l.elector == .council then
              .undetermined [militaryViceElection, councilElects]
            else
              .undetermined [militaryViceElection]
          confirm := if l.elector == .council then
              .undetermined [councilReports]
            else
              .determined [] [j2elect, l45heads]
          term := .determined {} [l52]
          remove := .undetermined [councilRevokes] } }

/-- The chamber presidents and the other professional judges, until 1 February 1998. -/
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
          appoint := if l.elector == .council then
                if l.entry == .direct then
                  .undetermined [councilElects]
                else if l.entry == .sitting then
                  .undetermined [sittingJudge, regulationOf1990, councilElects]
                else
                  .undetermined [regulationOf1990, councilElects]
              else if l.entry == .direct then
                .determined [.decision .judicialCouncil, .elect .legislature]
                [l42direct, l45judges, l48, k75, l19approves, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge, regulationOf1990]
              else
                .undetermined [regulationOf1990]
          confirm := if l.elector == .council then
              .undetermined [councilReports]
            else
              .determined [] [l45judges]
          term := .determined {} [l52]
          remove := .undetermined [councilRevokes] } }

/-- The president and the other professional judges of the Sala de lo Militar, until 1 February
1998. -/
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
          appoint := if l.elector == .council then
                if l.entry == .direct then
                  .undetermined [councilElects]
                else if l.entry == .sitting then
                  .undetermined [sittingJudge, regulationOf1990, councilElects]
                else
                  .undetermined [regulationOf1990, councilElects]
              else if l.entry == .direct then
                .determined [.decision .judicialCouncil, .elect .legislature]
                [l42direct, l45judges, l45military, l48, k75, l19approves, l20]
              else if l.entry == .sitting then
                .undetermined [sittingJudge, regulationOf1990]
              else
                .undetermined [regulationOf1990]
          confirm := if l.elector == .council then
              .undetermined [councilReports]
            else
              .determined [] [l45military]
          term := .determined {} [l52]
          remove := .undetermined [militaryRemoval, militaryCause, councilRevokes] } }

/-- The chamber presidents and the other professional judges, from 2 February 1998 to 9 April 2019.
-/
def judgesRegulated : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [l42direct, l45judges, l48, l20]
              else
                .determined .application [l42, w93, w98]
          appoint := if l.elector == .council then
                .undetermined [councilElects]
              else if l.entry == .direct then
                .determined [courtVote, .elect .legislature]
                [l42direct, l45judges, l48, k75, l19approves, l20, w10, w11]
              else
                .determined competitionStepsRegulated
                  [l42, l45judges, k75, l19approves, l20, w10, w11, w104]
          confirm := if l.elector == .council then
              .undetermined [councilReports]
            else
              .determined [] [l45judges]
          term := .determined {} [l52]
          remove := .undetermined [councilRevokes] } }

/-- The president and the other professional judges of the Sala de lo Militar, from 2 February 1998
to 9 April 2019. -/
def militaryRegulated : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined jointly [l42direct, l45military, l48, l20]
              else
                .determined .application [l42, w93, w98]
          appoint := if l.elector == .council then
                .undetermined [councilElects]
              else if l.entry == .direct then
                .determined [courtVote, .elect .legislature]
                [l42direct, l45judges, l45military, l48, k75, l19approves, l20, w10, w11]
              else
                .determined jointStepsRegulated
                [l42, l45judges, l45military, k75, l19approves, l20, w10, w11, w104]
          confirm := if l.elector == .council then
              .undetermined [councilReports]
            else
              .determined [] [l45military]
          term := .determined {} [l52]
          remove := .undetermined [militaryRemoval, militaryCause, councilRevokes] } }

/-- The president and the other professional judges of the Sala de lo Militar, from 9 May 2003 to 9
April 2019. -/
def military2003 : Local → Route :=
  fun l =>
    { seats := .delegated
        (.body (.other "Estado Mayor General de las Fuerzas Armadas Revolucionarias"))
        [m12]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined jointly [l42direct, l45military, l48, l20]
              else
                .determined .application [l42, w93, w98]
          appoint := if l.elector == .council then
                .undetermined [councilElects]
              else if l.entry == .direct then
                .determined [courtVote, .elect .legislature]
                [l42direct, l45judges, l45military, l48, k75, l19approves, l20, w10, w11]
              else
                .determined jointStepsRegulated
                [l42, l45judges, l45military, k75, l19approves, l20, w10, w11, w104]
          confirm := if l.elector == .council then
              .undetermined [councilReports]
            else
              .determined [] [l45military]
          term := .determined {} [l52]
          remove := .undetermined [militaryRemoval2003, militaryRules, councilRevokes] } }

/-- The lay judges, until 24 December 1999. -/
def lay1998 : Local → Route :=
  fun l =>
    { seats := .undetermined [layNumber]
      appointment :=
        { nominate := layProposer1998 l.lay
          appoint := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [.elect .legislature] [s44lay]
              else if l.elector == .council then
                .undetermined [councilElects]
              else
                .determined [.elect .legislature] [l49, k75]
          confirm := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [] [s44lay]
              else if l.elector == .council then
                .undetermined [councilReports]
              else
                .determined [] [l49]
          term := layTerm1998 l.lay
          remove := .undetermined [councilRevokes] } }

/-- The lay judges of the Sala de lo Militar, until 24 December 1999. -/
def militaryLay1998 : Local → Route :=
  fun l =>
    { seats := .undetermined [layNumber]
      appointment :=
        { nominate := militaryLayProposer1998 l.lay
          appoint := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [.elect .legislature] [s44military]
              else if l.elector == .council then
                .undetermined [councilElects]
              else
                .determined [.elect .legislature] [l45judges, l45military, k75]
          confirm := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [] [s44military]
              else if l.elector == .council then
                .undetermined [councilReports]
              else
                .determined [] [l45military]
          term := layTerm1998 l.lay
          remove := .undetermined [militaryRemoval, militaryCause, councilRevokes] } }

/-- The lay judges, from 25 December 1999 to 9 April 2019. -/
def lay1999 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := layProposer1998 l.lay
          appoint := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [.elect .legislature] [s44lay]
              else if l.elector == .council then
                .undetermined [councilElects]
              else
                .determined [.elect .legislature] [l49, k75]
          confirm := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [] [s44lay]
              else if l.elector == .council then
                .undetermined [councilReports]
              else
                .determined [] [l49]
          term := layTerm1998 l.lay
          remove := .undetermined [councilRevokes] } }

/-- The lay judges of the Sala de lo Militar, from 25 December 1999 to 9 April 2019. -/
def militaryLay1999 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := militaryLayProposer1998 l.lay
          appoint := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [.elect .legislature] [s44military]
              else if l.elector == .council then
                .undetermined [councilElects]
              else
                .determined [.elect .legislature] [l45judges, l45military, k75]
          confirm := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [] [s44military]
              else if l.elector == .council then
                .undetermined [councilReports]
              else
                .determined [] [l45military]
          term := layTerm1998 l.lay
          remove := .undetermined [militaryRemoval, militaryCause, councilRevokes] } }

/-- The lay judges of the Sala de lo Militar, from 9 May 2003 to 9 April 2019. -/
def militaryLay2003 : Local → Route :=
  fun l =>
    { seats := .delegated
        (.body (.other "Estado Mayor General de las Fuerzas Armadas Revolucionarias"))
        [m12]
      appointment :=
        { nominate := militaryLayProposer1998 l.lay
          appoint := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [.elect .legislature] [s44military]
              else if l.elector == .council then
                .undetermined [councilElects]
              else
                .determined [.elect .legislature] [l45judges, l45military, k75]
          confirm := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [] [s44military]
              else if l.elector == .council then
                .undetermined [councilReports]
              else
                .determined [] [l45military]
          term := layTerm1998 l.lay
          remove := .undetermined [militaryRemoval2003, militaryRules, councilRevokes] } }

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
              else
                .determined .application [l42, w93, w98]
          appoint := if l.entry == .direct then
                .determined [courtVote, .elect .legislature]
                [c109judges, c149, l42direct, l48, l19approves, l20, w10, w11]
              else
                .determined competitionStepsRegulated
                [c109judges, c149, l42, l45judges, l19approves, l20, w10, w11, w104]
          confirm := .determined [] [c149]
          term := .determined {} [l52]
          remove := .determined removals2019
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, c110, c110quorum] } }

/-- The professional judges of the Sala de lo Militar elected by the Assembly, from 10 April 2019 to
15 January 2020. -/
def military2019 : Local → Route :=
  fun l =>
    { seats := .delegated
        (.body (.other "Estado Mayor General de las Fuerzas Armadas Revolucionarias"))
        [m12]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined jointly [l42direct, l45military, l48, l20]
              else
                .determined .application [l42, w93, w98]
          appoint := if l.entry == .direct then
                .determined [courtVote, .elect .legislature]
                [c109judges, c149, l42direct, l48, l19approves, l20, w10, w11]
              else
                .determined jointStepsRegulated
                [c109judges, c149, l42, l45military, l19approves, l20, w10, w11, w104]
          confirm := .determined [] [c149]
          term := .determined {} [l52]
          remove := .undetermined [militaryRemoval2003, militaryRules] } }

/-- The lay judges elected by the Assembly, from 10 April 2019 to 15 January 2020. -/
def lay2019 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := layProposer1998 l.lay
          appoint := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [.elect .legislature] [s44lay]
              else
                .determined [.elect .legislature] [c109judges, c149]
          confirm := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [] [s44lay]
              else
                .determined [] [c149]
          term := layTerm1998 l.lay
          remove := .determined removals2019
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, c110, c110quorum] } }

/-- The lay judges of the Sala de lo Militar elected by the Assembly, from 10 April 2019 to 15
January 2020. -/
def militaryLay2019 : Local → Route :=
  fun l =>
    { seats := .delegated
        (.body (.other "Estado Mayor General de las Fuerzas Armadas Revolucionarias"))
        [m12]
      appointment :=
        { nominate := militaryLayProposer1998 l.lay
          appoint := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [.elect .legislature] [s44military]
              else
                .determined [.elect .legislature] [c109judges, c149]
          confirm := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [] [s44military]
              else
                .determined [] [c149]
          term := layTerm1998 l.lay
          remove := .undetermined [militaryRemoval2003, militaryRules] } }

/-- The Vice-Presidents elected by the Consejo de Estado, from 10 April 2019 to 15 January 2020. -/
def viceByCouncil2019 : Route :=
  { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
    appointment :=
      { nominate := .undetermined [viceProposer]
        appoint := .determined [.elect (.other "Consejo de Estado")] [c122, c149]
        confirm := ratified2019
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
              else
                .determined .application [l42, w93, w98]
          appoint := if l.entry == .direct then
                .determined [courtVote, .elect (.other "Consejo de Estado")]
                [c122, c149, l42direct, l48, l19approves, l20, w10, w11]
              else
                .determined competitionStepsRegulatedByCouncil
                [c122, c149, l42, l45judges, l19approves, l20, w10, w11, w104]
          confirm := ratified2019
          term := .determined {} [l52]
          remove := .determined removals2019
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, c110, c110quorum] } }

/-- The professional judges of the Sala de lo Militar elected by the Consejo de Estado, from 10
April 2019 to 15 January 2020. -/
def militaryByCouncil2019 : Local → Route :=
  fun l =>
    { seats := .delegated
        (.body (.other "Estado Mayor General de las Fuerzas Armadas Revolucionarias"))
        [m12]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined jointly [l42direct, l45military, l48, l20]
              else
                .determined .application [l42, w93, w98]
          appoint := if l.entry == .direct then
                .determined [courtVote, .elect (.other "Consejo de Estado")]
                [c122, c149, l42direct, l48, l19approves, l20, w10, w11]
              else
                .determined jointStepsRegulatedByCouncil
                [c122, c149, l42, l45military, l19approves, l20, w10, w11, w104]
          confirm := ratified2019
          term := .determined {} [l52]
          remove := .undetermined [militaryRemoval2003, militaryRules] } }

/-- The lay judges elected by the Consejo de Estado, from 10 April 2019 to 15 January 2020. -/
def layByCouncil2019 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := layProposer1998 l.lay
          appoint := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [.elect .legislature] [s44lay]
              else
                .determined [.elect (.other "Consejo de Estado")] [c122, c149]
          confirm := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [] [s44lay]
              else
                ratified2019
          term := layTerm1998 l.lay
          remove := .determined removals2019
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, c110, c110quorum] } }

/-- The lay judges of the Sala de lo Militar elected by the Consejo de Estado, from 10 April 2019 to
15 January 2020. -/
def militaryLayByCouncil2019 : Local → Route :=
  fun l =>
    { seats := .delegated
        (.body (.other "Estado Mayor General de las Fuerzas Armadas Revolucionarias"))
        [m12]
      appointment :=
        { nominate := militaryLayProposer1998 l.lay
          appoint := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [.elect .legislature] [s44military]
              else
                .determined [.elect (.other "Consejo de Estado")] [c122, c149]
          confirm := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [] [s44military]
              else
                ratified2019
          term := layTerm1998 l.lay
          remove := .undetermined [militaryRemoval2003, militaryRules] } }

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
              else
                .determined .application [l42, w93, w98]
          appoint := if l.entry == .direct then
                .determined [courtVote, .elect .legislature]
                [c109judges, c149, n22, l42direct, l48, l19approves, l20, w10, w11]
              else
                .determined competitionStepsRegulated
                [c109judges, c149, n22, l42, l45judges, l19approves, l20, w10, w11, w104]
          confirm := .determined [] [c149]
          term := .determined {} [l52]
          remove := .determined removals2020
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21, n22,
             n108, c110quorum] } }

/-- The professional judges of the Sala de lo Militar elected by the Assembly, from 16 January 2020
to 31 December 2021. -/
def military2020 : Local → Route :=
  fun l =>
    { seats := .delegated
        (.body (.other "Estado Mayor General de las Fuerzas Armadas Revolucionarias"))
        [m12]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined jointly [l42direct, l45military, l48, l20]
              else
                .determined .application [l42, w93, w98]
          appoint := if l.entry == .direct then
                .determined [courtVote, .elect .legislature]
                [c109judges, c149, n22, l42direct, l48, l19approves, l20, w10, w11]
              else
                .determined jointStepsRegulated
                [c109judges, c149, n22, l42, l45military, l19approves, l20, w10, w11, w104]
          confirm := .determined [] [c149]
          term := .determined {} [l52]
          remove := .undetermined [militaryRemoval2003, militaryRules] } }

/-- The lay judges elected by the Assembly, from 16 January 2020 to 31 December 2021. -/
def lay2020 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := layProposer1998 l.lay
          appoint := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [.elect .legislature] [s44lay]
              else
                .determined [.elect .legislature] [c109judges, c149, n22]
          confirm := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [] [s44lay]
              else
                .determined [] [c149]
          term := layTerm1998 l.lay
          remove := .determined removals2020
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21, n22,
             n108, c110quorum] } }

/-- The lay judges of the Sala de lo Militar elected by the Assembly, from 16 January 2020 to 31
December 2021. -/
def militaryLay2020 : Local → Route :=
  fun l =>
    { seats := .delegated
        (.body (.other "Estado Mayor General de las Fuerzas Armadas Revolucionarias"))
        [m12]
      appointment :=
        { nominate := militaryLayProposer1998 l.lay
          appoint := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [.elect .legislature] [s44military]
              else
                .determined [.elect .legislature] [c109judges, c149, n22]
          confirm := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [] [s44military]
              else
                .determined [] [c149]
          term := layTerm1998 l.lay
          remove := .undetermined [militaryRemoval2003, militaryRules] } }

/-- The Vice-Presidents elected by the Consejo de Estado, from 16 January 2020 to 31 December 2021.
-/
def viceByCouncil2020 : Route :=
  { seats := .delegated (.body .judicialCouncil) [l19posts, l17]
    appointment :=
      { nominate := .undetermined [viceProposer]
        appoint := .determined [.elect (.other "Consejo de Estado")] [c122, c149, n308]
        confirm := ratified2020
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
              else
                .determined .application [l42, w93, w98]
          appoint := if l.entry == .direct then
                .determined [courtVote, .elect (.other "Consejo de Estado")]
                [c122, c149, n308, l42direct, l48, l19approves, l20, w10, w11]
              else
                .determined competitionStepsRegulatedByCouncil
                [c122, c149, n308, l42, l45judges, l19approves, l20, w10, w11, w104]
          confirm := ratified2020
          term := .determined {} [l52]
          remove := .determined removals2020
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21, n22,
             n108, c110quorum] } }

/-- The professional judges of the Sala de lo Militar elected by the Consejo de Estado, from 16
January 2020 to 31 December 2021. -/
def militaryByCouncil2020 : Local → Route :=
  fun l =>
    { seats := .delegated
        (.body (.other "Estado Mayor General de las Fuerzas Armadas Revolucionarias"))
        [m12]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined jointly [l42direct, l45military, l48, l20]
              else
                .determined .application [l42, w93, w98]
          appoint := if l.entry == .direct then
                .determined [courtVote, .elect (.other "Consejo de Estado")]
                [c122, c149, n308, l42direct, l48, l19approves, l20, w10, w11]
              else
                .determined jointStepsRegulatedByCouncil
                [c122, c149, n308, l42, l45military, l19approves, l20, w10, w11, w104]
          confirm := ratified2020
          term := .determined {} [l52]
          remove := .undetermined [militaryRemoval2003, militaryRules] } }

/-- The lay judges elected by the Consejo de Estado, from 16 January 2020 to 31 December 2021. -/
def layByCouncil2020 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [e23]
      appointment :=
        { nominate := layProposer1998 l.lay
          appoint := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [.elect .legislature] [s44lay]
              else
                .determined [.elect (.other "Consejo de Estado")] [c122, c149, n308]
          confirm := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [] [s44lay]
              else
                ratified2020
          term := layTerm1998 l.lay
          remove := .determined removals2020
            [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21, n22,
             n108, c110quorum] } }

/-- The lay judges of the Sala de lo Militar elected by the Consejo de Estado, from 16 January 2020
to 31 December 2021. -/
def militaryLayByCouncil2020 : Local → Route :=
  fun l =>
    { seats := .delegated
        (.body (.other "Estado Mayor General de las Fuerzas Armadas Revolucionarias"))
        [m12]
      appointment :=
        { nominate := militaryLayProposer1998 l.lay
          appoint := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [.elect .legislature] [s44military]
              else
                .determined [.elect (.other "Consejo de Estado")] [c122, c149, n308]
          confirm := if l.lay == .heldOver || l.lay == .heldOverVacancy then
                .determined [] [s44military]
              else
                ratified2020
          term := layTerm1998 l.lay
          remove := .undetermined [militaryRemoval2003, militaryRules] } }

/-- The court's President, since 1 January 2022. -/
def president2022 : Local → Route :=
  fun l =>
    { seats := .determined (.exactly 1) [t27]
      appointment :=
        { nominate := .determined (.only [.actor .headOfState])
              [t79president, c128, c125, t69]
          appoint := .determined [.elect .legislature]
              [t79president, c109president, c122only, n22]
          confirm := .determined [] [t79president]
          term := .determined {} [t78, t79magistrate]
          remove := if l.began == .revocation || l.began == .military then
              .undetermined [chiefRemoval, earlierRevocation]
            else
              .undetermined [chiefRemoval] } }

/-- The Vice-Presidents elected by the Assembly, since 1 January 2022. -/
def vice2022 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t29posts, t27]
      appointment :=
        { nominate := .determined
              (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [t79judges, t32, t69]
          appoint := .determined [courtVote, .elect .legislature]
              [t79judges, c109judges, c149, n22, t29approves, t28]
          confirm := .determined [] [t79judges]
          term := .determined {} [t78, t79magistrate]
          remove := if l.began == .revocation || l.began == .military then
              .undetermined [earlierRevocation]
            else
              .determined viceRemovals2022
                [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77,
                 t77hears, n21, n22, n108, c110quorum, n308, n262] } }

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
                [t79judges, c109judges, c149, n22, t68, t69, t32, t29approves, t28, w104]
          confirm := .determined [] [t79judges]
          term := .determined {} [t78]
          remove := if l.began == .revocation then
              .undetermined [earlierRevocation]
            else if l.began == .military then
              .undetermined [earlierRevocation, militaryRemoval2003, militaryRules]
            else
              .determined judgeRemovals2022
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
                [t79judges, c109judges, c149, n22, t68, t69, t32, t29approves, t28, w104]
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
          remove := if l.began == .revocation then
              .undetermined [earlierRevocation]
            else if l.began == .military then
              .undetermined [earlierRevocation, militaryRemoval2003, militaryRules]
            else
              .determined layRemovals2022
              [t142, t142own, t120causes, c109revoke, c122, c123, c150, c155, n21, n22, n108,
               c110quorum, n308, n262] } }

/-- The Vice-Presidents elected by the Consejo de Estado, since 1 January 2022. -/
def viceByCouncil2022 : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t29posts, t27]
      appointment :=
        { nominate := .determined
              (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [t79judges, t32, t69]
          appoint := .determined [courtVote, .elect (.other "Consejo de Estado")]
              [t79judges, c122, c149, n308, t29approves, t28]
          confirm := ratified2020
          term := .determined {} [t78, t79magistrate]
          remove := if l.began == .revocation || l.began == .military then
              .undetermined [earlierRevocation]
            else
              .determined viceRemovals2022
                [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77,
                 t77hears, n21, n22, n108, c110quorum, n308, n262] } }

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
                [t79judges, c122, c149, n308, t68, t69, t32, t29approves, t28, w104]
          confirm := ratified2020
          term := .determined {} [t78]
          remove := if l.began == .revocation then
              .undetermined [earlierRevocation]
            else if l.began == .military then
              .undetermined [earlierRevocation, militaryRemoval2003, militaryRules]
            else
              .determined judgeRemovals2022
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
                [t79judges, c122, c149, n308, t68, t69, t32, t29approves, t28, w104]
          confirm := ratified2020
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
          confirm := ratified2020
          term := layTerm2022 l.lay
          remove := if l.began == .revocation then
              .undetermined [earlierRevocation]
            else if l.began == .military then
              .undetermined [earlierRevocation, militaryRemoval2003, militaryRules]
            else
              .determined layRemovals2022
              [t142, t142own, t120causes, c109revoke, c122, c123, c150, c155, n21, n22, n108,
               c110quorum, n308, n262] } }

/-- The court's President, since 19 January 2022. -/
def presidentRules : Local → Route :=
  fun l =>
    { seats := .determined (.exactly 1) [t27]
      appointment :=
        { nominate := .determined (.only [.actor .headOfState])
              [t79president, c128, c125, t69]
          appoint := .determined [.elect .legislature]
              [t79president, c109president, c122only, n22]
          confirm := .determined [] [t79president]
          term := .determined {} [t78, t79magistrate]
          remove := if l.began == .revocation || l.began == .military then
                .determined presidentRemovals2020
                [c109revoke, c150, c155, c128, c122only, l67causes, l67, l67hears, n21, n22, n108,
                 c110quorum, gtrans]
              else
                .undetermined [chiefRemovalByRules] } }

/-- The Vice-Presidents, since 19 January 2022. -/
def viceRules : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t29posts, t27]
      appointment :=
        { nominate := .determined
              (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [t79judges, t32, t69]
          appoint := if l.elector == .council then
                .determined [courtVote, commissionHeard, .elect (.other "Consejo de Estado")]
                [t79judges, c122, c149, n308, t29approves, t28, g90]
              else
                .determined [courtVote, commissionHeard, .elect .legislature]
                [t79judges, c109judges, c149, n22, t29approves, t28, g90]
          confirm := if l.elector == .council then
                ratified2020
              else
                .determined [] [t79judges]
          term := .determined {} [t78, t79magistrate]
          remove := if l.began == .revocation || l.began == .military then
                .determined removals2020
                [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21,
                 n22, n108, c110quorum, gtrans]
              else
                .determined directorRemovals
                [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77,
                 t77hears, n21, n22, n108, c110quorum, n308, n262, t28, g23, g28, g172, g176, g180,
                 g166, t79magistrate] } }

/-- The presidents of chamber and section, since 19 January 2022. -/
def chamberRules : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t35, t29posts]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [t68direct, t79judges, t32]
              else
                .determined .application [t68, t69]
          appoint := if l.entry == .direct then
                if l.elector == .council then
                  .determined [courtVote, commissionHeard, .elect (.other "Consejo de Estado")]
                  [t79judges, c122, c149, n308, t68direct, t29approves, t28, g90]
                else
                  .determined [courtVote, commissionHeard, .elect .legislature]
                  [t79judges, c109judges, c149, n22, t68direct, t29approves, t28, g90]
              else if l.elector == .council then
                .determined [boardExamines, courtVote, commissionHeard, chiefMoves,
                  .elect (.other "Consejo de Estado")]
                [t79judges, c122, c149, n308, t68, t69, t32, t29approves, t28, g90, g78]
              else
                .determined [boardExamines, courtVote, commissionHeard, chiefMoves,
                  .elect .legislature]
                [t79judges, c109judges, c149, n22, t68, t69, t32, t29approves, t28, g90, g78]
          confirm := if l.elector == .council then
                ratified2020
              else
                .determined [] [t79judges]
          term := .determined {} [t78]
          remove := if l.began == .revocation then
                .determined removals2020
                [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21,
                 n22, n108, c110quorum, gtrans]
              else if l.began == .military then
                .undetermined [militaryRemoval2003, militaryRules]
              else if l.began == .proceeding then
                .determined directorRemovals
                [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77,
                 t77hears, n21, n22, n108, c110quorum, n308, n262, t28, g23, g28, g172, g176, g180,
                 g166, t2transitional, t121, t58, l74, l56, gtrans]
              else
                .determined chamberRemovals
                [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77,
                 t77hears, n21, n22, n108, c110quorum, n308, n262, t28, g23, g28, g172, g176, g180,
                 g166, t105, t110, t111, t112] } }

/-- The other magistrates, since 19 January 2022. -/
def judgesRules : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t35, t29posts]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [t68direct, t79judges, t32]
              else
                .determined .application [t68, t69]
          appoint := if l.entry == .direct then
                if l.elector == .council then
                  .determined [courtVote, commissionHeard, .elect (.other "Consejo de Estado")]
                  [t79judges, c122, c149, n308, t68direct, t29approves, t28, g90]
                else
                  .determined [courtVote, commissionHeard, .elect .legislature]
                  [t79judges, c109judges, c149, n22, t68direct, t29approves, t28, g90]
              else if l.elector == .council then
                .determined [boardExamines, courtVote, commissionHeard, chiefMoves,
                  .elect (.other "Consejo de Estado")]
                [t79judges, c122, c149, n308, t68, t69, t32, t29approves, t28, g90, g78]
              else
                .determined [boardExamines, courtVote, commissionHeard, chiefMoves,
                  .elect .legislature]
                [t79judges, c109judges, c149, n22, t68, t69, t32, t29approves, t28, g90, g78]
          confirm := if l.elector == .council then
                ratified2020
              else
                .determined [] [t79judges]
          term := .determined {} [t78]
          remove := if l.began == .revocation then
                .determined removals2020
                [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21,
                 n22, n108, c110quorum, gtrans]
              else if l.began == .military then
                .undetermined [militaryRemoval2003, militaryRules]
              else if l.began == .proceeding then
                .determined magistrateRemovals
                [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77,
                 t77hears, n21, n22, n108, c110quorum, n308, n262, t28, g23, g28, g172, g176, g180,
                 t2transitional, t121, t58, l74, l56, gtrans]
              else
                .determined judgeRemovals
                [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77,
                 t77hears, n21, n22, n108, c110quorum, n308, n262, t28, g23, g28, g172, g176, g180,
                 t105, t110, t111, t112] } }

/-- The lay judges, since 19 January 2022. -/
def layRules : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t35, t29posts]
      appointment :=
        { nominate := .determined (.only [.actor (.other "Comisión Nacional de Candidatura")])
            [t128]
          appoint := if l.elector == .council then
                .determined [.elect (.other "Consejo de Estado")]
                [t126, c122, c149, n308]
              else
                .determined [.elect .legislature] [t126, c109judges, c149, n22]
          confirm := if l.elector == .council then
                ratified2020
              else
                .determined [] [t126]
          term := layTerm2022 l.lay
          remove := if l.began == .revocation then
                .determined removals2020
                [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21,
                 n22, n108, c110quorum, gtrans]
              else if l.began == .military then
                .undetermined [militaryRemoval2003, militaryRules]
              else
                .determined layRemovals2022
                [t142, t142own, t120causes, c109revoke, c122, c123, c150, c155, n21, n22, n108,
                 c110quorum, n308, n262] } }

/-- The bench since 19 January 2022. -/
def benchRules : Local → List Route :=
  fun l =>
    [presidentRules l, viceRules l, chamberRules l, judgesRules l, layRules l]

/-- The term of a lay judge of the Sala de lo Militar, since 1 February 2022. -/
def militaryLayTerm : Lay → Outcome Tenure
  | .ordinary => .determined { term := some { count := 5, unit := .year } } [b105]
  | .vacancy => .determined { term := some { count := 5, unit := .year } } [b105]
  | .heldOver => .undetermined
      [.fact "the day on which the lay judges who replace those in office on 1 February 2022 are \
        elected, until which the third transitional provision of the Ley No. 146/2021 prolongs \
        their mandates"]
  | .heldOverVacancy => .undetermined
      [.fact "the day on which the lay judges who replace those in office on 1 February 2022 are \
        elected, until which the third transitional provision of the Ley No. 146/2021 prolongs \
        their mandates"]

/-- The presidents of chamber and section, outside the Sala de lo Militar,
since 1 February 2022. -/
def chamberOrdinary : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t35, t29posts]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [t68direct, t79judges, t32]
              else
                .determined .application [t68, t69]
          appoint := if l.entry == .direct then
                if l.elector == .council then
                  .determined [courtVote, commissionHeard, .elect (.other "Consejo de Estado")]
                  [t79judges, c122, c149, n308, t68direct, t29approves, t28, g90]
                else
                  .determined [courtVote, commissionHeard, .elect .legislature]
                  [t79judges, c109judges, c149, n22, t68direct, t29approves, t28, g90]
              else if l.elector == .council then
                .determined [boardExamines, courtVote, commissionHeard, chiefMoves,
                  .elect (.other "Consejo de Estado")]
                [t79judges, c122, c149, n308, t68, t69, t32, t29approves, t28, g90, g78]
              else
                .determined [boardExamines, courtVote, commissionHeard, chiefMoves,
                  .elect .legislature]
                [t79judges, c109judges, c149, n22, t68, t69, t32, t29approves, t28, g90, g78]
          confirm := if l.elector == .council then
                ratified2020
              else
                .determined [] [t79judges]
          term := .determined {} [t78]
          remove := if l.began == .revocation then
                .determined removals2020
                [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21,
                 n22, n108, c110quorum, gtrans]
              else if l.began == .proceeding then
                .determined directorRemovals
                [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77,
                 t77hears, n21, n22, n108, c110quorum, n308, n262, t28, g23, g28, g172, g176, g180,
                 g166, t2transitional, t121, t58, l74, l56, gtrans]
              else
                .determined chamberRemovals
                [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77,
                 t77hears, n21, n22, n108, c110quorum, n308, n262, t28, g23, g28, g172, g176, g180,
                 g166, t105, t110, t111, t112] } }

/-- The other magistrates, outside that chamber, since 1 February 2022. -/
def judgesOrdinary : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t35, t29posts]
      appointment :=
        { nominate := if l.entry == .direct then
                .determined (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
                [t68direct, t79judges, t32]
              else
                .determined .application [t68, t69]
          appoint := if l.entry == .direct then
                if l.elector == .council then
                  .determined [courtVote, commissionHeard, .elect (.other "Consejo de Estado")]
                  [t79judges, c122, c149, n308, t68direct, t29approves, t28, g90]
                else
                  .determined [courtVote, commissionHeard, .elect .legislature]
                  [t79judges, c109judges, c149, n22, t68direct, t29approves, t28, g90]
              else if l.elector == .council then
                .determined [boardExamines, courtVote, commissionHeard, chiefMoves,
                  .elect (.other "Consejo de Estado")]
                [t79judges, c122, c149, n308, t68, t69, t32, t29approves, t28, g90, g78]
              else
                .determined [boardExamines, courtVote, commissionHeard, chiefMoves,
                  .elect .legislature]
                [t79judges, c109judges, c149, n22, t68, t69, t32, t29approves, t28, g90, g78]
          confirm := if l.elector == .council then
                ratified2020
              else
                .determined [] [t79judges]
          term := .determined {} [t78]
          remove := if l.began == .revocation then
                .determined removals2020
                [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21,
                 n22, n108, c110quorum, gtrans]
              else if l.began == .proceeding then
                .determined magistrateRemovals
                [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77,
                 t77hears, n21, n22, n108, c110quorum, n308, n262, t28, g23, g28, g172, g176, g180,
                 t2transitional, t121, t58, l74, l56, gtrans]
              else
                .determined judgeRemovals
                [c109revoke, c122, c123, c150, c155, t32, t120causes, t120, t120hears, t77,
                 t77hears, n21, n22, n108, c110quorum, n308, n262, t28, g23, g28, g172, g176, g180,
                 t105, t110, t111, t112] } }

/-- The lay judges, outside that chamber, since 1 February 2022. -/
def layOrdinary : Local → Route :=
  fun l =>
    { seats := .delegated (.body .judicialCouncil) [t35, t29posts]
      appointment :=
        { nominate := .determined (.only [.actor (.other "Comisión Nacional de Candidatura")])
            [t128]
          appoint := if l.elector == .council then
                .determined [.elect (.other "Consejo de Estado")]
                [t126, c122, c149, n308]
              else
                .determined [.elect .legislature] [t126, c109judges, c149, n22]
          confirm := if l.elector == .council then
                ratified2020
              else
                .determined [] [t126]
          term := layTerm2022 l.lay
          remove := if l.began == .revocation then
                .determined removals2020
                [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21,
                 n22, n108, c110quorum, gtrans]
              else
                .determined layRemovals2022
                [t142, t142own, t120causes, c109revoke, c122, c123, c150, c155, n21, n22, n108,
                 c110quorum, n308, n262] } }

/-- The lay judges of the Sala de lo Militar, since 1 February 2022. -/
def militaryLayRules : Local → Route :=
  fun l =>
    { seats := .delegated (.body (.other
        "Tribunal Supremo Popular, de conjunto con el Ministerio de las Fuerzas Armadas \
          Revolucionarias"))
        [b24, b24seats]
      appointment :=
        { nominate := .determined (.only [.actor (.other
            "comisiones de candidaturas de los ministerios de las Fuerzas Armadas \
              Revolucionarias y del Interior")]) [b106]
          appoint := if l.elector == .council then
                .determined [.elect (.other "Consejo de Estado")]
                [b104, c122, c149, n308]
              else
                .determined [.elect .legislature] [b104, c109judges, c149, n22]
          confirm := if l.elector == .council then
                ratified2020
              else
                .determined [] [b104]
          term := militaryLayTerm l.lay
          remove := if l.began == .military then
                .undetermined [militaryRemoval2003, militaryRules]
              else
                .determined layRemovals2022
                [b110, b110own, t120causes, c109revoke, c122, c123, c150, c155, n21, n22, n108,
                 c110quorum, n308, n262] } }

/-- The Vice-President who heads the military courts, from 1 February to 12 June 2022. -/
def militaryVice146 : Local → Route :=
  fun l =>
    { seats := .determined (.exactly 1) [b23head]
      appointment :=
        { nominate := .determined
              (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [b62, b23]
          appoint := if l.elector == .council then
                .determined [courtVote, commissionHeard, ministerHeard,
                  .elect (.other "Consejo de Estado")]
                [b62, b23, c122, c149, n308, t29approves, t28, g90]
              else
                .determined [courtVote, commissionHeard, ministerHeard, .elect .legislature]
                [b62, b23, c109judges, c149, n22, t29approves, t28, g90]
          confirm := if l.elector == .council then
                ratified2020
              else
                .determined [] [b62, b23]
          term := .determined {} [b61]
          remove := if l.began == .revocation || l.began == .military then
                .determined removals2020
                [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21,
                 n22, n108, c110quorum, gtrans]
              else if l.began == .januaryRevocation then
                .undetermined [januaryRevocation, coordination]
              else
                .undetermined [coordination] } }

/-- The magistrates of the Sala de lo Militar and its President, from 1 February to 12 June 2022. -/
def militaryJudges146 : Local → Route :=
  fun l =>
    { seats := .delegated (.body (.other
        "Tribunal Supremo Popular, de conjunto con el Ministerio de las Fuerzas Armadas \
          Revolucionarias"))
        [b24, b24seats]
      appointment :=
        { nominate := .determined
              (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [b62judges, b55]
          appoint := if l.elector == .council then
                .determined [courtVote, commissionHeard, ministerHeard,
                  .elect (.other "Consejo de Estado")]
                [b62judges, c122, c149, n308, t29approves, t28, g90]
              else
                .determined [courtVote, commissionHeard, ministerHeard, .elect .legislature]
                [b62judges, c109judges, c149, n22, t29approves, t28, g90]
          confirm := if l.elector == .council then
                ratified2020
              else
                .determined [] [b62judges]
          term := .determined {} [b61]
          remove := if l.began == .military then
                .undetermined [militaryRemoval2003, militaryRules]
              else if l.began == .januaryRevocation then
                .undetermined [januaryRevocation, coordination]
              else
                .undetermined [coordination] } }

/-- The bench from 1 February to 12 June 2022. -/
def bench146 : Local → List Route :=
  fun l =>
    [presidentRules l, viceRules l, militaryVice146 l, chamberOrdinary l, judgesOrdinary l,
     militaryJudges146 l, layOrdinary l, militaryLayRules l]

/-- The Vice-President who heads the military courts, since 13 June 2022. -/
def militaryVice426 : Local → Route :=
  fun l =>
    { seats := .determined (.exactly 1) [b23head]
      appointment :=
        { nominate := .determined
              (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [b62, b23]
          appoint := if l.elector == .council then
                .determined [courtVote, commissionHeard, ministerHeard,
                  .elect (.other "Consejo de Estado")]
                [b62, b23, c122, c149, n308, t29approves, t28, g90, q64, q65]
              else
                .determined [courtVote, commissionHeard, ministerHeard, .elect .legislature]
                [b62, b23, c109judges, c149, n22, t29approves, t28, g90, q64, q65]
          confirm := if l.elector == .council then
                ratified2020
              else
                .determined [] [b62, b23]
          term := .determined {} [b61]
          remove := if l.began == .revocation || l.began == .military then
                .determined removals2020
                [c109revoke, c122, c123, c150, c155, l67causes, l67, l67hears, n308, n262, n21,
                 n22, n108, c110quorum, gtrans]
              else if l.began == .januaryRevocation then
                .undetermined [januaryRevocation, capacity]
              else
                .undetermined [capacity] } }

/-- The magistrates of the Sala de lo Militar and its President, since 13 June 2022. -/
def militaryJudges426 : Local → Route :=
  fun l =>
    { seats := .delegated (.body (.other
        "Tribunal Supremo Popular, de conjunto con el Ministerio de las Fuerzas Armadas \
          Revolucionarias"))
        [b24, b24seats]
      appointment :=
        { nominate := .determined
              (.only [.actor (.other "Presidente del Tribunal Supremo Popular")])
              [b62judges, b55]
          appoint := if l.elector == .council then
                .determined [courtVote, commissionHeard, ministerHeard,
                  .elect (.other "Consejo de Estado")]
                [b62judges, c122, c149, n308, t29approves, t28, g90, q64, q65]
              else
                .determined [courtVote, commissionHeard, ministerHeard, .elect .legislature]
                [b62judges, c109judges, c149, n22, t29approves, t28, g90, q64, q65]
          confirm := if l.elector == .council then
                ratified2020
              else
                .determined [] [b62judges]
          term := .determined {} [b61]
          remove := if l.began == .military then
                .undetermined [militaryRemoval2003, militaryRules]
              else if l.began == .januaryRevocation then
                .undetermined [januaryRevocation, capacity]
              else
                .undetermined [capacity] } }

/-- The bench since 13 June 2022. -/
def bench426 : Local → List Route :=
  fun l =>
    [presidentRules l, viceRules l, militaryVice426 l, chamberOrdinary l, judgesOrdinary l,
     militaryJudges426 l, layOrdinary l, militaryLayRules l]

/-- The bench, until 1 February 1998. -/
def bench1998 : Local → List Route :=
  fun l =>
    [president1998 l, vice1998 l, judges1998 l, military1998 l, lay1998 l, militaryLay1998 l]

/-- The bench, from 2 February 1998 to 24 December 1999. -/
def benchRegulated : Local → List Route :=
  fun l =>
    [president1998 l, vice1998 l, judgesRegulated l, militaryRegulated l, lay1998 l,
     militaryLay1998 l]

/-- The bench, from 25 December 1999 to 26 December 2000. -/
def bench1999 : Local → List Route :=
  fun l =>
    [president1998 l, vice1998 l, judgesRegulated l, militaryRegulated l, lay1999 l,
     militaryLay1999 l]

/-- The bench, from 27 December 2000 to 8 May 2003. -/
def bench2000 : Local → List Route :=
  fun l =>
    [president1998 l, vice1998 l, militaryVice2000 l, judgesRegulated l, militaryRegulated l,
     lay1999 l, militaryLay1999 l]

/-- The bench, from 9 May 2003 to 9 April 2019. -/
def bench2003 : Local → List Route :=
  fun l =>
    [president1998 l, vice1998 l, judgesRegulated l, military2003 l, lay1999 l, militaryLay2003 l]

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
    [president2022 l, vice2022 l, judges2022 l, lay2022 l]

/-- The bench in a disciplinary proceeding begun before 1 January 2022, with the Assembly electing.
-/
def benchProceeding : Local → List Route :=
  fun l =>
    [president2022 l, vice2022 l, judgesProceeding l, lay2022 l]

/-- The bench since 1 January 2022, with the Consejo de Estado electing all but the court's
President. -/
def benchByCouncil2022 : Local → List Route :=
  fun l =>
    [president2022 l, viceByCouncil2022 l, judgesByCouncil2022 l, layByCouncil2022 l]

/-- The bench in a disciplinary proceeding begun before 1 January 2022, with the Consejo de Estado
electing all but the court's President. -/
def benchProceedingByCouncil : Local → List Route :=
  fun l =>
    [president2022 l, viceByCouncil2022 l, judgesProceedingByCouncil l, layByCouncil2022 l]

/-- The election falls between two sessions of the Assembly, until 1 February 1998. -/
def council1998 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The election falls between two sessions of the National Assembly."
    basis := [l42direct, l48, l42entry, l54, l52vacancy, l2final, s44lay, s44military, s47, s47rest,
              l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
              l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126,
              k89, k90, r97, l5repeals, y96, f29]
    applies := fun _ l => l.elector == .council
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1998 l)
            [l42direct, l48, l42entry, l54, l52vacancy, l2final, s44lay, s44military, s47, s47rest,
             l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12,
             l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89,
             k90, r97, l5repeals, y96, f29] }
        [l42direct, l48, l42entry, l54, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17,
         l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12,
         l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89, k90,
         r97, l5repeals, y96, f29] }

/-- The election falls between two sessions of the Assembly, from 2 February 1998 to 24 December
1999. -/
def councilRegulated : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The election falls between two sessions of the National Assembly."
    basis := [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
              l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
              l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89, k90, r97,
              w10, w11, w93, w98, w104, f29]
    applies := fun _ l => l.elector == .council
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchRegulated l)
            [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
             l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
             l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89, k90, r97,
             w10, w11, w93, w98, w104, f29] }
        [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
         l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
         l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89, k90, r97, w10,
         w11, w93, w98, w104, f29] }

/-- The election falls between two sessions of the Assembly, from 25 December 1999 to 26
December 2000. -/
def council1999 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The election falls between two sessions of the National Assembly."
    basis := [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
              l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
              l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89,
              k90, r97, w10, w11, w93, w98, w104, f29]
    applies := fun _ l => l.elector == .council
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1999 l)
            [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
             l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
             l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89,
             k90, r97, w10, w11, w93, w98, w104, f29] }
        [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
         l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
         l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89, k90,
         r97, w10, w11, w93, w98, w104, f29] }

/-- The election falls between two sessions of the Assembly, from 27 December 2000 to 8 May
2003. -/
def council2000 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The election falls between two sessions of the National Assembly."
    basis := [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
              l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
              l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89,
              k90, r97, w10, w11, w93, w98, w104, f22, f29, j2head, j2elect, j1final, j2final]
    applies := fun _ l => l.elector == .council
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2000 l)
            [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
             l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
             l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89,
             k90, r97, w10, w11, w93, w98, w104, f22, f29, j2head, j2elect, j1final, j2final] }
        [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
         l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
         l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89, k90,
         r97, w10, w11, w93, w98, w104, f22, f29, j2head, j2elect, j1final, j2final] }

/-- The election falls between two sessions of the Assembly, from 9 May 2003 to 9 April 2019. -/
def council2003 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The election falls between two sessions of the National Assembly."
    basis := [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17,
              l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
              l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23,
              k74, k75, k126, k89, k90, r97, w10, w11, w93, w98, m12, w104]
    applies := fun _ l => l.elector == .council
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2003 l)
            [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17,
             l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
             l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23,
             k74, k75, k126, k89, k90, r97, w10, w11, w93, w98, m12, w104] }
        [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17,
         l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12,
         l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75,
         k126, k89, k90, r97, w10, w11, w93, w98, m12, w104] }

/-- A lay judge elected to a vacancy, until 1 February 1998. -/
def vacancy1998 : Exception Local Answer :=
  { name := "lay-vacancy"
    summary := "A lay judge is elected to a vacancy, for what is left of the mandate."
    basis := [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
              r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74,
              k75, k126, k89, k90, l5repeals, y96, f29]
    applies := fun _ l => l.lay == .vacancy && l.elector == .assembly
      && l.entry == .competition
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1998 l)
            [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
             r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74,
             k75, k126, k89, k90, l5repeals, y96, f29] }
        [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47,
         r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126,
         k89, k90, l5repeals, y96, f29] }

/-- A lay judge elected to a vacancy, from 2 February 1998 to 24 December 1999. -/
def vacancyRegulated : Exception Local Answer :=
  { name := "lay-vacancy"
    summary := "A lay judge is elected to a vacancy, for what is left of the mandate."
    basis := [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
              r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74,
              k75, k126, k89, k90, w10, w11, w93, w98, w104, f29]
    applies := fun _ l => l.lay == .vacancy && l.elector == .assembly
      && !(l.entry == .direct)
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchRegulated l)
            [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
             r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74,
             k75, k126, k89, k90, w10, w11, w93, w98, w104, f29] }
        [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47,
         r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126,
         k89, k90, w10, w11, w93, w98, w104, f29] }

/-- A lay judge elected under the Ley No. 70 of 1990, until 1 February 1998. -/
def heldOver1998 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge elected under the law of 1990 serves out that mandate."
    basis := [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges, l45military,
              l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts,
              l20, l67hears, l42, l42except, k74, k75, k126, k89, k90, l5repeals, y96, f29]
    applies := fun _ l => (l.lay == .heldOver || l.lay == .heldOverVacancy)
      && l.elector == .assembly
      && l.entry == .competition
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1998 l)
            [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges, l45military, l49,
             l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
             l67hears, l42, l42except, k74, k75, k126, k89, k90, l5repeals, y96, f29] }
        [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges, l45military, l49,
         l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
         l67hears, l42, l42except, k74, k75, k126, k89, k90, l5repeals, y96, f29] }

/-- A lay judge elected under the Ley No. 70 of 1990, from 2 February 1998 to 24 December 1999. -/
def heldOverRegulated : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge elected under the law of 1990 serves out that mandate."
    basis := [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges, l45military,
              l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts,
              l20, l67hears, l42, l42except, k74, k75, k126, k89, k90, w10, w11, w93, w98, w104,
              f29]
    applies := fun _ l => (l.lay == .heldOver || l.lay == .heldOverVacancy)
      && l.elector == .assembly
      && !(l.entry == .direct)
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchRegulated l)
            [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges, l45military, l49,
             l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
             l67hears, l42, l42except, k74, k75, k126, k89, k90, w10, w11, w93, w98, w104, f29] }
        [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges, l45military, l49,
         l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
         l67hears, l42, l42except, k74, k75, k126, k89, k90, w10, w11, w93, w98, w104, f29] }

/-- A lay judge elected to a vacancy, from 25 December 1999 to 26 December 2000. -/
def vacancy1999 : Exception Local Answer :=
  { name := "lay-vacancy"
    summary := "A lay judge is elected to a vacancy, for what is left of the mandate."
    basis := [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
              r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5,
              e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, w104, f29]
    applies := fun _ l => l.lay == .vacancy && l.elector == .assembly
      && !(l.entry == .direct)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1999 l)
            [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
             r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5,
             e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, w104, f29] }
        [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47,
         r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74,
         k75, k126, k89, k90, w10, w11, w93, w98, w104, f29] }

/-- A lay judge elected to a vacancy, from 27 December 2000 to 8 May 2003. -/
def vacancy2000 : Exception Local Answer :=
  { name := "lay-vacancy"
    summary := "A lay judge is elected to a vacancy, for what is left of the mandate."
    basis := [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
              r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5,
              e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, w104, f22, f29, j2head, j2elect,
              j1final, j2final]
    applies := fun _ l => l.lay == .vacancy && l.elector == .assembly
      && !(l.entry == .direct)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2000 l)
            [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
             r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5,
             e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, w104, f22, f29, j2head, j2elect,
             j1final, j2final] }
        [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47,
         r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74,
         k75, k126, k89, k90, w10, w11, w93, w98, w104, f22, f29, j2head, j2elect, j1final,
         j2final] }

/-- A lay judge elected to a vacancy, from 9 May 2003 to 9 April 2019. -/
def vacancy2003 : Exception Local Answer :=
  { name := "lay-vacancy"
    summary := "A lay judge is elected to a vacancy, for what is left of the mandate."
    basis := [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes,
              l67, r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42,
              l42except, e5, e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, m12, w104]
    applies := fun _ l => l.lay == .vacancy && l.elector == .assembly
      && !(l.entry == .direct)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2003 l)
            [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes,
             l67, r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42,
             l42except, e5, e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, m12, w104] }
        [l52vacancy, l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
         r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5,
         e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, m12, w104] }

/-- A lay judge elected under the Ley No. 70 of 1990, from 25 December 1999 to 26 December 2000. -/
def heldOver1999 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge elected under the law of 1990 serves out that mandate."
    basis := [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges, l45military,
              l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts,
              l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89, k90, w10, w11, w93, w98,
              w104, f29]
    applies := fun _ l => (l.lay == .heldOver || l.lay == .heldOverVacancy)
      && l.elector == .assembly
      && !(l.entry == .direct)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1999 l)
            [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges, l45military, l49,
             l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
             l67hears, l42, l42except, e5, e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, w104,
             f29] }
        [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges, l45military, l49,
         l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
         l67hears, l42, l42except, e5, e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, w104,
         f29] }

/-- A lay judge elected under the Ley No. 70 of 1990, from 27 December 2000 to 8 May 2003. -/
def heldOver2000 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge elected under the law of 1990 serves out that mandate."
    basis := [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges, l45military,
              l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts,
              l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89, k90, w10, w11, w93, w98,
              w104, f22, f29, j2head, j2elect, j1final, j2final]
    applies := fun _ l => (l.lay == .heldOver || l.lay == .heldOverVacancy)
      && l.elector == .assembly
      && !(l.entry == .direct)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2000 l)
            [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges, l45military, l49,
             l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
             l67hears, l42, l42except, e5, e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, w104,
             f22, f29, j2head, j2elect, j1final, j2final] }
        [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges, l45military, l49,
         l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts, l20,
         l67hears, l42, l42except, e5, e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, w104, f22,
         f29, j2head, j2elect, j1final, j2final] }

/-- A lay judge elected under the Ley No. 70 of 1990, from 9 May 2003 to 9 April 2019. -/
def heldOver2003 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge elected under the law of 1990 serves out that mandate."
    basis := [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges,
              l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
              l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126,
              k89, k90, w10, w11, w93, w98, m12, w104]
    applies := fun _ l => (l.lay == .heldOver || l.lay == .heldOverVacancy)
      && l.elector == .assembly
      && !(l.entry == .direct)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2003 l)
            [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges,
             l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
             l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126,
             k89, k90, w10, w11, w93, w98, m12, w104] }
        [l2final, s44lay, s44military, s47, s47rest, l17, l45heads, l45judges, l45military,
         l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special, l19approves, l19posts,
         l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89, k90, w10, w11, w93,
         w98, m12, w104] }

/-- The Consejo de Estado elects between sessions, from 10 April 2019 to 15 January 2020. -/
def council2019 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elects all but the President, between sessions."
    basis := [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l42, l12,
    l1special, c109president, c109judges, c109revoke, c110, c110quorum, c122, c122only, c123, c125,
    c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20, l45heads, l45judges, l45military,
    l49, l52, l52lay, l67causes, l67, l67hears, e23, l42entry, l54, c120, c122report, ix50,
    ix50judges, w10, w11, w93, w98, m12, w104]
    applies := fun _ l => l.elector == .council
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchByCouncil2019 l)
            [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l42, l12,
            l1special, c109president, c109judges, c109revoke, c110, c110quorum, c122, c122only,
            c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20, l45heads,
            l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, l42entry, l54,
            c120, c122report, ix50, ix50judges, w10, w11, w93, w98, m12, w104] }
        [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l42, l12,
        l1special, c109president, c109judges, c109revoke, c110, c110quorum, c122, c122only, c123,
        c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20, l45heads, l45judges,
        l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, l42entry, l54, c120,
        c122report, ix50, ix50judges, w10, w11, w93, w98, m12, w104] }

/-- A lay judge elected to a vacancy, from 10 April 2019 to 15 January 2020. -/
def vacancy2019 : Exception Local Answer :=
  { name := "lay-vacancy"
    summary := "A lay judge is elected to a vacancy, for what is left of the mandate."
    basis := [l52vacancy, l42, l12, l1special, c109president, c109judges, c109revoke, c110,
       c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves,
       l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears,
       e23, w10, w11, w93, w98, m12, w104]
    applies := fun _ l => l.lay == .vacancy && l.elector == .assembly && !(l.entry == .direct)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2019 l)
            [l52vacancy, l42, l12, l1special, c109president, c109judges, c109revoke, c110,
             c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17,
             l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
             l67causes, l67, l67hears, e23, w10, w11, w93, w98, m12, w104] }
        [l52vacancy, l42, l12, l1special, c109president, c109judges, c109revoke, c110, c110quorum,
         c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
         l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, w10,
         w11, w93, w98, m12, w104] }

/-- A lay judge elected under the Ley No. 70 of 1990, from 10 April 2019 to 15 January 2020. -/
def heldOver2019 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge elected under the law of 1990 serves out that mandate."
    basis := [l2final, s44lay, s44military, s47, s47rest, l42, l12, l1special, c109president,
    c109judges, c109revoke, c110,
       c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves,
       l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears,
       e23, w10, w11, w93, w98, m12, w104]
    applies := fun _ l => (l.lay == .heldOver || l.lay == .heldOverVacancy)
      && l.elector == .assembly && !(l.entry == .direct)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2019 l)
            [l2final, s44lay, s44military, s47, s47rest, l42, l12, l1special, c109president,
            c109judges, c109revoke, c110, c110quorum,
             c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts,
             l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears,
             e23, w10, w11, w93, w98, m12, w104] }
        [l2final, s44lay, s44military, s47, s47rest, l42, l12, l1special, c109president,
        c109judges, c109revoke, c110, c110quorum,
         c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
         l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, w10,
         w11, w93, w98, m12, w104] }

/-- The Consejo de Estado elects between sessions, from 16 January 2020 to 31 December 2021. -/
def council2020 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elects all but the President, between sessions."
    basis := [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l42, l12,
    l1special, c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128,
    c148, c149, c150, c155, l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49,
    l52, l52lay, l67causes, l67, l67hears, e23, n21, n22, n108, n262, n308, l42entry, l54, c120,
    c122report, n188, n308report, ix50, ix50judges, w10, w11, w93, w98, m12, w104]
    applies := fun _ l => l.elector == .council
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchByCouncil2020 l)
            [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l42, l12,
            l1special, c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123,
            c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20, l45heads,
            l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, n21, n22, n108,
            n262, n308, l42entry, l54, c120, c122report, n188, n308report, ix50, ix50judges, w10,
            w11, w93, w98, m12, w104] }
        [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l42, l12,
        l1special, c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125,
        c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20, l45heads, l45judges,
        l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, n21, n22, n108, n262, n308,
        l42entry, l54, c120, c122report, n188, n308report, ix50, ix50judges, w10, w11, w93, w98,
        m12, w104] }

/-- A lay judge elected to a vacancy, from 16 January 2020 to 31 December 2021. -/
def vacancy2020 : Exception Local Answer :=
  { name := "lay-vacancy"
    summary := "A lay judge is elected to a vacancy, for what is left of the mandate."
    basis := [l52vacancy, l42, l12, l1special, c109president, c109judges, c109revoke, c110quorum,
       c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
       l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, n21, n22,
       n108, n262, n308, w10, w11, w93, w98, m12, w104]
    applies := fun _ l => l.lay == .vacancy && l.elector == .assembly && !(l.entry == .direct)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2020 l)
            [l52vacancy, l42, l12, l1special, c109president, c109judges, c109revoke, c110quorum,
             c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts,
             l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears,
             e23, n21, n22, n108, n262, n308, w10, w11, w93, w98, m12, w104] }
        [l52vacancy, l42, l12, l1special, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
         l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, n21,
         n22, n108, n262, n308, w10, w11, w93, w98, m12, w104] }

/-- A lay judge elected under the Ley No. 70 of 1990, from 16 January 2020 to 31 December 2021. -/
def heldOver2020 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge elected under the law of 1990 serves out that mandate."
    basis := [l2final, s44lay, s44military, s47, s47rest, l42, l12, l1special, c109president,
    c109judges, c109revoke, c110quorum,
       c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
       l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, n21, n22,
       n108, n262, n308, w10, w11, w93, w98, m12, w104]
    applies := fun _ l => (l.lay == .heldOver || l.lay == .heldOverVacancy)
      && l.elector == .assembly && !(l.entry == .direct)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2020 l)
            [l2final, s44lay, s44military, s47, s47rest, l42, l12, l1special, c109president,
            c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
             l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23,
             n21, n22, n108, n262, n308, w10, w11, w93, w98, m12, w104] }
        [l2final, s44lay, s44military, s47, s47rest, l42, l12, l1special, c109president,
        c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
         l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23, n21,
         n22, n108, n262, n308, w10, w11, w93, w98, m12, w104] }

/-- The Consejo de Estado elects between sessions, since 1 January 2022. -/
def council2022 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elects all but the President, between sessions."
    basis := [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
       c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
       t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
       t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142,
       t142own, c120, c122report, n188, n308report, ix50, ix50judges, w104]
    applies := fun _ l => l.elector == .council &&
      (l.began == .current || l.began == .januaryProceeding || l.began == .januaryRevocation)
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchByCouncil2022 l)
            [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
             t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35,
             t78, t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
             t128, t142, t142own, c120, c122report, n188, n308report, ix50, ix50judges, w104] }
        [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
         t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
         t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
         t142, t142own, c120, c122report, n188, n308report, ix50, ix50judges, w104] }

/-- A revocation begun before 1 January 2022, which either law can be read to govern. -/
def revocation2022 : Exception Local Answer :=
  { name := "earlier-revocation"
    summary := "A revocation begun before the Ley 140 came into force has not ended."
    basis := [t2transitional, t68direct, t3transitional, c109president, c109judges, c109revoke,
       c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262,
       n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32,
       t35, t78, t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
       t128, t142, t142own, c120, c122report, n188, n308report, ix50, ix50judges, l12, l1special,
       l67, w104]
    applies := fun _ l => (l.began == .revocation || l.began == .military)
      && !(l.elector == .exceptional)
    outcome := fun _ l =>
      .determined
        { routes := .determined (if l.elector == .council then benchByCouncil2022 l
            else bench2022 l)
            [t2transitional, t68direct, t3transitional, c109president, c109judges, c109revoke,
             c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108,
             n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves,
             t29posts, t32, t35, t78, t79president, t79judges, t79magistrate, t120causes, t120,
             t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188, n308report, ix50,
             ix50judges, l12, l1special, l67, w104] }
        [t2transitional, t68direct, t3transitional, c109president, c109judges, c109revoke,
         c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262,
         n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts,
         t32, t35, t78, t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126,
         t127, t128, t142, t142own, c120, c122report, n188, n308report, ix50, ix50judges, l12,
         l1special, l67, w104] }

/-- A disciplinary proceeding begun before 1 January 2022, which can end in no demotion. -/
def proceeding2022 : Exception Local Answer :=
  { name := "earlier-proceeding"
    summary := "A disciplinary proceeding begun before the Ley 140 can end in no demotion."
    basis := [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president,
       c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155,
       n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111, t112,
       t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate, t120causes,
       t120, t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188, n308report, ix50,
       ix50judges, w104]
    applies := fun _ l => l.began == .proceeding && !(l.elector == .exceptional)
    outcome := fun _ l =>
      .determined
        { routes := .determined (if l.elector == .council then benchProceedingByCouncil l
            else benchProceeding l)
            [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president,
             c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150,
             c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111,
             t112, t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate,
             t120causes, t120, t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188,
             n308report, ix50, ix50judges, w104] }
        [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president, c109judges,
         c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22,
         n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves,
         t29posts, t32, t35, t78, t79president, t79judges, t79magistrate, t120causes, t120,
         t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188, n308report, ix50,
         ix50judges, w104] }

/-- A professional judge chosen without the competition, until 1 February 1998. -/
def direct1998 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
              l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
              l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89, k90, f29]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1998 l)
            [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
             l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
             l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89, k90, f29] }
        [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
         l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
         l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89, k90, f29] }

/-- A professional judge chosen without the competition, from 2 February 1998 to 24 December
1999. -/
def directRegulated : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
              l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
              l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89, k90, w10,
              w11, w93, w98, w104, f29]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchRegulated l)
            [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
             l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
             l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89, k90, w10,
             w11, w93, w98, w104, f29] }
        [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
         l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
         l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89, k90, w10, w11,
         w93, w98, w104, f29] }

/-- A professional judge of a lower court is elected to this one, in the version of 1998. -/
def sitting1998 : Exception Local Answer :=
  { name := "sitting-judge"
    summary := "The judge elected already sits in a lower court."
    basis := [l42entry, l54, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
              l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
              l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89, k90,
              l5repeals, y96, f29]
    applies := fun _ l => l.entry == .sitting && l.elector == .assembly
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1998 l)
            [l42entry, l54, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
             l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
             l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89, k90,
             l5repeals, y96, f29] }
        [l42entry, l54, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
         l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
         l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89, k90, l5repeals,
         y96, f29] }

/-- A professional judge chosen without the competition, in the version of 1999. -/
def direct1999 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
              l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
              l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89,
              k90, w10, w11, w93, w98, w104, f29]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench1999 l)
            [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
             l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
             l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89,
             k90, w10, w11, w93, w98, w104, f29] }
        [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
         l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
         l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89, k90,
         w10, w11, w93, w98, w104, f29] }

/-- A professional judge chosen without the competition, in the version of 1999. -/
def direct2000 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
              l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
              l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89,
              k90, w10, w11, w93, w98, w104, f22, f29, j2head, j2elect, j1final, j2final]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2000 l)
            [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
             l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
             l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89,
             k90, w10, w11, w93, w98, w104, f22, f29, j2head, j2elect, j1final, j2final] }
        [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17, l45heads,
         l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12, l1special,
         l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75, k126, k89, k90,
         w10, w11, w93, w98, w104, f22, f29, j2head, j2elect, j1final, j2final] }

/-- A professional judge chosen without the competition, in the version of 2003. -/
def direct2003 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17,
              l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
              l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23,
              k74, k75, k126, k89, k90, w10, w11, w93, w98, m12, w104]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2003 l)
            [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17,
             l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
             l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23,
             k74, k75, k126, k89, k90, w10, w11, w93, w98, m12, w104] }
        [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l17,
         l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12,
         l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75,
         k126, k89, k90, w10, w11, w93, w98, m12, w104] }

/-- A professional judge chosen without the competition, in the version of 2019. -/
def direct2019 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l42, l12,
    l1special, c109president, c109judges,
       c109revoke, c110, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17,
       l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes,
       l67, l67hears, e23, w10, w11, w93, w98, m12, w104]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2019 l)
            [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l42, l12,
            l1special, c109president, c109judges,
             c109revoke, c110, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150,
             c155, l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52,
             l52lay, l67causes, l67, l67hears, e23, w10, w11, w93, w98, m12, w104] }
        [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l42, l12,
        l1special, c109president, c109judges,
         c109revoke, c110, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155,
         l17, l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
         l67causes, l67, l67hears, e23, w10, w11, w93, w98, m12, w104] }

/-- A professional judge chosen without the competition, in the version of 2020. -/
def direct2020 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l42, l12,
    l1special, c109president, c109judges,
       c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17,
       l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes,
       l67, l67hears, e23, n21, n22, n108, n262, n308, w10, w11, w93, w98, m12, w104]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2020 l)
            [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l42, l12,
            l1special, c109president, c109judges,
             c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17,
             l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay,
             l67causes, l67, l67hears, e23, n21, n22, n108, n262, n308, w10, w11, w93, w98, m12,
             w104] }
        [l42direct, l48, l52vacancy, l2final, s44lay, s44military, s47, s47rest, l42, l12,
        l1special, c109president, c109judges,
         c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17,
         l19approves, l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes,
         l67, l67hears, e23, n21, n22, n108, n262, n308, w10, w11, w93, w98, m12, w104] }

/-- A magistrate chosen without the competition, since 1 January 2022. -/
def direct2022 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
       c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
       t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
       t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142,
       t142own, w104]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly &&
      (l.began == .current || l.began == .januaryProceeding || l.began == .januaryRevocation)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2022 l)
            [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
             t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35,
             t78, t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
             t128, t142, t142own, w104] }
        [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
         t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
         t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
         t142, t142own, w104] }

/-- A lay judge in office on 1 January 2022, whose mandate is prolonged. -/
def heldOver2022 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge in office on 1 January 2022 stays until replaced."
    basis := [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only,
       c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69,
       t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
       t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own, w104]
    applies := fun _ l => (l.lay == .heldOver || l.lay == .heldOverVacancy)
      && l.elector == .assembly
      && !(l.entry == .direct) &&
      (l.began == .current || l.began == .januaryProceeding || l.began == .januaryRevocation)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench2022 l)
            [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only,
             c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68,
             t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
             t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
             t142, t142own, w104] }
        [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123,
         c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
         t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
         t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own,
         w104] }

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

/-- The Consejo de Estado elects between sessions, since 19 January 2022. -/
def councilRules : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elects all but the President, between sessions."
    basis := [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
       c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
       t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
       t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142,
       t142own, c120, c122report, n188, n308report, ix50, ix50judges, g23, g28, g90, g166, g172,
       g176, g180, g78]
    applies := fun _ l => l.elector == .council &&
      (l.began == .current || l.began == .januaryProceeding || l.began == .januaryRevocation)
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchRules l)
            [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
             t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35,
             t78, t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
             t128, t142, t142own, c120, c122report, n188, n308report, ix50, ix50judges, g23, g28,
             g90, g166, g172, g176, g180, g78] }
        [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
         t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
         t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
         t142, t142own, c120, c122report, n188, n308report, ix50, ix50judges, g23, g28, g90, g166,
         g172, g176, g180, g78] }

/-- A revocation begun before 1 January 2022, which goes on under the Ley No. 82, since
19 January 2022. -/
def revocationRules : Exception Local Answer :=
  { name := "earlier-revocation"
    summary := "A revocation begun before the Ley 140 came into force has not ended."
    basis := [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
       c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
       t68, t69, t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate, t126,
       t127, t128, c120, c122report, n188, n308report, ix50, ix50judges, l12, l1special, l67, g90,
       gtrans, l67causes, l67hears, g78]
    applies := fun _ l => (l.began == .revocation || l.began == .military)
      && !(l.elector == .exceptional)
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchRules l)
            [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
             t28, t68, t69, t29approves, t29posts, t32, t35, t78, t79president, t79judges,
             t79magistrate, t126, t127, t128, c120, c122report, n188, n308report, ix50, ix50judges,
             l12, l1special, l67, g90, gtrans, l67causes, l67hears, g78] }
        [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
         t68, t69, t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate,
         t126, t127, t128, c120, c122report, n188, n308report, ix50, ix50judges, l12, l1special,
         l67, g90, gtrans, l67causes, l67hears, g78] }

/-- A disciplinary proceeding begun before 1 January 2022, which can end in no demotion,
since 19 January 2022. -/
def proceedingRules : Exception Local Answer :=
  { name := "earlier-proceeding"
    summary := "A disciplinary proceeding begun before the Ley 140 can end in no demotion."
    basis := [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president,
       c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155,
       n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111, t112,
       t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate, t120causes,
       t120, t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188, n308report, ix50,
       ix50judges, g23, g28, g90, g166, g172, g176, g180, gtrans, g78]
    applies := fun _ l => l.began == .proceeding && !(l.elector == .exceptional)
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchRules l)
            [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president,
             c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150,
             c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111,
             t112, t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate,
             t120causes, t120, t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188,
             n308report, ix50, ix50judges, g23, g28, g90, g166, g172, g176, g180, gtrans, g78] }
        [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president, c109judges,
         c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22,
         n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves,
         t29posts, t32, t35, t78, t79president, t79judges, t79magistrate, t120causes, t120,
         t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188, n308report, ix50,
         ix50judges, g23, g28, g90, g166, g172, g176, g180, gtrans, g78] }

/-- A magistrate chosen without the competition, since 19 January 2022. -/
def directRules : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
       c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
       t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
       t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142,
       t142own, g23, g28, g90, g166, g172, g176, g180, g78]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly &&
      (l.began == .current || l.began == .januaryProceeding || l.began == .januaryRevocation)
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchRules l)
            [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
             t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35,
             t78, t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
             t128, t142, t142own, g23, g28, g90, g166, g172, g176, g180, g78] }
        [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
         t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
         t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
         t142, t142own, g23, g28, g90, g166, g172, g176, g180, g78] }

/-- A lay judge in office on 1 January 2022, whose mandate is prolonged, since 19 January
2022. -/
def heldOverRules : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge in office on 1 January 2022 stays until replaced."
    basis := [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only,
       c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69,
       t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
       t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own, g23,
       g28, g90, g166, g172, g176, g180, g78]
    applies := fun _ l => (l.lay == .heldOver || l.lay == .heldOverVacancy)
      && l.elector == .assembly
      && !(l.entry == .direct) &&
      (l.began == .current || l.began == .januaryProceeding || l.began == .januaryRevocation)
    outcome := fun _ l =>
      .determined
        { routes := .determined (benchRules l)
            [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only,
             c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68,
             t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
             t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
             t142, t142own, g23, g28, g90, g166, g172, g176, g180, g78] }
        [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123,
         c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
         t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
         t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own,
         g23, g28, g90, g166, g172, g176, g180, g78] }

/-- An exceptional or disaster situation, since 19 January 2022. -/
def exceptionalRules : Exception Local Answer :=
  { name := "exceptional-situation"
    summary := "An exceptional or disaster situation lasts in the country."
    basis := [c149, c218, n236, t24, t24disaster, d13]
    applies := fun _ l => l.elector == .exceptional
    outcome := fun _ _ =>
      .determined
        { routes := .undetermined [situation2022, specialRules2019] }
        [c149, c218, n236, t24, t24disaster, d13] }

/-- The Consejo de Estado as elector, from 1 February to 12 June 2022. -/
def council146 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elects all but the President, between sessions."
    basis := [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
       c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
       t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
       t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142,
       t142own, c120, c122report, n188, n308report, ix50, ix50judges, g23, g28, g90, g166, g172,
       g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62, b62judges, b104, b105, b106,
       b110, b110own, btrans, b3trans, bspecial]
    applies := fun _ l => l.elector == .council && l.began == .current
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench146 l)
            [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
             t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35,
             t78, t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
             t128, t142, t142own, c120, c122report, n188, n308report, ix50, ix50judges, g23, g28,
             g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62,
             b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, bspecial] }
        [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
         t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
         t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
         t142, t142own, c120, c122report, n188, n308report, ix50, ix50judges, g23, g28, g90, g166,
         g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62, b62judges, b104, b105,
         b106, b110, b110own, btrans, b3trans, bspecial] }

/-- A revocation begun under an earlier law, from 1 February to 12 June 2022. -/
def revocation146 : Exception Local Answer :=
  { name := "earlier-revocation"
    summary := "A revocation begun under an earlier law has not ended."
    basis := [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
       c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
       t68, t69, t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate, t126,
       t127, t128, c120, c122report, n188, n308report, ix50, ix50judges, l12, l1special, l67, g90,
       gtrans, l67causes, l67hears, g78, b23head, b23, b24, b24seats, b55, b61, b62, b62judges,
       b104, b105, b106, b110, b110own, btrans, b3trans, bspecial]
    applies := fun _ l => (l.began == .revocation || l.began == .military
        || l.began == .januaryRevocation)
      && !(l.elector == .exceptional)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench146 l)
            [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
             t28, t68, t69, t29approves, t29posts, t32, t35, t78, t79president, t79judges,
             t79magistrate, t126, t127, t128, c120, c122report, n188, n308report, ix50, ix50judges,
             l12, l1special, l67, g90, gtrans, l67causes, l67hears, g78, b23head, b23, b24,
             b24seats, b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans,
             bspecial] }
        [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
         t68, t69, t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate,
         t126, t127, t128, c120, c122report, n188, n308report, ix50, ix50judges, l12, l1special,
         l67, g90, gtrans, l67causes, l67hears, g78, b23head, b23, b24, b24seats, b55, b61, b62,
         b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, bspecial] }

/-- A disciplinary proceeding begun under an earlier law, from 1 February to 12 June 2022. -/
def proceeding146 : Exception Local Answer :=
  { name := "earlier-proceeding"
    summary := "A disciplinary proceeding begun under an earlier law ends as that law says."
    basis := [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president,
       c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155,
       n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111, t112,
       t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate, t120causes,
       t120, t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188, n308report, ix50,
       ix50judges, g23, g28, g90, g166, g172, g176, g180, gtrans, g78, b23head, b23, b24, b24seats,
       b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, bspecial]
    applies := fun _ l => (l.began == .proceeding || l.began == .januaryProceeding)
      && !(l.elector == .exceptional)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench146 l)
            [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president,
             c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150,
             c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111,
             t112, t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate,
             t120causes, t120, t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188,
             n308report, ix50, ix50judges, g23, g28, g90, g166, g172, g176, g180, gtrans, g78,
             b23head, b23, b24, b24seats, b55, b61, b62, b62judges, b104, b105, b106, b110, b110own,
             btrans, b3trans, bspecial] }
        [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president, c109judges,
         c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22,
         n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves,
         t29posts, t32, t35, t78, t79president, t79judges, t79magistrate, t120causes, t120,
         t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188, n308report, ix50,
         ix50judges, g23, g28, g90, g166, g172, g176, g180, gtrans, g78, b23head, b23, b24,
         b24seats, b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans,
         bspecial] }

/-- A magistrate chosen without the competition, from 1 February to 12 June 2022. -/
def direct146 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
       c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
       t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
       t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142,
       t142own, g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61,
       b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, bspecial]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly && l.began == .current
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench146 l)
            [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
             t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35,
             t78, t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
             t128, t142, t142own, g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24,
             b24seats, b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans,
             bspecial] }
        [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
         t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
         t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
         t142, t142own, g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats,
         b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, bspecial] }

/-- A lay judge in office when the law of the day began, from 1 February to 12 June 2022. -/
def heldOver146 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge in office when the law of the day began stays until replaced."
    basis := [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only,
       c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69,
       t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
       t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own, g23,
       g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62,
       b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, bspecial]
    applies := fun _ l => (l.lay == .heldOver || l.lay == .heldOverVacancy)
      && l.elector == .assembly
      && !(l.entry == .direct) && l.began == .current
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench146 l)
            [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only,
             c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68,
             t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
             t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
             t142, t142own, g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24,
             b24seats, b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans,
             bspecial] }
        [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123,
         c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
         t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
         t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own,
         g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62,
         b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, bspecial] }

/-- The Consejo de Estado as elector, since 13 June 2022. -/
def council426 : Exception Local Answer :=
  { name := "elected-by-council"
    summary := "The Consejo de Estado elects all but the President, between sessions."
    basis := [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
       c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
       t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
       t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142,
       t142own, c120, c122report, n188, n308report, ix50, ix50judges, ix165, g23, g28, g90, g166,
       g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62, b62judges, b104, b105,
       b106, b110, b110own, btrans, b3trans, b90, b98, b99, q64, q65, q79, q128, q130, q130asks,
       q131]
    applies := fun _ l => l.elector == .council && l.began == .current
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench426 l)
            [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
             t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35,
             t78, t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
             t128, t142, t142own, c120, c122report, n188, n308report, ix50, ix50judges, ix165, g23,
             g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62,
             b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, b90, b98, b99, q64, q65,
             q79, q128, q130, q130asks, q131] }
        [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
         t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
         t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
         t142, t142own, c120, c122report, n188, n308report, ix50, ix50judges, ix165, g23, g28, g90,
         g166, g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62, b62judges, b104,
         b105, b106, b110, b110own, btrans, b3trans, b90, b98, b99, q64, q65, q79, q128, q130,
         q130asks, q131] }

/-- A revocation begun under an earlier law, since 13 June 2022. -/
def revocation426 : Exception Local Answer :=
  { name := "earlier-revocation"
    summary := "A revocation begun under an earlier law has not ended."
    basis := [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
       c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
       t68, t69, t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate, t126,
       t127, t128, c120, c122report, n188, n308report, ix50, ix50judges, ix165, l12, l1special, l67,
       g90, gtrans, l67causes, l67hears, g78, b23head, b23, b24, b24seats, b55, b61, b62, b62judges,
       b104, b105, b106, b110, b110own, btrans, b3trans, b90, b98, b99, q64, q65, q79, q128, q130,
       q130asks, q131]
    applies := fun _ l => (l.began == .revocation || l.began == .military
        || l.began == .januaryRevocation)
      && !(l.elector == .exceptional)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench426 l)
            [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
             t28, t68, t69, t29approves, t29posts, t32, t35, t78, t79president, t79judges,
             t79magistrate, t126, t127, t128, c120, c122report, n188, n308report, ix50, ix50judges,
             ix165, l12, l1special, l67, g90, gtrans, l67causes, l67hears, g78, b23head, b23, b24,
             b24seats, b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans,
             b90, b98, b99, q64, q65, q79, q128, q130, q130asks, q131] }
        [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
         t68, t69, t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate,
         t126, t127, t128, c120, c122report, n188, n308report, ix50, ix50judges, ix165, l12,
         l1special, l67, g90, gtrans, l67causes, l67hears, g78, b23head, b23, b24, b24seats, b55,
         b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, b90, b98, b99, q64,
         q65, q79, q128, q130, q130asks, q131] }

/-- A disciplinary proceeding begun under an earlier law, since 13 June 2022. -/
def proceeding426 : Exception Local Answer :=
  { name := "earlier-proceeding"
    summary := "A disciplinary proceeding begun under an earlier law ends as that law says."
    basis := [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president,
       c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155,
       n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111, t112,
       t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate, t120causes,
       t120, t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188, n308report, ix50,
       ix50judges, ix165, g23, g28, g90, g166, g172, g176, g180, gtrans, g78, b23head, b23, b24,
       b24seats, b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, b90,
       b98, b99, q64, q65, q79, q128, q130, q130asks, q131]
    applies := fun _ l => (l.began == .proceeding || l.began == .januaryProceeding)
      && !(l.elector == .exceptional)
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench426 l)
            [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president,
             c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150,
             c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111,
             t112, t29approves, t29posts, t32, t35, t78, t79president, t79judges, t79magistrate,
             t120causes, t120, t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188,
             n308report, ix50, ix50judges, ix165, g23, g28, g90, g166, g172, g176, g180, gtrans,
             g78, b23head, b23, b24, b24seats, b55, b61, b62, b62judges, b104, b105, b106, b110,
             b110own, btrans, b3trans, b90, b98, b99, q64, q65, q79, q128, q130, q130asks, q131] }
        [t2transitional, t121, t58, l74, l56, t68direct, t3transitional, c109president, c109judges,
         c109revoke, c110quorum, c122, c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22,
         n108, n262, n308, t27, t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves,
         t29posts, t32, t35, t78, t79president, t79judges, t79magistrate, t120causes, t120,
         t120hears, t126, t127, t128, t142, t142own, c120, c122report, n188, n308report, ix50,
         ix50judges, ix165, g23, g28, g90, g166, g172, g176, g180, gtrans, g78, b23head, b23, b24,
         b24seats, b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, b90,
         b98, b99, q64, q65, q128, q130, q130asks, q131] }

/-- A magistrate chosen without the competition, since 13 June 2022. -/
def direct426 : Exception Local Answer :=
  { name := "without-competition"
    summary := "A professional judge is chosen without the competition."
    basis := [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
       c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
       t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
       t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142,
       t142own, g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61,
       b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, b90, b98, b99, q64, q65,
       q128, q130, q130asks, q131]
    applies := fun _ l => l.entry == .direct && l.elector == .assembly && l.began == .current
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench426 l)
            [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27,
             t28, t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35,
             t78, t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
             t128, t142, t142own, g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24,
             b24seats, b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans,
             b90, b98, b99, q64, q65, q79, q128, q130, q130asks, q131] }
        [t68direct, t3transitional, c109president, c109judges, c109revoke, c110quorum, c122,
         c122only, c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28,
         t68, t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
         t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
         t142, t142own, g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats,
         b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, b90, b98, b99,
         q64, q65, q79, q128, q130, q130asks, q131] }

/-- A lay judge in office when the law of the day began, since 13 June 2022. -/
def heldOver426 : Exception Local Answer :=
  { name := "lay-held-over"
    summary := "A lay judge in office when the law of the day began stays until replaced."
    basis := [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only,
       c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69,
       t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
       t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own, g23,
       g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62,
       b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, b90, b98, b99, q64, q65, q79,
       q128,
       q130, q130asks, q131]
    applies := fun _ l => (l.lay == .heldOver || l.lay == .heldOverVacancy)
      && l.elector == .assembly
      && !(l.entry == .direct) && l.began == .current
    outcome := fun _ l =>
      .determined
        { routes := .determined (bench426 l)
            [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only,
             c123, c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68,
             t69, t77, t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
             t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128,
             t142, t142own, g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24,
             b24seats, b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans, b3trans,
             b90, b98, b99, q64, q65, q79, q128, q130, q130asks, q131] }
        [t3transitional, c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123,
         c125, c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
         t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
         t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own,
         g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62,
         b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, b90, b98, b99, q64, q65,
         q128, q130, q130asks, q131] }

/-- From 1 January to 1 February 1998: the Ley No. 82/1997, before its Reglamento. -/
def underLaw82 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1998, month := 1, day := 1 }
        stop := some { year := 1998, month := 2, day := 1 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
                  l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75,
                  k126, k89, k90, l5repeals, y96, f29]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench1998 l)
                [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
                 l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75,
                 k126, k89, k90, l5repeals, y96, f29] }
            [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12,
             l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89,
             k90, l5repeals, y96, f29] }
    exceptions := [council1998, direct1998, sitting1998, vacancy1998, heldOver1998,
                   exceptional1998] }

/-- From 2 February 1998 to 24 December 1999: the Ley No. 82/1997 with its Reglamento. -/
def underRegulation : Rule Local Answer :=
  { inForce :=
      { start := { year := 1998, month := 2, day := 2 }
        stop := some { year := 1999, month := 12, day := 24 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
                  l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75,
                  k126, k89, k90, w10, w11, w93, w98, w104, f29]
        outcome := fun _ l =>
          .determined
            { routes := .determined (benchRegulated l)
                [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
                 l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75,
                 k126, k89, k90, w10, w11, w93, w98, w104, f29] }
            [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12,
             l1special, l19approves, l19posts, l20, l67hears, l42, l42except, k74, k75, k126, k89,
             k90, w10, w11, w93, w98, w104, f29] }
    exceptions := [councilRegulated, directRegulated, vacancyRegulated, heldOverRegulated,
                   exceptional1998] }

/-- From 25 December 1999 to 26 December 2000: with the Decreto-Ley No. 195/1999. -/
def underDecree195 : Rule Local Answer :=
  { inForce :=
      { start := { year := 1999, month := 12, day := 25 }
        stop := some { year := 2000, month := 12, day := 26 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
                  l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23,
                  k74, k75, k126, k89, k90, w10, w11, w93, w98, w104, f29]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench1999 l)
                [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
                 l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74,
                 k75, k126, k89, k90, w10, w11, w93, w98, w104, f29] }
            [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12,
             l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75,
             k126, k89, k90, w10, w11, w93, w98, w104, f29] }
    exceptions := [council1999, direct1999, vacancy1999, heldOver1999, exceptional1998] }

/-- From 27 December 2000 to 8 May 2003: with the Decreto-Ley No. 215/2000 on the military courts.
-/
def underDecree215 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2000, month := 12, day := 27 }
        stop := some { year := 2003, month := 5, day := 8 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
                  l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23,
                  k74, k75, k126, k89, k90, w10, w11, w93, w98, w104, f22, f29, j2head, j2elect,
                  j1final, j2final]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench2000 l)
                [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52,
                 l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74,
                 k75, k126, k89, k90, w10, w11, w93, w98, w104, f22, f29, j2head, j2elect, j1final,
                 j2final] }
            [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47, r52, l12,
             l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5, e23, k74, k75,
             k126, k89, k90, w10, w11, w93, w98, w104, f22, f29, j2head, j2elect, j1final,
             j2final] }
    exceptions := [council2000, direct2000, vacancy2000, heldOver2000, exceptional1998] }

/-- From 9 May 2003 to 9 April 2019: the Ley No. 97 of 2002, on the military
courts, is in force. -/
def underMilitaryLaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2003, month := 5, day := 9 }
        stop := some { year := 2019, month := 4, day := 9 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
                  r47, r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42,
                  l42except, e5, e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, m12,
                  w104]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench2003 l)
                [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47,
                 r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except,
                 e5, e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, m12, w104] }
            [l17, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, r47,
             r52, l12, l1special, l19approves, l19posts, l20, l67hears, l42, l42except, e5,
             e23, k74, k75, k126, k89, k90, w10, w11, w93, w98, m12, w104] }
    exceptions := [council2003, direct2003, vacancy2003, heldOver2003, exceptional1998] }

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
           l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23,
           w10, w11, w93, w98, m12, w104]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench2019 l)
                [l42, l12, l1special, c109president, c109judges, c109revoke, c110, c110quorum,
                 c122, c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves,
                 l19posts, l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67,
                 l67hears, e23, w10, w11, w93, w98, m12, w104] }
            [l42, l12, l1special, c109president, c109judges, c109revoke, c110, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
             l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23,
             w10, w11, w93, w98, m12, w104] }
    exceptions := [council2019, direct2019, vacancy2019, heldOver2019,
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
           n22, n108, n262, n308, w10, w11, w93, w98, m12, w104]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench2020 l)
                [l42, l12, l1special, c109president, c109judges, c109revoke, c110quorum, c122,
                 c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts,
                 l20, l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears,
                 e23, n21, n22, n108, n262, n308, w10, w11, w93, w98, m12, w104] }
            [l42, l12, l1special, c109president, c109judges, c109revoke, c110quorum, c122,
             c122only, c123, c125, c128, c148, c149, c150, c155, l17, l19approves, l19posts, l20,
             l45heads, l45judges, l45military, l49, l52, l52lay, l67causes, l67, l67hears, e23,
             n21, n22, n108, n262, n308, w10, w11, w93, w98, m12, w104] }
    exceptions := [council2020, direct2020, vacancy2020, heldOver2020,
                   exceptional2020] }

/-- From 1 to 18 January 2022: the Ley 140/2021, in place of the Ley No. 82/1997, before its
Reglamento. -/
def sinceLaw140 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 1, day := 1 }
        stop := some { year := 2022, month := 1, day := 18 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125,
           c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
           t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
           t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own,
           w104]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench2022 l)
                [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125,
                 c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
                 t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
                 t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
                 t128, t142, t142own, w104] }
            [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128,
             c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears,
             t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president, t79judges,
             t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own, w104] }
    exceptions := [council2022, direct2022, heldOver2022, proceeding2022,
                   revocation2022, exceptional2022] }

/-- From 19 to 31 January 2022: the Ley 140/2021 with its Reglamento. -/
def underRules : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 1, day := 19 }
        stop := some { year := 2022, month := 1, day := 31 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125,
           c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
           t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
           t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own,
           g23, g28, g90, g166, g172, g176, g180, g78]
        outcome := fun _ l =>
          .determined
            { routes := .determined (benchRules l)
                [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125,
                 c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
                 t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
                 t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
                 t128, t142, t142own, g23, g28, g90, g166, g172, g176, g180, g78] }
            [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128,
             c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears,
             t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president, t79judges,
             t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own, g23, g28,
             g90, g166, g172, g176, g180, g78] }
    exceptions := [councilRules, directRules, heldOverRules, proceedingRules,
                   revocationRules, exceptionalRules] }

/-- From 1 February to 12 June 2022: the same, with the Ley No. 146/2021 on the military courts. -/
def underMilitaryLaw146 : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 2, day := 1 }
        stop := some { year := 2022, month := 6, day := 12 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125,
           c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
           t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
           t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own,
           g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62,
           b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, bspecial]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench146 l)
                [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125,
                 c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
                 t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
                 t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
                 t128, t142, t142own, g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23,
                 b24, b24seats, b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans,
                 b3trans, bspecial] }
            [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128,
             c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears,
             t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president, t79judges,
             t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own, g23, g28,
             g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62,
             b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, bspecial] }
    exceptions := [council146, direct146, heldOver146, proceeding146,
                   revocation146, exceptionalRules] }

/-- From 13 June 2022: the same, with the regulation of the Ley No. 146. -/
def sinceMilitaryRules : Rule Local Answer :=
  { inForce :=
      { start := { year := 2022, month := 6, day := 13 } }
    general :=
      { name := "elected-by-assembly"
        summary := "The National Assembly elects every judge, on an ordinary day."
        basis := [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125,
           c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
           t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president,
           t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own,
           g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62,
           b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, b90, b98, b99, q64, q65,
           q128, q130, q130asks, q131]
        outcome := fun _ l =>
          .determined
            { routes := .determined (bench426 l)
                [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125,
                 c128, c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77,
                 t77hears, t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78,
                 t79president, t79judges, t79magistrate, t120causes, t120, t120hears, t126, t127,
                 t128, t142, t142own, g23, g28, g90, g166, g172, g176, g180, g78, b23head, b23,
                 b24, b24seats, b55, b61, b62, b62judges, b104, b105, b106, b110, b110own, btrans,
                 b3trans, b90, b98, b99, q64, q65, q79, q128, q130, q130asks, q131] }
            [c109president, c109judges, c109revoke, c110quorum, c122, c122only, c123, c125, c128,
             c148, c149, c150, c155, n21, n22, n108, n262, n308, t27, t28, t68, t69, t77, t77hears,
             t105, t110, t111, t112, t29approves, t29posts, t32, t35, t78, t79president, t79judges,
             t79magistrate, t120causes, t120, t120hears, t126, t127, t128, t142, t142own, g23, g28,
             g90, g166, g172, g176, g180, g78, b23head, b23, b24, b24seats, b55, b61, b62,
             b62judges, b104, b105, b106, b110, b110own, btrans, b3trans, b90, b98, b99, q64, q65,
             q128, q130, q130asks, q131] }
    exceptions := [council426, direct426, heldOver426, proceeding426,
                   revocation426, exceptionalRules] }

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
    versions := [underLaw82, underRegulation, underDecree195, underDecree215, underMilitaryLaw,
      underConstitution, underLaw131, sinceLaw140, underRules, underMilitaryLaw146,
      sinceMilitaryRules] }

end OWL.World.CU.Cells.GovJudiciaryApexCourt
