import OWL.World.ES.Cells.LaborAnnualLeave.Encoding

/-!
# Spain's annual leave: the cases of review 179

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is article 38 of the Workers'
Statute of 2015, as the text mirror holds it.
-/

namespace OWL.World.ES.Cells.LaborAnnualLeave

open OWL OWL.Topics.Labor.AnnualLeave.V1

/-- Article 38.1: thirty calendar days. -/
def r179thirty : Duration := { count := 30, unit := .day }

/-- Whether a worker gets, on a day, a paid leave of a given length. -/
def r179is : Date → Facts → Duration → Bool := fun d f l =>
  (cell.answer d f).value?.map (fun a => a.leave == l) == some true

/-- Whether a worker gets, on a day, what the standard worker gets on that day. -/
def r179same : Date → Facts → Bool := fun d f =>
  Same.same (cell.answer d f) (cell.answer d standardWorker)

/-- A worker aged 17. -/
def r179minor : Facts := { age := 17, daysPerWeek := 5, yearsOfService := 1 }

/-- A worker aged 64. -/
def r179older : Facts := { age := 64, daysPerWeek := 5, yearsOfService := 1 }

/-- A worker with twenty years of service. -/
def r179long : Facts := { age := 30, daysPerWeek := 5, yearsOfService := 20 }

/-- A worker who works six days a week. -/
def r179six : Facts := { age := 30, daysPerWeek := 6, yearsOfService := 1 }

/-- The day before the Workers' Statute of 2015: 12 November 2015. -/
def r179eve : Date := { year := 2015, month := 11, day := 12 }

/-- The first day of the Workers' Statute of 2015: 13 November 2015. -/
def r179first : Date := { year := 2015, month := 11, day := 13 }

/-- A day in 2020. -/
def r179mid : Date := { year := 2020, month := 6, day := 15 }

/-- The last day of 2026. -/
def r179last : Date := { year := 2026, month := 12, day := 31 }

/-- The cell covers from 13 November 2015, the first day of the Workers' Statute of 2015 in the
mirror. The day before is outside it. -/
theorem r179_day_before_the_statute_is_outside :
    (cell.standard r179eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The first day is inside the cell. -/
theorem r179_first_day_of_the_statute_is_inside :
    ((cell.standard r179first).1 == "outside-coverage") = false := by
  and_intros <;> rfl

/-- Article 38.1 of the Workers' Statute: «El periodo de vacaciones anuales retribuidas, no
sustituible por compensación económica, será el pactado en convenio colectivo o contrato
individual. En ningún caso la duración será inferior a treinta días naturales.» The standard
worker has thirty calendar days on the first day. -/
theorem r179_thirty_calendar_days_on_the_first_day :
    r179is r179first standardWorker r179thirty = true := by
  and_intros <;> rfl

/-- The text counts «días naturales», calendar days: the answer on the first day is in days
and not in working days or weeks. -/
theorem r179_leave_is_counted_in_calendar_days :
    ((cell.answer r179first standardWorker).value?.map (fun a => a.leave.unit == .day)
      == some true) = true := by
  and_intros <;> rfl

/-- The figure is thirty. -/
theorem r179_leave_is_thirty_of_its_unit :
    ((cell.answer r179first standardWorker).value?.map (fun a => a.leave.count == 30)
      == some true) = true := by
  and_intros <;> rfl

/-- Article 38 has one wording. The standard worker has thirty calendar days in 2020. -/
theorem r179_thirty_calendar_days_in_2020 :
    r179is r179mid standardWorker r179thirty = true := by
  and_intros <;> rfl

/-- The standard worker has thirty calendar days at the end of 2026. -/
theorem r179_thirty_calendar_days_at_the_end_of_2026 :
    r179is r179last standardWorker r179thirty = true := by
  and_intros <;> rfl

/-- «En ningún caso»: article 38.1 gives one least length for every worker, and no provision
found gives a worker under 18 another. -/
theorem r179_a_worker_of_17_gets_the_same :
    r179same r179first r179minor = true := by
  and_intros <;> rfl

/-- No provision found gives an older worker another length. -/
theorem r179_a_worker_of_64_gets_the_same :
    r179same r179first r179older = true := by
  and_intros <;> rfl

/-- No provision found gives more leave for longer service. -/
theorem r179_twenty_years_of_service_get_the_same :
    r179same r179first r179long = true := by
  and_intros <;> rfl

/-- Calendar days do not turn on the days worked in a week. -/
theorem r179_six_days_a_week_get_the_same :
    r179same r179first r179six = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.LaborAnnualLeave
