import OWL.World.ZZ.Cells.GovJudiciaryApexCourt.Local

/-!
# Zedland's apex court: the encoding

Article 50 of the constitution makes the Supreme Court the highest court. Under article 51 it has
nine judges: the Assembly elects five, by three fifths of all members, from candidates the
Judicial Council proposes, and the President appoints four on the Judicial Council's proposal.
Article 52 gives each a single term of twelve years, ending earlier at the age at which judges of
the ordinary courts retire, and article 53 lets the Supreme Court remove a judge only for serious
misconduct or permanent incapacity, by two thirds of all its judges. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovJudiciaryApexCourt

open OWL OWL.Topics.Gov.Judiciary.ApexCourt.V1

/-- The answer of Zedland's judge-selection cell, taken as a fact. -/
abbrev ordinary : Need :=
  { jurisdiction := "ZZ", topic := OWL.Topics.Gov.Judiciary.JudgeSelection.V1.topic }

/-- Constitution, article 50: the highest court. -/
def a50 : Cite :=
  { source := "ZZ", provision := "constitution/50", version := "2001-01-01", language := "en"
    quote := "The Supreme Court is the highest court." }

/-- Constitution, article 51: the size of the bench. -/
def a51 : Cite :=
  { source := "ZZ", provision := "constitution/51", version := "2001-01-01", language := "en"
    quote := "The Supreme Court has nine judges." }

/-- Constitution, article 51: the judges the Assembly elects. -/
def a51assembly : Cite :=
  { source := "ZZ", provision := "constitution/51", version := "2001-01-01", language := "en"
    quote := "The Assembly elects five of them, by at least three fifths of all members, from \
      candidates proposed by the Judicial Council." }

/-- Constitution, article 51: the judges the President appoints. -/
def a51president : Cite :=
  { source := "ZZ", provision := "constitution/51", version := "2001-01-01", language := "en"
    quote := "The President appoints the other four, on the proposal of the Judicial Council." }

/-- Constitution, article 52: the term. -/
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

/-- A single term of twelve years, ending at the retirement age of ordinary judges, which comes
from the judge-selection answer: its tenure's outcome, kept whole when it is not determined. -/
def judgesTerm : Local → Outcome Tenure := fun l =>
  ((l.ordinary.bind (·.term)).map fun t =>
    { term := some { count := 12, unit := .year }, retirement := t.retirement
      limit := .total 1 }).cite [a52]

/-- Removal only for cause, by two thirds of all the judges of the Supreme Court. -/
def removal : Outcome (List Removal) :=
  .determined [.forCause [.vote .apexCourt [twoThirdsOfAllMembers]]] [a53]

/-- The five judges the Assembly elects. -/
def elected : Local → Route := fun l =>
  { seats := .determined (.exactly 5) [a51, a51assembly]
    appointment :=
      { nominate := .determined (.only [.actor .judicialCouncil]) [a51assembly]
        appoint := .determined [.vote .legislature [threeFifthsOfAllMembers]] [a51assembly]
        confirm := .determined [] [a51assembly]
        term := judgesTerm l
        remove := removal } }

/-- The four judges the President appoints. -/
def appointed : Local → Route := fun l =>
  { seats := .determined (.exactly 4) [a51, a51president]
    appointment :=
      { nominate := .determined (.only [.actor .judicialCouncil]) [a51president]
        appoint := .determined [.decision .headOfState] [a51president]
        confirm := .determined [] [a51president]
        term := judgesTerm l
        remove := removal } }

/-- The rule since the constitution came into force. -/
def since2001 : Rule Local Answer :=
  { inForce := { start := { year := 2001, month := 1, day := 1 } }
    general :=
      { name := "supreme-court"
        summary := "The judges of the Supreme Court, the highest court."
        basis := [a50, a51, a51assembly, a51president, a52, a53]
        outcome := fun _ l =>
          .determined
            { routes := .determined [elected l, appointed l]
                [a50, a51, a51assembly, a51president, a52, a53] }
            [a50, a51, a51assembly, a51president, a52, a53] } }

/-- Zedland's apex-court cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2001, month := 1, day := 1 } }
    needs := [ordinary]
    Local := Local
    fromStandard := fun _ given => { ordinary := given.1 }
    versions := [since2001] }

end OWL.World.ZZ.Cells.GovJudiciaryApexCourt
