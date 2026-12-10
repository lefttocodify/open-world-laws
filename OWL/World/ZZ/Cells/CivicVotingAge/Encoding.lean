import OWL.World.ZZ.Cells.CivicVotingAge.Local

/-!
# Zedland's voting age: the encoding

The Elections Act 2005 lets a citizen vote in elections to the Assembly and for President once
they have reached 18 on the day of the vote. The constitution gives the Assembly a single
chamber, so there is no upper chamber to elect. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicVotingAge

open OWL OWL.Topics.Civic.VotingAge.V1

/-- Elections Act 2005, section 2: the right to vote, its age and the day it is reckoned. -/
def s2 : Cite :=
  { source := "ZZ", provision := "elections-act/2", version := "2005-07-01", language := "en"
    quote := "A citizen who has reached the age of 18 on the day of the vote may vote in elections \
      to the Assembly and for President." }

/-- Constitution, article 20: a legislature of one chamber. -/
def c20 : Cite :=
  { source := "ZZ", provision := "constitution/20", version := "2001-01-01", language := "en"
    quote := "The Assembly is the legislature of Zedland. It has a single chamber." }

/-- Since the Elections Act came into force: 18 on the day of the vote, for the President and
the Assembly. -/
def sinceElectionsAct : Rule Local Answer :=
  { inForce := { start := { year := 2005, month := 7, day := 1 } }
    general :=
      { name := "citizen-of-age"
        summary := "Any citizen."
        basis := [s2, c20]
        outcome := fun _ _ =>
          .determined
            { headOfState := .determined { years := 18 } [s2]
              lowerChamber := .determined { years := 18 } [s2]
              upperChamber := .notApplicable "The Assembly has a single chamber." [c20]
              reckoned := .determined .onTheDay [s2] }
            [s2, c20] } }

/-- Zedland's voting-age cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2005, month := 7, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [sinceElectionsAct] }

end OWL.World.ZZ.Cells.CivicVotingAge
