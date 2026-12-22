import OWL.World.ZZ.Cells.CivicCitizenshipNaturalisation.Encoding

/-!
# Zedland's residence for naturalisation: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicCitizenshipNaturalisation

open OWL OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The standard applicant waits 8 years. -/
theorem standard_applicant_waits_8_years :
    (cell.standard day2026).2 =
      .determined { residence := { count := 8, unit := .year } } [s4] := by
  and_intros <;> rfl

/-- Eight years is the same answer as 96 months: durations compare by value. -/
theorem eight_years_is_96_months :
    Same.same (cell.standard day2026).2
      (.determined { residence := { count := 96, unit := .month } } [s4]) = true := by
  and_intros <;> rfl

/-- The spouse of a citizen waits 3 years. -/
theorem spouse_waits_3_years :
    (cell.fire day2026 { spouse := true, refugee := false }).2.value? =
      some { residence := { count := 3, unit := .year } } := by
  and_intros <;> rfl

/-- A refugee waits 5 years. -/
theorem refugee_waits_5_years :
    (cell.fire day2026 { spouse := false, refugee := true }).2.value? =
      some { residence := { count := 5, unit := .year } } := by
  and_intros <;> rfl

/-- A refugee married to a citizen gets the shortest period, as the third sentence says. -/
theorem shortest_period_prevails :
    (cell.fire day2026 { spouse := true, refugee := true }).1 = "spouse" := by
  and_intros <;> rfl

/-- The day before the Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 1999, month := 9, day := 30 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.CivicCitizenshipNaturalisation
