import OWL.World.ES.Cells.LaborMinimumWage.Encoding

/-!
# Spain's minimum wage: the cases of review 158

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is article 27 of the Workers'
Statute of 2015 and the Real Decretos 126/2026 and 1013/2026, which fix the minimum wage for
2026 and for 2027, as the text mirror holds them. A figure is written in cents: 122100 is
1221 euros.
-/

namespace OWL.World.ES.Cells.LaborMinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- A worker whose salary is fixed by months, in neither of the decree's two classes. -/
def r158monthly : Local :=
  { byDays := false, shortContract := false, hourlyDomestic := false }

/-- A worker whose salary is fixed by days, in neither of the decree's two classes. -/
def r158daily : Local :=
  { byDays := true, shortContract := false, hourlyDomestic := false }

/-- A worker on a fixed-term contract of no more than 120 days with one company, whose salary
is fixed by days. -/
def r158short : Local :=
  { byDays := true, shortContract := true, hourlyDomestic := false }

/-- A worker on a fixed-term contract of no more than 120 days with one company, whose salary
is fixed by months. -/
def r158brief : Local :=
  { byDays := false, shortContract := true, hourlyDomestic := false }

/-- A domestic employee who works by the hour and lives out, with the salary not fixed by
days. -/
def r158domestic : Local :=
  { byDays := false, shortContract := false, hourlyDomestic := true }

/-- A domestic employee who works by the hour and lives out, with the salary fixed by days. -/
def r158helper : Local :=
  { byDays := true, shortContract := false, hourlyDomestic := true }

/-- Whether an answer says that no written rule sets a minimum wage. -/
def r158silent : Outcome Answer → Bool := fun o =>
  Same.same o (.noRule ["text mirror, ES at 9d06deb7375a, every snapshot: salario mínimo"] [])

/-- Whether an answer gives no figure and does not say that the law is silent: the form for a
day on which the decree in force is not in the mirror. -/
def r158open : Outcome Answer → Bool := fun o =>
  !o.isDetermined && !r158silent o

/-- Whether the cell gives a worker a rate on a day. -/
def r158is : Date → Local → Rate → Bool := fun d l r =>
  (cell.fire d l).2.value?.map (fun a => a.rate == r) == some true

/-- Whether the cell gives a worker a rate on a day, or no figure that day. -/
def r158unless : Date → Local → Rate → Bool := fun d l r =>
  !((cell.fire d l).2.value?.map (fun a => a.rate == r) == some false)

/-- Whether the cell gives a worker an amount on a day, for a day of work: the rate is not per
hour, week, month or year. -/
def r158floor : Date → Local → Money → Bool := fun d l m =>
  (cell.fire d l).2.value?.map (fun a => a.rate.amount == m && !(a.rate.per == .hour) &&
    !(a.rate.per == .week) && !(a.rate.per == .month) && !(a.rate.per == .year)) == some true

/-- Whether the answer to the standard question on a day is one of two rates, or the cell gives
no figure and does not say that the law is silent. -/
def r158either : Date → Rate → Rate → Bool := fun d r s =>
  !((cell.standard d).2.value?.map (fun a => a.rate == r || a.rate == s) == some false) &&
    !r158silent (cell.standard d).2

/-- Whether a worker of an age gets the rate of the standard worker on a day. -/
def r158age : Date → Nat → Bool := fun d n =>
  (cell.answer d { age := n }).value?.map (fun a => a.rate) ==
    (cell.answer d standardWorker).value?.map (fun a => a.rate)

/-- Real Decreto 126/2026, article 1: 1221 euros a month. -/
def r158month : Rate :=
  { amount := { minor := 122100, currency := "EUR" }, per := .month }

/-- Real Decreto 126/2026, article 1: 40.70 euros a day. -/
def r158day : Rate :=
  { amount := { minor := 4070, currency := "EUR" }, per := .day }

/-- Real Decreto 126/2026, article 4.2: 9.55 euros an hour. -/
def r158hour : Rate :=
  { amount := { minor := 955, currency := "EUR" }, per := .hour }

/-- Real Decreto 1013/2026, article 1: 1286 euros a month. -/
def r158later : Rate :=
  { amount := { minor := 128600, currency := "EUR" }, per := .month }

/-- Real Decreto 1013/2026, article 1: 42.87 euros a day. -/
def r158next : Rate :=
  { amount := { minor := 4287, currency := "EUR" }, per := .day }

/-- Real Decreto 1013/2026, article 4.2: 10.06 euros an hour. -/
def r158hourly : Rate :=
  { amount := { minor := 1006, currency := "EUR" }, per := .hour }

/-- The first day of the cell and of the Workers' Statute of 2015: 13 November 2015. -/
def r158first : Date := { year := 2015, month := 11, day := 13 }

/-- A day in June 2020. -/
def r158y2020 : Date := { year := 2020, month := 6, day := 1 }

/-- The last day of 2025. -/
def r158before : Date := { year := 2025, month := 12, day := 31 }

/-- The first day of 2026, before the Real Decreto 126/2026 was in force. -/
def r158jan : Date := { year := 2026, month := 1, day := 1 }

/-- The day the Real Decreto 126/2026 was published: 19 February 2026. -/
def r158eve : Date := { year := 2026, month := 2, day := 19 }

/-- The day the Real Decreto 126/2026 came into force: 20 February 2026. -/
def r158feb : Date := { year := 2026, month := 2, day := 20 }

/-- A day in June 2026. -/
def r158june : Date := { year := 2026, month := 6, day := 1 }

/-- The last day of 2026. -/
def r158last : Date := { year := 2026, month := 12, day := 31 }

/-- The day the Real Decreto 1013/2026 comes into force: 1 January 2027. -/
def r158y2027 : Date := { year := 2027, month := 1, day := 1 }

/-- A day in June 2027. -/
def r158mid : Date := { year := 2027, month := 6, day := 1 }

/-- The last day of 2027. -/
def r158end : Date := { year := 2027, month := 12, day := 31 }

/-- Article 27.1 of the Workers' Statute: «El Gobierno fijará, previa consulta con las
organizaciones sindicales y asociaciones empresariales más representativas, anualmente, el
salario mínimo interprofesional». The mirror holds no decree that fixes it for a year before
2026. On the first day of the cell the standard question gets no figure, and the cell does
not say that the law is silent. -/
theorem r158_no_figure_on_13_november_2015 :
    r158open (cell.standard r158first).2 = true := by
  and_intros <;> rfl

/-- The same on the last day of 2025: no figure, and no silence of the law. -/
theorem r158_no_figure_on_31_december_2025 :
    r158open (cell.standard r158before).2 = true := by
  and_intros <;> rfl

/-- A worker whose salary is fixed by days gets no figure in June 2020 either. -/
theorem r158_no_figure_for_a_salary_by_days_in_june_2020 :
    r158open (cell.fire r158y2020 r158daily).2 = true := by
  and_intros <;> rfl

/-- Nor does a worker on a fixed-term contract of no more than 120 days, on the last day of
2025. -/
theorem r158_no_figure_for_a_short_contract_on_31_december_2025 :
    r158open (cell.fire r158before r158short).2 = true := by
  and_intros <;> rfl

/-- Nor does a domestic employee who works by the hour, in June 2020. -/
theorem r158_no_figure_for_a_domestic_employee_in_june_2020 :
    r158open (cell.fire r158y2020 r158domestic).2 = true := by
  and_intros <;> rfl

/-- The third final provision of the Real Decreto 126/2026 brings it into force the day after
its publication, which the mirror dates 19 February 2026, and adds: «procediendo, en
consecuencia, el abono del salario mínimo fijado en este con efectos desde el 1 de enero de
2026». The decree in force on 1 January 2026 is not in the mirror. The case holds for the
monthly figure of 2026 and for no figure, and for nothing else. -/
theorem r158_nothing_but_the_figure_of_2026_on_1_january_2026 :
    r158unless r158jan r158monthly r158month = true := by
  and_intros <;> rfl

/-- The same on the day of publication, for a salary fixed by days: the daily figure of 2026, or
no figure. -/
theorem r158_nothing_but_the_figure_of_2026_on_19_february_2026 :
    r158unless r158eve r158daily r158day = true := by
  and_intros <;> rfl

/-- The transitional provision of the Real Decreto 126/2026 speaks of the amount «que estaba
vigente a la entrada en vigor de este real decreto»: there was one. On 1 January 2026 the
cell does not say that no written rule sets a minimum wage. -/
theorem r158_the_law_is_not_silent_on_1_january_2026 :
    r158silent (cell.standard r158jan).2 = false := by
  and_intros <;> rfl

/-- Article 1 of the Real Decreto 126/2026: the minimum wage «queda fijado en 40,70 euros/día»
or 1221 euros a month, «según el salario esté fijado por días o por meses». From the day the
decree came into force, a salary fixed by months has 1221 euros a month. -/
theorem r158_monthly_figure_from_20_february_2026 :
    r158is r158feb r158monthly r158month = true := by
  and_intros <;> rfl

/-- From the same day, a salary fixed by days has 40.70 euros a day. -/
theorem r158_daily_figure_from_20_february_2026 :
    r158is r158feb r158daily r158day = true := by
  and_intros <;> rfl

/-- The third final provision of the Real Decreto 126/2026: «surtirá efectos durante el período
comprendido entre el 1 de enero y el 31 de diciembre de 2026». On the last day of 2026 a
salary fixed by months still has 1221 euros a month. -/
theorem r158_monthly_figure_on_31_december_2026 :
    r158is r158last r158monthly r158month = true := by
  and_intros <;> rfl

/-- On the last day of 2026 a salary fixed by days still has 40.70 euros a day. -/
theorem r158_daily_figure_on_31_december_2026 :
    r158is r158last r158daily r158day = true := by
  and_intros <;> rfl

/-- Article 4.1 of the Real Decreto 126/2026, on workers with fixed-term contracts whose
services to one company do not exceed 120 days: «sin que la cuantía del salario profesional
pueda resultar inferior a 57,82 euros por jornada legal en la actividad». Article 4.3 calls
the figures of the article «cuantías del salario mínimo por días u horas». Such a worker has
57.82 euros for a day of work from 20 February 2026. The case does not say whether the cell
writes that day as a day or as a working day. -/
theorem r158_short_contract_floor_from_20_february_2026 :
    r158floor r158feb r158short { minor := 5782, currency := "EUR" } = true := by
  and_intros <;> rfl

/-- Article 4.1 does not turn on how the salary is fixed: the same floor where it is fixed by
months. -/
theorem r158_short_contract_floor_with_a_salary_by_months_in_june_2026 :
    r158floor r158june r158brief { minor := 5782, currency := "EUR" } = true := by
  and_intros <;> rfl

/-- The same floor on the last day of 2026. -/
theorem r158_short_contract_floor_on_31_december_2026 :
    r158floor r158last r158short { minor := 5782, currency := "EUR" } = true := by
  and_intros <;> rfl

/-- Article 4.2 of the Real Decreto 126/2026, on domestic employees who work by the hour and
live out: their minimum wage «será de 9,55 euros por hora efectivamente trabajada». From 20
February 2026 it is 9.55 euros an hour. -/
theorem r158_domestic_hourly_figure_from_20_february_2026 :
    r158is r158feb r158domestic r158hour = true := by
  and_intros <;> rfl

/-- The same on the last day of 2026, whichever way the cell is told that the salary is fixed. -/
theorem r158_domestic_hourly_figure_on_31_december_2026 :
    r158is r158last r158helper r158hour = true := by
  and_intros <;> rfl

/-- The standard worker is aged 30, and the question says nothing on whether the salary is fixed
by days or by months. In June 2026 the answer is one of the two figures of article 1, or the
cell gives no figure for want of that fact; it is no third figure, and not silence. -/
theorem r158_standard_question_in_june_2026 :
    r158either r158june r158month r158day = true := by
  and_intros <;> rfl

/-- Article 1 of the Real Decreto 126/2026 fixes the minimum wage «sin distinción de sexo ni
edad de las personas trabajadoras». Workers aged 18 and 64 get what the standard worker
gets. -/
theorem r158_age_makes_no_difference_in_june_2026 :
    (r158age r158june 18 && r158age r158june 64) = true := by
  and_intros <;> rfl

/-- Article 1 of the Real Decreto 1013/2026: the minimum wage «queda fijado para 2027 en 42,87
euros/día» or 1286 euros a month. Its third final provision: «entrará en vigor el 1 de enero
de 2027 y surtirá efectos durante el período comprendido entre el 1 de enero y el 31 de
diciembre de 2027». From 1 January 2027 a salary fixed by months has 1286 euros a month. -/
theorem r158_monthly_figure_from_1_january_2027 :
    r158is r158y2027 r158monthly r158later = true := by
  and_intros <;> rfl

/-- From 1 January 2027 a salary fixed by days has 42.87 euros a day. -/
theorem r158_daily_figure_from_1_january_2027 :
    r158is r158y2027 r158daily r158next = true := by
  and_intros <;> rfl

/-- On the last day of 2027 a salary fixed by months has 1286 euros a month. -/
theorem r158_monthly_figure_on_31_december_2027 :
    r158is r158end r158monthly r158later = true := by
  and_intros <;> rfl

/-- On the last day of 2027 a salary fixed by days has 42.87 euros a day. -/
theorem r158_daily_figure_on_31_december_2027 :
    r158is r158end r158daily r158next = true := by
  and_intros <;> rfl

/-- Article 4.1 of the Real Decreto 1013/2026: «sin que la cuantía del salario profesional para
2027 pueda resultar inferior a 60,88 euros por jornada legal en la actividad». A worker on a
fixed-term contract of no more than 120 days has 60.88 euros for a day of work from 1
January 2027. -/
theorem r158_short_contract_floor_from_1_january_2027 :
    r158floor r158y2027 r158short { minor := 6088, currency := "EUR" } = true := by
  and_intros <;> rfl

/-- The same floor on the last day of 2027, where the salary is fixed by months. -/
theorem r158_short_contract_floor_with_a_salary_by_months_on_31_december_2027 :
    r158floor r158end r158brief { minor := 6088, currency := "EUR" } = true := by
  and_intros <;> rfl

/-- Article 4.2 of the Real Decreto 1013/2026: the minimum wage of domestic employees who work
by the hour «será para 2027 de 10,06 euros por hora efectivamente trabajada». -/
theorem r158_domestic_hourly_figure_from_1_january_2027 :
    r158is r158y2027 r158domestic r158hourly = true := by
  and_intros <;> rfl

/-- The same on the last day of 2027, whichever way the cell is told that the salary is fixed. -/
theorem r158_domestic_hourly_figure_on_31_december_2027 :
    r158is r158end r158helper r158hourly = true := by
  and_intros <;> rfl

/-- In June 2027 the answer to the standard question is one of the two figures of article 1 of
the Real Decreto 1013/2026, or the cell gives no figure for want of how the salary is fixed. -/
theorem r158_standard_question_in_june_2027 :
    r158either r158mid r158later r158next = true := by
  and_intros <;> rfl

/-- Article 1 of the Real Decreto 1013/2026 keeps the words «sin distinción de sexo ni edad de
las personas trabajadoras». -/
theorem r158_age_makes_no_difference_in_june_2027 :
    (r158age r158mid 18 && r158age r158mid 64) = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.LaborMinimumWage
