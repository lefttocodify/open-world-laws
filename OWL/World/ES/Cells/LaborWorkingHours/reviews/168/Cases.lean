import OWL.World.ES.Cells.LaborWorkingHours.Encoding

/-!
# Spain's working hours: the cases of review 168

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is articles 6, 34, 35 and 36 of
the Workers' Statute of 2015, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.LaborWorkingHours

open OWL OWL.Topics.Labor.WorkingHours.V1

/-- Article 34.1: forty hours a week. -/
def r168forty : TimeRate :=
  { amount := { count := 40, unit := .hour }, per := .week }

/-- Article 34.3: nine ordinary hours a day. -/
def r168nine : TimeRate :=
  { amount := { count := 9, unit := .hour }, per := .day }

/-- Articles 34.3 and 36.1: eight hours a day. -/
def r168eight : TimeRate :=
  { amount := { count := 8, unit := .hour }, per := .day }

/-- A worker aged 30 who is no night worker. -/
def r168adult : Local :=
  { age := 30, nightWorker := false, relation := .common, sector := .usual, measure := .regular
    emergency := false }

/-- A worker aged 17 who is no night worker. -/
def r168minor : Local :=
  { age := 17, nightWorker := false, relation := .common, sector := .usual, measure := .regular
    emergency := false }

/-- A worker aged 16 who is no night worker. -/
def r168young : Local :=
  { age := 16, nightWorker := false, relation := .common, sector := .usual, measure := .regular
    emergency := false }

/-- A night worker aged 30. -/
def r168night : Local :=
  { age := 30, nightWorker := true, relation := .common, sector := .usual, measure := .regular
    emergency := false }

/-- Whether a statement holds for the answer that a worker gets on a day. -/
def r168on : Date → Local → (Answer → Bool) → Bool := fun d l p =>
  (cell.fire d l).2.value?.map p == some true

/-- Whether an outcome is a list of limits that has a given limit. -/
def r168has : TimeRate → Outcome (List TimeRate) → Bool := fun r o =>
  o.value?.map (fun l => l.any (Same.same r)) == some true

/-- Whether an outcome, where it is a list of limits, has none but two given limits. -/
def r168only : TimeRate → TimeRate → Outcome (List TimeRate) → Bool := fun r s o =>
  !(o.value?.map (fun l => l.all (fun t => Same.same t r || Same.same t s)) == some false)

/-- Whether an outcome is something else than a list made of two given limits or of one of
them. -/
def r168more : TimeRate → TimeRate → Outcome (List TimeRate) → Bool := fun r s o =>
  !(o.value?.map (fun l => l.all (fun t => Same.same t r || Same.same t s)) == some true)

/-- Whether an outcome, where it is a list of limits, lacks a given limit. -/
def r168lacks : TimeRate → Outcome (List TimeRate) → Bool := fun r o =>
  !(o.value?.map (fun l => l.any (Same.same r)) == some true)

/-- Whether a worker of an age, five days a week, gets the answer of the standard worker on a
day. -/
def r168same : Date → Nat → Bool := fun d n =>
  Same.same (cell.answer d { age := n, daysPerWeek := 5 }) (cell.answer d standardWorker)

/-- Whether the standard worker gets the same answer on two days. -/
def r168kept : Date → Date → Bool := fun d e =>
  Same.same (cell.standard d).2 (cell.standard e).2

/-- The day before the Workers' Statute of 2015 came into force: 12 November 2015. -/
def r168eve : Date := { year := 2015, month := 11, day := 12 }

/-- The first day of the Workers' Statute of 2015: 13 November 2015. -/
def r168first : Date := { year := 2015, month := 11, day := 13 }

/-- The day of the second wording of article 34: 8 March 2019. -/
def r168y2019 : Date := { year := 2019, month := 3, day := 8 }

/-- The day of the third wording of article 34: 13 March 2019. -/
def r168record : Date := { year := 2019, month := 3, day := 13 }

/-- The day of the fourth wording of article 34: 30 June 2023. -/
def r168y2023 : Date := { year := 2023, month := 6, day := 30 }

/-- The day of the fifth wording of article 34: 26 November 2026. -/
def r168y2026 : Date := { year := 2026, month := 11, day := 26 }

/-- The last day of 2026. -/
def r168last : Date := { year := 2026, month := 12, day := 31 }

/-- The mirror dates the first wording of the Workers' Statute of 2015 on 13 November 2015, and
the cell covers from that day. The day before is outside it. -/
theorem r168_day_before_the_statute_is_outside :
    (cell.standard r168eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The first day is inside the cell. -/
theorem r168_first_day_of_the_statute_is_inside :
    ((cell.standard r168first).1 == "outside-coverage") = false := by
  and_intros <;> rfl

/-- Article 34.1 of the Workers' Statute: «La duración máxima de la jornada ordinaria de trabajo
será de cuarenta horas semanales de trabajo efectivo de promedio en cómputo anual.» The
normal working time of the standard worker has forty hours a week. -/
theorem r168_normal_time_is_forty_hours_a_week_on_the_first_day :
    r168on r168first r168adult (fun a => r168has r168forty a.normal) = true := by
  and_intros <;> rfl

/-- Article 34.3: «El número de horas ordinarias de trabajo efectivo no podrá ser superior a
nueve diarias», unless an agreement distributes the daily time otherwise. The normal working
time has forty hours a week and, if the cell lists it, nine hours a day, and no other limit. -/
theorem r168_normal_time_has_no_other_limit_on_the_first_day :
    r168on r168first r168adult (fun a => r168only r168forty r168nine a.normal) = true := by
  and_intros <;> rfl

/-- Article 35.1: «Tendrán la consideración de horas extraordinarias aquellas horas de trabajo
que se realicen sobre la duración máxima de la jornada ordinaria de trabajo, fijada de
acuerdo con el artículo anterior.» Overtime starts beyond forty hours a week. -/
theorem r168_overtime_starts_beyond_forty_hours_a_week_on_the_first_day :
    r168on r168first r168adult (fun a => r168has r168forty a.overtime) = true := by
  and_intros <;> rfl

/-- The start of overtime has forty hours a week and, if the cell lists it, the nine ordinary
hours a day, and nothing else. -/
theorem r168_overtime_has_no_other_start_on_the_first_day :
    r168on r168first r168adult (fun a => r168only r168forty r168nine a.overtime) = true := by
  and_intros <;> rfl

/-- Article 35.2: «El número de horas extraordinarias no podrá ser superior a ochenta al año».
The standard worker may work overtime, so the most that worker may work is not the forty
hours a week and the nine hours a day of ordinary time alone. The case does not say what the
maximum is. -/
theorem r168_maximum_is_more_than_the_ordinary_limits_on_the_first_day :
    r168on r168first r168adult (fun a => r168more r168forty r168nine a.maximum) = true := by
  and_intros <;> rfl

/-- The eight hours a day of articles 34.3 and 36.1 are for workers under 18 and for night
workers. The maximum of the standard worker, where the cell lists it, has no eight hours a
day. -/
theorem r168_maximum_of_an_adult_by_day_has_no_eight_hours_on_the_first_day :
    r168on r168first r168adult (fun a => r168lacks r168eight a.maximum) = true := by
  and_intros <;> rfl

/-- Article 34.3: «Los trabajadores menores de dieciocho años no podrán realizar más de ocho
horas diarias de trabajo efectivo». Article 6.3: «Se prohíbe realizar horas extraordinarias
a los menores de dieciocho años.» The maximum of a worker aged 17 has eight hours a day. -/
theorem r168_worker_of_17_may_work_eight_hours_a_day_at_most_on_the_first_day :
    r168on r168first r168minor (fun a => r168has r168eight a.maximum) = true := by
  and_intros <;> rfl

/-- The same for a worker aged 16, the youngest whom article 6.1 lets work. -/
theorem r168_worker_of_16_may_work_eight_hours_a_day_at_most_on_the_first_day :
    r168on r168first r168young (fun a => r168has r168eight a.maximum) = true := by
  and_intros <;> rfl

/-- A worker aged 17 does not get the answer of the standard worker: eight hours a day at most,
and no overtime. -/
theorem r168_worker_of_17_is_not_as_the_standard_worker_on_the_first_day :
    r168same r168first 17 = false := by
  and_intros <;> rfl

/-- The limits of articles 6 and 34.3 are for workers «menores de dieciocho años». A worker aged
18 gets the answer of the standard worker. -/
theorem r168_worker_of_18_is_as_the_standard_worker_on_the_first_day :
    r168same r168first 18 = true := by
  and_intros <;> rfl

/-- No provision read turns on a higher age. A worker aged 64 gets the answer of the standard
worker. -/
theorem r168_worker_of_64_is_as_the_standard_worker_on_the_first_day :
    r168same r168first 64 = true := by
  and_intros <;> rfl

/-- Article 6.1: «Se prohíbe la admisión al trabajo a los menores de dieciséis años.» Whatever
the cell answers for a child of 15, it is not the answer of the standard worker. -/
theorem r168_child_of_15_is_not_as_the_standard_worker_on_the_first_day :
    r168same r168first 15 = false := by
  and_intros <;> rfl

/-- Article 36.1: «La jornada de trabajo de los trabajadores nocturnos no podrá exceder de ocho
horas diarias de promedio, en un periodo de referencia de quince días. Dichos trabajadores
no podrán realizar horas extraordinarias.» The maximum of a night worker has eight hours a
day. -/
theorem r168_night_worker_may_work_eight_hours_a_day_at_most_on_the_first_day :
    r168on r168first r168night (fun a => r168has r168eight a.maximum) = true := by
  and_intros <;> rfl

/-- A night worker does not get the answer of a worker by day. -/
theorem r168_night_worker_is_not_as_the_standard_worker_on_the_first_day :
    Same.same (cell.fire r168first r168night).2 (cell.fire r168first r168adult).2 = false := by
  and_intros <;> rfl

/-- No limit read turns on how many days a week the worker works. A worker aged 30 who works six
days a week gets the answer of the standard worker. -/
theorem r168_six_days_a_week_change_nothing_on_the_first_day :
    Same.same (cell.answer r168first { age := 30, daysPerWeek := 6 })
      (cell.answer r168first standardWorker) = true := by
  and_intros <;> rfl

/-- The wording of 8 March 2019, which rewrites paragraph 8, leaves paragraphs 1 to 3 of article
34 as they were, and articles 6, 35 and 36 have one wording. The standard worker gets the
answer of the first day. -/
theorem r168_wording_of_8_march_2019_changes_nothing :
    r168kept r168first r168y2019 = true := by
  and_intros <;> rfl

/-- The wording of 13 March 2019, which rewrites paragraph 7 and adds paragraph 9 on the daily
record, leaves paragraphs 1 to 3 of article 34 as they were, and articles 6, 35 and 36 have
one wording. The standard worker gets the answer of the first day. -/
theorem r168_wording_of_13_march_2019_changes_nothing :
    r168kept r168first r168record = true := by
  and_intros <;> rfl

/-- The wording of 30 June 2023, which rewrites paragraph 8, leaves paragraphs 1 to 3 of article
34 as they were, and articles 6, 35 and 36 have one wording. The standard worker gets the
answer of the first day. -/
theorem r168_wording_of_30_june_2023_changes_nothing :
    r168kept r168first r168y2023 = true := by
  and_intros <;> rfl

/-- The wording of 26 November 2026, which touches paragraph 8, leaves paragraphs 1 to 3 of
article 34 as they were, and articles 6, 35 and 36 have one wording. The standard worker
gets the answer of the first day. -/
theorem r168_wording_of_26_november_2026_changes_nothing :
    r168kept r168first r168y2026 = true := by
  and_intros <;> rfl

/-- At the end of 2026 the normal working time still has forty hours a week. -/
theorem r168_normal_time_is_forty_hours_a_week_at_the_end_of_2026 :
    r168on r168last r168adult (fun a => r168has r168forty a.normal) = true := by
  and_intros <;> rfl

/-- At the end of 2026 overtime still starts beyond forty hours a week. -/
theorem r168_overtime_starts_beyond_forty_hours_a_week_at_the_end_of_2026 :
    r168on r168last r168adult (fun a => r168has r168forty a.overtime) = true := by
  and_intros <;> rfl

/-- At the end of 2026 the maximum of a worker aged 17 still has eight hours a day. -/
theorem r168_worker_of_17_may_work_eight_hours_a_day_at_most_at_the_end_of_2026 :
    r168on r168last r168minor (fun a => r168has r168eight a.maximum) = true := by
  and_intros <;> rfl

/-- At the end of 2026 the maximum of a night worker still has eight hours a day. -/
theorem r168_night_worker_may_work_eight_hours_a_day_at_most_at_the_end_of_2026 :
    r168on r168last r168night (fun a => r168has r168eight a.maximum) = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.LaborWorkingHours
