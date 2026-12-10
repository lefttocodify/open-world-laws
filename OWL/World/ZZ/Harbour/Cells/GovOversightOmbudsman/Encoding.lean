import OWL.World.ZZ.Harbour.Cells.GovOversightOmbudsman.Local

/-!
# Harbour City's ombudsman: the encoding

Until 31 August 2026 the city had no ombudsman. From 1 September 2026 its Ombudsman Bylaw sets up
a City Ombudsman who investigates complaints about the city's services. The council appoints the
holder on the mayor's proposal, by two thirds of all councillors, for the term it sets at each
appointment, and may remove the holder for serious misconduct by the same majority. Zedland itself
has no ombudsman, so this office is one that only the city's answer shows. Both places and their
law are invented.
-/

namespace OWL.World.ZZ.Harbour.Cells.GovOversightOmbudsman

open OWL OWL.Topics.Gov.Oversight.Ombudsman.V1

/-- Ombudsman Bylaw 2026, section 1: the office. -/
def b1 : Cite :=
  { source := "ZZ/harbour", provision := "ombudsman-bylaw/1", version := "2026-09-01"
    language := "en"
    quote := "The City Ombudsman investigates complaints about the services of the city." }

/-- Ombudsman Bylaw 2026, section 2: the appointment. -/
def b2 : Cite :=
  { source := "ZZ/harbour", provision := "ombudsman-bylaw/2", version := "2026-09-01"
    language := "en"
    quote := "The council appoints the City Ombudsman, on the proposal of the mayor, by at least \
      two thirds of all councillors." }

/-- Ombudsman Bylaw 2026, section 3: the term, left to the council. -/
def b3 : Cite :=
  { source := "ZZ/harbour", provision := "ombudsman-bylaw/3", version := "2026-09-01"
    language := "en"
    quote := "The City Ombudsman serves for the term that the council sets when it makes the \
      appointment." }

/-- Ombudsman Bylaw 2026, section 4: removal. -/
def b4 : Cite :=
  { source := "ZZ/harbour", provision := "ombudsman-bylaw/4", version := "2026-09-01"
    language := "en"
    quote := "The council may remove the City Ombudsman for serious misconduct, by at least two \
      thirds of all councillors." }

/-- At least two thirds of all members. -/
def twoThirdsOfAllMembers : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- Where the city's own law was searched for an ombudsman before the bylaw, and for what. -/
abbrev searches : List String :=
  ["council.harbour.zz.example, bylaws of every year: ombudsman, complaints, services"]

/-- Before the bylaw: no office of the city's own. The branch rests on the searches. -/
def beforeBylaw : Rule Local Answer :=
  { inForce :=
      { start := { year := 2026, month := 1, day := 1 }
        stop := some { year := 2026, month := 8, day := 31 } }
    general :=
      { name := "no-city-ombudsman"
        summary := "The city's administration, before the bylaw."
        basis := []
        searched := searches
        outcome := fun _ _ => .noRule searches [] } }

/-- The bylaw, from 1 September 2026. The council is the city's legislature and the mayor heads
its government. -/
def fromBylaw : Rule Local Answer :=
  { inForce := { start := { year := 2026, month := 9, day := 1 } }
    general :=
      { name := "city-ombudsman"
        summary := "The City Ombudsman."
        basis := [b1, b2, b3, b4]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined (.only [.actor .headOfGovernment]) [b2]
              appoint := .determined [.vote .legislature [twoThirdsOfAllMembers]] [b2]
              confirm := .determined [] [b2]
              term := .delegated (.body .legislature) [b3]
              remove := .determined [.forCause [.vote .legislature [twoThirdsOfAllMembers]]]
                [b4] }
            [b1, b2, b3, b4] } }

/-- Harbour City's ombudsman cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ/harbour"
    covers := { start := { year := 2026, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [beforeBylaw, fromBylaw] }

end OWL.World.ZZ.Harbour.Cells.GovOversightOmbudsman
