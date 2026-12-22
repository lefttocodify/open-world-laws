import OWL.World.ES.Cells.LaborWorkingHours.Encoding

/-!
# Spain's working hours: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.LaborWorkingHours

open OWL OWL.Topics.Labor.WorkingHours.V1

/-- A day in June 2026. -/
def june2026 : Date := { year := 2026, month := 6, day := 1 }

/-- The standard worker's normal working time: nine ordinary hours a day and forty a week, under
articles 34.1 and 34.3. -/
theorem standard_nine_a_day_and_forty_a_week :
    (cell.standard june2026).1 = "statute" ∧
    ((cell.standard june2026).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [daily, ordinary]) := by
  and_intros <;> rfl

/-- Overtime is work beyond forty hours a week, the maximum ordinary working time that article
35.1 names in the words of article 34.1. -/
theorem standard_overtime_beyond_forty_a_week :
    ((cell.standard june2026).2.map (·.overtime)).value? =
      some
        (.determined [{ amount := { count := 40, unit := .hour }, per := .week }]
          [extra, ordinary]) := by
  and_intros <;> rfl

/-- No provision states the most a worker may work, overtime included: the answer rests on the
searches. -/
theorem standard_maximum_is_no_rule :
    ((cell.standard june2026).2.map (·.maximum)).value? = some (.noRule searches []) := by
  and_intros <;> rfl

/-- The limits are a set: the weekly one first means the same. -/
theorem limits_in_any_order :
    Same.same (cell.standard june2026).2
      (.determined
        { normal :=
            .determined
              [{ amount := { count := 40, unit := .hour }, per := .week },
                { amount := { count := 9, unit := .hour }, per := .day }]
              [daily, ordinary]
          overtime :=
            .determined [{ amount := { count := 40, unit := .hour }, per := .week }]
              [extra, ordinary]
          maximum := .noRule searches [] }
        [ordinary, daily, extra]) = true := by
  and_intros <;> rfl

/-- The first day the cell covers, the Statute's first day in the mirror, gives the same
answer. -/
theorem first_day_of_the_statute :
    (cell.standard { year := 2015, month := 11, day := 13 }).1 = "statute" ∧
    cell.standard { year := 2015, month := 11, day := 13 } = cell.standard june2026 := by
  and_intros <;> rfl

/-- The day before the first day is outside the cell's coverage. -/
theorem day_before_coverage :
    (cell.standard { year := 2015, month := 11, day := 12 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- After the wording of article 34 of 26 November 2026, which keeps 34.1 and 34.3, the answer
stays. -/
theorem after_the_wording_of_november_2026 :
    cell.standard { year := 2026, month := 12, day := 1 } = cell.standard june2026 := by
  and_intros <;> rfl

/-- A worker of 17: eight hours a day and forty a week, and no overtime, so the same is the
most. -/
theorem worker_under_eighteen :
    (cell.fire june2026 { age := 17, nightWorker := false }).1 = "under-eighteen" ∧
    ((cell.fire june2026 { age := 17, nightWorker := false }).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [minors, ordinary]) ∧
    ((cell.fire june2026 { age := 17, nightWorker := false }).2.map (·.maximum)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [minors, minorsExtra, ordinary]) := by
  and_intros <;> rfl

/-- The standard question for a worker of 17 reaches the same exception through the age it
gives. -/
theorem standard_question_at_seventeen :
    (cell.answer june2026 { age := 17, daysPerWeek := 5 }).value? =
      (cell.fire june2026 { age := 17, nightWorker := false }).2.value? := by
  and_intros <;> rfl

/-- A worker of 18 is under the general branch. -/
theorem eighteen_is_the_general_branch :
    (cell.fire june2026 { age := 18, nightWorker := false }).1 = "statute" := by
  and_intros <;> rfl

/-- Articles 34.3 and 6.3 set no lower age, so a worker of 15 is under the same exception. -/
theorem under_sixteen_too :
    (cell.fire june2026 { age := 15, nightWorker := false }).1 = "under-eighteen" := by
  and_intros <;> rfl

/-- A night worker: eight hours a day on an average over fifteen days and forty a week, and no
overtime, so the same is the most. -/
theorem night_worker :
    (cell.fire june2026 { age := 30, nightWorker := true }).1 = "night-worker" ∧
    ((cell.fire june2026 { age := 30, nightWorker := true }).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [night, ordinary]) ∧
    ((cell.fire june2026 { age := 30, nightWorker := true }).2.map (·.maximum)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [night, ordinary]) := by
  and_intros <;> rfl

/-- Article 35.1 is the same for workers under eighteen and for night workers: overtime starts
beyond forty hours a week, though articles 6.3 and 36.1 bar them from working it. -/
theorem overtime_the_same_for_both_classes :
    ((cell.fire june2026 { age := 17, nightWorker := false }).2.map (·.overtime)).value? =
      some
        (.determined [{ amount := { count := 40, unit := .hour }, per := .week }]
          [extra, ordinary]) ∧
    ((cell.fire june2026 { age := 30, nightWorker := true }).2.map (·.overtime)).value? =
      some
        (.determined [{ amount := { count := 40, unit := .hour }, per := .week }]
          [extra, ordinary]) := by
  and_intros <;> rfl

/-- A worker of 17 on night work: article 6.2 bars it, and the exception for workers under
eighteen prevails. -/
theorem under_eighteen_prevails_over_night_work :
    (cell.fire june2026 { age := 17, nightWorker := true }).1 = "under-eighteen" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.LaborWorkingHours
