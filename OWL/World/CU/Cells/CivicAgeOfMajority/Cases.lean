import OWL.World.CU.Cells.CivicAgeOfMajority.Encoding

/-!
# Cuba's age of majority: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- The first day of the Código de las Familias, and of the cell. -/
def firstDay : Date := { year := 2022, month := 9, day := 27 }

/-- A day in December 2026, more than two years after that Code came into force. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The standard question: a Cuban citizen comes of age at eighteen, under article 29.3 of the
Civil Code. -/
theorem standard_question_is_eighteen :
    (cell.standard day2026).1 = "eighteen" ∧
    (cell.standard day2026).2 = .determined { age := { years := 18 } } [cc29full] := by
  and_intros <;> rfl

/-- The first day the cell covers already has eighteen. -/
theorem first_day_is_eighteen :
    (cell.standard { year := 2022, month := 9, day := 27 }).1 = "eighteen" ∧
    (cell.standard { year := 2022, month := 9, day := 27 }).2.value? =
      some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- The day before is outside the cell: the mirror does not hold the earlier wording of the Civil
Code. -/
theorem day_before_is_outside :
    (cell.standard { year := 2022, month := 9, day := 26 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2022, month := 9, day := 26 }).2 = true := by
  and_intros <;> rfl

/-- Nothing stands in the way of the standard answer. -/
theorem standard_answer_is_whole :
    blockersOf (cell.standard firstDay).2 = [] ∧
    blockersOf (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- A person who is not a Cuban citizen: whether the law of their own State sets the age is left to
a person, with a gap for the rest of the Civil Code. -/
theorem not_a_citizen_is_undetermined :
    (cell.fire firstDay { standing := .notCitizen }).1 = "not-a-citizen" ∧
    (cell.fire firstDay { standing := .notCitizen }).2 =
      .undetermined [civilStatus, civilCode, citizenship] ∧
    (cell.fire day2026 { standing := .notCitizen }).1 = "not-a-citizen" ∧
    (cell.fire day2026 { standing := .notCitizen }).2 =
      .undetermined [civilStatus, civilCode, citizenship] := by
  and_intros <;> rfl

/-- A citizen who had full capacity before eighteen under the repealed item b) of article 29.1:
whether they kept it is left to a person, with a gap for the wording of that item. -/
theorem full_capacity_before_eighteen_is_undetermined :
    (cell.fire firstDay { standing := .early }).1 = "full-capacity-before-eighteen" ∧
    (cell.fire firstDay { standing := .early }).2 = .undetermined [itemB, acquiredCapacity] ∧
    (cell.fire day2026 { standing := .early }).1 = "full-capacity-before-eighteen" ∧
    (cell.fire day2026 { standing := .early }).2 = .undetermined [itemB, acquiredCapacity] := by
  and_intros <;> rfl

/-- A citizen whose acts a judgment limits: whether full capacity comes at eighteen is left to a
person. -/
theorem limited_by_judgment_is_undetermined :
    (cell.fire firstDay { standing := .limited }).1 = "limited-by-judgment" ∧
    (cell.fire firstDay { standing := .limited }).2 = .undetermined [limitedActs] ∧
    (cell.fire day2026 { standing := .limited }).1 = "limited-by-judgment" ∧
    (cell.fire day2026 { standing := .limited }).2 = .undetermined [limitedActs] := by
  and_intros <;> rfl

/-- A citizen declared incapable under the earlier law, whose file has not been reviewed: the same
answer within the two years set for the review and after them. -/
theorem declared_incapable_before_is_undetermined :
    (cell.fire firstDay { standing := .declared }).1 = "declared-incapable-before" ∧
    (cell.fire firstDay { standing := .declared }).2 =
      .undetermined [earlierDeclaration, review] ∧
    (cell.fire day2026 { standing := .declared }).1 = "declared-incapable-before" ∧
    (cell.fire day2026 { standing := .declared }).2 =
      .undetermined [earlierDeclaration, review] := by
  and_intros <;> rfl

/-- The standard person is the citizen in no other class. -/
theorem citizen_is_the_standard_person :
    (cell.fire day2026 { standing := .citizen }).1 = "eighteen" ∧
    (cell.fire day2026 { standing := .citizen }).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicAgeOfMajority
