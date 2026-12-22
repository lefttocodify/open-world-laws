import OWL.World.ZZ.Cells.GovStateReligion.Encoding

/-!
# Zedland's state religion: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovStateReligion

open OWL OWL.Topics.Gov.StateReligion.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Zedland has no state religion. -/
theorem no_state_religion :
    (cell.standard day2026).1 = "no-state-religion" ∧
    (cell.standard day2026).2.value?.map (·.religion.value?) = some (some none) := by
  and_intros <;> rfl

/-- No public office requires a religion. -/
theorem no_religious_test :
    (cell.standard day2026).2.value?.map (·.tests.value?) = some (some []) := by
  and_intros <;> rfl

/-- The constitution says so in words, so the answer is not "no rule": an answer resting on
searches would be a different one. -/
theorem the_text_says_so :
    (cell.standard day2026).2.value?.map (fun a => Same.same a.religion
      (.noRule ["laws.zz.example, the constitution: religion, church"] [])) = some false := by
  and_intros <;> rfl

/-- A test for the President would be a different answer. -/
theorem not_a_test_for_the_president :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { religion := a.religion
        tests := .determined [{ office := .headOfState, belief := "a religion" }] [a11office] }) =
      some false := by
  and_intros <;> rfl

/-- The answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovStateReligion
