import OWL.World.CU.Cells.LaborAnnualLeave.Encoding

/-!
# Cuba's annual leave: cases

Each case is a theorem that the kernel checks. The dates and the days of leave are written out, so
that a change to the encoding makes a case fail.
-/

namespace OWL.World.CU.Cells.LaborAnnualLeave

open OWL OWL.Topics.Labor.AnnualLeave.V1

/-- A day under Ley 116/2013. -/
def june2020 : Date := { year := 2020, month := 6, day := 1 }

/-- A day under Ley 189/2026. -/
def december2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The standard worker has thirty calendar days under Ley 116/2013, by article 101. -/
theorem standard_worker_under_ley_116 :
    (cell.standard june2020).2 =
      .determined { leave := { count := 30, unit := .day } } [month2014] := by
  and_intros <;> rfl

/-- The standard worker has thirty calendar days under Ley 189/2026, by article 238. -/
theorem standard_worker_under_ley_189 :
    (cell.standard december2026).2 =
      .determined { leave := { count := 30, unit := .day } } [month2026, thirty2026] := by
  and_intros <;> rfl

/-- The first day the cell covers has the month of leave. -/
theorem first_day_has_the_month :
    (cell.standard { year := 2014, month := 6, day := 18 }).1 = "month-of-leave" ∧
    (cell.answer { year := 2014, month := 6, day := 18 } standardWorker).value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- The day before the first is outside the cell. -/
theorem day_before_is_outside :
    (cell.standard { year := 2014, month := 6, day := 17 }).1 = "outside-coverage" ∧
    isPartial (cell.answer { year := 2014, month := 6, day := 17 } standardWorker) = true := by
  and_intros <;> rfl

/-- On the last day of Ley 116/2013 the answer still rests on its article 101. -/
theorem last_day_of_ley_116 :
    (cell.standard { year := 2026, month := 9, day := 24 }).2 =
      .determined { leave := { count := 30, unit := .day } } [month2014] := by
  and_intros <;> rfl

/-- On the first day of Ley 189/2026 the answer rests on its article 238. -/
theorem first_day_of_ley_189 :
    (cell.standard { year := 2026, month := 9, day := 25 }).2 =
      .determined { leave := { count := 30, unit := .day } } [month2026, thirty2026] := by
  and_intros <;> rfl

/-- Under Ley 116/2013 less than eleven months of work gives leave in proportion. -/
theorem fewer_months_under_ley_116 :
    (cell.fire june2020
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "under-eleven-months" ∧
    (cell.fire june2020
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).2 =
      .undetermined [part2014] := by
  and_intros <;> rfl

/-- Under Ley 189/2026 too. -/
theorem fewer_months_under_ley_189 :
    (cell.fire december2026
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "under-eleven-months" ∧
    (cell.fire december2026
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).2 =
      .undetermined [part2026] := by
  and_intros <;> rfl

/-- Under Ley 189/2026 part-time work gives leave in proportion. -/
theorem part_time_under_ley_189 :
    (cell.fire december2026
      { underElevenMonths := false, partTime := true, keptAtWork := false
        regime := .ordinary }).1 =
      "part-time" ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := true, keptAtWork := false
        regime := .ordinary }).2 =
      .undetermined [hours2026] := by
  and_intros <;> rfl

/-- Until 24 September 2026 a part-time worker who works eleven months has the month. -/
theorem part_time_under_ley_116 :
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := true, keptAtWork := false
        regime := .ordinary }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := true, keptAtWork := false
        regime := .ordinary }).2.value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Under Ley 189/2026 a part-time worker who works less than eleven months is answered as a
part-time worker. -/
theorem part_time_and_fewer_months :
    (cell.fire december2026
      { underElevenMonths := true, partTime := true, keptAtWork := false
        regime := .ordinary }).1 =
      "part-time" ∧
    (cell.fire december2026
      { underElevenMonths := true, partTime := true, keptAtWork := false
        regime := .ordinary }).2 =
      .undetermined [hours2026] := by
  and_intros <;> rfl

/-- Under Ley 116/2013 a natural person as employer guarantees seven calendar days. -/
theorem natural_person_under_ley_116 :
    (cell.fire june2020
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire june2020
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } := by
  and_intros <;> rfl

/-- The seven days last until 24 September 2026. -/
theorem natural_person_on_the_last_day :
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } := by
  and_intros <;> rfl

/-- From 25 September 2026 the worker of a natural person has the month, like any other. -/
theorem natural_person_under_ley_189 :
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Under Ley 116/2013 the seven days of article 74 hold for who works less than eleven months. -/
theorem natural_person_and_fewer_months :
    (cell.fire june2020
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire june2020
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } := by
  and_intros <;> rfl

/-- Under Ley 189/2026 the worker of a natural person who works less than eleven months has leave
in proportion. -/
theorem natural_person_and_fewer_months_under_ley_189 :
    (cell.fire december2026
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "under-eleven-months" ∧
    (cell.fire december2026
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2 =
      .undetermined [part2026] := by
  and_intros <;> rfl

/-- Under Ley 189/2026 the part-time worker of a natural person has leave in proportion. -/
theorem natural_person_and_part_time :
    (cell.fire december2026
      { underElevenMonths := false, partTime := true, keptAtWork := false
        regime := .naturalPerson }).1 =
      "part-time" ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := true, keptAtWork := false
        regime := .naturalPerson }).2 =
      .undetermined [hours2026] := by
  and_intros <;> rfl

/-- Under Ley 116/2013 article 74 answers for the worker of a natural person who is kept at work.
-/
theorem natural_person_and_kept_at_work :
    (cell.fire june2020
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire june2020
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } := by
  and_intros <;> rfl

/-- Under Ley 189/2026 the worker of a natural person who is kept at work rests fifteen days. -/
theorem natural_person_and_kept_at_work_under_ley_189 :
    (cell.fire december2026
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .naturalPerson }).1 =
      "kept-at-work" ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 15, unit := .day } } := by
  and_intros <;> rfl

/-- Under Ley 116/2013 who is kept at work rests seven days at least. -/
theorem kept_at_work_under_ley_116 :
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "kept-at-work" ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).2.value? =
      some { leave := { count := 7, unit := .day } } := by
  and_intros <;> rfl

/-- Under Ley 189/2026 who is kept at work rests fifteen days at least. -/
theorem kept_at_work_under_ley_189 :
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "kept-at-work" ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).2.value? =
      some { leave := { count := 15, unit := .day } } := by
  and_intros <;> rfl

/-- Under Ley 116/2013 no text ranks the proportion and the seven days of who is kept at work. -/
theorem fewer_months_and_kept_at_work_conflict :
    (cell.fire june2020
      { underElevenMonths := true, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "conflict" ∧
    isPartial (cell.fire june2020
      { underElevenMonths := true, partTime := false, keptAtWork := true
        regime := .ordinary }).2 =
      true := by
  and_intros <;> rfl

/-- Under Ley 189/2026 no text ranks the proportion and the fifteen days either. -/
theorem fewer_months_and_kept_at_work_conflict_under_ley_189 :
    (cell.fire december2026
      { underElevenMonths := true, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "conflict" ∧
    isPartial (cell.fire december2026
      { underElevenMonths := true, partTime := false, keptAtWork := true
        regime := .ordinary }).2 =
      true := by
  and_intros <;> rfl

/-- Nor does one for a part-time worker who is kept at work. -/
theorem part_time_and_kept_at_work_conflict :
    (cell.fire december2026
      { underElevenMonths := false, partTime := true, keptAtWork := true
        regime := .ordinary }).1 =
      "conflict" ∧
    isPartial (cell.fire december2026
      { underElevenMonths := false, partTime := true, keptAtWork := true
        regime := .ordinary }).2 =
      true := by
  and_intros <;> rfl

/-- The two armed ministries wait for their own rules under Ley 116/2013. -/
theorem armed_institutions_under_ley_116 :
    (cell.fire june2020
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).1 =
      "armed-institutions" ∧
    (cell.fire june2020
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).2 =
      .undetermined [armedGap2014] := by
  and_intros <;> rfl

/-- They do under Ley 189/2026. -/
theorem armed_institutions_under_ley_189 :
    (cell.fire december2026
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).1 =
      "armed-institutions" ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).2 =
      .undetermined [armedGap2026] := by
  and_intros <;> rfl

/-- Under Ley 116/2013 the rules of the two ministries come first for who works less than eleven
months and is kept at work. -/
theorem armed_institutions_come_first_under_ley_116 :
    (cell.fire june2020
      { underElevenMonths := true, partTime := false, keptAtWork := true
        regime := .armedInstitutions }).1 =
      "armed-institutions" ∧
    (cell.fire june2020
      { underElevenMonths := true, partTime := false, keptAtWork := true
        regime := .armedInstitutions }).2 =
      .undetermined [armedGap2014] := by
  and_intros <;> rfl

/-- Under Ley 189/2026 they come first too, with part-time work as well. -/
theorem armed_institutions_come_first_under_ley_189 :
    (cell.fire december2026
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .armedInstitutions }).1 =
      "armed-institutions" ∧
    (cell.fire december2026
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .armedInstitutions }).2 =
      .undetermined [armedGap2026] := by
  and_intros <;> rfl

/-- Under Ley 189/2026 a prisoner who works has the month of Decreto-Ley 81/2023, the specific norm
to which article 447.1 leaves that work. -/
theorem prisoner_under_ley_189 :
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).1 =
      "prisoner" ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).2 =
      .determined { leave := { count := 30, unit := .day } } [prisonNorm2026, month2024] := by
  and_intros <;> rfl

/-- On 17 March 2024 Decreto-Ley 81/2023 gives a prisoner who works the month. The day before, the
text leaves the leave open. -/
theorem prisoner_on_each_side_of_decreto_ley_81 :
    (cell.fire { year := 2024, month := 3, day := 16 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).1 =
      "prisoner" ∧
    (cell.fire { year := 2024, month := 3, day := 16 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).2 =
      .undetermined [prisonOpen2022] ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).1 =
      "prisoner" ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).2 =
      .determined { leave := { count := 30, unit := .day } } [month2024] := by
  and_intros <;> rfl

/-- Until 28 November 2022 the point is what the Penal Code of 1987 lists for prisoners, and from
the next day which rights of the labour code Ley 152/2022 makes applicable. -/
theorem prisoner_on_each_side_of_ley_152 :
    (cell.fire { year := 2014, month := 6, day := 18 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).1 =
      "prisoner" ∧
    (cell.fire { year := 2014, month := 6, day := 18 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).2 =
      .undetermined [prisonOpen1999] ∧
    (cell.fire { year := 2022, month := 11, day := 28 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).2 =
      .undetermined [prisonOpen1999] ∧
    (cell.fire { year := 2022, month := 11, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).2 =
      .undetermined [prisonOpen2022] := by
  and_intros <;> rfl

/-- Before 17 March 2024 the point is open whatever the hours, the months worked or the agreement to
stay at work. -/
theorem prisoner_before_the_decree_law_comes_first :
    (cell.fire june2020
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .prisoner }).1 =
      "prisoner" ∧
    (cell.fire june2020
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .prisoner }).2 =
      .undetermined [prisonOpen1999] := by
  and_intros <;> rfl

/-- A prisoner who works less than eleven months has leave in proportion, under both codes. -/
theorem prisoner_with_fewer_months :
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .prisoner }).1 =
      "prisoner-under-eleven-months" ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .prisoner }).2 =
      .undetermined [prisonShare] ∧
    (cell.fire december2026
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .prisoner }).1 =
      "prisoner-under-eleven-months" ∧
    (cell.fire december2026
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .prisoner }).2 =
      .undetermined [prisonShare] := by
  and_intros <;> rfl

/-- Whether a prisoner can be kept at work instead of the leave is left to a person, under both
codes. -/
theorem prisoner_kept_at_work :
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .prisoner }).1 =
      "prisoner-kept-at-work" ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .prisoner }).2 =
      .undetermined [prisonKept] ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .prisoner }).1 =
      "prisoner-kept-at-work" ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .prisoner }).2 =
      .undetermined [prisonKept] := by
  and_intros <;> rfl

/-- Decreto-Ley 81/2023 counts the months worked and not the hours of a day, so a prisoner who works
part-time for eleven months has the month. -/
theorem prisoner_part_time :
    (cell.fire december2026
      { underElevenMonths := false, partTime := true, keptAtWork := false
        regime := .prisoner }).1 =
      "prisoner" ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := true, keptAtWork := false
        regime := .prisoner }).2.value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- The month of prisoners holds on each side of 3 September 2026 and on the last day of Ley
116/2013. -/
theorem prisoner_on_the_last_days :
    (cell.fire { year := 2026, month := 9, day := 2 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).1 =
      "prisoner" ∧
    (cell.fire { year := 2026, month := 9, day := 2 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire { year := 2026, month := 9, day := 3 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).1 =
      "prisoner" ∧
    (cell.fire { year := 2026, month := 9, day := 3 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).1 =
      "prisoner" ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .prisoner }).2.value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- From 17 March 2024 the prisoners whom the ministry of the armed forces rules wait for its norms,
whatever their hours or months. Before, they are answered as any prisoner. -/
theorem prisoner_of_the_armed_forces :
    (cell.fire { year := 2024, month := 3, day := 16 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedForcesPrisoner }).1 =
      "prisoner" ∧
    (cell.fire { year := 2024, month := 3, day := 16 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedForcesPrisoner }).2 =
      .undetermined [prisonOpen2022] ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedForcesPrisoner }).1 =
      "armed-forces-prisoner" ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedForcesPrisoner }).2 =
      .undetermined [prisonForcesGap] ∧
    (cell.fire december2026
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .armedForcesPrisoner }).1 =
      "armed-forces-prisoner" ∧
    (cell.fire december2026
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .armedForcesPrisoner }).2 =
      .undetermined [prisonForcesGap] := by
  and_intros <;> rfl

/-- A seafarer with a foreign shipowner waits for a specific norm from 25 September 2026. -/
theorem seafarer_under_ley_189 :
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .seafarer }).1 =
      "seafarer" ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .seafarer }).2 =
      .undetermined [seaGap] := by
  and_intros <;> rfl

/-- A seafarer with a foreign shipowner waits for norms that the mirror does not hold from the first
day of the cell. On 9 July 2020 Resolución 467/2019 changes which ones. -/
theorem seafarer_on_each_side_of_resolucion_467 :
    (cell.fire { year := 2014, month := 6, day := 18 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .seafarer }).1 =
      "seafarer" ∧
    (cell.fire { year := 2014, month := 6, day := 18 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .seafarer }).2 =
      .undetermined [seaGap2014] ∧
    (cell.fire { year := 2020, month := 7, day := 8 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .seafarer }).2 =
      .undetermined [seaGap2014] ∧
    (cell.fire { year := 2020, month := 7, day := 9 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .seafarer }).1 =
      "seafarer" ∧
    (cell.fire { year := 2020, month := 7, day := 9 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .seafarer }).2 =
      .undetermined [seaGap] ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .seafarer }).2 =
      .undetermined [seaGap] := by
  and_intros <;> rfl

/-- Under Ley 116/2013 those norms come first whatever the hours, the months worked or the agreement
to stay at work. -/
theorem seafarer_comes_first_under_ley_116 :
    (cell.fire june2020
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .seafarer }).1 =
      "seafarer" ∧
    (cell.fire june2020
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .seafarer }).2 =
      .undetermined [seaGap2014] := by
  and_intros <;> rfl

/-- A seafarer with a foreign shipowner waits for that norm whatever the hours or the months
worked. -/
theorem seafarer_comes_first :
    (cell.fire december2026
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .seafarer }).1 =
      "seafarer" ∧
    (cell.fire december2026
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .seafarer }).2 =
      .undetermined [seaGap] := by
  and_intros <;> rfl

/-- Who works abroad waits for a specific norm from 25 September 2026. -/
theorem working_abroad_under_ley_189 :
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .workingAbroad }).1 =
      "working-abroad" ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .workingAbroad }).2 =
      .undetermined [abroadGap] := by
  and_intros <;> rfl

/-- Who works abroad has the general answer until 24 September 2026. -/
theorem working_abroad_under_ley_116 :
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .workingAbroad }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .workingAbroad }).2.value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Who works abroad waits for that norm whatever the hours or the months worked. -/
theorem working_abroad_comes_first :
    (cell.fire december2026
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .workingAbroad }).1 =
      "working-abroad" ∧
    (cell.fire december2026
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .workingAbroad }).2 =
      .undetermined [abroadGap] := by
  and_intros <;> rfl

/-- On 24 September 2026 no norm read gives a leave to a foreigner who is not a permanent
resident, and nothing is assumed. -/
theorem not_permanent_resident_on_the_last_day_of_ley_116 :
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .notPermanentResident }).1 =
      "not-permanent-resident" ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .notPermanentResident }).2 =
      .undetermined [residentGap] := by
  and_intros <;> rfl

/-- On 25 September 2026 a foreigner under one of the five classifications of the Code has the
month. -/
theorem not_permanent_resident_on_the_first_day_of_ley_189 :
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .notPermanentResident }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .notPermanentResident }).2.value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Until 24 September 2026 a foreigner who is not a permanent resident is outside the Code whatever
the hours, the months worked or the agreement to stay at work. -/
theorem not_permanent_resident_comes_first_under_ley_116 :
    (cell.fire june2020
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .notPermanentResident }).1 =
      "not-permanent-resident" ∧
    (cell.fire june2020
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .notPermanentResident }).2 =
      .undetermined [residentGap] := by
  and_intros <;> rfl

/-- Under Ley 189/2026 the other exceptions reach a foreigner under one of the five classifications
as they reach any worker. -/
theorem not_permanent_resident_in_the_exceptions_of_ley_189 :
    (cell.fire december2026
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .notPermanentResident }).1 =
      "under-eleven-months" ∧
    (cell.fire december2026
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .notPermanentResident }).2 =
      .undetermined [part2026] ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := true, keptAtWork := false
        regime := .notPermanentResident }).1 =
      "part-time" ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := true, keptAtWork := false
        regime := .notPermanentResident }).2 =
      .undetermined [hours2026] ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .notPermanentResident }).1 =
      "kept-at-work" ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .notPermanentResident }).2.value? =
      some { leave := { count := 15, unit := .day } } := by
  and_intros <;> rfl

/-- A foreigner under none of the five classifications is outside the Code of 2014 on its last day
and outside the one of 2026 from its first. -/
theorem unlisted_foreigner_on_each_side_of_the_new_code :
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .unlistedForeigner }).1 =
      "not-permanent-resident" ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .unlistedForeigner }).2 =
      .undetermined [residentGap] ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .unlistedForeigner }).1 =
      "unlisted-foreigner" ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .unlistedForeigner }).2 =
      .undetermined [unlistedGap] := by
  and_intros <;> rfl

/-- No other exception of the Code of 2026 reaches that foreigner, and no answer is a conflict. -/
theorem unlisted_foreigner_comes_first :
    (cell.fire december2026
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .unlistedForeigner }).1 =
      "unlisted-foreigner" ∧
    (cell.fire december2026
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .unlistedForeigner }).2 =
      .undetermined [unlistedGap] := by
  and_intros <;> rfl

/-- Until 27 June 2014 the holder of such a post waits for a resolution of 2003. From the next day
the text leaves open whether the company alone sets the leave. -/
theorem foreign_investment_post_on_each_side_of_ley_118 :
    (cell.fire { year := 2014, month := 6, day := 18 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire { year := 2014, month := 6, day := 27 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).2 =
      .undetermined [postGap] ∧
    (cell.fire { year := 2014, month := 6, day := 28 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire { year := 2014, month := 6, day := 28 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).2 =
      .undetermined [postOpen] := by
  and_intros <;> rfl

/-- The point stays open under each regulation, until 24 September 2026. From the next day the
labour code applies to the person, who is under one of its five classifications, and gives the
month. -/
theorem foreign_investment_post_on_each_side_of_the_new_code :
    (cell.fire { year := 2018, month := 8, day := 31 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire { year := 2018, month := 8, day := 31 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).2 =
      .undetermined [postOpen] ∧
    (cell.fire { year := 2018, month := 9, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire { year := 2018, month := 9, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).2 =
      .undetermined [postOpen] ∧
    (cell.fire { year := 2020, month := 12, day := 31 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire { year := 2020, month := 12, day := 31 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).2 =
      .undetermined [postOpen] ∧
    (cell.fire { year := 2021, month := 1, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire { year := 2021, month := 1, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).2 =
      .undetermined [postOpen] ∧
    (cell.fire { year := 2026, month := 9, day := 2 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire { year := 2026, month := 9, day := 2 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).2 =
      .undetermined [postOpen] ∧
    (cell.fire { year := 2026, month := 9, day := 3 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire { year := 2026, month := 9, day := 3 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).2 =
      .undetermined [postOpen] ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).2 =
      .undetermined [postOpen] ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).2.value? =
      some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- The point is open whatever the hours, the months worked or the agreement to stay at work. -/
theorem foreign_investment_post_comes_first_under_ley_118 :
    (cell.fire june2020
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .foreignInvestmentPost }).1 =
      "foreign-investment-post" ∧
    (cell.fire june2020
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .foreignInvestmentPost }).2 =
      .undetermined [postOpen] := by
  and_intros <;> rfl

/-- Under Ley 189/2026 the other exceptions reach the holder of such a post as they reach any
worker. -/
theorem foreign_investment_post_in_the_exceptions_of_ley_189 :
    (cell.fire december2026
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .foreignInvestmentPost }).1 =
      "under-eleven-months" ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := true, keptAtWork := false
        regime := .foreignInvestmentPost }).1 =
      "part-time" ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .foreignInvestmentPost }).1 =
      "kept-at-work" ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .foreignInvestmentPost }).2.value? =
      some { leave := { count := 15, unit := .day } } := by
  and_intros <;> rfl

/-- On each side of 28 June 2014 the other foreigners who are not permanent residents wait for the
law on foreigners. -/
theorem not_permanent_resident_on_each_side_of_ley_118 :
    (cell.fire { year := 2014, month := 6, day := 18 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .notPermanentResident }).1 =
      "not-permanent-resident" ∧
    (cell.fire { year := 2014, month := 6, day := 18 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .notPermanentResident }).2 =
      .undetermined [residentGap] ∧
    (cell.fire { year := 2014, month := 6, day := 27 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .notPermanentResident }).2 =
      .undetermined [residentGap] ∧
    (cell.fire { year := 2014, month := 6, day := 28 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .notPermanentResident }).2 =
      .undetermined [residentGap] ∧
    (cell.fire { year := 2014, month := 6, day := 18 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .unlistedForeigner }).2 =
      .undetermined [residentGap] := by
  and_intros <;> rfl

/-- From 18 to 27 June 2014 the other classes of Ley 116/2013 have the answers they have after. -/
theorem classes_of_ley_116_before_ley_118 :
    (cell.fire { year := 2014, month := 6, day := 27 }
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "under-eleven-months" ∧
    (cell.fire { year := 2014, month := 6, day := 27 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "kept-at-work" ∧
    (cell.fire { year := 2014, month := 6, day := 27 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2014, month := 6, day := 27 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire { year := 2014, month := 6, day := 27 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2014, month := 6, day := 27 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).1 =
      "armed-institutions" := by
  and_intros <;> rfl

/-- The month of leave does not change on 28 June 2014. -/
theorem standard_worker_on_the_first_day_of_ley_118 :
    (cell.standard { year := 2014, month := 6, day := 27 }).2 =
      .determined { leave := { count := 30, unit := .day } } [month2014] ∧
    (cell.standard { year := 2014, month := 6, day := 28 }).2 =
      .determined { leave := { count := 30, unit := .day } } [month2014] := by
  and_intros <;> rfl

/-- The staff supplied to foreign entities wait for a resolution that the mirror does not hold until
28 September 2015, and again from 31 May 2021 to 24 September 2026, whatever the hours or the months
worked. -/
theorem foreign_entity_staff_waits :
    (cell.fire { year := 2014, month := 6, day := 18 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).1 =
      "foreign-entity-staff" ∧
    (cell.fire { year := 2014, month := 6, day := 18 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).2 =
      .undetermined [staffGap2014] ∧
    (cell.fire { year := 2015, month := 9, day := 28 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).2 =
      .undetermined [staffGap2014] ∧
    (cell.fire { year := 2021, month := 5, day := 31 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).1 =
      "foreign-entity-staff" ∧
    (cell.fire { year := 2021, month := 5, day := 31 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).2 =
      .undetermined [staffGap2021] ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := true, partTime := true, keptAtWork := true
        regime := .foreignEntityStaff }).2 =
      .undetermined [staffGap2021] ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).2 =
      .undetermined [staffGap2021] := by
  and_intros <;> rfl

/-- From 29 September 2015 to 30 May 2021, and from 25 September 2026, the same staff have the leave
of any worker. -/
theorem foreign_entity_staff_under_the_general_legislation :
    (cell.fire { year := 2015, month := 9, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2015, month := 9, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire { year := 2021, month := 5, day := 30 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2021, month := 5, day := 30 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire june2020
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).1 =
      "under-eleven-months" ∧
    (cell.fire june2020
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).2 =
      .undetermined [part2014] ∧
    (cell.fire june2020
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .foreignEntityStaff }).1 =
      "kept-at-work" ∧
    (cell.fire june2020
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .foreignEntityStaff }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire december2026
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .foreignEntityStaff }).1 =
      "under-eleven-months" ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := true, keptAtWork := false
        regime := .foreignEntityStaff }).1 =
      "part-time" ∧
    (cell.fire december2026
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .foreignEntityStaff }).2.value? =
      some { leave := { count := 15, unit := .day } } := by
  and_intros <;> rfl

/-- On 28 June 2014 the standard worker, the worker kept at work and the worker of a natural person
have the answers they had. -/
theorem answers_unchanged_on_the_first_day_of_ley_118 :
    (cell.fire { year := 2014, month := 6, day := 28 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2014, month := 6, day := 28 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire { year := 2014, month := 6, day := 28 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "kept-at-work" ∧
    (cell.fire { year := 2014, month := 6, day := 28 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2014, month := 6, day := 28 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire { year := 2014, month := 6, day := 28 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2014, month := 6, day := 28 }
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "under-eleven-months" ∧
    (cell.fire { year := 2014, month := 6, day := 28 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).1 =
      "armed-institutions" := by
  and_intros <;> rfl

/-- On 29 September 2015 the standard worker, the worker kept at work and the worker of a natural
person have the answers they had. -/
theorem answers_unchanged_on_the_first_day_of_staff_rules :
    (cell.fire { year := 2015, month := 9, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2015, month := 9, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire { year := 2015, month := 9, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "kept-at-work" ∧
    (cell.fire { year := 2015, month := 9, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2015, month := 9, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire { year := 2015, month := 9, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2015, month := 9, day := 29 }
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "under-eleven-months" ∧
    (cell.fire { year := 2015, month := 9, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).1 =
      "armed-institutions" := by
  and_intros <;> rfl

/-- On 1 September 2018 the standard worker, the worker kept at work and the worker of a natural
person have the answers they had. -/
theorem answers_unchanged_on_the_first_day_of_resolucion_14 :
    (cell.fire { year := 2018, month := 9, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2018, month := 9, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire { year := 2018, month := 9, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "kept-at-work" ∧
    (cell.fire { year := 2018, month := 9, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2018, month := 9, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire { year := 2018, month := 9, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2018, month := 9, day := 1 }
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "under-eleven-months" ∧
    (cell.fire { year := 2018, month := 9, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).1 =
      "armed-institutions" := by
  and_intros <;> rfl

/-- On 9 July 2020 the standard worker, the worker kept at work and the worker of a natural person
have the answers they had. -/
theorem answers_unchanged_on_the_first_day_of_resolucion_467 :
    (cell.fire { year := 2020, month := 7, day := 9 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2020, month := 7, day := 9 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire { year := 2020, month := 7, day := 9 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "kept-at-work" ∧
    (cell.fire { year := 2020, month := 7, day := 9 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2020, month := 7, day := 9 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire { year := 2020, month := 7, day := 9 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2020, month := 7, day := 9 }
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "under-eleven-months" ∧
    (cell.fire { year := 2020, month := 7, day := 9 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).1 =
      "armed-institutions" := by
  and_intros <;> rfl

/-- On 1 January 2021 the standard worker, the worker kept at work and the worker of a natural
person have the answers they had. -/
theorem answers_unchanged_on_the_first_day_of_resolucion_33 :
    (cell.fire { year := 2021, month := 1, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2021, month := 1, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire { year := 2021, month := 1, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "kept-at-work" ∧
    (cell.fire { year := 2021, month := 1, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2021, month := 1, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire { year := 2021, month := 1, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2021, month := 1, day := 1 }
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "under-eleven-months" ∧
    (cell.fire { year := 2021, month := 1, day := 1 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).1 =
      "armed-institutions" := by
  and_intros <;> rfl

/-- On 31 May 2021 the standard worker, the worker kept at work and the worker of a natural person
have the answers they had. -/
theorem answers_unchanged_on_the_first_day_of_resolucion_61 :
    (cell.fire { year := 2021, month := 5, day := 31 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2021, month := 5, day := 31 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire { year := 2021, month := 5, day := 31 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "kept-at-work" ∧
    (cell.fire { year := 2021, month := 5, day := 31 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2021, month := 5, day := 31 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire { year := 2021, month := 5, day := 31 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2021, month := 5, day := 31 }
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "under-eleven-months" ∧
    (cell.fire { year := 2021, month := 5, day := 31 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).1 =
      "armed-institutions" := by
  and_intros <;> rfl

/-- On 29 November 2022 the standard worker, the worker kept at work and the worker of a natural
person have the answers they had. -/
theorem answers_unchanged_on_the_first_day_of_ley_152 :
    (cell.fire { year := 2022, month := 11, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2022, month := 11, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire { year := 2022, month := 11, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "kept-at-work" ∧
    (cell.fire { year := 2022, month := 11, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2022, month := 11, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire { year := 2022, month := 11, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2022, month := 11, day := 29 }
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "under-eleven-months" ∧
    (cell.fire { year := 2022, month := 11, day := 29 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).1 =
      "armed-institutions" := by
  and_intros <;> rfl

/-- On 17 March 2024 the standard worker, the worker kept at work and the worker of a natural person
have the answers they had. -/
theorem answers_unchanged_on_the_first_day_of_decreto_ley_81 :
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "kept-at-work" ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "under-eleven-months" ∧
    (cell.fire { year := 2024, month := 3, day := 17 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).1 =
      "armed-institutions" := by
  and_intros <;> rfl

/-- On 3 September 2026 the standard worker, the worker kept at work and the worker of a natural
person have the answers they had. -/
theorem answers_unchanged_on_the_first_day_of_resolucion_56 :
    (cell.fire { year := 2026, month := 9, day := 3 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "month-of-leave" ∧
    (cell.fire { year := 2026, month := 9, day := 3 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .ordinary }).2.value? =
      some { leave := { count := 30, unit := .day } } ∧
    (cell.fire { year := 2026, month := 9, day := 3 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).1 =
      "kept-at-work" ∧
    (cell.fire { year := 2026, month := 9, day := 3 }
      { underElevenMonths := false, partTime := false, keptAtWork := true
        regime := .ordinary }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2026, month := 9, day := 3 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).1 =
      "natural-person-employer" ∧
    (cell.fire { year := 2026, month := 9, day := 3 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .naturalPerson }).2.value? =
      some { leave := { count := 7, unit := .day } } ∧
    (cell.fire { year := 2026, month := 9, day := 3 }
      { underElevenMonths := true, partTime := false, keptAtWork := false
        regime := .ordinary }).1 =
      "under-eleven-months" ∧
    (cell.fire { year := 2026, month := 9, day := 3 }
      { underElevenMonths := false, partTime := false, keptAtWork := false
        regime := .armedInstitutions }).1 =
      "armed-institutions" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.LaborAnnualLeave
