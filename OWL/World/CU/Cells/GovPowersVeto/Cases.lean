import OWL.World.CU.Cells.GovPowersVeto.Encoding

/-!
# Cuba's veto: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovPowersVeto

open OWL OWL.Topics.Gov.Powers.Veto.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- The President has no veto from the Constitution's first day: the list is determined, and
empty. -/
theorem no_veto_from_10_april_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "presidential-endorsement" ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.kinds) =
      some (.determined [] [c128]) := by
  and_intros <;> rfl

/-- Nor under Ley 131/2019, whose article 151 the list then cites too. -/
theorem no_veto_under_law_131 :
    (cell.standard { year := 2020, month := 6, day := 1 }).1 = "presidential-endorsement" ∧
    (cell.standard { year := 2020, month := 6, day := 1 }).2.value?.map (·.kinds) =
      some (.determined [] [c128, l151]) := by
  and_intros <;> rfl

/-- Nor in 2026, under Ley 136/2020 as well. -/
theorem no_veto_in_2026 :
    (cell.standard day2026).1 = "presidential-endorsement" ∧
    (cell.standard day2026).2.value?.map (·.kinds) =
      some (.determined [] [c128, l151, p46]) := by
  and_intros <;> rfl

/-- With no veto, there is nothing for the Assembly to override, in each version. -/
theorem nothing_to_override :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.override) =
      some (.notApplicable
        "The President endorses every law the Assembly passes, so there is no veto to override."
        [c128]) ∧
    (cell.standard { year := 2020, month := 6, day := 1 }).2.value?.map (·.override) =
      some (.notApplicable
        "The President endorses every law the Assembly passes, so there is no veto to override."
        [c128, l151]) ∧
    (cell.standard day2026).2.value?.map (·.override) =
      some (.notApplicable
        "The President endorses every law the Assembly passes, so there is no veto to override."
        [c128, l151, p46]) := by
  and_intros <;> rfl

/-- Ley 131/2019 sets the time from 16 January 2020. The day before, no text sets one, neither the
Constitution nor the Assembly's rules of 1996; from that day, only which days are working days is
left to a person. -/
theorem time_from_16_january_2020 :
    (cell.standard { year := 2020, month := 1, day := 15 }).2.value?.map (·.time) =
      some (.noRule searches [c128, r5]) ∧
    (cell.standard { year := 2020, month := 1, day := 16 }).2.value?.map (·.time) =
      some (.undetermined [workingDays131]) := by
  and_intros <;> rfl

/-- From 24 December 2020 the time rests on article 46 of Ley 136/2020, and the day before it does
not. -/
theorem time_from_24_december_2020 :
    (cell.standard { year := 2020, month := 12, day := 23 }).2.value?.map (·.time) =
      some (.undetermined [workingDays131]) ∧
    (cell.standard { year := 2020, month := 12, day := 24 }).2.value?.map (·.time) =
      some (.undetermined [workingDays136]) := by
  and_intros <;> rfl

/-- From the Constitution's first day until Ley 131/2019 there is no rule on the time, and nothing
waits for a text or is left to a person. -/
theorem nothing_open_before_law_131 :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.time) =
      some (.noRule searches [c128, r5]) ∧
    blockersOf (cell.standard { year := 2019, month := 4, day := 10 }).2 = [] ∧
    blockersOf (cell.standard { year := 2020, month := 1, day := 15 }).2 = [] := by
  and_intros <;> rfl

/-- In 2026 the only thing open is which days are working days, and nothing waits for a text. -/
theorem one_human_point_in_2026 :
    blockersOf (cell.standard day2026).2 = [workingDays136] ∧
    isPartial (cell.standard day2026).2 = false := by
  and_intros <;> rfl

/-- The constitutional reform of 2025 changes nothing: the answer is the same on each side of its
first day. -/
theorem the_reform_of_2025_changes_nothing :
    (cell.standard { year := 2025, month := 7, day := 17 }).2 =
      (cell.standard { year := 2025, month := 7, day := 18 }).2 := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPowersVeto
