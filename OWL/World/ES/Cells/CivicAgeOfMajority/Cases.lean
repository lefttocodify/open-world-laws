import OWL.World.ES.Cells.CivicAgeOfMajority.Encoding

/-!
# Spain's age of majority: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicAgeOfMajority

open OWL OWL.Topics.Civic.AgeOfMajority.V1

/-- A day in 2026, after the newest wording of each provision that the cell cites. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- The first day the cell covers, in the version of the Code alone. -/
def day1978 : Date := { year := 1978, month := 11, day := 17 }

/-- A day in 1979, in the version of the Constitution and article 320. -/
def day1979 : Date := { year := 1979, month := 6, day := 1 }

/-- A day in 1982, in the version of article 315 before the reform of the tutela. -/
def day1982 : Date := { year := 1982, month := 6, day := 1 }

/-- A day in 2000, in the version of article 315 after the reform of the tutela. -/
def day2000 : Date := { year := 2000, month := 6, day := 1 }

/-- The standard question: a Spaniard under the common civil law comes of age at eighteen, under
article 12 of the Constitution and article 240 of the Civil Code. -/
theorem standard_question_is_eighteen :
    (cell.standard day2026).1 = "common-civil-law" ∧
    (cell.standard day2026).2 = .determined { age := { years := 18 } } [a12, cc240, cc246] := by
  and_intros <;> rfl

/-- Article 240 holds the age from 3 September 2021, and article 315 held it the day before. -/
theorem article_240_from_3_september_2021 :
    (cell.standard { year := 2021, month := 9, day := 3 }).2 =
      .determined { age := { years := 18 } } [a12, cc240, cc246] ∧
    (cell.standard { year := 2021, month := 9, day := 2 }).2 =
      .determined { age := { years := 18 } } [a12, cc315, cc322] := by
  and_intros <;> rfl

/-- Article 315 holds the age from 8 June 1981, and article 320 held it the day before. -/
theorem article_315_from_8_june_1981 :
    (cell.standard { year := 1981, month := 6, day := 8 }).2 =
      .determined { age := { years := 18 } } [a12, cc315, cc322] ∧
    (cell.standard { year := 1981, month := 6, day := 7 }).2 =
      .determined { age := { years := 18 } } [a12, cc320, cc320capacity] := by
  and_intros <;> rfl

/-- The Constitution is cited from 29 December 1978, the day its final provision gives, and the
Code alone the day before. -/
theorem article_12_from_29_december_1978 :
    (cell.standard { year := 1978, month := 12, day := 29 }).2 =
      .determined { age := { years := 18 } } [a12, cc320, cc320capacity] ∧
    (cell.standard { year := 1978, month := 12, day := 28 }).2 =
      .determined { age := { years := 18 } } [cc320, cc320capacity] := by
  and_intros <;> rfl

/-- The first day the Code sets eighteen is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 11, day := 17 }).1 = "common-civil-law" ∧
    (cell.standard { year := 1978, month := 11, day := 17 }).2.value? =
      some { age := { years := 18 } } := by
  and_intros <;> rfl

/-- The day before is outside the cell's coverage. -/
theorem day_before_is_outside_coverage :
    (cell.standard { year := 1978, month := 11, day := 16 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 11, day := 16 }).2 = true := by
  and_intros <;> rfl

/-- For a Spaniard under a foral or special civil law, the Code applies only in default of that
law, which the mirror does not hold. -/
theorem foral_laws_are_a_gap :
    (cell.fire day2026 { standing := .foral }).1 = "foral" ∧
    (cell.fire day2026 { standing := .foral }).2.stops =
      [.gap "the foral and special civil laws, which the text mirror does not hold: whether the \
        person's own civil law sets another age, failing which article 13.2 of the Civil Code \
        applies the Code's"] ∧
    (cell.fire { year := 1978, month := 11, day := 17 } { standing := .foral }).1 = "foral" := by
  and_intros <;> rfl

/-- For a person who is not a Spaniard, the law of their nationality governs their capacity. -/
theorem foreigners_wait_on_their_nationality :
    (cell.fire day2026 { standing := .foreigner }).1 = "foreigner" ∧
    (cell.fire day2026 { standing := .foreigner }).2.stops =
      [.fact "the person's nationality, whose law article 9.1 of the Civil Code makes govern \
        their capacity"] ∧
    (cell.fire { year := 1978, month := 11, day := 17 } { standing := .foreigner }).1 =
      "foreigner" := by
  and_intros <;> rfl

/-- Nothing in the standard answer, nor in the foral and foreign branches, is left to a person's
judgment: every open point there is a fact or a missing law. The `ward` branch leaves one, as the
cases below show. -/
theorem nothing_left_to_a_person :
    humanPoints (cell.standard day2026).2 = [] ∧
    humanPoints (cell.fire day2026 { standing := .foral }).2 = [] ∧
    humanPoints (cell.fire day2026 { standing := .foreigner }).2 = [] := by
  and_intros <;> rfl

/-- A person who came of age under an earlier personal law keeps that majority, in every version:
the answer waits on that law. -/
theorem a_change_of_personal_law_keeps_the_majority :
    (cell.fire day1978 { standing := .changed }).1 = "changed" ∧
    (cell.fire day1979 { standing := .changed }).1 = "changed" ∧
    (cell.fire day1982 { standing := .changed }).1 = "changed" ∧
    (cell.fire day2000 { standing := .changed }).1 = "changed" ∧
    (cell.fire day2026 { standing := .changed }).1 = "changed" ∧
    (cell.fire day2000 { standing := .changed }).2.stops = [previous] ∧
    (cell.fire day2026 { standing := .changed }).2.stops = [previous] ∧
    isPartial (cell.fire day2026 { standing := .changed }).2 = true := by
  and_intros <;> rfl

/-- A Spaniard with a dual nationality that Spanish law provides for waits on the treaties, which
the mirror does not hold, and on their last residence, in every version. -/
theorem dual_nationals_wait_on_the_treaties :
    (cell.fire day1978 { standing := .dual }).1 = "dual" ∧
    (cell.fire day1979 { standing := .dual }).1 = "dual" ∧
    (cell.fire day1982 { standing := .dual }).1 = "dual" ∧
    (cell.fire day2000 { standing := .dual }).1 = "dual" ∧
    (cell.fire day2026 { standing := .dual }).1 = "dual" ∧
    (cell.fire day2000 { standing := .dual }).2.stops = [treaties, lastResidence] ∧
    (cell.fire day2026 { standing := .dual }).2.stops = [treaties, lastResidence] := by
  and_intros <;> rfl

/-- A person with two nationalities or more, none of them Spanish, takes the law of their habitual
residence, in every version. -/
theorem several_nationalities_wait_on_the_residence :
    (cell.fire day1978 { standing := .several }).1 = "several" ∧
    (cell.fire day1979 { standing := .several }).1 = "several" ∧
    (cell.fire day1982 { standing := .several }).1 = "several" ∧
    (cell.fire day2000 { standing := .several }).1 = "several" ∧
    (cell.fire day2026 { standing := .several }).1 = "several" ∧
    (cell.fire day2000 { standing := .several }).2.stops = [residence] ∧
    (cell.fire day2026 { standing := .several }).2.stops = [residence] := by
  and_intros <;> rfl

/-- A person with no nationality, or an undetermined one, takes the law of their habitual
residence, in every version. -/
theorem stateless_persons_wait_on_the_residence :
    (cell.fire day1978 { standing := .stateless }).1 = "stateless" ∧
    (cell.fire day1979 { standing := .stateless }).1 = "stateless" ∧
    (cell.fire day1982 { standing := .stateless }).1 = "stateless" ∧
    (cell.fire day2000 { standing := .stateless }).1 = "stateless" ∧
    (cell.fire day2026 { standing := .stateless }).1 = "stateless" ∧
    (cell.fire day2000 { standing := .stateless }).2.stops = [residence] ∧
    (cell.fire day2026 { standing := .stateless }).2.stops = [residence] := by
  and_intros <;> rfl

/-- Until 14 November 1983, a person who comes of age in a state that restricts their legal
personality has full capacity only when the cause of the tutela ends, which no age can hold. -/
theorem wards_until_1983_wait_for_the_cause_to_end :
    (cell.fire day1978 { standing := .ward }).1 = "ward" ∧
    (cell.fire day1979 { standing := .ward }).1 = "ward" ∧
    (cell.fire day1982 { standing := .ward }).1 = "ward" ∧
    humanPoints (cell.fire day1978 { standing := .ward }).2 = [restriction] ∧
    humanPoints (cell.fire day1979 { standing := .ward }).2 = [restriction] ∧
    humanPoints (cell.fire day1982 { standing := .ward }).2 = [restriction] ∧
    isPartial (cell.fire day1982 { standing := .ward }).2 = false := by
  and_intros <;> rfl

/-- From 15 November 1983 to 2 September 2021, a person incapacitated before they came of age has
the capacity that the judgment leaves them, which no age can hold. -/
theorem wards_from_1983_have_what_the_judgment_leaves :
    (cell.fire day2000 { standing := .ward }).1 = "ward" ∧
    humanPoints (cell.fire day2000 { standing := .ward }).2 = [incapacitation] ∧
    isPartial (cell.fire day2000 { standing := .ward }).2 = false := by
  and_intros <;> rfl

/-- From 3 September 2021, the text does not say whether a person who comes of age with a measure
of support comes of age with full capacity. -/
theorem wards_from_2021_have_a_measure_of_support :
    (cell.fire day2026 { standing := .ward }).1 = "ward" ∧
    humanPoints (cell.fire day2026 { standing := .ward }).2 = [support] ∧
    isPartial (cell.fire day2026 { standing := .ward }).2 = false := by
  and_intros <;> rfl

/-- The reform of the tutela changes the `ward` branch from 15 November 1983, and leaves the
standard answer as it was the day before. -/
theorem tutela_reform_from_15_november_1983 :
    humanPoints (cell.fire { year := 1983, month := 11, day := 14 } { standing := .ward }).2 =
      [restriction] ∧
    humanPoints (cell.fire { year := 1983, month := 11, day := 15 } { standing := .ward }).2 =
      [incapacitation] ∧
    (cell.standard { year := 1983, month := 11, day := 14 }).2 =
      .determined { age := { years := 18 } } [a12, cc315, cc322] ∧
    (cell.standard { year := 1983, month := 11, day := 15 }).2 =
      .determined { age := { years := 18 } } [a12, cc315, cc322] := by
  and_intros <;> rfl

/-- The measures of support replace the incapacitation from 3 September 2021, the first day of
article 240's wording. -/
theorem measures_of_support_from_3_september_2021 :
    humanPoints (cell.fire { year := 2021, month := 9, day := 2 } { standing := .ward }).2 =
      [incapacitation] ∧
    humanPoints (cell.fire { year := 2021, month := 9, day := 3 } { standing := .ward }).2 =
      [support] := by
  and_intros <;> rfl

/-- The parental authority kept past majority joins the `ward` branch from 8 June 1981, and its
answer stays the same on both sides. -/
theorem wards_on_both_sides_of_8_june_1981 :
    (cell.fire { year := 1981, month := 6, day := 7 } { standing := .ward }).1 = "ward" ∧
    (cell.fire { year := 1981, month := 6, day := 8 } { standing := .ward }).1 = "ward" ∧
    humanPoints (cell.fire { year := 1981, month := 6, day := 7 } { standing := .ward }).2 =
      [restriction] ∧
    humanPoints (cell.fire { year := 1981, month := 6, day := 8 } { standing := .ward }).2 =
      [restriction] := by
  and_intros <;> rfl

/-- Each class answers for itself: a person in two is in the first that `Standing` lists, so no
two exceptions apply to one person, and none waits on a fact for the standard person. -/
theorem each_class_answers_for_itself :
    (cell.fire day2026 { standing := .common }).1 = "common-civil-law" ∧
    (cell.fire day2026 { standing := .foral }).1 = "foral" ∧
    (cell.fire day2026 { standing := .foreigner }).1 = "foreigner" ∧
    (cell.fire day2026 { standing := .dual }).1 = "dual" ∧
    (cell.fire day2026 { standing := .several }).1 = "several" ∧
    (cell.fire day2026 { standing := .stateless }).1 = "stateless" ∧
    (cell.fire day2026 { standing := .changed }).1 = "changed" ∧
    (cell.fire day2026 { standing := .ward }).1 = "ward" ∧
    (cell.standard day2026).2.value? = some { age := { years := 18 } } := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicAgeOfMajority
