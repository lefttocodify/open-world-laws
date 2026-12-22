import OWL.World.ES.Cells.GovHeadOfStateSelection.Encoding

/-!
# Spain's selection of the head of state: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovHeadOfStateSelection

open OWL OWL.Topics.Gov.HeadOfState.Selection.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The Crown passes by birth. -/
theorem the_crown_passes_by_birth :
    (cell.standard day2026).2.value?.map (·.method.value?) = some (some .hereditary) := by
  and_intros <;> rfl

/-- No one puts a candidate forward and no body vets one: the order of succession settles who
reigns. -/
theorem no_nomination_and_no_vetting :
    (cell.standard day2026).2.value?.map (·.nominate) =
      some (.notApplicable
        "The Crown passes by birth, in the order of succession that article 57.1 sets."
        [a57, a57order]) ∧
    (cell.standard day2026).2.value?.map (·.vetting) =
      some (.notApplicable
        "The Crown passes by birth, in the order of succession that article 57.1 sets."
        [a57, a57order]) := by
  and_intros <;> rfl

/-- The standard question has a line called to the succession, so the general branch answers. -/
theorem the_standard_question_has_a_line :
    (cell.standard day2026).1 = "hereditary-crown" ∧
    (cell.fire day2026 { extinct := false }).1 = "hereditary-crown" := by
  and_intros <;> rfl

/-- Once every line is extinct, the Cortes Generales provide for the succession. -/
theorem the_cortes_provide_once_every_line_is_extinct :
    (cell.fire day2026 { extinct := true }).1 = "lines-extinct" ∧
    (cell.fire day2026 { extinct := true }).2 =
      .delegated (.body .legislature) [a57extinct, a66] := by
  and_intros <;> rfl

/-- Nothing in the standard answer is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The first day the Constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "hereditary-crown" := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovHeadOfStateSelection
