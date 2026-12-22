import OWL.World.ZZ.Cells.GovOfficeEligibilityAge.Encoding

/-!
# Zedland's eligibility ages: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovOfficeEligibilityAge

open OWL OWL.Topics.Gov.Office.EligibilityAge.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- A candidate for President must be at least 40. -/
theorem president_from_40 :
    ((cell.standard day2026).2.value?.map (·.headOfState.value?)) =
      some (some { years := 40 }) := by
  and_intros <;> rfl

/-- A candidate for the Assembly, the only chamber, must be at least 21. -/
theorem assembly_from_21 :
    ((cell.standard day2026).2.value?.map (·.lowerChamber.value?)) =
      some (some { years := 21 }) := by
  and_intros <;> rfl

/-- There is no upper chamber: the question does not apply, as article 20 shows. -/
theorem no_upper_chamber :
    ((cell.standard day2026).2.value?.map (·.upperChamber)) =
      some (.notApplicable "Zedland's legislature has a single chamber." [a20]) := by
  and_intros <;> rfl

/-- A field that does not apply is a finished answer, not a gap. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovOfficeEligibilityAge
