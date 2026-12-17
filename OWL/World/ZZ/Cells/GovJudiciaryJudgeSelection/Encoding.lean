import OWL.World.ZZ.Cells.GovJudiciaryJudgeSelection.Local

/-!
# Zedland's judge selection: the encoding

Section 10 of the Courts Act 2000 opens the district courts to any lawyer with five years of
practice, through a competitive examination that the Judicial Council holds, and the President
appoints those it ranks highest. Section 11 has the President appoint judges of the courts of
appeal on the Judicial Council's proposal, from among the district judges. Section 12 retires
both at 68. Under article 51 of the constitution the Assembly elects five judges of the Supreme
Court and the President appoints four, each from the Judicial Council's proposals, and article 52
gives them a single term of twelve years, which ends at the same age if that comes first. Article
53 lets the Supreme Court remove a judge only for serious misconduct or permanent incapacity, by
two thirds of all its judges. The law is invented.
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

/-- Constitution, article 51: the judges of the Supreme Court whom the Assembly elects. -/
def a51assembly : Cite :=
  { source := "ZZ", provision := "constitution/51", version := "2001-01-01", language := "en"
    quote := "The Assembly elects five of them, by at least three fifths of all members, from \
      candidates proposed by the Judicial Council." }

/-- Constitution, article 51: the judges of the Supreme Court whom the President appoints. -/
def a51president : Cite :=
  { source := "ZZ", provision := "constitution/51", version := "2001-01-01", language := "en"
    quote := "The President appoints the other four, on the proposal of the Judicial Council." }

/-- Constitution, article 52: the term of a judge of the Supreme Court. -/
def a52 : Cite :=
  { source := "ZZ", provision := "constitution/52", version := "2001-01-01", language := "en"
    quote := "A judge of the Supreme Court serves a single term of twelve years, and leaves \
      office earlier on reaching the age at which judges of the ordinary courts retire." }

/-- Constitution, article 53: removal of judges. -/
def a53 : Cite :=
  { source := "ZZ", provision := "constitution/53", version := "2001-01-01", language := "en"
    quote := "A judge may be removed only for serious misconduct or permanent incapacity, by a \
      decision of the Supreme Court adopted by at least two thirds of all its judges." }

/-- At least three fifths of all members. -/
def threeFifthsOfAllMembers : VoteThreshold :=
  { share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }

/-- At least two thirds of all members. -/
def twoThirdsOfAllMembers : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- A judge serves until 68. -/
def toSixtyEight : Outcome Tenure :=
  .determined { retirement := some { years := 68 } } [c12]

/-- A judge of the Supreme Court serves one term of twelve years, which ends at 68 if that comes
first: section 12 sets the age at which judges of the ordinary courts retire. -/
def twelveYears : Outcome Tenure :=
  .determined
    { term := some { count := 12, unit := .year }, retirement := some { years := 68 }
      limit := .total 1 }
    [a52, c12]

/-- Removal only for cause, by two thirds of all the judges of the Supreme Court. -/
def removal : Outcome (List Removal) :=
  .determined [.forCause [.vote .apexCourt [twoThirdsOfAllMembers]]] [a53]

/-- A judge of a court of appeal is proposed by the Judicial Council from among district judges. -/
def appealJudge : Exception Local Answer :=
  { name := "appeal-judge"
    summary := "The judge sits in a court of appeal."
    basis := [c11, c12, a53]
    applies := fun _ l => l.post == .appeal
    outcome := fun _ _ =>
      .determined
        { nominate := .determined (.only [.actor .judicialCouncil]) [c11]
          appoint := .determined [.decision .headOfState] [c11]
          confirm := .determined [] [c11]
          term := toSixtyEight
          remove := removal }
        [c11, c12, a53] }

/-- Five judges of the Supreme Court are elected by the Assembly from the Judicial Council's
candidates. -/
def electedJudge : Exception Local Answer :=
  { name := "supreme-court-elected"
    summary := "The judge is one of the five of the Supreme Court whom the Assembly elects."
    basis := [a51assembly, a52, c12, a53]
    applies := fun _ l => l.post == .elected
    outcome := fun _ _ =>
      .determined
        { nominate := .determined (.only [.actor .judicialCouncil]) [a51assembly]
          appoint := .determined [.vote .legislature [threeFifthsOfAllMembers]] [a51assembly]
          confirm := .determined [] [a51assembly]
          term := twelveYears
          remove := removal }
        [a51assembly, a52, c12, a53] }

/-- The other four judges of the Supreme Court are appointed by the President on the Judicial
Council's proposal. -/
def appointedJudge : Exception Local Answer :=
  { name := "supreme-court-appointed"
    summary := "The judge is one of the four of the Supreme Court whom the President appoints."
    basis := [a51president, a52, c12, a53]
    applies := fun _ l => l.post == .appointed
    outcome := fun _ _ =>
      .determined
        { nominate := .determined (.only [.actor .judicialCouncil]) [a51president]
          appoint := .determined [.decision .headOfState] [a51president]
          confirm := .determined [] [a51president]
          term := twelveYears
          remove := removal }
        [a51president, a52, c12, a53] }

/-- The rule since the constitution and the Courts Act came into force. A judge holds one post, so
no two exceptions meet and none needs to prevail over another. -/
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
    exceptions := [appealJudge, electedJudge, appointedJudge] }

/-- Zedland's judge-selection cell. The standard judge sits in a district court. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => { post := .district }
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovJudiciaryJudgeSelection
