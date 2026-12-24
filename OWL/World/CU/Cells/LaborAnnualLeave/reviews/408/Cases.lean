import OWL.World.CU.Cells.LaborAnnualLeave.Encoding

/-!
# Cuba's annual leave: the cases of review 408

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. Those on a post of article 28.2 of
Law 118/2014 were added for the second amendment, before the amended files were read.
-/

namespace OWL.World.CU.Cells.LaborAnnualLeave

open OWL OWL.Topics.Labor.AnnualLeave.V1

/-- 17 June 2014, the day before the Labour Code of 2013 is held. -/
def r408_eve : Date := { year := 2014, month := 6, day := 17 }

/-- 18 June 2014, the day the mirror dates the Labour Code of 2013. -/
def r408_firstDay : Date := { year := 2014, month := 6, day := 18 }

/-- A day in 2020. -/
def r408_in2020 : Date := { year := 2020, month := 6, day := 1 }

/-- 24 September 2026, the last day of the Labour Code of 2013. -/
def r408_lastOld : Date := { year := 2026, month := 9, day := 24 }

/-- 25 September 2026, the first day of the Labour Code of 2026. -/
def r408_firstNew : Date := { year := 2026, month := 9, day := 25 }

/-- 1 December 2026. -/
def r408_dec2026 : Date := { year := 2026, month := 12, day := 1 }

/-- 27 June 2014, the day before the mirror dates Law 118. -/
def r408_beforeInvest : Date := { year := 2014, month := 6, day := 27 }

/-- 28 June 2014, the day the mirror dates Law 118 of foreign investment. -/
def r408_invest : Date := { year := 2014, month := 6, day := 28 }

/-- 3 September 2026, when Decree-Law 128 changes other articles of Law 118. -/
def r408_sep2026 : Date := { year := 2026, month := 9, day := 3 }

/-- Article 101 of the Labour Code of 2013: a month for eleven months of work, of thirty calendar
days. -/
theorem r408_month_on_the_first_day :
    (cell.standard r408_firstDay).2.value? = some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Thirty calendar days in 2020. -/
theorem r408_month_in_2020 :
    (cell.standard r408_in2020).2.value? = some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Thirty days until the new Code. -/
theorem r408_month_on_the_last_old_day :
    (cell.standard r408_lastOld).2.value? = some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Article 238 of the Labour Code of 2026 keeps the month of thirty calendar days. -/
theorem r408_month_on_the_first_new_day :
    (cell.standard r408_firstNew).2.value? = some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- Thirty days in December 2026. -/
theorem r408_month_in_december_2026 :
    (cell.standard r408_dec2026).2.value? = some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- For the standard worker nothing stands in the way. -/
theorem r408_standard_leaves_nothing_open :
    isPartial (cell.standard r408_in2020).2 = false := by
  and_intros <;> rfl

/-- The day before is outside the cell. -/
theorem r408_day_before_is_outside :
    (cell.standard r408_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 107 of the Code of 2013: a worker kept at work in exceptional circumstances is sure of
seven days of effective rest. -/
theorem r408_kept_first_day :
    ((cell.fire r408_firstDay
      { underElevenMonths := false, partTime := false, keptAtWork := true,
        regime := .ordinary }).2.value?).map (fun a => a.leave.count) = some 7 := by
  and_intros <;> rfl

/-- Seven days until the new Code. -/
theorem r408_kept_last_old_day :
    ((cell.fire r408_lastOld
      { underElevenMonths := false, partTime := false, keptAtWork := true,
        regime := .ordinary }).2.value?).map (fun a => a.leave.count) = some 7 := by
  and_intros <;> rfl

/-- Article 243.4 of the Code of 2026: fifteen days of effective rest at least. -/
theorem r408_kept_first_new_day :
    ((cell.fire r408_firstNew
      { underElevenMonths := false, partTime := false, keptAtWork := true,
        regime := .ordinary }).2.value?).map (fun a => a.leave.count) = some 15 := by
  and_intros <;> rfl

/-- Article 74 c) of the Code of 2013: a natural person who employs must give seven calendar days at
least. -/
theorem r408_natural_first_day :
    (cell.fire r408_firstDay
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .naturalPerson }).2.value? = some { leave := { count := 7, unit := .day } } := by
  and_intros <;> rfl

/-- Seven days until the new Code. -/
theorem r408_natural_last_old_day :
    (cell.fire r408_lastOld
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .naturalPerson }).2.value? = some { leave := { count := 7, unit := .day } } := by
  and_intros <;> rfl

/-- Article 425 of the Code of 2026: a natural person who employs gives the Code's leave. -/
theorem r408_natural_first_new_day :
    (cell.fire r408_firstNew
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .naturalPerson }).2.value? = some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- The fourth final provision of the Code of 2013 leaves the leave of the military to the two
ministries: the Code states no figure. -/
theorem r408_armed_old :
    (cell.fire r408_in2020
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .armedInstitutions }).2.value? = none := by
  and_intros <;> rfl

/-- The tenth special provision of the Code of 2026 does the same. -/
theorem r408_armed_new :
    (cell.fire r408_dec2026
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .armedInstitutions }).2.value? = none := by
  and_intros <;> rfl

/-- Article 449.1 of the Code of 2026: seafarers on foreign ships are under specific rules. -/
theorem r408_seafarer_new :
    (cell.fire r408_dec2026
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .seafarer }).2.value? = none := by
  and_intros <;> rfl

/-- Article 444.1 of the Code of 2026: rights abroad are as the specific rules provide. -/
theorem r408_abroad_new :
    (cell.fire r408_dec2026
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .workingAbroad }).2.value? = none := by
  and_intros <;> rfl

/-- Articles 4 and 9 a) of the Code of 2013 cover Cubans and permanent residents: it states no
leave for any other foreigner. -/
theorem r408_temporary_first_day :
    (cell.fire r408_firstDay
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .notPermanentResident }).2.value? = none := by
  and_intros <;> rfl

/-- No figure in 2020 either. -/
theorem r408_temporary_in_2020 :
    (cell.fire r408_in2020
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .notPermanentResident }).2.value? = none := by
  and_intros <;> rfl

/-- No figure on the last day of the Code of 2013. -/
theorem r408_temporary_last_old_day :
    (cell.fire r408_lastOld
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .notPermanentResident }).2.value? = none := by
  and_intros <;> rfl

/-- Article 107 of the Code of 2013 does not reach them either. -/
theorem r408_temporary_kept_old :
    (cell.fire r408_in2020
      { underElevenMonths := false, partTime := false, keptAtWork := true,
        regime := .notPermanentResident }).2.value? = none := by
  and_intros <;> rfl

/-- Article 3.2 of the Code of 2026 applies it to temporary residents: the common month. -/
theorem r408_temporary_first_new_day :
    (cell.fire r408_firstNew
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .notPermanentResident }).2.value? =
        some { leave := { count := 30, unit := .day } } := by
  and_intros <;> rfl

/-- And the common floor where they are kept at work. -/
theorem r408_temporary_kept_new :
    (cell.fire r408_dec2026
      { underElevenMonths := false, partTime := false, keptAtWork := true,
        regime := .notPermanentResident }).2.value? =
        some { leave := { count := 15, unit := .day } } := by
  and_intros <;> rfl

/-- A foreigner in none of the classifications of article 3.2 is under neither Code. -/
theorem r408_unlisted_old :
    (cell.fire r408_in2020
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .unlistedForeigner }).2.value? = none := by
  and_intros <;> rfl

/-- Nor under the Code of 2026. -/
theorem r408_unlisted_new :
    (cell.fire r408_dec2026
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .unlistedForeigner }).2.value? = none := by
  and_intros <;> rfl

/-- Nor where they are kept at work. -/
theorem r408_unlisted_kept_new :
    (cell.fire r408_dec2026
      { underElevenMonths := false, partTime := false, keptAtWork := true,
        regime := .unlistedForeigner }).2.value? = none := by
  and_intros <;> rfl

/-- Before Law 118 the mirror holds no rule for such a post: the law of investment then in force,
Law 77, is not held, and the Labour Code does not cover the person. -/
theorem r408_post_first_day :
    (cell.fire r408_firstDay
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2.value? = none ∧
    isPartial (cell.fire r408_firstDay
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2 = true := by
  and_intros <;> rfl

/-- Still so on 27 June 2014. Law 118 is in force ninety days after its approval, which the mirror
counts to 28 June from the day a chamber of commerce gave: no official text states it. -/
theorem r408_post_before_law_118 :
    (cell.fire r408_beforeInvest
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2.value? = none ∧
    isPartial (cell.fire r408_beforeInvest
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2 = true := by
  and_intros <;> rfl

/-- Article 28.2 of Law 118 leaves the labour regime, rights and obligations of these workers to the
bodies of the enterprise or the parties: no figure, and nothing the text leaves open. -/
theorem r408_post_first_day_of_law_118 :
    (cell.fire r408_invest
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2.isDetermined = false ∧
    (cell.fire r408_invest
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2.stops = [] := by
  and_intros <;> rfl

/-- So in 2020. -/
theorem r408_post_in_2020 :
    (cell.fire r408_in2020
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2.isDetermined = false ∧
    (cell.fire r408_in2020
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2.stops = [] := by
  and_intros <;> rfl

/-- Where the worker is kept at work, that too is part of the regime the bodies determine. -/
theorem r408_post_kept_2020 :
    (cell.fire r408_in2020
      { underElevenMonths := false, partTime := false, keptAtWork := true,
        regime := .foreignInvestmentPost }).2.isDetermined = false ∧
    (cell.fire r408_in2020
      { underElevenMonths := false, partTime := false, keptAtWork := true,
        regime := .foreignInvestmentPost }).2.stops = [] := by
  and_intros <;> rfl

/-- And where the worker does not work eleven months. -/
theorem r408_post_short_year_2020 :
    (cell.fire r408_in2020
      { underElevenMonths := true, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2.isDetermined = false ∧
    (cell.fire r408_in2020
      { underElevenMonths := true, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2.stops = [] := by
  and_intros <;> rfl

/-- Decree-Law 128 leaves article 28 as it was. -/
theorem r408_post_after_decree_law_128 :
    (cell.fire r408_sep2026
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2.isDetermined = false ∧
    (cell.fire r408_sep2026
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2.stops = [] := by
  and_intros <;> rfl

/-- So on the last day of the Code of 2013. -/
theorem r408_post_last_old_day :
    (cell.fire r408_lastOld
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2.isDetermined = false ∧
    (cell.fire r408_lastOld
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2.stops = [] := by
  and_intros <;> rfl

/-- Articles 3.2 and 7 of the Code of 2026 apply it to them, and adaptations for foreign investment
may not affect their rights: the common month. -/
theorem r408_post_first_new_day :
    ((cell.fire r408_firstNew
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .foreignInvestmentPost }).2.value?).map (fun a => a.leave.count) = some 30 := by
  and_intros <;> rfl

/-- And the common floor where kept at work. -/
theorem r408_post_kept_new :
    ((cell.fire r408_dec2026
      { underElevenMonths := false, partTime := false, keptAtWork := true,
        regime := .foreignInvestmentPost }).2.value?).map (fun a => a.leave.count) = some 15 := by
  and_intros <;> rfl

/-- A permanent resident in foreign investment stays under the common regime. -/
theorem r408_resident_first_day_of_law_118 :
    ((cell.fire r408_invest
      { underElevenMonths := false, partTime := false, keptAtWork := false,
        regime := .ordinary }).2.value?).map (fun a => a.leave.count) = some 30 := by
  and_intros <;> rfl

end OWL.World.CU.Cells.LaborAnnualLeave
