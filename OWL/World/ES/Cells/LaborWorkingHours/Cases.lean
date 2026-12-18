import OWL.World.ES.Cells.LaborWorkingHours.Encoding

/-!
# Spain's working hours: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.LaborWorkingHours

open OWL OWL.Topics.Labor.WorkingHours.V1

/-- A day in June 2026. -/
def june2026 : Date := { year := 2026, month := 6, day := 1 }

/-- A day in June 2016, in the first version. -/
def y2016 : Date := { year := 2016, month := 6, day := 1 }

/-- A day in March 2017, while letter h) of article 2.1 is first repealed. -/
def march2017 : Date := { year := 2017, month := 3, day := 1 }

/-- A day in April 2017, while letter h) of article 2.1 is as it was. -/
def april2017 : Date := { year := 2017, month := 4, day := 1 }

/-- A day in June 2018, after letter h) of article 2.1 is repealed again. -/
def june2018 : Date := { year := 2018, month := 6, day := 1 }

/-- A day in June 2020, after article 34.7 names professional categories. -/
def june2020 : Date := { year := 2020, month := 6, day := 1 }

/-- A day in January 2022, under the wording of article 47 of 31 December 2021. -/
def january2022 : Date := { year := 2022, month := 1, day := 15 }

/-- 30 March 2022, the first day of article 11 as the Real Decreto-ley 32/2021 worded it. -/
def reform : Date := { year := 2022, month := 3, day := 30 }

/-- A worker of an age, by day or at night, on an ordinary full-time contract, in no sector, work
or category set apart, while the company applies no measure of article 47, and on no hours
against disasters. -/
def worker : Nat → Bool → Local := fun a n =>
  { age := a, nightWorker := n, relation := .common, sector := .usual, measure := .regular
    emergency := false }

/-- A worker aged 30, by day, under a kind of relation, and otherwise as the standard worker. -/
def related : Relation → Local := fun r =>
  { age := 30, nightWorker := false, relation := r, sector := .usual, measure := .regular
    emergency := false }

/-- A worker aged 30, by day, on an ordinary contract, in a sector, work or category. -/
def placed : Sector → Local := fun s =>
  { age := 30, nightWorker := false, relation := .common, sector := s, measure := .regular
    emergency := false }

/-- A worker aged 30, by day, on an ordinary contract, while the company applies a measure. -/
def during : Measure → Local := fun m =>
  { age := 30, nightWorker := false, relation := .common, sector := .usual, measure := m
    emergency := false }

/-- A worker by day under a kind of relation, of an age, on hours against disasters or not, while
the company applies a measure or none. -/
def contracted : Relation → Nat → Bool → Measure → Local := fun r a e m =>
  { age := a, nightWorker := false, relation := r, sector := .usual, measure := m
    emergency := e }

/-- The standard worker's normal working time: nine ordinary hours a day and forty a week, under
articles 34.1 and 34.3, in their wording of 13 March 2019. -/
theorem standard_nine_a_day_and_forty_a_week :
    (cell.standard june2026).1 = "statute" ∧
    ((cell.standard june2026).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [daily19, ordinary19]) := by
  and_intros <;> rfl

/-- Overtime is work beyond forty hours a week, the maximum ordinary working time that article
35.1 names in the words of article 34.1. -/
theorem standard_overtime_beyond_forty_a_week :
    ((cell.standard june2026).2.map (·.overtime)).value? =
      some
        (.determined [{ amount := { count := 40, unit := .hour }, per := .week }]
          [extra, ordinary19]) := by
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

/-- The first day the cell covers, the Statute's first day in the mirror, gives the answer of
June 2026, citing the wording of article 34 of its own day. -/
theorem first_day_of_the_statute :
    (cell.standard { year := 2015, month := 11, day := 13 }).1 = "statute" ∧
    Same.same (cell.standard { year := 2015, month := 11, day := 13 }).2
      (cell.standard june2026).2 = true := by
  and_intros <;> rfl

/-- On the first day the normal working time cites articles 34.1 and 34.3 as worded on 13
November 2015. -/
theorem first_day_cites_the_wording_of_2015 :
    ((cell.standard { year := 2015, month := 11, day := 13 }).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [daily, ordinary]) := by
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
    (cell.fire june2026 (worker 17 false)).1 = "under-eighteen" ∧
    ((cell.fire june2026 (worker 17 false)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [minors19, ordinary19]) ∧
    ((cell.fire june2026 (worker 17 false)).2.map (·.maximum)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [minors19, minorsExtra, ordinary19]) := by
  and_intros <;> rfl

/-- The standard question for a worker of 17 reaches the same exception through the age it
gives. -/
theorem standard_question_at_seventeen :
    (cell.answer june2026 { age := 17, daysPerWeek := 5 }).value? =
      (cell.fire june2026 (worker 17 false)).2.value? := by
  and_intros <;> rfl

/-- A worker of 18 is under the general branch. -/
theorem eighteen_is_the_general_branch :
    (cell.fire june2026 (worker 18 false)).1 = "statute" := by
  and_intros <;> rfl

/-- Articles 34.3 and 6.3 set no lower age, so a worker of 15 is under the same exception. -/
theorem under_sixteen_too :
    (cell.fire june2026 (worker 15 false)).1 = "under-eighteen" := by
  and_intros <;> rfl

/-- A night worker: eight hours a day on an average over fifteen days and forty a week, and no
overtime, so the same is the most. -/
theorem night_worker :
    (cell.fire june2026 (worker 30 true)).1 = "night-worker" ∧
    ((cell.fire june2026 (worker 30 true)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [night, ordinary19]) ∧
    ((cell.fire june2026 (worker 30 true)).2.map (·.maximum)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [night, ordinary19]) := by
  and_intros <;> rfl

/-- Article 35.1 is the same for workers under eighteen and for night workers: overtime starts
beyond forty hours a week, though articles 6.3 and 36.1 bar them from working it. -/
theorem overtime_the_same_for_both_classes :
    ((cell.fire june2026 (worker 17 false)).2.map (·.overtime)).value? =
      some
        (.determined [{ amount := { count := 40, unit := .hour }, per := .week }]
          [extra, ordinary19]) ∧
    ((cell.fire june2026 (worker 30 true)).2.map (·.overtime)).value? =
      some
        (.determined [{ amount := { count := 40, unit := .hour }, per := .week }]
          [extra, ordinary19]) := by
  and_intros <;> rfl

/-- A worker of 17 on night work: article 6.2 bars it, and the exception for workers under
eighteen prevails. -/
theorem under_eighteen_prevails_over_night_work :
    (cell.fire june2026 (worker 17 true)).1 = "under-eighteen" := by
  and_intros <;> rfl

/-- From 13 November 2015 to 25 February 2017, each class has its branch, and those that the wording
of the day does not name yet, or no longer names, get the answer of an ordinary contract. -/
theorem classes_from_november_2015 :
    (cell.fire y2016 (related .civilServant)).1 = "civil-servant" ∧
    (cell.fire y2016 (related .courtOfficial)).1 = "justice-official" ∧
    (cell.fire y2016 (related .manager)).1 = "senior-manager" ∧
    (cell.fire y2016 (related .household)).1 = "domestic-service" ∧
    (cell.fire y2016 (related .prisoner)).1 = "prisoner" ∧
    (cell.fire y2016 (related .athlete)).1 = "professional-athlete" ∧
    (cell.fire y2016 (related .artist)).1 = "artist" ∧
    (cell.fire y2016 (related .intermediary)).1 = "commercial-intermediary" ∧
    (cell.fire y2016 (related .disabled)).1 = "special-employment-centre" ∧
    (cell.fire y2016 (related .detainee)).1 = "minor-in-detention" ∧
    (cell.fire y2016 (related .resident)).1 = "health-resident" ∧
    (cell.fire y2016 (related .lawyer)).1 = "lawyer-in-firm" ∧
    (cell.fire y2016 (related .declared)).1 = "special-by-law" ∧
    (cell.fire y2016 (related .docker)).1 = "port-docker" ∧
    (cell.fire y2016 (related .performer)).1 = "statute" ∧
    (cell.fire y2016 (related .technician)).1 = "statute" ∧
    (cell.fire y2016 (placed .apart)).1 = "sector-apart" ∧
    (cell.fire y2016 (placed .category)).1 = "statute" ∧
    (cell.fire y2016 (placed .nightRisk)).1 = "night-activity" ∧
    (cell.fire y2016 (related .partTime)).1 = "part-time" ∧
    (cell.fire y2016 (related .apprenticeFirst)).1 = "apprenticeship" ∧
    (cell.fire y2016 (related .apprenticeLater)).1 = "apprenticeship" ∧
    (cell.fire y2016 (related .alternanceFirst)).1 = "statute" ∧
    (cell.fire y2016 (related .alternanceSecond)).1 = "statute" ∧
    (cell.fire y2016 (related .practice)).1 = "statute" ∧
    (cell.fire y2016 (during .reduction)).1 = "temporary-measure" ∧
    (cell.fire y2016 (during .majeure)).1 = "statute" ∧
    (cell.fire y2016 (during .suspension)).1 = "statute" ∧
    (cell.fire y2016 (during .earlier)).1 = "earlier-procedure" ∧
    (cell.fire y2016 (worker 17 false)).1 = "under-eighteen" ∧
    (cell.fire y2016 (worker 30 true)).1 = "night-worker" ∧
    (cell.fire y2016 (worker 30 false)).1 = "statute" := by
  and_intros <;> rfl

/-- From 26 February to 23 March 2017, each class has its branch, and those that the wording of the
day does not name yet, or no longer names, get the answer of an ordinary contract. -/
theorem classes_from_february_2017 :
    (cell.fire march2017 (related .civilServant)).1 = "civil-servant" ∧
    (cell.fire march2017 (related .courtOfficial)).1 = "justice-official" ∧
    (cell.fire march2017 (related .manager)).1 = "senior-manager" ∧
    (cell.fire march2017 (related .household)).1 = "domestic-service" ∧
    (cell.fire march2017 (related .prisoner)).1 = "prisoner" ∧
    (cell.fire march2017 (related .athlete)).1 = "professional-athlete" ∧
    (cell.fire march2017 (related .artist)).1 = "artist" ∧
    (cell.fire march2017 (related .intermediary)).1 = "commercial-intermediary" ∧
    (cell.fire march2017 (related .disabled)).1 = "special-employment-centre" ∧
    (cell.fire march2017 (related .detainee)).1 = "minor-in-detention" ∧
    (cell.fire march2017 (related .resident)).1 = "health-resident" ∧
    (cell.fire march2017 (related .lawyer)).1 = "lawyer-in-firm" ∧
    (cell.fire march2017 (related .declared)).1 = "special-by-law" ∧
    (cell.fire march2017 (related .docker)).1 = "statute" ∧
    (cell.fire march2017 (related .performer)).1 = "statute" ∧
    (cell.fire march2017 (related .technician)).1 = "statute" ∧
    (cell.fire march2017 (placed .apart)).1 = "sector-apart" ∧
    (cell.fire march2017 (placed .category)).1 = "statute" ∧
    (cell.fire march2017 (placed .nightRisk)).1 = "night-activity" ∧
    (cell.fire march2017 (related .partTime)).1 = "part-time" ∧
    (cell.fire march2017 (related .apprenticeFirst)).1 = "apprenticeship" ∧
    (cell.fire march2017 (related .apprenticeLater)).1 = "apprenticeship" ∧
    (cell.fire march2017 (related .alternanceFirst)).1 = "statute" ∧
    (cell.fire march2017 (related .alternanceSecond)).1 = "statute" ∧
    (cell.fire march2017 (related .practice)).1 = "statute" ∧
    (cell.fire march2017 (during .reduction)).1 = "temporary-measure" ∧
    (cell.fire march2017 (during .majeure)).1 = "statute" ∧
    (cell.fire march2017 (during .suspension)).1 = "statute" ∧
    (cell.fire march2017 (during .earlier)).1 = "earlier-procedure" ∧
    (cell.fire march2017 (worker 17 false)).1 = "under-eighteen" ∧
    (cell.fire march2017 (worker 30 true)).1 = "night-worker" ∧
    (cell.fire march2017 (worker 30 false)).1 = "statute" := by
  and_intros <;> rfl

/-- From 24 March to 13 May 2017, each class has its branch, and those that the wording of the day
does not name yet, or no longer names, get the answer of an ordinary contract. -/
theorem classes_from_march_2017 :
    (cell.fire april2017 (related .civilServant)).1 = "civil-servant" ∧
    (cell.fire april2017 (related .courtOfficial)).1 = "justice-official" ∧
    (cell.fire april2017 (related .manager)).1 = "senior-manager" ∧
    (cell.fire april2017 (related .household)).1 = "domestic-service" ∧
    (cell.fire april2017 (related .prisoner)).1 = "prisoner" ∧
    (cell.fire april2017 (related .athlete)).1 = "professional-athlete" ∧
    (cell.fire april2017 (related .artist)).1 = "artist" ∧
    (cell.fire april2017 (related .intermediary)).1 = "commercial-intermediary" ∧
    (cell.fire april2017 (related .disabled)).1 = "special-employment-centre" ∧
    (cell.fire april2017 (related .detainee)).1 = "minor-in-detention" ∧
    (cell.fire april2017 (related .resident)).1 = "health-resident" ∧
    (cell.fire april2017 (related .lawyer)).1 = "lawyer-in-firm" ∧
    (cell.fire april2017 (related .declared)).1 = "special-by-law" ∧
    (cell.fire april2017 (related .docker)).1 = "port-docker" ∧
    (cell.fire april2017 (related .performer)).1 = "statute" ∧
    (cell.fire april2017 (related .technician)).1 = "statute" ∧
    (cell.fire april2017 (placed .apart)).1 = "sector-apart" ∧
    (cell.fire april2017 (placed .category)).1 = "statute" ∧
    (cell.fire april2017 (placed .nightRisk)).1 = "night-activity" ∧
    (cell.fire april2017 (related .partTime)).1 = "part-time" ∧
    (cell.fire april2017 (related .apprenticeFirst)).1 = "apprenticeship" ∧
    (cell.fire april2017 (related .apprenticeLater)).1 = "apprenticeship" ∧
    (cell.fire april2017 (related .alternanceFirst)).1 = "statute" ∧
    (cell.fire april2017 (related .alternanceSecond)).1 = "statute" ∧
    (cell.fire april2017 (related .practice)).1 = "statute" ∧
    (cell.fire april2017 (during .reduction)).1 = "temporary-measure" ∧
    (cell.fire april2017 (during .majeure)).1 = "statute" ∧
    (cell.fire april2017 (during .suspension)).1 = "statute" ∧
    (cell.fire april2017 (during .earlier)).1 = "earlier-procedure" ∧
    (cell.fire april2017 (worker 17 false)).1 = "under-eighteen" ∧
    (cell.fire april2017 (worker 30 true)).1 = "night-worker" ∧
    (cell.fire april2017 (worker 30 false)).1 = "statute" := by
  and_intros <;> rfl

/-- From 14 May 2017 to 12 March 2019, each class has its branch, and those that the wording of the
day does not name yet, or no longer names, get the answer of an ordinary contract. -/
theorem classes_from_may_2017 :
    (cell.fire june2018 (related .civilServant)).1 = "civil-servant" ∧
    (cell.fire june2018 (related .courtOfficial)).1 = "justice-official" ∧
    (cell.fire june2018 (related .manager)).1 = "senior-manager" ∧
    (cell.fire june2018 (related .household)).1 = "domestic-service" ∧
    (cell.fire june2018 (related .prisoner)).1 = "prisoner" ∧
    (cell.fire june2018 (related .athlete)).1 = "professional-athlete" ∧
    (cell.fire june2018 (related .artist)).1 = "artist" ∧
    (cell.fire june2018 (related .intermediary)).1 = "commercial-intermediary" ∧
    (cell.fire june2018 (related .disabled)).1 = "special-employment-centre" ∧
    (cell.fire june2018 (related .detainee)).1 = "minor-in-detention" ∧
    (cell.fire june2018 (related .resident)).1 = "health-resident" ∧
    (cell.fire june2018 (related .lawyer)).1 = "lawyer-in-firm" ∧
    (cell.fire june2018 (related .declared)).1 = "special-by-law" ∧
    (cell.fire june2018 (related .docker)).1 = "statute" ∧
    (cell.fire june2018 (related .performer)).1 = "statute" ∧
    (cell.fire june2018 (related .technician)).1 = "statute" ∧
    (cell.fire june2018 (placed .apart)).1 = "sector-apart" ∧
    (cell.fire june2018 (placed .category)).1 = "statute" ∧
    (cell.fire june2018 (placed .nightRisk)).1 = "night-activity" ∧
    (cell.fire june2018 (related .partTime)).1 = "part-time" ∧
    (cell.fire june2018 (related .apprenticeFirst)).1 = "apprenticeship" ∧
    (cell.fire june2018 (related .apprenticeLater)).1 = "apprenticeship" ∧
    (cell.fire june2018 (related .alternanceFirst)).1 = "statute" ∧
    (cell.fire june2018 (related .alternanceSecond)).1 = "statute" ∧
    (cell.fire june2018 (related .practice)).1 = "statute" ∧
    (cell.fire june2018 (during .reduction)).1 = "temporary-measure" ∧
    (cell.fire june2018 (during .majeure)).1 = "statute" ∧
    (cell.fire june2018 (during .suspension)).1 = "statute" ∧
    (cell.fire june2018 (during .earlier)).1 = "earlier-procedure" ∧
    (cell.fire june2018 (worker 17 false)).1 = "under-eighteen" ∧
    (cell.fire june2018 (worker 30 true)).1 = "night-worker" ∧
    (cell.fire june2018 (worker 30 false)).1 = "statute" := by
  and_intros <;> rfl

/-- From 13 March 2019 to 30 December 2021, each class has its branch, and those that the wording of
the day does not name yet, or no longer names, get the answer of an ordinary contract. -/
theorem classes_from_march_2019 :
    (cell.fire june2020 (related .civilServant)).1 = "civil-servant" ∧
    (cell.fire june2020 (related .courtOfficial)).1 = "justice-official" ∧
    (cell.fire june2020 (related .manager)).1 = "senior-manager" ∧
    (cell.fire june2020 (related .household)).1 = "domestic-service" ∧
    (cell.fire june2020 (related .prisoner)).1 = "prisoner" ∧
    (cell.fire june2020 (related .athlete)).1 = "professional-athlete" ∧
    (cell.fire june2020 (related .artist)).1 = "artist" ∧
    (cell.fire june2020 (related .intermediary)).1 = "commercial-intermediary" ∧
    (cell.fire june2020 (related .disabled)).1 = "special-employment-centre" ∧
    (cell.fire june2020 (related .detainee)).1 = "minor-in-detention" ∧
    (cell.fire june2020 (related .resident)).1 = "health-resident" ∧
    (cell.fire june2020 (related .lawyer)).1 = "lawyer-in-firm" ∧
    (cell.fire june2020 (related .declared)).1 = "special-by-law" ∧
    (cell.fire june2020 (related .docker)).1 = "statute" ∧
    (cell.fire june2020 (related .performer)).1 = "statute" ∧
    (cell.fire june2020 (related .technician)).1 = "statute" ∧
    (cell.fire june2020 (placed .apart)).1 = "sector-apart" ∧
    (cell.fire june2020 (placed .category)).1 = "category-apart" ∧
    (cell.fire june2020 (placed .nightRisk)).1 = "night-activity" ∧
    (cell.fire june2020 (related .partTime)).1 = "part-time" ∧
    (cell.fire june2020 (related .apprenticeFirst)).1 = "apprenticeship" ∧
    (cell.fire june2020 (related .apprenticeLater)).1 = "apprenticeship" ∧
    (cell.fire june2020 (related .alternanceFirst)).1 = "statute" ∧
    (cell.fire june2020 (related .alternanceSecond)).1 = "statute" ∧
    (cell.fire june2020 (related .practice)).1 = "statute" ∧
    (cell.fire june2020 (during .reduction)).1 = "temporary-measure" ∧
    (cell.fire june2020 (during .majeure)).1 = "statute" ∧
    (cell.fire june2020 (during .suspension)).1 = "statute" ∧
    (cell.fire june2020 (during .earlier)).1 = "earlier-procedure" ∧
    (cell.fire june2020 (worker 17 false)).1 = "under-eighteen" ∧
    (cell.fire june2020 (worker 30 true)).1 = "night-worker" ∧
    (cell.fire june2020 (worker 30 false)).1 = "statute" := by
  and_intros <;> rfl

/-- From 31 December 2021 to 29 March 2022, each class has its branch, and those that the wording of
the day does not name yet, or no longer names, get the answer of an ordinary contract. -/
theorem classes_from_december_2021 :
    (cell.fire january2022 (related .civilServant)).1 = "civil-servant" ∧
    (cell.fire january2022 (related .courtOfficial)).1 = "justice-official" ∧
    (cell.fire january2022 (related .manager)).1 = "senior-manager" ∧
    (cell.fire january2022 (related .household)).1 = "domestic-service" ∧
    (cell.fire january2022 (related .prisoner)).1 = "prisoner" ∧
    (cell.fire january2022 (related .athlete)).1 = "professional-athlete" ∧
    (cell.fire january2022 (related .artist)).1 = "artist" ∧
    (cell.fire january2022 (related .intermediary)).1 = "commercial-intermediary" ∧
    (cell.fire january2022 (related .disabled)).1 = "special-employment-centre" ∧
    (cell.fire january2022 (related .detainee)).1 = "minor-in-detention" ∧
    (cell.fire january2022 (related .resident)).1 = "health-resident" ∧
    (cell.fire january2022 (related .lawyer)).1 = "lawyer-in-firm" ∧
    (cell.fire january2022 (related .declared)).1 = "special-by-law" ∧
    (cell.fire january2022 (related .docker)).1 = "statute" ∧
    (cell.fire january2022 (related .performer)).1 = "statute" ∧
    (cell.fire january2022 (related .technician)).1 = "statute" ∧
    (cell.fire january2022 (placed .apart)).1 = "sector-apart" ∧
    (cell.fire january2022 (placed .category)).1 = "category-apart" ∧
    (cell.fire january2022 (placed .nightRisk)).1 = "night-activity" ∧
    (cell.fire january2022 (related .partTime)).1 = "part-time" ∧
    (cell.fire january2022 (related .apprenticeFirst)).1 = "apprenticeship" ∧
    (cell.fire january2022 (related .apprenticeLater)).1 = "apprenticeship" ∧
    (cell.fire january2022 (related .alternanceFirst)).1 = "statute" ∧
    (cell.fire january2022 (related .alternanceSecond)).1 = "statute" ∧
    (cell.fire january2022 (related .practice)).1 = "statute" ∧
    (cell.fire january2022 (during .reduction)).1 = "temporary-measure" ∧
    (cell.fire january2022 (during .majeure)).1 = "temporary-measure" ∧
    (cell.fire january2022 (during .suspension)).1 = "temporary-measure" ∧
    (cell.fire january2022 (during .earlier)).1 = "earlier-procedure" ∧
    (cell.fire january2022 (worker 17 false)).1 = "under-eighteen" ∧
    (cell.fire january2022 (worker 30 true)).1 = "night-worker" ∧
    (cell.fire january2022 (worker 30 false)).1 = "statute" := by
  and_intros <;> rfl

/-- On 30 March 2022, each class has its branch, and those that the wording of the day does not name
yet, or no longer names, get the answer of an ordinary contract. -/
theorem classes_on_30_march_2022 :
    (cell.fire reform (related .civilServant)).1 = "civil-servant" ∧
    (cell.fire reform (related .courtOfficial)).1 = "justice-official" ∧
    (cell.fire reform (related .manager)).1 = "senior-manager" ∧
    (cell.fire reform (related .household)).1 = "domestic-service" ∧
    (cell.fire reform (related .prisoner)).1 = "prisoner" ∧
    (cell.fire reform (related .athlete)).1 = "professional-athlete" ∧
    (cell.fire reform (related .artist)).1 = "artist" ∧
    (cell.fire reform (related .intermediary)).1 = "commercial-intermediary" ∧
    (cell.fire reform (related .disabled)).1 = "special-employment-centre" ∧
    (cell.fire reform (related .detainee)).1 = "minor-in-detention" ∧
    (cell.fire reform (related .resident)).1 = "health-resident" ∧
    (cell.fire reform (related .lawyer)).1 = "lawyer-in-firm" ∧
    (cell.fire reform (related .declared)).1 = "special-by-law" ∧
    (cell.fire reform (related .docker)).1 = "statute" ∧
    (cell.fire reform (related .performer)).1 = "statute" ∧
    (cell.fire reform (related .technician)).1 = "statute" ∧
    (cell.fire reform (placed .apart)).1 = "sector-apart" ∧
    (cell.fire reform (placed .category)).1 = "category-apart" ∧
    (cell.fire reform (placed .nightRisk)).1 = "night-activity" ∧
    (cell.fire reform (related .partTime)).1 = "part-time" ∧
    (cell.fire reform (related .apprenticeFirst)).1 = "apprenticeship" ∧
    (cell.fire reform (related .apprenticeLater)).1 = "apprenticeship" ∧
    (cell.fire reform (related .alternanceFirst)).1 = "training-in-alternation" ∧
    (cell.fire reform (related .alternanceSecond)).1 = "training-in-alternation" ∧
    (cell.fire reform (related .practice)).1 = "professional-practice" ∧
    (cell.fire reform (during .reduction)).1 = "temporary-measure" ∧
    (cell.fire reform (during .majeure)).1 = "temporary-measure" ∧
    (cell.fire reform (during .suspension)).1 = "temporary-measure" ∧
    (cell.fire reform (during .earlier)).1 = "earlier-procedure" ∧
    (cell.fire reform (worker 17 false)).1 = "under-eighteen" ∧
    (cell.fire reform (worker 30 true)).1 = "night-worker" ∧
    (cell.fire reform (worker 30 false)).1 = "statute" := by
  and_intros <;> rfl

/-- From 31 March 2022, each class has its branch, and those that the wording of the day does not
name yet, or no longer names, get the answer of an ordinary contract. -/
theorem classes_from_march_2022 :
    (cell.fire june2026 (related .civilServant)).1 = "civil-servant" ∧
    (cell.fire june2026 (related .courtOfficial)).1 = "justice-official" ∧
    (cell.fire june2026 (related .manager)).1 = "senior-manager" ∧
    (cell.fire june2026 (related .household)).1 = "domestic-service" ∧
    (cell.fire june2026 (related .prisoner)).1 = "prisoner" ∧
    (cell.fire june2026 (related .athlete)).1 = "professional-athlete" ∧
    (cell.fire june2026 (related .artist)).1 = "artist" ∧
    (cell.fire june2026 (related .intermediary)).1 = "commercial-intermediary" ∧
    (cell.fire june2026 (related .disabled)).1 = "special-employment-centre" ∧
    (cell.fire june2026 (related .detainee)).1 = "minor-in-detention" ∧
    (cell.fire june2026 (related .resident)).1 = "health-resident" ∧
    (cell.fire june2026 (related .lawyer)).1 = "lawyer-in-firm" ∧
    (cell.fire june2026 (related .declared)).1 = "special-by-law" ∧
    (cell.fire june2026 (related .docker)).1 = "statute" ∧
    (cell.fire june2026 (related .performer)).1 = "performer" ∧
    (cell.fire june2026 (related .technician)).1 = "artistic-technician" ∧
    (cell.fire june2026 (placed .apart)).1 = "sector-apart" ∧
    (cell.fire june2026 (placed .category)).1 = "category-apart" ∧
    (cell.fire june2026 (placed .nightRisk)).1 = "night-activity" ∧
    (cell.fire june2026 (related .partTime)).1 = "part-time" ∧
    (cell.fire june2026 (related .apprenticeFirst)).1 = "apprenticeship" ∧
    (cell.fire june2026 (related .apprenticeLater)).1 = "apprenticeship" ∧
    (cell.fire june2026 (related .alternanceFirst)).1 = "training-in-alternation" ∧
    (cell.fire june2026 (related .alternanceSecond)).1 = "training-in-alternation" ∧
    (cell.fire june2026 (related .practice)).1 = "professional-practice" ∧
    (cell.fire june2026 (during .reduction)).1 = "temporary-measure" ∧
    (cell.fire june2026 (during .majeure)).1 = "temporary-measure" ∧
    (cell.fire june2026 (during .suspension)).1 = "temporary-measure" ∧
    (cell.fire june2026 (during .earlier)).1 = "earlier-procedure" ∧
    (cell.fire june2026 (worker 17 false)).1 = "under-eighteen" ∧
    (cell.fire june2026 (worker 30 true)).1 = "night-worker" ∧
    (cell.fire june2026 (worker 30 false)).1 = "statute" := by
  and_intros <;> rfl

/-- Letter h) of article 2.1 is «(Derogada)» in the wording of 26 February 2017, names the port
dockers again in that of 24 March 2017, and is «(Derogada)» again in that of 14 May 2017: a port
docker has the branch of the special relationship only while the letter names them. -/
theorem dockers_on_each_side_of_the_repeals :
    (cell.fire { year := 2017, month := 2, day := 25 } (related .docker)).1 = "port-docker" ∧
    (cell.fire { year := 2017, month := 2, day := 26 } (related .docker)).1 = "statute" ∧
    (cell.fire { year := 2017, month := 3, day := 23 } (related .docker)).1 = "statute" ∧
    (cell.fire { year := 2017, month := 3, day := 24 } (related .docker)).1 = "port-docker" ∧
    (cell.fire { year := 2017, month := 5, day := 13 } (related .docker)).1 = "port-docker" ∧
    (cell.fire { year := 2017, month := 5, day := 14 } (related .docker)).1 = "statute" := by
  and_intros <;> rfl

/-- Once letter h) is repealed, a port docker of 17 has the limits of any worker under eighteen. -/
theorem docker_under_eighteen_after_the_repeal :
    (cell.fire june2018
      { age := 17, nightWorker := false, relation := .docker, sector := .usual
        measure := .regular, emergency := false }).1 = "under-eighteen" := by
  and_intros <;> rfl

/-- Article 34.7 names professional categories from 13 March 2019: the day before, a worker in a
category and in no sector or work set apart has the general answer, and on that day the branch of
the categories. -/
theorem categories_from_13_march_2019 :
    (cell.fire { year := 2019, month := 3, day := 12 } (placed .category)).1 = "statute" ∧
    (cell.fire { year := 2019, month := 3, day := 13 } (placed .category)).1 =
      "category-apart" := by
  and_intros <;> rfl

/-- The Government's extensions and limits are not in the mirror: the answer for a sector or work
set apart, for a category and for night work in an activity of article 36.1 is a gap. -/
theorem sectors_set_apart_are_a_gap :
    (cell.fire y2016 (placed .apart)).2 = .undetermined [sectorGap1] ∧
    (cell.fire june2026 (placed .apart)).2 = .undetermined [sectorGap5] ∧
    (cell.fire june2026 (placed .category)).2 = .undetermined [sectorGap5] ∧
    (cell.fire june2026 (placed .nightRisk)).2 = .undetermined [riskGap] := by
  and_intros <;> rfl

/-- A part-time worker in a sector set apart has the branch of the sector, whose rules may change
the limits from which the part-time limits are drawn. -/
theorem part_time_in_a_sector_apart :
    (cell.fire june2026
      { age := 30, nightWorker := false, relation := .partTime, sector := .apart
        measure := .regular, emergency := false }).1 = "sector-apart" := by
  and_intros <;> rfl

/-- A part-time worker's hours stay below those of a comparable full-time worker, a fact the
question does not give, and no overtime is allowed: both the normal working time and the most
turn on that fact. Overtime starts where it does for every worker. -/
theorem part_time_hours_turn_on_a_comparable_worker :
    (cell.fire june2026 (related .partTime)).1 = "part-time" ∧
    ((cell.fire june2026 (related .partTime)).2.map (·.normal)).value? =
      some (.undetermined [comparable]) ∧
    ((cell.fire june2026 (related .partTime)).2.map (·.overtime)).value? =
      some
        (.determined [{ amount := { count := 40, unit := .hour }, per := .week }]
          [extra, ordinary19]) ∧
    ((cell.fire june2026 (related .partTime)).2.map (·.maximum)).value? =
      some (.undetermined [comparable]) := by
  and_intros <;> rfl

/-- Article 12.4 c) lets a part-time worker work the hours of article 35.3, which count neither
towards the maximum ordinary working time nor towards the most overtime: the most is then that
of every worker, which no provision states. -/
theorem part_time_hours_against_disasters :
    ((cell.fire june2026 (contracted .partTime 30 true .regular)).2.map (·.maximum)).value? =
      some (.noRule searches [partExtra6, disasters]) := by
  and_intros <;> rfl

/-- The bar on overtime stays for a part-time worker under eighteen, whom article 6.3 bars from
overtime with no exception, and while the company applies a measure of article 47, whose bar
article 47.7 d) gives with no exception either. -/
theorem part_time_bars_that_stay :
    ((cell.fire june2026 (contracted .partTime 17 true .regular)).2.map (·.maximum)).value? =
      some (.undetermined [comparable]) ∧
    ((cell.fire june2026 (contracted .partTime 30 true .reduction)).2.map
      (·.maximum)).value? = some (.undetermined [comparable]) ∧
    ((cell.fire june2026 (contracted .partTime 30 true .earlier)).2.map
      (·.maximum)).value? = some (.undetermined [earlierGap]) := by
  and_intros <;> rfl

/-- Until 30 December 2021, article 47.2 bars overtime while working time is reduced «salvo fuerza
mayor»: a part-time worker on hours against disasters for force majeure may work them, and one
whose hours are not for force majeure may not. -/
theorem part_time_and_force_majeure_in_2016 :
    ((cell.fire y2016 (contracted .partTime 30 true .majeure)).2.map (·.maximum)).value? =
      some (.noRule searches [partExtra1, disasters]) ∧
    ((cell.fire y2016 (contracted .partTime 30 true .reduction)).2.map (·.maximum)).value? =
      some (.undetermined [comparable]) := by
  and_intros <;> rfl

/-- A contract for training and apprenticeship in its first year: seventy-five per cent of the
forty hours a week, thirty, and nine ordinary hours a day, with no overtime. -/
theorem apprenticeship_first_year :
    ((cell.fire y2016 (related .apprenticeFirst)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 30, unit := .hour }, per := .week }]
          [daily, share1]) ∧
    ((cell.fire y2016 (related .apprenticeFirst)).2.map (·.maximum)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 30, unit := .hour }, per := .week }]
          [daily, share1, trainBar1]) := by
  and_intros <;> rfl

/-- In the second and third years: eighty-five per cent of the forty hours, thirty-four. -/
theorem apprenticeship_later_years :
    ((cell.fire june2020 (related .apprenticeLater)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 34, unit := .hour }, per := .week }]
          [daily19, share5]) := by
  and_intros <;> rfl

/-- An apprentice of 17 has the eight hours a day of article 34.3, and a night worker on the
contract the eight hours of article 36.1. -/
theorem apprenticeship_under_eighteen_and_at_night :
    ((cell.fire january2022 (contracted .apprenticeFirst 17 false .regular)).2.map
      (·.maximum)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 30, unit := .hour }, per := .week }]
          [minors19, minorsExtra, share6, trainBar6]) ∧
    ((cell.fire y2016
      { age := 30, nightWorker := true, relation := .apprenticeLater, sector := .usual
        measure := .regular, emergency := false }).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 34, unit := .hour }, per := .week }]
          [night, share1]) := by
  and_intros <;> rfl

/-- On hours against disasters an adult apprentice by day may work overtime, as article 11.2 f)
lets them, save while a measure of article 47 bars it. -/
theorem apprenticeship_hours_against_disasters :
    ((cell.fire january2022 (contracted .apprenticeFirst 30 true .regular)).2.map
      (·.maximum)).value? = some (.noRule searches [trainBar6, disasters]) ∧
    ((cell.fire january2022 (contracted .apprenticeFirst 30 true .suspension)).2.map
      (·.maximum)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 30, unit := .hour }, per := .week }]
          [daily19, share6, trainBar6]) := by
  and_intros <;> rfl

/-- Article 11 as worded on 30 March 2022 sets the contracts for training in alternation and for
professional practice in place of the contract for training and apprenticeship: on 29 March 2022
an apprentice has thirty hours a week, and from 30 March the rules of their contract are in a norm
the mirror does not hold; a contract for training in alternation has the answer of an ordinary
contract the day before and its own branch from that day. -/
theorem training_contracts_on_30_march_2022 :
    ((cell.fire { year := 2022, month := 3, day := 29 } (related .apprenticeFirst)).2.map
      (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 30, unit := .hour }, per := .week }]
          [daily19, share6]) ∧
    (cell.fire reform (related .apprenticeFirst)).2 = .undetermined [apprenticeGap] ∧
    (cell.fire june2026 (related .apprenticeLater)).2 = .undetermined [apprenticeGap] ∧
    (cell.fire { year := 2022, month := 3, day := 29 } (related .alternanceFirst)).1 =
      "statute" ∧
    (cell.fire reform (related .alternanceFirst)).1 = "training-in-alternation" := by
  and_intros <;> rfl

/-- A contract for training in alternation: sixty-five per cent of the forty hours in the first
year, twenty-six, and eighty-five per cent in the second, thirty-four, with no overtime. -/
theorem alternation_hours :
    ((cell.fire june2026 (related .alternanceFirst)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 26, unit := .hour }, per := .week }]
          [daily19, alternationShare7]) ∧
    ((cell.fire june2026 (related .alternanceFirst)).2.map (·.maximum)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 26, unit := .hour }, per := .week }]
          [daily19, alternationShare7, alternationBar7]) ∧
    ((cell.fire reform (related .alternanceSecond)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 34, unit := .hour }, per := .week }]
          [daily19, alternationShare7]) := by
  and_intros <;> rfl

/-- Article 11.2 k) lets night work by way of exception: a night worker on the contract has the
eight hours of article 36.1. -/
theorem alternation_at_night :
    ((cell.fire june2026
      { age := 30, nightWorker := true, relation := .alternanceFirst, sector := .usual
        measure := .regular, emergency := false }).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 26, unit := .hour }, per := .week }]
          [night, alternationNight7, alternationShare7]) := by
  and_intros <;> rfl

/-- A contract for professional practice: the ordinary limits, and no overtime save the hours of
article 35.3, so the ordinary limits are the most. -/
theorem professional_practice :
    ((cell.fire june2026 (related .practice)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [daily19, ordinary19]) ∧
    ((cell.fire june2026 (related .practice)).2.map (·.maximum)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [daily19, practiceBar7, ordinary19]) ∧
    ((cell.fire june2026 (contracted .practice 30 true .regular)).2.map (·.maximum)).value? =
      some (.noRule searches [practiceBar7, disasters]) := by
  and_intros <;> rfl

/-- While the company reduces working time under article 47.2 as worded until 30 December 2021,
no overtime may be worked, so the ordinary limits are the most. -/
theorem measure_of_article_47_in_2016 :
    ((cell.fire y2016 (during .reduction)).2.map (·.maximum)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [layoffBan1, daily, ordinary]) ∧
    Same.same ((cell.fire y2016 (during .reduction)).2.map (·.normal))
      ((cell.standard y2016).2.map (·.normal)) = true := by
  and_intros <;> rfl

/-- From 31 December 2021, article 47.7 d) bars overtime while the procedure applies, a suspension
of contracts and hours for force majeure included: the day before, they have the general answer. -/
theorem measure_of_article_47_from_31_december_2021 :
    (cell.fire { year := 2021, month := 12, day := 30 } (during .suspension)).1 = "statute" ∧
    (cell.fire { year := 2021, month := 12, day := 31 } (during .suspension)).1 =
      "temporary-measure" ∧
    (cell.fire { year := 2021, month := 12, day := 30 } (during .majeure)).1 = "statute" ∧
    (cell.fire { year := 2021, month := 12, day := 31 } (during .majeure)).1 =
      "temporary-measure" ∧
    ((cell.fire june2026 (during .suspension)).2.map (·.maximum)).value? =
      some
        (.determined
          [{ amount := { count := 9, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [layoffBan6, daily19, ordinary19]) := by
  and_intros <;> rfl

/-- A worker under eighteen or a night worker keeps their own limits while a measure applies,
which bar overtime already. -/
theorem measure_and_the_classes_that_bar_overtime :
    (cell.fire june2026
      { age := 17, nightWorker := false, relation := .common, sector := .usual
        measure := .reduction, emergency := false }).1 = "under-eighteen" ∧
    (cell.fire june2026
      { age := 30, nightWorker := true, relation := .common, sector := .usual
        measure := .reduction, emergency := false }).1 = "night-worker" := by
  and_intros <;> rfl

/-- A procedure that the tenth transitional provision leaves under the rules of its day: the
normal working time and the start of overtime are those of article 34 and 35.1, and the most
waits on the rules of that day. -/
theorem earlier_procedure :
    ((cell.fire june2026 (during .earlier)).2.map (·.maximum)).value? =
      some (.undetermined [earlierGap]) ∧
    Same.same ((cell.fire june2026 (during .earlier)).2.map (·.normal))
      ((cell.standard june2026).2.map (·.normal)) = true := by
  and_intros <;> rfl

/-- Article 35.3 changes nothing for the standard worker, whose most no provision states anyway. -/
theorem hours_against_disasters_change_nothing_for_the_standard_worker :
    (cell.fire june2026 (contracted .common 30 true .regular)).1 = "statute" ∧
    Same.same (cell.fire june2026 (contracted .common 30 true .regular)).2
      (cell.standard june2026).2 = true := by
  and_intros <;> rfl

/-- Letter e) of article 2.1 names the artists in the performing, audiovisual and musical arts
and their technical and auxiliary staff from 31 March 2022: the day before, they have the answer of
an ordinary contract. Whether an artist in public shows is among them is left to a person. -/
theorem artists_on_31_march_2022 :
    (cell.fire reform (related .performer)).1 = "statute" ∧
    (cell.fire { year := 2022, month := 3, day := 31 } (related .performer)).1 = "performer" ∧
    (cell.fire reform (related .technician)).1 = "statute" ∧
    (cell.fire { year := 2022, month := 3, day := 31 } (related .technician)).1 =
      "artistic-technician" ∧
    (cell.fire reform (related .artist)).2 = .undetermined [showGap] ∧
    (cell.fire { year := 2022, month := 3, day := 31 } (related .artist)).2 =
      .undetermined [stageHuman, stageGap] := by
  and_intros <;> rfl

/-- The relations outside the Statute's ordinary contracts have their own branches, whatever the
worker's age, sector or work. -/
theorem relations_of_their_own :
    (cell.fire june2026 (related .manager)).2 = .undetermined [seniorGap] ∧
    (cell.fire june2026 (related .civilServant)).2 = .undetermined [servantGap] ∧
    (cell.fire june2026 (related .courtOfficial)).2 = .undetermined [weeklyGap, stateGap] ∧
    (cell.fire june2026
      { age := 17, nightWorker := false, relation := .civilServant, sector := .usual
        measure := .regular, emergency := false }).1 = "civil-servant" ∧
    (cell.fire june2026
      { age := 30, nightWorker := false, relation := .artist, sector := .apart
        measure := .regular, emergency := false }).1 = "artist" := by
  and_intros <;> rfl

/-- No limit read turns on how many days a week the worker works: six days give the answer of
five. -/
theorem six_days_a_week :
    Same.same (cell.answer june2026 { age := 30, daysPerWeek := 6 })
      (cell.answer june2026 standardWorker) = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.LaborWorkingHours
