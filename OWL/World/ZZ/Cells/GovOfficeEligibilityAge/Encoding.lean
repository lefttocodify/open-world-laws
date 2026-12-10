import OWL.World.ZZ.Cells.GovOfficeEligibilityAge.Local

/-!
# Zedland's eligibility ages: the encoding

Article 32 of the constitution sets 40 as the minimum age to be elected President and article 21
sets 21 for the Assembly. Article 20 makes the Assembly a single chamber, so there is no upper
chamber whose age could be asked. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovOfficeEligibilityAge

open OWL OWL.Topics.Gov.Office.EligibilityAge.V1

/-- Constitution, article 20: one chamber. -/
def a20 : Cite :=
  { source := "ZZ", provision := "constitution/20", version := "2001-01-01", language := "en"
    quote := "The Assembly is the legislature of Zedland. It has a single chamber." }

/-- Constitution, article 21: the age for the Assembly. -/
def a21 : Cite :=
  { source := "ZZ", provision := "constitution/21", version := "2001-01-01", language := "en"
    quote := "A citizen who has reached the age of 21 may be elected to the Assembly." }

/-- Constitution, article 32: the age for President. -/
def a32 : Cite :=
  { source := "ZZ", provision := "constitution/32", version := "2001-01-01", language := "en"
    quote := "A citizen who has reached the age of 40 may be elected President." }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "constitutional-ages"
        summary := "Candidates for President and for the Assembly."
        basis := [a20, a21, a32]
        outcome := fun _ _ =>
          .determined
            { headOfState := .determined { years := 40 } [a32]
              lowerChamber := .determined { years := 21 } [a21]
              upperChamber := .notApplicable "Zedland's legislature has a single chamber." [a20] }
            [a20, a21, a32] } }

/-- Zedland's eligibility-age cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovOfficeEligibilityAge
