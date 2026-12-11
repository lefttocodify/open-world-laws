import OWL.World.ES.Cells.CivicAgeOfMajority.Encoding

/-!
# Spain's age of majority: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- A day in 2026, after the newest wording of each provision that the cell cites. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- The standard question: a Spaniard under the common civil law comes of age at eighteen, under
article 12 of the Constitution and article 240 of the Civil Code. -/
theorem standard_question_is_eighteen :
    (cell.standard day2026).1 = "common-civil-law" ∧
    (cell.standard day2026).2 = .determined { age := { years := 18 } } [a12, cc240, cc246] := by
  decide +kernel

/-- Article 240 holds the age from 3 September 2021, and article 315 held it the day before. -/
theorem article_240_from_3_september_2021 :
    (cell.standard { year := 2021, month := 9, day := 3 }).2 =
      .determined { age := { years := 18 } } [a12, cc240, cc246] ∧
    (cell.standard { year := 2021, month := 9, day := 2 }).2 =
      .determined { age := { years := 18 } } [a12, cc315, cc322] := by
  decide +kernel

/-- Article 315 holds the age from 8 June 1981, and article 320 held it the day before. -/
theorem article_315_from_8_june_1981 :
    (cell.standard { year := 1981, month := 6, day := 8 }).2 =
      .determined { age := { years := 18 } } [a12, cc315, cc322] ∧
    (cell.standard { year := 1981, month := 6, day := 7 }).2 =
      .determined { age := { years := 18 } } [a12, cc320, cc320capacity] := by
  decide +kernel

/-- The Constitution is cited from 29 December 1978, the day its final provision gives, and the
Code alone the day before. -/
theorem article_12_from_29_december_1978 :
    (cell.standard { year := 1978, month := 12, day := 29 }).2 =
      .determined { age := { years := 18 } } [a12, cc320, cc320capacity] ∧
    (cell.standard { year := 1978, month := 12, day := 28 }).2 =
      .determined { age := { years := 18 } } [cc320, cc320capacity] := by
  decide +kernel

/-- The first day the Code sets eighteen is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 11, day := 17 }).1 = "common-civil-law" ∧
    (cell.standard { year := 1978, month := 11, day := 17 }).2.value? =
      some { age := { years := 18 } } := by
  decide +kernel

/-- The day before is outside the cell's coverage. -/
theorem day_before_is_outside_coverage :
    (cell.standard { year := 1978, month := 11, day := 16 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 11, day := 16 }).2 = true := by
  decide +kernel

/-- For a Spaniard under a foral or special civil law, the Code applies only in default of that
law, which the mirror does not hold. -/
theorem foral_laws_are_a_gap :
    (cell.fire day2026 { standing := .foral }).1 = "foral" ∧
    (cell.fire day2026 { standing := .foral }).2.stops =
      [.gap "the foral and special civil laws, which the text mirror does not hold: whether the \
        person's own civil law sets another age, failing which article 13.2 of the Civil Code \
        applies the Code's"] ∧
    (cell.fire { year := 1978, month := 11, day := 17 } { standing := .foral }).1 = "foral" := by
  decide +kernel

/-- For a person who is not a Spaniard, the law of their nationality governs their capacity. -/
theorem foreigners_wait_on_their_nationality :
    (cell.fire day2026 { standing := .foreigner }).1 = "foreigner" ∧
    (cell.fire day2026 { standing := .foreigner }).2.stops =
      [.fact "the person's nationality, whose law article 9.1 of the Civil Code makes govern \
        their capacity"] ∧
    (cell.fire { year := 1978, month := 11, day := 17 } { standing := .foreigner }).1 =
      "foreigner" := by
  decide +kernel

/-- Nothing is left to a person's judgment: every open point is a fact or a missing law. -/
theorem nothing_left_to_a_person :
    humanPoints (cell.standard day2026).2 = [] ∧
    humanPoints (cell.fire day2026 { standing := .foral }).2 = [] ∧
    humanPoints (cell.fire day2026 { standing := .foreigner }).2 = [] := by
  decide +kernel

end OWL.World.ES.Cells.CivicAgeOfMajority
