import OWL.World.ZZ.Cells.GovEmergencyPowers.Encoding

/-!
# Zedland's state of emergency: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovEmergencyPowers

open OWL OWL.Topics.Gov.EmergencyPowers.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The Government declares, and the declaration lapses unless the Assembly approves it within
seven days by a majority of all members. -/
theorem declared_by_the_government_and_approved_within_seven_days :
    (cell.standard day2026).2.value?.map (·.declare.value?) =
      some (some
        [ .decision .cabinet,
          .deadline { count := 7, unit := .unqualifiedDay } .fails,
          .vote .legislature [majorityOfAllMembers] ]) := by
  and_intros <;> rfl

/-- Seven days as the text counts them are neither a week nor seven calendar days: article 70
does not say which kind of day it counts, so its deadline converts into neither. -/
theorem seven_days_as_counted_are_not_a_week :
    (cell.standard day2026).2.value?.map (fun a => Same.same a.declare
      (.determined
        [ .decision .cabinet,
          .deadline { count := 1, unit := .week } .fails,
          .vote .legislature [majorityOfAllMembers] ]
        [a70approve])) = some false ∧
    (cell.standard day2026).2.value?.map (fun a => Same.same a.declare
      (.determined
        [ .decision .cabinet,
          .deadline { count := 7, unit := .day } .fails,
          .vote .legislature [majorityOfAllMembers] ]
        [a70approve])) = some false := by
  and_intros <;> rfl

/-- A declaration that the Assembly does not approve in time lapses: a deadline whose text stated
no consequence would be a different answer. -/
theorem lapses_unless_approved :
    (cell.standard day2026).2.value?.map (fun a => Same.same a.declare
      (.determined
        [ .decision .cabinet,
          .deadline { count := 7, unit := .unqualifiedDay } .unstated,
          .vote .legislature [majorityOfAllMembers] ]
        [a70approve])) = some false := by
  and_intros <;> rfl

/-- Thirty days at a time, renewed by three fifths of all members, with no limit in all. -/
theorem thirty_days_renewable_without_limit :
    (cell.standard day2026).2.value?.map (·.lasts.value?) =
      some (some { count := 30, unit := .unqualifiedDay }) ∧
    (cell.standard day2026).2.value?.map (·.renew.value?) =
      some (some [.vote .legislature [threeFifthsOfAllMembers]]) ∧
    (cell.standard day2026).2.value?.map (·.longest.value?) = some (some none) := by
  and_intros <;> rfl

/-- Which rights an emergency may suspend waits for the Covenant, which the mirror does not hold,
so the answer is partial, and nothing in it is left to a person. -/
theorem rights_wait_for_the_covenant :
    (cell.standard day2026).2.value?.map (·.rights.value?) = some none ∧
    isPartial (cell.standard day2026).2 = true ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovEmergencyPowers
