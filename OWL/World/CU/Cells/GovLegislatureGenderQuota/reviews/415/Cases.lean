import OWL.World.CU.Cells.GovLegislatureGenderQuota.Encoding

/-!
# Cuba's gender quota in the legislature: the cases of review 415

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovLegislatureGenderQuota

open OWL OWL.Topics.Gov.Legislature.GenderQuota.V1

/-- On 13 July 2019, under the electoral law of that year, no text sets a quota on candidates
or reserves a seat for women. -/
theorem r415_no_rule_from_the_electoral_law :
    Same.same (cell.standard { year := 2019, month := 7, day := 13 }).2
      (.noRule ["searched"] []) = true := by
  and_intros <;> rfl

/-- The law on the National Assembly, from 16 January 2020, sets none either. -/
theorem r415_no_rule_under_the_assembly_law :
    Same.same (cell.standard { year := 2020, month := 1, day := 16 }).2
      (.noRule ["searched"] []) = true := by
  and_intros <;> rfl

/-- The equality that the Code of Families states from 27 September 2022 is no quota. -/
theorem r415_no_rule_under_the_family_code :
    Same.same (cell.standard { year := 2022, month := 9, day := 27 }).2
      (.noRule ["searched"] []) = true := by
  and_intros <;> rfl

/-- The temporary measures for equality at work that the Labour Code allows from
25 September 2026 are no quota on candidates. -/
theorem r415_no_rule_under_the_labour_code :
    Same.same (cell.standard { year := 2026, month := 9, day := 25 }).2
      (.noRule ["searched"] []) = true := by
  and_intros <;> rfl

/-- On 24 December 2026, on the texts the mirror holds, there is no rule. -/
theorem r415_no_rule_at_the_reading :
    Same.same (cell.standard { year := 2026, month := 12, day := 24 }).2
      (.noRule ["searched"] []) = true := by
  and_intros <;> rfl

/-- On 24 December 2026 the answer carries no blocker. -/
theorem r415_nothing_is_left_open_at_the_reading :
    isPartial (cell.standard { year := 2026, month := 12, day := 24 }).2 = false := by
  and_intros <;> rfl

/-- On 10 April 2019 the electoral law in force was the Ley 72 of 1992, which the mirror does
not hold, so the answer is not settled. -/
theorem r415_open_on_the_first_day :
    isPartial (cell.standard { year := 2019, month := 4, day := 10 }).2 = true := by
  and_intros <;> rfl

/-- On 12 July 2019, the last day of that law, the answer is not settled either. -/
theorem r415_open_on_the_eve_of_the_electoral_law :
    isPartial (cell.standard { year := 2019, month := 7, day := 12 }).2 = true := by
  and_intros <;> rfl

/-- What is missing before 13 July 2019 is a text, not a judgment. -/
theorem r415_no_point_for_a_person_before_the_electoral_law :
    humanPoints (cell.standard { year := 2019, month := 7, day := 12 }).2 = [] := by
  and_intros <;> rfl

/-- The Constitution's first day is inside the days the cell covers. -/
theorem r415_first_day_is_covered :
    ¬ (cell.standard { year := 2019, month := 4, day := 10 }).1 = "outside-coverage" := by
  decide +kernel

/-- The day before the Constitution came into force is outside the days the cell covers. -/
theorem r415_day_before_the_constitution_is_outside :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovLegislatureGenderQuota
