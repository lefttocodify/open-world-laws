import OWL.World.ES.Cells.GovHeadOfStateRemoval.Encoding

/-!
# Spain's removal of the head of state: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovHeadOfStateRemoval

open OWL OWL.Topics.Gov.HeadOfState.Removal.V1

/-- A day in 2026, after the newest wording of each text that the mirror holds. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- No text sets a way to remove the King: the answer is "no rule", with the searches and the
provisions kept as evidence. -/
theorem no_way_to_remove_the_king :
    (cell.standard day2026).1 = "king" ∧
    (cell.standard day2026).2 = .noRule searches [a56, a59, a59name] := by
  and_intros <;> rfl

/-- "No rule", not an empty list of ways: no text rules removal out in so many words, so the
answer gives no list at all. -/
theorem not_an_empty_list :
    (cell.standard day2026).2.value? = none := by
  and_intros <;> rfl

/-- The branch cites no text and rests on the searches its answer reports. -/
theorem rests_on_searches :
    since1978.general.basis = [] ∧ since1978.general.searched = searches := by
  and_intros <;> rfl

/-- A "no rule" answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The first day the Constitution was in force is covered, with the same answer. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "king" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2 =
      .noRule searches [a56, a59, a59name] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovHeadOfStateRemoval
