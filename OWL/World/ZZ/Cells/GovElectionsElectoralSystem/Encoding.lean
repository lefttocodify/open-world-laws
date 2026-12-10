import OWL.World.ZZ.Cells.GovElectionsElectoralSystem.Local

/-!
# Zedland's electoral system: the encoding

Article 22 of the constitution gives the Assembly 99 members elected by the voters. Under the
Representation Act 2000 they are elected in nine constituencies of eleven members each (section
3), by the d'Hondt method among the lists in each constituency (section 4). Only lists that reach
the share of the valid votes in the constituency that the Electoral Commission fixes before each
election, between 3 and 5 per cent, take part (section 5), so the threshold is delegated to the
Commission. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovElectionsElectoralSystem

open OWL OWL.Topics.Gov.Elections.ElectoralSystem.V1

/-- Constitution, article 22: the number of members. -/
def a22 : Cite :=
  { source := "ZZ", provision := "constitution/22", version := "2001-01-01", language := "en"
    quote := "The Assembly has 99 members, elected by the voters in a direct election." }

/-- Representation Act 2000, section 3: the constituencies. -/
def s3 : Cite :=
  { source := "ZZ", provision := "representation-act/3", version := "2001-01-01", language := "en"
    quote := "The members of the Assembly are elected in nine constituencies, each of which \
      elects eleven members." }

/-- Representation Act 2000, section 4: the d'Hondt method. -/
def s4 : Cite :=
  { source := "ZZ", provision := "representation-act/4", version := "2001-01-01", language := "en"
    quote := "In each constituency, the seats are allocated among the lists in proportion to \
      their votes, by the d'Hondt method." }

/-- Representation Act 2000, section 5: the threshold, fixed by the Electoral Commission. -/
def s5 : Cite :=
  { source := "ZZ", provision := "representation-act/5", version := "2001-01-01", language := "en"
    quote := "Only lists that receive at least the share of the valid votes in the constituency \
      that the Electoral Commission fixes before each election take part in the allocation of \
      seats there." }

/-- Representation Act 2000, section 5: the bounds of the threshold. -/
def s5bounds : Cite :=
  { source := "ZZ", provision := "representation-act/5", version := "2001-01-01", language := "en"
    quote := "The share may not be less than 3 per cent or more than 5 per cent." }

/-- The rule since the constitution and the Representation Act came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "assembly"
        summary := "A general election of the Assembly."
        basis := [a22, s3, s4, s5, s5bounds]
        outcome := fun _ _ =>
          .determined
            { parts := .determined
                [ { seats := .determined (.exactly 99) [a22, s3]
                    formula := .proportional .dHondt
                    magnitude := .determined (.exactly 11) [s3]
                    threshold := .delegated (.body "Electoral Commission") [s5, s5bounds] } ]
                [a22, s3, s4] }
            [a22, s3, s4, s5, s5bounds] } }

/-- Zedland's electoral-system cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovElectionsElectoralSystem
