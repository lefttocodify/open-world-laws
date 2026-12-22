import OWL.World.ZZ.Cells.TaxVatStandardRate.Encoding

/-!
# Zedland's sales tax: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.TaxVatStandardRate

open OWL OWL.Topics.Tax.VatStandardRate.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The standard rate is 15 per cent. -/
theorem fifteen_per_cent :
    (cell.standard day2026).2 = .determined { rate := { num := 15, den := 100 } } [s3] := by
  and_intros <;> rfl

/-- The rate applies from the Act's first day in force. -/
theorem from_the_first_day :
    (cell.standard { year := 2010, month := 1, day := 1 }).1 = "standard-rate" := by
  and_intros <;> rfl

/-- 15 per cent is three twentieths: rates compare as fractions. -/
theorem three_twentieths :
    Same.same (cell.standard day2026).2
      (.determined { rate := { num := 3, den := 20 } } [s3]) = true := by
  and_intros <;> rfl

/-- Nor is it 15 per thousand. -/
theorem not_fifteen_per_thousand :
    Same.same (cell.standard day2026).2
      (.determined { rate := { num := 15, den := 1000 } } [s3]) = false := by
  and_intros <;> rfl

/-- Nothing in the answer is left open or to a person. -/
theorem nothing_left_open :
    blockersOf (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the Sales Tax Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 2009, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.TaxVatStandardRate
