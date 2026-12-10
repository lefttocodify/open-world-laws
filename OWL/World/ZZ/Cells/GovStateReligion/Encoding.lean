import OWL.World.ZZ.Cells.GovStateReligion.Local

/-!
# Zedland's state religion: the encoding

Article 11 of the constitution says that Zedland has no state religion, and that no one may be
required to profess a religion to hold a public office. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovStateReligion

open OWL OWL.Topics.Gov.StateReligion.V1

/-- Constitution, article 11: no state religion. -/
def a11 : Cite :=
  { source := "ZZ", provision := "constitution/11", version := "2001-01-01", language := "en"
    quote := "Zedland has no state religion." }

/-- Constitution, article 11: no religious test for office. -/
def a11office : Cite :=
  { source := "ZZ", provision := "constitution/11", version := "2001-01-01", language := "en"
    quote := "No one may be required to profess a religion to hold a public office." }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "no-state-religion"
        summary := "Zedland."
        basis := [a11, a11office]
        outcome := fun _ _ =>
          .determined
            { religion := .determined none [a11]
              tests := .determined [] [a11office] }
            [a11, a11office] } }

/-- Zedland's state-religion cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovStateReligion
