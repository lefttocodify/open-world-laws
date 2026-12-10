import OWL.World.ZZ.Cells.LaborAnnualLeave.Local

/-!
# Zedland's annual leave: the encoding

The Working Time Act 2011 gives a worker 25 working days of paid leave for each year of service,
and a worker under 18 gives 30. Its working days are the five from Monday to Friday, other than
public holidays. The law is invented.
-/

namespace OWL.World.ZZ.Cells.LaborAnnualLeave

open OWL OWL.Topics.Labor.AnnualLeave.V1

/-- Working Time Act 2011, section 3, first sentence: the leave. -/
def s3 : Cite :=
  { source := "ZZ", provision := "working-time-act/3", version := "2011-04-01", language := "en"
    quote := "A worker is entitled to 25 working days of paid leave for each year of service." }

/-- Working Time Act 2011, section 3, second sentence: the working days. -/
def s3days : Cite :=
  { source := "ZZ", provision := "working-time-act/3", version := "2011-04-01", language := "en"
    quote := "Working days are the 5 days from Monday to Friday, other than public holidays." }

/-- Working Time Act 2011, section 4: young workers. -/
def s4 : Cite :=
  { source := "ZZ", provision := "working-time-act/4", version := "2011-04-01", language := "en"
    quote := "A worker under the age of 18 is entitled to 30 working days of paid leave for each \
      year of service." }

/-- A worker under 18 is entitled to 30 working days. -/
def young : Exception Local Answer :=
  { name := "young-worker"
    summary := "The worker is under 18."
    basis := [s4, s3days]
    applies := fun _ l => l.age < 18
    outcome := fun _ _ =>
      .determined { leave := { count := 30, unit := .workingDay 5 } } [s4, s3days] }

/-- Since the Working Time Act came into force: 25 working days of a five-day week. -/
def sinceWorkingTimeAct : Rule Local Answer :=
  { inForce := { start := { year := 2011, month := 4, day := 1 } }
    general :=
      { name := "adult-worker"
        summary := "A worker of 18 or over."
        basis := [s3, s3days]
        outcome := fun _ _ =>
          .determined { leave := { count := 25, unit := .workingDay 5 } } [s3, s3days] }
    exceptions := [young] }

/-- Zedland's annual-leave cell. The standard worker is 30. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2011, month := 4, day := 1 } }
    Local := Local
    fromStandard := fun f _ => { age := f.age }
    versions := [sinceWorkingTimeAct] }

end OWL.World.ZZ.Cells.LaborAnnualLeave
