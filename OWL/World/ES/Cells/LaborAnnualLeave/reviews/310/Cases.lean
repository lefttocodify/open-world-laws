import OWL.World.ES.Cells.LaborAnnualLeave.Encoding

/-!
# Spain's annual leave: the cases of review 310

Each case is a theorem that the kernel checks. The first eleven were written from the text before
the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were read. Those after the heading "After
the amendment" were written once the encoding, amended by pull request 328, had been read.
-/

namespace OWL.World.ES.Cells.LaborAnnualLeave

open OWL OWL.Topics.Labor.AnnualLeave.V1

/-- 12 November 2015, the day before the first day. -/
def r310_eve : Date := { year := 2015, month := 11, day := 12 }

/-- 13 November 2015, the first day of the Workers' Statute of 2015 and of the cell. -/
def r310_first : Date := { year := 2015, month := 11, day := 13 }

/-- 29 December 2018, the day before the judges' leave was reworded. -/
def r310_before2019 : Date := { year := 2018, month := 12, day := 29 }

/-- 30 December 2018, the day the judges' leave was reworded. -/
def r310_reworded : Date := { year := 2018, month := 12, day := 30 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r310_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- A worker of seventeen. -/
def r310_young : Facts := { age := 17, daysPerWeek := 5, yearsOfService := 1 }

/-- A worker of sixty. -/
def r310_older : Facts := { age := 60, daysPerWeek := 5, yearsOfService := 1 }

/-- A worker who works six days a week. -/
def r310_sixDays : Facts := { age := 30, daysPerWeek := 6, yearsOfService := 1 }

/-- A worker who works one day a week. -/
def r310_oneDay : Facts := { age := 30, daysPerWeek := 1, yearsOfService := 1 }

/-- A worker with thirty years of service. -/
def r310_long : Facts := { age := 55, daysPerWeek := 5, yearsOfService := 30 }

/-- The day before the Statute of 2015 is outside the cell. -/
theorem r310_eve_is_outside :
    (cell.standard r310_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 38.1, on the first day: «treinta días naturales». -/
theorem r310_thirty_calendar_days_first :
    (cell.standard r310_first).2.value? = some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Article 38.1, on 29 December 2018: «treinta días naturales». -/
theorem r310_thirty_calendar_days_before2019 :
    (cell.standard r310_before2019).2.value? = some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Article 38.1, on 30 December 2018: «treinta días naturales». -/
theorem r310_thirty_calendar_days_reworded :
    (cell.standard r310_reworded).2.value? = some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Article 38.1, in 2026: «treinta días naturales». -/
theorem r310_thirty_calendar_days_in2026 :
    (cell.standard r310_in2026).2.value? = some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Article 38.1 names no class with another length. A worker of seventeen. -/
theorem r310_young_thirty :
    (cell.answer r310_in2026 r310_young).value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Article 38.1 names no class with another length. A worker of sixty. -/
theorem r310_older_thirty :
    (cell.answer r310_in2026 r310_older).value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Article 38.1 names no class with another length. A worker who works six days a week. -/
theorem r310_sixDays_thirty :
    (cell.answer r310_in2026 r310_sixDays).value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Article 38.1 names no class with another length. A worker who works one day a week. -/
theorem r310_oneDay_thirty :
    (cell.answer r310_in2026 r310_oneDay).value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Article 38.1 names no class with another length. A worker with thirty years of service. -/
theorem r310_long_thirty :
    (cell.answer r310_in2026 r310_long).value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- The judges' twenty-two working days. -/
def r310_judges : Outcome Answer :=
  .determined { leave := { count := 22, unit := .workingDay 5 } }
    [{ source := "ES", provision := "boe-a-1985-12666/atrescientossetentayuno"
       version := "2018-12-30", language := "es"
       quote := "Los jueces y magistrados tendrán derecho a disfrutar, durante cada año natural, \
         de unas vacaciones retribuidas de veintidós días hábiles" }]

/-- Thirty calendar days are not twenty-two working days, the leave of a judge. -/
theorem r310_not_the_judges_length :
    Same.same (cell.standard r310_in2026).2 r310_judges = false := by
  and_intros <;> rfl

/-! ## After the amendment

These cases were written after the encoding, amended by pull request 328, had been read. -/

/-- The day before letter e) of article 2.1 of the Statute was reworded, 30 March 2022. -/
def r310_artists : Date := { year := 2022, month := 3, day := 30 }

/-- 31 March 2022, the first day of that wording. -/
def r310_performers : Date := { year := 2022, month := 3, day := 31 }

/-- Article 371.1 as worded in 2012: «veintidós días hábiles», with Saturdays not counted, on the
cell's first day and on the last day of that wording. -/
theorem r310_judge_twenty_two_until_29_december_2018 :
    Same.same (cell.fire r310_first { work := .judge }).2 r310_judges = true ∧
    Same.same (cell.fire r310_before2019 { work := .judge }).2 r310_judges = true := by
  and_intros <;> rfl

/-- From 30 December 2018 article 373.7 gives judges at least every right of the State's officials
that improves theirs. The text does not say whether that reaches the leave of article 371.1. -/
theorem r310_judge_open_from_30_december_2018 :
    (cell.fire r310_reworded { work := .judge }).2.value? = none ∧
    (cell.fire r310_in2026 { work := .judge }).2.value? = none := by
  and_intros <;> rfl

/-- The point left open for judges is not the gap that public staff have. -/
theorem r310_judge_is_not_public_staff :
    Same.same (cell.fire r310_in2026 { work := .judge }).2
      (cell.fire r310_in2026 { work := .statutory }).2 = false := by
  and_intros <;> rfl

/-- Article 1.3 a) leaves public staff out of the Statute, and the mirror holds none of their rules,
so no length is given on any day. -/
theorem r310_public_staff_open :
    (cell.fire r310_first { work := .statutory }).2.value? = none ∧
    (cell.fire r310_before2019 { work := .statutory }).2.value? = none ∧
    (cell.fire r310_reworded { work := .statutory }).2.value? = none ∧
    (cell.fire r310_in2026 { work := .statutory }).2.value? = none := by
  and_intros <;> rfl

/-- Article 2.2 leaves the special relationships to their own rules, which the mirror does not hold,
so no length is given on any day, the rewording of 31 March 2022 included. -/
theorem r310_special_relationship_open :
    (cell.fire r310_first { work := .special }).2.value? = none ∧
    (cell.fire r310_before2019 { work := .special }).2.value? = none ∧
    (cell.fire r310_reworded { work := .special }).2.value? = none ∧
    (cell.fire r310_artists { work := .special }).2.value? = none ∧
    (cell.fire r310_performers { work := .special }).2.value? = none ∧
    (cell.fire r310_in2026 { work := .special }).2.value? = none := by
  and_intros <;> rfl

/-- The day before the first day is outside the cell for a judge too. -/
theorem r310_judge_on_the_eve :
    (cell.fire r310_eve { work := .judge }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.LaborAnnualLeave
