import OWL.World.ZZ.Cells.GovLegislatureSelection.Local

/-!
# Zedland's Assembly's members: the encoding

Under article 22 of the constitution, all 99 members of the Assembly are elected by the voters in
a direct election, and article 20 gives the Assembly a single chamber. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovLegislatureSelection

open OWL OWL.Topics.Gov.Legislature.Selection.V1

/-- Constitution, article 20: one chamber. -/
def a20 : Cite :=
  { source := "ZZ", provision := "constitution/20", version := "2001-01-01", language := "en"
    quote := "The Assembly is the legislature of Zedland. It has a single chamber." }

/-- Constitution, article 22: the members and how they are chosen. -/
def a22 : Cite :=
  { source := "ZZ", provision := "constitution/22", version := "2001-01-01", language := "en"
    quote := "The Assembly has 99 members, elected by the voters in a direct election." }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "assembly"
        summary := "The Assembly."
        basis := [a20, a22]
        outcome := fun _ _ =>
          .determined
            { lower := .determined
                [{ seats := .determined (.exactly 99) [a22], selection := .direct }] [a22]
              upper := .notApplicable "The Assembly has a single chamber." [a20] }
            [a20, a22] } }

/-- Zedland's legislature-selection cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovLegislatureSelection
