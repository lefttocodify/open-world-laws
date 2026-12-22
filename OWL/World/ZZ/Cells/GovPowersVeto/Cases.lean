import OWL.World.ZZ.Cells.GovPowersVeto.Encoding

/-!
# Zedland's President's veto: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovPowersVeto

open OWL OWL.Topics.Gov.Powers.Veto.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The President may return the whole law, and the Assembly overrides by a majority of all
members. -/
theorem return_of_the_whole_law :
    (cell.standard day2026).2.value?.map (·.kinds.value?) = some (some [.whole]) ∧
    (cell.standard day2026).2.value?.map (·.override.value?) =
      some (some [.vote .legislature [majorityOfAllMembers]]) := by
  and_intros <;> rfl

/-- The time to promulgate rests on convention: the answer is finished, since unwritten law is
outside what the project encodes, and nothing is left to a person. -/
theorem the_time_rests_on_convention :
    (cell.standard day2026).2.value?.map (·.time.value?) = some none ∧
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The President returns the whole law: a veto of some of its provisions is not among the kinds.
-/
theorem no_veto_of_a_part :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { kinds := .determined [.whole, .part] [a38]
        override := a.override
        time := a.time }) = some false := by
  and_intros <;> rfl

/-- A majority of all members is not a majority of the votes cast. -/
theorem all_members_not_votes_cast :
    (cell.standard day2026).2.value?.map (fun a => Same.same a.override
      (.determined
        [.vote .legislature
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]]
        [a38override])) = some false := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovPowersVeto
