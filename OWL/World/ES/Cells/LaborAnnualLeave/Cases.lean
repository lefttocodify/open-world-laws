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

/-- On the first day of the second version the standard worker still has thirty calendar
days. -/
theorem standard_on_30_december_2018 :
    (cell.standard { year := 2018, month := 12, day := 30 }).1 = "statute" ∧
    (cell.answer { year := 2018, month := 12, day := 30 } standardWorker).value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- A day in June 2016. -/
def june2016 : Date := { year := 2016, month := 6, day := 1 }

/-- A judge in 2016: twenty-two working days of a five-day week, under article 371.1. -/
theorem judge_in_2016 :
    (cell.fire june2016 { work := .judge }).1 = "judge" ∧
    (cell.fire june2016 { work := .judge }).2.value? =
      some { leave := { count := 22, unit := .workingDay 5 } } := by
  and_intros <;> rfl

/-- A judge on the cell's first day has the same twenty-two working days. -/
theorem judge_on_the_first_day :
    (cell.fire { year := 2015, month := 11, day := 13 } { work := .judge }).2.value? =
      some { leave := { count := 22, unit := .workingDay 5 } } := by
  and_intros <;> rfl

/-- A judge on 29 December 2018, the last day of the first version: still twenty-two working
days. -/
theorem judge_on_29_december_2018 :
    (cell.fire { year := 2018, month := 12, day := 29 } { work := .judge }).1 = "judge" ∧
    (cell.fire { year := 2018, month := 12, day := 29 } { work := .judge }).2.value? =
      some { leave := { count := 22, unit := .workingDay 5 } } := by
  and_intros <;> rfl

/-- A judge from 30 December 2018: whether article 373.7 raises the days of article 371.1 is
left to a person, and the State officials' rules are not in the mirror. -/
theorem judge_from_30_december_2018 :
    (cell.fire { year := 2018, month := 12, day := 30 } { work := .judge }).1 = "judge" ∧
    (cell.fire { year := 2018, month := 12, day := 30 } { work := .judge }).2 =
      .undetermined [reach, judiciary] := by
  and_intros <;> rfl

/-- A judge in 2026: the same. -/
theorem judge_in_2026 :
    (cell.fire june2026 { work := .judge }).2 = .undetermined [reach, judiciary] := by
  and_intros <;> rfl

/-- Public staff in 2016: their own rules, which the mirror does not hold. -/
theorem public_staff_in_2016 :
    (cell.fire june2016 { work := .statutory }).1 = "public-staff" ∧
    (cell.fire june2016 { work := .statutory }).2 = .undetermined [servant] := by
  and_intros <;> rfl

/-- Public staff in 2026: the same. -/
theorem public_staff_in_2026 :
    (cell.fire june2026 { work := .statutory }).1 = "public-staff" ∧
    (cell.fire june2026 { work := .statutory }).2 = .undetermined [servant] := by
  and_intros <;> rfl

/-- A special employment relationship in 2016: its own regulation, which the mirror does not
hold. -/
theorem special_relationship_in_2016 :
    (cell.fire june2016 { work := .special }).1 = "special-relationship" ∧
    (cell.fire june2016 { work := .special }).2 = .undetermined [relationship] := by
  and_intros <;> rfl

/-- A special employment relationship in 2026: the same. -/
theorem special_relationship_in_2026 :
    (cell.fire june2026 { work := .special }).1 = "special-relationship" ∧
    (cell.fire june2026 { work := .special }).2 = .undetermined [relationship] := by
  and_intros <;> rfl

end OWL.World.ES.Cells.LaborAnnualLeave
