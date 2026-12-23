import OWL.World.CU.Cells.GovLegislatureDissolution.Encoding

/-!
# Cuba's dissolution of the legislature: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovLegislatureDissolution

open OWL OWL.Topics.Gov.Legislature.Dissolution.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- No one may dissolve the Assembly, from the Constitution's first day: the list of ways is
determined, and empty. -/
theorem no_way_from_10_april_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "asamblea-nacional" ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.ways) =
      some (.determined [] [c105, c105more]) := by
  and_intros <;> rfl

/-- The same holds in 2026, under the Electoral Law as well. -/
theorem no_way_in_2026 :
    (cell.standard day2026).1 = "asamblea-nacional" ∧
    (cell.standard day2026).2.value?.map (·.ways.value?) = some (some []) := by
  and_intros <;> rfl

/-- With no power to dissolve, the bars are not applicable, in each version. -/
theorem no_bars_to_speak_of :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.bars) =
      some (.notApplicable "No text gives anyone a power to dissolve the Assembly, so there is \
        no dissolution to bar." [c105, c105more]) ∧
    (cell.standard day2026).2.value?.map (·.bars) =
      some (.notApplicable "No text gives anyone a power to dissolve the Assembly, so there is \
        no dissolution to bar." [c105, c105more, l12, l189]) := by
  and_intros <;> rfl

/-- From 13 July 2019 the empty list cites articles 12 and 189 of Ley 127/2019 too, and the day
before it does not. -/
theorem the_electoral_law_from_13_july_2019 :
    (cell.standard { year := 2019, month := 7, day := 12 }).1 = "asamblea-nacional" ∧
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map (·.ways) =
      some (.determined [] [c105, c105more]) ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).1 = "asamblea-nacional" ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.ways) =
      some (.determined [] [c105, c105more, l12, l189]) := by
  and_intros <;> rfl

/-- Ley 132/2019, on the municipal assemblies, Ley 136/2020, on the President, Ley 140/2021, on the
courts, and the constitutional reform of 2025 change nothing: the answer is the same on each side of
their first days. -/
theorem the_later_laws_change_nothing :
    (cell.standard { year := 2020, month := 1, day := 15 }).2 =
      (cell.standard { year := 2020, month := 1, day := 16 }).2 ∧
    (cell.standard { year := 2020, month := 12, day := 23 }).2 =
      (cell.standard { year := 2020, month := 12, day := 24 }).2 ∧
    (cell.standard { year := 2021, month := 12, day := 31 }).2 =
      (cell.standard { year := 2022, month := 1, day := 1 }).2 ∧
    (cell.standard { year := 2025, month := 7, day := 17 }).2 =
      (cell.standard { year := 2025, month := 7, day := 18 }).2 := by
  and_intros <;> rfl

/-- Nothing in the answer waits for a text or is left to a person, in either version. -/
theorem nothing_is_left_open :
    blockersOf (cell.standard { year := 2019, month := 4, day := 10 }).2 = [] ∧
    blockersOf (cell.standard day2026).2 = [] ∧
    (cell.standard day2026).2.isDetermined = true := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovLegislatureDissolution
