import OWL.World.ZZ.Cells.GovJudiciaryJudgeSelection.Local

/-!
# Zedland's judge selection: the encoding

Section 10 of the Courts Act 2000 opens the district courts to any lawyer with five years of
practice, through a competitive examination that the Judicial Council holds, and the President
appoints those it ranks highest. Section 11 has the President appoint judges of the courts of
appeal on the Judicial Council's proposal, from among the district judges. Section 12 retires
both at 68, and article 53 of the constitution lets the Supreme Court remove a judge only for
serious misconduct or permanent incapacity, by two thirds of all its judges. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovJudiciaryJudgeSelection

open OWL OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-- Courts Act 2000, section 10: the examination and who may sit it. -/
def c10 : Cite :=
  { source := "ZZ", provision := "courts-act/10", version := "2001-01-01", language := "en"
    quote := "Judges of the district courts are chosen by a competitive examination that the \
      Judicial Council holds, open to any lawyer with five years of practice." }

/-- Courts Act 2000, section 10: the appointment. -/
def c10appoint : Cite :=
  { source := "ZZ", provision := "courts-act/10", version := "2001-01-01", language := "en"
    quote := "The President appoints the candidates the Judicial Council ranks highest." }

/-- Courts Act 2000, section 11: judges of the courts of appeal. -/
def c11 : Cite :=
  { source := "ZZ", provision := "courts-act/11", version := "2001-01-01", language := "en"
    quote := "Judges of the courts of appeal are appointed by the President on the proposal of \
      the Judicial Council, from among the judges of the district courts." }

/-- Courts Act 2000, section 12: retirement. -/
def c12 : Cite :=
  { source := "ZZ", provision := "courts-act/12", version := "2001-01-01", language := "en"
    quote := "Judges of the district courts and of the courts of appeal retire at the age of 68." }

/-- Constitution, article 53: removal of judges. -/
def a53 : Cite :=
  { source := "ZZ", provision := "constitution/53", version := "2001-01-01", language := "en"
    quote := "A judge may be removed only for serious misconduct or permanent incapacity, by a \
      decision of the Supreme Court adopted by at least two thirds of all its judges." }

/-- At least two thirds of all members. -/
def twoThirdsOfAllMembers : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- A judge serves until 68. -/
def toSixtyEight : Outcome Tenure :=
  .determined { retirement := some { years := 68 } } [c12]

/-- Removal only for cause, by two thirds of all the judges of the Supreme Court. -/
def removal : Outcome (List Removal) :=
  .determined [.forCause [.vote .apexCourt [twoThirdsOfAllMembers]]] [a53]

/-- A judge of a court of appeal is proposed by the Judicial Council from among district judges. -/
def appealJudge : Exception Local Answer :=
  { name := "appeal-judge"
    summary := "The judge sits in a court of appeal."
    basis := [c11, c12, a53]
    applies := fun _ l => l.appeal
    outcome := fun _ _ =>
      .determined
        { nominate := .determined (.only [.actor .judicialCouncil]) [c11]
          appoint := .determined [.decision .headOfState] [c11]
          confirm := .determined [] [c11]
          term := toSixtyEight
          remove := removal }
        [c11, c12, a53] }

/-- The rule since the constitution and the Courts Act came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "district-judge"
        summary := "A judge of a district court."
        basis := [c10, c10appoint, c12, a53]
        outcome := fun _ _ =>
          .determined
            { nominate := .determined .application [c10]
              appoint := .determined [.examination .judicialCouncil, .decision .headOfState]
                [c10, c10appoint]
              confirm := .determined [] [c10appoint]
              term := toSixtyEight
              remove := removal }
            [c10, c10appoint, c12, a53] }
    exceptions := [appealJudge] }

/-- Zedland's judge-selection cell. The standard judge sits in a district court. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { appeal := false }
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovJudiciaryJudgeSelection
