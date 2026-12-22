import OWL.World.ZZ.Cells.CivicAgeOfMajority.Encoding

/-!
# Zedland's age of majority: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Until the end of 2025 a person came of age at 18. -/
theorem eighteen_until_2025 :
    (cell.standard { year := 2025, month := 12, day := 31 }).2 =
      .determined { age := { years := 18 } } [s4] := by
  and_intros <;> rfl

/-- From 2026 the branch that answers is the one that leaves the age to the cities. -/
theorem left_to_the_cities_from_2026 :
    (cell.standard { year := 2026, month := 1, day := 1 }).1 = "left-to-cities" := by
  and_intros <;> rfl

/-- The age is left to every tier below, each for itself, citing the amended section; that
reaches Harbour City, a city of Zedland, and not Zedland itself. -/
theorem delegation_reaches_harbour_city :
    (cell.standard day2026).2 = .delegated .below [s4cities] ∧
    Target.reaches .below "ZZ" "ZZ/harbour" = true ∧ Target.reaches .below "ZZ" "ZZ" = false := by
  and_intros <;> rfl

/-- A delegated answer is finished, not partial: the cities answer the question. -/
theorem delegated_answer_is_finished :
    isPartial (cell.standard day2026).2 = false := by
  and_intros <;> rfl

/-- From 2026 a person domiciled in no city is left with no rule: the section speaks only of the
persons domiciled in each city. The answer lists the searches and keeps the section as evidence. -/
theorem no_rule_for_a_person_in_no_city :
    cell.fire { year := 2026, month := 1, day := 1 } { noCity := true } =
      ("no-city", .noRule searches [s4cities]) := by
  and_intros <;> rfl

/-- Until the end of 2025 the Act set one age for any person, so where they were domiciled changed
nothing. -/
theorem one_age_for_everyone_until_2025 :
    cell.fire { year := 2025, month := 12, day := 31 } { noCity := true } =
      cell.standard { year := 2025, month := 12, day := 31 } := by
  and_intros <;> rfl

/-- The day before the Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 2003, month := 6, day := 30 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.CivicAgeOfMajority
