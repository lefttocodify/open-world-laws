import OWL.World.CU.Cells.CivicCitizenshipDual.Encoding

/-!
# Cuba's dual citizenship: the cases of review 627

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipDual

open OWL OWL.Topics.Civic.Citizenship.Dual.V1

/-- What happens on acquiring another nationality, where the text settles it. -/
def r627_acq : Date → Standing → Option Keeping :=
  fun d p => (cell.fire d { standing := p }).2.value?.bind (fun a => a.acquiring.value?)

/-- Whether one naturalised must give up another nationality, where the text settles it. -/
def r627_nat : Date → Standing → Option Bool :=
  fun d p => (cell.fire d { standing := p }).2.value?.bind (fun a => a.naturalising.value?)

/-- Whether one with two nationalities from birth may keep both, where the text settles it. -/
def r627_birth : Date → Standing → Option Bool :=
  fun d p => (cell.fire d { standing := p }).2.value?.bind (fun a => a.fromBirth.value?)

/-- The day before the first day of the cell. -/
def r627_uncovered : Date := { year := 1992, month := 7, day := 12 }

/-- The first day of the cell. -/
def r627_first : Date := { year := 1992, month := 7, day := 13 }

/-- The last day of the Constitution of 1976. -/
def r627_oldlast : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def r627_new : Date := { year := 2019, month := 4, day := 10 }

/-- The last day of Decreto 358. -/
def r627_last : Date := { year := 2026, month := 10, day := 31 }

/-- The first day of Ley 172. -/
def r627_law : Date := { year := 2026, month := 11, day := 1 }

/-- The day of this reading. -/
def r627_today : Date := { year := 2026, month := 12, day := 24 }

/-- Article 32 of 1976: acquiring a foreign citizenship loses the Cuban one. -/
theorem r627_acq_first : r627_acq r627_first .ordinary = some .loses := by
  and_intros <;> rfl

/-- Article 32 of 1976: acquiring a foreign citizenship loses the Cuban one. -/
theorem r627_acq_oldlast : r627_acq r627_oldlast .ordinary = some .loses := by
  and_intros <;> rfl

/-- Article 36 of the Constitution of 2019: acquiring another does not lose the Cuban one. -/
theorem r627_acq_new : r627_acq r627_new .ordinary = some .keeps := by
  and_intros <;> rfl

/-- Article 36 of the Constitution of 2019: acquiring another does not lose the Cuban one. -/
theorem r627_acq_last : r627_acq r627_last .ordinary = some .keeps := by
  and_intros <;> rfl

/-- Article 36 of the Constitution of 2019: acquiring another does not lose the Cuban one. -/
theorem r627_acq_law : r627_acq r627_law .ordinary = some .keeps := by
  and_intros <;> rfl

/-- No rule in force makes one with two nationalities from birth choose. -/
theorem r627_birth_law : r627_birth r627_law .ordinary = some true := by
  and_intros <;> rfl

/-- Article 36 of the Constitution of 2019: acquiring another does not lose the Cuban one. -/
theorem r627_acq_today : r627_acq r627_today .ordinary = some .keeps := by
  and_intros <;> rfl

/-- No rule in force makes one with two nationalities from birth choose. -/
theorem r627_birth_today : r627_birth r627_today .ordinary = some true := by
  and_intros <;> rfl

/-- Articles 36 and 38 of Ley 172 list no giving up of another nationality. -/
theorem r627_nat_law : r627_nat r627_law .ordinary = some false := by
  and_intros <;> rfl

/-- Articles 36 and 38 of Ley 172 list no giving up of another nationality. -/
theorem r627_nat_today : r627_nat r627_today .ordinary = some false := by
  and_intros <;> rfl

/-- Article 8 b) of Decreto 358 asks the husband or wife to renounce first. -/
theorem r627_spouse_first : r627_nat r627_first .spouse = some true := by
  and_intros <;> rfl

/-- Article 8 b) of Decreto 358 asks the husband or wife to renounce first. -/
theorem r627_spouse_oldlast : r627_nat r627_oldlast .spouse = some true := by
  and_intros <;> rfl

/-- Article 8 b) of Decreto 358 asks the husband or wife to renounce first. -/
theorem r627_spouse_new : r627_nat r627_new .spouse = some true := by
  and_intros <;> rfl

/-- Article 8 b) of Decreto 358 asks the husband or wife to renounce first. -/
theorem r627_spouse_last : r627_nat r627_last .spouse = some true := by
  and_intros <;> rfl

/-- Ley 172 asks no renunciation of a spouse. -/
theorem r627_spouse_law : r627_nat r627_law .spouse = some false := by
  and_intros <;> rfl

/-- Ley 172 asks no renunciation of anyone naturalised. -/
theorem r627_child_law : r627_nat r627_law .child = some false := by
  and_intros <;> rfl

/-- Ley 172 ends no citizenship for holding two. -/
theorem r627_naturalised_law : r627_birth r627_law .naturalised = some true := by
  and_intros <;> rfl

/-- A naturalised Cuban who acquires another loses it too. -/
theorem r627_naturalised_acq_first : r627_acq r627_first .naturalised = some .loses := by
  and_intros <;> rfl

/-- And keeps it under Ley 172. -/
theorem r627_naturalised_acq_law : r627_acq r627_law .naturalised = some .keeps := by
  and_intros <;> rfl

/-- The cell starts on 13 July 1992. -/
theorem r627_uncovered_day :
    (cell.fire r627_uncovered { standing := .ordinary }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Written after reading: whether one naturalised had to give up another is left open before 10
April 2019. -/
theorem r627_after_nat_old :
    r627_nat r627_first .ordinary = none ∧ r627_nat r627_oldlast .ordinary = none := by
  and_intros <;> rfl

/-- Written after reading: the same for the child of a naturalised parent. -/
theorem r627_after_child_old :
    r627_nat r627_first .child = none ∧ r627_nat r627_oldlast .child = none := by
  and_intros <;> rfl

/-- Written after reading: from 10 April 2019 to 31 October 2026 the choice from birth is left
open. -/
theorem r627_after_birth_new :
    r627_birth r627_new .ordinary = none ∧ r627_birth r627_last .ordinary = none := by
  and_intros <;> rfl

/-- Written after reading: so is whether a naturalised Cuban could keep the citizenship from
birth. -/
theorem r627_after_naturalised_old :
    r627_birth r627_first .naturalised = none ∧ r627_birth r627_oldlast .naturalised = none := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCitizenshipDual
