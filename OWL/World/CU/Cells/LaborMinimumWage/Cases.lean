import OWL.World.CU.Cells.LaborMinimumWage.Encoding

/-!
# Cuba's minimum wage: cases

Each case is a theorem that the kernel checks. The facts of a worker are written out: the hours of
the week, pay by an hourly rate, and the regime.
-/

namespace OWL.World.CU.Cells.LaborMinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- The first day the cell covers, the mirror's for Ley 116/2013. -/
def firstDay : Date := { year := 2014, month := 6, day := 18 }

/-- The last day before Ley 118/2014, on foreign investment. -/
def beforeLey118 : Date := { year := 2014, month := 6, day := 27 }

/-- The first day of Ley 118/2014. -/
def firstLey118 : Date := { year := 2014, month := 6, day := 28 }

/-- The last day before Resolución 25/2019 applies. -/
def beforeBudgeted : Date := { year := 2019, month := 6, day := 30 }

/-- The first day Resolución 25/2019 applies. -/
def firstBudgeted : Date := { year := 2019, month := 7, day := 1 }

/-- The last day before Resolución 29/2020 applies. -/
def lastEarlier : Date := { year := 2020, month := 11, day := 30 }

/-- The first day Resolución 29/2020 applies. -/
def december2020 : Date := { year := 2020, month := 12, day := 1 }

/-- The last day for which the mirror holds the wage scale of Resolución 29/2020. -/
def lastScale : Date := { year := 2021, month := 9, day := 15 }

/-- The first day for which it does not. -/
def noScale : Date := { year := 2021, month := 9, day := 16 }

/-- The last day of 2100 pesos. -/
def june2026 : Date := { year := 2026, month := 6, day := 30 }

/-- The first day Resolución 14/2026 has effect. -/
def july2026 : Date := { year := 2026, month := 7, day := 1 }

/-- The last day for which the mirror holds no wage scale of Resolución 15/2026. -/
def beforeScale2026 : Date := { year := 2026, month := 7, day := 27 }

/-- The first day for which it does. -/
def firstScale2026 : Date := { year := 2026, month := 7, day := 28 }

/-- The last day of Ley 116/2013. -/
def lastOldCode : Date := { year := 2026, month := 9, day := 24 }

/-- The first day of Ley 189/2026. -/
def newCode : Date := { year := 2026, month := 9, day := 25 }

/-- A day in December 2026. -/
def december2026 : Date := { year := 2026, month := 12, day := 24 }

/-- The last day before Resolución 42/2014 applies. -/
def beforeFloor : Date := { year := 2014, month := 9, day := 30 }

/-- The first day whose wages item Cuarto of Resolución 42/2014 reaches. -/
def firstFloor : Date := { year := 2014, month := 10, day := 1 }

/-- The last day before Resolución 20/2015. -/
def beforeStaff : Date := { year := 2015, month := 9, day := 28 }

/-- The first day of Resolución 20/2015. -/
def firstStaff : Date := { year := 2015, month := 9, day := 29 }

/-- The last day of Resolución 16/2014. -/
def beforeSupply : Date := { year := 2018, month := 8, day := 31 }

/-- The first day of Resolución 14/2018. -/
def firstSupply : Date := { year := 2018, month := 9, day := 1 }

/-- The last day before Resolución 467/2019. -/
def beforeSea : Date := { year := 2020, month := 7, day := 8 }

/-- The first day of Resolución 467/2019. -/
def firstSea : Date := { year := 2020, month := 7, day := 9 }

/-- The last day before the date of Resolución 61/2021. -/
def lastStaff : Date := { year := 2021, month := 5, day := 30 }

/-- The date of Resolución 61/2021, whose text was not found. -/
def staffUnread : Date := { year := 2021, month := 5, day := 31 }

/-- The last day before Resolución 78/2021. -/
def beforeZone : Date := { year := 2021, month := 9, day := 30 }

/-- The first day of Resolución 78/2021. -/
def firstZone : Date := { year := 2021, month := 10, day := 1 }

/-- The last day of Ley 62/1987. -/
def beforePenal : Date := { year := 2022, month := 11, day := 28 }

/-- The first day of Ley 152/2022. -/
def firstPenal : Date := { year := 2022, month := 11, day := 29 }

/-- The last day before Decreto-Ley 81/2023. -/
def beforePrison : Date := { year := 2024, month := 3, day := 16 }

/-- The first day of Decreto-Ley 81/2023. -/
def firstPrison : Date := { year := 2024, month := 3, day := 17 }

/-- The last day of Resolución 33/2020. -/
def beforeInvestment : Date := { year := 2026, month := 9, day := 2 }

/-- The first day of Resolución 56/2026. -/
def firstInvestment : Date := { year := 2026, month := 9, day := 3 }

/-- The last day before Resolución 62/2026. -/
def beforeEntities : Date := { year := 2026, month := 10, day := 1 }

/-- The first day of Resolución 62/2026. -/
def firstEntities : Date := { year := 2026, month := 10, day := 2 }

/-- The standard worker in December 2026: 3210 pesos a month. -/
theorem standard_worker_in_december_2026 :
    (cell.standard december2026).1 = "monthly-minimum" ∧
    (cell.answer december2026 standardWorker).value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- The day before the cell's first day is outside its coverage. -/
theorem day_before_the_cell :
    (cell.standard { year := 2014, month := 6, day := 17 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2014, month := 6, day := 17 }).2 = true := by
  and_intros <;> rfl

/-- On the cell's first day: 225 pesos a month, by Resolución 11/2005. -/
theorem first_day_is_225 :
    cell.standard firstDay =
      ("monthly-minimum", .determined
        { rate := { amount := { minor := 22500, currency := "CUP" }, per := .month } }
        [rate2005, scale2005, group2014, full2014, hours2014]) := by
  and_intros <;> rfl

/-- On 30 November 2020, the last day before the reform, it is still 225 pesos. -/
theorem last_day_of_225 :
    (cell.standard lastEarlier).1 = "monthly-minimum" ∧
    (cell.standard lastEarlier).2.value? =
      some { rate := { amount := { minor := 22500, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- From 1 December 2020, the day the resolution applies from: 2100 pesos a month. -/
theorem first_day_of_2100 :
    (cell.standard december2020).1 = "monthly-minimum" ∧
    (cell.answer december2020 standardWorker).value? =
      some { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- The standard answer is the same on each side of the day the mirror's wage scale ends. -/
theorem the_scale_changes_no_standard_answer :
    (cell.standard lastScale).2 =
      .determined
        { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } }
        [rate2020, full2014] ∧
    (cell.standard noScale).2 =
      .determined
        { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } }
        [rate2020, full2014] := by
  and_intros <;> rfl

/-- 30 June 2026 is the last day of 2100 pesos, and 1 July 2026 the first of 3210. -/
theorem the_rise_of_july_2026 :
    (cell.standard june2026).2.value? =
      some { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } } ∧
    (cell.standard july2026).1 = "monthly-minimum" ∧
    (cell.standard july2026).2.value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- The new labour code keeps the amount and changes the citation of the right to it. -/
theorem the_new_code_keeps_the_amount :
    (cell.standard lastOldCode).2 =
      .determined
        { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } }
        [rate2026, full2014] ∧
    (cell.standard newCode).2 =
      .determined
        { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } }
        [rate2026, full2026] := by
  and_intros <;> rfl

/-- Pay by an hourly rate: 16.84 pesos an hour from 1 July 2026, under both codes. -/
theorem hourly_rate_from_july_2026 :
    (cell.fire july2026 { week := .fortyFour, hourly := true, regime := .ordinary }).1 =
      "hourly-rate" ∧
    (cell.fire july2026 { week := .fortyFour, hourly := true, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 1684, currency := "CUP" }, per := .hour } } ∧
    (cell.fire newCode { week := .fortyFour, hourly := true, regime := .ordinary }).1 =
      "hourly-rate" ∧
    (cell.fire newCode { week := .fortyFour, hourly := true, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 1684, currency := "CUP" }, per := .hour } } := by
  and_intros <;> rfl

/-- From 1 December 2020 to 30 June 2026 no text sets an hourly minimum: the monthly one answers. -/
theorem no_hourly_minimum_from_2020_to_2026 :
    (cell.fire december2020 { week := .fortyFour, hourly := true, regime := .ordinary }).1 =
      "monthly-minimum" ∧
    (cell.fire june2026 { week := .fortyFour, hourly := true, regime := .ordinary }).1 =
      "monthly-minimum" ∧
    (cell.fire june2026 { week := .fortyFour, hourly := true, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- Until 30 November 2020 the hourly minimum is 1.18 pesos, also for part-time work and a week
of 40 hours. -/
theorem hourly_rate_of_2005 :
    (cell.fire firstDay { week := .fortyFour, hourly := true, regime := .ordinary }).1 =
      "hourly-rate" ∧
    (cell.fire firstDay { week := .fortyFour, hourly := true, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 118, currency := "CUP" }, per := .hour } } ∧
    (cell.fire firstLey118 { week := .partTime, hourly := true, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 118, currency := "CUP" }, per := .hour } } ∧
    (cell.fire beforeBudgeted
      { week := .forty, hourly := true, regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 118, currency := "CUP" }, per := .hour } } ∧
    (cell.fire firstBudgeted { week := .fortyFour, hourly := true, regime := .ordinary }).1 =
      "hourly-rate" ∧
    (cell.fire lastEarlier { week := .forty, hourly := true, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 118, currency := "CUP" }, per := .hour } } := by
  and_intros <;> rfl

/-- In the budgeted units Resolución 11/2005 has no effect from 1 July 2019: the scale of Resolución
25/2019 answers, by the month. -/
theorem hourly_rate_in_a_budgeted_unit_from_2019 :
    (cell.fire firstBudgeted { week := .fortyFour, hourly := true, regime := .budgetedUnit }).1 =
      "budgeted-unit" ∧
    (cell.fire firstBudgeted { week := .partTime, hourly := true, regime := .budgetedUnit }).1 =
      "part-time" := by
  and_intros <;> rfl

/-- Part-time work before Resolución 29/2020: a proportion of 225 pesos a month. -/
theorem part_time_before_december_2020 :
    cell.fire firstDay { week := .partTime, hourly := false, regime := .ordinary } =
      ("part-time", .undetermined [share2014]) ∧
    cell.fire lastEarlier { week := .partTime, hourly := false, regime := .ordinary } =
      ("part-time", .undetermined [share2014]) := by
  and_intros <;> rfl

/-- Companies in the «perfeccionamiento empresarial», until 30 November 2020: three readings, and
rules of their own that are not held. From the next day they are as every employer. -/
theorem business_improvement :
    cell.fire firstDay { week := .fortyFour, hourly := false, regime := .improvement } =
      ("business-improvement", .undetermined [improvedAmount, improvedRules]) ∧
    cell.fire firstLey118 { week := .forty, hourly := true, regime := .improvement } =
      ("business-improvement", .undetermined [improvedAmount, improvedRules]) ∧
    cell.fire lastEarlier { week := .fortyFour, hourly := false, regime := .improvement } =
      ("business-improvement", .undetermined [improvedAmount, improvedRules]) ∧
    cell.fire lastEarlier { week := .partTime, hourly := true, regime := .improvement } =
      ("part-time", .undetermined [share2014, improvedAmount, improvedRules]) ∧
    (cell.fire december2020 { week := .fortyFour, hourly := false, regime := .improvement }).1 =
      "monthly-minimum" ∧
    (cell.fire newCode { week := .forty, hourly := true, regime := .improvement }).1 =
      "hourly-rate" := by
  and_intros <;> rfl

/-- Entities with a wage system of their own, until 30 November 2020: their resolutions are not
held. From the next day they are as every employer. -/
theorem own_wage_system :
    cell.fire firstDay { week := .fortyFour, hourly := false, regime := .ownSystem } =
      ("own-wage-system", .undetermined [ownSystems]) ∧
    cell.fire beforeBudgeted { week := .forty, hourly := true, regime := .ownSystem } =
      ("own-wage-system", .undetermined [ownSystems]) ∧
    cell.fire lastEarlier { week := .fortyFour, hourly := false, regime := .ownSystem } =
      ("own-wage-system", .undetermined [ownSystems]) ∧
    cell.fire firstLey118 { week := .partTime, hourly := false, regime := .ownSystem } =
      ("part-time", .undetermined [share2014, ownSystems]) ∧
    cell.fire firstBudgeted { week := .partTime, hourly := false, regime := .ownSystem } =
      ("part-time", .undetermined [share2014, ownSystems]) ∧
    (cell.fire december2020 { week := .fortyFour, hourly := false, regime := .ownSystem }).1 =
      "monthly-minimum" ∧
    (cell.fire newCode { week := .forty, hourly := false, regime := .ownSystem }).1 =
      "forty-hours" ∧
    (cell.fire newCode { week := .partTime, hourly := false, regime := .ownSystem }).1 =
      "part-time" ∧
    (cell.fire newCode { week := .assessed, hourly := false, regime := .ownSystem }).1 =
      "special-education" := by
  and_intros <;> rfl

/-- Part-time work under Ley 116/2013, in each version that gives the amount: a proportion that the
cell does not write. -/
theorem part_time_under_the_old_code :
    cell.fire december2020 { week := .partTime, hourly := false, regime := .ordinary } =
      ("part-time", .undetermined [share2014]) ∧
    cell.fire noScale { week := .partTime, hourly := false, regime := .ordinary } =
      ("part-time", .undetermined [share2014]) ∧
    cell.fire july2026 { week := .partTime, hourly := false, regime := .ordinary } =
      ("part-time", .undetermined [share2014]) := by
  and_intros <;> rfl

/-- Part-time work under Ley 189/2026: the same proportion. -/
theorem part_time_under_the_new_code :
    cell.fire newCode { week := .partTime, hourly := false, regime := .ordinary } =
      ("part-time", .undetermined [share2026]) := by
  and_intros <;> rfl

/-- A graduate of special education on a shorter day is paid by the hours until 24 September 2026,
and has the whole minimum, 3210 pesos a month, from the next day. -/
theorem special_education_on_each_side_of_the_new_code :
    cell.fire lastOldCode { week := .assessed, hourly := false, regime := .ordinary } =
      ("part-time", .undetermined [share2014]) ∧
    (cell.fire newCode { week := .assessed, hourly := false, regime := .ordinary }).1 =
      "special-education" ∧
    (cell.fire newCode { week := .assessed, hourly := false, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- A week of 40 hours while the mirror holds the scale: two readings, for a person, and no gap. -/
theorem forty_hours_while_the_scale_is_held :
    cell.fire december2020 { week := .forty, hourly := false, regime := .ordinary } =
      ("forty-hours", .undetermined [forty2020]) ∧
    cell.fire lastScale { week := .forty, hourly := false, regime := .ordinary } =
      ("forty-hours", .undetermined [forty2020]) := by
  and_intros <;> rfl

/-- A week of 40 hours afterwards: the two readings, and a gap for the scale of those days. -/
theorem forty_hours_without_the_scale :
    cell.fire noScale { week := .forty, hourly := false, regime := .ordinary } =
      ("forty-hours", .undetermined [forty2021, scaleGap2021]) ∧
    cell.fire july2026 { week := .forty, hourly := false, regime := .ordinary } =
      ("forty-hours", .undetermined [forty2021, scaleGap2026]) ∧
    cell.fire newCode { week := .forty, hourly := false, regime := .ordinary } =
      ("forty-hours", .undetermined [fortyNow, scaleGap2026]) := by
  and_intros <;> rfl

/-- Before Resolución 29/2020 a week of 40 hours has the same 225 pesos: the scale has one
column. -/
theorem forty_hours_before_december_2020 :
    (cell.fire firstDay { week := .forty, hourly := false, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 22500, currency := "CUP" }, per := .month } } ∧
    (cell.fire lastEarlier { week := .forty, hourly := false, regime := .ordinary }).1 =
      "monthly-minimum" ∧
    (cell.fire lastEarlier { week := .forty, hourly := false, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 22500, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- Paid by an hourly rate, part-time or for 40 hours a week: the hourly minimum prevails. -/
theorem hourly_prevails_in_july_2026 :
    (cell.fire july2026 { week := .partTime, hourly := true, regime := .ordinary }).1 =
      "hourly-rate" ∧
    (cell.fire july2026 { week := .partTime, hourly := true, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 1684, currency := "CUP" }, per := .hour } } ∧
    (cell.fire july2026 { week := .forty, hourly := true, regime := .ordinary }).1 =
      "hourly-rate" ∧
    (cell.fire july2026 { week := .assessed, hourly := true, regime := .ordinary }).1 =
      "hourly-rate" := by
  and_intros <;> rfl

/-- The same under Ley 189/2026. -/
theorem hourly_prevails_under_the_new_code :
    (cell.fire newCode { week := .partTime, hourly := true, regime := .ordinary }).1 =
      "hourly-rate" ∧
    (cell.fire newCode { week := .forty, hourly := true, regime := .ordinary }).1 =
      "hourly-rate" ∧
    (cell.fire newCode { week := .forty, hourly := true, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 1684, currency := "CUP" }, per := .hour } } := by
  and_intros <;> rfl

/-- A graduate of special education paid by an hourly rate still has the whole minimum. -/
theorem special_education_prevails_over_the_hourly_rate :
    (cell.fire newCode { week := .assessed, hourly := true, regime := .ordinary }).1 =
      "special-education" ∧
    (cell.fire newCode { week := .assessed, hourly := true, regime := .ordinary }).2.value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- From 18 to 27 June 2014 the norm on work under foreign investment is not held, for those whom no
employing entity supplies as for the others, whatever the hours. From the next day they have the
general minimum. -/
theorem foreign_investment_not_supplied_in_june_2014 :
    cell.fire firstDay
      { week := .fortyFour, hourly := false, regime := .foreignInvestment } =
      ("foreign-investment-not-supplied", .undetermined [directGap]) ∧
    cell.fire beforeLey118
      { week := .partTime, hourly := true, regime := .foreignInvestment } =
      ("foreign-investment-not-supplied", .undetermined [directGap]) ∧
    cell.fire firstDay
      { week := .partTime, hourly := false, regime := .jointVentureHire } =
      ("foreign-investment-not-supplied", .undetermined [directGap]) ∧
    cell.fire beforeLey118
      { week := .fortyFour, hourly := true, regime := .jointVentureHire } =
      ("foreign-investment-not-supplied", .undetermined [directGap]) ∧
    (cell.fire firstLey118
      { week := .fortyFour, hourly := false, regime := .foreignInvestment }).1 =
      "monthly-minimum" ∧
    (cell.fire firstLey118
      { week := .fortyFour, hourly := false, regime := .jointVentureHire }).1 =
      "monthly-minimum" := by
  and_intros <;> rfl

/-- Foreign investment, for one whom no employing entity supplies: the general minimum under Ley
116/2013, and the wage of the post under Ley 189/2026. -/
theorem foreign_investment_on_each_side_of_the_new_code :
    (cell.fire lastOldCode
      { week := .fortyFour, hourly := false, regime := .foreignInvestment }).1 =
      "monthly-minimum" ∧
    cell.fire newCode
      { week := .fortyFour, hourly := false, regime := .foreignInvestment } =
      ("foreign-investment", .undetermined [scaleGap2026, post, paidInvestment]) ∧
    cell.fire newCode
      { week := .partTime, hourly := true, regime := .foreignInvestment } =
      ("foreign-investment", .undetermined [scaleGap2026, post, paidInvestment]) := by
  and_intros <;> rfl

/-- Workers supplied to foreign investment, from the first day to 30 November 2020: a gap, then two
readings, then the country's average wage. -/
theorem supplied_workers_until_2020 :
    cell.fire firstDay
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [investmentGap]) ∧
    cell.fire firstLey118
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [supplyOpen, averageBefore]) ∧
    cell.fire beforeFloor
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [supplyOpen, averageBefore]) ∧
    cell.fire firstFloor
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [average, paidBefore]) ∧
    cell.fire beforeSupply
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [average, paidBefore]) ∧
    cell.fire firstSupply
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [average, paidBefore]) ∧
    cell.fire firstBudgeted
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [average, paidBefore]) ∧
    cell.fire lastEarlier
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [average, paidBefore]) := by
  and_intros <;> rfl

/-- From 1 December 2020 the least wage of supplied workers is the scale's for the post, and not
less than what they received when Resolución 33/2020, and from 3 September 2026 Resolución 56/2026,
came into force. -/
theorem supplied_workers_from_2020 :
    cell.fire december2020
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [post2020, paidSupply]) ∧
    cell.fire lastScale
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [post2020, paidSupply]) ∧
    cell.fire noScale
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [scaleGap2021, post2020, paidSupply]) ∧
    cell.fire june2026
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [scaleGap2021, post2020, paidSupply]) ∧
    cell.fire july2026
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [scaleGap2026, post2020, paidSupply]) ∧
    cell.fire beforeInvestment
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [scaleGap2026, post2020, paidSupply]) ∧
    cell.fire firstInvestment
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [scaleGap2026, postSupply, paidInvestment]) ∧
    cell.fire lastOldCode
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("supplied-worker", .undetermined [scaleGap2026, postSupply, paidInvestment]) ∧
    cell.fire newCode
      { week := .fortyFour, hourly := false, regime := .suppliedWorker } =
      ("foreign-investment", .undetermined [scaleGap2026, post, paidInvestment]) := by
  and_intros <;> rfl

/-- The hours and the form of pay change nothing for supplied workers. -/
theorem supplied_workers_whatever_the_hours :
    (cell.fire firstFloor
      { week := .partTime, hourly := true, regime := .suppliedWorker }).1 =
      "supplied-worker" ∧
    (cell.fire firstBudgeted
      { week := .assessed, hourly := true, regime := .suppliedWorker }).1 =
      "supplied-worker" ∧
    (cell.fire december2020
      { week := .forty, hourly := false, regime := .suppliedWorker }).1 =
      "supplied-worker" ∧
    (cell.fire noScale
      { week := .partTime, hourly := false, regime := .suppliedWorker }).1 =
      "supplied-worker" ∧
    (cell.fire july2026
      { week := .forty, hourly := true, regime := .suppliedWorker }).1 =
      "supplied-worker" := by
  and_intros <;> rfl

/-- Workers whom a joint venture hires itself: the floor of Resolución 42/2014 from October 2014 to
November 2020, whatever the hours, and the general minimum before and after. -/
theorem joint_venture_hires :
    (cell.fire beforeFloor
      { week := .fortyFour, hourly := false, regime := .jointVentureHire }).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 22500, currency := "CUP" }, per := .month } ∧
    cell.fire firstFloor
      { week := .fortyFour, hourly := false, regime := .jointVentureHire } =
      ("joint-venture-hire", .undetermined [average, paidBefore]) ∧
    cell.fire beforeStaff
      { week := .partTime, hourly := true, regime := .jointVentureHire } =
      ("joint-venture-hire", .undetermined [average, paidBefore]) ∧
    cell.fire firstSupply
      { week := .fortyFour, hourly := true, regime := .jointVentureHire } =
      ("joint-venture-hire", .undetermined [average, paidBefore]) ∧
    cell.fire lastEarlier
      { week := .partTime, hourly := false, regime := .jointVentureHire } =
      ("joint-venture-hire", .undetermined [average, paidBefore]) ∧
    (cell.fire december2020
      { week := .fortyFour, hourly := false, regime := .jointVentureHire }).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 210000, currency := "CUP" }, per := .month } ∧
    (cell.fire lastOldCode
      { week := .fortyFour, hourly := false, regime := .jointVentureHire }).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 321000, currency := "CUP" }, per := .month } ∧
    (cell.fire newCode
      { week := .fortyFour, hourly := false, regime := .jointVentureHire }).1 =
      "foreign-investment" := by
  and_intros <;> rfl

/-- Staff supplied to foreign entities: two norms that are not held, the least wages approved for
each post, and the scale from Resolución 62/2026. -/
theorem staff_of_foreign_entities :
    cell.fire firstDay
      { week := .fortyFour, hourly := false, regime := .foreignEntityStaff } =
      ("foreign-entity-staff", .undetermined [staffGap2014]) ∧
    cell.fire beforeStaff
      { week := .fortyFour, hourly := false, regime := .foreignEntityStaff } =
      ("foreign-entity-staff", .undetermined [staffGap2014]) ∧
    cell.fire firstStaff
      { week := .fortyFour, hourly := false, regime := .foreignEntityStaff } =
      ("foreign-entity-staff", .undetermined [staffMinimums, postStaff]) ∧
    cell.fire lastStaff
      { week := .fortyFour, hourly := false, regime := .foreignEntityStaff } =
      ("foreign-entity-staff", .undetermined [staffMinimums, postStaff]) ∧
    cell.fire staffUnread
      { week := .fortyFour, hourly := false, regime := .foreignEntityStaff } =
      ("foreign-entity-staff", .undetermined [staffGap2021]) ∧
    cell.fire lastOldCode
      { week := .fortyFour, hourly := false, regime := .foreignEntityStaff } =
      ("foreign-entity-staff", .undetermined [staffGap2021]) ∧
    cell.fire newCode
      { week := .fortyFour, hourly := false, regime := .foreignEntityStaff } =
      ("foreign-entity-staff", .undetermined [staffGap2021]) ∧
    cell.fire beforeEntities
      { week := .fortyFour, hourly := false, regime := .foreignEntityStaff } =
      ("foreign-entity-staff", .undetermined [staffGap2021]) ∧
    cell.fire firstEntities
      { week := .partTime, hourly := true, regime := .foreignEntityStaff } =
      ("foreign-entity-staff", .undetermined [scaleGap2026, postNow, paidStaff]) := by
  and_intros <;> rfl

/-- The zone of Mariel until 30 September 2021: a gap, then the scale's wage for the post with a
foreign concessionaire and the general rule with the others. -/
theorem mariel_until_the_regime_of_2021 :
    cell.fire firstDay
      { week := .fortyFour, hourly := false, regime := .mariel } =
      ("mariel-zone", .undetermined [zoneGap]) ∧
    cell.fire lastEarlier
      { week := .partTime, hourly := true, regime := .marielForeign } =
      ("mariel-zone", .undetermined [zoneGap]) ∧
    (cell.fire december2020
      { week := .fortyFour, hourly := false, regime := .mariel }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 210000, currency := "CUP" }, per := .month } ∧
    (cell.fire december2020
      { week := .forty, hourly := false, regime := .mariel }).1 =
      "forty-hours" ∧
    (cell.fire beforeZone
      { week := .fortyFour, hourly := false, regime := .mariel }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 210000, currency := "CUP" }, per := .month } ∧
    cell.fire december2020
      { week := .fortyFour, hourly := false, regime := .marielForeign } =
      ("mariel-zone-foreign-company", .undetermined [postZone, paidZone]) ∧
    cell.fire lastScale
      { week := .fortyFour, hourly := false, regime := .marielForeign } =
      ("mariel-zone-foreign-company", .undetermined [postZone, paidZone]) ∧
    cell.fire noScale
      { week := .fortyFour, hourly := false, regime := .marielForeign } =
      ("mariel-zone-foreign-company", .undetermined [scaleGap2021, postZone, paidZone]) ∧
    cell.fire beforeZone
      { week := .fortyFour, hourly := false, regime := .marielForeign } =
      ("mariel-zone-foreign-company", .undetermined [scaleGap2021, postZone, paidZone]) := by
  and_intros <;> rfl

/-- From 1 October 2021 the minimum of the zone is 1.9 times that of the country: 3990 pesos a
month, and 6099 from 1 July 2026. -/
theorem mariel_at_1_9_times_the_minimum :
    (cell.fire firstZone
      { week := .fortyFour, hourly := false, regime := .mariel }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 399000, currency := "CUP" }, per := .month } ∧
    (cell.fire firstZone
      { week := .fortyFour, hourly := false, regime := .marielForeign }).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 399000, currency := "CUP" }, per := .month } ∧
    (cell.fire firstPenal
      { week := .fortyFour, hourly := false, regime := .mariel }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 399000, currency := "CUP" }, per := .month } ∧
    (cell.fire firstPrison
      { week := .fortyFour, hourly := false, regime := .mariel }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 399000, currency := "CUP" }, per := .month } ∧
    (cell.fire june2026
      { week := .fortyFour, hourly := true, regime := .marielForeign }).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 399000, currency := "CUP" }, per := .month } ∧
    (cell.fire july2026
      { week := .fortyFour, hourly := false, regime := .mariel }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 609900, currency := "CUP" }, per := .month } ∧
    (cell.fire firstScale2026
      { week := .fortyFour, hourly := false, regime := .marielForeign }).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 609900, currency := "CUP" }, per := .month } ∧
    (cell.fire firstInvestment
      { week := .fortyFour, hourly := false, regime := .mariel }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 609900, currency := "CUP" }, per := .month } ∧
    (cell.fire newCode
      { week := .fortyFour, hourly := false, regime := .mariel }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 609900, currency := "CUP" }, per := .month } ∧
    (cell.fire firstEntities
      { week := .fortyFour, hourly := false, regime := .mariel }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 609900, currency := "CUP" }, per := .month } := by
  and_intros <;> rfl

/-- The zone with another week or by an hourly rate: the points that the text leaves open. -/
theorem mariel_with_other_hours :
    cell.fire firstZone
      { week := .forty, hourly := false, regime := .mariel } =
      ("mariel-zone-forty-hours", .undetermined [zoneForty, scaleGap2021]) ∧
    cell.fire firstZone
      { week := .partTime, hourly := false, regime := .mariel } =
      ("mariel-zone-part-time", .undetermined [zoneShare]) ∧
    cell.fire july2026
      { week := .forty, hourly := false, regime := .mariel } =
      ("mariel-zone-forty-hours", .undetermined [zoneForty, scaleGap2026]) ∧
    cell.fire july2026
      { week := .assessed, hourly := false, regime := .mariel } =
      ("mariel-zone-part-time", .undetermined [zoneShare]) ∧
    cell.fire july2026
      { week := .partTime, hourly := true, regime := .mariel } =
      ("mariel-zone-hourly-rate", .undetermined [zoneHour]) ∧
    cell.fire newCode
      { week := .forty, hourly := false, regime := .mariel } =
      ("mariel-zone-forty-hours", .undetermined [zoneForty, scaleGap2026]) ∧
    cell.fire newCode
      { week := .partTime, hourly := false, regime := .mariel } =
      ("mariel-zone-part-time", .undetermined [zoneShare]) ∧
    cell.fire newCode
      { week := .fortyFour, hourly := true, regime := .mariel } =
      ("mariel-zone-hourly-rate", .undetermined [zoneHour]) ∧
    cell.fire newCode
      { week := .assessed, hourly := true, regime := .mariel } =
      ("mariel-zone-special-education", .undetermined [zoneAssessed]) := by
  and_intros <;> rfl

/-- Under Ley 189/2026, a foreign concessionaire of the zone has the floor of foreign investment
too. -/
theorem mariel_with_a_foreign_company_under_ley_189 :
    (cell.fire lastOldCode
      { week := .fortyFour, hourly := false, regime := .marielForeign }).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 609900, currency := "CUP" }, per := .month } ∧
    cell.fire newCode
      { week := .fortyFour, hourly := false, regime := .marielForeign } =
      ("mariel-zone-foreign-company", .undetermined [zoneForeign, scaleGap2026, post]) ∧
    (cell.fire firstEntities
      { week := .assessed, hourly := true, regime := .marielForeign }).1 =
      "mariel-zone-foreign-company" := by
  and_intros <;> rfl

/-- Prisoners who work: whether they have the minimum is a point for a person under each norm, and
the rules that complete Decreto-Ley 81/2023 are a gap. -/
theorem prisoners_in_each_period :
    cell.fire firstDay
      { week := .fortyFour, hourly := false, regime := .prisoner } =
      ("prisoner", .undetermined [prisonOpen1999]) ∧
    cell.fire beforePenal
      { week := .partTime, hourly := true, regime := .prisoner } =
      ("prisoner", .undetermined [prisonOpen1999]) ∧
    cell.fire firstPenal
      { week := .fortyFour, hourly := false, regime := .prisoner } =
      ("prisoner", .undetermined [prisonOpen2022]) ∧
    cell.fire beforePrison
      { week := .fortyFour, hourly := false, regime := .prisoner } =
      ("prisoner", .undetermined [prisonOpen2022]) ∧
    cell.fire firstPrison
      { week := .fortyFour, hourly := false, regime := .prisoner } =
      ("prisoner", .undetermined [prisonOpen2024, prisonGap]) ∧
    cell.fire lastOldCode
      { week := .forty, hourly := true, regime := .prisoner } =
      ("prisoner", .undetermined [prisonOpen2024, prisonGap]) ∧
    cell.fire newCode
      { week := .fortyFour, hourly := false, regime := .prisoner } =
      ("prisoner", .undetermined [prisonOpen2026, prisonGap]) ∧
    cell.fire firstEntities
      { week := .assessed, hourly := true, regime := .prisoner } =
      ("prisoner", .undetermined [prisonOpen2026, prisonGap]) := by
  and_intros <;> rfl

/-- Prisoners whom the ministry of the armed forces rules answer as the others until 16 March 2024,
and then wait for its norms. -/
theorem prisoners_of_the_armed_forces :
    (cell.fire firstDay
      { week := .fortyFour, hourly := false, regime := .armedForcesPrisoner }).1 =
      "prisoner" ∧
    cell.fire beforePrison
      { week := .fortyFour, hourly := false, regime := .armedForcesPrisoner } =
      ("prisoner", .undetermined [prisonOpen2022]) ∧
    cell.fire firstPrison
      { week := .fortyFour, hourly := false, regime := .armedForcesPrisoner } =
      ("armed-forces-prisoner", .undetermined [prisonForcesGap]) ∧
    cell.fire newCode
      { week := .fortyFour, hourly := false, regime := .armedForcesPrisoner } =
      ("armed-forces-prisoner", .undetermined [prisonForcesGap]) := by
  and_intros <;> rfl

/-- Seafarers with foreign shipowners: rules that the mirror does not hold, on every day. -/
theorem seafarers_in_each_period :
    cell.fire firstDay
      { week := .fortyFour, hourly := false, regime := .seafarer } =
      ("seafarer", .undetermined [seaGap2014]) ∧
    cell.fire beforeSea
      { week := .forty, hourly := true, regime := .seafarer } =
      ("seafarer", .undetermined [seaGap2014]) ∧
    cell.fire firstSea
      { week := .fortyFour, hourly := false, regime := .seafarer } =
      ("seafarer", .undetermined [seaGap]) ∧
    cell.fire lastOldCode
      { week := .fortyFour, hourly := false, regime := .seafarer } =
      ("seafarer", .undetermined [seaGap]) ∧
    cell.fire newCode
      { week := .forty, hourly := true, regime := .seafarer } =
      ("seafarer", .undetermined [seaGap]) := by
  and_intros <;> rfl

/-- Work abroad: the Code of 2013 applies, and Ley 189/2026 leaves the rights to specific norms. -/
theorem work_abroad_on_each_side_of_the_new_code :
    (cell.fire lastOldCode
      { week := .fortyFour, hourly := false, regime := .workingAbroad }).1 =
      "monthly-minimum" ∧
    cell.fire newCode
      { week := .fortyFour, hourly := false, regime := .workingAbroad } =
      ("working-abroad", .undetermined [abroadGap]) := by
  and_intros <;> rfl

/-- The norms on special classes change nothing for the standard worker. -/
theorem standard_worker_in_each_new_version :
    (cell.standard beforeFloor).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 22500, currency := "CUP" }, per := .month } ∧
    (cell.standard firstFloor).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 22500, currency := "CUP" }, per := .month } ∧
    (cell.standard firstStaff).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 22500, currency := "CUP" }, per := .month } ∧
    (cell.standard firstSupply).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 22500, currency := "CUP" }, per := .month } ∧
    (cell.standard beforeSea).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 22500, currency := "CUP" }, per := .month } ∧
    (cell.standard firstSea).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 22500, currency := "CUP" }, per := .month } ∧
    (cell.standard staffUnread).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 210000, currency := "CUP" }, per := .month } ∧
    (cell.standard noScale).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 210000, currency := "CUP" }, per := .month } ∧
    (cell.standard beforeZone).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 210000, currency := "CUP" }, per := .month } ∧
    (cell.standard firstZone).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 210000, currency := "CUP" }, per := .month } ∧
    (cell.standard firstPenal).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 210000, currency := "CUP" }, per := .month } ∧
    (cell.standard firstPrison).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 210000, currency := "CUP" }, per := .month } ∧
    (cell.standard beforeInvestment).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 321000, currency := "CUP" }, per := .month } ∧
    (cell.standard firstInvestment).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 321000, currency := "CUP" }, per := .month } ∧
    (cell.standard firstEntities).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 321000, currency := "CUP" }, per := .month } := by
  and_intros <;> rfl

/-- Nor do they for pay by an hourly rate. -/
theorem hourly_rate_in_each_new_version :
    (cell.fire firstLey118
      { week := .fortyFour, hourly := true, regime := .ordinary }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 118, currency := "CUP" }, per := .hour } ∧
    (cell.fire firstFloor
      { week := .fortyFour, hourly := true, regime := .ordinary }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 118, currency := "CUP" }, per := .hour } ∧
    (cell.fire firstStaff
      { week := .fortyFour, hourly := true, regime := .ordinary }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 118, currency := "CUP" }, per := .hour } ∧
    (cell.fire firstSupply
      { week := .fortyFour, hourly := true, regime := .ordinary }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 118, currency := "CUP" }, per := .hour } ∧
    (cell.fire firstBudgeted
      { week := .fortyFour, hourly := true, regime := .ordinary }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 118, currency := "CUP" }, per := .hour } ∧
    (cell.fire firstSea
      { week := .fortyFour, hourly := true, regime := .ordinary }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 118, currency := "CUP" }, per := .hour } ∧
    (cell.fire firstInvestment
      { week := .fortyFour, hourly := true, regime := .ordinary }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 1684, currency := "CUP" }, per := .hour } ∧
    (cell.fire firstEntities
      { week := .fortyFour, hourly := true, regime := .ordinary }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 1684, currency := "CUP" }, per := .hour } := by
  and_intros <;> rfl

/-- Nor for the budgeted units in 2020, or for graduates of special education from October 2026. -/
theorem budgeted_units_and_special_education_in_each_new_version :
    (cell.fire firstSea
      { week := .fortyFour, hourly := false, regime := .budgetedUnit }).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 40000, currency := "CUP" }, per := .month } ∧
    (cell.fire firstSea
      { week := .forty, hourly := false, regime := .budgetedUnit }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 36400, currency := "CUP" }, per := .month } ∧
    (cell.fire firstEntities
      { week := .assessed, hourly := false, regime := .ordinary }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 321000, currency := "CUP" }, per := .month } := by
  and_intros <;> rfl

/-- The two armed ministries, in each version: their own rules on wages are a gap. -/
theorem armed_institutions_in_each_version :
    cell.fire firstDay { week := .fortyFour, hourly := false, regime := .armedInstitutions } =
      ("armed-institutions", .undetermined [armedGap2014]) ∧
    cell.fire december2020 { week := .fortyFour, hourly := false, regime := .armedInstitutions } =
      ("armed-institutions", .undetermined [armedGap2014]) ∧
    cell.fire noScale { week := .fortyFour, hourly := false, regime := .armedInstitutions } =
      ("armed-institutions", .undetermined [armedGap2014]) ∧
    cell.fire july2026 { week := .fortyFour, hourly := false, regime := .armedInstitutions } =
      ("armed-institutions", .undetermined [armedGap2014]) ∧
    cell.fire newCode { week := .fortyFour, hourly := false, regime := .armedInstitutions } =
      ("armed-institutions", .undetermined [armedGap2026]) := by
  and_intros <;> rfl

/-- The hours and the form of pay change nothing for the two armed ministries: the conditions
exclude one another, so no answer is a conflict. -/
theorem armed_institutions_whatever_the_hours :
    (cell.fire lastEarlier { week := .partTime, hourly := true, regime := .armedInstitutions }).1 =
      "armed-institutions" ∧
    (cell.fire december2020 { week := .forty, hourly := true, regime := .armedInstitutions }).1 =
      "armed-institutions" ∧
    (cell.fire july2026 { week := .partTime, hourly := true, regime := .armedInstitutions }).1 =
      "armed-institutions" ∧
    (cell.fire july2026 { week := .forty, hourly := true, regime := .armedInstitutions }).1 =
      "armed-institutions" ∧
    (cell.fire newCode { week := .assessed, hourly := true, regime := .armedInstitutions }).1 =
      "armed-institutions" := by
  and_intros <;> rfl

/-- On 24 September 2026 the text does not settle whether the minimum reaches a foreigner who is
not a permanent resident. -/
theorem not_permanent_resident_on_the_last_day_of_ley_116 :
    cell.fire lastOldCode { week := .fortyFour, hourly := false, regime := .notPermanentResident } =
      ("not-permanent-resident", .undetermined [residentScope]) ∧
    humanPoints (cell.fire lastOldCode
      { week := .fortyFour, hourly := false, regime := .notPermanentResident }).2 =
      [residentScope] := by
  and_intros <;> rfl

/-- On 25 September 2026 a foreigner under one of the five classifications of the Code has the
minimum. -/
theorem not_permanent_resident_on_the_first_day_of_ley_189 :
    (cell.fire newCode { week := .fortyFour, hourly := false, regime := .notPermanentResident }).1 =
      "monthly-minimum" ∧
    (cell.fire newCode
      { week := .fortyFour, hourly := false, regime := .notPermanentResident }).2.value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- The same point in each earlier version. -/
theorem not_permanent_resident_in_each_earlier_version :
    cell.fire firstDay { week := .fortyFour, hourly := false, regime := .notPermanentResident } =
      ("not-permanent-resident", .undetermined [residentScope]) ∧
    cell.fire december2020
      { week := .fortyFour, hourly := false, regime := .notPermanentResident } =
      ("not-permanent-resident", .undetermined [residentScope]) ∧
    cell.fire noScale { week := .fortyFour, hourly := false, regime := .notPermanentResident } =
      ("not-permanent-resident", .undetermined [residentScope]) ∧
    cell.fire july2026 { week := .fortyFour, hourly := false, regime := .notPermanentResident } =
      ("not-permanent-resident", .undetermined [residentScope]) := by
  and_intros <;> rfl

/-- Until 24 September 2026 the hours and the form of pay change nothing for a foreigner who is not
a permanent resident, and no answer is a conflict. -/
theorem not_permanent_resident_whatever_the_hours :
    (cell.fire lastEarlier
      { week := .partTime, hourly := true, regime := .notPermanentResident }).1 =
      "not-permanent-resident" ∧
    (cell.fire december2020 { week := .forty, hourly := true, regime := .notPermanentResident }).1 =
      "not-permanent-resident" ∧
    (cell.fire noScale { week := .forty, hourly := false, regime := .notPermanentResident }).1 =
      "not-permanent-resident" ∧
    (cell.fire july2026 { week := .partTime, hourly := true, regime := .notPermanentResident }).1 =
      "not-permanent-resident" ∧
    (cell.fire lastOldCode { week := .forty, hourly := true, regime := .notPermanentResident }).1 =
      "not-permanent-resident" := by
  and_intros <;> rfl

/-- Under Ley 189/2026 the other exceptions reach a foreigner under one of the five classifications
as they reach any worker. -/
theorem not_permanent_resident_in_the_exceptions_of_ley_189 :
    (cell.fire newCode { week := .fortyFour, hourly := true, regime := .notPermanentResident }).1 =
      "hourly-rate" ∧
    (cell.fire newCode { week := .partTime, hourly := false, regime := .notPermanentResident }).1 =
      "part-time" ∧
    (cell.fire newCode { week := .forty, hourly := false, regime := .notPermanentResident }).1 =
      "forty-hours" ∧
    (cell.fire newCode { week := .assessed, hourly := false, regime := .notPermanentResident }).1 =
      "special-education" := by
  and_intros <;> rfl

/-- A foreigner under none of the five classifications is outside the Code of 2014 on its last day
and outside the one of 2026 from its first. -/
theorem unlisted_foreigner_on_each_side_of_the_new_code :
    cell.fire lastOldCode { week := .fortyFour, hourly := false, regime := .unlistedForeigner } =
      ("not-permanent-resident", .undetermined [residentScope]) ∧
    cell.fire newCode { week := .fortyFour, hourly := false, regime := .unlistedForeigner } =
      ("unlisted-foreigner", .undetermined [unlistedScope]) := by
  and_intros <;> rfl

/-- No other exception of the Code of 2026 reaches that foreigner, and no answer is a conflict. -/
theorem unlisted_foreigner_comes_first :
    cell.fire newCode { week := .partTime, hourly := true, regime := .unlistedForeigner } =
      ("unlisted-foreigner", .undetermined [unlistedScope]) ∧
    cell.fire newCode { week := .assessed, hourly := false, regime := .unlistedForeigner } =
      ("unlisted-foreigner", .undetermined [unlistedScope]) := by
  and_intros <;> rfl

/-- Such a post in foreign investment on each side of 28 June 2014: Ley 77/1995 and then Ley
118/2014 leave the labour rules of the post to the company. -/
theorem foreign_investment_post_from_the_first_day_of_ley_118 :
    cell.fire beforeLey118
      { week := .fortyFour, hourly := false, regime := .foreignInvestmentPost } =
      ("foreign-investment-post",
        .delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts1995]) ∧
    cell.fire firstLey118
      { week := .fortyFour, hourly := false, regime := .foreignInvestmentPost } =
      ("foreign-investment-post",
        .delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts2014]) := by
  and_intros <;> rfl

/-- The company sets those rules in each version until 24 September 2026, whatever the hours or the
form of pay. -/
theorem foreign_investment_post_in_each_version_of_ley_116 :
    (cell.fire firstLey118
      { week := .partTime, hourly := true, regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire lastEarlier
      { week := .partTime, hourly := true, regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire december2020
      { week := .partTime, hourly := true, regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire noScale
      { week := .partTime, hourly := true, regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire july2026
      { week := .partTime, hourly := true, regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    cell.fire lastOldCode
      { week := .forty, hourly := false, regime := .foreignInvestmentPost } =
      ("foreign-investment-post",
        .delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts2014]) := by
  and_intros <;> rfl

/-- From 25 September 2026 the floor of foreign investment reaches the holder of such a post. -/
theorem foreign_investment_post_on_the_first_day_of_ley_189 :
    cell.fire newCode
      { week := .fortyFour, hourly := false, regime := .foreignInvestmentPost } =
      ("foreign-investment", .undetermined [scaleGap2026, post, paidInvestment]) ∧
    cell.fire newCode
      { week := .partTime, hourly := true, regime := .foreignInvestmentPost } =
      ("foreign-investment", .undetermined [scaleGap2026, post, paidInvestment]) := by
  and_intros <;> rfl

/-- The other foreigners who are not permanent residents have the same two readings on each side of
28 June 2014 and of 1 July 2019. -/
theorem not_permanent_resident_on_each_side_of_ley_118 :
    cell.fire beforeLey118
      { week := .fortyFour, hourly := false, regime := .notPermanentResident } =
      ("not-permanent-resident", .undetermined [residentScope]) ∧
    cell.fire firstLey118
      { week := .fortyFour, hourly := false, regime := .notPermanentResident } =
      ("not-permanent-resident", .undetermined [residentScope]) ∧
    cell.fire beforeBudgeted
      { week := .fortyFour, hourly := false, regime := .notPermanentResident } =
      ("not-permanent-resident", .undetermined [residentScope]) ∧
    cell.fire firstBudgeted
      { week := .fortyFour, hourly := false, regime := .notPermanentResident } =
      ("not-permanent-resident", .undetermined [residentScope]) := by
  and_intros <;> rfl

/-- In a budgeted unit the scale of Resolución 25/2019 gives 400 pesos a month from 1 July 2019. The
day before, it is 225. -/
theorem budgeted_unit_from_july_2019 :
    (cell.fire beforeBudgeted
      { week := .fortyFour, hourly := false, regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 22500, currency := "CUP" }, per := .month } } ∧
    (cell.fire firstBudgeted
      { week := .fortyFour, hourly := false, regime := .budgetedUnit }).1 =
      "budgeted-unit" ∧
    (cell.fire firstBudgeted
      { week := .fortyFour, hourly := false, regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 40000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- With a full week of 40 hours the same group has 364 pesos. -/
theorem budgeted_unit_at_forty_hours :
    (cell.fire beforeBudgeted
      { week := .forty, hourly := false, regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 22500, currency := "CUP" }, per := .month } } ∧
    (cell.fire firstBudgeted
      { week := .forty, hourly := false, regime := .budgetedUnit }).1 =
      "budgeted-unit-forty-hours" ∧
    (cell.fire firstBudgeted
      { week := .forty, hourly := false, regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 36400, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- On 30 November 2020 those amounts still hold. From the next day the budgeted units have the
country's 2100 pesos, as every employer. -/
theorem budgeted_unit_in_december_2020 :
    (cell.fire lastEarlier
      { week := .fortyFour, hourly := false, regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 40000, currency := "CUP" }, per := .month } } ∧
    (cell.fire lastEarlier
      { week := .forty, hourly := false, regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 36400, currency := "CUP" }, per := .month } } ∧
    (cell.fire december2020
      { week := .fortyFour, hourly := false, regime := .budgetedUnit }).1 =
      "monthly-minimum" ∧
    (cell.fire december2020
      { week := .fortyFour, hourly := false, regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } } ∧
    cell.fire december2020
      { week := .forty, hourly := false, regime := .budgetedUnit } =
      ("forty-hours", .undetermined [forty2020]) := by
  and_intros <;> rfl

/-- Part-time work has a proportion of the monthly amount in a budgeted unit as elsewhere. -/
theorem part_time_in_a_budgeted_unit :
    cell.fire firstBudgeted
      { week := .partTime, hourly := false, regime := .budgetedUnit } =
      ("part-time", .undetermined [share2014]) ∧
    cell.fire firstBudgeted
      { week := .assessed, hourly := false, regime := .budgetedUnit } =
      ("part-time", .undetermined [share2014]) ∧
    cell.fire firstBudgeted
      { week := .partTime, hourly := false, regime := .ordinary } =
      ("part-time", .undetermined [share2014]) := by
  and_intros <;> rfl

/-- Outside the budgeted units the amount is 225 pesos on each side of 1 July 2019. -/
theorem standard_worker_around_july_2019 :
    (cell.standard beforeBudgeted).2.value? =
      some { rate := { amount := { minor := 22500, currency := "CUP" }, per := .month } } ∧
    (cell.standard firstBudgeted).1 = "monthly-minimum" ∧
    (cell.standard firstBudgeted).2.value? =
      some { rate := { amount := { minor := 22500, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- Under Ley 189/2026 the other exceptions reach a worker of a budgeted unit as they reach any
worker. -/
theorem budgeted_unit_in_the_exceptions_of_ley_189 :
    (cell.fire newCode
      { week := .fortyFour, hourly := false, regime := .budgetedUnit }).1 =
      "monthly-minimum" ∧
    (cell.fire newCode
      { week := .fortyFour, hourly := true, regime := .budgetedUnit }).1 =
      "hourly-rate" ∧
    (cell.fire newCode
      { week := .partTime, hourly := false, regime := .budgetedUnit }).1 =
      "part-time" ∧
    (cell.fire newCode
      { week := .forty, hourly := false, regime := .budgetedUnit }).1 =
      "budgeted-unit-forty-hours" ∧
    (cell.fire newCode
      { week := .assessed, hourly := false, regime := .budgetedUnit }).1 =
      "special-education" := by
  and_intros <;> rfl

/-- In the budgeted sector at 40 hours a week the scale is a gap from 1 to 27 July 2026. On 30 June
the worker is in the class of every employer. -/
theorem budgeted_forty_hours_in_july_2026 :
    cell.fire june2026 { week := .forty, hourly := false, regime := .budgetedUnit } =
      ("forty-hours", .undetermined [forty2021, scaleGap2021]) ∧
    cell.fire july2026 { week := .forty, hourly := false, regime := .budgetedUnit } =
      ("budgeted-unit-forty-hours", .undetermined [forty2021, scaleGapJuly2026]) ∧
    cell.fire beforeScale2026 { week := .forty, hourly := false, regime := .budgetedUnit } =
      ("budgeted-unit-forty-hours", .undetermined [forty2021, scaleGapJuly2026]) := by
  and_intros <;> rfl

/-- From 28 July 2026 the scale is held, and only the two readings are left, under both codes. -/
theorem budgeted_forty_hours_with_the_scale :
    cell.fire firstScale2026 { week := .forty, hourly := false, regime := .budgetedUnit } =
      ("budgeted-unit-forty-hours", .undetermined [fortyBudgeted2026]) ∧
    cell.fire lastOldCode { week := .forty, hourly := false, regime := .budgetedUnit } =
      ("budgeted-unit-forty-hours", .undetermined [fortyBudgeted2026]) ∧
    cell.fire newCode { week := .forty, hourly := false, regime := .budgetedUnit } =
      ("budgeted-unit-forty-hours", .undetermined [fortyBudgetedNow]) ∧
    cell.fire december2026 { week := .forty, hourly := false, regime := .budgetedUnit } =
      ("budgeted-unit-forty-hours", .undetermined [fortyBudgetedNow]) := by
  and_intros <;> rfl

/-- For the other employers the gap stays on each side of 28 July 2026. -/
theorem other_employers_around_the_scale_of_2026 :
    cell.fire beforeScale2026 { week := .forty, hourly := false, regime := .ordinary } =
      ("forty-hours", .undetermined [forty2021, scaleGap2026]) ∧
    cell.fire firstScale2026 { week := .forty, hourly := false, regime := .ordinary } =
      ("forty-hours", .undetermined [forty2021, scaleGap2026]) ∧
    cell.fire december2026 { week := .forty, hourly := false, regime := .ordinary } =
      ("forty-hours", .undetermined [fortyNow, scaleGap2026]) := by
  and_intros <;> rfl

/-- At 44 hours a week the budgeted sector has the country's 3210 pesos on each side of that day,
which is also what the scale gives its first group. -/
theorem budgeted_unit_around_the_scale_of_2026 :
    (cell.fire beforeScale2026
      { week := .fortyFour, hourly := false, regime := .budgetedUnit }).1 =
      "monthly-minimum" ∧
    (cell.fire beforeScale2026
      { week := .fortyFour, hourly := false, regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } ∧
    (cell.fire firstScale2026
      { week := .fortyFour, hourly := false, regime := .budgetedUnit }).1 =
      "monthly-minimum" ∧
    (cell.fire firstScale2026
      { week := .fortyFour, hourly := false, regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } } := by
  and_intros <;> rfl

/-- Paid by an hourly rate, a worker of the budgeted sector at 40 hours a week has the hourly
minimum, in each version. -/
theorem hourly_prevails_in_the_budgeted_sector :
    (cell.fire july2026 { week := .forty, hourly := true, regime := .budgetedUnit }).1 =
      "hourly-rate" ∧
    (cell.fire firstScale2026 { week := .forty, hourly := true, regime := .budgetedUnit }).1 =
      "hourly-rate" ∧
    (cell.fire firstScale2026
      { week := .forty, hourly := true, regime := .budgetedUnit }).2.value? =
      some { rate := { amount := { minor := 1684, currency := "CUP" }, per := .hour } } ∧
    (cell.fire newCode { week := .forty, hourly := true, regime := .budgetedUnit }).1 =
      "hourly-rate" := by
  and_intros <;> rfl

/-- The other exceptions of the version from 28 July 2026 answer as they did the day before. -/
theorem the_other_exceptions_from_28_july_2026 :
    cell.fire firstScale2026 { week := .partTime, hourly := false, regime := .ordinary } =
      ("part-time", .undetermined [share2014]) ∧
    cell.fire firstScale2026 { week := .partTime, hourly := false, regime := .budgetedUnit } =
      ("part-time", .undetermined [share2014]) ∧
    cell.fire firstScale2026
      { week := .fortyFour, hourly := false, regime := .armedInstitutions } =
      ("armed-institutions", .undetermined [armedGap2014]) ∧
    cell.fire firstScale2026
      { week := .forty, hourly := false, regime := .notPermanentResident } =
      ("not-permanent-resident", .undetermined [residentScope]) ∧
    (cell.fire firstScale2026
      { week := .partTime, hourly := true, regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.LaborMinimumWage
