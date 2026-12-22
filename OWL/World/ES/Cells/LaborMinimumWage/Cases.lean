import OWL.World.ES.Cells.LaborMinimumWage.Encoding

/-!
# Spain's minimum wage: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.LaborMinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- A day in June 2026. -/
def june2026 : Date := { year := 2026, month := 6, day := 1 }

/-- A day in June 2027. -/
def june2027 : Date := { year := 2027, month := 6, day := 1 }

/-- The standard question in 2026: 1 221 euros a month, under article 1 of Real Decreto
126/2026. -/
theorem standard_worker_in_2026 :
    (cell.standard june2026).1 = "by-months" ∧
    (cell.answer june2026 standardWorker).value? =
      some { rate := { amount := { minor := 122100, currency := "EUR" }, per := .month } } := by
  and_intros <;> rfl

/-- The standard question in 2027: 1 286 euros a month, under article 1 of Real Decreto
1013/2026. -/
theorem standard_worker_in_2027 :
    (cell.standard june2027).1 = "by-months" ∧
    (cell.answer june2027 standardWorker).value? =
      some { rate := { amount := { minor := 128600, currency := "EUR" }, per := .month } } := by
  and_intros <;> rfl

/-- Article 1 sets the figure without distinction of age: a worker of 17 gets the standard
worker's answer. -/
theorem no_distinction_of_age :
    cell.answer june2026 { age := 17 } = cell.answer june2026 standardWorker ∧
    cell.answer june2027 { age := 17 } = cell.answer june2027 standardWorker := by
  and_intros <;> rfl

/-- The first day the cell covers: the decrees then in force are a gap, and the branch cites
article 27.1. -/
theorem first_day_is_a_gap :
    (cell.standard { year := 2015, month := 11, day := 13 }).1 = "earlier-decrees" ∧
    (cell.standard { year := 2015, month := 11, day := 13 }).2.stops = [earlier] := by
  and_intros <;> rfl

/-- The day before the first day is outside the cell's coverage. -/
theorem day_before_coverage :
    (cell.standard { year := 2015, month := 11, day := 12 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The last day before Real Decreto 126/2026 is still a gap, which leaves the answer partial. -/
theorem gap_until_19_february_2026 :
    (cell.standard { year := 2026, month := 2, day := 19 }).1 = "earlier-decrees" ∧
    (cell.standard { year := 2026, month := 2, day := 19 }).2.stops = [earlier] ∧
    isPartial (cell.standard { year := 2026, month := 2, day := 19 }).2 = true := by
  and_intros <;> rfl

/-- Real Decreto 126/2026 gives the figure from 20 February 2026, the day the mirror dates it. -/
theorem decree_of_2026_from_20_february :
    (cell.standard { year := 2026, month := 2, day := 20 }).1 = "by-months" ∧
    (cell.standard { year := 2026, month := 2, day := 20 }).2 =
      .determined { rate := { amount := { minor := 122100, currency := "EUR" }, per := .month } }
        [rate2026] := by
  and_intros <;> rfl

/-- The figure of 2026 holds to 31 December 2026, the end of the decree's effects. -/
theorem decree_of_2026_to_31_december :
    (cell.standard { year := 2026, month := 12, day := 31 }).2.value? =
      some { rate := { amount := { minor := 122100, currency := "EUR" }, per := .month } } := by
  and_intros <;> rfl

/-- Real Decreto 1013/2026 gives the figure of 2027 from 1 January 2027. -/
theorem decree_of_2027_from_1_january :
    (cell.standard { year := 2027, month := 1, day := 1 }).1 = "by-months" ∧
    (cell.standard { year := 2027, month := 1, day := 1 }).2 =
      .determined { rate := { amount := { minor := 128600, currency := "EUR" }, per := .month } }
        [rate2027] := by
  and_intros <;> rfl

/-- The figure of 2027 holds to 31 December 2027, the end of the decree's effects. -/
theorem decree_of_2027_to_31_december :
    (cell.standard { year := 2027, month := 12, day := 31 }).2.value? =
      some { rate := { amount := { minor := 128600, currency := "EUR" }, per := .month } } := by
  and_intros <;> rfl

/-- From 1 January 2028 no decree in the mirror fixes the figure, and article 27.1 leaves it to
the Government. -/
theorem left_to_the_government_from_2028 :
    (cell.standard { year := 2028, month := 1, day := 1 }).1 = "left-to-government" ∧
    (cell.standard { year := 2028, month := 1, day := 1 }).2 =
      .delegated (.body .cabinet) [fixes2023] := by
  and_intros <;> rfl

/-- A salary fixed by days in 2026: 40,70 euros a day. -/
theorem by_days_in_2026 :
    (cell.fire june2026 { byDays := true, shortContract := false, hourlyDomestic := false }).1 =
      "by-days" ∧
    (cell.fire june2026
      { byDays := true, shortContract := false, hourlyDomestic := false }).2.value? =
      some { rate := { amount := { minor := 4070, currency := "EUR" }, per := .day } } := by
  and_intros <;> rfl

/-- A salary fixed by days in 2027: 42,87 euros a day. -/
theorem by_days_in_2027 :
    (cell.fire june2027 { byDays := true, shortContract := false, hourlyDomestic := false }).1 =
      "by-days" ∧
    (cell.fire june2027
      { byDays := true, shortContract := false, hourlyDomestic := false }).2.value? =
      some { rate := { amount := { minor := 4287, currency := "EUR" }, per := .day } } := by
  and_intros <;> rfl

/-- A fixed-term contract of no more than 120 days with one company in 2026: 57,82 euros per
legal working day. -/
theorem short_contract_in_2026 :
    (cell.fire june2026 { byDays := false, shortContract := true, hourlyDomestic := false }).1 =
      "short-contract" ∧
    (cell.fire june2026
      { byDays := false, shortContract := true, hourlyDomestic := false }).2.value? =
      some { rate := { amount := { minor := 5782, currency := "EUR" }, per := .day } } := by
  and_intros <;> rfl

/-- A fixed-term contract of no more than 120 days with one company in 2027: 60,88 euros per
legal working day. -/
theorem short_contract_in_2027 :
    (cell.fire june2027 { byDays := false, shortContract := true, hourlyDomestic := false }).1 =
      "short-contract" ∧
    (cell.fire june2027
      { byDays := false, shortContract := true, hourlyDomestic := false }).2.value? =
      some { rate := { amount := { minor := 6088, currency := "EUR" }, per := .day } } := by
  and_intros <;> rfl

/-- A short contract paid by days: article 4.1 gives it the article 1 figure together with its
own parts, so its figure fires, in both years. -/
theorem short_contract_prevails_over_by_days :
    (cell.fire june2026 { byDays := true, shortContract := true, hourlyDomestic := false }).1 =
      "short-contract" ∧
    (cell.fire june2027 { byDays := true, shortContract := true, hourlyDomestic := false }).1 =
      "short-contract" := by
  and_intros <;> rfl

/-- A domestic employee who works by the hour and lives out, in 2026: 9,55 euros an hour. -/
theorem hourly_domestic_in_2026 :
    (cell.fire june2026 { byDays := false, shortContract := false, hourlyDomestic := true }).1 =
      "hourly-domestic" ∧
    (cell.fire june2026
      { byDays := false, shortContract := false, hourlyDomestic := true }).2.value? =
      some { rate := { amount := { minor := 955, currency := "EUR" }, per := .hour } } := by
  and_intros <;> rfl

/-- A domestic employee who works by the hour and lives out, in 2027: 10,06 euros an hour. -/
theorem hourly_domestic_in_2027 :
    (cell.fire june2027 { byDays := false, shortContract := false, hourlyDomestic := true }).1 =
      "hourly-domestic" ∧
    (cell.fire june2027
      { byDays := false, shortContract := false, hourlyDomestic := true }).2.value? =
      some { rate := { amount := { minor := 1006, currency := "EUR" }, per := .hour } } := by
  and_intros <;> rfl

/-- A domestic employee who works by the hour and lives out, with a salary fixed by days, on the
last day of 2026: article 4.2 fixes that class's hourly minimum with no condition on how the salary
is fixed, so its figure fires, 9,55 euros an hour. -/
theorem hourly_domestic_prevails_over_by_days_in_2026 :
    (cell.fire { year := 2026, month := 12, day := 31 }
      { byDays := true, shortContract := false, hourlyDomestic := true }).1 = "hourly-domestic" ∧
    (cell.fire { year := 2026, month := 12, day := 31 }
      { byDays := true, shortContract := false, hourlyDomestic := true }).2.value? =
      some { rate := { amount := { minor := 955, currency := "EUR" }, per := .hour } } := by
  and_intros <;> rfl

/-- The same worker on the last day of 2027: the hourly figure of article 4.2 fires, 10,06 euros
an hour. -/
theorem hourly_domestic_prevails_over_by_days_in_2027 :
    (cell.fire { year := 2027, month := 12, day := 31 }
      { byDays := true, shortContract := false, hourlyDomestic := true }).1 = "hourly-domestic" ∧
    (cell.fire { year := 2027, month := 12, day := 31 }
      { byDays := true, shortContract := false, hourlyDomestic := true }).2.value? =
      some { rate := { amount := { minor := 1006, currency := "EUR" }, per := .hour } } := by
  and_intros <;> rfl

/-- A domestic employee by the hour on a short contract: article 4 does not say which figure
prevails, so the answer is Core's conflict gap. -/
theorem short_domestic_is_a_conflict :
    (cell.fire june2026 { byDays := false, shortContract := true, hourlyDomestic := true }).1 =
      "conflict" ∧
    isPartial
      (cell.fire june2026 { byDays := false, shortContract := true, hourlyDomestic := true }).2 =
      true := by
  and_intros <;> rfl

/-- From 2028 every worker's figure is left to the Government, a class of article 4 too. -/
theorem every_class_left_to_the_government_from_2028 :
    (cell.fire { year := 2030, month := 6, day := 1 }
      { byDays := true, shortContract := true, hourlyDomestic := true }).2 =
      .delegated (.body .cabinet) [fixes2023] := by
  and_intros <;> rfl

end OWL.World.ES.Cells.LaborMinimumWage
