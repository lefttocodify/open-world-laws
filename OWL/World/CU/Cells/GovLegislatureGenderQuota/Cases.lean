import OWL.World.CU.Cells.GovLegislatureGenderQuota.Encoding

/-!
# Cuba's gender quota in the legislature: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovLegislatureGenderQuota

open OWL OWL.Topics.Gov.Legislature.GenderQuota.V1

/-- A day in December 2026. -/
def december2026 : Date := { year := 2026, month := 12, day := 24 }

/-- On a day in 2026 no text read sets a quota on a candidature or reserves seats: the whole answer
is "no rule", resting on the searches, with the two articles on social composition as evidence. -/
theorem no_quota_and_no_reserved_seats_in_2026 :
    (cell.standard december2026).1 = "candidature" ∧
    (cell.standard december2026).2 = .noRule searches [l177, l173] := by
  and_intros <;> rfl

/-- The first day of Ley 127/2019 already has that answer. -/
theorem no_rule_from_13_july_2019 :
    (cell.standard { year := 2019, month := 7, day := 13 }).1 = "candidature" ∧
    (cell.standard { year := 2019, month := 7, day := 13 }).2 =
      .noRule searches [l177, l173] := by
  and_intros <;> rfl

/-- From Ley 127/2019 nothing stands in the way of the answer: the words "adecuada composición
social" leave no point of this topic to a person. -/
theorem nothing_stands_in_the_way_from_13_july_2019 :
    blockersOf (cell.standard { year := 2019, month := 7, day := 13 }).2 = [] ∧
    blockersOf (cell.standard december2026).2 = [] ∧
    humanPoints (cell.standard december2026).2 = [] := by
  and_intros <;> rfl

/-- On the cell's first day the answer waits for the Ley 72 of 1992. -/
theorem first_day_waits_for_the_law_of_1992 :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "candidature" ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2 = .undetermined [electoral] := by
  and_intros <;> rfl

/-- On the last day of the Ley 72 of 1992 the answer still waits for it, and is not "no rule". -/
theorem last_day_of_the_law_of_1992_waits_for_it :
    (cell.standard { year := 2019, month := 7, day := 12 }).1 = "candidature" ∧
    (cell.standard { year := 2019, month := 7, day := 12 }).2 = .undetermined [electoral] := by
  and_intros <;> rfl

/-- The day before the Constitution of 2019 is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovLegislatureGenderQuota
