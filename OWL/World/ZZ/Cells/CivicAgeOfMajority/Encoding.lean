import OWL.World.ZZ.Cells.CivicAgeOfMajority.Local

/-!
# Zedland's age of majority: the encoding

Section 4 of the Civil Status Act 2003 made a person come of age at 18. From 1 January 2026, as
the Cities Act 2025 amended it, the section leaves the age to each city, for the persons domiciled
in it, so the national answer is delegated to every tier below and each city answers for itself. A
person domiciled in no city is left with no rule. The law is invented.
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

/-- Where the law was searched for the age of a person domiciled in no city, and for what. Declared
with `abbrev`, so that the proofs that a branch and an answer rest on something see through the name
to the list. -/
abbrev searches : List String :=
  ["text mirror, ZZ at 73bd99d, every text: majority, of age, domicil, marri, foreign"]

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

/-- A person domiciled in no city. The amended section leaves the age to each city for the persons
domiciled in it alone, and no other text sets an age, so no rule sets theirs. -/
def noCity : Exception Local Answer :=
  { name := "no-city"
    summary := "A person domiciled in no city of Zedland."
    basis := [s4cities]
    searched := searches
    applies := fun _ l => l.noCity
    outcome := fun _ _ => .noRule searches [s4cities] }

/-- From 2026: each city sets the age for the persons domiciled in it. -/
def leftToCities : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 1, day := 1 } }
    general :=
      { name := "left-to-cities"
        summary := "Any person domiciled in a city, whichever it is."
        basis := [s4cities]
        outcome := fun _ _ => .delegated .below [s4cities] }
    exceptions := [noCity] }

/-- Zedland's age-of-majority cell. The standard person is domiciled in a city. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2003, month := 7, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { noCity := false }
    versions := [nationalAge, leftToCities] }

end OWL.World.ZZ.Cells.CivicAgeOfMajority
