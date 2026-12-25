import OWL.World.CU.Cells.LaborWorkingHours.Encoding

/-!
# Cuba's working hours: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.LaborWorkingHours

open OWL OWL.Topics.Labor.WorkingHours.V1

/-- The last day before the Ley 118, on foreign investment. -/
def beforeLey118 : Date := { year := 2014, month := 6, day := 27 }

/-- The first day of the Ley 118. -/
def firstLey118 : Date := { year := 2014, month := 6, day := 28 }

/-- A day in June 2016, under the Ley 116. -/
def y2016 : Date := { year := 2016, month := 6, day := 1 }

/-- A day in June 2022, under the Ley 116 and the Constitution of 2019. -/
def y2022 : Date := { year := 2022, month := 6, day := 1 }

/-- A day in December 2026, under the Ley 189. -/
def december2026 : Date := { year := 2026, month := 12, day := 1 }

/-- A worker of an age, under an arrangement. -/
def person : Nat → Arrangement → Local := fun a r => { age := a, arrangement := r }

/-- The standard question under the Ley 116: eight hours a day and forty-four a week, overtime
beyond the working time approved in the collective agreement, and no rule on the most. -/
theorem standard_in_2016 :
    (cell.standard y2016).1 = "code-hours" ∧
    ((cell.standard y2016).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 44, unit := .hour }, per := .week }]
          [constitution76, hours, week]) ∧
    ((cell.standard y2016).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "Convenio Colectivo de Trabajo"))
          [extra, approval, agreement]) ∧
    ((cell.standard y2016).2.map (·.maximum)).value? = some (.noRule searches [demand]) := by
  and_intros <;> rfl

/-- The same under the Constitution of 2019, whose article 67 states the eight-hour day. -/
theorem standard_in_2022 :
    (cell.standard y2022).1 = "code-hours" ∧
    ((cell.standard y2022).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 44, unit := .hour }, per := .week }]
          [constitution, hours, week]) ∧
    ((cell.standard y2022).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "Convenio Colectivo de Trabajo"))
          [extra, approval, agreement]) ∧
    ((cell.standard y2022).2.map (·.maximum)).value? = some (.noRule searches [demand]) := by
  and_intros <;> rfl

/-- The standard question under the Ley 189: the same hours. -/
theorem standard_in_december_2026 :
    (cell.standard december2026).1 = "code-hours" ∧
    ((cell.standard december2026).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 44, unit := .hour }, per := .week }]
          [constitution, hours26, week26]) ∧
    ((cell.standard december2026).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "convenio colectivo de trabajo"))
          [extra26, approval26, clauses26, regime483]) ∧
    ((cell.standard december2026).2.map (·.maximum)).value? =
      some (.noRule searches [demand26, yearly26]) := by
  and_intros <;> rfl

/-- The day before the first day is outside the cell's coverage. -/
theorem day_before_coverage :
    (cell.standard { year := 2014, month := 6, day := 17 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The first day the cell covers, 18 June 2014, has the answer of 2016. -/
theorem first_day :
    cell.standard { year := 2014, month := 6, day := 18 } = cell.standard y2016 := by
  and_intros <;> rfl

/-- Until 9 April 2019 the answer cites the Constitution of 1976, and from the next day that of
2019. -/
theorem constitution_from_its_first_day :
    cell.standard { year := 2019, month := 4, day := 9 } = cell.standard y2016 ∧
    cell.standard { year := 2019, month := 4, day := 10 } = cell.standard y2022 := by
  and_intros <;> rfl

/-- On 24 September 2026 the Ley 116 still answers, and from 25 September 2026 the Ley 189. -/
theorem new_code_from_its_first_day :
    cell.standard { year := 2026, month := 9, day := 24 } = cell.standard y2022 ∧
    cell.standard { year := 2026, month := 9, day := 25 } = cell.standard december2026 := by
  and_intros <;> rfl

/-- A person of fourteen may not work: no working time is set, whatever the arrangement. -/
theorem under_fifteen_under_ley_116 :
    (cell.fire y2016 (person 14 .ordinary)).1 = "under-fifteen" ∧
    (cell.fire y2016 (person 14 .armed)).1 = "under-fifteen" ∧
    (cell.fire y2016 (person 14 .ordinary)).2 =
      .notApplicable "A person under fifteen may not work, so the law sets no working time for \
        them." [childhood, capacity] ∧
    (cell.fire y2022 (person 14 .ordinary)).1 = "under-fifteen" ∧
    (cell.fire y2022 (person 14 .armed)).1 = "under-fifteen" ∧
    (cell.fire y2022 (person 14 .ordinary)).2 =
      .notApplicable "A person under fifteen may not work, so the law sets no working time for \
        them." [childhood, capacity] := by
  and_intros <;> rfl

/-- A person of fourteen may not work: no working time is set, whatever the arrangement. -/
theorem under_fifteen_under_ley_189 :
    (cell.fire december2026 (person 14 .ordinary)).1 = "under-fifteen" ∧
    (cell.fire december2026 (person 14 .seafarer)).1 = "under-fifteen" ∧
    (cell.fire december2026 (person 14 .ordinary)).2 =
      .notApplicable "A person under fifteen may not work, so the law sets no working time for \
        them." [childhood26, capacity26] := by
  and_intros <;> rfl

/-- At fifteen and sixteen: seven hours a day and forty a week, whatever the contract. Whether
overtime fits within them is left to a person. -/
theorem young_workers_under_ley_116 :
    (cell.fire y2016 (person 15 .ordinary)).1 = "fifteen-or-sixteen" ∧
    ((cell.fire y2016 (person 15 .ordinary)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 7, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [youths]) ∧
    ((cell.fire y2016 (person 15 .ordinary)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "Convenio Colectivo de Trabajo"))
          [extra, approval, agreement]) ∧
    ((cell.fire y2016 (person 15 .ordinary)).2.map (·.maximum)).value? =
      some (.undetermined [youthMost]) ∧
    (cell.fire y2016 (person 16 .partTime)) = (cell.fire y2016 (person 15 .ordinary)) ∧
    (cell.fire y2022 (person 15 .ordinary)).1 = "fifteen-or-sixteen" ∧
    ((cell.fire y2022 (person 15 .ordinary)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 7, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [youths]) ∧
    ((cell.fire y2022 (person 15 .ordinary)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "Convenio Colectivo de Trabajo"))
          [extra, approval, agreement]) ∧
    ((cell.fire y2022 (person 15 .ordinary)).2.map (·.maximum)).value? =
      some (.undetermined [youthMost]) ∧
    (cell.fire y2022 (person 16 .partTime)) = (cell.fire y2022 (person 15 .ordinary)) := by
  and_intros <;> rfl

/-- From fifteen to seventeen: seven hours a day and forty a week, and no overtime, so the same is
the most. -/
theorem young_workers_under_ley_189 :
    (cell.fire december2026 (person 15 .ordinary)).1 = "fifteen-to-seventeen" ∧
    ((cell.fire december2026 (person 15 .ordinary)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 7, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [youths26]) ∧
    ((cell.fire december2026 (person 15 .ordinary)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "convenio colectivo de trabajo"))
          [extra26, approval26, clauses26, regime483]) ∧
    ((cell.fire december2026 (person 15 .ordinary)).2.map (·.maximum)).value? =
      some
        (.determined
          [{ amount := { count := 7, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [youths26]) ∧
    (cell.fire december2026 (person 17 .partTime)) =
      (cell.fire december2026 (person 15 .ordinary)) := by
  and_intros <;> rfl

/-- A worker of seventeen is under the general branch until 24 September 2026, and under the limits
of young workers from the next day. One of eighteen is under the general branch. -/
theorem seventeen_before_and_after_the_new_code :
    (cell.fire { year := 2026, month := 9, day := 24 } (person 17 .ordinary)).1 = "code-hours" ∧
    (cell.fire { year := 2026, month := 9, day := 25 } (person 17 .ordinary)).1 =
      "fifteen-to-seventeen" ∧
    (cell.fire december2026 (person 18 .ordinary)).1 = "code-hours" := by
  and_intros <;> rfl

/-- The standard question for a worker of sixteen reaches the limits of young workers through the
age it gives. -/
theorem standard_question_at_sixteen :
    (cell.answer y2016 { age := 16, daysPerWeek := 5 }).value? =
      (cell.fire y2016 (person 16 .ordinary)).2.value? := by
  and_intros <;> rfl

/-- The armed forces and the Ministry of the Interior: the rules of the two ministries, which the
mirror does not hold, for a worker of sixteen too. -/
theorem armed_institutions_under_ley_116 :
    (cell.fire y2016 (person 30 .armed)).1 = "armed-institutions" ∧
    (cell.fire y2016 (person 30 .armed)).2 = .undetermined [armedGap] ∧
    (cell.fire y2016 (person 16 .armed)).1 = "armed-institutions" ∧
    (cell.fire y2022 (person 30 .armed)).1 = "armed-institutions" ∧
    (cell.fire y2022 (person 30 .armed)).2 = .undetermined [armedGap] ∧
    (cell.fire y2022 (person 16 .armed)).1 = "armed-institutions" := by
  and_intros <;> rfl

/-- The same under the Ley 189, for a worker of seventeen too. -/
theorem armed_institutions_under_ley_189 :
    (cell.fire december2026 (person 30 .armed)).1 = "armed-institutions" ∧
    (cell.fire december2026 (person 30 .armed)).2 = .undetermined [armedGap26] ∧
    (cell.fire december2026 (person 17 .armed)).1 = "armed-institutions" := by
  and_intros <;> rfl

/-- An exceptional working regime: the heads who approve it set the hours. -/
theorem exceptional_regime_under_ley_116 :
    (cell.fire y2016 (person 30 .exceptional)).1 = "exceptional-regime" ∧
    ((cell.fire y2016 (person 30 .exceptional)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "jefes de los órganos, organismos, entidades nacionales y \
            organizaciones superiores de dirección"))
          [regimes]) ∧
    ((cell.fire y2016 (person 30 .exceptional)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "jefes de los órganos, organismos, entidades nacionales y \
            organizaciones superiores de dirección"))
          [extra, regimes]) ∧
    ((cell.fire y2016 (person 30 .exceptional)).2.map (·.maximum)).value? =
      some (.noRule searches [demand]) ∧
    (cell.fire y2022 (person 30 .exceptional)).1 = "exceptional-regime" ∧
    ((cell.fire y2022 (person 30 .exceptional)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "jefes de los órganos, organismos, entidades nacionales y \
            organizaciones superiores de dirección"))
          [regimes]) ∧
    ((cell.fire y2022 (person 30 .exceptional)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "jefes de los órganos, organismos, entidades nacionales y \
            organizaciones superiores de dirección"))
          [extra, regimes]) ∧
    ((cell.fire y2022 (person 30 .exceptional)).2.map (·.maximum)).value? =
      some (.noRule searches [demand]) := by
  and_intros <;> rfl

/-- An exceptional regime of work and rest: the authorities that approve it set the hours. -/
theorem exceptional_regime_under_ley_189 :
    (cell.fire december2026 (person 30 .exceptional)).1 = "exceptional-regime" ∧
    ((cell.fire december2026 (person 30 .exceptional)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "jefe de la entidad, excepto en las instituciones \
            presupuestadas cuya aprobación corresponde a los jefes de \
            los órganos del Estado, organismos de la Administración \
            Central del Estado, entidades nacionales y órganos locales \
            del Poder Popular"))
          [regimes26, approval26]) ∧
    ((cell.fire december2026 (person 30 .exceptional)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "jefe de la entidad, excepto en las instituciones \
            presupuestadas cuya aprobación corresponde a los jefes de \
            los órganos del Estado, organismos de la Administración \
            Central del Estado, entidades nacionales y órganos locales \
            del Poder Popular"))
          [extra26, regimes26, approval26]) ∧
    ((cell.fire december2026 (person 30 .exceptional)).2.map (·.maximum)).value? =
      some (.noRule searches [demand26, yearly26]) := by
  and_intros <;> rfl

/-- Prolonged exposure to conditions that may harm health: the Minister approves the reduced hours.
-/
theorem health_exposure_under_ley_116 :
    (cell.fire y2016 (person 30 .exposure)).1 = "health-exposure" ∧
    ((cell.fire y2016 (person 30 .exposure)).2.map (·.normal)).value? =
      some (.delegated (.body .minister) [exposed, minister]) ∧
    ((cell.fire y2016 (person 30 .exposure)).2.map (·.overtime)).value? =
      some (.delegated (.body .minister) [extra, minister]) ∧
    ((cell.fire y2016 (person 30 .exposure)).2.map (·.maximum)).value? =
      some (.noRule searches [demand]) ∧
    (cell.fire y2022 (person 30 .exposure)).1 = "health-exposure" ∧
    ((cell.fire y2022 (person 30 .exposure)).2.map (·.normal)).value? =
      some (.delegated (.body .minister) [exposed, minister]) ∧
    ((cell.fire y2022 (person 30 .exposure)).2.map (·.overtime)).value? =
      some (.delegated (.body .minister) [extra, minister]) ∧
    ((cell.fire y2022 (person 30 .exposure)).2.map (·.maximum)).value? =
      some (.noRule searches [demand]) := by
  and_intros <;> rfl

/-- Prolonged exposure to conditions that may harm health: the Minister approves the reduced hours.
-/
theorem health_exposure_under_ley_189 :
    (cell.fire december2026 (person 30 .exposure)).1 = "health-exposure" ∧
    ((cell.fire december2026 (person 30 .exposure)).2.map (·.normal)).value? =
      some (.delegated (.body .minister) [exposed26, minister26]) ∧
    ((cell.fire december2026 (person 30 .exposure)).2.map (·.overtime)).value? =
      some (.delegated (.body .minister) [extra26, minister26]) ∧
    ((cell.fire december2026 (person 30 .exposure)).2.map (·.maximum)).value? =
      some (.noRule searches [demand26, yearly26]) := by
  and_intros <;> rfl

/-- A part-time worker: the hours are those of the contract, and where overtime starts is left to a
person. -/
theorem part_time_under_ley_116 :
    (cell.fire y2016 (person 30 .partTime)).1 = "part-time" ∧
    ((cell.fire y2016 (person 30 .partTime)).2.map (·.normal)).value? =
      some (.undetermined [agreed]) ∧
    ((cell.fire y2016 (person 30 .partTime)).2.map (·.overtime)).value? =
      some (.undetermined [beyond]) ∧
    ((cell.fire y2016 (person 30 .partTime)).2.map (·.maximum)).value? =
      some (.noRule searches [demand]) ∧
    (cell.fire y2022 (person 30 .partTime)).1 = "part-time" ∧
    ((cell.fire y2022 (person 30 .partTime)).2.map (·.normal)).value? =
      some (.undetermined [agreed]) ∧
    ((cell.fire y2022 (person 30 .partTime)).2.map (·.overtime)).value? =
      some (.undetermined [beyond]) ∧
    ((cell.fire y2022 (person 30 .partTime)).2.map (·.maximum)).value? =
      some (.noRule searches [demand]) := by
  and_intros <;> rfl

/-- A part-time worker: the hours are those of the contract, and where overtime starts is left to a
person. -/
theorem part_time_under_ley_189 :
    (cell.fire december2026 (person 30 .partTime)).1 = "part-time" ∧
    ((cell.fire december2026 (person 30 .partTime)).2.map (·.normal)).value? =
      some (.undetermined [agreed26]) ∧
    ((cell.fire december2026 (person 30 .partTime)).2.map (·.overtime)).value? =
      some (.undetermined [beyond26]) ∧
    ((cell.fire december2026 (person 30 .partTime)).2.map (·.maximum)).value? =
      some (.noRule searches [demand26, yearly26]) := by
  and_intros <;> rfl

/-- A graduate of special education or a person with a disability whom the medical commissions rule
must work less. -/
theorem medical_ruling_under_ley_116 :
    (cell.fire y2016 (person 30 .graduate)).1 = "medical-ruling" ∧
    ((cell.fire y2016 (person 30 .graduate)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "comisiones de Peritaje Médico Laboral"))
          [ruled, ruling]) ∧
    ((cell.fire y2016 (person 30 .graduate)).2.map (·.overtime)).value? =
      some (.undetermined [beyond]) ∧
    ((cell.fire y2016 (person 30 .graduate)).2.map (·.maximum)).value? =
      some (.noRule searches [demand]) ∧
    (cell.fire y2016 (person 30 .disability)) = (cell.fire y2016 (person 30 .graduate)) ∧
    (cell.fire y2022 (person 30 .graduate)).1 = "medical-ruling" ∧
    ((cell.fire y2022 (person 30 .graduate)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "comisiones de Peritaje Médico Laboral"))
          [ruled, ruling]) ∧
    ((cell.fire y2022 (person 30 .graduate)).2.map (·.overtime)).value? =
      some (.undetermined [beyond]) ∧
    ((cell.fire y2022 (person 30 .graduate)).2.map (·.maximum)).value? =
      some (.noRule searches [demand]) ∧
    (cell.fire y2022 (person 30 .disability)) = (cell.fire y2022 (person 30 .graduate)) := by
  and_intros <;> rfl

/-- A graduate of special education whom the medical commissions rule must work less. -/
theorem medical_ruling_under_ley_189 :
    (cell.fire december2026 (person 30 .graduate)).1 = "medical-ruling" ∧
    ((cell.fire december2026 (person 30 .graduate)).2.map (·.normal)).value? =
      some (.delegated (.body (.other "comisiones de Peritaje Médico Laboral")) [ruling26]) ∧
    ((cell.fire december2026 (person 30 .graduate)).2.map (·.overtime)).value? =
      some (.undetermined [beyond26]) ∧
    ((cell.fire december2026 (person 30 .graduate)).2.map (·.maximum)).value? =
      some (.noRule searches [demand26, yearly26]) := by
  and_intros <;> rfl

/-- A partially invalid worker whose hours the employer reduces. -/
theorem partial_invalidity_under_ley_116 :
    (cell.fire y2016 (person 30 .invalidity)).1 = "partial-invalidity" ∧
    ((cell.fire y2016 (person 30 .invalidity)).2.map (·.normal)).value? =
      some (.delegated (.body (.other "administración")) [invalid, fewer]) ∧
    ((cell.fire y2016 (person 30 .invalidity)).2.map (·.overtime)).value? =
      some (.undetermined [beyond]) ∧
    ((cell.fire y2016 (person 30 .invalidity)).2.map (·.maximum)).value? =
      some (.noRule searches [demand]) ∧
    (cell.fire y2022 (person 30 .invalidity)).1 = "partial-invalidity" ∧
    ((cell.fire y2022 (person 30 .invalidity)).2.map (·.normal)).value? =
      some (.delegated (.body (.other "administración")) [invalid, fewer]) ∧
    ((cell.fire y2022 (person 30 .invalidity)).2.map (·.overtime)).value? =
      some (.undetermined [beyond]) ∧
    ((cell.fire y2022 (person 30 .invalidity)).2.map (·.maximum)).value? =
      some (.noRule searches [demand]) := by
  and_intros <;> rfl

/-- A partially invalid worker whose hours the employer reduces. -/
theorem partial_invalidity_under_ley_189 :
    (cell.fire december2026 (person 30 .invalidity)).1 = "partial-invalidity" ∧
    ((cell.fire december2026 (person 30 .invalidity)).2.map (·.normal)).value? =
      some (.delegated (.body (.other "empleador")) [invalid26, fewer26, invalid, fewer]) ∧
    ((cell.fire december2026 (person 30 .invalidity)).2.map (·.overtime)).value? =
      some (.undetermined [beyond26]) ∧
    ((cell.fire december2026 (person 30 .invalidity)).2.map (·.maximum)).value? =
      some (.noRule searches [demand26, yearly26]) := by
  and_intros <;> rfl

/-- A professional driver has the hours of every worker, and whether nine hours of driving is the
most a day is left to a person. -/
theorem professional_driver_under_ley_116 :
    (cell.fire y2016 (person 30 .driver)).1 = "professional-driver" ∧
    ((cell.fire y2016 (person 30 .driver)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 44, unit := .hour }, per := .week }]
          [hours, week]) ∧
    ((cell.fire y2016 (person 30 .driver)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "Convenio Colectivo de Trabajo"))
          [extra, approval, agreement]) ∧
    ((cell.fire y2016 (person 30 .driver)).2.map (·.maximum)).value? =
      some (.undetermined [driverMost]) ∧
    (cell.fire y2022 (person 30 .driver)).1 = "professional-driver" ∧
    ((cell.fire y2022 (person 30 .driver)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 44, unit := .hour }, per := .week }]
          [hours, week]) ∧
    ((cell.fire y2022 (person 30 .driver)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "Convenio Colectivo de Trabajo"))
          [extra, approval, agreement]) ∧
    ((cell.fire y2022 (person 30 .driver)).2.map (·.maximum)).value? =
      some (.undetermined [driverMost]) := by
  and_intros <;> rfl

/-- A professional driver has the hours of every worker, and whether nine hours of driving is the
most a day is left to a person. -/
theorem professional_driver_under_ley_189 :
    (cell.fire december2026 (person 30 .driver)).1 = "professional-driver" ∧
    ((cell.fire december2026 (person 30 .driver)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 44, unit := .hour }, per := .week }]
          [hours26, week26]) ∧
    ((cell.fire december2026 (person 30 .driver)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "convenio colectivo de trabajo"))
          [extra26, approval26, clauses26, regime483]) ∧
    ((cell.fire december2026 (person 30 .driver)).2.map (·.maximum)).value? =
      some (.undetermined [driverMost26]) := by
  and_intros <;> rfl

/-- A person with a disability whom the medical commissions rule must work less: until 24 September
2026 the commissions set the hours, and from the next day the hours are those agreed, as for every
part-time worker, and never the full ones. -/
theorem disability_before_and_after_the_new_code :
    (cell.fire { year := 2026, month := 9, day := 24 } (person 30 .disability)).1 =
      "medical-ruling" ∧
    (cell.fire { year := 2026, month := 9, day := 25 } (person 30 .disability)).1 = "part-time" ∧
    (cell.fire december2026 (person 30 .disability)) =
      (cell.fire december2026 (person 30 .partTime)) ∧
    ((cell.fire december2026 (person 30 .disability)).2.map (·.normal)).value? =
      some (.undetermined [agreed26]) := by
  and_intros <;> rfl

/-- A worker whose employer is a natural person: the same hours, and the start of overtime turns on
the contract and on whether article 118 reaches them. -/
theorem natural_person_employer_under_ley_116 :
    (cell.fire y2016 (person 30 .naturalPerson)).1 = "natural-person-employer" ∧
    ((cell.fire y2016 (person 30 .naturalPerson)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 44, unit := .hour }, per := .week }]
          [least]) ∧
    ((cell.fire y2016 (person 30 .naturalPerson)).2.map (·.overtime)).value? =
      some (.undetermined [agreedPerson, reaches]) ∧
    ((cell.fire y2016 (person 30 .naturalPerson)).2.map (·.maximum)).value? =
      some (.noRule searches [demand, least]) ∧
    (cell.fire y2022 (person 30 .naturalPerson)).1 = "natural-person-employer" ∧
    ((cell.fire y2022 (person 30 .naturalPerson)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 44, unit := .hour }, per := .week }]
          [least]) ∧
    ((cell.fire y2022 (person 30 .naturalPerson)).2.map (·.overtime)).value? =
      some (.undetermined [agreedPerson, reaches]) ∧
    ((cell.fire y2022 (person 30 .naturalPerson)).2.map (·.maximum)).value? =
      some (.noRule searches [demand, least]) := by
  and_intros <;> rfl

/-- The branch answers on 24 September 2026. From 25 September 2026 the Ley 189 applies its rules on
working time to these workers, and the general branch answers. -/
theorem natural_person_employer_before_and_after_the_new_code :
    (cell.fire { year := 2026, month := 9, day := 24 } (person 30 .naturalPerson)).1 =
      "natural-person-employer" ∧
    (cell.fire { year := 2026, month := 9, day := 25 } (person 30 .naturalPerson)) =
      cell.standard december2026 := by
  and_intros <;> rfl

/-- A worker of sixteen whose employer is a natural person: the hours of young workers, and the
start of overtime as for the other workers of such an employer. From 25 September 2026, the answer
of every young worker. -/
theorem young_worker_of_a_natural_person :
    (cell.fire y2022 (person 16 .naturalPerson)).1 = "fifteen-or-sixteen" ∧
    ((cell.fire y2022 (person 16 .naturalPerson)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 7, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [youths]) ∧
    ((cell.fire y2022 (person 16 .naturalPerson)).2.map (·.overtime)).value? =
      some (.undetermined [agreedPerson, reaches]) ∧
    ((cell.fire y2022 (person 16 .naturalPerson)).2.map (·.maximum)).value? =
      some (.undetermined [youthMost]) ∧
    (cell.fire december2026 (person 16 .naturalPerson)) =
      (cell.fire december2026 (person 16 .ordinary)) := by
  and_intros <;> rfl

/-- Shifts from 25 September 2026: eight hours a day and forty-four a week, as averages over three
weeks at most. -/
theorem shift_work_under_ley_189 :
    (cell.fire december2026 (person 30 .shifts)).1 = "shift-work" ∧
    ((cell.fire december2026 (person 30 .shifts)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 44, unit := .hour }, per := .week }]
          [turns26]) ∧
    ((cell.fire december2026 (person 30 .shifts)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "convenio colectivo de trabajo"))
          [extra26, approval26, clauses26, regime483]) ∧
    ((cell.fire december2026 (person 30 .shifts)).2.map (·.maximum)).value? =
      some (.noRule searches [demand26, yearly26]) := by
  and_intros <;> rfl

/-- Reduced hours for professional and other activities from 25 September 2026: the employer
authorises them. -/
theorem professional_reduction_under_ley_189 :
    (cell.fire december2026 (person 30 .professional)).1 = "professional-reduction" ∧
    ((cell.fire december2026 (person 30 .professional)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "empleador de común acuerdo con la organización sindical"))
          [skilled26, employer26]) ∧
    ((cell.fire december2026 (person 30 .professional)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "empleador de común acuerdo con la organización sindical"))
          [extra26, employer26]) ∧
    ((cell.fire december2026 (person 30 .professional)).2.map (·.maximum)).value? =
      some (.noRule searches [demand26, yearly26]) := by
  and_intros <;> rfl

/-- A temporary reduction from 25 September 2026: the hours are those agreed. -/
theorem temporary_reduction_under_ley_189 :
    (cell.fire december2026 (person 30 .reduction)).1 = "temporary-reduction" ∧
    ((cell.fire december2026 (person 30 .reduction)).2.map (·.normal)).value? =
      some (.undetermined [reduced26]) ∧
    ((cell.fire december2026 (person 30 .reduction)).2.map (·.overtime)).value? =
      some (.undetermined [beyond26]) ∧
    ((cell.fire december2026 (person 30 .reduction)).2.map (·.maximum)).value? =
      some (.noRule searches [demand26, yearly26]) := by
  and_intros <;> rfl

/-- Seafarers on foreign ships from 25 September 2026: rules that the mirror does not hold, at
seventeen too. -/
theorem seafarers_on_foreign_ships :
    (cell.fire december2026 (person 30 .seafarer)).1 = "seafarer" ∧
    (cell.fire december2026 (person 30 .seafarer)).2 = .undetermined [seaGap] ∧
    (cell.fire december2026 (person 17 .seafarer)).1 = "seafarer" := by
  and_intros <;> rfl

/-- Work in another country from 25 September 2026: rules that the mirror does not hold, at
seventeen too. -/
theorem work_abroad :
    (cell.fire december2026 (person 30 .workingAbroad)).1 = "working-abroad" ∧
    (cell.fire december2026 (person 30 .workingAbroad)).2 = .undetermined [abroadGap] ∧
    (cell.fire december2026 (person 17 .workingAbroad)).1 = "working-abroad" := by
  and_intros <;> rfl

/-- Before 25 September 2026 no text gives shifts, professional reductions, temporary reductions or
work abroad an answer of their own. -/
theorem classes_of_the_new_code_before_it :
    (cell.fire y2022 (person 30 .shifts)).1 = "code-hours" ∧
    (cell.fire y2022 (person 30 .professional)).1 = "code-hours" ∧
    (cell.fire y2022 (person 30 .reduction)).1 = "code-hours" ∧
    (cell.fire y2022 (person 30 .workingAbroad)).1 = "code-hours" := by
  and_intros <;> rfl

/-- A part-time worker of seventeen is under the part-time branch until 24 September 2026, and one
of eighteen from the next day. -/
theorem adult_arrangements_from_seventeen_then_eighteen :
    (cell.fire y2022 (person 17 .partTime)).1 = "part-time" ∧
    (cell.fire december2026 (person 18 .partTime)).1 = "part-time" := by
  and_intros <;> rfl

/-- On 24 September 2026 no norm read gives a whole answer for a foreigner who is not a permanent
resident: the Constitution states the day of eight hours, and nothing gives the week, the overtime
or the most. -/
theorem not_permanent_resident_on_the_last_day_of_the_ley_116 :
    (cell.fire { year := 2026, month := 9, day := 24 } (person 30 .notPermanentResident)).1 =
      "not-permanent-resident" ∧
    (cell.fire { year := 2026, month := 9, day := 24 } (person 30 .notPermanentResident)).2 =
      .undetermined [residentGap] := by
  and_intros <;> rfl

/-- On 25 September 2026 a foreigner under one of the five classifications of the code has the
answer of every worker. -/
theorem not_permanent_resident_on_the_first_day_of_the_ley_189 :
    (cell.fire { year := 2026, month := 9, day := 25 } (person 30 .notPermanentResident)).1 =
      "code-hours" ∧
    cell.fire { year := 2026, month := 9, day := 25 } (person 30 .notPermanentResident) =
      cell.standard december2026 := by
  and_intros <;> rfl

/-- The Constitution of 2019 states the same day of eight hours as that of 1976, and the same norms
are missing. -/
theorem not_permanent_resident_on_each_side_of_the_constitution :
    (cell.fire { year := 2019, month := 4, day := 9 } (person 30 .notPermanentResident)).1 =
      "not-permanent-resident" ∧
    (cell.fire { year := 2019, month := 4, day := 9 } (person 30 .notPermanentResident)).2 =
      .undetermined [residentGap] ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .notPermanentResident)).1 =
      "not-permanent-resident" ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .notPermanentResident)).2 =
      .undetermined [residentGap] := by
  and_intros <;> rfl

/-- Until 24 September 2026 the ages of the code do not reach a foreigner who is not a permanent
resident; from the next day they reach one under the five classifications. -/
theorem not_permanent_resident_at_each_age :
    (cell.fire y2016 (person 14 .notPermanentResident)).1 = "not-permanent-resident" ∧
    (cell.fire y2022 (person 16 .notPermanentResident)).1 = "not-permanent-resident" ∧
    (cell.fire december2026 (person 14 .notPermanentResident)).1 = "under-fifteen" ∧
    (cell.fire december2026 (person 16 .notPermanentResident)).1 = "fifteen-to-seventeen" := by
  and_intros <;> rfl

/-- A foreigner under none of the five classifications is outside the code of 2014 on its last day
and outside the one of 2026 from its first. -/
theorem unlisted_foreigner_on_each_side_of_the_new_code :
    (cell.fire { year := 2026, month := 9, day := 24 } (person 30 .unlistedForeigner)).1 =
      "not-permanent-resident" ∧
    (cell.fire { year := 2026, month := 9, day := 24 } (person 30 .unlistedForeigner)).2 =
      .undetermined [residentGap] ∧
    (cell.fire { year := 2026, month := 9, day := 25 } (person 30 .unlistedForeigner)).1 =
      "unlisted-foreigner" ∧
    (cell.fire { year := 2026, month := 9, day := 25 } (person 30 .unlistedForeigner)).2 =
      .undetermined [unlistedGap] := by
  and_intros <;> rfl

/-- No other exception of the code of 2026 reaches that foreigner, and no answer is a conflict. -/
theorem unlisted_foreigner_comes_first :
    cell.fire december2026 (person 14 .unlistedForeigner) =
      ("unlisted-foreigner", .undetermined [unlistedGap]) ∧
    cell.fire december2026 (person 16 .unlistedForeigner) =
      ("unlisted-foreigner", .undetermined [unlistedGap]) := by
  and_intros <;> rfl

/-- From 28 June 2014 the Ley 118 leaves the working time in these posts to the company, and whether
the overtime is theirs to set too is left to a person. Until the day before, the holder waits for a
resolution of 2003. -/
theorem foreign_investment_post_from_the_first_day_of_the_ley_118 :
    (cell.fire { year := 2014, month := 6, day := 18 } (person 30 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    (cell.fire { year := 2014, month := 6, day := 18 } (person 30 .foreignInvestmentPost)).2 =
      .undetermined [postGap] ∧
    (cell.fire beforeLey118 (person 30 .foreignInvestmentPost)).2 =
      .undetermined [postGap] ∧
    (cell.fire firstLey118 (person 30 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    ((cell.fire firstLey118
        (person 30 .foreignInvestmentPost)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts2014]) ∧
    ((cell.fire firstLey118
        (person 30 .foreignInvestmentPost)).2.map (·.overtime)).value? =
      some
        (.undetermined [postOpen]) ∧
    ((cell.fire firstLey118
        (person 30 .foreignInvestmentPost)).2.map (·.maximum)).value? =
      some
        (.undetermined [postOpen]) := by
  and_intros <;> rfl

/-- The Constitution of 2019 does not change that answer. -/
theorem foreign_investment_post_on_each_side_of_the_constitution :
    cell.fire { year := 2019, month := 4, day := 9 } (person 30 .foreignInvestmentPost) =
      cell.fire { year := 2019, month := 4, day := 10 } (person 30 .foreignInvestmentPost) ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .foreignInvestmentPost)).1 =
      "foreign-investment-post" := by
  and_intros <;> rfl

/-- The answer is the same under each regulation on foreign investment, until 24 September 2026. -/
theorem foreign_investment_post_under_each_regulation :
    (cell.fire { year := 2018, month := 8, day := 31 } (person 30 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    ((cell.fire { year := 2018, month := 8, day := 31 }
        (person 30 .foreignInvestmentPost)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts2014]) ∧
    ((cell.fire { year := 2018, month := 8, day := 31 }
        (person 30 .foreignInvestmentPost)).2.map (·.overtime)).value? =
      some
        (.undetermined [postOpen]) ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 30 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    ((cell.fire { year := 2018, month := 9, day := 1 }
        (person 30 .foreignInvestmentPost)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts2014]) ∧
    ((cell.fire { year := 2018, month := 9, day := 1 }
        (person 30 .foreignInvestmentPost)).2.map (·.overtime)).value? =
      some
        (.undetermined [postOpen]) ∧
    (cell.fire { year := 2020, month := 12, day := 31 } (person 30 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    ((cell.fire { year := 2020, month := 12, day := 31 }
        (person 30 .foreignInvestmentPost)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts2014]) ∧
    ((cell.fire { year := 2020, month := 12, day := 31 }
        (person 30 .foreignInvestmentPost)).2.map (·.overtime)).value? =
      some
        (.undetermined [postOpen]) ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 30 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    ((cell.fire { year := 2021, month := 1, day := 1 }
        (person 30 .foreignInvestmentPost)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts2014]) ∧
    ((cell.fire { year := 2021, month := 1, day := 1 }
        (person 30 .foreignInvestmentPost)).2.map (·.overtime)).value? =
      some
        (.undetermined [postOpen]) ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 30 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    ((cell.fire { year := 2022, month := 11, day := 29 }
        (person 30 .foreignInvestmentPost)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts2014]) ∧
    ((cell.fire { year := 2022, month := 11, day := 29 }
        (person 30 .foreignInvestmentPost)).2.map (·.overtime)).value? =
      some
        (.undetermined [postOpen]) ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    ((cell.fire { year := 2024, month := 3, day := 17 }
        (person 30 .foreignInvestmentPost)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts2014]) ∧
    ((cell.fire { year := 2024, month := 3, day := 17 }
        (person 30 .foreignInvestmentPost)).2.map (·.overtime)).value? =
      some
        (.undetermined [postOpen]) ∧
    (cell.fire { year := 2026, month := 9, day := 2 } (person 30 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    ((cell.fire { year := 2026, month := 9, day := 2 }
        (person 30 .foreignInvestmentPost)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts2014]) ∧
    ((cell.fire { year := 2026, month := 9, day := 2 }
        (person 30 .foreignInvestmentPost)).2.map (·.overtime)).value? =
      some
        (.undetermined [postOpen]) ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 30 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    ((cell.fire { year := 2026, month := 9, day := 3 }
        (person 30 .foreignInvestmentPost)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts2014]) ∧
    ((cell.fire { year := 2026, month := 9, day := 3 }
        (person 30 .foreignInvestmentPost)).2.map (·.overtime)).value? =
      some
        (.undetermined [postOpen]) ∧
    (cell.fire { year := 2026, month := 9, day := 24 } (person 30 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    ((cell.fire { year := 2026, month := 9, day := 24 }
        (person 30 .foreignInvestmentPost)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts2014]) ∧
    ((cell.fire { year := 2026, month := 9, day := 24 }
        (person 30 .foreignInvestmentPost)).2.map (·.overtime)).value? =
      some
        (.undetermined [postOpen]) := by
  and_intros <;> rfl

/-- On 24 September 2026 the company still sets the working time. From the next day the code applies
to the person, who is under one of its five classifications. -/
theorem foreign_investment_post_on_each_side_of_the_new_code :
    (cell.fire { year := 2026, month := 9, day := 24 } (person 30 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    ((cell.fire { year := 2026, month := 9, day := 24 }
        (person 30 .foreignInvestmentPost)).2.map (·.normal)).value? =
      some
        (.delegated (.body (.other "órganos de dirección y administración de las empresas mixtas \
            o de las empresas de capital totalmente extranjero o las partes en los contratos de \
            asociación económica internacional"))
          [posts2014]) ∧
    ((cell.fire { year := 2026, month := 9, day := 24 }
        (person 30 .foreignInvestmentPost)).2.map (·.overtime)).value? =
      some
        (.undetermined [postOpen]) ∧
    ((cell.fire { year := 2026, month := 9, day := 24 }
        (person 30 .foreignInvestmentPost)).2.map (·.maximum)).value? =
      some
        (.undetermined [postOpen]) ∧
    (cell.fire { year := 2026, month := 9, day := 25 } (person 30 .foreignInvestmentPost)).1 =
      "code-hours" ∧
    cell.fire { year := 2026, month := 9, day := 25 } (person 30 .foreignInvestmentPost) =
      cell.standard december2026 := by
  and_intros <;> rfl

/-- The company sets those rules at every age until 24 September 2026, and the ages of the code
reach the person from the next day. -/
theorem foreign_investment_post_at_each_age :
    (cell.fire y2016 (person 14 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    (cell.fire y2022 (person 16 .foreignInvestmentPost)).1 =
      "foreign-investment-post" ∧
    (cell.fire december2026 (person 14 .foreignInvestmentPost)).1 =
      "under-fifteen" ∧
    (cell.fire december2026 (person 17 .foreignInvestmentPost)).1 =
      "fifteen-to-seventeen" := by
  and_intros <;> rfl

/-- On each side of 28 June 2014 the other foreigners who are not permanent residents wait for the
law on foreigners. -/
theorem not_permanent_resident_on_each_side_of_the_ley_118 :
    (cell.fire { year := 2014, month := 6, day := 18 } (person 30 .notPermanentResident)).1 =
      "not-permanent-resident" ∧
    (cell.fire { year := 2014, month := 6, day := 18 } (person 30 .notPermanentResident)).2 =
      .undetermined [residentGap] ∧
    (cell.fire beforeLey118 (person 30 .notPermanentResident)).2 =
      .undetermined [residentGap] ∧
    (cell.fire firstLey118 (person 30 .notPermanentResident)).1 =
      "not-permanent-resident" ∧
    (cell.fire firstLey118 (person 30 .notPermanentResident)).2 =
      .undetermined [residentGap] := by
  and_intros <;> rfl

/-- The hours of the standard worker do not change on 28 June 2014. -/
theorem standard_on_each_side_of_the_ley_118 :
    (cell.fire beforeLey118 (person 30 .ordinary)).1 =
      "code-hours" ∧
    cell.standard beforeLey118 = cell.standard firstLey118 ∧
    cell.standard firstLey118 = cell.standard y2016 := by
  and_intros <;> rfl

/-- From 18 to 27 June 2014 each class of the Ley 116 that no new norm touches has the answer of
2016. -/
theorem classes_on_the_first_days_of_the_ley_116 :
    (cell.fire beforeLey118 (person 30 .ordinary)).1 =
      "code-hours" ∧
    (cell.fire beforeLey118 (person 14 .ordinary)).1 =
      "under-fifteen" ∧
    cell.fire beforeLey118 (person 14 .ordinary) =
      cell.fire y2016 (person 14 .ordinary) ∧
    (cell.fire beforeLey118 (person 16 .ordinary)).1 =
      "fifteen-or-sixteen" ∧
    cell.fire beforeLey118 (person 16 .ordinary) =
      cell.fire y2016 (person 16 .ordinary) ∧
    (cell.fire beforeLey118 (person 30 .armed)).1 =
      "armed-institutions" ∧
    cell.fire beforeLey118 (person 30 .armed) =
      cell.fire y2016 (person 30 .armed) ∧
    (cell.fire beforeLey118 (person 30 .exceptional)).1 =
      "exceptional-regime" ∧
    cell.fire beforeLey118 (person 30 .exceptional) =
      cell.fire y2016 (person 30 .exceptional) ∧
    (cell.fire beforeLey118 (person 30 .exposure)).1 =
      "health-exposure" ∧
    cell.fire beforeLey118 (person 30 .exposure) =
      cell.fire y2016 (person 30 .exposure) ∧
    (cell.fire beforeLey118 (person 30 .partTime)).1 =
      "part-time" ∧
    cell.fire beforeLey118 (person 30 .partTime) =
      cell.fire y2016 (person 30 .partTime) ∧
    (cell.fire beforeLey118 (person 30 .graduate)).1 =
      "medical-ruling" ∧
    cell.fire beforeLey118 (person 30 .graduate) =
      cell.fire y2016 (person 30 .graduate) ∧
    (cell.fire beforeLey118 (person 30 .disability)).1 =
      "medical-ruling" ∧
    cell.fire beforeLey118 (person 30 .disability) =
      cell.fire y2016 (person 30 .disability) ∧
    (cell.fire beforeLey118 (person 30 .invalidity)).1 =
      "partial-invalidity" ∧
    cell.fire beforeLey118 (person 30 .invalidity) =
      cell.fire y2016 (person 30 .invalidity) ∧
    (cell.fire beforeLey118 (person 30 .driver)).1 =
      "professional-driver" ∧
    cell.fire beforeLey118 (person 30 .driver) =
      cell.fire y2016 (person 30 .driver) ∧
    (cell.fire beforeLey118 (person 30 .naturalPerson)).1 =
      "natural-person-employer" ∧
    cell.fire beforeLey118 (person 30 .naturalPerson) =
      cell.fire y2016 (person 30 .naturalPerson) := by
  and_intros <;> rfl

/-- On 28 June 2014, with the Ley 118, each class of the Ley 116 that no new norm touches has the
answer of 2016. -/
theorem classes_on_the_first_days_of_the_ley_118 :
    (cell.fire firstLey118 (person 30 .ordinary)).1 =
      "code-hours" ∧
    (cell.fire firstLey118 (person 14 .ordinary)).1 =
      "under-fifteen" ∧
    cell.fire firstLey118 (person 14 .ordinary) =
      cell.fire y2016 (person 14 .ordinary) ∧
    (cell.fire firstLey118 (person 16 .ordinary)).1 =
      "fifteen-or-sixteen" ∧
    cell.fire firstLey118 (person 16 .ordinary) =
      cell.fire y2016 (person 16 .ordinary) ∧
    (cell.fire firstLey118 (person 30 .armed)).1 =
      "armed-institutions" ∧
    cell.fire firstLey118 (person 30 .armed) =
      cell.fire y2016 (person 30 .armed) ∧
    (cell.fire firstLey118 (person 30 .exceptional)).1 =
      "exceptional-regime" ∧
    cell.fire firstLey118 (person 30 .exceptional) =
      cell.fire y2016 (person 30 .exceptional) ∧
    (cell.fire firstLey118 (person 30 .exposure)).1 =
      "health-exposure" ∧
    cell.fire firstLey118 (person 30 .exposure) =
      cell.fire y2016 (person 30 .exposure) ∧
    (cell.fire firstLey118 (person 30 .partTime)).1 =
      "part-time" ∧
    cell.fire firstLey118 (person 30 .partTime) =
      cell.fire y2016 (person 30 .partTime) ∧
    (cell.fire firstLey118 (person 30 .graduate)).1 =
      "medical-ruling" ∧
    cell.fire firstLey118 (person 30 .graduate) =
      cell.fire y2016 (person 30 .graduate) ∧
    (cell.fire firstLey118 (person 30 .disability)).1 =
      "medical-ruling" ∧
    cell.fire firstLey118 (person 30 .disability) =
      cell.fire y2016 (person 30 .disability) ∧
    (cell.fire firstLey118 (person 30 .invalidity)).1 =
      "partial-invalidity" ∧
    cell.fire firstLey118 (person 30 .invalidity) =
      cell.fire y2016 (person 30 .invalidity) ∧
    (cell.fire firstLey118 (person 30 .driver)).1 =
      "professional-driver" ∧
    cell.fire firstLey118 (person 30 .driver) =
      cell.fire y2016 (person 30 .driver) ∧
    (cell.fire firstLey118 (person 30 .naturalPerson)).1 =
      "natural-person-employer" ∧
    cell.fire firstLey118 (person 30 .naturalPerson) =
      cell.fire y2016 (person 30 .naturalPerson) := by
  and_intros <;> rfl

/-- On 1 September 2018, with Resolución 14/2018, each class of the Ley 116 that no new norm touches
has the answer of 2016. -/
theorem classes_on_the_first_days_of_resolucion_14 :
    (cell.fire { year := 2018, month := 9, day := 1 } (person 30 .ordinary)).1 =
      "code-hours" ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 14 .ordinary)).1 =
      "under-fifteen" ∧
    cell.fire { year := 2018, month := 9, day := 1 } (person 14 .ordinary) =
      cell.fire y2016 (person 14 .ordinary) ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 16 .ordinary)).1 =
      "fifteen-or-sixteen" ∧
    cell.fire { year := 2018, month := 9, day := 1 } (person 16 .ordinary) =
      cell.fire y2016 (person 16 .ordinary) ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 30 .armed)).1 =
      "armed-institutions" ∧
    cell.fire { year := 2018, month := 9, day := 1 } (person 30 .armed) =
      cell.fire y2016 (person 30 .armed) ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 30 .exceptional)).1 =
      "exceptional-regime" ∧
    cell.fire { year := 2018, month := 9, day := 1 } (person 30 .exceptional) =
      cell.fire y2016 (person 30 .exceptional) ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 30 .exposure)).1 =
      "health-exposure" ∧
    cell.fire { year := 2018, month := 9, day := 1 } (person 30 .exposure) =
      cell.fire y2016 (person 30 .exposure) ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 30 .partTime)).1 =
      "part-time" ∧
    cell.fire { year := 2018, month := 9, day := 1 } (person 30 .partTime) =
      cell.fire y2016 (person 30 .partTime) ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 30 .graduate)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2018, month := 9, day := 1 } (person 30 .graduate) =
      cell.fire y2016 (person 30 .graduate) ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 30 .disability)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2018, month := 9, day := 1 } (person 30 .disability) =
      cell.fire y2016 (person 30 .disability) ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 30 .invalidity)).1 =
      "partial-invalidity" ∧
    cell.fire { year := 2018, month := 9, day := 1 } (person 30 .invalidity) =
      cell.fire y2016 (person 30 .invalidity) ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 30 .driver)).1 =
      "professional-driver" ∧
    cell.fire { year := 2018, month := 9, day := 1 } (person 30 .driver) =
      cell.fire y2016 (person 30 .driver) ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 30 .naturalPerson)).1 =
      "natural-person-employer" ∧
    cell.fire { year := 2018, month := 9, day := 1 } (person 30 .naturalPerson) =
      cell.fire y2016 (person 30 .naturalPerson) := by
  and_intros <;> rfl

/-- On 10 April 2019, with the Constitution, each class of the Ley 116 that no new norm touches has
the answer of 2016. -/
theorem classes_on_the_first_days_of_the_constitution :
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .ordinary)).1 =
      "code-hours" ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 14 .ordinary)).1 =
      "under-fifteen" ∧
    cell.fire { year := 2019, month := 4, day := 10 } (person 14 .ordinary) =
      cell.fire y2016 (person 14 .ordinary) ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 16 .ordinary)).1 =
      "fifteen-or-sixteen" ∧
    cell.fire { year := 2019, month := 4, day := 10 } (person 16 .ordinary) =
      cell.fire y2016 (person 16 .ordinary) ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .armed)).1 =
      "armed-institutions" ∧
    cell.fire { year := 2019, month := 4, day := 10 } (person 30 .armed) =
      cell.fire y2016 (person 30 .armed) ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .exceptional)).1 =
      "exceptional-regime" ∧
    cell.fire { year := 2019, month := 4, day := 10 } (person 30 .exceptional) =
      cell.fire y2016 (person 30 .exceptional) ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .exposure)).1 =
      "health-exposure" ∧
    cell.fire { year := 2019, month := 4, day := 10 } (person 30 .exposure) =
      cell.fire y2016 (person 30 .exposure) ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .partTime)).1 =
      "part-time" ∧
    cell.fire { year := 2019, month := 4, day := 10 } (person 30 .partTime) =
      cell.fire y2016 (person 30 .partTime) ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .graduate)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2019, month := 4, day := 10 } (person 30 .graduate) =
      cell.fire y2016 (person 30 .graduate) ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .disability)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2019, month := 4, day := 10 } (person 30 .disability) =
      cell.fire y2016 (person 30 .disability) ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .invalidity)).1 =
      "partial-invalidity" ∧
    cell.fire { year := 2019, month := 4, day := 10 } (person 30 .invalidity) =
      cell.fire y2016 (person 30 .invalidity) ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .driver)).1 =
      "professional-driver" ∧
    cell.fire { year := 2019, month := 4, day := 10 } (person 30 .driver) =
      cell.fire y2016 (person 30 .driver) ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .naturalPerson)).1 =
      "natural-person-employer" ∧
    cell.fire { year := 2019, month := 4, day := 10 } (person 30 .naturalPerson) =
      cell.fire y2016 (person 30 .naturalPerson) := by
  and_intros <;> rfl

/-- On 9 July 2020, with Resolución 467/2019, each class of the Ley 116 that no new norm touches has
the answer of 2016. -/
theorem classes_on_the_first_days_of_resolucion_467 :
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .ordinary)).1 =
      "code-hours" ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 14 .ordinary)).1 =
      "under-fifteen" ∧
    cell.fire { year := 2020, month := 7, day := 9 } (person 14 .ordinary) =
      cell.fire y2016 (person 14 .ordinary) ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 16 .ordinary)).1 =
      "fifteen-or-sixteen" ∧
    cell.fire { year := 2020, month := 7, day := 9 } (person 16 .ordinary) =
      cell.fire y2016 (person 16 .ordinary) ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .armed)).1 =
      "armed-institutions" ∧
    cell.fire { year := 2020, month := 7, day := 9 } (person 30 .armed) =
      cell.fire y2016 (person 30 .armed) ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .exceptional)).1 =
      "exceptional-regime" ∧
    cell.fire { year := 2020, month := 7, day := 9 } (person 30 .exceptional) =
      cell.fire y2016 (person 30 .exceptional) ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .exposure)).1 =
      "health-exposure" ∧
    cell.fire { year := 2020, month := 7, day := 9 } (person 30 .exposure) =
      cell.fire y2016 (person 30 .exposure) ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .partTime)).1 =
      "part-time" ∧
    cell.fire { year := 2020, month := 7, day := 9 } (person 30 .partTime) =
      cell.fire y2016 (person 30 .partTime) ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .graduate)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2020, month := 7, day := 9 } (person 30 .graduate) =
      cell.fire y2016 (person 30 .graduate) ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .disability)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2020, month := 7, day := 9 } (person 30 .disability) =
      cell.fire y2016 (person 30 .disability) ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .invalidity)).1 =
      "partial-invalidity" ∧
    cell.fire { year := 2020, month := 7, day := 9 } (person 30 .invalidity) =
      cell.fire y2016 (person 30 .invalidity) ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .driver)).1 =
      "professional-driver" ∧
    cell.fire { year := 2020, month := 7, day := 9 } (person 30 .driver) =
      cell.fire y2016 (person 30 .driver) ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .naturalPerson)).1 =
      "natural-person-employer" ∧
    cell.fire { year := 2020, month := 7, day := 9 } (person 30 .naturalPerson) =
      cell.fire y2016 (person 30 .naturalPerson) := by
  and_intros <;> rfl

/-- On 1 January 2021, with Resolución 33/2020, each class of the Ley 116 that no new norm touches
has the answer of 2016. -/
theorem classes_on_the_first_days_of_resolucion_33 :
    (cell.fire { year := 2021, month := 1, day := 1 } (person 30 .ordinary)).1 =
      "code-hours" ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 14 .ordinary)).1 =
      "under-fifteen" ∧
    cell.fire { year := 2021, month := 1, day := 1 } (person 14 .ordinary) =
      cell.fire y2016 (person 14 .ordinary) ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 16 .ordinary)).1 =
      "fifteen-or-sixteen" ∧
    cell.fire { year := 2021, month := 1, day := 1 } (person 16 .ordinary) =
      cell.fire y2016 (person 16 .ordinary) ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 30 .armed)).1 =
      "armed-institutions" ∧
    cell.fire { year := 2021, month := 1, day := 1 } (person 30 .armed) =
      cell.fire y2016 (person 30 .armed) ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 30 .exceptional)).1 =
      "exceptional-regime" ∧
    cell.fire { year := 2021, month := 1, day := 1 } (person 30 .exceptional) =
      cell.fire y2016 (person 30 .exceptional) ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 30 .exposure)).1 =
      "health-exposure" ∧
    cell.fire { year := 2021, month := 1, day := 1 } (person 30 .exposure) =
      cell.fire y2016 (person 30 .exposure) ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 30 .partTime)).1 =
      "part-time" ∧
    cell.fire { year := 2021, month := 1, day := 1 } (person 30 .partTime) =
      cell.fire y2016 (person 30 .partTime) ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 30 .graduate)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2021, month := 1, day := 1 } (person 30 .graduate) =
      cell.fire y2016 (person 30 .graduate) ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 30 .disability)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2021, month := 1, day := 1 } (person 30 .disability) =
      cell.fire y2016 (person 30 .disability) ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 30 .invalidity)).1 =
      "partial-invalidity" ∧
    cell.fire { year := 2021, month := 1, day := 1 } (person 30 .invalidity) =
      cell.fire y2016 (person 30 .invalidity) ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 30 .driver)).1 =
      "professional-driver" ∧
    cell.fire { year := 2021, month := 1, day := 1 } (person 30 .driver) =
      cell.fire y2016 (person 30 .driver) ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 30 .naturalPerson)).1 =
      "natural-person-employer" ∧
    cell.fire { year := 2021, month := 1, day := 1 } (person 30 .naturalPerson) =
      cell.fire y2016 (person 30 .naturalPerson) := by
  and_intros <;> rfl

/-- On 29 November 2022, with the Ley 152 of 2022, each class of the Ley 116 that no new norm
touches has the answer of 2016. -/
theorem classes_on_the_first_days_of_ley_152 :
    (cell.fire { year := 2022, month := 11, day := 29 } (person 30 .ordinary)).1 =
      "code-hours" ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 14 .ordinary)).1 =
      "under-fifteen" ∧
    cell.fire { year := 2022, month := 11, day := 29 } (person 14 .ordinary) =
      cell.fire y2016 (person 14 .ordinary) ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 16 .ordinary)).1 =
      "fifteen-or-sixteen" ∧
    cell.fire { year := 2022, month := 11, day := 29 } (person 16 .ordinary) =
      cell.fire y2016 (person 16 .ordinary) ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 30 .armed)).1 =
      "armed-institutions" ∧
    cell.fire { year := 2022, month := 11, day := 29 } (person 30 .armed) =
      cell.fire y2016 (person 30 .armed) ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 30 .exceptional)).1 =
      "exceptional-regime" ∧
    cell.fire { year := 2022, month := 11, day := 29 } (person 30 .exceptional) =
      cell.fire y2016 (person 30 .exceptional) ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 30 .exposure)).1 =
      "health-exposure" ∧
    cell.fire { year := 2022, month := 11, day := 29 } (person 30 .exposure) =
      cell.fire y2016 (person 30 .exposure) ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 30 .partTime)).1 =
      "part-time" ∧
    cell.fire { year := 2022, month := 11, day := 29 } (person 30 .partTime) =
      cell.fire y2016 (person 30 .partTime) ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 30 .graduate)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2022, month := 11, day := 29 } (person 30 .graduate) =
      cell.fire y2016 (person 30 .graduate) ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 30 .disability)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2022, month := 11, day := 29 } (person 30 .disability) =
      cell.fire y2016 (person 30 .disability) ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 30 .invalidity)).1 =
      "partial-invalidity" ∧
    cell.fire { year := 2022, month := 11, day := 29 } (person 30 .invalidity) =
      cell.fire y2016 (person 30 .invalidity) ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 30 .driver)).1 =
      "professional-driver" ∧
    cell.fire { year := 2022, month := 11, day := 29 } (person 30 .driver) =
      cell.fire y2016 (person 30 .driver) ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 30 .naturalPerson)).1 =
      "natural-person-employer" ∧
    cell.fire { year := 2022, month := 11, day := 29 } (person 30 .naturalPerson) =
      cell.fire y2016 (person 30 .naturalPerson) := by
  and_intros <;> rfl

/-- On 17 March 2024, with the Decreto-Ley 81/2023, each class of the Ley 116 that no new norm
touches has the answer of 2016. -/
theorem classes_on_the_first_days_of_decreto_ley_81 :
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .ordinary)).1 =
      "code-hours" ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 14 .ordinary)).1 =
      "under-fifteen" ∧
    cell.fire { year := 2024, month := 3, day := 17 } (person 14 .ordinary) =
      cell.fire y2016 (person 14 .ordinary) ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 16 .ordinary)).1 =
      "fifteen-or-sixteen" ∧
    cell.fire { year := 2024, month := 3, day := 17 } (person 16 .ordinary) =
      cell.fire y2016 (person 16 .ordinary) ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .armed)).1 =
      "armed-institutions" ∧
    cell.fire { year := 2024, month := 3, day := 17 } (person 30 .armed) =
      cell.fire y2016 (person 30 .armed) ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .exceptional)).1 =
      "exceptional-regime" ∧
    cell.fire { year := 2024, month := 3, day := 17 } (person 30 .exceptional) =
      cell.fire y2016 (person 30 .exceptional) ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .exposure)).1 =
      "health-exposure" ∧
    cell.fire { year := 2024, month := 3, day := 17 } (person 30 .exposure) =
      cell.fire y2016 (person 30 .exposure) ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .partTime)).1 =
      "part-time" ∧
    cell.fire { year := 2024, month := 3, day := 17 } (person 30 .partTime) =
      cell.fire y2016 (person 30 .partTime) ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .graduate)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2024, month := 3, day := 17 } (person 30 .graduate) =
      cell.fire y2016 (person 30 .graduate) ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .disability)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2024, month := 3, day := 17 } (person 30 .disability) =
      cell.fire y2016 (person 30 .disability) ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .invalidity)).1 =
      "partial-invalidity" ∧
    cell.fire { year := 2024, month := 3, day := 17 } (person 30 .invalidity) =
      cell.fire y2016 (person 30 .invalidity) ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .driver)).1 =
      "professional-driver" ∧
    cell.fire { year := 2024, month := 3, day := 17 } (person 30 .driver) =
      cell.fire y2016 (person 30 .driver) ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .naturalPerson)).1 =
      "natural-person-employer" ∧
    cell.fire { year := 2024, month := 3, day := 17 } (person 30 .naturalPerson) =
      cell.fire y2016 (person 30 .naturalPerson) := by
  and_intros <;> rfl

/-- On 3 September 2026, with Resolución 56/2026, each class of the Ley 116 that no new norm touches
has the answer of 2016. -/
theorem classes_on_the_first_days_of_resolucion_56 :
    (cell.fire { year := 2026, month := 9, day := 3 } (person 30 .ordinary)).1 =
      "code-hours" ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 14 .ordinary)).1 =
      "under-fifteen" ∧
    cell.fire { year := 2026, month := 9, day := 3 } (person 14 .ordinary) =
      cell.fire y2016 (person 14 .ordinary) ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 16 .ordinary)).1 =
      "fifteen-or-sixteen" ∧
    cell.fire { year := 2026, month := 9, day := 3 } (person 16 .ordinary) =
      cell.fire y2016 (person 16 .ordinary) ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 30 .armed)).1 =
      "armed-institutions" ∧
    cell.fire { year := 2026, month := 9, day := 3 } (person 30 .armed) =
      cell.fire y2016 (person 30 .armed) ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 30 .exceptional)).1 =
      "exceptional-regime" ∧
    cell.fire { year := 2026, month := 9, day := 3 } (person 30 .exceptional) =
      cell.fire y2016 (person 30 .exceptional) ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 30 .exposure)).1 =
      "health-exposure" ∧
    cell.fire { year := 2026, month := 9, day := 3 } (person 30 .exposure) =
      cell.fire y2016 (person 30 .exposure) ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 30 .partTime)).1 =
      "part-time" ∧
    cell.fire { year := 2026, month := 9, day := 3 } (person 30 .partTime) =
      cell.fire y2016 (person 30 .partTime) ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 30 .graduate)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2026, month := 9, day := 3 } (person 30 .graduate) =
      cell.fire y2016 (person 30 .graduate) ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 30 .disability)).1 =
      "medical-ruling" ∧
    cell.fire { year := 2026, month := 9, day := 3 } (person 30 .disability) =
      cell.fire y2016 (person 30 .disability) ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 30 .invalidity)).1 =
      "partial-invalidity" ∧
    cell.fire { year := 2026, month := 9, day := 3 } (person 30 .invalidity) =
      cell.fire y2016 (person 30 .invalidity) ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 30 .driver)).1 =
      "professional-driver" ∧
    cell.fire { year := 2026, month := 9, day := 3 } (person 30 .driver) =
      cell.fire y2016 (person 30 .driver) ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 30 .naturalPerson)).1 =
      "natural-person-employer" ∧
    cell.fire { year := 2026, month := 9, day := 3 } (person 30 .naturalPerson) =
      cell.fire y2016 (person 30 .naturalPerson) := by
  and_intros <;> rfl

/-- On 17 March 2024 the Decreto-Ley 81/2023 gives a prisoner who works the working time approved in
the entity where they work, within the limits of the code. The day before, the text leaves the hours
open. -/
theorem prisoner_on_each_side_of_the_decreto_ley_81 :
    (cell.fire { year := 2024, month := 3, day := 16 } (person 30 .prisoner)).1 =
      "prisoner" ∧
    (cell.fire { year := 2024, month := 3, day := 16 } (person 30 .prisoner)).2 =
      .undetermined [prisonOpen2022] ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .prisoner)).1 =
      "prisoner" ∧
    ((cell.fire { year := 2024, month := 3, day := 17 }
        (person 30 .prisoner)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 44, unit := .hour }, per := .week }]
          [entity2024, prisoners2024, hours, week]) ∧
    ((cell.fire { year := 2024, month := 3, day := 17 }
        (person 30 .prisoner)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "Convenio Colectivo de Trabajo"))
          [prisoners2024, extra, approval, agreement]) ∧
    ((cell.fire { year := 2024, month := 3, day := 17 }
        (person 30 .prisoner)).2.map (·.maximum)).value? =
      some
        (.noRule searches [prisoners2024, demand]) := by
  and_intros <;> rfl

/-- Until 28 November 2022 the point is what the Penal Code of 1987 lists for prisoners, and from
the next day which rights of the labour code the Ley 152 of 2022 makes applicable, at sixteen too.
-/
theorem prisoner_on_each_side_of_the_ley_152 :
    (cell.fire { year := 2014, month := 6, day := 18 } (person 30 .prisoner)).1 =
      "prisoner" ∧
    (cell.fire { year := 2014, month := 6, day := 18 } (person 30 .prisoner)).2 =
      .undetermined [prisonOpen1999] ∧
    (cell.fire { year := 2022, month := 11, day := 28 } (person 30 .prisoner)).1 =
      "prisoner" ∧
    (cell.fire { year := 2022, month := 11, day := 28 } (person 30 .prisoner)).2 =
      .undetermined [prisonOpen1999] ∧
    (cell.fire { year := 2022, month := 11, day := 28 } (person 16 .prisoner)).2 =
      .undetermined [prisonOpen1999] ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 30 .prisoner)).1 =
      "prisoner" ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 30 .prisoner)).2 =
      .undetermined [prisonOpen2022] ∧
    (cell.fire { year := 2022, month := 11, day := 29 } (person 16 .prisoner)).2 =
      .undetermined [prisonOpen2022] := by
  and_intros <;> rfl

/-- The point of the Penal Code of 1987 is the same under each norm that starts a version. -/
theorem prisoner_before_the_decreto_ley_81 :
    (cell.fire firstLey118 (person 30 .prisoner)).1 =
      "prisoner" ∧
    (cell.fire firstLey118 (person 30 .prisoner)).2 =
      .undetermined [prisonOpen1999] ∧
    (cell.fire y2016 (person 30 .prisoner)).1 =
      "prisoner" ∧
    (cell.fire y2016 (person 30 .prisoner)).2 =
      .undetermined [prisonOpen1999] ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 30 .prisoner)).1 =
      "prisoner" ∧
    (cell.fire { year := 2018, month := 9, day := 1 } (person 30 .prisoner)).2 =
      .undetermined [prisonOpen1999] ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .prisoner)).1 =
      "prisoner" ∧
    (cell.fire { year := 2019, month := 4, day := 10 } (person 30 .prisoner)).2 =
      .undetermined [prisonOpen1999] ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .prisoner)).1 =
      "prisoner" ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .prisoner)).2 =
      .undetermined [prisonOpen1999] ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 30 .prisoner)).1 =
      "prisoner" ∧
    (cell.fire { year := 2021, month := 1, day := 1 } (person 30 .prisoner)).2 =
      .undetermined [prisonOpen1999] ∧
    (cell.fire y2022 (person 30 .prisoner)).1 =
      "prisoner" ∧
    (cell.fire y2022 (person 30 .prisoner)).2 =
      .undetermined [prisonOpen1999] := by
  and_intros <;> rfl

/-- From 17 March 2024 a prisoner of sixteen has seven hours a day and forty a week. Whether
overtime fits within them is left to a person. One of seventeen has the hours of the adults. -/
theorem young_prisoner_under_the_decreto_ley_81 :
    (cell.fire { year := 2024, month := 3, day := 17 } (person 16 .prisoner)).1 =
      "young-prisoner" ∧
    ((cell.fire { year := 2024, month := 3, day := 17 }
        (person 16 .prisoner)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 7, unit := .hour }, per := .day },
            { amount := { count := 40, unit := .hour }, per := .week }]
          [youths2024, prisoners2024, youths]) ∧
    ((cell.fire { year := 2024, month := 3, day := 17 }
        (person 16 .prisoner)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "Convenio Colectivo de Trabajo"))
          [prisoners2024, extra, approval, agreement]) ∧
    ((cell.fire { year := 2024, month := 3, day := 17 }
        (person 16 .prisoner)).2.map (·.maximum)).value? =
      some
        (.undetermined [youthPrisonMost]) ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 16 .prisoner)).1 =
      "young-prisoner" ∧
    cell.fire { year := 2026, month := 9, day := 3 } (person 16 .prisoner) =
      cell.fire { year := 2024, month := 3, day := 17 } (person 16 .prisoner) ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 17 .prisoner)).1 =
      "prisoner" ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 14 .prisoner)).1 =
      "under-fifteen" := by
  and_intros <;> rfl

/-- Under the Ley 189 the code governs the working time and the overtime of prisoners, and those
from fifteen to seventeen have the limits of every young worker. -/
theorem prisoner_under_the_ley_189 :
    (cell.fire { year := 2026, month := 9, day := 25 } (person 30 .prisoner)).1 =
      "prisoner" ∧
    ((cell.fire { year := 2026, month := 9, day := 25 }
        (person 30 .prisoner)).2.map (·.normal)).value? =
      some
        (.determined
          [{ amount := { count := 8, unit := .hour }, per := .day },
            { amount := { count := 44, unit := .hour }, per := .week }]
          [prisoners26, entity2024, hours26, week26]) ∧
    ((cell.fire { year := 2026, month := 9, day := 25 }
        (person 30 .prisoner)).2.map (·.overtime)).value? =
      some
        (.delegated (.body (.other "convenio colectivo de trabajo"))
          [prisoners26, extra26, approval26, clauses26, regime483]) ∧
    ((cell.fire { year := 2026, month := 9, day := 25 }
        (person 30 .prisoner)).2.map (·.maximum)).value? =
      some
        (.noRule searches [prisoners26, demand26, yearly26]) ∧
    (cell.fire { year := 2026, month := 9, day := 25 } (person 17 .prisoner)).1 =
      "fifteen-to-seventeen" ∧
    cell.fire { year := 2026, month := 9, day := 25 } (person 17 .prisoner) =
      cell.fire { year := 2026, month := 9, day := 25 } (person 17 .ordinary) ∧
    cell.fire { year := 2026, month := 9, day := 25 } (person 16 .prisoner) =
      cell.fire { year := 2026, month := 9, day := 25 } (person 16 .ordinary) := by
  and_intros <;> rfl

/-- The hours of prisoners hold on each side of 3 September 2026 and on the last day of the Ley 116.
-/
theorem prisoner_on_the_last_days_of_the_ley_116 :
    (cell.fire { year := 2026, month := 9, day := 2 } (person 30 .prisoner)).1 =
      "prisoner" ∧
    cell.fire { year := 2026, month := 9, day := 2 } (person 30 .prisoner) =
      cell.fire { year := 2024, month := 3, day := 17 } (person 30 .prisoner) ∧
    (cell.fire { year := 2026, month := 9, day := 3 } (person 30 .prisoner)).1 =
      "prisoner" ∧
    cell.fire { year := 2026, month := 9, day := 3 } (person 30 .prisoner) =
      cell.fire { year := 2024, month := 3, day := 17 } (person 30 .prisoner) ∧
    cell.fire { year := 2026, month := 9, day := 24 } (person 30 .prisoner) =
      cell.fire { year := 2024, month := 3, day := 17 } (person 30 .prisoner) := by
  and_intros <;> rfl

/-- From 17 March 2024 the prisoners whom the ministry of the armed forces rules wait for its norms,
at sixteen too. Before, they are answered as any prisoner. -/
theorem prisoner_of_the_armed_forces :
    cell.fire { year := 2022, month := 11, day := 28 } (person 30 .armedForcesPrisoner) =
      cell.fire { year := 2022, month := 11, day := 28 } (person 30 .prisoner) ∧
    (cell.fire { year := 2024, month := 3, day := 16 } (person 30 .armedForcesPrisoner)).1 =
      "prisoner" ∧
    (cell.fire { year := 2024, month := 3, day := 16 } (person 30 .armedForcesPrisoner)).2 =
      .undetermined [prisonOpen2022] ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .armedForcesPrisoner)).1 =
      "armed-forces-prisoner" ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .armedForcesPrisoner)).2 =
      .undetermined [prisonForcesGap] ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 16 .armedForcesPrisoner)).2 =
      .undetermined [prisonForcesGap] ∧
    (cell.fire december2026 (person 30 .armedForcesPrisoner)).1 =
      "armed-forces-prisoner" ∧
    (cell.fire december2026 (person 30 .armedForcesPrisoner)).2 =
      .undetermined [prisonForcesGap] ∧
    (cell.fire december2026 (person 16 .armedForcesPrisoner)).2 =
      .undetermined [prisonForcesGap] := by
  and_intros <;> rfl

/-- A seafarer with a foreign shipowner waits for norms that the mirror does not hold from the first
day of the cell, at sixteen too. On 9 July 2020 Resolución 467/2019 changes which ones. -/
theorem seafarer_on_each_side_of_resolucion_467 :
    (cell.fire { year := 2014, month := 6, day := 18 } (person 30 .seafarer)).1 =
      "seafarer" ∧
    (cell.fire { year := 2014, month := 6, day := 18 } (person 30 .seafarer)).2 =
      .undetermined [seaGap2014] ∧
    (cell.fire { year := 2014, month := 6, day := 18 } (person 16 .seafarer)).2 =
      .undetermined [seaGap2014] ∧
    (cell.fire { year := 2020, month := 7, day := 8 } (person 30 .seafarer)).2 =
      .undetermined [seaGap2014] ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .seafarer)).1 =
      "seafarer" ∧
    (cell.fire { year := 2020, month := 7, day := 9 } (person 30 .seafarer)).2 =
      .undetermined [seaGap] ∧
    (cell.fire { year := 2026, month := 9, day := 24 } (person 30 .seafarer)).1 =
      "seafarer" ∧
    (cell.fire { year := 2026, month := 9, day := 24 } (person 30 .seafarer)).2 =
      .undetermined [seaGap] ∧
    (cell.fire { year := 2026, month := 9, day := 24 } (person 16 .seafarer)).2 =
      .undetermined [seaGap] ∧
    (cell.fire { year := 2026, month := 9, day := 25 } (person 30 .seafarer)).2 =
      .undetermined [seaGap] := by
  and_intros <;> rfl

/-- The staff supplied to foreign entities wait for a resolution that the mirror does not hold until
28 September 2015, and again from 31 May 2021 to 24 September 2026, at sixteen too. -/
theorem foreign_entity_staff_waits :
    (cell.fire { year := 2014, month := 6, day := 18 } (person 30 .foreignEntityStaff)).1 =
      "foreign-entity-staff" ∧
    (cell.fire { year := 2014, month := 6, day := 18 } (person 30 .foreignEntityStaff)).2 =
      .undetermined [staffGap2014] ∧
    (cell.fire { year := 2015, month := 9, day := 28 } (person 30 .foreignEntityStaff)).1 =
      "foreign-entity-staff" ∧
    (cell.fire { year := 2015, month := 9, day := 28 } (person 30 .foreignEntityStaff)).2 =
      .undetermined [staffGap2014] ∧
    (cell.fire { year := 2021, month := 5, day := 31 } (person 30 .foreignEntityStaff)).1 =
      "foreign-entity-staff" ∧
    (cell.fire { year := 2021, month := 5, day := 31 } (person 30 .foreignEntityStaff)).2 =
      .undetermined [staffGap2021] ∧
    (cell.fire { year := 2021, month := 5, day := 31 } (person 16 .foreignEntityStaff)).2 =
      .undetermined [staffGap2021] ∧
    (cell.fire { year := 2024, month := 3, day := 17 } (person 30 .foreignEntityStaff)).2 =
      .undetermined [staffGap2021] ∧
    (cell.fire { year := 2026, month := 9, day := 24 } (person 30 .foreignEntityStaff)).2 =
      .undetermined [staffGap2021] := by
  and_intros <;> rfl

/-- From 29 September 2015 to 30 May 2021, and from 25 September 2026, the same staff have the hours
of any worker. -/
theorem foreign_entity_staff_under_the_legislation_in_force :
    (cell.fire { year := 2015, month := 9, day := 29 } (person 30 .foreignEntityStaff)).1 =
      "code-hours" ∧
    cell.fire { year := 2015, month := 9, day := 29 } (person 30 .foreignEntityStaff) =
      cell.standard y2016 ∧
    (cell.fire { year := 2021, month := 5, day := 30 } (person 30 .foreignEntityStaff)).1 =
      "code-hours" ∧
    cell.fire { year := 2021, month := 5, day := 30 } (person 30 .foreignEntityStaff) =
      cell.standard y2022 ∧
    (cell.fire { year := 2015, month := 9, day := 29 } (person 16 .foreignEntityStaff)).1 =
      "fifteen-or-sixteen" ∧
    (cell.fire { year := 2021, month := 5, day := 30 } (person 16 .foreignEntityStaff)).1 =
      "fifteen-or-sixteen" ∧
    (cell.fire { year := 2026, month := 9, day := 25 } (person 30 .foreignEntityStaff)).1 =
      "code-hours" ∧
    cell.fire { year := 2026, month := 9, day := 25 } (person 30 .foreignEntityStaff) =
      cell.standard december2026 ∧
    (cell.fire { year := 2026, month := 9, day := 25 } (person 16 .foreignEntityStaff)).1 =
      "fifteen-to-seventeen" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.LaborWorkingHours
