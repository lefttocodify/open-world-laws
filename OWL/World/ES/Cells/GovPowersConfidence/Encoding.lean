import OWL.World.ES.Cells.GovPowersConfidence.Local

/-!
# Spain's confidence: the encoding

Article 108 of the Constitution makes the Government answer to the Congreso de los Diputados.
Under article 113 at least a tenth of the Deputies may move a motion of censure, which names a
candidate for President of the Government and may not be voted on until five days after it is
moved, and the Congress adopts it by an absolute majority. Under article 114.2 the Government then
resigns, and the candidate is taken to hold the Congress's confidence.

From 24 February 1982 article 177.5 of the Congress's Standing Orders says that the absolute
majority is one of the members of the Congress.
-/

namespace OWL.World.ES.Cells.GovPowersConfidence

open OWL OWL.Topics.Gov.Powers.Confidence.V1

/-- Constitution, article 108: the Government answers to the Congress. -/
def a108 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-108", version := "1978-12-29"
    language := "es"
    quote := "El Gobierno responde solidariamente en su gestión política ante el Congreso de los \
      Diputados." }

/-- Constitution, article 113.1: the Congress adopts the motion by an absolute majority. -/
def a113 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-113", version := "1978-12-29"
    language := "es"
    quote := "El Congreso de los Diputados puede exigir la responsabilidad política del Gobierno \
      mediante la adopción por mayoría absoluta de la moción de censura." }

/-- Constitution, article 113.2: who may move the motion, and its candidate. -/
def a113move : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-113", version := "1978-12-29"
    language := "es"
    quote := "La moción de censura deberá ser propuesta al menos por la décima parte de los \
      Diputados, y habrá de incluir un candidato a la Presidencia del Gobierno." }

/-- Constitution, article 113.3: the wait before the vote. -/
def a113wait : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-113", version := "1978-12-29"
    language := "es"
    quote := "La moción de censura no podrá ser votada hasta que transcurran cinco días desde su \
      presentación." }

/-- Constitution, article 114.2: the Government resigns, and the candidate holds the
confidence. -/
def a114 : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-114", version := "1978-12-29"
    language := "es"
    quote := "Si el Congreso adopta una moción de censura, el Gobierno presentará su dimisión al \
      Rey y el candidato incluido en aquélla se entenderá investido de la confianza de la Cámara \
      a los efectos previstos en el artículo 99." }

/-- Standing Orders of the Congress, article 177.5, from 24 February 1982: the absolute majority
of the members of the Congress. -/
def rc177 : Cite :=
  { source := "ES", provision := "boe-a-1982-5196/articulo-177", version := "1982-02-24"
    language := "es"
    quote := "La aprobación de una moción de censura requerirá, en todo caso, el voto favorable de \
      la mayoría absoluta de los miembros del Congreso" }

/-- At least a tenth of all the Deputies. -/
def tenthOfAllMembers : VoteThreshold :=
  { share := { num := 1, den := 10 }, base := .allMembers, bound := .atLeast }

/-- More than half of all the Deputies. -/
def majorityOfAllMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- The Constitution alone, before the Congress's Standing Orders of 1982. -/
def since1978 : Rule Local Answer :=
  { inForce := { start := { year := 1978, month := 12, day := 29 },
                 stop := some { year := 1982, month := 2, day := 23 } }
    general :=
      { name := "censure"
        summary := "A motion of censure against the Government, moved in the Congress."
        basis := [a108, a113, a113move, a113wait, a114]
        outcome := fun _ _ =>
          .determined
            { motion := .determined
                [ .initiative [.members .lowerChamber (.share tenthOfAllMembers)],
                  .wait { count := 5, unit := .unqualifiedDay },
                  .vote .lowerChamber [majorityOfAllMembers] ]
                [a113move, a113wait, a113]
              follows := .determined .successor [a114] }
            [a108, a113, a113move, a113wait, a114] } }

/-- The Constitution and the Congress's Standing Orders of 1982. -/
def since1982 : Rule Local Answer :=
  { inForce := { start := { year := 1982, month := 2, day := 24 } }
    general :=
      { name := "censure"
        summary := "A motion of censure against the Government, moved in the Congress."
        basis := [a108, a113, a113move, a113wait, a114, rc177]
        outcome := fun _ _ =>
          .determined
            { motion := .determined
                [ .initiative [.members .lowerChamber (.share tenthOfAllMembers)],
                  .wait { count := 5, unit := .unqualifiedDay },
                  .vote .lowerChamber [majorityOfAllMembers] ]
                [a113move, a113wait, a113, rc177]
              follows := .determined .successor [a114] }
            [a108, a113, a113move, a113wait, a114, rc177] } }

/-- Spain's confidence cell. -/
def cell : Cell topic :=
  { jurisdiction := "ES"
    covers := { start := { year := 1978, month := 12, day := 29 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1978, since1982] }

end OWL.World.ES.Cells.GovPowersConfidence
