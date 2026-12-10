import OWL.World.ZZ.Cells.CivicCitizenshipByBirth.Local

/-!
# Zedland's citizenship by birth: the encoding

Section 2 of the Nationality Act 1999 makes a child born in Zedland a citizen if a parent is a
citizen or has lived lawfully in Zedland for 5 years. Section 3 makes a child born abroad a
citizen if a parent is a citizen, whichever parent it is. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicCitizenshipByBirth

open OWL OWL.Topics.Civic.Citizenship.ByBirth.V1

/-- Nationality Act 1999, section 2: birth in Zedland. -/
def s2 : Cite :=
  { source := "ZZ", provision := "nationality-act/2", version := "1999-10-01", language := "en"
    quote := "A child born in Zedland is a citizen if a parent is a citizen or has lived \
      lawfully in Zedland for 5 years." }

/-- Nationality Act 1999, section 3: birth abroad. -/
def s3 : Cite :=
  { source := "ZZ", provision := "nationality-act/3", version := "1999-10-01", language := "en"
    quote := "A child born abroad is a citizen if a parent is a citizen." }

/-- The rule since the Nationality Act came into force. -/
def since1999 : Rule Local Answer :=
  { inForce := { start := { year := 1999, month := 10, day := 1 } }
    general :=
      { name := "nationality-act"
        summary := "Any child."
        basis := [s2, s3]
        outcome := fun _ _ =>
          .determined
            { soil := .determined .conditional [s2]
              throughMother := .determined true [s3]
              throughFather := .determined true [s3] }
            [s2, s3] } }

/-- Zedland's cell for citizenship by birth. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 1999, month := 10, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since1999] }

end OWL.World.ZZ.Cells.CivicCitizenshipByBirth
