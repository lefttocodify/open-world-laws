import OWL.World.ZZ.Cells.GovLegislatureStructure.Local

/-!
# Zedland's legislature: the encoding

Article 20 of the constitution makes the Assembly the legislature of Zedland, with a single
chamber. Under article 22 it has 99 members, and under article 23 they are elected for a term of
four years. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovLegislatureStructure

open OWL OWL.Topics.Gov.Legislature.Structure.V1

/-- Constitution, article 20: one chamber. -/
def a20 : Cite :=
  { source := "ZZ", provision := "constitution/20", version := "2001-01-01", language := "en"
    quote := "The Assembly is the legislature of Zedland. It has a single chamber." }

/-- Constitution, article 22: the number of members. -/
def a22 : Cite :=
  { source := "ZZ", provision := "constitution/22", version := "2001-01-01", language := "en"
    quote := "The Assembly has 99 members, elected by the voters in a direct election." }

/-- Constitution, article 23: the term. -/
def a23 : Cite :=
  { source := "ZZ", provision := "constitution/23", version := "2001-01-01", language := "en"
    quote := "The members of the Assembly are elected for a term of four years." }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "assembly"
        summary := "The Assembly."
        basis := [a20, a22, a23]
        outcome := fun _ _ =>
          .determined
            { lower :=
                { seats := .determined (.exactly 99) [a22]
                  term := .determined { term := some { count := 4, unit := .year } } [a23] }
              upper := .notApplicable "The Assembly has a single chamber." [a20] }
            [a20, a22, a23] } }

/-- Zedland's legislature-structure cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovLegislatureStructure
