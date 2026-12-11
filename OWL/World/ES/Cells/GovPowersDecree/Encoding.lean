import OWL.World.ES.Cells.GovPowersDecree.Local

/-!
# Spain's decree: the encoding

Article 86.1 of the Constitution lets the Government make decree-laws, which may not touch the
basic institutions of the State, the rights, duties and freedoms of title I, the regime of the
Autonomous Communities or the general electoral law. Under article 86.2 the Congreso de los
Diputados must vote on each within thirty days, and article 79 gives the majority and the quorum
for its vote. Article 78.2 has the Congress's standing committee take on that power once the
Congress is dissolved or its term has expired. From 24 February 1982, articles 79.1 and 78.1 of the
Congress's Standing Orders give the majority and the quorum for the standing committee's vote.
-/

namespace OWL.World.ES.Cells.GovPowersDecree

open OWL OWL.Topics.Gov.Powers.Decree.V1

/-- Constitution, article 86.1: the Government's decree-laws, and the matters they may not
touch. -/
def a86 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-86", version := "1978-12-29"
    language := "es"
    quote := "En caso de extraordinaria y urgente necesidad, el Gobierno podrá dictar \
      disposiciones legislativas provisionales que tomarán la forma de Decretos-leyes y que no \
      podrán afectar al ordenamiento de las instituciones básicas del Estado, a los derechos, \
      deberes y libertades de los ciudadanos regulados en el Título I, al régimen de las \
      Comunidades Autónomas ni al Derecho electoral general." }

/-- Constitution, article 86.2: the Congress's vote within thirty days. -/
def a86vote : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-86", version := "1978-12-29"
    language := "es"
    quote := "Los Decretos-leyes deberán ser inmediatamente sometidos a debate y votación de \
      totalidad al Congreso de los Diputados, convocado al efecto si no estuviere reunido, en el \
      plazo de los treinta días siguientes a su promulgación." }

/-- Constitution, article 86.2: the Congress must decide within that period. -/
def a86decide : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-86", version := "1978-12-29"
    language := "es"
    quote := "El Congreso habrá de pronunciarse expresamente dentro de dicho plazo sobre su \
      convalidación o derogación" }

/-- Constitution, article 79.1: the quorum. -/
def a79quorum : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-79", version := "1978-12-29"
    language := "es"
    quote := "Para adoptar acuerdos, las Cámaras deben estar reunidas reglamentariamente y con \
      asistencia de la mayoría de sus miembros." }

/-- Constitution, article 79.2: the majority. -/
def a79majority : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-79", version := "1978-12-29"
    language := "es"
    quote := "Dichos acuerdos, para ser válidos, deberán ser aprobados por la mayoría de los \
      miembros presentes" }

/-- Constitution, article 78.2: the standing committee takes on the Congress's powers under
article 86. -/
def a78 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-78", version := "1978-12-29"
    language := "es"
    quote := "la de asumir las facultades que correspondan a las Cámaras, de acuerdo con los \
      artículos 86 y 116, en caso de que éstas hubieren sido disueltas o hubiere expirado su \
      mandato" }

/-- The Congress's Standing Orders, article 79.1: the majority of the members present of the
body that votes. -/
def rc79 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-79", version := "1982-02-24"
    language := "es"
    quote := "Los acuerdos, para ser válidos, deberán ser aprobados por la mayoría simple de los \
      miembros presentes del órgano correspondiente" }

/-- The Congress's Standing Orders, article 78.1: the quorum of the chamber and of its bodies. -/
def rc78 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-78", version := "1982-02-24"
    language := "es"
    quote := "Para adoptar acuerdos, la Cámara y sus órganos deberán estar reunidos \
      reglamentariamente y con asistencia de la mayoría de sus miembros." }

/-- More than half of the members present. -/
def majorityOfPresent : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }

/-- More than half of all the members, present. -/
def majorityOfAllMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- The Government makes a decree-law. -/
def made : Outcome (List Step) :=
  .determined [.decision .cabinet] [a86]

/-- What a decree-law may not touch. -/
def excluded : Outcome (Among Matter) :=
  .determined
    (.allBut
      [.institutions, .rights, .other "deberes de los ciudadanos regulados en el Título I",
        .regions, .elections])
    [a86]

/-- Before the Congress's Standing Orders of 1982: how the standing committee votes is a gap. -/
def dissolvedBefore : Exception Local Answer :=
  { name := "congress-dissolved"
    summary := "The Congress has been dissolved, or its term has expired."
    basis := [a86, a86vote, a86decide, a78]
    applies := fun _ l => l.dissolved
    outcome := fun _ _ =>
      .determined
        { make := made
          matters := excluded
          approve := .undetermined
            [.gap "the Congress's provisional Standing Orders of 13 October 1977, which may set \
              how its standing committee votes, and which the text mirror does not hold"] }
        [a86, a86vote, a86decide, a78] }

/-- From the Congress's Standing Orders of 1982: the standing committee votes within the thirty
days. -/
def dissolvedSince : Exception Local Answer :=
  { name := "congress-dissolved"
    summary := "The Congress has been dissolved, or its term has expired."
    basis := [a86, a86vote, a86decide, a78, rc78, rc79]
    applies := fun _ l => l.dissolved
    outcome := fun _ _ =>
      .determined
        { make := made
          matters := excluded
          approve := .determined
            [ .deadline { count := 30, unit := .unqualifiedDay } .unstated,
              .vote (.other "Diputación Permanente") [majorityOfPresent] [majorityOfAllMembers] ]
            [a86vote, a86decide, a78, rc78, rc79] }
        [a86, a86vote, a86decide, a78, rc78, rc79] }

/-- The Constitution alone, before the Congress's Standing Orders of 1982. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1982, month := 2, day := 23 } }
    general :=
      { name := "decree-law"
        summary := "A decree-law, with the Congress in office."
        basis := [a86, a86vote, a86decide, a79quorum, a79majority]
        outcome := fun _ _ =>
          .determined
            { make := made
              matters := excluded
              approve := .determined
                [ .deadline { count := 30, unit := .unqualifiedDay } .unstated,
                  .vote .lowerChamber [majorityOfPresent] [majorityOfAllMembers] ]
                [a86vote, a86decide, a79quorum, a79majority] }
            [a86, a86vote, a86decide, a79quorum, a79majority] }
    exceptions := [dissolvedBefore] }

/-- The Constitution and the Congress's Standing Orders of 1982. -/
def since1982 : Rule Local Answer :=
  { inForce := { start := { year := 1982, month := 2, day := 24 } }
    general :=
      { name := "decree-law"
        summary := "A decree-law, with the Congress in office."
        basis := [a86, a86vote, a86decide, a79quorum, a79majority]
        outcome := fun _ _ =>
          .determined
            { make := made
              matters := excluded
              approve := .determined
                [ .deadline { count := 30, unit := .unqualifiedDay } .unstated,
                  .vote .lowerChamber [majorityOfPresent] [majorityOfAllMembers] ]
                [a86vote, a86decide, a79quorum, a79majority] }
            [a86, a86vote, a86decide, a79quorum, a79majority] }
    exceptions := [dissolvedSince] }

/-- Spain's decree cell. The standard question asks about a Congress in office. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => { dissolved := false }
    versions := [since1978, since1982] }

end OWL.World.ES.Cells.GovPowersDecree
