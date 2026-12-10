import OWL.World.ZZ.Cells.GovElectionsManagementBody.Local

/-!
# Zedland's election management body: the encoding

The Electoral Commission Act 2000 has the Electoral Commission run elections to the Assembly and
elections of the President. Its five members come two ways: the Assembly elects three, by three
fifths of all members, from candidates the parties represented in the Assembly propose, and the
Judicial Council draws two by lot from among the judges of the district courts. Each serves six
years, once, and may be removed only by the Supreme Court, for serious misconduct. The law is
invented.
-/

namespace OWL.World.ZZ.Cells.GovElectionsManagementBody

open OWL OWL.Topics.Gov.Elections.ManagementBody.V1

/-- Electoral Commission Act 2000, section 1: what the Commission does. -/
def s1 : Cite :=
  { source := "ZZ", provision := "electoral-commission-act/1", version := "2001-01-01"
    language := "en"
    quote := "The Electoral Commission runs elections to the Assembly and elections of the \
      President." }

/-- Electoral Commission Act 2000, section 2: the number of members. -/
def s2 : Cite :=
  { source := "ZZ", provision := "electoral-commission-act/2", version := "2001-01-01"
    language := "en"
    quote := "The Electoral Commission has five members." }

/-- Electoral Commission Act 2000, section 2: the members the Assembly elects. -/
def s2elected : Cite :=
  { source := "ZZ", provision := "electoral-commission-act/2", version := "2001-01-01"
    language := "en"
    quote := "The Assembly elects three of them, by at least three fifths of all members, from \
      candidates proposed by the parties represented in the Assembly." }

/-- Electoral Commission Act 2000, section 2: the members drawn by lot. -/
def s2lot : Cite :=
  { source := "ZZ", provision := "electoral-commission-act/2", version := "2001-01-01"
    language := "en"
    quote := "The Judicial Council draws the other two by lot from among the judges of the \
      district courts." }

/-- Electoral Commission Act 2000, section 3: the term. -/
def s3 : Cite :=
  { source := "ZZ", provision := "electoral-commission-act/3", version := "2001-01-01"
    language := "en"
    quote := "A member of the Electoral Commission serves for six years and may not serve \
      again." }

/-- Electoral Commission Act 2000, section 4: removal. -/
def s4 : Cite :=
  { source := "ZZ", provision := "electoral-commission-act/4", version := "2001-01-01"
    language := "en"
    quote := "A member of the Electoral Commission may be removed only by the Supreme Court, for \
      serious misconduct." }

/-- At least three fifths of all members. -/
def threeFifthsOfAllMembers : VoteThreshold :=
  { share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }

/-- Six years, once. -/
def sixYearsOnce : Outcome Tenure :=
  .determined { term := some { count := 6, unit := .year }, limit := .total 1 } [s3]

/-- Removal only for cause, by the Supreme Court. -/
def removal : Outcome (List Removal) :=
  .determined [.forCause [.decision .apexCourt]] [s4]

/-- The three members the Assembly elects. -/
def elected : Route :=
  { seats := .determined (.exactly 3) [s2, s2elected]
    appointment :=
      { nominate := .determined (.only [.actor .parties]) [s2elected]
        appoint := .determined [.vote .legislature [threeFifthsOfAllMembers]] [s2elected]
        confirm := .determined [] [s2elected]
        term := sixYearsOnce
        remove := removal } }

/-- The two members drawn by lot: no one puts a name forward. -/
def drawn : Route :=
  { seats := .determined (.exactly 2) [s2, s2lot]
    appointment :=
      { nominate := .notApplicable
          "members drawn by lot are not put forward: the draw is among all the district judges"
          [s2lot]
        appoint := .determined [.lot .judicialCouncil] [s2lot]
        confirm := .determined [] [s2lot]
        term := sixYearsOnce
        remove := removal } }

/-- The rule since the Electoral Commission Act came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "electoral-commission"
        summary := "The general elections to the Assembly."
        basis := [s1, s2, s2elected, s2lot, s3, s4]
        outcome := fun _ _ =>
          .determined
            { body := .determined .electionBody [s1]
              routes := .determined [elected, drawn] [s2, s2elected, s2lot, s3, s4] }
            [s1, s2, s2elected, s2lot, s3, s4] } }

/-- Zedland's election-management-body cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovElectionsManagementBody
