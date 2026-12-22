import OWL.World.ZZ.Cells.GovHeadOfStateTermLimit.Encoding

/-!
# Zedland's head-of-state term limit: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovHeadOfStateTermLimit

open OWL OWL.Topics.Gov.HeadOfState.TermLimit.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The term is five years. -/
theorem term_is_five_years :
    ((cell.standard day2026).2.value?.map (·.term.value?)) =
      some (some { count := 5, unit := .year }) := by
  and_intros <;> rfl

/-- Five years means the same as sixty months: durations compare by meaning. -/
theorem five_years_is_sixty_months :
    ((cell.standard day2026).2.value?.map (fun a =>
      Same.same a.term (.determined { count := 60, unit := .month } [a30term]))) = some true := by
  and_intros <;> rfl

/-- No one may serve more than two terms in a lifetime. -/
theorem at_most_two_terms :
    ((cell.standard day2026).2.value?.map (·.limit.value?)) = some (some (.total 2)) := by
  and_intros <;> rfl

/-- The answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The first day the constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 2001, month := 1, day := 1 }).1 = "presidential-term" := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovHeadOfStateTermLimit
