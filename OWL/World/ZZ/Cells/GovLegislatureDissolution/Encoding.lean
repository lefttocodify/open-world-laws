import OWL.World.ZZ.Cells.GovLegislatureDissolution.Local

/-!
# Zedland's dissolution of the Assembly: the encoding

Article 26 of the constitution lets the President dissolve the Assembly on the proposal of the
Prime Minister, but not within one year of its election, nor during a state of emergency. The law
is invented.
-/

namespace OWL.World.ZZ.Cells.GovLegislatureDissolution

open OWL OWL.Topics.Gov.Legislature.Dissolution.V1

/-- Constitution, article 26: the power to dissolve. -/
def a26 : Cite :=
  { source := "ZZ", provision := "constitution/26", version := "2001-01-01", language := "en"
    quote := "The President may dissolve the Assembly on the proposal of the Prime Minister." }

/-- Constitution, article 26: when the Assembly may not be dissolved. -/
def a26bars : Cite :=
  { source := "ZZ", provision := "constitution/26", version := "2001-01-01", language := "en"
    quote := "The Assembly may not be dissolved within one year of its election, nor during a \
      state of emergency." }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "assembly"
        summary := "The Assembly."
        basis := [a26, a26bars]
        outcome := fun _ _ =>
          .determined
            { ways := .determined
                [ { ground := .discretion
                    steps := [.initiative [.actor .headOfGovernment], .decision .headOfState] } ]
                [a26]
              bars := .determined [.afterElection { count := 1, unit := .year }, .emergency]
                [a26bars] }
            [a26, a26bars] } }

/-- Zedland's dissolution cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovLegislatureDissolution
