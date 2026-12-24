import OWL.World.CU.Cells.CivicAgeOfMajority.Encoding

/-!
# Cuba's age of majority: the cases of review 407

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- 26 September 2022, the day before the Families Code is held. -/
def r407_eve : Date := { year := 2022, month := 9, day := 26 }

/-- 27 September 2022, the day the mirror dates the Families Code. -/
def r407_firstDay : Date := { year := 2022, month := 9, day := 27 }

/-- A day in 2023. -/
def r407_in2023 : Date := { year := 2023, month := 6, day := 1 }

/-- A day after the two years that the third transitional provision gives the courts. -/
def r407_afterReview : Date := { year := 2024, month := 10, day := 1 }

/-- 28 January 2026, the day the Code on childhood comes into force. -/
def r407_childCode : Date := { year := 2026, month := 1, day := 28 }

/-- 1 December 2026. -/
def r407_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Article 29.3 of the Civil Code, as the Families Code words it, gives full capacity at eighteen
from the day that Code is held. -/
theorem r407_eighteen_on_the_first_day :
    (cell.standard r407_firstDay).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- Eighteen in 2023. -/
theorem r407_eighteen_in_2023 :
    (cell.standard r407_in2023).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- Eighteen once the courts' two years to review old declarations are over. -/
theorem r407_eighteen_after_the_review :
    (cell.standard r407_afterReview).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- The Code on childhood leaves the age at eighteen. -/
theorem r407_eighteen_with_the_childhood_code :
    (cell.standard r407_childCode).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- Eighteen in December 2026. -/
theorem r407_eighteen_in_2026 :
    (cell.standard r407_in2026).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- For a citizen in no other class nothing stands in the way of the answer. -/
theorem r407_standard_leaves_nothing_open :
    isPartial (cell.standard r407_in2023).2 = false := by
  and_intros <;> rfl

/-- The day before is outside the cell. -/
theorem r407_day_before_is_outside :
    (cell.standard r407_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The second special provision of the Civil Code sends a person's civil status to the law of their
own State, so the Cuban text does not give a foreigner's age of majority. -/
theorem r407_foreigner_waits_first_day :
    isPartial (cell.fire r407_firstDay { standing := .notCitizen }).2 = true := by
  and_intros <;> rfl

/-- The second special provision of the Civil Code sends a person's civil status to the law of their
own State, so the Cuban text does not give a foreigner's age of majority. -/
theorem r407_foreigner_waits_in_2026 :
    isPartial (cell.fire r407_in2026 { standing := .notCitizen }).2 = true := by
  and_intros <;> rfl

/-- A person who had full capacity before eighteen under the repealed article 29.1 b) came of age by
a rule whose words the mirror does not hold, so eighteen is not their answer. -/
theorem r407_early_capacity_waits_first_day :
    isPartial (cell.fire r407_firstDay { standing := .early }).2 = true := by
  and_intros <;> rfl

/-- A person who had full capacity before eighteen under the repealed article 29.1 b) came of age by
a rule whose words the mirror does not hold, so eighteen is not their answer. -/
theorem r407_early_capacity_waits_in_2023 :
    isPartial (cell.fire r407_in2023 { standing := .early }).2 = true := by
  and_intros <;> rfl

/-- A person who had full capacity before eighteen under the repealed article 29.1 b) came of age by
a rule whose words the mirror does not hold, so eighteen is not their answer. -/
theorem r407_early_capacity_waits_in_2026 :
    isPartial (cell.fire r407_in2026 { standing := .early }).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicAgeOfMajority
