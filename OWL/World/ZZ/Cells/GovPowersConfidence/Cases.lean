import OWL.World.ZZ.Cells.GovPowersConfidence.Encoding

/-!
# Zedland's motion of censure: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovPowersConfidence

open OWL OWL.Topics.Gov.Powers.Confidence.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- A fifth of all members move, 48 hours pass, and a majority of all members adopt; the
Government then resigns. -/
theorem a_fifth_moves_and_a_majority_of_all_members_adopts :
    (cell.standard day2026).2.value?.map (·.motion.value?) =
      some (some
        [ .initiative [.members .legislature (.share oneFifthOfAllMembers)],
          .wait { count := 48, unit := .hour },
          .vote .legislature [majorityOfAllMembers] ]) ∧
    (cell.standard day2026).2.value?.map (·.follows.value?) = some (some .resign) := by
  and_intros <;> rfl

/-- Forty-eight hours are the same wait as two days. -/
theorem forty_eight_hours_are_two_days :
    (cell.standard day2026).2.value?.map (fun a => Same.same a.motion
      (.determined
        [ .initiative [.members .legislature (.share oneFifthOfAllMembers)],
          .wait { count := 2, unit := .day },
          .vote .legislature [majorityOfAllMembers] ]
        [a43wait])) = some true := by
  and_intros <;> rfl

/-- The answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The motion names no successor: a constructive motion would be a different answer. -/
theorem no_successor_named :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { motion := a.motion
        follows := .determined .successor [a43vote] }) = some false := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovPowersConfidence
