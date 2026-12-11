import OWL.World.ZZ.Cells.GovEmergencyPowers.Local

/-!
# Zedland's state of emergency: the encoding

Article 70 of the constitution lets the Government declare a state of emergency, which lapses
unless the Assembly approves it within seven days by a majority of all members. Under article 71
it lasts 30 days, and the Assembly may renew it for further periods of 30 days, each time by at
least three fifths of all members, with no limit on renewals. Neither article says whether its
days are calendar days or working days, and no text says how a period of days is counted, so the
seven days and the 30 days are days as the text counts them. Article 72 keeps from suspension
the rights that the International Covenant on Civil and Political Rights protects from
derogation; the Covenant is not in the text mirror, so which rights those are is a gap. The law
is invented.
-/

namespace OWL.World.ZZ.Cells.GovEmergencyPowers

open OWL OWL.Topics.Gov.EmergencyPowers.V1

/-- Constitution, article 70: the declaration. -/
def a70 : Cite :=
  { source := "ZZ", provision := "constitution/70", version := "2001-01-01", language := "en"
    quote := "When the life of the nation is threatened, the Government may declare a state of \
      emergency." }

/-- Constitution, article 70: the Assembly's approval. -/
def a70approve : Cite :=
  { source := "ZZ", provision := "constitution/70", version := "2001-01-01", language := "en"
    quote := "The declaration lapses unless the Assembly approves it within seven days, by a \
      majority of all members." }

/-- Constitution, article 71: the length. -/
def a71 : Cite :=
  { source := "ZZ", provision := "constitution/71", version := "2001-01-01", language := "en"
    quote := "A state of emergency lasts 30 days." }

/-- Constitution, article 71: renewal. -/
def a71renew : Cite :=
  { source := "ZZ", provision := "constitution/71", version := "2001-01-01", language := "en"
    quote := "The Assembly may renew it for further periods of 30 days, each time by at least \
      three fifths of all members." }

/-- Constitution, article 72: rights. -/
def a72 : Cite :=
  { source := "ZZ", provision := "constitution/72", version := "2001-01-01", language := "en"
    quote := "No measure taken during a state of emergency may suspend a right that the \
      International Covenant on Civil and Political Rights protects from derogation." }

/-- More than half of all members. -/
def majorityOfAllMembers : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- At least three fifths of all members. -/
def threeFifthsOfAllMembers : VoteThreshold :=
  { share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "state-of-emergency"
        summary := "The state of emergency."
        basis := [a70, a70approve, a71, a71renew, a72]
        outcome := fun _ _ =>
          .determined
            { declare := .determined
                [ .decision .cabinet,
                  .deadline { count := 7, unit := .unqualifiedDay } .fails,
                  .vote .legislature [majorityOfAllMembers] ]
                [a70, a70approve]
              lasts := .determined { count := 30, unit := .unqualifiedDay } [a71]
              renew := .determined [.vote .legislature [threeFifthsOfAllMembers]] [a71renew]
              longest := .determined none [a71renew]
              rights := .undetermined
                [.gap "the rights that the International Covenant on Civil and Political Rights \
                  protects from derogation, which article 72 keeps from suspension: the \
                  Covenant is not in the text mirror"] }
            [a70, a70approve, a71, a71renew, a72] } }

/-- Zedland's emergency-powers cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovEmergencyPowers
