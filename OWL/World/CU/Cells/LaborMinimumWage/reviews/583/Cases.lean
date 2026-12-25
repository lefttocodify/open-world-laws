import OWL.World.CU.Cells.LaborMinimumWage.Encoding

/-!
# Cuba's minimum wage: the cases of review 583

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.LaborMinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- A full week of 44 hours under the common regime. -/
def r583full : Local :=
  { week := .fortyFour, hourly := false, regime := .ordinary }

/-- A budgeted unit, 44 hours. -/
def r583budget44 : Local :=
  { week := .fortyFour, hourly := false, regime := .budgetedUnit }

/-- A budgeted unit, 40 hours. -/
def r583budget40 : Local :=
  { week := .forty, hourly := false, regime := .budgetedUnit }

/-- Paid by an hourly rate. -/
def r583hourly : Local :=
  { week := .fortyFour, hourly := true, regime := .ordinary }

/-- A shorter day that the parties agreed. -/
def r583part : Local :=
  { week := .partTime, hourly := false, regime := .ordinary }

/-- A shorter day that a medical commission ordered. -/
def r583assessed : Local :=
  { week := .assessed, hourly := false, regime := .ordinary }

/-- The armed forces and the Interior Ministry. -/
def r583armed : Local :=
  { week := .fortyFour, hourly := false, regime := .armedInstitutions }

/-- A person deprived of liberty. -/
def r583prisoner : Local :=
  { week := .fortyFour, hourly := false, regime := .prisoner }

/-- A seafarer on a ship of a foreign owner. -/
def r583sea : Local :=
  { week := .fortyFour, hourly := false, regime := .seafarer }

/-- Work in a form of foreign investment. -/
def r583invest : Local :=
  { week := .fortyFour, hourly := false, regime := .foreignInvestment }

/-- A foreigner who is not a permanent resident. -/
def r583foreign : Local :=
  { week := .fortyFour, hourly := false, regime := .notPermanentResident }

/-- A foreigner whom the Code does not list. -/
def r583unlisted : Local :=
  { week := .fortyFour, hourly := false, regime := .unlistedForeigner }

/-- Ley 116/2013 is the first text read, from 18 June 2014. -/
theorem r583_day_before_coverage :
    (cell.standard { year := 2014, month := 6, day := 17 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Ley 116, articles 110 and 113: a minimum is owed and the Council of Ministers sets it; no text
held states its figure then. -/
theorem r583_first_day_no_figure :
    (cell.standard { year := 2014, month := 6, day := 18 }).2.isDetermined = false ∧
    (cell.standard { year := 2014, month := 6, day := 18 }).2.stops.any
        (fun b => b.isOpen) = true := by
  and_intros <;> rfl

/-- The same in January 2019: the resolution of 2005 is not held. -/
theorem r583_2019_no_figure :
    (cell.standard { year := 2019, month := 1, day := 1 }).2.isDetermined = false ∧
    (cell.standard { year := 2019, month := 1, day := 1 }).2.stops.any
        (fun b => b.isOpen) = true := by
  and_intros <;> rfl

/-- Resolución 29/2020, item Primero: 2100 pesos a month. -/
theorem r583_standard_2021 :
    (cell.standard { year := 2021, month := 1, day := 1 }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 210000, currency := "CUP" }, per := .month } := by
  and_intros <;> rfl

/-- The same on the last day before Resolución 14/2026. -/
theorem r583_standard_last_day_of_2100 :
    (cell.standard { year := 2026, month := 6, day := 30 }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 210000, currency := "CUP" }, per := .month } := by
  and_intros <;> rfl

/-- Resolución 14/2026, item Primero: 3210 pesos a month from 1 July 2026. -/
theorem r583_standard_first_day_of_3210 :
    (cell.standard { year := 2026, month := 7, day := 1 }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 321000, currency := "CUP" }, per := .month } := by
  and_intros <;> rfl

/-- The same in December 2026, under Ley 189. -/
theorem r583_standard_today :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map (fun a => a.rate) =
      some { amount := { minor := 321000, currency := "CUP" }, per := .month } := by
  and_intros <;> rfl

/-- Resolución 25/2019, group I of the budgeted scale, 44 hours; Decreto 326, article 126 c). -/
theorem r583_budgeted_44_2020 :
    (cell.fire { year := 2020, month := 1, day := 1 } r583budget44).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 40000, currency := "CUP" }, per := .month } := by
  and_intros <;> rfl

/-- The same scale, 40 hours. -/
theorem r583_budgeted_40_2020 :
    (cell.fire { year := 2020, month := 1, day := 1 } r583budget40).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 36400, currency := "CUP" }, per := .month } := by
  and_intros <;> rfl

/-- Resolución 15/2026, group I for 44 hours is the figure of Resolución 14/2026. -/
theorem r583_budgeted_44_2026 :
    (cell.fire { year := 2026, month := 7, day := 1 } r583budget44).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 321000, currency := "CUP" }, per := .month } := by
  and_intros <;> rfl

/-- Resolución 14/2026, item Segundo: 16.84 pesos an hour. -/
theorem r583_hourly_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } r583hourly).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 1684, currency := "CUP" }, per := .hour } := by
  and_intros <;> rfl

/-- Ley 116, article 110: in proportion to the time worked, which is not given. -/
theorem r583_part_time_2022 :
    (cell.fire { year := 2022, month := 1, day := 1 } r583part).2.isDetermined = false := by
  and_intros <;> rfl

/-- Ley 189, articles 55.2 and 248.3: the same. -/
theorem r583_part_time_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } r583part).2.isDetermined = false := by
  and_intros <;> rfl

/-- Decreto 326, article 14: pay by the hours worked, with no floor. -/
theorem r583_assessed_2022 :
    (cell.fire { year := 2022, month := 1, day := 1 } r583assessed).2.isDetermined = false := by
  and_intros <;> rfl

/-- Ley 189, article 35.2: at least the equivalent of the minimum wage is guaranteed. -/
theorem r583_assessed_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } r583assessed).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 321000, currency := "CUP" }, per := .month } := by
  and_intros <;> rfl

/-- Ley 116, fourth final provision: the two ministries set their own pay rules. -/
theorem r583_armed_2022 :
    (cell.fire { year := 2022, month := 1, day := 1 } r583armed).2.isDetermined = false := by
  and_intros <;> rfl

/-- Ley 189, tenth special provision: the same. -/
theorem r583_armed_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } r583armed).2.isDetermined = false := by
  and_intros <;> rfl

/-- Ley 189, article 447: a specific rule, not held, sets the conditions of pay. -/
theorem r583_prisoner_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } r583prisoner).2.isDetermined = false := by
  and_intros <;> rfl

/-- Ley 189, article 449: a special relation under specific rules, not held. -/
theorem r583_seafarer_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } r583sea).2.isDetermined = false := by
  and_intros <;> rfl

/-- Ley 116, article 8: the Code applies in foreign investment. -/
theorem r583_foreign_investment_2022 :
    (cell.fire { year := 2022, month := 1, day := 1 } r583invest).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 210000, currency := "CUP" }, per := .month } := by
  and_intros <;> rfl

/-- Ley 189, article 3.2: the Code applies to foreigners of the classifications it lists. -/
theorem r583_listed_foreigner_2026 :
    (cell.fire { year := 2026, month := 9, day := 25 } r583foreign).2.value?.map
        (fun a => a.rate) =
      some { amount := { minor := 321000, currency := "CUP" }, per := .month } := by
  and_intros <;> rfl

/-- Ley 189, article 3.2 does not list this person. -/
theorem r583_unlisted_foreigner_2026 :
    (cell.fire { year := 2026, month := 12, day := 24 } r583unlisted).2.isDetermined = false := by
  and_intros <;> rfl

end OWL.World.CU.Cells.LaborMinimumWage
