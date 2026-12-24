import OWL.World.CU.Cells.GovLegislatureGenderQuota.Encoding

/-!
# Cuba's gender quota in the legislature: the cases of review 571

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovLegislatureGenderQuota

open OWL OWL.Topics.Gov.Legislature.GenderQuota.V1

/-- The Constitution of 2019 is in force from 10 April 2019, its publication. -/
theorem r571_day_before_coverage :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Constitution, articles 43, 104 and 207, and Ley 72: equality and the right to be elected, and no
quota on lists or seats reserved. -/
theorem r571_no_rule_first_day :
    Same.same (cell.standard { year := 2019, month := 4, day := 10 }).2
      (.noRule ["a quota on lists or seats reserved for women"] []) =
      true := by
  and_intros <;> rfl

/-- The same on the last day of Ley 72, whose article 87 caps only the share of municipal
delegates. -/
theorem r571_no_rule_last_day_of_law_72 :
    Same.same (cell.standard { year := 2019, month := 7, day := 12 }).2
      (.noRule ["a quota on lists or seats reserved for women"] []) =
      true := by
  and_intros <;> rfl

/-- Ley 127, article 177: the commissions look to an adequate social composition, which is no
quota. -/
theorem r571_no_rule_first_day_of_law_127 :
    Same.same (cell.standard { year := 2019, month := 7, day := 13 }).2
      (.noRule ["a quota on lists or seats reserved for women"] []) =
      true := by
  and_intros <;> rfl

/-- The same in January 2020. -/
theorem r571_no_rule_2020 :
    Same.same (cell.standard { year := 2020, month := 1, day := 16 }).2
      (.noRule ["a quota on lists or seats reserved for women"] []) =
      true := by
  and_intros <;> rfl

/-- The same in January 2023. -/
theorem r571_no_rule_2023 :
    Same.same (cell.standard { year := 2023, month := 1, day := 1 }).2
      (.noRule ["a quota on lists or seats reserved for women"] []) =
      true := by
  and_intros <;> rfl

/-- The same in July 2025. -/
theorem r571_no_rule_2025 :
    Same.same (cell.standard { year := 2025, month := 7, day := 18 }).2
      (.noRule ["a quota on lists or seats reserved for women"] []) =
      true := by
  and_intros <;> rfl

/-- The same in December 2026, with every law the mirror holds today. -/
theorem r571_no_rule_2026 :
    Same.same (cell.standard { year := 2026, month := 12, day := 24 }).2
      (.noRule ["a quota on lists or seats reserved for women"] []) =
      true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovLegislatureGenderQuota
