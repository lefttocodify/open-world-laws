import OWL.World.CU.Cells.CivicCitizenshipByBirth.Encoding

/-!
# Cuba's citizenship by birth: the cases of review 666

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The families are those of the cell's
`Local.lean`, which the reading allows.

Six of the blind cases picked a reading that the text leaves open. They were withdrawn, and
`review.toml` records each.

Where the text leaves the kind of birthright open to argument, a case only says that birth on the
territory gives something, without saying whether on a condition.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipByBirth

open OWL OWL.Topics.Civic.Citizenship.ByBirth.V1

def r666_at : Date → Family → Outcome Answer :=
  fun d f => (cell.fire d { family := f }).2

/-- A child born abroad is a citizen through either parent. -/
def r666_both : Date → Family → Bool :=
  fun d f => (r666_at d f).value?.any (fun a =>
    a.throughMother.value?.any (fun b => b) && a.throughFather.value?.any (fun b => b))

/-- The cell does not say that the child is a citizen through either parent. -/
def r666_neither : Date → Family → Bool :=
  fun d f => (r666_at d f).value?.all (fun a =>
    !a.throughMother.value?.any (fun b => b) && !a.throughFather.value?.any (fun b => b))

/-- The cell does not say that the child is no citizen through either parent. -/
def r666_notfalse : Date → Family → Bool :=
  fun d f => (r666_at d f).value?.all (fun a =>
    !a.throughMother.value?.any (fun b => !b) && !a.throughFather.value?.any (fun b => !b))

def r666_soil : Date → Family → Soil → Bool :=
  fun d f s => (r666_at d f).value?.any (fun a => a.soil.value?.any (fun t => t == s))

/-- Birth on the territory gives something, on a condition or without one. -/
def r666_some : Date → Family → Bool :=
  fun d f => (r666_at d f).value?.any (fun a => a.soil.value?.any (fun t => !(t == .none)))

/-- Article 29 a): born on the territory. -/
theorem r666_soil_first_day :
    r666_some { year := 1992, month := 7, day := 13 } .ordinary = true := by
  and_intros <;> rfl

/-- Decreto-Ley 352 article 1 limits the right only for its causes. -/
theorem r666_descent_under_decree :
    r666_both { year := 2018, month := 1, day := 1 } .ordinary = true := by
  and_intros <;> rfl

/-- The last day of the Constitution of 1976. -/
theorem r666_descent_1976_last_day :
    r666_both { year := 2019, month := 4, day := 9 } .ordinary = true := by
  and_intros <;> rfl

/-- Article 34 c) of the Constitution of 2019. -/
theorem r666_descent_2019 :
    r666_both { year := 2019, month := 4, day := 10 } .ordinary = true := by
  and_intros <;> rfl

/-- Article 34 a) of the Constitution of 2019. -/
theorem r666_soil_2019 :
    r666_some { year := 2019, month := 4, day := 10 } .ordinary = true := by
  and_intros <;> rfl

/-- The day before the Ley 172 applies. -/
theorem r666_descent_before_law :
    r666_both { year := 2026, month := 10, day := 31 } .ordinary = true := by
  and_intros <;> rfl

/-- Ley 172 article 30 b): a parent born in Cuba. -/
theorem r666_descent_law :
    r666_both { year := 2026, month := 11, day := 1 } .ordinary = true := by
  and_intros <;> rfl

/-- Ley 172 article 28: born on the territory and registered. -/
theorem r666_soil_law :
    r666_some { year := 2026, month := 11, day := 1 } .ordinary = true := by
  and_intros <;> rfl

/-- Article 29 a) excepts children of foreigners in service. -/
theorem r666_service_first_day :
    r666_soil { year := 1992, month := 7, day := 13 } .service .none = true := by
  and_intros <;> rfl

/-- Article 34 a) keeps the exception. -/
theorem r666_service_2019 :
    r666_soil { year := 2019, month := 4, day := 10 } .service .none = true := by
  and_intros <;> rfl

/-- Ley 172 article 2.2 a) keeps the exception. -/
theorem r666_service_law :
    r666_soil { year := 2026, month := 12, day := 25 } .service .none = true := by
  and_intros <;> rfl

/-- Ley 172 article 28.2: regular stay, documents and 180 days. -/
theorem r666_nonresident_law :
    r666_soil { year := 2026, month := 11, day := 1 } .nonresident .conditional = true := by
  and_intros <;> rfl

/-- Article 29 b): born abroad to a parent on official mission. -/
theorem r666_mission_2000 :
    r666_both { year := 2000, month := 1, day := 1 } .mission = true := by
  and_intros <;> rfl

/-- Article 34 b) of the Constitution of 2019. -/
theorem r666_mission_2019 :
    r666_both { year := 2019, month := 4, day := 10 } .mission = true := by
  and_intros <;> rfl

/-- Ley 172 article 31. -/
theorem r666_mission_law :
    r666_both { year := 2026, month := 11, day := 1 } .mission = true := by
  and_intros <;> rfl

/-- Article 29 ch): born abroad to a parent born in Cuba who lost it. -/
theorem r666_former_2000 :
    r666_notfalse { year := 2000, month := 1, day := 1 } .former = true := by
  and_intros <;> rfl

/-- Article 34 d) of the Constitution of 2019. -/
theorem r666_former_2020 :
    r666_notfalse { year := 2020, month := 1, day := 1 } .former = true := by
  and_intros <;> rfl

/-- Decreto-Ley 352, second special provision: the file is closed. -/
theorem r666_opposed_first_day :
    r666_neither { year := 2018, month := 1, day := 1 } .opposed = true := by
  and_intros <;> rfl

/-- The same provision under the Constitution of 2019. -/
theorem r666_opposed_2019 :
    r666_neither { year := 2019, month := 6, day := 1 } .opposed = true := by
  and_intros <;> rfl

/-- The last day of Decreto-Ley 352. -/
theorem r666_opposed_last_day :
    r666_neither { year := 2026, month := 10, day := 31 } .opposed = true := by
  and_intros <;> rfl

/-- Ley 172 repeals Decreto-Ley 352 and keeps no such rule. -/
theorem r666_opposed_law :
    r666_both { year := 2026, month := 11, day := 1 } .opposed = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCitizenshipByBirth
