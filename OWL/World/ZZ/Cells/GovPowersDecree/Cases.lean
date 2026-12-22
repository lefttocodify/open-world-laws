import OWL.World.ZZ.Cells.GovPowersDecree.Encoding

/-!
# Zedland's decrees: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovPowersDecree

open OWL OWL.Topics.Gov.Powers.Decree.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- In ordinary times the Government decrees on any matter but five. -/
theorem five_matters_excluded :
    (cell.standard day2026).1 = "ordinary-times" ∧
    (cell.standard day2026).2.value?.map (·.make.value?) = some (some [.decision .cabinet]) ∧
    (cell.standard day2026).2.value?.map (·.matters.value?) =
      some (some (.allBut [.constitution .anyPart, .elections, .criminal, .tax, .budget])) := by
  and_intros <;> rfl

/-- During a state of emergency a decree may also deal with the budget. -/
theorem the_budget_in_an_emergency :
    (cell.fire day2026 { emergency := true }).1 = "emergency" ∧
    (cell.fire day2026 { emergency := true }).2.value?.map (·.matters.value?) =
      some (some (.allBut [.constitution .anyPart, .elections, .criminal, .tax])) := by
  and_intros <;> rfl

/-- A decree lapses unless the Assembly approves it within 30 days by a majority of the votes
cast, in an emergency as in ordinary times. -/
theorem approved_within_thirty_days :
    (cell.standard day2026).2.value?.map (·.approve.value?) =
      some (some
        [.deadline { count := 30, unit := .unqualifiedDay } .fails,
          .vote .legislature [majorityOfVotesCast]]) ∧
    (cell.fire day2026 { emergency := true }).2.value?.map (·.approve.value?) =
      some (some
        [.deadline { count := 30, unit := .unqualifiedDay } .fails,
          .vote .legislature [majorityOfVotesCast]]) := by
  and_intros <;> rfl

/-- The answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovPowersDecree
