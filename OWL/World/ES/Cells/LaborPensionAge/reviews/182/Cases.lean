import OWL.World.ES.Cells.LaborPensionAge.Encoding

/-!
# Spain's pension age: the cases of review 182

Each case is a theorem that the kernel checks. The first twenty-nine were written from the text
before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were read. Those after the heading
"After the amendment" were written once the encoding, amended by pull request 333, had been read.
-/

namespace OWL.World.ES.Cells.LaborPensionAge

open OWL OWL.Topics.Labor.PensionAge.V1

/-- 1 January 2016, the day before the Act came into force. -/
def r182_eve : Date := { year := 2016, month := 1, day := 1 }

/-- 2 January 2016, the first day of the Act and of the cell. -/
def r182_first : Date := { year := 2016, month := 1, day := 2 }

/-- 31 December 2021, the last day of article 206 as first worded. -/
def r182_last2021 : Date := { year := 2021, month := 12, day := 31 }

/-- 1 January 2022, the first day of article 206 bis. -/
def r182_first2022 : Date := { year := 2022, month := 1, day := 1 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r182_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Born on 1 July 1960, paying in since twenty-seven. -/
def r182_from27 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 27, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 1 July 1960, paying in since twenty-eight. -/
def r182_from28 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 28, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 1 July 1960, paying in since twenty-nine. -/
def r182_from29 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 29, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 1 July 1960, paying in since thirty-five. -/
def r182_from35 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 35, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 15 January 1965, paying in since twenty-six. -/
def r182_from26 : Local :=
  { born := { year := 1965, month := 1, day := 15 }, careerStart := 26, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 15 January 1965, paying in since twenty-seven. -/
def r182_late27 : Local :=
  { born := { year := 1965, month := 1, day := 15 }, careerStart := 27, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 15 January 1965, paying in since thirty. -/
def r182_late30 : Local :=
  { born := { year := 1965, month := 1, day := 15 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 10 February 1951, paying in since thirty. -/
def r182_y2016 : Local :=
  { born := { year := 1951, month := 2, day := 10 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 10 June 1952, paying in since thirty. -/
def r182_y2017 : Local :=
  { born := { year := 1952, month := 6, day := 10 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 10 September 1953, paying in since thirty. -/
def r182_y2019 : Local :=
  { born := { year := 1953, month := 9, day := 10 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 10 June 1954, paying in since thirty. -/
def r182_y2020 : Local :=
  { born := { year := 1954, month := 6, day := 10 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 10 March 1955, paying in since thirty. -/
def r182_y2021 : Local :=
  { born := { year := 1955, month := 3, day := 10 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 10 January 1956, paying in since thirty. -/
def r182_y2022 : Local :=
  { born := { year := 1956, month := 1, day := 10 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 10 June 1957, paying in since thirty. -/
def r182_y2023 : Local :=
  { born := { year := 1957, month := 6, day := 10 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 10 June 1958, paying in since thirty. -/
def r182_y2024 : Local :=
  { born := { year := 1958, month := 6, day := 10 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 10 January 1959, paying in since thirty. -/
def r182_y2025 : Local :=
  { born := { year := 1959, month := 1, day := 10 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- Born on 10 January 1960, paying in since thirty. -/
def r182_y2026 : Local :=
  { born := { year := 1960, month := 1, day := 10 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- The standard person, in work of an arduous kind. -/
def r182_arduous : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := true
    disability := false, earlierLaw := false, group := .other, partTime := false }

/-- The standard person, with a disability of the kind and degree the Act names. -/
def r182_disabled : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := true, earlierLaw := false, group := .other, partTime := false }

/-- A person for whom the Act keeps an earlier law. -/
def r182_earlier : Local :=
  { born := { year := 1951, month := 2, day := 10 }, careerStart := 30, arduous := false
    disability := false, earlierLaw := true, group := .other, partTime := false }

/-- The day before the Act is outside the cell. -/
theorem r182_eve_is_outside :
    (cell.standard r182_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- A man on the first day: 65, with more than thirty-eight years and six months paid in. -/
theorem r182_standard_man_first :
    ((cell.standard r182_first).2.bind (·.men)).value? = some { years := 65 } := by
  and_intros <;> rfl

/-- A woman on the first day: 65, with more than thirty-eight years and six months paid in. -/
theorem r182_standard_woman_first :
    ((cell.standard r182_first).2.bind (·.women)).value? = some { years := 65 } := by
  and_intros <;> rfl

/-- A man on the last day of 2021: 65, with more than thirty-eight years and six months paid in. -/
theorem r182_standard_man_last2021 :
    ((cell.standard r182_last2021).2.bind (·.men)).value? = some { years := 65 } := by
  and_intros <;> rfl

/-- A woman on the last day of 2021: 65, with more than thirty-eight years and six months paid in.
-/
theorem r182_standard_woman_last2021 :
    ((cell.standard r182_last2021).2.bind (·.women)).value? = some { years := 65 } := by
  and_intros <;> rfl

/-- A man in 2026: 65, with more than thirty-eight years and six months paid in. -/
theorem r182_standard_man_in2026 :
    ((cell.standard r182_in2026).2.bind (·.men)).value? = some { years := 65 } := by
  and_intros <;> rfl

/-- A woman in 2026: 65, with more than thirty-eight years and six months paid in. -/
theorem r182_standard_woman_in2026 :
    ((cell.standard r182_in2026).2.bind (·.women)).value? = some { years := 65 } := by
  and_intros <;> rfl

/-- 65 years and 3 months: thirty-eight years and three months are reached at that age, in 2025. -/
theorem r182_from27_65_3 :
    ((cell.fire r182_in2026 r182_from27).2.bind (·.men)).value? =
      some { years := 65, months := 3 } := by
  and_intros <;> rfl

/-- 66 years and 3 months: thirty-eight years and three months are reached at that age, in 2026. -/
theorem r182_from28_66_3 :
    ((cell.fire r182_in2026 r182_from28).2.bind (·.men)).value? =
      some { years := 66, months := 3 } := by
  and_intros <;> rfl

/-- 67 years: the table asks for 67 years from 2027. -/
theorem r182_from29_67_0 :
    ((cell.fire r182_in2026 r182_from29).2.bind (·.men)).value? = some { years := 67 } := by
  and_intros <;> rfl

/-- 67 years: the same, with fewer years paid in. -/
theorem r182_from35_67_0 :
    ((cell.fire r182_in2026 r182_from35).2.bind (·.men)).value? = some { years := 67 } := by
  and_intros <;> rfl

/-- 65 years: thirty-nine years are paid in at 65. -/
theorem r182_from26_65_0 :
    ((cell.fire r182_in2026 r182_from26).2.bind (·.men)).value? = some { years := 65 } := by
  and_intros <;> rfl

/-- 65 years and 6 months: from 2027 the table asks for thirty-eight years and six months. -/
theorem r182_late27_65_6 :
    ((cell.fire r182_in2026 r182_late27).2.bind (·.men)).value? =
      some { years := 65, months := 6 } := by
  and_intros <;> rfl

/-- 67 years: from 2027 the table asks for 67 years. -/
theorem r182_late30_67_0 :
    ((cell.fire r182_in2026 r182_late30).2.bind (·.men)).value? = some { years := 67 } := by
  and_intros <;> rfl

/-- 65 years and 4 months: the row of 2016. -/
theorem r182_y2016_65_4 :
    ((cell.fire r182_in2026 r182_y2016).2.bind (·.men)).value? =
      some { years := 65, months := 4 } := by
  and_intros <;> rfl

/-- 65 years and 5 months: the row of 2017. -/
theorem r182_y2017_65_5 :
    ((cell.fire r182_in2026 r182_y2017).2.bind (·.men)).value? =
      some { years := 65, months := 5 } := by
  and_intros <;> rfl

/-- 65 years and 8 months: the row of 2019, the year in which the age is reached. -/
theorem r182_y2019_65_8 :
    ((cell.fire r182_in2026 r182_y2019).2.bind (·.men)).value? =
      some { years := 65, months := 8 } := by
  and_intros <;> rfl

/-- 65 years and 10 months: the row of 2020. -/
theorem r182_y2020_65_10 :
    ((cell.fire r182_in2026 r182_y2020).2.bind (·.men)).value? =
      some { years := 65, months := 10 } := by
  and_intros <;> rfl

/-- 66 years: the row of 2021. -/
theorem r182_y2021_66_0 :
    ((cell.fire r182_in2026 r182_y2021).2.bind (·.men)).value? = some { years := 66 } := by
  and_intros <;> rfl

/-- 66 years and 2 months: the row of 2022. -/
theorem r182_y2022_66_2 :
    ((cell.fire r182_in2026 r182_y2022).2.bind (·.men)).value? =
      some { years := 66, months := 2 } := by
  and_intros <;> rfl

/-- 66 years and 4 months: the row of 2023. -/
theorem r182_y2023_66_4 :
    ((cell.fire r182_in2026 r182_y2023).2.bind (·.men)).value? =
      some { years := 66, months := 4 } := by
  and_intros <;> rfl

/-- 66 years and 6 months: the row of 2024. -/
theorem r182_y2024_66_6 :
    ((cell.fire r182_in2026 r182_y2024).2.bind (·.men)).value? =
      some { years := 66, months := 6 } := by
  and_intros <;> rfl

/-- 66 years and 8 months: the row of 2025. -/
theorem r182_y2025_66_8 :
    ((cell.fire r182_in2026 r182_y2025).2.bind (·.men)).value? =
      some { years := 66, months := 8 } := by
  and_intros <;> rfl

/-- 66 years and 10 months: the row of 2026. -/
theorem r182_y2026_66_10 :
    ((cell.fire r182_in2026 r182_y2026).2.bind (·.men)).value? =
      some { years := 66, months := 10 } := by
  and_intros <;> rfl

/-- The table names no sex: the same age for a woman. -/
theorem r182_y2026_woman_66_10 :
    ((cell.fire r182_in2026 r182_y2026).2.bind (·.women)).value? =
      some { years := 66, months := 10 } := by
  and_intros <;> rfl

/-- Article 206.1 leaves the lower age to a royal decree, which the mirror does not hold. -/
theorem r182_arduous_not_settled :
    ((cell.fire r182_first r182_arduous).2.bind (·.men)).value? = none := by
  and_intros <;> rfl

/-- Article 206.2 leaves the lower age to a royal decree. -/
theorem r182_disabled_not_settled_in_2016 :
    ((cell.fire r182_first r182_disabled).2.bind (·.women)).value? = none := by
  and_intros <;> rfl

/-- Article 206 bis.1 does the same. -/
theorem r182_disabled_not_settled_in_2022 :
    ((cell.fire r182_first2022 r182_disabled).2.bind (·.women)).value? = none := by
  and_intros <;> rfl

/-- The fourth transitional provision keeps an earlier law, which the mirror does not hold. -/
theorem r182_earlier_law_not_settled :
    ((cell.fire r182_first r182_earlier).2.bind (·.men)).value? = none := by
  and_intros <;> rfl

/-! ## After the amendment

These cases were written after the encoding, amended by pull request 333, had been read. -/

/-- 30 September 2023, the last day of article 247 as first worded. -/
def r182_lastShare : Date := { year := 2023, month := 9, day := 30 }

/-- 1 October 2023, the first day on which part-time work counts whole. -/
def r182_whole : Date := { year := 2023, month := 10, day := 1 }

/-- The standard person, a member of the Ertzaintza. -/
def r182_ertzaintza : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := false, earlierLaw := false, group := .ertzaintza, partTime := false }

/-- The standard person, a member of the Mossos d'Esquadra. -/
def r182_mossos : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := false, earlierLaw := false, group := .mossos, partTime := false }

/-- The standard person, a member of the Policía Foral de Navarra. -/
def r182_foral : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := false, earlierLaw := false, group := .foral, partTime := false }

/-- The standard person, of a special scheme with coefficients recognised in 2007. -/
def r182_scheme : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := false, earlierLaw := false, group := .coefficients, partTime := false }

/-- The standard person, who has worked part-time. -/
def r182_partTime : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := true }

/-- A member of the Ertzaintza who has paid in since thirty-five. -/
def r182_shortForce : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 35, arduous := false
    disability := false, earlierLaw := false, group := .ertzaintza, partTime := false }

/-- One who has worked part-time and has paid in since thirty-five. -/
def r182_shortPart : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 35, arduous := false
    disability := false, earlierLaw := false, group := .other, partTime := true }

/-- The twentieth additional provision lowers the age by the years worked in the force, once an
agreement on funding is effective. The question gives neither, on any day. -/
theorem r182_ertzaintza_not_settled :
    ((cell.fire r182_first r182_ertzaintza).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_last2021 r182_ertzaintza).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_first2022 r182_ertzaintza).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_lastShare r182_ertzaintza).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_whole r182_ertzaintza).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_in2026 r182_ertzaintza).2.bind (·.men)).value? = none := by
  and_intros <;> rfl

/-- Until 31 December 2021 no provision gives the Mossos d'Esquadra an age of their own. -/
theorem r182_mossos_sixty_five_until_2021 :
    ((cell.fire r182_first r182_mossos).2.bind (·.men)).value? = some { years := 65 } ∧
    ((cell.fire r182_last2021 r182_mossos).2.bind (·.women)).value? = some { years := 65 } := by
  and_intros <;> rfl

/-- From 1 January 2022 the twentieth additional provision bis lowers it by the years worked. -/
theorem r182_mossos_not_settled_from_2022 :
    ((cell.fire r182_first2022 r182_mossos).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_whole r182_mossos).2.bind (·.women)).value? = none ∧
    ((cell.fire r182_in2026 r182_mossos).2.bind (·.men)).value? = none := by
  and_intros <;> rfl

/-- Until 31 December 2021 no provision gives the Policía Foral de Navarra an age of its own. -/
theorem r182_foral_sixty_five_until_2021 :
    ((cell.fire r182_first r182_foral).2.bind (·.men)).value? = some { years := 65 } ∧
    ((cell.fire r182_last2021 r182_foral).2.bind (·.women)).value? = some { years := 65 } := by
  and_intros <;> rfl

/-- From 1 January 2022 the twentieth additional provision ter lowers it by the years worked, once
an agreement on funding is effective. -/
theorem r182_foral_not_settled_from_2022 :
    ((cell.fire r182_first2022 r182_foral).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_whole r182_foral).2.bind (·.women)).value? = none ∧
    ((cell.fire r182_in2026 r182_foral).2.bind (·.men)).value? = none := by
  and_intros <;> rfl

/-- The eleventh transitional provision keeps «las reglas establecidas en la normativa anterior» for
these workers, in both wordings, and the mirror does not hold them. -/
theorem r182_scheme_not_settled :
    ((cell.fire r182_first r182_scheme).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_last2021 r182_scheme).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_first2022 r182_scheme).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_lastShare r182_scheme).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_whole r182_scheme).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_in2026 r182_scheme).2.bind (·.men)).value? = none := by
  and_intros <;> rfl

/-- Until 30 September 2023 part-time work counts by its share of the working day, and article 247
does not say whether the period for 65 is lowered with it. -/
theorem r182_part_time_not_settled_until_september_2023 :
    ((cell.fire r182_first r182_partTime).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_first2022 r182_partTime).2.bind (·.women)).value? = none ∧
    ((cell.fire r182_lastShare r182_partTime).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_lastShare r182_partTime).2.bind (·.women)).value? = none := by
  and_intros <;> rfl

/-- From 1 October 2023 it counts «cualquiera que sea la duración de la jornada realizada», so the
person has the years for 65. -/
theorem r182_part_time_sixty_five_from_october_2023 :
    ((cell.fire r182_whole r182_partTime).2.bind (·.men)).value? = some { years := 65 } ∧
    ((cell.fire r182_whole r182_partTime).2.bind (·.women)).value? = some { years := 65 } ∧
    ((cell.fire r182_in2026 r182_partTime).2.bind (·.men)).value? = some { years := 65 } := by
  and_intros <;> rfl

/-- With fewer years paid in, part-time work leaves the age open until 30 September 2023. From the
next day the age is that of the career, 67 years. -/
theorem r182_part_time_shorter_career :
    ((cell.fire r182_lastShare r182_shortPart).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_whole r182_shortPart).2.bind (·.men)).value? = some { years := 67 } := by
  and_intros <;> rfl

/-- The reduction for the force is taken from an age that a shorter career raises, and no figure is
given. -/
theorem r182_force_with_a_shorter_career :
    ((cell.fire r182_first r182_shortForce).2.bind (·.men)).value? = none ∧
    ((cell.fire r182_in2026 r182_shortForce).2.bind (·.women)).value? = none := by
  and_intros <;> rfl

/-- The standard person has 65 on each side of 1 October 2023. -/
theorem r182_standard_on_each_side_of_october_2023 :
    ((cell.standard r182_lastShare).2.bind (·.men)).value? = some { years := 65 } ∧
    ((cell.standard r182_lastShare).2.bind (·.women)).value? = some { years := 65 } ∧
    ((cell.standard r182_whole).2.bind (·.men)).value? = some { years := 65 } ∧
    ((cell.standard r182_whole).2.bind (·.women)).value? = some { years := 65 } := by
  and_intros <;> rfl

/-- Article 205 and the table have one wording, so a career from twenty-seven has 65 years and 3
months on each side of 1 October 2023. -/
theorem r182_table_on_each_side_of_october_2023 :
    ((cell.fire r182_lastShare r182_from27).2.bind (·.men)).value? =
      some { years := 65, months := 3 } ∧
    ((cell.fire r182_whole r182_from27).2.bind (·.men)).value? =
      some { years := 65, months := 3 } := by
  and_intros <;> rfl

end OWL.World.ES.Cells.LaborPensionAge
