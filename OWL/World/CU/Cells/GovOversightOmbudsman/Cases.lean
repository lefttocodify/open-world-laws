import OWL.World.CU.Cells.GovOversightOmbudsman.Encoding

/-!
# Cuba's ombudsman: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovOversightOmbudsman

open OWL OWL.Topics.Gov.Oversight.Ombudsman.V1

/-- A day in 2026, after the newest wording of each text that the cell cites. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- A day in 2020, under the earlier laws on the Fiscalía and the Contraloría. -/
def day2020 : Date := { year := 2020, month := 6, day := 1 }

/-- No law read sets up an ombudsman: the answer is "no rule", with the searches, and keeps as
evidence who deals with complaints instead. -/
theorem no_ombudsman :
    (cell.standard day2026).1 = "no-ombudsman" ∧
    (cell.standard day2026).2 =
      .noRule searches
        [a61, a156, a160, f12, f48, f49, c3, c102, q1, q9, q9under, q12, q44] := by
  and_intros <;> rfl

/-- Since the law on complaints the answer is finished: nothing in it is missing or left to a
person. -/
theorem nothing_is_missing_since_the_law_on_complaints :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] ∧
    blockersOf (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- In 2020 only the earlier rules on complaints are missing: the laws on the Fiscalía and on the
Contraloría of that day were read, and neither makes its organ an ombudsman. -/
theorem only_the_rules_on_complaints_are_missing_in_2020 :
    (cell.standard day2020).1 = "complaints-rules-missing-before-ley-160" ∧
    (cell.standard day2020).2 =
      .undetermined
        [.gap "the rules on how the authorities deal with complaints and petitions, which article \
          61 of the Constitution leaves to the law, for each day from 10 April 2019 to 12 March \
          2025, before the Ley 167/2023 came into force: its transitional provision keeps them for \
          the matters then pending, no text read names them, and the text mirror does not hold \
          them"] := by
  and_intros <;> rfl

/-- The law on the Fiscalía starts the second version on 10 May 2023. What is missing stays the
same. -/
theorem the_law_on_the_fiscalia_starts_the_second_version :
    (cell.standard { year := 2023, month := 5, day := 9 }) =
      ("complaints-rules-missing-before-ley-160", .undetermined [complaints]) ∧
    (cell.standard { year := 2023, month := 5, day := 10 }) =
      ("complaints-rules-missing-before-ley-158", .undetermined [complaints]) := by
  and_intros <;> rfl

/-- The law on the Contraloría starts the third version on 30 May 2023. What is missing stays the
same. -/
theorem the_law_on_the_contraloria_starts_the_third_version :
    (cell.standard { year := 2023, month := 5, day := 29 }) =
      ("complaints-rules-missing-before-ley-158", .undetermined [complaints]) ∧
    (cell.standard { year := 2023, month := 5, day := 30 }) =
      ("complaints-rules-missing", .undetermined [complaints]) := by
  and_intros <;> rfl

/-- The law on complaints starts the fourth version on 13 March 2025: the day before, the answer is
still a gap. -/
theorem the_law_on_complaints_starts_the_fourth_version :
    (cell.standard { year := 2025, month := 3, day := 12 }) =
      ("complaints-rules-missing", .undetermined [complaints]) ∧
    isPartial (cell.standard { year := 2025, month := 3, day := 12 }).2 = true ∧
    (cell.standard { year := 2025, month := 3, day := 13 }).1 = "no-ombudsman" ∧
    (cell.standard { year := 2025, month := 3, day := 13 }).2 = (cell.standard day2026).2 := by
  and_intros <;> rfl

/-- The first day the Constitution was in force is covered, and the day before is outside the cell.
-/
theorem first_day_is_covered :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 =
      "complaints-rules-missing-before-ley-160" ∧
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

/-- The code on childhood of 2026, whose Defensoría acts for children, changes nothing here: the
answer is the same on the day before it and on its first day. -/
theorem the_code_on_childhood_changes_nothing :
    (cell.standard { year := 2026, month := 1, day := 27 }).1 = "no-ombudsman" ∧
    (cell.standard { year := 2026, month := 1, day := 28 }).1 = "no-ombudsman" ∧
    (cell.standard { year := 2026, month := 1, day := 27 }).2 =
      (cell.standard { year := 2026, month := 1, day := 28 }).2 := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovOversightOmbudsman
