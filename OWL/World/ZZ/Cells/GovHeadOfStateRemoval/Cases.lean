import OWL.World.ZZ.Cells.GovHeadOfStateRemoval.Encoding

/-!
# Zedland's removal of the President: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovHeadOfStateRemoval

open OWL OWL.Topics.Gov.HeadOfState.Removal.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Two ways, both for cause: a grave breach, and permanent incapacity. -/
theorem two_ways_for_cause :
    (cell.standard day2026).1 = "president" ∧
    (cell.standard day2026).2.value?.map (·.ways.value?) = some (some [breach, incapacity]) := by
  and_intros <;> rfl

/-- The topic compares the ways as a set: incapacity first is the same answer. -/
theorem ways_in_any_order :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { ways := .determined [incapacity, breach] [a37] }) = some true := by
  and_intros <;> rfl

/-- Without the Supreme Court's finding, the Assembly's vote alone would be a different way. -/
theorem the_court_must_find_the_breach :
    Same.same breach
      (.forCause
        [ .initiative [.members .legislature (.share oneThirdOfAllMembers)],
          .vote .legislature [twoThirdsOfAllMembers] ]) = false := by
  and_intros <;> rfl

/-- The answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovHeadOfStateRemoval
