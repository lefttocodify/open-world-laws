import OWL.World.ZZ.Cells.GovHeadOfStateRemoval.Local

/-!
# Zedland's removal of the President: the encoding

Article 36 of the constitution lets the Assembly remove the President for a grave breach of the
constitution, on a motion signed by at least one third of all members and adopted by at least two
thirds of all members, and the removal takes effect when the Supreme Court finds that the breach
was committed. Under article 37 the Supreme Court declares the office vacant, at the Prime
Minister's request, if the President is permanently unable to serve. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovHeadOfStateRemoval

open OWL OWL.Topics.Gov.HeadOfState.Removal.V1

/-- Constitution, article 36: the ground. -/
def a36 : Cite :=
  { source := "ZZ", provision := "constitution/36", version := "2001-01-01", language := "en"
    quote := "The Assembly may remove the President for a grave breach of this Constitution." }

/-- Constitution, article 36: the motion and the vote. -/
def a36motion : Cite :=
  { source := "ZZ", provision := "constitution/36", version := "2001-01-01", language := "en"
    quote := "A motion to remove the President must be signed by at least one third of all \
      members of the Assembly and adopted by at least two thirds of all members." }

/-- Constitution, article 36: the Supreme Court's finding. -/
def a36court : Cite :=
  { source := "ZZ", provision := "constitution/36", version := "2001-01-01", language := "en"
    quote := "The removal takes effect when the Supreme Court finds that the breach was \
      committed." }

/-- Constitution, article 37: permanent incapacity. -/
def a37 : Cite :=
  { source := "ZZ", provision := "constitution/37", version := "2001-01-01", language := "en"
    quote := "If the President is permanently unable to perform the duties of the office, the \
      Supreme Court declares the office vacant at the request of the Prime Minister." }

/-- At least one third of all members. -/
def oneThirdOfAllMembers : VoteThreshold :=
  { share := { num := 1, den := 3 }, base := .allMembers, bound := .atLeast }

/-- At least two thirds of all members. -/
def twoThirdsOfAllMembers : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- Removal for a grave breach: a third of all members move, two thirds adopt, and the Supreme
Court finds that the breach was committed. -/
def breach : Removal :=
  .forCause
    [ .initiative [.members .legislature (.share oneThirdOfAllMembers)],
      .vote .legislature [twoThirdsOfAllMembers],
      .decision .apexCourt ]

/-- Removal for permanent incapacity: the Supreme Court declares the office vacant at the Prime
Minister's request. -/
def incapacity : Removal :=
  .forCause [.initiative [.actor .headOfGovernment], .decision .apexCourt]

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "president"
        summary := "The President."
        basis := [a36, a36motion, a36court, a37]
        outcome := fun _ _ =>
          .determined { ways := .determined [breach, incapacity] [a36, a36motion, a36court, a37] }
            [a36, a36motion, a36court, a37] } }

/-- Zedland's head-of-state removal cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovHeadOfStateRemoval
