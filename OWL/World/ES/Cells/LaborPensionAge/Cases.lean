import OWL.World.ES.Cells.LaborPensionAge.Encoding

/-!
# Spain's pension age: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.LaborPensionAge

open OWL OWL.Topics.Labor.PensionAge.V1

/-- Sixty-five years. -/
def sixtyFive : Age := { years := 65 }

/-- A career from 26: 39 whole years paid in by 65. -/
def from26 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 26, arduous := false
    disability := false, earlierLaw := false }

/-- A career from 27: 38 whole years paid in by 65. -/
def from27 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 27, arduous := false
    disability := false, earlierLaw := false }

/-- A career from 60: five years paid in by 65. -/
def from60 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 60, arduous := false
    disability := false, earlierLaw := false }

/-- The standard person, in work of an arduous kind. -/
def arduousWork : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := true
    disability := false, earlierLaw := false }

/-- The standard person, with a disability. -/
def withDisability : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := true, earlierLaw := false }

/-- The standard person, for whom the fourth transitional provision keeps an earlier law. -/
def keptLaw : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := false, earlierLaw := true }

/-- A career from 30, in work of an arduous kind. -/
def shortArduous : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 30, arduous := true
    disability := false, earlierLaw := false }

/-- The standard person, with a disability, for whom an earlier law is kept. -/
def disabilityKept : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := true, earlierLaw := true }

/-- A day in 2017. -/
def day2017 : Date := { year := 2017, month := 6, day := 1 }

/-- A day in 2023. -/
def day2023 : Date := { year := 2023, month := 6, day := 1 }

/-- Today. -/
def december2026 : Date := { year := 2026, month := 12, day := 11 }

/-- The day before the Act's first day in the mirror is outside the cell's coverage. -/
theorem day_before_coverage :
    (cell.standard { year := 2016, month := 1, day := 1 }).1 = "outside-coverage" := by
  decide

/-- On the Act's first day in the mirror: 65 for men and for women. -/
theorem first_day_sixty_five_for_men_and_women :
    (cell.standard { year := 2016, month := 1, day := 2 }).1 = "statute" ∧
    ((cell.standard { year := 2016, month := 1, day := 2 }).2.bind (·.men)).value? =
      some sixtyFive ∧
    ((cell.standard { year := 2016, month := 1, day := 2 }).2.bind (·.women)).value? =
      some sixtyFive := by
  decide +kernel

/-- A career from 26 has 39 whole years by 65, enough for 65 in every row of the table; a career
from 27 has 38, and its age is left to a person, in both versions. -/
theorem careers_from_26_and_from_27 :
    (cell.fire day2017 from26).1 = "statute" ∧
    ((cell.fire day2017 from26).2.bind (·.men)).value? = some sixtyFive ∧
    ((cell.fire day2017 from26).2.bind (·.women)).value? = some sixtyFive ∧
    (cell.fire day2017 from27).1 = "shorter-career" ∧
    ((cell.fire day2017 from27).2.bind (·.men)).stops = [working] ∧
    ((cell.fire day2017 from27).2.bind (·.women)).stops = [working] ∧
    humanPoints (cell.fire day2017 from27).2 = [working, working] ∧
    (cell.fire day2023 from26).1 = "statute" ∧
    ((cell.fire day2023 from26).2.bind (·.men)).value? = some sixtyFive ∧
    ((cell.fire day2023 from26).2.bind (·.women)).value? = some sixtyFive ∧
    (cell.fire day2023 from27).1 = "shorter-career" ∧
    ((cell.fire day2023 from27).2.bind (·.men)).stops = [working] ∧
    ((cell.fire day2023 from27).2.bind (·.women)).stops = [working] := by
  decide +kernel

/-- A career with fewer than fifteen years by 65 is a shorter career too. -/
theorem fewer_than_fifteen_years_by_65 :
    (cell.fire december2026 from60).1 = "shorter-career" ∧
    ((cell.fire december2026 from60).2.bind (·.men)).stops = [working] := by
  decide +kernel

/-- Work of an arduous kind waits for the royal decrees, in both versions. -/
theorem arduous_work_waits_for_the_decrees :
    (cell.fire day2017 arduousWork).1 = "arduous-work" ∧
    ((cell.fire day2017 arduousWork).2.bind (·.men)).stops = [lowering] ∧
    ((cell.fire day2017 arduousWork).2.bind (·.women)).stops = [lowering] ∧
    (cell.fire day2023 arduousWork).1 = "arduous-work" ∧
    ((cell.fire day2023 arduousWork).2.bind (·.men)).stops = [lowering] ∧
    ((cell.fire day2023 arduousWork).2.bind (·.women)).stops = [lowering] := by
  decide +kernel

/-- A disability waits for the royal decree of article 206.2, and from 2022 of article 206
bis.1. -/
theorem disability_waits_for_the_decree :
    (cell.fire day2017 withDisability).1 = "disability" ∧
    ((cell.fire day2017 withDisability).2.bind (·.men)).stops = [reduction] ∧
    ((cell.fire day2017 withDisability).2.bind (·.women)).stops = [reduction] ∧
    (cell.fire day2023 withDisability).1 = "disability" ∧
    ((cell.fire day2023 withDisability).2.bind (·.men)).stops = [reductionBis] ∧
    ((cell.fire day2023 withDisability).2.bind (·.women)).stops = [reductionBis] := by
  decide +kernel

/-- On 1 January 2022 article 206 takes new words and article 206 bis begins: the standard
answer is the same, and a disability waits for the decree of the new article. -/
theorem new_words_of_2022 :
    (cell.standard { year := 2021, month := 12, day := 31 }).1 = "statute" ∧
    (cell.standard { year := 2022, month := 1, day := 1 }).1 = "statute" ∧
    Same.same (cell.standard { year := 2022, month := 1, day := 1 }).2
      (cell.standard { year := 2021, month := 12, day := 31 }).2 = true ∧
    ((cell.fire { year := 2021, month := 12, day := 31 } withDisability).2.bind (·.men)).stops =
      [reduction] ∧
    ((cell.fire { year := 2022, month := 1, day := 1 } withDisability).2.bind (·.men)).stops =
      [reductionBis] := by
  decide +kernel

/-- An earlier law kept by the fourth transitional provision waits for that law, in both
versions. -/
theorem earlier_law_waits_for_that_law :
    (cell.fire day2017 keptLaw).1 = "earlier-law" ∧
    ((cell.fire day2017 keptLaw).2.bind (·.men)).stops = [earlier] ∧
    ((cell.fire day2017 keptLaw).2.bind (·.women)).stops = [earlier] ∧
    (cell.fire december2026 keptLaw).1 = "earlier-law" ∧
    ((cell.fire december2026 keptLaw).2.bind (·.men)).stops = [earlier] ∧
    ((cell.fire december2026 keptLaw).2.bind (·.women)).stops = [earlier] := by
  decide +kernel

/-- Two exceptions together, and no text ranks them: Core's conflict. -/
theorem two_exceptions_together_are_a_conflict :
    (cell.fire day2023 shortArduous).1 = "conflict" ∧
    (cell.fire day2017 disabilityKept).1 = "conflict" := by
  decide +kernel

/-- The standard question today: 65 for men and for women. -/
theorem standard_question_in_december_2026 :
    (cell.standard december2026).1 = "statute" ∧
    ((cell.standard december2026).2.bind (·.men)).value? = some sixtyFive ∧
    ((cell.standard december2026).2.bind (·.women)).value? = some sixtyFive := by
  decide +kernel

end OWL.World.ES.Cells.LaborPensionAge
