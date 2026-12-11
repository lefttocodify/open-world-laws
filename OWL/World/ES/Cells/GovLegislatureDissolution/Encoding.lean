import OWL.World.ES.Cells.GovLegislatureDissolution.Local

/-!
# Spain's dissolution of the legislature: the encoding

The Congreso de los Diputados may be dissolved in three ways. Under article 115.1 the King
decrees it on the proposal of the President of the Government, made after the Council of
Ministers deliberates. Under article 99.5 the King dissolves both chambers when no candidate has
won the Congress's confidence two months after the first investiture vote. Under article 168.1
the Cortes are dissolved once each chamber approves by two thirds the principle of a total
revision of the Constitution, or of one that touches its protected parts. No dissolution may be
proposed while a motion of censure is pending (article 115.2), none may come within a year of the
last but the one of article 99.5 (article 115.3), and none while a state of alarm, exception or
siege is declared (article 116.5). From 24 February 1982 article 147.2 of the Congress's Standing
Orders, and from 10 May 1994 article 158.3 of the Senate's, say that each chamber's two thirds are
of all its members. From 18 December 1997 article 21.4 a) of the Act on the Government bars an
acting President of the Government from proposing a dissolution.
-/

namespace OWL.World.ES.Cells.GovLegislatureDissolution

open OWL OWL.Topics.Gov.Legislature.Dissolution.V1

/-- Constitution, article 62 b): the King dissolves the Cortes Generales. -/
def a62 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-62", version := "1978-12-29"
    language := "es"
    quote := "Convocar y disolver las Cortes Generales y convocar elecciones en los términos \
      previstos en la Constitución." }

/-- Constitution, article 99.5: dissolution when no candidate wins the Congress's confidence. -/
def a99 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-99", version := "1978-12-29"
    language := "es"
    quote := "Si transcurrido el plazo de dos meses, a partir de la primera votación de \
      investidura, ningún candidato hubiere obtenido la confianza del Congreso, el Rey disolverá \
      ambas Cámaras y convocará nuevas elecciones con el refrendo del Presidente del Congreso." }

/-- Constitution, article 115.1: dissolution on the President of the Government's proposal. -/
def a115 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-115", version := "1978-12-29"
    language := "es"
    quote := "El Presidente del Gobierno, previa deliberación del Consejo de Ministros, y bajo su \
      exclusiva responsabilidad, podrá proponer la disolución del Congreso, del Senado o de las \
      Cortes Generales, que será decretada por el Rey." }

/-- Constitution, article 115.2: no proposal while a motion of censure is pending. -/
def a115motion : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-115", version := "1978-12-29"
    language := "es"
    quote := "La propuesta de disolución no podrá presentarse cuando esté en trámite una moción \
      de censura." }

/-- Constitution, article 115.3: no new dissolution within a year of the last. -/
def a115year : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-115", version := "1978-12-29"
    language := "es"
    quote := "No procederá nueva disolución antes de que transcurra un año desde la anterior, \
      salvo lo dispuesto en el artículo 99, apartado 5." }

/-- Constitution, article 116.5: no dissolution during a state of alarm, exception or siege. -/
def a116 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-116", version := "1978-12-29"
    language := "es"
    quote := "No podrá procederse a la disolución del Congreso mientras estén declarados algunos \
      de los estados comprendidos en el presente artículo" }

/-- Constitution, article 168.1: dissolution on approving the principle of a revision. -/
def a168 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-168", version := "1978-12-29"
    language := "es"
    quote := "Cuando se propusiere la revisión total de la Constitución o una parcial que \
      afecte al Título preliminar, al Capítulo segundo, Sección primera del Título I, o al \
      Título II, se procederá a la aprobación del principio por mayoría de dos tercios de cada \
      Cámara, y a la disolución inmediata de las Cortes." }

/-- The Congress's Standing Orders, article 147.2: two thirds of the members of the chamber. -/
def rc147 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-147", version := "1982-02-24"
    language := "es"
    quote := "Si votan a favor del principio de revisión las dos terceras partes de los miembros \
      de la Cámara" }

/-- The Senate's Standing Orders, article 158.3: two thirds of the number of Senators. -/
def rs158 : Cite :=
  { source := "ES", provision := "boe-a-1994-10830/articulo-158", version := "1994-05-10"
    language := "es"
    quote := "La aprobación del principio de reforma constitucional requerirá el voto favorable \
      de dos tercios del número de Senadores." }

/-- The Act on the Government, article 21.4 a): an acting President may not propose a
dissolution. -/
def gov21 : Cite :=
  { source := "ES", provision := "boe-a-1997-25336/articulo-21", version := "1997-12-18"
    language := "es"
    quote := "El Presidente del Gobierno en funciones no podrá ejercer las siguientes \
      facultades: a) Proponer al Rey la disolución de alguna de las Cámaras, o de las Cortes \
      Generales." }

/-- Two thirds of each chamber, read as two thirds of all its members. -/
def twoThirds : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- Article 115.1: the President of the Government proposes, after the Council of Ministers
deliberates, and the King decrees the dissolution. -/
def proposal : Way :=
  { ground := .discretion
    steps :=
      [.consultation .cabinet, .initiative [.actor .headOfGovernment], .decision .headOfState] }

/-- Article 99.5: the King dissolves when no candidate has won the Congress's confidence. -/
def investiture : Way :=
  { ground := .stated
    steps := [.decision .headOfState] }

/-- Article 168.1: each chamber approves the principle of the revision by two thirds, and the
King dissolves the Cortes, as article 62 b) gives him to do. -/
def revision : Way :=
  { ground := .stated
    steps :=
      [.vote .lowerChamber [twoThirds], .vote .upperChamber [twoThirds], .decision .headOfState] }

/-- The three ways. -/
def threeWays : List Way :=
  [proposal, investiture, revision]

/-- The Constitution's three bars. -/
def barred : Outcome (List Bar) :=
  .determined [.motionPending, .afterDissolution { count := 1, unit := .year }, .emergency]
    [a115motion, a115year, a116]

/-- The Constitution alone, before the Congress's Standing Orders of 1982. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1982, month := 2, day := 23 } }
    general :=
      { name := "congress"
        summary := "The Congreso de los Diputados."
        basis := [a115, a99, a168, a62, a115motion, a115year, a116]
        outcome := fun _ _ =>
          .determined
            { ways := .determined threeWays [a115, a99, a168, a62]
              bars := barred }
            [a115, a99, a168, a62, a115motion, a115year, a116] } }

/-- From the Congress's Standing Orders of 1982: its two thirds are of all its members. -/
def since1982 : Rule Local Answer :=
  { inForce := { start := { year := 1982, month := 2, day := 24 },
                 stop := some { year := 1994, month := 5, day := 9 } }
    general :=
      { name := "congress"
        summary := "The Congreso de los Diputados."
        basis := [a115, a99, a168, rc147, a62, a115motion, a115year, a116]
        outcome := fun _ _ =>
          .determined
            { ways := .determined threeWays [a115, a99, a168, rc147, a62]
              bars := barred }
            [a115, a99, a168, rc147, a62, a115motion, a115year, a116] } }

/-- From the Senate's Standing Orders of 1994: the Senate's two thirds are of all its members
too. -/
def since1994 : Rule Local Answer :=
  { inForce := { start := { year := 1994, month := 5, day := 10 },
                 stop := some { year := 1997, month := 12, day := 17 } }
    general :=
      { name := "congress"
        summary := "The Congreso de los Diputados."
        basis := [a115, a99, a168, rc147, rs158, a62, a115motion, a115year, a116]
        outcome := fun _ _ =>
          .determined
            { ways := .determined threeWays [a115, a99, a168, rc147, rs158, a62]
              bars := barred }
            [a115, a99, a168, rc147, rs158, a62, a115motion, a115year, a116] } }

/-- From the Act on the Government of 1997: an acting President may not propose a dissolution. -/
def since1997 : Rule Local Answer :=
  { inForce := { start := { year := 1997, month := 12, day := 18 } }
    general :=
      { name := "congress"
        summary := "The Congreso de los Diputados."
        basis := [a115, a99, a168, rc147, rs158, a62, a115motion, a115year, a116, gov21]
        outcome := fun _ _ =>
          .determined
            { ways := .determined threeWays [a115, a99, a168, rc147, rs158, a62]
              bars := .determined
                [.motionPending, .afterDissolution { count := 1, unit := .year }, .emergency,
                  .other "Presidente del Gobierno en funciones"]
                [a115motion, a115year, a116, gov21] }
            [a115, a99, a168, rc147, rs158, a62, a115motion, a115year, a116, gov21] } }

/-- Spain's dissolution cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978, since1982, since1994, since1997] }

end OWL.World.ES.Cells.GovLegislatureDissolution
