import OWL.World.CU.Cells.CivicCitizenshipByBirth.Encoding

/-!
# Cuba's citizenship by birth: the cases of review 628

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipByBirth

open OWL OWL.Topics.Civic.Citizenship.ByBirth.V1

/-- What birth in Cuba gives, where the text settles it. -/
def r628_soil : Date → Family → Option Soil :=
  fun d f => (cell.fire d { family := f }).2.value?.bind (fun a => a.soil.value?)

/-- Whether a child born abroad is a citizen through the mother, where the text settles it. -/
def r628_mother : Date → Family → Option Bool :=
  fun d f => (cell.fire d { family := f }).2.value?.bind (fun a => a.throughMother.value?)

/-- Whether a child born abroad is a citizen through the father, where the text settles it. -/
def r628_father : Date → Family → Option Bool :=
  fun d f => (cell.fire d { family := f }).2.value?.bind (fun a => a.throughFather.value?)

/-- The day before the first day of the cell. -/
def r628_uncovered : Date := { year := 1992, month := 7, day := 12 }

/-- The first day of the cell. -/
def r628_first : Date := { year := 1992, month := 7, day := 13 }

/-- The day before Decreto-Ley 352 came into force. -/
def r628_predecree : Date := { year := 2017, month := 12, day := 31 }

/-- The first day of Decreto-Ley 352. -/
def r628_decree : Date := { year := 2018, month := 1, day := 1 }

/-- The first day of the Constitution of 2019. -/
def r628_new : Date := { year := 2019, month := 4, day := 10 }

/-- The last day of Decreto-Ley 352. -/
def r628_last : Date := { year := 2026, month := 10, day := 31 }

/-- The first day of Ley 172. -/
def r628_law : Date := { year := 2026, month := 11, day := 1 }

/-- The day of this reading. -/
def r628_today : Date := { year := 2026, month := 12, day := 24 }

/-- Decreto-Ley 352 sets the formalities, for either parent. -/
theorem r628_descent_decree :
    r628_mother r628_decree .ordinary = some true ∧ r628_father r628_decree .ordinary =
      some true := by
  and_intros <;> rfl

/-- Article 34 c) of the Constitution of 2019, for either parent. -/
theorem r628_descent_new :
    r628_mother r628_new .ordinary = some true ∧ r628_father r628_new .ordinary = some true := by
  and_intros <;> rfl

/-- The same on the last day of the decree-law. -/
theorem r628_descent_last :
    r628_mother r628_last .ordinary = some true ∧ r628_father r628_last .ordinary = some true := by
  and_intros <;> rfl

/-- Article 2.2 d) of Ley 172, for either parent. -/
theorem r628_descent_law :
    r628_mother r628_law .ordinary = some true ∧ r628_father r628_law .ordinary = some true := by
  and_intros <;> rfl

/-- The same today. -/
theorem r628_descent_today :
    r628_mother r628_today .ordinary = some true ∧ r628_father r628_today .ordinary =
      some true := by
  and_intros <;> rfl

/-- A Cuban parent on an official mission gives citizenship to the child born abroad. -/
theorem r628_mission_first :
    r628_mother r628_first .mission = some true ∧ r628_father r628_first .mission = some true := by
  and_intros <;> rfl

/-- A Cuban parent on an official mission gives citizenship to the child born abroad. -/
theorem r628_mission_new :
    r628_mother r628_new .mission = some true ∧ r628_father r628_new .mission = some true := by
  and_intros <;> rfl

/-- A Cuban parent on an official mission gives citizenship to the child born abroad. -/
theorem r628_mission_today :
    r628_mother r628_today .mission = some true ∧ r628_father r628_today .mission = some true := by
  and_intros <;> rfl

/-- Ley 172 repeals Decreto-Ley 352 and keeps no such bar. -/
theorem r628_opposed_law :
    r628_mother r628_law .opposed = some true ∧ r628_father r628_law .opposed = some true := by
  and_intros <;> rfl

/-- The children of foreigners in the service of their government are excepted. -/
theorem r628_service_first : r628_soil r628_first .service = some .none := by
  and_intros <;> rfl

/-- The children of foreigners in the service of their government are excepted. -/
theorem r628_service_new : r628_soil r628_new .service = some .none := by
  and_intros <;> rfl

/-- The children of foreigners in the service of their government are excepted. -/
theorem r628_service_law : r628_soil r628_law .service = some .none := by
  and_intros <;> rfl

/-- The children of foreigners in the service of their government are excepted. -/
theorem r628_service_today : r628_soil r628_today .service = some .none := by
  and_intros <;> rfl

/-- Article 28.2 of Ley 172 asks more of parents who are not residents. -/
theorem r628_soil_law : r628_soil r628_law .ordinary = some .conditional := by
  and_intros <;> rfl

/-- The child of a non-resident is a citizen on the conditions of article 28.2. -/
theorem r628_nonresident_law : r628_soil r628_law .nonresident = some .conditional := by
  and_intros <;> rfl

/-- Article 28.2 of Ley 172 asks more of parents who are not residents. -/
theorem r628_soil_today : r628_soil r628_today .ordinary = some .conditional := by
  and_intros <;> rfl

/-- The child of a non-resident is a citizen on the conditions of article 28.2. -/
theorem r628_nonresident_today : r628_soil r628_today .nonresident = some .conditional := by
  and_intros <;> rfl

/-- Article a) of both constitutions counts those born in Cuba. -/
theorem r628_soil_not_none_first : r628_soil r628_first .ordinary ≠ some .none := by
  decide

/-- It leaves their requirements to the law and does not except them. -/
theorem r628_nonresident_not_none_first : r628_soil r628_first .nonresident ≠ some .none := by
  decide

/-- Article a) of both constitutions counts those born in Cuba. -/
theorem r628_soil_not_none_new : r628_soil r628_new .ordinary ≠ some .none := by
  decide

/-- It leaves their requirements to the law and does not except them. -/
theorem r628_nonresident_not_none_new : r628_soil r628_new .nonresident ≠ some .none := by
  decide

/-- Article a) of both constitutions counts those born in Cuba. -/
theorem r628_soil_not_none_last : r628_soil r628_last .ordinary ≠ some .none := by
  decide

/-- It leaves their requirements to the law and does not except them. -/
theorem r628_nonresident_not_none_last : r628_soil r628_last .nonresident ≠ some .none := by
  decide

/-- The cell starts on 13 July 1992. -/
theorem r628_uncovered_day :
    (cell.fire r628_uncovered { family := .ordinary }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Written after reading: whether the child born abroad had to settle in Cuba is left open in
1992. -/
theorem r628_after_descent_first :
    r628_mother r628_first .ordinary = none ∧ r628_father r628_first .ordinary = none := by
  and_intros <;> rfl

/-- Written after reading: the same the day before Decreto-Ley 352. -/
theorem r628_after_descent_predecree :
    r628_mother r628_predecree .ordinary = none ∧ r628_father r628_predecree .ordinary = none := by
  and_intros <;> rfl

/-- Written after reading: before the decree-law the general answer holds, left open. -/
theorem r628_after_opposed_predecree :
    r628_mother r628_predecree .opposed = none ∧ r628_father r628_predecree .opposed = none := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCitizenshipByBirth
