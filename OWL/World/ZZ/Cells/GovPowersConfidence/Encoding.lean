import OWL.World.ZZ.Cells.GovPowersConfidence.Local

/-!
# Zedland's motion of censure: the encoding

Article 40 of the constitution makes the Government answer to the Assembly. Under article 43 at
least one fifth of all members of the Assembly may move a motion of censure against the
Government, which may not be voted on until 48 hours after it is moved; if a majority of all
members vote for it, the Government resigns. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovPowersConfidence

open OWL OWL.Topics.Gov.Powers.Confidence.V1

/-- Constitution, article 40: the Government answers to the Assembly. -/
def a40 : Cite :=
  { source := "ZZ", provision := "constitution/40", version := "2001-01-01", language := "en"
    quote := "It directs the policy of Zedland and answers to the Assembly." }

/-- Constitution, article 43: who may move the motion. -/
def a43 : Cite :=
  { source := "ZZ", provision := "constitution/43", version := "2001-01-01", language := "en"
    quote := "At least one fifth of all members of the Assembly may move a motion of censure \
      against the Government." }

/-- Constitution, article 43: the wait before the vote. -/
def a43wait : Cite :=
  { source := "ZZ", provision := "constitution/43", version := "2001-01-01", language := "en"
    quote := "The motion may not be voted on until 48 hours after it is moved." }

/-- Constitution, article 43: the vote and what follows. -/
def a43vote : Cite :=
  { source := "ZZ", provision := "constitution/43", version := "2001-01-01", language := "en"
    quote := "If a majority of all members of the Assembly vote for it, the Government \
      resigns." }

/-- At least one fifth of all members. -/
def oneFifthOfAllMembers : VoteThreshold :=
  { share := { num := 1, den := 5 }, base := .allMembers, bound := .atLeast }

/-- More than half of all members. -/
def majorityOfAllMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "censure"
        summary := "A motion of censure against the Government."
        basis := [a40, a43, a43wait, a43vote]
        outcome := fun _ _ =>
          .determined
            { motion := .determined
                [ .initiative [.members .legislature (.share oneFifthOfAllMembers)],
                  .wait { count := 48, unit := .hour },
                  .vote .legislature [majorityOfAllMembers] ]
                [a43, a43wait, a43vote]
              follows := .determined .resign [a43vote] }
            [a40, a43, a43wait, a43vote] } }

/-- Zedland's confidence cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovPowersConfidence
