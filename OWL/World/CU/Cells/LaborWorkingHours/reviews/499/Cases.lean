import OWL.World.CU.Cells.LaborWorkingHours.Encoding

/-!
# Cuba's working hours: the cases of review 499

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.LaborWorkingHours

open OWL OWL.Topics.Labor.WorkingHours.V1

/-- 17 June 2014, the day before the mirror dates the Labour Code of 2013. -/
def r499_eve : Date := { year := 2014, month := 6, day := 17 }

/-- 18 June 2014, the day the mirror dates the Labour Code of 2013 and its Regulation. -/
def r499_first : Date := { year := 2014, month := 6, day := 18 }

/-- 27 June 2014, the day before the mirror dates Law 118. -/
def r499_beforeInvest : Date := { year := 2014, month := 6, day := 27 }

/-- 28 June 2014, the day the mirror dates Law 118 of foreign investment. -/
def r499_invest : Date := { year := 2014, month := 6, day := 28 }

/-- A day in 2018, before the Constitution of 2019. -/
def r499_in2018 : Date := { year := 2018, month := 6, day := 1 }

/-- A day in 2020. -/
def r499_in2020 : Date := { year := 2020, month := 6, day := 1 }

/-- 24 September 2026, the last day of the Labour Code of 2013. -/
def r499_lastOld : Date := { year := 2026, month := 9, day := 24 }

/-- 25 September 2026, the first day of the Labour Code of 2026. -/
def r499_firstNew : Date := { year := 2026, month := 9, day := 25 }

/-- 1 December 2026. -/
def r499_dec2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Seven hours a day. -/
def r499_seven : TimeRate :=
  { amount := { count := 7, unit := .hour }, per := .day }

/-- Eight hours a day. -/
def r499_eight : TimeRate :=
  { amount := { count := 8, unit := .hour }, per := .day }

/-- Forty hours a week. -/
def r499_forty : TimeRate :=
  { amount := { count := 40, unit := .hour }, per := .week }

/-- Forty-four hours a week. -/
def r499_fortyFour : TimeRate :=
  { amount := { count := 44, unit := .hour }, per := .week }

/-- The limits of the normal working time, where the cell gives them as figures. -/
def r499_normal : Date → Local → Option (List TimeRate) :=
  fun d l => (cell.fire d l).2.value?.bind fun a => a.normal.value?

/-- The start of overtime, where the cell gives it as figures. -/
def r499_overtime : Date → Local → Option (List TimeRate) :=
  fun d l => (cell.fire d l).2.value?.bind fun a => a.overtime.value?

/-- The maximum, where the cell gives it as figures. -/
def r499_maximum : Date → Local → Option (List TimeRate) :=
  fun d l => (cell.fire d l).2.value?.bind fun a => a.maximum.value?

/-- A worker aged 30 under the arrangement `ordinary`. -/
def r499_ordinary : Local :=
  { age := 30, arrangement := .ordinary }

/-- A worker aged 30 under the arrangement `exceptional`. -/
def r499_exceptional : Local :=
  { age := 30, arrangement := .exceptional }

/-- A worker aged 30 under the arrangement `exposure`. -/
def r499_exposure : Local :=
  { age := 30, arrangement := .exposure }

/-- A worker aged 30 under the arrangement `partTime`. -/
def r499_partTime : Local :=
  { age := 30, arrangement := .partTime }

/-- A worker aged 30 under the arrangement `graduate`. -/
def r499_graduate : Local :=
  { age := 30, arrangement := .graduate }

/-- A worker aged 30 under the arrangement `disability`. -/
def r499_disability : Local :=
  { age := 30, arrangement := .disability }

/-- A worker aged 30 under the arrangement `invalidity`. -/
def r499_invalidity : Local :=
  { age := 30, arrangement := .invalidity }

/-- A worker aged 30 under the arrangement `driver`. -/
def r499_driver : Local :=
  { age := 30, arrangement := .driver }

/-- A worker aged 30 under the arrangement `naturalPerson`. -/
def r499_naturalPerson : Local :=
  { age := 30, arrangement := .naturalPerson }

/-- A worker aged 30 under the arrangement `armed`. -/
def r499_armed : Local :=
  { age := 30, arrangement := .armed }

/-- A worker aged 30 under the arrangement `shifts`. -/
def r499_shifts : Local :=
  { age := 30, arrangement := .shifts }

/-- A worker aged 30 under the arrangement `professional`. -/
def r499_professional : Local :=
  { age := 30, arrangement := .professional }

/-- A worker aged 30 under the arrangement `reduction`. -/
def r499_reduction : Local :=
  { age := 30, arrangement := .reduction }

/-- A worker aged 30 under the arrangement `seafarer`. -/
def r499_seafarer : Local :=
  { age := 30, arrangement := .seafarer }

/-- A worker aged 30 under the arrangement `notPermanentResident`. -/
def r499_notPermanentResident : Local :=
  { age := 30, arrangement := .notPermanentResident }

/-- A worker aged 30 under the arrangement `unlistedForeigner`. -/
def r499_unlistedForeigner : Local :=
  { age := 30, arrangement := .unlistedForeigner }

/-- A worker aged 30 under the arrangement `foreignInvestmentPost`. -/
def r499_foreignInvestmentPost : Local :=
  { age := 30, arrangement := .foreignInvestmentPost }

/-- A worker of an age under no arrangement apart. -/
def r499_aged : Nat → Local := fun n => { age := n, arrangement := .ordinary }

/-- The day before is outside the cell. -/
theorem r499_day_before_is_outside :
    (cell.standard r499_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 87 of the Labour Code of 2013: a working day of eight hours. -/
theorem r499_eight_a_day_on_the_first_day :
    (r499_normal r499_first r499_ordinary).any (fun x => x.contains r499_eight) = true := by
  and_intros <;> rfl

/-- Eight hours a day in 2020, as article 67 of the Constitution says too. -/
theorem r499_eight_a_day_in_2020 :
    (r499_normal r499_in2020 r499_ordinary).any (fun x => x.contains r499_eight) = true ∧
    r499_maximum r499_in2020 r499_ordinary = none := by
  and_intros <;> rfl

/-- Article 220 of the Labour Code of 2026: eight hours a day. -/
theorem r499_eight_a_day_under_the_new_code :
    (r499_normal r499_firstNew r499_ordinary).any (fun x => x.contains r499_eight) = true ∧
    (r499_normal r499_dec2026 r499_ordinary).any (fun x => x.contains r499_eight) = true ∧
    r499_maximum r499_dec2026 r499_ordinary = none := by
  and_intros <;> rfl

/-- Article 65 of the Code of 2013: at fifteen and sixteen, no more than seven hours a day or
forty a week. -/
theorem r499_young_of_sixteen :
    (r499_normal r499_first (r499_aged 16)).any (fun x => x.contains r499_seven) = true ∧
    (r499_normal r499_first (r499_aged 16)).any (fun x => x.contains r499_forty) = true ∧
    (r499_normal r499_first (r499_aged 16)).any (fun x => x.contains r499_eight) = false := by
  and_intros <;> rfl

/-- So at fifteen in 2020. -/
theorem r499_young_of_fifteen :
    (r499_normal r499_in2020 (r499_aged 15)).any (fun x => x.contains r499_seven) = true ∧
    (r499_normal r499_in2020 (r499_aged 15)).any (fun x => x.contains r499_forty) = true := by
  and_intros <;> rfl

/-- Until 24 September 2026 a worker of seventeen has the ordinary working day. -/
theorem r499_seventeen_before_the_new_code :
    (r499_normal r499_lastOld (r499_aged 17)).any (fun x => x.contains r499_eight) = true ∧
    (r499_normal r499_lastOld (r499_aged 17)).any (fun x => x.contains r499_seven) = false := by
  and_intros <;> rfl

/-- Article 133.3 of the Code of 2026: under eighteen, no work over seven hours a day or forty a
week. -/
theorem r499_seventeen_under_the_new_code :
    (r499_maximum r499_firstNew (r499_aged 17)).any (fun x => x.contains r499_seven) = true ∧
    (r499_maximum r499_firstNew (r499_aged 17)).any (fun x => x.contains r499_forty) = true := by
  and_intros <;> rfl

/-- At eighteen the ordinary rule. -/
theorem r499_eighteen_under_the_new_code :
    (r499_normal r499_dec2026 (r499_aged 18)).any (fun x => x.contains r499_eight) = true ∧
    (r499_normal r499_dec2026 (r499_aged 18)).any (fun x => x.contains r499_seven) = false := by
  and_intros <;> rfl

/-- Article 86 of the Code of 2013 and article 218.2 of that of 2026: the heads approve an
exceptional regime, and no figure is set. -/
theorem r499_exceptional_regime :
    r499_normal r499_in2020 r499_exceptional = none ∧
    r499_normal r499_dec2026 r499_exceptional = none := by
  and_intros <;> rfl

/-- Articles 88 and 224.1 a): a shorter day that the Minister approves post by post. -/
theorem r499_exposure_to_harm :
    r499_normal r499_in2020 r499_exposure = none ∧
    r499_normal r499_dec2026 r499_exposure = none := by
  and_intros <;> rfl

/-- Articles 27 and 54.1: the parties agree the shorter time. -/
theorem r499_part_time :
    r499_normal r499_in2020 r499_partTime = none ∧
    r499_normal r499_dec2026 r499_partTime = none := by
  and_intros <;> rfl

/-- Article 14 of the Regulation and article 35.2 of the Code of 2026: a medical commission
rules a shorter time. -/
theorem r499_graduate_of_special_education :
    r499_normal r499_in2020 r499_graduate = none ∧
    r499_normal r499_dec2026 r499_graduate = none := by
  and_intros <;> rfl

/-- Article 14 of the Regulation: so for a person with a disability. -/
theorem r499_shorter_time_for_a_disability :
    r499_normal r499_in2020 r499_disability = none := by
  and_intros <;> rfl

/-- Article 49 c) of Law 105 and article 300 c) of the Code of 2026: the employer reduces the
hours. -/
theorem r499_partial_invalidity :
    r499_normal r499_in2020 r499_invalidity = none ∧
    r499_normal r499_dec2026 r499_invalidity = none := by
  and_intros <;> rfl

/-- Article 74 a) of the Code of 2013: eight hours a day. -/
theorem r499_employed_by_a_natural_person :
    (r499_normal r499_in2020 r499_naturalPerson).any (fun x => x.contains r499_eight) = true := by
  and_intros <;> rfl

/-- The fourth final provision of the Code of 2013 and the tenth special one of that of 2026
leave the military to their two ministries. -/
theorem r499_armed_forces :
    r499_normal r499_in2020 r499_armed = none ∧
    r499_overtime r499_in2020 r499_armed = none ∧
    r499_maximum r499_in2020 r499_armed = none ∧
    r499_normal r499_dec2026 r499_armed = none := by
  and_intros <;> rfl

/-- Article 219.3 of the Code of 2026: shifts may run over, on an average of eight hours a day
and forty-four a week. -/
theorem r499_shift_work :
    (r499_normal r499_in2020 r499_shifts).any (fun x => x.contains r499_eight) = true ∧
    (r499_normal r499_dec2026 r499_shifts).any (fun x => x.contains r499_eight) = true ∧
    (r499_normal r499_dec2026 r499_shifts).any (fun x => x.contains r499_fortyFour) = true := by
  and_intros <;> rfl

/-- Article 224.1 c) of the Code of 2026 opens an agreed shorter day; before it there is none.
-/
theorem r499_professional_activities :
    (r499_normal r499_lastOld r499_professional).any (fun x => x.contains r499_eight) = true ∧
    r499_normal r499_firstNew r499_professional = none := by
  and_intros <;> rfl

/-- Article 203 c) of the Code of 2026: an agreed temporary reduction. -/
theorem r499_reduction_for_economic_reasons :
    (r499_normal r499_lastOld r499_reduction).any (fun x => x.contains r499_eight) = true ∧
    r499_normal r499_firstNew r499_reduction = none := by
  and_intros <;> rfl

/-- Article 449.1 of the Code of 2026 sends seafarers on foreign ships to specific rules. -/
theorem r499_seafarers :
    (r499_normal r499_lastOld r499_seafarer).any (fun x => x.contains r499_eight) = true ∧
    r499_normal r499_firstNew r499_seafarer = none := by
  and_intros <;> rfl

/-- Article 9 a) of the Code of 2013 takes in permanent residents only; article 3.2 of that of
2026 takes in five classifications. -/
theorem r499_not_a_permanent_resident :
    r499_normal r499_in2018 r499_notPermanentResident = none ∧
    (r499_normal r499_dec2026 r499_notPermanentResident).any
      (fun x => x.contains r499_eight) = true := by
  and_intros <;> rfl

/-- A foreigner under none of the five classifications, in 2018. -/
theorem r499_unlisted_foreigner :
    r499_normal r499_in2018 r499_unlistedForeigner = none := by
  and_intros <;> rfl

/-- On 27 June 2014 such a post is outside the Code like any other work of a non-resident. -/
theorem r499_post_before_law_118 :
    r499_normal r499_beforeInvest r499_foreignInvestmentPost = none := by
  and_intros <;> rfl

/-- Article 28.2 of Law 118: the enterprise’s bodies or the parties determine the labour regime.
-/
theorem r499_post_of_article_28_2 :
    r499_normal r499_invest r499_foreignInvestmentPost = none ∧
    r499_normal r499_lastOld r499_foreignInvestmentPost = none ∧
    r499_maximum r499_in2020 r499_foreignInvestmentPost = none := by
  and_intros <;> rfl

/-- From 25 September 2026 the adaptations may not affect the workers’ rights (article 7 of the
Code of 2026). -/
theorem r499_post_under_the_new_code :
    (r499_normal r499_firstNew r499_foreignInvestmentPost).any
      (fun x => x.contains r499_eight) = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.LaborWorkingHours
