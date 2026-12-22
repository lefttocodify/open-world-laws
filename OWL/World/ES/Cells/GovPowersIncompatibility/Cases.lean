import OWL.World.ES.Cells.GovPowersIncompatibility.Encoding

/-!
# Spain's incompatible offices: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovPowersIncompatibility

open OWL OWL.Topics.Gov.Powers.Incompatibility.V1

/-- A day in 2026, after the newest wording of the Constitution that the mirror holds. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- A member of the Government may sit in either chamber of the Cortes Generales. -/
theorem ministers_may_sit :
    (cell.standard day2026).2.value?.map (·.ministerInLegislature.value?) =
      some (some .allowed) := by
  and_intros <;> rfl

/-- Allowed, not required: no text makes a member of the Government sit in the Cortes. -/
theorem allowed_not_required :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { ministerInLegislature := .determined .required [a98]
        judgeInLegislature := a.judgeInLegislature
        judgeInGovernment := a.judgeInGovernment }) = some false := by
  and_intros <;> rfl

/-- A judge in active service may not sit in either chamber. -/
theorem judges_may_not_sit :
    (cell.standard day2026).2.value?.map (·.judgeInLegislature.value?) =
      some (some .barred) := by
  and_intros <;> rfl

/-- A judge in active service may not be a member of the Government. -/
theorem judges_may_not_govern :
    (cell.standard day2026).2.value?.map (·.judgeInGovernment.value?) =
      some (some .barred) := by
  and_intros <;> rfl

/-- Nothing in the answer is left open or to a person. -/
theorem nothing_left_open :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The first day the Constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "offices" := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovPowersIncompatibility
