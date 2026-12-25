import OWL.World.CU.Cells.CivicAgeOfMajority.Encoding

/-!
# Cuba's age of majority: the cases of review 633

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The names of the classes are those of the
cell's `Local.lean`, which the reading allows.

Where the text gives a class no age, a case only says that the cell gives none. Where two readings
are open, a case only says that the cell gives no age other than eighteen.
-/

namespace OWL.World.CU.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

def r633_at : Date → Standing → Outcome Answer :=
  fun d s => (cell.fire d { standing := s }).2

def r633_is18 : Date → Standing → Bool :=
  fun d s => (r633_at d s).value?.any (fun a => Same.same a { age := { years := 18 } })

def r633_noage : Date → Standing → Bool :=
  fun d s => !(r633_at d s).value?.any (fun _ => true)

def r633_weak : Date → Standing → Bool :=
  fun d s => (r633_at d s).value?.all (fun a => Same.same a { age := { years := 18 } })

def r633_code : Date := { year := 1988, month := 4, day := 12 }
def r633_holding : Date := { year := 1992, month := 7, day := 13 }
def r633_constitution : Date := { year := 2019, month := 4, day := 10 }
def r633_procedure : Date := { year := 2022, month := 1, day := 1 }
def r633_before_families : Date := { year := 2022, month := 9, day := 26 }
def r633_families : Date := { year := 2022, month := 9, day := 27 }
def r633_nationality : Date := { year := 2026, month := 11, day := 1 }

/-- Article 29.1 a) of the Civil Code, first wording. -/
theorem r633_citizen_at_the_code : r633_is18 r633_code .citizen = true := by
  and_intros <;> rfl

theorem r633_citizen_before_the_families_code :
    r633_is18 r633_before_families .citizen = true := by
  and_intros <;> rfl

/-- Article 29.3 of the Civil Code, as the Código de las Familias words it. -/
theorem r633_citizen_from_the_families_code : r633_is18 r633_families .citizen = true := by
  and_intros <;> rfl

theorem r633_citizen_at_the_last_version : r633_is18 r633_nationality .citizen = true := by
  and_intros <;> rfl

/-- Article 12.2: Cuban law governs a person with no citizenship who lives in Cuba. -/
theorem r633_stateless_resident :
    r633_is18 r633_code .statelessResident = true ∧
      r633_is18 r633_families .statelessResident = true := by
  and_intros <;> rfl

/-- Article 12.1: the law of a foreign State governs, and no text held states its age. -/
theorem r633_foreigner_no_age :
    r633_noage r633_code .notCitizen = true ∧ r633_noage r633_families .notCitizen = true := by
  and_intros <;> rfl

/-- Article 12.1 names one State of citizenship and no way to choose among several. -/
theorem r633_several_no_age :
    r633_noage r633_code .several = true ∧ r633_noage r633_families .several = true := by
  and_intros <;> rfl

/-- Article 12.2 reaches only the stateless who live in Cuba. -/
theorem r633_stateless_abroad_no_age :
    r633_noage r633_code .statelessAbroad = true ∧
      r633_noage r633_families .statelessAbroad = true := by
  and_intros <;> rfl

/-- A Cuban citizen with another citizenship: no other age than eighteen is written. -/
theorem r633_dual_no_other_age :
    r633_weak r633_holding .dual = true ∧ r633_weak r633_constitution .dual = true ∧
      r633_weak r633_nationality .dual = true := by
  and_intros <;> rfl

/-- Article 29.1 b), first wording: marriage gives a minor full capacity, at no stated age. -/
theorem r633_married_minor_no_age :
    r633_noage r633_code .early = true ∧ r633_noage r633_before_families .early = true := by
  and_intros <;> rfl

/-- Article 7: the capacity acquired by marriage is not taken away by the later wording. -/
theorem r633_married_minor_after_the_families_code :
    r633_noage r633_families .early = true := by
  and_intros <;> rfl

/-- Article 31 b), first wording: one declared incapable lacks capacity at any age. -/
theorem r633_declared_no_age :
    r633_noage r633_code .declared = true ∧ r633_noage r633_before_families .declared = true := by
  and_intros <;> rfl

/-- The third transitional provision leaves the old declarations to be reviewed. -/
theorem r633_declared_after_the_families_code : r633_weak r633_families .declared = true := by
  and_intros <;> rfl

/-- Article 30 b) and c), first wording: capacity is restricted by the law itself. -/
theorem r633_restricted_no_age :
    r633_noage r633_code .restricted = true ∧
      r633_noage r633_before_families .restricted = true := by
  and_intros <;> rfl

/-- Article 29.2 and 29.3, new wording: equal capacity of exercise, and full at eighteen. -/
theorem r633_restricted_from_the_families_code :
    r633_is18 r633_families .restricted = true := by
  and_intros <;> rfl

/-- A person with court supports: no text sets an age other than eighteen. -/
theorem r633_supports_no_other_age :
    r633_weak r633_procedure .limited = true ∧ r633_weak r633_families .limited = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicAgeOfMajority
