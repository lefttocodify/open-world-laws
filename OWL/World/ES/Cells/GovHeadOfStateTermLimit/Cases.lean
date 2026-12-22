import OWL.World.ES.Cells.GovHeadOfStateTermLimit.Encoding

/-!
# Spain's head-of-state term limit: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovHeadOfStateTermLimit

open OWL OWL.Topics.Gov.HeadOfState.TermLimit.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The head of state is a hereditary monarch, so the question does not apply. -/
theorem no_term_for_a_hereditary_king :
    (cell.standard day2026).2 =
      .notApplicable "The head of state is the King, a hereditary monarch." [a56, a57] := by
  and_intros <;> rfl

/-- Neither a term nor a limit is given, since neither applies. -/
theorem no_term_and_no_limit :
    (cell.standard day2026).2.value? = none := by
  and_intros <;> rfl

/-- Nothing in the answer is left open or to a person. -/
theorem nothing_left_open :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The reform that gave article 49 a new wording in 2024 leaves the answer as it was. -/
theorem same_after_the_reform_of_2024 :
    (cell.standard { year := 2024, month := 2, day := 17 }).1 = "hereditary-crown" := by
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

end OWL.World.ES.Cells.GovHeadOfStateTermLimit
