import OWL.World.ES.Cells.LaborAnnualLeave.Encoding

/-!
# Spain's annual leave: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.LaborAnnualLeave

open OWL OWL.Topics.Labor.AnnualLeave.V1

/-- A day in June 2026. -/
def june2026 : Date := { year := 2026, month := 6, day := 1 }

/-- The standard worker: thirty calendar days, under article 38.1. -/
theorem standard_thirty_calendar_days :
    (cell.standard june2026).1 = "statute" ∧
    (cell.answer june2026 standardWorker).value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- The first day the cell covers, the Statute's first day in the mirror, gives the same
answer. -/
theorem first_day_of_the_statute :
    (cell.standard { year := 2015, month := 11, day := 13 }).1 = "statute" ∧
    (cell.answer { year := 2015, month := 11, day := 13 } standardWorker).value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- The day before the first day is outside the cell's coverage. -/
theorem day_before_coverage :
    (cell.standard { year := 2015, month := 11, day := 12 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 38.1 sets the same least length whatever the worker's age. -/
theorem same_at_seventeen :
    cell.answer june2026 { age := 17, daysPerWeek := 5, yearsOfService := 1 } =
      cell.answer june2026 standardWorker := by
  and_intros <;> rfl

/-- Nor does it turn on the days worked a week or the years of service. -/
theorem same_for_six_days_and_ten_years :
    cell.answer june2026 { age := 45, daysPerWeek := 6, yearsOfService := 10 } =
      cell.answer june2026 standardWorker := by
  and_intros <;> rfl

/-- Thirty calendar days are not thirty working days of a five-day week, nor thirty days as a
text counts them when it does not say which. -/
theorem calendar_days_stay_calendar_days :
    Same.same ({ leave := { count := 30, unit := .day } } : Answer)
      { leave := { count := 30, unit := .workingDay 5 } } = false ∧
    Same.same ({ leave := { count := 30, unit := .day } } : Answer)
      { leave := { count := 30, unit := .unqualifiedDay } } = false := by
  and_intros <;> rfl

/-- A later day gives the same answer: article 38 has one wording in the mirror. -/
theorem same_in_december_2026 :
    cell.standard { year := 2026, month := 12, day := 11 } = cell.standard june2026 := by
  and_intros <;> rfl

end OWL.World.ES.Cells.LaborAnnualLeave
