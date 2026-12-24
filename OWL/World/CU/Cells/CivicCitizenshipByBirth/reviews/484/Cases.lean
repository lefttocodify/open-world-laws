import OWL.World.CU.Cells.CivicCitizenshipByBirth.Encoding

/-!
# Cuba's citizenship by birth: the cases of review 484

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipByBirth

open OWL OWL.Topics.Civic.Citizenship.ByBirth.V1

/-- The cell covers from 1 January 2018. -/
theorem r484_day_before_coverage :
    (cell.standard { year := 2017, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- In 2018 the Constitution of 1976 is in force and is not held, and Decreto-Ley 352 speaks only of
birth abroad. What birth in Cuba gives is open. -/
theorem r484_soil_2018 :
    (cell.standard { year := 2018, month := 6, day := 1 }).2.value?.map
      (·.soil.isDetermined) = some false := by
  and_intros <;> rfl

/-- Decreto-Ley 352, article 1: a child born abroad to a Cuban mother acquires citizenship by birth.
-/
theorem r484_mother_2018 :
    (cell.standard { year := 2018, month := 6, day := 1 }).2.value?.map
      (·.throughMother.value?) = some (some true) := by
  and_intros <;> rfl

/-- Decreto-Ley 352, article 1: the same through the father. -/
theorem r484_father_2018 :
    (cell.standard { year := 2018, month := 6, day := 1 }).2.value?.map
      (·.throughFather.value?) = some (some true) := by
  and_intros <;> rfl

/-- On 9 April 2019, the eve of the Constitution, birth in Cuba is still open. -/
theorem r484_soil_eve_of_constitution :
    (cell.standard { year := 2019, month := 4, day := 9 }).2.value?.map
      (·.soil.isDetermined) = some false := by
  and_intros <;> rfl

/-- Constitution, article 34 a): a child of non-residents is a citizen on the requirements of the
law, so birthright turns on the parents' status. -/
theorem r484_soil_constitution_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (·.soil.value?) = some (some .conditional) := by
  and_intros <;> rfl

/-- Constitution, article 34 c): born abroad to a Cuban mother. -/
theorem r484_mother_2020 :
    (cell.standard { year := 2020, month := 6, day := 1 }).2.value?.map
      (·.throughMother.value?) = some (some true) := by
  and_intros <;> rfl

/-- Constitution, article 34 c): born abroad to a Cuban father. -/
theorem r484_father_2020 :
    (cell.standard { year := 2020, month := 6, day := 1 }).2.value?.map
      (·.throughFather.value?) = some (some true) := by
  and_intros <;> rfl

/-- Ley 172, article 28: a child of non-residents needs the parents' regular stay, documents and 180
days. -/
theorem r484_soil_2026 :
    (cell.standard { year := 2026, month := 11, day := 2 }).2.value?.map
      (·.soil.value?) = some (some .conditional) := by
  and_intros <;> rfl

/-- Ley 172, article 30: born abroad to a mother who is a citizen born in Cuba, on registration. -/
theorem r484_mother_2026 :
    (cell.standard { year := 2026, month := 11, day := 2 }).2.value?.map
      (·.throughMother.value?) = some (some true) := by
  and_intros <;> rfl

/-- Ley 172, article 30: the same through the father. -/
theorem r484_father_2026 :
    (cell.standard { year := 2026, month := 11, day := 2 }).2.value?.map
      (·.throughFather.value?) = some (some true) := by
  and_intros <;> rfl

/-- Constitution, article 34 a): the children of foreigners in the service of their government are
left out. -/
theorem r484_service_soil_2020 :
    (cell.fire { year := 2020, month := 6, day := 1 } { family := .service }).2.value?.map
      (·.soil.value?) = some (some .none) := by
  and_intros <;> rfl

/-- Ley 172, article 2.2 a): they are still left out. -/
theorem r484_service_soil_2026 :
    (cell.fire { year := 2026, month := 11, day := 2 } { family := .service }).2.value?.map
      (·.soil.value?) = some (some .none) := by
  and_intros <;> rfl

/-- In 2018 no text held says what such a child gets. -/
theorem r484_service_soil_2018 :
    (cell.fire { year := 2018, month := 6, day := 1 } { family := .service }).2.value?.map
      (·.soil.isDetermined) = some false := by
  and_intros <;> rfl

/-- Ley 172, article 28.2: citizenship on conditions about the parents' stay. -/
theorem r484_nonresident_soil_2026 :
    (cell.fire { year := 2026, month := 11, day := 2 } { family := .nonresident }).2.value?.map
      (·.soil.value?) = some (some .conditional) := by
  and_intros <;> rfl

/-- Constitution, article 34 a): a child of non-residents is among the citizens by birth, on the
law's requirements, so birth is not without effect. -/
theorem r484_nonresident_soil_2020 :
    ¬ ((cell.fire { year := 2020, month := 6, day := 1 } { family := .nonresident }).2.value?.map
      (·.soil.value?) = some (some .none)) := by
  decide +kernel

/-- Decreto-Ley 352, second special provision: the file is closed, so the child is not then a
citizen through the mother. -/
theorem r484_opposed_mother_2020 :
    ¬ ((cell.fire { year := 2020, month := 6, day := 1 } { family := .opposed }).2.value?.map
      (·.throughMother.value?) = some (some true)) := by
  decide +kernel

/-- Decreto-Ley 352, second special provision: the same through the father. -/
theorem r484_opposed_father_2020 :
    ¬ ((cell.fire { year := 2020, month := 6, day := 1 } { family := .opposed }).2.value?.map
      (·.throughFather.value?) = some (some true)) := by
  decide +kernel

/-- On 31 October 2026, the last day of Decreto-Ley 352, its bar still holds. -/
theorem r484_opposed_eve_of_ley :
    ¬ ((cell.fire { year := 2026, month := 10, day := 31 } { family := .opposed }).2.value?.map
      (·.throughMother.value?) = some (some true)) := by
  decide +kernel

/-- Ley 172 repeals Decreto-Ley 352 and keeps no such bar, from 1 November 2026. -/
theorem r484_opposed_ley_day :
    (cell.fire { year := 2026, month := 11, day := 1 } { family := .opposed }).2.value?.map
      (·.throughMother.value?) = some (some true) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCitizenshipByBirth
