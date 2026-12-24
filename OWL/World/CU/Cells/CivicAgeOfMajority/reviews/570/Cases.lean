import OWL.World.CU.Cells.CivicAgeOfMajority.Encoding

/-!
# Cuba's age of majority: the cases of review 570

Each case is a theorem that the kernel checks, written from the text before the amended cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- The age a person of the class comes of age at, where the cell determines it. -/
def r570_age : Date → Standing → Option Age :=
  fun d s => (cell.fire d { standing := s }).2.value?.map fun a => a.age

/-- Whether the date is covered and the cell determines no age. -/
def r570_open : Date → Standing → Bool :=
  fun d s => !(cell.fire d { standing := s }).2.isDetermined &&
    !((cell.fire d { standing := s }).1 == "outside-coverage")

/-- 12 April 1988, the first day of the Civil Code. -/
def r570_first : Date := { year := 1988, month := 4, day := 12 }

/-- 11 April 1988, the day before the Civil Code. -/
def r570_before : Date := { year := 1988, month := 4, day := 11 }

/-- 1 June 2000. -/
def r570_mid2000 : Date := { year := 2000, month := 6, day := 1 }

/-- 1 June 2019, under the Constitution of 2019. -/
def r570_mid2019 : Date := { year := 2019, month := 6, day := 1 }

/-- 26 September 2022, the last day of the first wording of article 29. -/
def r570_eve : Date := { year := 2022, month := 9, day := 26 }

/-- 27 September 2022, the first day of the Code of Families. -/
def r570_reform : Date := { year := 2022, month := 9, day := 27 }

/-- 1 June 2023. -/
def r570_mid2023 : Date := { year := 2023, month := 6, day := 1 }

/-- 1 December 2026, under the law of citizenship. -/
def r570_dec2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The cell begins with the Civil Code. -/
theorem r570_before_code :
    (cell.fire r570_before { standing := .citizen }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- A Cuban comes of age at 18 on the first day of the Civil Code (art. 29.1 a). -/
theorem r570_citizen_first :
    r570_age r570_first .citizen = some { years := 18 } := by
  and_intros <;> rfl

/-- The same in 2000. -/
theorem r570_citizen_2000 :
    r570_age r570_mid2000 .citizen = some { years := 18 } := by
  and_intros <;> rfl

/-- The same under the Constitution of 2019. -/
theorem r570_citizen_2019 :
    r570_age r570_mid2019 .citizen = some { years := 18 } := by
  and_intros <;> rfl

/-- The same on the last day before the Code of Families. -/
theorem r570_citizen_eve :
    r570_age r570_eve .citizen = some { years := 18 } := by
  and_intros <;> rfl

/-- The Code of Families keeps 18 (Civil Code art. 29.3). -/
theorem r570_citizen_reform :
    r570_age r570_reform .citizen = some { years := 18 } := by
  and_intros <;> rfl

/-- The same in December 2026. -/
theorem r570_citizen_2026 :
    r570_age r570_dec2026 .citizen = some { years := 18 } := by
  and_intros <;> rfl

/-- A person with no citizenship who lives in Cuba is under Cuban law (art. 12.2). -/
theorem r570_stateless_2000 :
    r570_age r570_mid2000 .statelessResident = some { years := 18 } := by
  and_intros <;> rfl

/-- The same after the Code of Families. -/
theorem r570_stateless_2023 :
    r570_age r570_mid2023 .statelessResident = some { years := 18 } := by
  and_intros <;> rfl

/-- A foreigner's capacity follows the law of their State (art. 12.1), which no text here gives. -/
theorem r570_foreigner_2000 :
    r570_open r570_mid2000 .notCitizen = true := by
  and_intros <;> rfl

/-- The same in 2023. -/
theorem r570_foreigner_2023 :
    r570_open r570_mid2023 .notCitizen = true := by
  and_intros <;> rfl

/-- The Code does not say which State counts for a person with two foreign citizenships. -/
theorem r570_several_2000 :
    r570_open r570_mid2000 .several = true := by
  and_intros <;> rfl

/-- Article 12 gives no law for a person with no citizenship who lives abroad. -/
theorem r570_stateless_abroad_2000 :
    r570_open r570_mid2000 .statelessAbroad = true := by
  and_intros <;> rfl

/-- No text held before 2019 says that the Cuban citizenship of a dual national counts. -/
theorem r570_dual_2000 :
    r570_open r570_mid2000 .dual = true := by
  and_intros <;> rfl

/-- Article 36 of the Constitution reaches a dual national in the national territory only. -/
theorem r570_dual_2023 :
    r570_open r570_mid2023 .dual = true := by
  and_intros <;> rfl

/-- A minor who marries gets full capacity (art. 29.1 b), at whatever age they married. -/
theorem r570_early_2000 :
    r570_open r570_mid2000 .early = true := by
  and_intros <;> rfl

/-- The repeal does not undo capacity already acquired (art. 7): the age is that of the marriage. -/
theorem r570_early_2023 :
    r570_open r570_mid2023 .early = true := by
  and_intros <;> rfl

/-- From 27 September 2022 a person with a disability has equal capacity (art. 29.2 and 29.3). -/
theorem r570_restricted_2023 :
    r570_age r570_mid2023 .restricted = some { years := 18 } := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicAgeOfMajority
