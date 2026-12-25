import OWL.World.CU.Cells.CivicCitizenshipDual.Encoding

/-!
# Cuba's dual citizenship: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipDual

open OWL OWL.Topics.Civic.Citizenship.Dual.V1

/-- The first day of the cell, the first on which the mirror holds the Constitution of 1976. -/
def start : Date := { year := 1992, month := 7, day := 13 }

/-- The last day of the Constitution of 1976. -/
def last : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def opening : Date := { year := 2019, month := 4, day := 10 }

/-- The last day before Ley 172/2024. -/
def eve : Date := { year := 2026, month := 10, day := 31 }

/-- The first day of Ley 172/2024. -/
def lawDay : Date := { year := 2026, month := 11, day := 1 }

/-- A day in December 2026. -/
def later : Date := { year := 2026, month := 12, day := 24 }

/-- Under the Constitution of 1976, the standard citizen who acquires another citizenship loses the
Cuban one, on the first day of the cell and on the last of that Constitution. -/
theorem citizen_loses_under_the_constitution_of_1976 :
    (cell.standard start).1 = "lost-under-the-constitution-of-1976" ∧
    (cell.standard start).2 =
      .determined
        { acquiring := .determined .loses [c32]
          naturalising := .undetermined [renouncing]
          fromBirth := .undetermined [admitted] }
        [c32] ∧
    (cell.standard last).1 = "lost-under-the-constitution-of-1976" ∧
    ((cell.standard last).2.map (·.acquiring)).value? = some (.determined .loses [c32]) := by
  and_intros <;> rfl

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

/-- Until 31 October 2026 what naturalisation asked of a resident waits for the Ley 51 of 1985. -/
theorem naturalising_waits_for_the_registry_law :
    ((cell.standard opening).2.map (·.naturalising)).value? =
      some (.undetermined [renouncing]) ∧
    ((cell.standard eve).2.map (·.naturalising)).value? =
      some (.undetermined [renouncing]) := by
  and_intros <;> rfl

/-- Until 31 October 2026 another citizenship held from birth is left to a person. -/
theorem from_birth_is_left_to_a_person :
    ((cell.standard opening).2.map (·.fromBirth)).value? = some (.undetermined [causes]) ∧
    ((cell.standard eve).2.map (·.fromBirth)).value? = some (.undetermined [causes]) := by
  and_intros <;> rfl

/-- The husband or wife of a Cuban had to give up the other citizenship first, under both
Constitutions, and need not from 1 November 2026. -/
theorem spouse_had_to_renounce :
    (cell.fire start { standing := .spouse }).1 = "spouse-of-a-cuban" ∧
    (cell.fire start { standing := .spouse }).2 =
      .determined
        { acquiring := .determined .loses [c32]
          naturalising := .determined true [r8b]
          fromBirth := .undetermined [admitted] }
        [c32, r8b] ∧
    (cell.fire last { standing := .spouse }).1 = "spouse-of-a-cuban" ∧
    (cell.fire opening { standing := .spouse }).1 = "spouse-of-a-cuban" ∧
    (cell.fire opening { standing := .spouse }).2 =
      .determined
        { acquiring := .determined .keeps [c36]
          naturalising := .determined true [c35, r8b]
          fromBirth := .undetermined [causes] }
        [c36, c35, r8b] ∧
    (cell.fire eve { standing := .spouse }).1 = "spouse-of-a-cuban" ∧
    (cell.fire lawDay { standing := .spouse }).1 = "kept-by-the-citizenship-law" ∧
    ((cell.fire lawDay { standing := .spouse }).2.map (·.naturalising)).value? =
      some (.determined false [requirements, formalities]) := by
  and_intros <;> rfl

/-- Until 31 October 2026 what was asked of the child of a naturalised parent waits for two texts.
-/
theorem child_of_a_naturalised_parent :
    (cell.fire start { standing := .child }).1 = "child-of-a-naturalised-parent" ∧
    (cell.fire start { standing := .child }).2 =
      .determined
        { acquiring := .determined .loses [c32]
          naturalising := .undetermined [childhood, renouncing]
          fromBirth := .undetermined [admitted] }
        [c32, r8g] ∧
    (cell.fire eve { standing := .child }).1 = "child-of-a-naturalised-parent" ∧
    (cell.fire eve { standing := .child }).2 =
      .determined
        { acquiring := .determined .keeps [c36]
          naturalising := .undetermined [childhood, renouncing]
          fromBirth := .undetermined [causes] }
        [c36, r8g] ∧
    (cell.fire lawDay { standing := .child }).1 = "kept-by-the-citizenship-law" := by
  and_intros <;> rfl

/-- Until 31 October 2026 whether a naturalised Cuban could keep the citizenship they had from birth
is left to a person. -/
theorem naturalised_citizen :
    (cell.fire start { standing := .naturalised }).1 = "naturalised-citizen" ∧
    (cell.fire start { standing := .naturalised }).2 =
      .determined
        { acquiring := .determined .loses [c32]
          naturalising := .undetermined [renouncing]
          fromBirth := .undetermined [kept] }
        [c32, r33] ∧
    (cell.fire eve { standing := .naturalised }).1 = "naturalised-citizen" ∧
    (cell.fire eve { standing := .naturalised }).2 =
      .determined
        { acquiring := .determined .keeps [c36]
          naturalising := .undetermined [renouncing]
          fromBirth := .undetermined [kept] }
        [c36, r33] ∧
    (cell.fire lawDay { standing := .naturalised }).1 = "kept-by-the-citizenship-law" := by
  and_intros <;> rfl

/-- The Constitution of 2019 keeps the citizenship from its first day. -/
theorem first_day_of_the_constitution_of_2019 :
    (cell.standard opening).1 = "kept-by-the-constitution" ∧
    ((cell.standard opening).2.map (·.acquiring)).value? = some (.determined .keeps [c36]) := by
  and_intros <;> rfl

/-- The day before the mirror holds the Constitution of 1976 is outside the cell. -/
theorem day_before_is_outside :
    (cell.standard { year := 1992, month := 7, day := 12 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1992, month := 7, day := 12 }).2 = true := by
  and_intros <;> rfl

/-- The version changes between 31 October and 1 November 2026. -/
theorem law_starts_on_the_first_of_november :
    (cell.standard { year := 2026, month := 10, day := 31 }).1 = "kept-by-the-constitution" ∧
    (cell.standard { year := 2026, month := 11, day := 1 }).1 = "kept-by-the-citizenship-law" := by
  and_intros <;> rfl

/-- A gap and an open point stand in the way until 31 October 2026, and nothing from the day
after. -/
theorem blockers_end_with_the_law :
    blockersOf (cell.standard eve).2 = [renouncing, causes] ∧
    blockersOf (cell.standard lawDay).2 = [] := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCitizenshipDual
