import OWL.World.CU.Cells.LaborMinimumWage.Encoding

/-!
# Cuba's minimum wage: the cases of review 409

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. Those on a post of article 28.2 of
Law 118/2014 and on a budgeted unit were added for the second amendment, before the amended files
were read.
-/

namespace OWL.World.CU.Cells.LaborMinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- 17 June 2014, the day before the Labour Code of 2013 is held. -/
def r409_eve : Date := { year := 2014, month := 6, day := 17 }

/-- A day in 2020, before Resolution 29 of 2020. -/
def r409_in2020 : Date := { year := 2020, month := 6, day := 1 }

/-- 1 January 2021, the day Resolution 29 of 2020 is in force. -/
def r409_first2100 : Date := { year := 2021, month := 1, day := 1 }

/-- A day in 2022. -/
def r409_in2022 : Date := { year := 2022, month := 6, day := 1 }

/-- A day in 2024. -/
def r409_in2024 : Date := { year := 2024, month := 6, day := 1 }

/-- 30 June 2026, the last day of the rate of 2021. -/
def r409_last2100 : Date := { year := 2026, month := 6, day := 30 }

/-- 1 July 2026, the first day of Resolution 14 of 2026. -/
def r409_first3210 : Date := { year := 2026, month := 7, day := 1 }

/-- 24 September 2026, the last day of the Labour Code of 2013. -/
def r409_lastOld : Date := { year := 2026, month := 9, day := 24 }

/-- 25 September 2026, the first day of the Labour Code of 2026. -/
def r409_firstNew : Date := { year := 2026, month := 9, day := 25 }

/-- 1 December 2026. -/
def r409_dec2026 : Date := { year := 2026, month := 12, day := 1 }

/-- 18 June 2014, the day the mirror dates the Labour Code of 2013. -/
def r409_firstDay : Date := { year := 2014, month := 6, day := 18 }

/-- 27 June 2014, the day before the mirror dates Law 118. -/
def r409_beforeInvest : Date := { year := 2014, month := 6, day := 27 }

/-- 28 June 2014, the day the mirror dates Law 118 of foreign investment. -/
def r409_invest : Date := { year := 2014, month := 6, day := 28 }

/-- 30 June 2019, the day before Resolution 25 of 2019. -/
def r409_beforeScale : Date := { year := 2019, month := 6, day := 30 }

/-- 1 July 2019, from which Resolution 25 of 2019 applies. -/
def r409_scale : Date := { year := 2019, month := 7, day := 1 }

/-- 30 November 2020, the last day before Resolution 29 of 2020 applies. -/
def r409_nov2020 : Date := { year := 2020, month := 11, day := 30 }

/-- Item Primero of Resolution 29 of 2020: 2100 pesos a month. -/
theorem r409_monthly_2021 :
    (cell.standard r409_first2100).2.value? =
      some { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- 2100 pesos a month in 2024. -/
theorem r409_monthly_2024 :
    (cell.standard r409_in2024).2.value? =
      some { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- 2100 pesos until Resolution 14 of 2026. -/
theorem r409_monthly_last_day_of_2100 :
    (cell.standard r409_last2100).2.value? =
      some { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- Item Primero of Resolution 14 of 2026: 3210 pesos a month. -/
theorem r409_monthly_first_day_of_3210 :
    (cell.standard r409_first3210).2.value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- 3210 pesos on the last day of the old Code. -/
theorem r409_monthly_last_old_day :
    (cell.standard r409_lastOld).2.value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- The new Code sets no figure of its own. -/
theorem r409_monthly_first_new_day :
    (cell.standard r409_firstNew).2.value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- 3210 pesos in December 2026. -/
theorem r409_monthly_december_2026 :
    (cell.standard r409_dec2026).2.value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- The day before is outside the cell. -/
theorem r409_day_before_is_outside :
    (cell.standard r409_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The mirror holds no figure for the minimum wage before 2021. -/
theorem r409_rate_before_2021_is_not_held :
    isPartial (cell.standard r409_in2020).2 = true := by
  and_intros <;> rfl

/-- Item Segundo of Resolution 14 of 2026: 16.84 pesos an hour for a wage earned by the hour. -/
theorem r409_hourly_first_day :
    (cell.fire r409_first3210
      { week := .fortyFour, hourly := true, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 1684, currency := "CUP" }, per := .hour } } := by
  and_intros <;> rfl

/-- 16.84 pesos an hour in December 2026. -/
theorem r409_hourly_december_2026 :
    (cell.fire r409_dec2026
      { week := .fortyFour, hourly := true, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 1684, currency := "CUP" }, per := .hour } } := by
  and_intros <;> rfl

/-- Article 110 of the Code of 2013: part-time pay is in proportion to the time worked, which the
question does not give. -/
theorem r409_part_time_old :
    (cell.fire r409_in2022
      { week := .partTime, hourly := false, regime := .ordinary }).2.value? = none := by
  and_intros <;> rfl

/-- Article 248.3 of the Code of 2026: the same proportion. -/
theorem r409_part_time_new :
    (cell.fire r409_dec2026
      { week := .partTime, hourly := false, regime := .ordinary }).2.value? = none := by
  and_intros <;> rfl

/-- Article 14 of Decree 326: a shorter day that a medical commission orders is paid by the hours
worked. -/
theorem r409_assessed_old :
    (cell.fire r409_in2022
      { week := .assessed, hourly := false, regime := .ordinary }).2.value? = none := by
  and_intros <;> rfl

/-- The fourth final provision of the Code of 2013 leaves the pay rules of the military to the two
ministries. -/
theorem r409_armed_old :
    isPartial (cell.fire r409_in2022
      { week := .fortyFour, hourly := false, regime := .armedInstitutions }).2 = true := by
  and_intros <;> rfl

/-- Article 35.2 of the Code of 2026 guarantees the minimum wage to the graduate of special
education whose shorter day pays less. -/
theorem r409_assessed_new :
    (cell.fire r409_dec2026
      { week := .assessed, hourly := false, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- Article 110 of the Code of 2013 speaks of its workers, whom article 9 a) limits to Cubans and
permanent residents, and item Primero of Resolution 29 of the country: two readings. -/
theorem r409_temporary_in_2022 :
    (cell.fire r409_in2022
      { week := .fortyFour, hourly := false, regime := .notPermanentResident }).2.value? =
      none := by
  and_intros <;> rfl

/-- Open too under Resolution 14 of 2026. -/
theorem r409_temporary_first_day_of_3210 :
    (cell.fire r409_first3210
      { week := .fortyFour, hourly := false, regime := .notPermanentResident }).2.value? =
      none := by
  and_intros <;> rfl

/-- And for a wage earned by the hour. -/
theorem r409_temporary_hourly_old :
    (cell.fire r409_first3210
      { week := .fortyFour, hourly := true, regime := .notPermanentResident }).2.value? =
      none := by
  and_intros <;> rfl

/-- Open on the last day of the Code of 2013. -/
theorem r409_temporary_last_old_day :
    (cell.fire r409_lastOld
      { week := .fortyFour, hourly := false, regime := .notPermanentResident }).2.value? =
      none := by
  and_intros <;> rfl

/-- Article 3.2 of the Code of 2026 applies it to temporary residents: the common minimum. -/
theorem r409_temporary_first_new_day :
    (cell.fire r409_firstNew
      { week := .fortyFour, hourly := false, regime := .notPermanentResident }).2.value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- And the common hourly rate. -/
theorem r409_temporary_hourly_new :
    (cell.fire r409_dec2026
      { week := .fortyFour, hourly := true, regime := .notPermanentResident }).2.value? =
      some { rate := { amount := { minor := 1684, currency := "CUP" }, per := .hour } } := by
  and_intros <;> rfl

/-- A foreigner in none of the classifications of article 3.2 is outside the Code of 2013. -/
theorem r409_unlisted_old :
    (cell.fire r409_lastOld
      { week := .fortyFour, hourly := false, regime := .unlistedForeigner }).2.value? = none := by
  and_intros <;> rfl

/-- And outside the Code of 2026. -/
theorem r409_unlisted_new :
    (cell.fire r409_dec2026
      { week := .fortyFour, hourly := false, regime := .unlistedForeigner }).2.value? = none := by
  and_intros <;> rfl

/-- Before Law 118 the mirror holds no rule for such a post and no figure for the person. -/
theorem r409_post_first_day :
    (cell.fire r409_firstDay
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestmentPost }).2.value? = none ∧
    isPartial (cell.fire r409_firstDay
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestmentPost }).2 = true := by
  and_intros <;> rfl

/-- Still so on 27 June 2014. The mirror counts Law 118 to 28 June from
the day a chamber of commerce gave: no official text states it. -/
theorem r409_post_before_law_118 :
    (cell.fire r409_beforeInvest
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestmentPost }).2.value? = none ∧
    isPartial (cell.fire r409_beforeInvest
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestmentPost }).2 = true := by
  and_intros <;> rfl

/-- Article 28.2 of Law 118 leaves the labour regime, rights and obligations of these workers to the
bodies of the enterprise or the parties: no figure, and nothing the text leaves open. -/
theorem r409_post_first_day_of_law_118 :
    (cell.fire r409_invest
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestmentPost }).2.isDetermined = false ∧
    (cell.fire r409_invest
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestmentPost }).2.stops = [] := by
  and_intros <;> rfl

/-- So in 2020, when the common worker has no figure in the mirror. -/
theorem r409_post_in_2020 :
    (cell.fire r409_in2020
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestmentPost }).2.isDetermined = false ∧
    (cell.fire r409_in2020
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestmentPost }).2.stops = [] := by
  and_intros <;> rfl

/-- The country's minimum of Resolution 29 does not displace what a law leaves to those bodies. -/
theorem r409_post_in_2022 :
    (cell.fire r409_in2022
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestmentPost }).2.isDetermined = false ∧
    (cell.fire r409_in2022
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestmentPost }).2.stops = [] := by
  and_intros <;> rfl

/-- Nor does the hourly rate of Resolution 14 of 2026. -/
theorem r409_post_hourly :
    (cell.fire r409_first3210
      { week := .fortyFour, hourly := true,
        regime := .foreignInvestmentPost }).2.isDetermined = false ∧
    (cell.fire r409_first3210
      { week := .fortyFour, hourly := true,
        regime := .foreignInvestmentPost }).2.stops = [] := by
  and_intros <;> rfl

/-- Part-time pay too is part of the regime that the bodies determine. -/
theorem r409_post_part_time :
    (cell.fire r409_in2022
      { week := .partTime, hourly := false,
        regime := .foreignInvestmentPost }).2.isDetermined = false ∧
    (cell.fire r409_in2022
      { week := .partTime, hourly := false,
        regime := .foreignInvestmentPost }).2.stops = [] := by
  and_intros <;> rfl

/-- So on the last day of the Code of 2013. -/
theorem r409_post_last_old_day :
    (cell.fire r409_lastOld
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestmentPost }).2.isDetermined = false ∧
    (cell.fire r409_lastOld
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestmentPost }).2.stops = [] := by
  and_intros <;> rfl

/-- From 25 September 2026 the Code reaches foreign investment whatever the post: the
same figure as for any other worker there. -/
theorem r409_post_first_new_day :
    (cell.fire r409_firstNew
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestmentPost }).2.value? =
      (cell.fire r409_firstNew
      { week := .fortyFour, hourly := false,
        regime := .foreignInvestment }).2.value? := by
  and_intros <;> rfl

/-- Before Resolution 25 of 2019 the mirror holds no figure for a budgeted unit either. -/
theorem r409_budgeted_before_the_scale :
    (cell.fire r409_beforeScale
      { week := .fortyFour, hourly := false,
        regime := .budgetedUnit }).2.value? = none ∧
    isPartial (cell.fire r409_beforeScale
      { week := .fortyFour, hourly := false,
        regime := .budgetedUnit }).2 = true := by
  and_intros <;> rfl

/-- Item Primero of Resolution 25 of 2019: the first group of the scale of the budgeted units is 400
pesos for 44 hours, and article 126 c) of Decree 326 makes the first group the minimum wage. -/
theorem r409_budgeted_first_day :
    (cell.fire r409_scale
      { week := .fortyFour, hourly := false,
        regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 40000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- The same group is 364 pesos for 40 hours. -/
theorem r409_budgeted_forty_hours :
    (cell.fire r409_scale
      { week := .forty, hourly := false,
        regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 36400, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- 400 pesos in 2020. -/
theorem r409_budgeted_in_2020 :
    (cell.fire r409_in2020
      { week := .fortyFour, hourly := false,
        regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 40000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- 400 pesos until Resolution 29 of 2020 applies. -/
theorem r409_budgeted_last_day :
    (cell.fire r409_nov2020
      { week := .fortyFour, hourly := false,
        regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 40000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- Part-time pay is in proportion to the time worked, which the question does not give. -/
theorem r409_budgeted_part_time :
    (cell.fire r409_in2020
      { week := .partTime, hourly := false,
        regime := .budgetedUnit }).2.value? = none := by
  and_intros <;> rfl

/-- From Resolution 29 of 2020 a budgeted unit has the country's minimum. -/
theorem r409_budgeted_2021 :
    (cell.fire r409_first2100
      { week := .fortyFour, hourly := false,
        regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- And that of Resolution 14 of 2026. -/
theorem r409_budgeted_december_2026 :
    (cell.fire r409_dec2026
      { week := .fortyFour, hourly := false,
        regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

end OWL.World.CU.Cells.LaborMinimumWage
