import OWL.World.ZZ.Harbour.Cells.CivicAgeOfMajority.Local

/-!
# Harbour City's age of majority: the encoding

From 1 January 2026 Zedland leaves the age of majority to its cities. Harbour City's Majority
Bylaw 2026, in force from the same day, makes a person domiciled in the city come of age at 18,
and a person who marries younger come of age on the day of the marriage. A person domiciled
elsewhere is in another class, whose age turns on where they are domiciled. The law is invented.
-/

namespace OWL.World.ZZ.Harbour.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- Majority Bylaw 2026, section 1: the age. -/
def b1 : Cite :=
  { source := "ZZ/harbour", provision := "majority-bylaw/1", version := "2026-01-01"
    language := "en"
    quote := "A person domiciled in the city comes of age at 18." }

/-- Majority Bylaw 2026, section 2: marriage. -/
def b2 : Cite :=
  { source := "ZZ/harbour", provision := "majority-bylaw/2", version := "2026-01-01"
    language := "en"
    quote := "A person domiciled in the city who marries before the age of 18 comes of age on \
      the day of the marriage." }

/-- Zedland's Civil Status Act 2003, section 4, as amended from 1 January 2026: whose age a city
sets. The text is Zedland's, not the city's. -/
def s4 : Cite :=
  { source := "ZZ", provision := "civil-status-act/4", version := "2026-01-01", language := "en"
    quote := "Each city sets the age of majority for persons domiciled in it." }

/-- A person domiciled outside the city. The bylaw speaks only of a person domiciled in the city,
and Zedland's Act leaves the age to the city of each person's domicile: theirs turns on where that
is, which the question does not say. -/
def elsewhere : Exception Local Answer :=
  { name := "domiciled-elsewhere"
    summary := "The person is domiciled outside Harbour City."
    basis := [b1, s4]
    applies := fun _ l => l.elsewhere
    outcome := fun _ _ =>
      .undetermined [.fact "where the person is domiciled, outside the city"] }

/-- A person who married before 18 came of age on the day of the marriage. The age that is
depends on when they married, which the question does not say. The bylaw says this of "a person
domiciled in the city" alone, so the branch never meets `domiciled-elsewhere`. -/
def marriedYoung : Exception Local Answer :=
  { name := "married-young"
    summary := "The person is domiciled in the city, and married before the age of 18."
    basis := [b2]
    applies := fun _ l => l.marriedYoung && !l.elsewhere
    outcome := fun _ _ => .undetermined [.fact "the person's age on the day of the marriage"] }

/-- The bylaw, from 1 January 2026. -/
def fromBylaw : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 1, day := 1 } }
    general :=
      { name := "city-age"
        summary := "Any person domiciled in the city who has not married young."
        basis := [b1]
        outcome := fun _ _ => .determined { age := { years := 18 } } [b1] }
    exceptions := [marriedYoung, elsewhere] }

/-- Harbour City's age-of-majority cell. The standard person is unmarried, and domiciled in the
city. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ/harbour"
    covers := { start := { year := 2026, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { marriedYoung := false, elsewhere := false }
    versions := [fromBylaw] }

end OWL.World.ZZ.Harbour.Cells.CivicAgeOfMajority
