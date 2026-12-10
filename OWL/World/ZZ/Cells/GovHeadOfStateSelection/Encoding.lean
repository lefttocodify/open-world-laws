import OWL.World.ZZ.Cells.GovHeadOfStateSelection.Local

/-!
# Zedland's choice of the President: the encoding

Article 33 of the constitution has the voters elect the President in a direct election, and
leaves to an Act of the Assembly how candidates are nominated. Until the Elections Act 2005 came
into force on 1 July 2005, no act did, so nomination was left to the Assembly. Since then, under
section 11 of that Act, a candidate is nominated by the signatures of 5,000 voters, and the
Electoral Commission must accept a nomination with enough valid signatures. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovHeadOfStateSelection

open OWL OWL.Topics.Gov.HeadOfState.Selection.V1

/-- Constitution, article 33: a direct election. -/
def a33 : Cite :=
  { source := "ZZ", provision := "constitution/33", version := "2001-01-01", language := "en"
    quote := "The President is elected by the voters in a direct election." }

/-- Constitution, article 33: nomination left to an act. -/
def a33act : Cite :=
  { source := "ZZ", provision := "constitution/33", version := "2001-01-01", language := "en"
    quote := "An Act of the Assembly sets how candidates are nominated." }

/-- Elections Act 2005, section 11: the signatures. -/
def s11 : Cite :=
  { source := "ZZ", provision := "elections-act/11", version := "2005-07-01", language := "en"
    quote := "A candidate for President is nominated by the signatures of 5,000 voters." }

/-- Elections Act 2005, section 11: the Electoral Commission must accept a valid nomination. -/
def s11accept : Cite :=
  { source := "ZZ", provision := "elections-act/11", version := "2005-07-01", language := "en"
    quote := "The Electoral Commission checks the signatures and must accept a nomination that \
      has enough valid ones." }

/-- Before the Elections Act: the constitution leaves nomination to an act that does not yet
exist. -/
def beforeAct : Rule Local Answer :=
  { inForce :=
      { start := { year := 2001, month := 1, day := 1 }
        stop := some { year := 2005, month := 6, day := 30 } }
    general :=
      { name := "before-the-act"
        summary := "Before the Elections Act 2005 came into force."
        basis := [a33, a33act]
        outcome := fun _ _ =>
          .determined
            { method := .determined .direct [a33]
              nominate := .delegated (.body .legislature) [a33act]
              vetting := .delegated (.body .legislature) [a33act] }
            [a33, a33act] } }

/-- Since the Elections Act: 5,000 voters nominate, and no body approves the candidates. -/
def fromAct : Rule Local Answer :=
  { inForce := { start := { year := 2005, month := 7, day := 1 } }
    general :=
      { name := "elections-act"
        summary := "Under the Elections Act 2005."
        basis := [a33, a33act, s11, s11accept]
        outcome := fun _ _ =>
          .determined
            { method := .determined .direct [a33]
              nominate := .determined (.only [.members .electorate (.number 5000)]) [a33act, s11]
              vetting := .determined [] [s11accept] }
            [a33, a33act, s11, s11accept] } }

/-- Zedland's head-of-state selection cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [beforeAct, fromAct] }

end OWL.World.ZZ.Cells.GovHeadOfStateSelection
