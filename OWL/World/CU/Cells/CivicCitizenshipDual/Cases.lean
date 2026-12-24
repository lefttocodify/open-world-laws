import OWL.World.CU.Cells.CivicCitizenshipDual.Encoding

/-!
# Cuba's dual citizenship: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipDual

open OWL OWL.Topics.Civic.Citizenship.Dual.V1

/-- The first day of the Constitution of 2019, and of the cell. -/
def opening : Date := { year := 2019, month := 4, day := 10 }

/-- The last day before Ley 172/2024. -/
def eve : Date := { year := 2026, month := 10, day := 31 }

/-- The first day of Ley 172/2024. -/
def lawDay : Date := { year := 2026, month := 11, day := 1 }

/-- A day in December 2026. -/
def later : Date := { year := 2026, month := 12, day := 24 }

/-- The standard citizen, who acquires another citizenship in 2022, keeps the Cuban one, by article
36 of the Constitution alone. -/
theorem citizen_keeps_under_the_constitution :
    (cell.standard { year := 2022, month := 6, day := 1 }).1 = "kept-by-the-constitution" ∧
    ((cell.standard { year := 2022, month := 6, day := 1 }).2.map (·.acquiring)).value? =
      some (.determined .keeps [c36]) := by
  and_intros <;> rfl

/-- The standard citizen, who acquires another citizenship in December 2026, keeps the Cuban one,
now by Ley 172/2024 as well. -/
theorem citizen_keeps_under_the_law :
    (cell.standard later).1 = "kept-by-the-citizenship-law" ∧
    ((cell.standard later).2.map (·.acquiring)).value? =
      some (.determined .keeps [c36, keeping, losses]) := by
  and_intros <;> rfl

/-- From 1 November 2026 a foreign national who is naturalised need not give up another citizenship:
neither the requirements nor the formalities ask for it. -/
theorem naturalised_need_not_renounce :
    ((cell.standard later).2.map (·.naturalising)).value? =
      some (.determined false [requirements, formalities]) := by
  and_intros <;> rfl

/-- From 1 November 2026 a person with another citizenship since birth keeps both, with no choice to
make. -/
theorem both_from_birth_are_kept :
    ((cell.standard later).2.map (·.fromBirth)).value? =
      some (.determined true [losses, deprivations, keeping, several]) := by
  and_intros <;> rfl

/-- Until 31 October 2026 naturalisation waits for the Decreto 358 of 1944. -/
theorem naturalising_waits_for_the_decree :
    ((cell.standard opening).2.map (·.naturalising)).value? =
      some (.undetermined [decreeNaturalising]) ∧
    ((cell.standard eve).2.map (·.naturalising)).value? =
      some (.undetermined [decreeNaturalising]) := by
  and_intros <;> rfl

/-- Until 31 October 2026 another citizenship held from birth waits for the same decree. -/
theorem from_birth_waits_for_the_decree :
    ((cell.standard opening).2.map (·.fromBirth)).value? =
      some (.undetermined [decreeFromBirth]) ∧
    ((cell.standard eve).2.map (·.fromBirth)).value? =
      some (.undetermined [decreeFromBirth]) := by
  and_intros <;> rfl

/-- The first day of the cell already has the Constitution's answer. -/
theorem first_day_keeps :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "kept-by-the-constitution" ∧
    ((cell.standard { year := 2019, month := 4, day := 10 }).2.map (·.acquiring)).value? =
      some (.determined .keeps [c36]) := by
  and_intros <;> rfl

/-- The day before is outside the cell. -/
theorem day_before_is_outside :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

/-- The version changes between 31 October and 1 November 2026. -/
theorem law_starts_on_the_first_of_november :
    (cell.standard { year := 2026, month := 10, day := 31 }).1 = "kept-by-the-constitution" ∧
    (cell.standard { year := 2026, month := 11, day := 1 }).1 = "kept-by-the-citizenship-law" := by
  and_intros <;> rfl

/-- Two gaps stand in the way until 31 October 2026, and nothing from 1 November 2026. -/
theorem blockers_end_with_the_law :
    blockersOf (cell.standard eve).2 = [decreeNaturalising, decreeFromBirth] ∧
    blockersOf (cell.standard lawDay).2 = [] := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCitizenshipDual
