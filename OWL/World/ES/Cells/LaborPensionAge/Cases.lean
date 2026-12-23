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
    disability := false, earlierLaw := false
    group := .other, partTime := false }

/-- A career from 27: 38 whole years paid in by 65. -/
def from27 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 27, arduous := false
    disability := false, earlierLaw := false
    group := .other, partTime := false }

/-- A career from 60: five years paid in by 65. -/
def from60 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 60, arduous := false
    disability := false, earlierLaw := false
    group := .other, partTime := false }

/-- The standard person, in work of an arduous kind. -/
def arduousWork : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := true
    disability := false, earlierLaw := false
    group := .other, partTime := false }

/-- The standard person, with a disability. -/
def withDisability : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := true, earlierLaw := false
    group := .other, partTime := false }

/-- The standard person, for whom the fourth transitional provision keeps an earlier law. -/
def keptLaw : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := false, earlierLaw := true
    group := .other, partTime := false }

/-- A career from 30, in work of an arduous kind. -/
def shortArduous : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 30, arduous := true
    disability := false, earlierLaw := false
    group := .other, partTime := false }

/-- The standard person, with a disability, for whom an earlier law is kept. -/
def disabilityKept : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := true, earlierLaw := true
    group := .other, partTime := false }

/-- The standard person, a member of the Ertzaintza. -/
def ertzaintzaMember : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := false, earlierLaw := false
    group := .ertzaintza, partTime := false }

/-- The standard person, a member of the Mossos d'Esquadra. -/
def mossosMember : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := false, earlierLaw := false
    group := .mossos, partTime := false }

/-- The standard person, a member of the Policía Foral de Navarra. -/
def foralMember : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := false, earlierLaw := false
    group := .foral, partTime := false }

/-- The standard person, who has worked part-time. -/
def partTimer : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := false, earlierLaw := false
    group := .other, partTime := true }

/-- The standard person, a worker of a special scheme with reducing coefficients recognised
in 2007. -/
def schemeWorker : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := false, earlierLaw := false
    group := .coefficients, partTime := false }

/-- A career from 30, in the Ertzaintza. -/
def shortErtzaintza : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := false
    group := .ertzaintza, partTime := false }

/-- A career from 30, part-time. -/
def shortPartTimer : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := false
    group := .other, partTime := true }

/-- The last day before the Mossos d'Esquadra and the Policía Foral de Navarra have an age of
their own. -/
def lastDay2021 : Date := { year := 2021, month := 12, day := 31 }

/-- The first day they have one. -/
def firstDay2022 : Date := { year := 2022, month := 1, day := 1 }

/-- The last day on which article 247 counts part-time work by the share of the working day. -/
def lastPartDay : Date := { year := 2023, month := 9, day := 30 }

/-- The first day on which it counts part-time work whole. -/
def wholeDay : Date := { year := 2023, month := 10, day := 1 }

/-- A day in 2017. -/
def day2017 : Date := { year := 2017, month := 6, day := 1 }

/-- A day in 2023. -/
def day2023 : Date := { year := 2023, month := 6, day := 1 }

/-- Today. -/
def december2026 : Date := { year := 2026, month := 12, day := 11 }

/-- The Act's first day in the mirror. -/
def firstDay : Date := { year := 2016, month := 1, day := 2 }

/-- The last day of 2026. -/
def lastDay2026 : Date := { year := 2026, month := 12, day := 31 }

/-- The day before the Act's first day in the mirror is outside the cell's coverage. -/
theorem day_before_coverage :
    (cell.standard { year := 2016, month := 1, day := 1 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- On the Act's first day in the mirror: 65 for men and for women. -/
theorem first_day_sixty_five_for_men_and_women :
    (cell.standard { year := 2016, month := 1, day := 2 }).1 = "statute" ∧
    ((cell.standard { year := 2016, month := 1, day := 2 }).2.bind (·.men)).value? =
      some sixtyFive ∧
    ((cell.standard { year := 2016, month := 1, day := 2 }).2.bind (·.women)).value? =
      some sixtyFive := by
  and_intros <;> rfl

/-- A career from 26 has 39 whole years by 65, enough for 65 in every row of the table. A career
from 27 has 38: born on 1 July 1960, the person is 65 in 2025, when the row asks 38 years and 3
months, and has them three months later, in both versions. -/
theorem careers_from_26_and_from_27 :
    (cell.fire day2017 from26).1 = "statute" ∧
    ((cell.fire day2017 from26).2.bind (·.men)).value? = some sixtyFive ∧
    ((cell.fire day2017 from26).2.bind (·.women)).value? = some sixtyFive ∧
    (cell.fire day2017 from27).1 = "career-from-27" ∧
    ((cell.fire day2017 from27).2.bind (·.men)).value? = some { years := 65, months := 3 } ∧
    ((cell.fire day2017 from27).2.bind (·.women)).value? = some { years := 65, months := 3 } ∧
    (cell.fire day2023 from26).1 = "statute" ∧
    ((cell.fire day2023 from26).2.bind (·.men)).value? = some sixtyFive ∧
    ((cell.fire day2023 from26).2.bind (·.women)).value? = some sixtyFive ∧
    (cell.fire day2023 from27).1 = "career-from-27" ∧
    ((cell.fire day2023 from27).2.bind (·.men)).value? = some { years := 65, months := 3 } ∧
    ((cell.fire day2023 from27).2.bind (·.women)).value? = some { years := 65, months := 3 } := by
  and_intros <;> rfl

/-- A career from 60 has fifteen years paid in only at 75: its age is left to a person. -/
theorem fewer_than_fifteen_years_by_65 :
    (cell.fire december2026 from60).1 = "shorter-career" ∧
    ((cell.fire december2026 from60).2.bind (·.men)).stops = [working] := by
  and_intros <;> rfl

/-- Work of an arduous kind waits for the royal decrees, in both versions. -/
theorem arduous_work_waits_for_the_decrees :
    (cell.fire day2017 arduousWork).1 = "arduous-work" ∧
    ((cell.fire day2017 arduousWork).2.bind (·.men)).stops = [lowering] ∧
    ((cell.fire day2017 arduousWork).2.bind (·.women)).stops = [lowering] ∧
    (cell.fire day2023 arduousWork).1 = "arduous-work" ∧
    ((cell.fire day2023 arduousWork).2.bind (·.men)).stops = [lowering] ∧
    ((cell.fire day2023 arduousWork).2.bind (·.women)).stops = [lowering] := by
  and_intros <;> rfl

/-- A disability waits for the royal decree of article 206.2, and from 2022 of article 206
bis.1. -/
theorem disability_waits_for_the_decree :
    (cell.fire day2017 withDisability).1 = "disability" ∧
    ((cell.fire day2017 withDisability).2.bind (·.men)).stops = [reduction] ∧
    ((cell.fire day2017 withDisability).2.bind (·.women)).stops = [reduction] ∧
    (cell.fire day2023 withDisability).1 = "disability" ∧
    ((cell.fire day2023 withDisability).2.bind (·.men)).stops = [reductionBis] ∧
    ((cell.fire day2023 withDisability).2.bind (·.women)).stops = [reductionBis] := by
  and_intros <;> rfl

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
  and_intros <;> rfl

/-- An earlier law kept by the fourth transitional provision waits for that law, in both
versions. -/
theorem earlier_law_waits_for_that_law :
    (cell.fire day2017 keptLaw).1 = "earlier-law" ∧
    ((cell.fire day2017 keptLaw).2.bind (·.men)).stops = [earlier] ∧
    ((cell.fire day2017 keptLaw).2.bind (·.women)).stops = [earlier] ∧
    (cell.fire december2026 keptLaw).1 = "earlier-law" ∧
    ((cell.fire december2026 keptLaw).2.bind (·.men)).stops = [earlier] ∧
    ((cell.fire december2026 keptLaw).2.bind (·.women)).stops = [earlier] := by
  and_intros <;> rfl

/-- Two exceptions together, and no text ranks them: Core's conflict. -/
theorem two_exceptions_together_are_a_conflict :
    (cell.fire day2023 shortArduous).1 = "conflict" ∧
    (cell.fire day2017 disabilityKept).1 = "conflict" := by
  and_intros <;> rfl

/-- The standard question today: 65 for men and for women. -/
theorem standard_question_in_december_2026 :
    (cell.standard december2026).1 = "statute" ∧
    ((cell.standard december2026).2.bind (·.men)).value? = some sixtyFive ∧
    ((cell.standard december2026).2.bind (·.women)).value? = some sixtyFive := by
  and_intros <;> rfl

/-- Born on 1 July 1970, the person is 65 in 2035, under the row from 2027. From 29, they have 36
years paid in at 65 and 38 at 67, short of 38 years and 6 months, and from 40 fewer: 67 for both,
asked on the Act's first day; and from 40 asked on the last day of 2026. -/
theorem born_in_1970_from_29_or_from_40 :
    (cell.fire firstDay
        { born := { year := 1970, month := 7, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-29" ∧
    ((cell.fire firstDay
        { born := { year := 1970, month := 7, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 67 } ∧
    ((cell.fire firstDay
        { born := { year := 1970, month := 7, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.women)).value? =
      some { years := 67 } ∧
    (cell.fire firstDay
        { born := { year := 1970, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-30-to-50" ∧
    ((cell.fire firstDay
        { born := { year := 1970, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 67 } ∧
    ((cell.fire firstDay
        { born := { year := 1970, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.women)).value? =
      some { years := 67 } ∧
    (cell.fire lastDay2026
        { born := { year := 1970, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-30-to-50" ∧
    ((cell.fire lastDay2026
        { born := { year := 1970, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 67 } ∧
    ((cell.fire lastDay2026
        { born := { year := 1970, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.women)).value? =
      some { years := 67 } := by
  and_intros <;> rfl

/-- Born on 1 July 1962 and paying in from 40, the person is 65 in 2027: 67. -/
theorem born_in_1962_from_40 :
    (cell.fire december2026
        { born := { year := 1962, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-30-to-50" ∧
    ((cell.fire december2026
        { born := { year := 1962, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 67 } ∧
    ((cell.fire december2026
        { born := { year := 1962, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.women)).value? =
      some { years := 67 } := by
  and_intros <;> rfl

/-- Born on 1 July 1951, the person is 65 in 2016, when the row gives 65 to 36 years or more. From
28 they have 37 years: 65. From 30 they have 35, and reach the row's 65 years and 4 months, in
2016, before 36 years: 65 years and 4 months. -/
theorem born_in_1951_from_28_or_from_30 :
    (cell.fire day2017
        { born := { year := 1951, month := 7, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-28" ∧
    ((cell.fire day2017
        { born := { year := 1951, month := 7, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65 } ∧
    ((cell.fire day2017
        { born := { year := 1951, month := 7, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.women)).value? =
      some { years := 65 } ∧
    (cell.fire day2017
        { born := { year := 1951, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-30-to-50" ∧
    ((cell.fire day2017
        { born := { year := 1951, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 4 } ∧
    ((cell.fire day2017
        { born := { year := 1951, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.women)).value? =
      some { years := 65, months := 4 } := by
  and_intros <;> rfl

/-- Paying in from 40, a person has 25 years at 65, and the row's age decides: born on 1 July 1952,
65 years and 5 months, in 2017; on 1 March 1953, 65 years and 6 months, in 2018; and on 1 January
1955, 65 years and 10 months, in 2020. -/
theorem born_in_1952_1953_and_1955_from_40 :
    (cell.fire day2023
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-30-to-50" ∧
    ((cell.fire day2023
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 5 } ∧
    ((cell.fire day2023
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.women)).value? =
      some { years := 65, months := 5 } ∧
    (cell.fire day2023
        { born := { year := 1953, month := 3, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-30-to-50" ∧
    ((cell.fire day2023
        { born := { year := 1953, month := 3, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 6 } ∧
    ((cell.fire day2023
        { born := { year := 1953, month := 3, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.women)).value? =
      some { years := 65, months := 6 } ∧
    (cell.fire day2023
        { born := { year := 1955, month := 1, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-30-to-50" ∧
    ((cell.fire day2023
        { born := { year := 1955, month := 1, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 10 } ∧
    ((cell.fire day2023
        { born := { year := 1955, month := 1, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.women)).value? =
      some { years := 65, months := 10 } := by
  and_intros <;> rfl

/-- A career from 27, born on each side of each edge of its schedule. Born before 1948, the person
is 65 before 2013, the table's first year. -/
theorem career_from_27_on_each_side_of_each_edge :
    (cell.fire day2017
        { born := { year := 1947, month := 12, day := 31 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "before-the-table" ∧
    (cell.fire day2017
        { born := { year := 1948, month := 1, day := 1 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-27" ∧
    ((cell.fire day2017
        { born := { year := 1947, month := 12, day := 31 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      none ∧
    ((cell.fire day2017
        { born := { year := 1948, month := 1, day := 1 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65 } ∧
    ((cell.fire day2017
        { born := { year := 1959, month := 12, day := 31 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65 } ∧
    ((cell.fire day2017
        { born := { year := 1960, month := 1, day := 1 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 3 } ∧
    ((cell.fire day2017
        { born := { year := 1961, month := 9, day := 30 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 3 } ∧
    ((cell.fire day2017
        { born := { year := 1961, month := 10, day := 1 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 6 } := by
  and_intros <;> rfl

/-- A career from 28, born on each side of each edge of its schedule. -/
theorem career_from_28_on_each_side_of_each_edge :
    (cell.fire day2023
        { born := { year := 1947, month := 12, day := 31 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "before-the-table" ∧
    (cell.fire day2023
        { born := { year := 1948, month := 1, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-28" ∧
    ((cell.fire day2023
        { born := { year := 1947, month := 12, day := 31 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      none ∧
    ((cell.fire day2023
        { born := { year := 1948, month := 1, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65 } ∧
    ((cell.fire day2023
        { born := { year := 1955, month := 12, day := 31 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65 } ∧
    ((cell.fire day2023
        { born := { year := 1956, month := 1, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 3 } ∧
    ((cell.fire day2023
        { born := { year := 1956, month := 9, day := 30 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 3 } ∧
    ((cell.fire day2023
        { born := { year := 1956, month := 10, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 6 } ∧
    ((cell.fire day2023
        { born := { year := 1957, month := 6, day := 30 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 6 } ∧
    ((cell.fire day2023
        { born := { year := 1957, month := 7, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 9 } ∧
    ((cell.fire day2023
        { born := { year := 1958, month := 3, day := 31 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 9 } ∧
    ((cell.fire day2023
        { born := { year := 1958, month := 4, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66 } ∧
    ((cell.fire day2023
        { born := { year := 1958, month := 12, day := 31 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66 } ∧
    ((cell.fire day2023
        { born := { year := 1959, month := 1, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 3 } ∧
    ((cell.fire day2023
        { born := { year := 1960, month := 9, day := 30 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 3 } ∧
    ((cell.fire day2023
        { born := { year := 1960, month := 10, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 6 } := by
  and_intros <;> rfl

/-- A career from 29, born on each side of each edge of its schedule. -/
theorem career_from_29_on_each_side_of_each_edge :
    (cell.fire day2017
        { born := { year := 1947, month := 12, day := 31 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "before-the-table" ∧
    (cell.fire day2017
        { born := { year := 1948, month := 1, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-29" ∧
    ((cell.fire day2017
        { born := { year := 1947, month := 12, day := 31 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      none ∧
    ((cell.fire day2017
        { born := { year := 1948, month := 1, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65 } ∧
    ((cell.fire day2017
        { born := { year := 1951, month := 12, day := 31 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65 } ∧
    ((cell.fire day2017
        { born := { year := 1952, month := 1, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 3 } ∧
    ((cell.fire day2017
        { born := { year := 1952, month := 9, day := 30 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 3 } ∧
    ((cell.fire day2017
        { born := { year := 1952, month := 10, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 6 } ∧
    ((cell.fire day2017
        { born := { year := 1953, month := 6, day := 30 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 6 } ∧
    ((cell.fire day2017
        { born := { year := 1953, month := 7, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 8 } ∧
    ((cell.fire day2017
        { born := { year := 1954, month := 4, day := 30 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 8 } ∧
    ((cell.fire day2017
        { born := { year := 1954, month := 5, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 10 } ∧
    ((cell.fire day2017
        { born := { year := 1955, month := 2, day := 28 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 10 } ∧
    ((cell.fire day2017
        { born := { year := 1955, month := 3, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66 } ∧
    ((cell.fire day2017
        { born := { year := 1955, month := 12, day := 31 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66 } ∧
    ((cell.fire day2017
        { born := { year := 1956, month := 1, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 2 } ∧
    ((cell.fire day2017
        { born := { year := 1956, month := 10, day := 31 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 2 } ∧
    ((cell.fire day2017
        { born := { year := 1956, month := 11, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 4 } ∧
    ((cell.fire day2017
        { born := { year := 1957, month := 8, day := 31 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 4 } ∧
    ((cell.fire day2017
        { born := { year := 1957, month := 9, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 6 } ∧
    ((cell.fire day2017
        { born := { year := 1958, month := 6, day := 30 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 6 } ∧
    ((cell.fire day2017
        { born := { year := 1958, month := 7, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 8 } ∧
    ((cell.fire day2017
        { born := { year := 1959, month := 4, day := 30 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 8 } ∧
    ((cell.fire day2017
        { born := { year := 1959, month := 5, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 10 } ∧
    ((cell.fire day2017
        { born := { year := 1960, month := 2, day := 29 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 10 } ∧
    ((cell.fire day2017
        { born := { year := 1960, month := 3, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 67 } := by
  and_intros <;> rfl

/-- A career from 30, born on each side of each edge of the schedule for careers from 30 to 50, and
a career from 50 at both ends of it. -/
theorem careers_from_30_to_50_on_each_side_of_each_edge :
    (cell.fire day2023
        { born := { year := 1947, month := 12, day := 31 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "before-the-table" ∧
    (cell.fire day2023
        { born := { year := 1948, month := 1, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-30-to-50" ∧
    ((cell.fire day2023
        { born := { year := 1947, month := 12, day := 31 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      none ∧
    ((cell.fire day2023
        { born := { year := 1948, month := 1, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 1 } ∧
    ((cell.fire day2023
        { born := { year := 1948, month := 11, day := 30 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 1 } ∧
    ((cell.fire day2023
        { born := { year := 1948, month := 12, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 2 } ∧
    ((cell.fire day2023
        { born := { year := 1949, month := 10, day := 31 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 2 } ∧
    ((cell.fire day2023
        { born := { year := 1949, month := 11, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 3 } ∧
    ((cell.fire day2023
        { born := { year := 1950, month := 9, day := 30 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 3 } ∧
    ((cell.fire day2023
        { born := { year := 1950, month := 10, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 4 } ∧
    ((cell.fire day2023
        { born := { year := 1951, month := 8, day := 31 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 4 } ∧
    ((cell.fire day2023
        { born := { year := 1951, month := 9, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 5 } ∧
    ((cell.fire day2023
        { born := { year := 1952, month := 7, day := 31 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 5 } ∧
    ((cell.fire day2023
        { born := { year := 1952, month := 8, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 6 } ∧
    ((cell.fire day2023
        { born := { year := 1953, month := 6, day := 30 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 6 } ∧
    ((cell.fire day2023
        { born := { year := 1953, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 8 } ∧
    ((cell.fire day2023
        { born := { year := 1954, month := 4, day := 30 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 8 } ∧
    ((cell.fire day2023
        { born := { year := 1954, month := 5, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 10 } ∧
    ((cell.fire day2023
        { born := { year := 1955, month := 2, day := 28 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 10 } ∧
    ((cell.fire day2023
        { born := { year := 1955, month := 3, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66 } ∧
    ((cell.fire day2023
        { born := { year := 1955, month := 12, day := 31 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66 } ∧
    ((cell.fire day2023
        { born := { year := 1956, month := 1, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 2 } ∧
    ((cell.fire day2023
        { born := { year := 1956, month := 10, day := 31 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 2 } ∧
    ((cell.fire day2023
        { born := { year := 1956, month := 11, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 4 } ∧
    ((cell.fire day2023
        { born := { year := 1957, month := 8, day := 31 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 4 } ∧
    ((cell.fire day2023
        { born := { year := 1957, month := 9, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 6 } ∧
    ((cell.fire day2023
        { born := { year := 1958, month := 6, day := 30 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 6 } ∧
    ((cell.fire day2023
        { born := { year := 1958, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 8 } ∧
    ((cell.fire day2023
        { born := { year := 1959, month := 4, day := 30 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 8 } ∧
    ((cell.fire day2023
        { born := { year := 1959, month := 5, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 10 } ∧
    ((cell.fire day2023
        { born := { year := 1960, month := 2, day := 29 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 10 } ∧
    ((cell.fire day2023
        { born := { year := 1960, month := 3, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 67 } ∧
    ((cell.fire day2023
        { born := { year := 1947, month := 12, day := 31 }, careerStart := 50, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      none ∧
    ((cell.fire day2023
        { born := { year := 1948, month := 1, day := 1 }, careerStart := 50, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 1 } ∧
    ((cell.fire day2023
        { born := { year := 1960, month := 3, day := 1 }, careerStart := 50, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 67 } := by
  and_intros <;> rfl

/-- A career from 51, born on each side of each edge of its schedule. Born before 1947, the person
has fifteen years paid in at 66, before 2013. -/
theorem career_from_51_on_each_side_of_each_edge :
    (cell.fire day2017
        { born := { year := 1946, month := 12, day := 31 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "before-the-table" ∧
    (cell.fire day2017
        { born := { year := 1947, month := 1, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-51" ∧
    ((cell.fire day2017
        { born := { year := 1946, month := 12, day := 31 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      none ∧
    ((cell.fire day2017
        { born := { year := 1947, month := 1, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66 } ∧
    ((cell.fire day2017
        { born := { year := 1955, month := 12, day := 31 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66 } ∧
    ((cell.fire day2017
        { born := { year := 1956, month := 1, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 2 } ∧
    ((cell.fire day2017
        { born := { year := 1956, month := 10, day := 31 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 2 } ∧
    ((cell.fire day2017
        { born := { year := 1956, month := 11, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 4 } ∧
    ((cell.fire day2017
        { born := { year := 1957, month := 8, day := 31 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 4 } ∧
    ((cell.fire day2017
        { born := { year := 1957, month := 9, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 6 } ∧
    ((cell.fire day2017
        { born := { year := 1958, month := 6, day := 30 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 6 } ∧
    ((cell.fire day2017
        { born := { year := 1958, month := 7, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 8 } ∧
    ((cell.fire day2017
        { born := { year := 1959, month := 4, day := 30 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 8 } ∧
    ((cell.fire day2017
        { born := { year := 1959, month := 5, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 10 } ∧
    ((cell.fire day2017
        { born := { year := 1960, month := 2, day := 29 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 10 } ∧
    ((cell.fire day2017
        { born := { year := 1960, month := 3, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 67 } := by
  and_intros <;> rfl

/-- A career from 52 has fifteen years paid in at 67, whatever the date of birth: 67. -/
theorem career_from_52_at_any_date_of_birth :
    (cell.fire day2023
        { born := { year := 1940, month := 7, day := 1 }, careerStart := 52, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-52" ∧
    ((cell.fire day2023
        { born := { year := 1940, month := 7, day := 1 }, careerStart := 52, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 67 } ∧
    ((cell.fire day2023
        { born := { year := 1940, month := 7, day := 1 }, careerStart := 52, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.women)).value? =
      some { years := 67 } ∧
    (cell.fire day2023
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 52, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-52" ∧
    ((cell.fire day2023
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 52, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 67 } ∧
    ((cell.fire day2023
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 52, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.women)).value? =
      some { years := 67 } := by
  and_intros <;> rfl

/-- Born on 1 July 1947 and paying in from 30, the person was 65 in 2012, a year the table has no
row for: the age is left to a person, for men and for women. -/
theorem before_the_table_is_left_to_a_person :
    (cell.fire day2023
        { born := { year := 1947, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "before-the-table" ∧
    ((cell.fire day2023
        { born := { year := 1947, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).stops =
      [beforeTable] ∧
    humanPoints (cell.fire day2023
        { born := { year := 1947, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2 =
      [beforeTable, beforeTable] := by
  and_intros <;> rfl

/-- For a person born on 1 July 1952, and one born on 1 July 1961, each age at which a career may
start beside an edge between two branches. -/
theorem each_start_from_26_to_53 :
    (cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 26, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "statute" ∧
    ((cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 26, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65 } ∧
    (cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-27" ∧
    ((cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65 } ∧
    (cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-28" ∧
    ((cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65 } ∧
    (cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-29" ∧
    ((cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 3 } ∧
    (cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-30-to-50" ∧
    ((cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 5 } ∧
    (cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 50, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-30-to-50" ∧
    ((cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 50, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 5 } ∧
    (cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-51" ∧
    ((cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66 } ∧
    (cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 52, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-52" ∧
    ((cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 52, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 67 } ∧
    (cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 53, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "shorter-career" ∧
    ((cell.fire day2017
        { born := { year := 1952, month := 7, day := 1 }, careerStart := 53, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      none ∧
    (cell.fire day2017
        { born := { year := 1961, month := 7, day := 1 }, careerStart := 26, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "statute" ∧
    ((cell.fire day2017
        { born := { year := 1961, month := 7, day := 1 }, careerStart := 26, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65 } ∧
    (cell.fire day2017
        { born := { year := 1961, month := 7, day := 1 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-27" ∧
    ((cell.fire day2017
        { born := { year := 1961, month := 7, day := 1 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 65, months := 3 } ∧
    (cell.fire day2017
        { born := { year := 1961, month := 7, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-28" ∧
    ((cell.fire day2017
        { born := { year := 1961, month := 7, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 6 } ∧
    (cell.fire day2017
        { born := { year := 1961, month := 7, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-29" ∧
    ((cell.fire day2017
        { born := { year := 1961, month := 7, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 67 } ∧
    (cell.fire day2017
        { born := { year := 1961, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-30-to-50" ∧
    ((cell.fire day2017
        { born := { year := 1961, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 67 } := by
  and_intros <;> rfl

/-- Each branch for a shorter career, in both versions. -/
theorem each_career_in_both_versions :
    (cell.fire day2017
        { born := { year := 1947, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "before-the-table" ∧
    (cell.fire day2017
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-27" ∧
    (cell.fire day2017
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-28" ∧
    (cell.fire day2017
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-29" ∧
    (cell.fire day2017
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-30-to-50" ∧
    (cell.fire day2017
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-51" ∧
    (cell.fire day2017
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 52, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-52" ∧
    (cell.fire day2017
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 60, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "shorter-career" ∧
    (cell.fire day2023
        { born := { year := 1947, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "before-the-table" ∧
    (cell.fire day2023
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 27, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-27" ∧
    (cell.fire day2023
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-28" ∧
    (cell.fire day2023
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 29, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-29" ∧
    (cell.fire day2023
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 40, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-30-to-50" ∧
    (cell.fire day2023
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-51" ∧
    (cell.fire day2023
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 52, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-52" ∧
    (cell.fire day2023
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 60, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "shorter-career" := by
  and_intros <;> rfl

/-- A member of the Ertzaintza on the cell's first day: the age turns on the years worked in the
force, and on the funding agreement. -/
theorem ertzaintza_on_the_first_day :
    (cell.fire firstDay ertzaintzaMember).1 = "ertzaintza" ∧
    (cell.fire firstDay ertzaintzaMember).2.bind (·.men) =
      .undetermined [servedErtzaintza, cupo] ∧
    (cell.fire firstDay ertzaintzaMember).2.bind (·.women) =
      .undetermined [servedErtzaintza, cupo] := by
  and_intros <;> rfl

/-- The same in 2023 and in December 2026. -/
theorem ertzaintza_later :
    (cell.fire day2023 ertzaintzaMember).1 = "ertzaintza" ∧
    (cell.fire day2023 ertzaintzaMember).2.bind (·.men) =
      .undetermined [servedErtzaintza, cupo] ∧
    (cell.fire december2026 ertzaintzaMember).1 = "ertzaintza" ∧
    (cell.fire december2026 ertzaintzaMember).2.bind (·.women) =
      .undetermined [servedErtzaintza, cupo] := by
  and_intros <;> rfl

/-- A member of the Mossos d'Esquadra on 31 December 2021: the Act gives no age of their own yet,
so 65. -/
theorem mossos_before_2022 :
    (cell.fire lastDay2021 mossosMember).1 = "statute" ∧
    ((cell.fire lastDay2021 mossosMember).2.bind (·.men)).value? = some sixtyFive := by
  and_intros <;> rfl

/-- From 1 January 2022 the age turns on the years worked in the force. -/
theorem mossos_from_2022 :
    (cell.fire firstDay2022 mossosMember).1 = "mossos-d-esquadra" ∧
    (cell.fire firstDay2022 mossosMember).2.bind (·.men) = .undetermined [servedMossos] ∧
    (cell.fire december2026 mossosMember).1 = "mossos-d-esquadra" ∧
    (cell.fire december2026 mossosMember).2.bind (·.women) = .undetermined [servedMossos] := by
  and_intros <;> rfl

/-- A member of the Policía Foral de Navarra on 31 December 2021: 65. -/
theorem foral_before_2022 :
    (cell.fire lastDay2021 foralMember).1 = "statute" ∧
    ((cell.fire lastDay2021 foralMember).2.bind (·.women)).value? = some sixtyFive := by
  and_intros <;> rfl

/-- From 1 January 2022 the age turns on the years worked in the force, and on the funding
agreement. -/
theorem foral_from_2022 :
    (cell.fire firstDay2022 foralMember).1 = "policia-foral" ∧
    (cell.fire firstDay2022 foralMember).2.bind (·.men) = .undetermined [servedForal, navarra] ∧
    (cell.fire december2026 foralMember).1 = "policia-foral" ∧
    (cell.fire december2026 foralMember).2.bind (·.women) =
      .undetermined [servedForal, navarra] := by
  and_intros <;> rfl

/-- A part-time worker on the cell's first day: whether letter c) of article 247 lowers the
period for 65 is left to a person. -/
theorem part_time_on_the_first_day :
    (cell.fire firstDay partTimer).1 = "part-time" ∧
    (cell.fire firstDay partTimer).2.bind (·.men) = .undetermined [share] ∧
    (cell.fire firstDay partTimer).2.bind (·.women) = .undetermined [share] := by
  and_intros <;> rfl

/-- The same in 2022, and on 30 September 2023, the last day of that wording of article 247. -/
theorem part_time_until_september_2023 :
    (cell.fire firstDay2022 partTimer).1 = "part-time" ∧
    (cell.fire lastPartDay partTimer).1 = "part-time" ∧
    (cell.fire lastPartDay partTimer).2.bind (·.men) = .undetermined [share] := by
  and_intros <;> rfl

/-- From 1 October 2023 article 247 counts part-time work whole: the standard answer, 65. -/
theorem part_time_from_october_2023 :
    (cell.fire wholeDay partTimer).1 = "statute" ∧
    ((cell.fire wholeDay partTimer).2.bind (·.men)).value? = some sixtyFive ∧
    ((cell.fire december2026 partTimer).2.bind (·.women)).value? = some sixtyFive := by
  and_intros <;> rfl

/-- The standard person on 1 October 2023, the first day of the third version: 65. -/
theorem standard_on_1_october_2023 :
    (cell.standard wholeDay).1 = "statute" ∧
    ((cell.standard wholeDay).2.bind (·.men)).value? = some sixtyFive ∧
    ((cell.standard wholeDay).2.bind (·.women)).value? = some sixtyFive := by
  and_intros <;> rfl

/-- A worker of a special scheme with reducing coefficients recognised in 2007: the earlier rules,
in each version. -/
theorem special_scheme_coefficients :
    (cell.fire day2017 schemeWorker).1 = "special-scheme-coefficients" ∧
    (cell.fire day2017 schemeWorker).2.bind (·.men) = .undetermined [schemes] ∧
    (cell.fire day2023 schemeWorker).1 = "special-scheme-coefficients" ∧
    (cell.fire december2026 schemeWorker).1 = "special-scheme-coefficients" ∧
    (cell.fire december2026 schemeWorker).2.bind (·.women) = .undetermined [schemes] := by
  and_intros <;> rfl

/-- A shorter career in the Ertzaintza, or part-time until 30 September 2023: the reduction or the
count of part-time work joins the career's own age, which the cell cannot write, so the answer is
Core's conflict. From 1 October 2023 the shorter part-time career has its career's age. -/
theorem shorter_career_with_a_class_is_a_conflict :
    (cell.fire day2023 shortErtzaintza).1 = "conflict" ∧
    (cell.fire day2017 shortPartTimer).1 = "conflict" ∧
    (cell.fire december2026 shortPartTimer).1 = "career-from-30-to-50" := by
  and_intros <;> rfl

/-- An earlier law kept, in 2023 under the version from 1 January 2022, and in December 2026
under the version from 1 October 2023, which cites the fourth transitional provision as worded
from 1 April 2023. -/
theorem earlier_law_in_the_later_versions :
    (cell.fire day2023 keptLaw).1 = "earlier-law" ∧
    (cell.fire day2023 keptLaw).2.bind (·.men) = .undetermined [earlier] ∧
    (cell.fire december2026 keptLaw).1 = "earlier-law" ∧
    (cell.fire december2026 keptLaw).2.bind (·.women) = .undetermined [earlier] := by
  and_intros <;> rfl

/-- Arduous work and a disability, in the version from 1 October 2023. -/
theorem arduous_work_and_disability_from_october_2023 :
    (cell.fire wholeDay arduousWork).1 = "arduous-work" ∧
    (cell.fire wholeDay arduousWork).2.bind (·.men) = .undetermined [lowering] ∧
    (cell.fire wholeDay withDisability).1 = "disability" ∧
    (cell.fire wholeDay withDisability).2.bind (·.women) = .undetermined [reductionBis] := by
  and_intros <;> rfl

/-- The shorter careers in the version from 1 October 2023: from 27, 65 years and 3 months; from
28, 66 years and 3 months; from 51, 66 years and 10 months; and born in 1947 from 30, before the
table. -/
theorem shorter_careers_from_october_2023 :
    (cell.fire wholeDay from27).1 = "career-from-27" ∧
    ((cell.fire wholeDay from27).2.bind (·.men)).value? = some { years := 65, months := 3 } ∧
    (cell.fire wholeDay
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-28" ∧
    ((cell.fire wholeDay
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 28, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.women)).value? =
      some { years := 66, months := 3 } ∧
    (cell.fire wholeDay
        { born := { year := 1959, month := 7, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "career-from-51" ∧
    ((cell.fire wholeDay
        { born := { year := 1959, month := 7, day := 1 }, careerStart := 51, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).2.bind (·.men)).value? =
      some { years := 66, months := 10 } ∧
    (cell.fire wholeDay
        { born := { year := 1947, month := 7, day := 1 }, careerStart := 30, arduous := false
          disability := false, earlierLaw := false
          group := .other, partTime := false }).1 =
      "before-the-table" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.LaborPensionAge
