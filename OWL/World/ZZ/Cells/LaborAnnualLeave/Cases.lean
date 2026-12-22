import OWL.World.ZZ.Cells.LaborAnnualLeave.Encoding

/-!
# Zedland's annual leave: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.LaborAnnualLeave

open OWL OWL.Topics.Labor.AnnualLeave.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The standard worker is entitled to 25 working days of a five-day week. -/
theorem twenty_five_working_days :
    (cell.standard day2026).1 = "adult-worker" ∧
    (cell.standard day2026).2 =
      .determined { leave := { count := 25, unit := .workingDay 5 } } [s3, s3days] := by
  and_intros <;> rfl

/-- A worker of 17 is entitled to 30 working days. -/
theorem thirty_working_days_under_18 :
    (cell.fire day2026 { age := 17 }).1 = "young-worker" ∧
    cell.answer day2026 { age := 17, daysPerWeek := 5, yearsOfService := 1 } =
      .determined { leave := { count := 30, unit := .workingDay 5 } } [s4, s3days] := by
  and_intros <;> rfl

/-- A worker who has turned 18 is no longer under 18. -/
theorem eighteen_is_an_adult :
    (cell.fire day2026 { age := 18 }).1 = "adult-worker" := by
  and_intros <;> rfl

/-- 25 working days of a five-day week are five weeks, which a query can compare with leave
counted in other units. -/
theorem five_weeks :
    ((cell.standard day2026).2.map (·.leave.weeks?)).value? =
      some (some { num := 25, den := 5 }) := by
  and_intros <;> rfl

/-- Working days are never converted: 25 days of a five-day week are not 25 days of a six-day
week, nor 35 calendar days. -/
theorem working_days_stay_working_days :
    Same.same ({ leave := { count := 25, unit := .workingDay 5 } } : Answer)
      { leave := { count := 25, unit := .workingDay 6 } } = false ∧
    Same.same ({ leave := { count := 25, unit := .workingDay 5 } } : Answer)
      { leave := { count := 35, unit := .day } } = false := by
  and_intros <;> rfl

/-- The day before the Working Time Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 2011, month := 3, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.LaborAnnualLeave
