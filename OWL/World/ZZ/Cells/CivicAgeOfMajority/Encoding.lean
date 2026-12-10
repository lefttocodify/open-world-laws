import OWL.World.ZZ.Cells.CivicAgeOfMajority.Local

/-!
# Zedland's age of majority: the encoding

Section 4 of the Civil Status Act 2003 made a person come of age at 18. From 1 January 2026, as
the Cities Act 2025 amended it, the section leaves the age to each city, for the persons domiciled
in it, so the national answer is delegated to every tier below and each city answers for itself.
The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- Civil Status Act 2003, section 4, as enacted. -/
def s4 : Cite :=
  { source := "ZZ", provision := "civil-status-act/4", version := "2003-07-01", language := "en"
    quote := "A person comes of age at 18." }

/-- Civil Status Act 2003, section 4, as amended from 1 January 2026: the consolidated text. -/
def s4cities : Cite :=
  { source := "ZZ", provision := "civil-status-act/4", version := "2026-01-01", language := "en"
    quote := "Each city sets the age of majority for persons domiciled in it." }

/-- Until the end of 2025: one age for the whole country. -/
def nationalAge : Rule Local Answer :=
  { inForce :=
      { start := { year := 2003, month := 7, day := 1 }
        stop := some { year := 2025, month := 12, day := 31 } }
    general :=
      { name := "national-age"
        summary := "Any person."
        basis := [s4]
        outcome := fun _ _ => .determined { age := { years := 18 } } [s4] } }

/-- From 2026: each city sets the age for the persons domiciled in it. -/
def leftToCities : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 1, day := 1 } }
    general :=
      { name := "left-to-cities"
        summary := "Any person, domiciled in whichever city."
        basis := [s4cities]
        outcome := fun _ _ => .delegated .below [s4cities] } }

/-- Zedland's age-of-majority cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2003, month := 7, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [nationalAge, leftToCities] }

end OWL.World.ZZ.Cells.CivicAgeOfMajority
