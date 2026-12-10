import OWL.World.ZZ.Harbour.Cells.CivicAgeOfMajority.Encoding

/-!
# Harbour City's age of majority: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Harbour.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- A person domiciled in the city comes of age at 18. -/
theorem eighteen_in_the_city :
    (cell.standard day2026).2 = .determined { age := { years := 18 } } [b1] := by
  decide +kernel

/-- For a person who married young the answer waits on a fact the question does not give, and
so the answer is partial. -/
theorem married_young_needs_a_fact :
    (cell.fire day2026 { marriedYoung := true }).1 = "married-young" ∧
    gapsOf (cell.fire day2026 { marriedYoung := true }).2 =
      [.fact "the person's age on the day of the marriage"] ∧
    isPartial (cell.fire day2026 { marriedYoung := true }).2 = true := by
  decide +kernel

/-- Before the bylaw, and before Harbour City was a city of Zedland, the cell covers nothing. -/
theorem day_before_the_bylaw_is_a_gap :
    (cell.standard { year := 2025, month := 12, day := 31 }).1 = "outside-coverage" := by
  decide

end OWL.World.ZZ.Harbour.Cells.CivicAgeOfMajority
