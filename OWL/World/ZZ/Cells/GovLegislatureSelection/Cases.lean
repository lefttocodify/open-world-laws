import OWL.World.ZZ.Cells.GovLegislatureSelection.Encoding

/-!
# Zedland's Assembly's members: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovLegislatureSelection

open OWL OWL.Topics.Gov.Legislature.Selection.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- All 99 members are elected by the voters. -/
theorem all_elected_by_the_voters :
    (cell.standard day2026).1 = "assembly" ∧
    (cell.standard day2026).2.value?.map (·.lower.value?) =
      some (some [{ seats := .determined (.exactly 99) [a22], selection := .direct }]) := by
  and_intros <;> rfl

/-- Elected by the voters, not by the Assembly or another body: an indirect election would be a
different answer. -/
theorem not_an_indirect_election :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { lower := .determined
          [{ seats := .determined (.exactly 99) [a22], selection := .indirect .electoralCollege }]
          [a22]
        upper := a.upper }) = some false := by
  and_intros <;> rfl

/-- The Assembly has a single chamber, so there is no upper chamber to fill. -/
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

end OWL.World.ZZ.Cells.GovLegislatureSelection
