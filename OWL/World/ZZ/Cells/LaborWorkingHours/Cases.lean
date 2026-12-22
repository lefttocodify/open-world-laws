import OWL.World.ZZ.Cells.LaborWorkingHours.Encoding

/-!
# Zedland's working hours: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.LaborWorkingHours

open OWL OWL.Topics.Labor.WorkingHours.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The normal working week is 38 hours. -/
theorem normal_week_of_38_hours :
    ((cell.standard day2026).2.map (·.normal)).value? =
      some
        (.determined [{ amount := { count := 38, unit := .hour }, per := .week }]
          [s5normal]) := by
  and_intros <;> rfl

/-- Work beyond 38 hours in a week is overtime. -/
theorem overtime_beyond_38_hours :
    ((cell.standard day2026).2.map (·.overtime)).value? =
      some
        (.determined [{ amount := { count := 38, unit := .hour }, per := .week }]
          [s5overtime]) := by
  and_intros <;> rfl

/-- No worker may work more than 10 hours a day or 48 a week, overtime included. -/
theorem at_most_10_a_day_and_48_a_week :
    ((cell.standard day2026).2.map (·.maximum)).value? =
      some
        (.determined
          [{ amount := { count := 10, unit := .hour }, per := .day },
            { amount := { count := 48, unit := .hour }, per := .week }]
          [s6]) := by
  and_intros <;> rfl

/-- The limits are a set: the weekly one first means the same. -/
theorem limits_in_any_order :
    Same.same (cell.standard day2026).2
      (.determined
        { normal := .determined [{ amount := { count := 38, unit := .hour }, per := .week }]
            [s5normal]
          overtime := .determined [{ amount := { count := 38, unit := .hour }, per := .week }]
            [s5overtime]
          maximum :=
            .determined
              [{ amount := { count := 48, unit := .hour }, per := .week },
                { amount := { count := 10, unit := .hour }, per := .day }]
              [s6] }
        [s5normal, s5overtime, s6]) = true := by
  and_intros <;> rfl

/-- A limit per day is never read as one per week: 10 hours a day is not 70 hours a week. -/
theorem a_day_is_not_a_seventh_of_a_week :
    Same.same ({ amount := { count := 10, unit := .hour }, per := .day } : TimeRate)
      { amount := { count := 70, unit := .hour }, per := .week } = false := by
  and_intros <;> rfl

/-- The day before the Working Time Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 2011, month := 3, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.LaborWorkingHours
