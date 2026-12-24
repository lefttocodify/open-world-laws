import OWL.World.CU.Cells.CivicCitizenshipDual.Encoding

/-!
# Cuba's dual citizenship: the cases of review 485

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipDual

open OWL OWL.Topics.Civic.Citizenship.Dual.V1

/-- The cell covers from 10 April 2019. -/
theorem r485_day_before_coverage :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Constitution, article 36: acquiring another citizenship does not lose the Cuban one. -/
theorem r485_constitution_day_acquiring :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (·.acquiring.value?) = some (some .keeps) := by
  and_intros <;> rfl

/-- The law on naturalisation in force then is not held, and the Constitution asks nothing on it. -/
theorem r485_constitution_day_naturalising :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (·.naturalising.isDetermined) = some false := by
  and_intros <;> rfl

/-- Constitution, article 36: acquiring another citizenship does not lose the Cuban one. -/
theorem r485_june_2020_acquiring :
    (cell.standard { year := 2020, month := 6, day := 1 }).2.value?.map
      (·.acquiring.value?) = some (some .keeps) := by
  and_intros <;> rfl

/-- The law on naturalisation in force then is not held, and the Constitution asks nothing on it. -/
theorem r485_june_2020_naturalising :
    (cell.standard { year := 2020, month := 6, day := 1 }).2.value?.map
      (·.naturalising.isDetermined) = some false := by
  and_intros <;> rfl

/-- Constitution, article 36: acquiring another citizenship does not lose the Cuban one. -/
theorem r485_last_day_before_ley_acquiring :
    (cell.standard { year := 2026, month := 10, day := 31 }).2.value?.map
      (·.acquiring.value?) = some (some .keeps) := by
  and_intros <;> rfl

/-- The law on naturalisation in force then is not held, and the Constitution asks nothing on it. -/
theorem r485_last_day_before_ley_naturalising :
    (cell.standard { year := 2026, month := 10, day := 31 }).2.value?.map
      (·.naturalising.isDetermined) = some false := by
  and_intros <;> rfl

/-- No text held makes a Cuban with two citizenships from birth choose. -/
theorem r485_constitution_day_from_birth :
    ¬ ((cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (·.fromBirth.value?) = some (some false)) := by
  decide +kernel

/-- Ley 172, article 14.1: the same, and article 52 lists no loss for it. -/
theorem r485_ley_day_acquiring :
    (cell.standard { year := 2026, month := 11, day := 1 }).2.value?.map
      (·.acquiring.value?) = some (some .keeps) := by
  and_intros <;> rfl

/-- Ley 172, articles 36 and 38: the conditions of naturalisation ask no renunciation. -/
theorem r485_ley_day_naturalising :
    (cell.standard { year := 2026, month := 11, day := 1 }).2.value?.map
      (·.naturalising.value?) = some (some false) := by
  and_intros <;> rfl

/-- Ley 172, articles 7 and 52: no choice is asked of one with two citizenships. -/
theorem r485_ley_day_from_birth :
    (cell.standard { year := 2026, month := 11, day := 1 }).2.value?.map
      (·.fromBirth.value?) = some (some true) := by
  and_intros <;> rfl

/-- Ley 172, article 14.1: the same, and article 52 lists no loss for it. -/
theorem r485_december_2026_acquiring :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.acquiring.value?) = some (some .keeps) := by
  and_intros <;> rfl

/-- Ley 172, articles 36 and 38: the conditions of naturalisation ask no renunciation. -/
theorem r485_december_2026_naturalising :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.naturalising.value?) = some (some false) := by
  and_intros <;> rfl

/-- Ley 172, articles 7 and 52: no choice is asked of one with two citizenships. -/
theorem r485_december_2026_from_birth :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.fromBirth.value?) = some (some true) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCitizenshipDual
