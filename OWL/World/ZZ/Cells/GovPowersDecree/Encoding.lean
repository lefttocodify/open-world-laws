import OWL.World.ZZ.Cells.GovPowersDecree.Local

/-!
# Zedland's decrees: the encoding

Article 44 of the constitution lets the Government make a decree with the force of an Act when a
matter is urgent. A decree may not deal with the constitution, elections, criminal offences,
taxes or the budget, though during a state of emergency it may also deal with the budget, and it
lapses unless the Assembly approves it within 30 days of its publication, by a majority of the
votes cast. Article 44 does not say whether those are calendar days or working days, and no text
says how a period of days is counted, so they are days as the text counts them. The law is
invented.
-/

namespace OWL.World.ZZ.Cells.GovPowersDecree

open OWL OWL.Topics.Gov.Powers.Decree.V1

/-- Constitution, article 44: the power. -/
def a44 : Cite :=
  { source := "ZZ", provision := "constitution/44", version := "2001-01-01", language := "en"
    quote := "When a matter is urgent, the Government may make a decree with the force of an \
      Act." }

/-- Constitution, article 44: the matters excluded. -/
def a44matters : Cite :=
  { source := "ZZ", provision := "constitution/44", version := "2001-01-01", language := "en"
    quote := "A decree may not deal with this Constitution, elections, criminal offences, taxes \
      or the budget." }

/-- Constitution, article 44: the budget during a state of emergency. -/
def a44emergency : Cite :=
  { source := "ZZ", provision := "constitution/44", version := "2001-01-01", language := "en"
    quote := "During a state of emergency, a decree may also deal with the budget." }

/-- Constitution, article 44: approval by the Assembly. -/
def a44lapse : Cite :=
  { source := "ZZ", provision := "constitution/44", version := "2001-01-01", language := "en"
    quote := "A decree lapses unless the Assembly approves it within 30 days of its \
      publication, by a majority of the votes cast." }

/-- More than half of the votes cast. -/
def majorityOfVotesCast : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }

/-- The Government makes a decree. -/
def made : Outcome (List Step) :=
  .determined [.decision .cabinet] [a44]

/-- The Assembly approves a decree within 30 days, by a majority of the votes cast. -/
def approval : Outcome (List Step) :=
  .determined
    [.deadline { count := 30, unit := .unqualifiedDay } .fails,
      .vote .legislature [majorityOfVotesCast]]
    [a44lapse]

/-- During a state of emergency, a decree may also deal with the budget. -/
def duringEmergency : Exception Local Answer :=
  { name := "emergency"
    summary := "A state of emergency is in force."
    basis := [a44, a44matters, a44emergency, a44lapse]
    applies := fun _ l => l.emergency
    outcome := fun _ _ =>
      .determined
        { make := made
          matters := .determined (.allBut [.constitution .anyPart, .elections, .criminal, .tax])
            [a44matters, a44emergency]
          approve := approval }
        [a44, a44matters, a44emergency, a44lapse] }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "ordinary-times"
        summary := "No state of emergency is in force."
        basis := [a44, a44matters, a44lapse]
        outcome := fun _ _ =>
          .determined
            { make := made
              matters := .determined
                (.allBut [.constitution .anyPart, .elections, .criminal, .tax, .budget])
                [a44matters]
              approve := approval }
            [a44, a44matters, a44lapse] }
    exceptions := [duringEmergency] }

/-- Zedland's decree cell. The standard question asks about ordinary times. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { emergency := false }
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovPowersDecree
