import OWL.World.ZZ.Cells.GovLegislatureStructure.Encoding

/-!
# Zedland's legislature: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovLegislatureStructure

open OWL OWL.Topics.Gov.Legislature.Structure.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The Assembly has 99 members. -/
theorem ninety_nine_members :
    (cell.standard day2026).1 = "assembly" ∧
    (cell.standard day2026).2.value?.map (·.lower.seats.value?) = some (some (.exactly 99)) := by
  and_intros <;> rfl

/-- A member serves four years, with no limit on terms. -/
theorem four_year_term :
    (cell.standard day2026).2.value?.map (·.lower.term.value?) =
      some (some { term := some { count := 4, unit := .year } }) := by
  and_intros <;> rfl

/-- Four years are the same term as 48 months. -/
theorem forty_eight_months_are_four_years :
    (cell.standard day2026).2.value?.map (fun a => Same.same a.lower.term
      (.determined { term := some { count := 48, unit := .month } } [a23])) = some true := by
  and_intros <;> rfl

/-- The Assembly has a single chamber, so there is no upper chamber to describe. -/
theorem no_upper_chamber :
    (cell.standard day2026).2.value?.map (fun a => Same.same a.upper
      (.notApplicable "The Assembly has a single chamber." [a20])) = some true := by
  and_intros <;> rfl

/-- The answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovLegislatureStructure
