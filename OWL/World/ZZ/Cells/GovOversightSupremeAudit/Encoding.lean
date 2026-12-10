import OWL.World.ZZ.Cells.GovOversightSupremeAudit.Local

/-!
# Zedland's supreme audit body: the encoding

Article 66 of the constitution has the Auditor General audit the public accounts and report to
the Assembly, which elects the Auditor General by a majority of all members, on the proposal of
its committee on public accounts. Under article 67 the Auditor General serves eight years and may
not be elected again, and the Assembly may remove the holder by two thirds of all members. The law
is invented.
-/

namespace OWL.World.ZZ.Cells.GovOversightSupremeAudit

open OWL OWL.Topics.Gov.Oversight.SupremeAudit.V1

/-- Constitution, article 66: the office and its report. -/
def a66 : Cite :=
  { source := "ZZ", provision := "constitution/66", version := "2001-01-01", language := "en"
    quote := "The Auditor General audits the public accounts and reports to the Assembly." }

/-- Constitution, article 66: the election. -/
def a66elect : Cite :=
  { source := "ZZ", provision := "constitution/66", version := "2001-01-01", language := "en"
    quote := "The Assembly elects the Auditor General by a majority of all members, on the \
      proposal of its committee on public accounts." }

/-- Constitution, article 67: the term. -/
def a67 : Cite :=
  { source := "ZZ", provision := "constitution/67", version := "2001-01-01", language := "en"
    quote := "The Auditor General serves for eight years and may not be elected again." }

/-- Constitution, article 67: removal. -/
def a67remove : Cite :=
  { source := "ZZ", provision := "constitution/67", version := "2001-01-01", language := "en"
    quote := "The Assembly may remove the Auditor General by at least two thirds of all members." }

/-- More than half of all members. -/
def majorityOfAllMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- At least two thirds of all members. -/
def twoThirdsOfAllMembers : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "auditor-general"
        summary := "The Auditor General."
        basis := [a66, a66elect, a67, a67remove]
        outcome := fun _ _ =>
          .determined
            { appointment :=
                { nominate := .determined
                    (.only [.actor (.other "committee on public accounts")]) [a66elect]
                  appoint := .determined [.vote .legislature [majorityOfAllMembers]] [a66elect]
                  confirm := .determined [] [a66elect]
                  term := .determined
                    { term := some { count := 8, unit := .year }, limit := .total 1 } [a67]
                  remove := .determined [.atWill [.vote .legislature [twoThirdsOfAllMembers]]]
                    [a67remove] }
              reports := .determined [.legislature] [a66] }
            [a66, a66elect, a67, a67remove] } }

/-- Zedland's supreme-audit cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovOversightSupremeAudit
