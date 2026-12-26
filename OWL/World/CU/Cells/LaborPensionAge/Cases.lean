import OWL.World.CU.Cells.LaborPensionAge.Encoding

/-!
# Cuba's pension age: cases

Each case is a theorem that the kernel checks. Two ages in a list are a man's, then a woman's.
-/

namespace OWL.World.CU.Cells.LaborPensionAge

open OWL OWL.Topics.Labor.PensionAge.V1

/-- A day before the regulation. -/
def march2009 : Date := { year := 2009, month := 3, day := 1 }

/-- A day under the regulation, before Decreto-Ley 270/2010. -/
def june2009 : Date := { year := 2009, month := 6, day := 1 }

/-- A day under Decreto-Ley 270/2010, on creators and artists, before Decreto-Ley 278/2010. -/
def june2010 : Date := { year := 2010, month := 6, day := 1 }

/-- A day under Decreto-Ley 278/2010, on the self-employed. -/
def june2011 : Date := { year := 2011, month := 6, day := 1 }

/-- A day under Decretos-Leyes 297 and 298 of 2012, before Decreto-Ley 306/2012. -/
def november2012 : Date := { year := 2012, month := 11, day := 1 }

/-- A day under Decreto-Ley 306/2012, before Decreto-Ley 312/2013. -/
def june2013 : Date := { year := 2013, month := 6, day := 1 }

/-- A day under Decreto-Ley 312/2013, before Ley 116/2013. -/
def march2014 : Date := { year := 2014, month := 3, day := 1 }

/-- A day under Ley 116/2013, before Decreto-Ley 344/2016. -/
def march2016 : Date := { year := 2016, month := 3, day := 1 }

/-- A day under Decreto-Ley 344/2016, before Decreto-Ley 351/2017. -/
def june2017 : Date := { year := 2017, month := 6, day := 1 }

/-- A day under Decreto-Ley 351/2017, before Decreto-Ley 382/2019. -/
def june2020 : Date := { year := 2020, month := 6, day := 1 }

/-- A day under Decreto-Ley 382/2019, before Decreto-Ley 5/2020. -/
def december2020 : Date := { year := 2020, month := 12, day := 1 }

/-- A day under Decreto-Ley 27/2020, before Decreto-Ley 5/2020. -/
def april2021 : Date := { year := 2021, month := 4, day := 1 }

/-- A day under Decreto-Ley 5/2020, before Decreto-Ley 48/2021. -/
def june2021 : Date := { year := 2021, month := 6, day := 1 }

/-- A day under Decreto-Ley 40/2021, before Decreto-Ley 48/2021. -/
def september2021 : Date := { year := 2021, month := 9, day := 1 }

/-- A day under Decreto-Ley 48/2021, before Decreto-Ley 57/2021. -/
def november2021 : Date := { year := 2021, month := 11, day := 1 }

/-- A day under Decreto-Ley 57/2021, before Decreto-Ley 65/2022. -/
def june2022 : Date := { year := 2022, month := 6, day := 1 }

/-- A day under Decreto-Ley 65/2022, before Decreto-Ley 73/2023. -/
def june2023 : Date := { year := 2023, month := 6, day := 1 }

/-- A day under Decreto-Ley 73/2023, before Decreto-Ley 92/2024. -/
def june2024 : Date := { year := 2024, month := 6, day := 1 }

/-- A day under Decreto-Ley 92/2024, before Decreto-Ley 80/2023. -/
def october2024 : Date := { year := 2024, month := 10, day := 1 }

/-- A day under Decreto-Ley 80/2023, before Decreto-Ley 85/2024. -/
def june2025 : Date := { year := 2025, month := 6, day := 1 }

/-- A day under Decreto-Ley 105/2025, before Decreto-Ley 85/2024. -/
def october2025 : Date := { year := 2025, month := 10, day := 1 }

/-- A day under Decreto-Ley 85/2024 and Ley 116/2013. -/
def june2026 : Date := { year := 2026, month := 6, day := 1 }

/-- A day after Ley 116/2013 and before the new list of special schemes. -/
def october2026 : Date := { year := 2026, month := 10, day := 15 }

/-- A day with the new list of special schemes. -/
def december2026 : Date := { year := 2026, month := 12, day := 24 }

/-- The standard person, in heavy work. -/
def heavy22 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, work := .heavy
    standing := .common, fieldwork := false }

/-- The standard person with a career from 26, in heavy work. -/
def heavy26 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 26, work := .heavy
    standing := .common, fieldwork := false }

/-- The standard person with a career from 31, in heavy work. -/
def heavy31 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 31, work := .heavy
    standing := .common, fieldwork := false }

/-- The standard person, in a special scheme. -/
def scheme : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, work := .normal
    standing := .specialScheme, fieldwork := false }

/-- The standard person, insured under the Ley No. 1165 of 1964. -/
def insuredPerson : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, work := .normal
    standing := .insuredProfessional, fieldwork := false }

/-- The standard person, with a pension file open in January 2009. -/
def openFile2009 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, work := .normal
    standing := .pendingFile, fieldwork := false }

/-- The standard person, not Cuban and working in a mission. -/
def missionWorker : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, work := .normal
    standing := .foreignerInMission, fieldwork := false }

/-- The standard person, a foreigner without permanent residence. -/
def foreignWorker : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, work := .normal
    standing := .notPermanentResident, fieldwork := false }

/-- A foreigner without permanent residence with a career from 31. -/
def foreign31 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 31, work := .normal
    standing := .notPermanentResident, fieldwork := false }

/-- A foreigner without permanent residence with a career from 41. -/
def foreign41 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 41, work := .normal
    standing := .notPermanentResident, fieldwork := false }

/-- A foreigner without permanent residence in heavy work. -/
def foreignHeavy : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, work := .heavy
    standing := .notPermanentResident, fieldwork := false }

/-- A foreigner without permanent residence in heavy work with a career from 26. -/
def foreignHeavy26 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 26, work := .heavy
    standing := .notPermanentResident, fieldwork := false }

/-- A foreigner without permanent residence who is a salaried actor. -/
def foreignActor : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, work := .actor
    standing := .notPermanentResident, fieldwork := false }

/-- The ages of an answer: a man's, then a woman's; `none` where the answer does not state one. -/
def ages : Outcome Answer → Option (List (Option Age)) :=
  fun a => a.value?.map (fun x => [x.men.value?, x.women.value?])

/-- The standard person, in each version from the regulation: 65 for a man and 60 for a woman. -/
theorem standard_person_from_the_regulation :
    ages (cell.standard june2009).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard june2010).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard june2011).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard november2012).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard june2013).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard march2014).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard march2016).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard june2017).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard june2020).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard december2020).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard april2021).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard june2021).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard september2021).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard november2021).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard june2022).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard june2023).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard june2024).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard october2024).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard june2025).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard october2025).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard june2026).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard october2026).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard december2026).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.standard march2009).1 = "old-age-pension" ∧
    (cell.standard june2009).1 = "old-age-pension" ∧
    (cell.standard june2010).1 = "old-age-pension" ∧
    (cell.standard june2011).1 = "old-age-pension" ∧
    (cell.standard november2012).1 = "old-age-pension" ∧
    (cell.standard june2013).1 = "old-age-pension" ∧
    (cell.standard march2014).1 = "old-age-pension" ∧
    (cell.standard march2016).1 = "old-age-pension" ∧
    (cell.standard june2017).1 = "old-age-pension" ∧
    (cell.standard june2020).1 = "old-age-pension" ∧
    (cell.standard december2020).1 = "old-age-pension" ∧
    (cell.standard april2021).1 = "old-age-pension" ∧
    (cell.standard june2021).1 = "old-age-pension" ∧
    (cell.standard september2021).1 = "old-age-pension" ∧
    (cell.standard november2021).1 = "old-age-pension" ∧
    (cell.standard june2022).1 = "old-age-pension" ∧
    (cell.standard june2023).1 = "old-age-pension" ∧
    (cell.standard june2024).1 = "old-age-pension" ∧
    (cell.standard october2024).1 = "old-age-pension" ∧
    (cell.standard june2025).1 = "old-age-pension" ∧
    (cell.standard october2025).1 = "old-age-pension" ∧
    (cell.standard june2026).1 = "old-age-pension" ∧
    (cell.standard october2026).1 = "old-age-pension" ∧
    (cell.standard december2026).1 = "old-age-pension" := by
  and_intros <;> rfl

/-- The standard person's ages rest on article 22 of the law and the scale of the regulation. -/
theorem standard_person_citations :
    (cell.standard december2026).2.map (·.women) =
      .determined (.determined { years := 60 } [womenScale, ordinary])
        [ordinary, womenScale, menScale, acquired] ∧
    (cell.standard december2026).2.map (·.men) =
      .determined (.determined { years := 65 } [menScale, ordinary])
        [ordinary, womenScale, menScale, acquired] := by
  and_intros <;> rfl

/-- Before the regulation: a man of 1960 reaches 60 after the seven years of the gradual rise, so
his age is 65; a woman of 1960 reaches 55 within them, so hers is left to the Council of
Ministers. -/
theorem standard_person_before_the_regulation :
    ages (cell.standard march2009).2 =
      some [some { years := 65 }, none] ∧
    ((cell.standard march2009).2.map (·.women)).value? =
      some (.delegated (.body .cabinet) [gradual, gradualRules, regulator]) := by
  and_intros <;> rfl

/-- The first day of the law is inside the cell, and the day before is not. -/
theorem coverage_starts_with_the_law :
    (cell.standard { year := 2009, month := 1, day := 21 }).1 = "outside-coverage" ∧
    (cell.standard { year := 2009, month := 1, day := 22 }).1 = "old-age-pension" ∧
    isPartial (cell.standard { year := 2009, month := 1, day := 21 }).2 = true := by
  and_intros <;> rfl

/-- The regulation settles the standard woman's age from 24 April 2009. -/
theorem regulation_starts_on_its_day :
    ages (cell.standard { year := 2009, month := 4, day := 23 }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.standard { year := 2009, month := 4, day := 24 }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The scale of article 26 for normal work and a career from 22, on both sides of its edges. -/
theorem schedule_by_birth_june2010_1 :
    ages (cell.answer june2010
        { born := { year := 1949, month := 1, day := 22 }, careerStart := 22 }) =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.answer june2010
        { born := { year := 1949, month := 1, day := 23 }, careerStart := 22 }) =
      some [some { years := 60, months := 6 }, some { years := 55 }] ∧
    ages (cell.answer june2010
        { born := { year := 1949, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 60, months := 6 }, some { years := 55 }] ∧
    ages (cell.answer june2010
        { born := { year := 1950, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 61 }, some { years := 55 }] ∧
    ages (cell.answer june2010
        { born := { year := 1950, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 61 }, some { years := 55 }] ∧
    ages (cell.answer june2010
        { born := { year := 1951, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 61, months := 6 }, some { years := 55 }] ∧
    ages (cell.answer june2010
        { born := { year := 1951, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 61, months := 6 }, some { years := 55 }] ∧
    ages (cell.answer june2010
        { born := { year := 1952, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 62 }, some { years := 55 }] ∧
    ages (cell.answer june2010
        { born := { year := 1952, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 62 }, some { years := 55 }] ∧
    ages (cell.answer june2010
        { born := { year := 1953, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 63 }, some { years := 55 }] := by
  and_intros <;> rfl

/-- The scale of article 26 for normal work and a career from 22, on both sides of its edges. -/
theorem schedule_by_birth_june2010_2 :
    ages (cell.answer june2010
        { born := { year := 1953, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 63 }, some { years := 55 }] ∧
    ages (cell.answer june2010
        { born := { year := 1954, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 64 }, some { years := 55 }] ∧
    ages (cell.answer june2010
        { born := { year := 1954, month := 1, day := 22 }, careerStart := 22 }) =
      some [some { years := 64 }, some { years := 55 }] ∧
    ages (cell.answer june2010
        { born := { year := 1954, month := 1, day := 23 }, careerStart := 22 }) =
      some [some { years := 64 }, some { years := 55, months := 6 }] ∧
    ages (cell.answer june2010
        { born := { year := 1954, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 64 }, some { years := 55, months := 6 }] ∧
    ages (cell.answer june2010
        { born := { year := 1955, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 56 }] ∧
    ages (cell.answer june2010
        { born := { year := 1955, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 56 }] ∧
    ages (cell.answer june2010
        { born := { year := 1956, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 56, months := 6 }] ∧
    ages (cell.answer june2010
        { born := { year := 1956, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 56, months := 6 }] ∧
    ages (cell.answer june2010
        { born := { year := 1957, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 57 }] := by
  and_intros <;> rfl

/-- The scale of article 26 for normal work and a career from 22, on both sides of its edges. -/
theorem schedule_by_birth_june2010_3 :
    ages (cell.answer june2010
        { born := { year := 1957, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 57 }] ∧
    ages (cell.answer june2010
        { born := { year := 1958, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 58 }] ∧
    ages (cell.answer june2010
        { born := { year := 1958, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 58 }] ∧
    ages (cell.answer june2010
        { born := { year := 1959, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.answer june2010
        { born := { year := 1959, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.answer june2010
        { born := { year := 1960, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The scale of article 26 for normal work and a career from 22, on both sides of its edges. -/
theorem schedule_by_birth_december2026_1 :
    ages (cell.answer december2026
        { born := { year := 1949, month := 1, day := 22 }, careerStart := 22 }) =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.answer december2026
        { born := { year := 1949, month := 1, day := 23 }, careerStart := 22 }) =
      some [some { years := 60, months := 6 }, some { years := 55 }] ∧
    ages (cell.answer december2026
        { born := { year := 1949, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 60, months := 6 }, some { years := 55 }] ∧
    ages (cell.answer december2026
        { born := { year := 1950, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 61 }, some { years := 55 }] ∧
    ages (cell.answer december2026
        { born := { year := 1950, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 61 }, some { years := 55 }] ∧
    ages (cell.answer december2026
        { born := { year := 1951, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 61, months := 6 }, some { years := 55 }] ∧
    ages (cell.answer december2026
        { born := { year := 1951, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 61, months := 6 }, some { years := 55 }] ∧
    ages (cell.answer december2026
        { born := { year := 1952, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 62 }, some { years := 55 }] ∧
    ages (cell.answer december2026
        { born := { year := 1952, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 62 }, some { years := 55 }] ∧
    ages (cell.answer december2026
        { born := { year := 1953, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 63 }, some { years := 55 }] := by
  and_intros <;> rfl

/-- The scale of article 26 for normal work and a career from 22, on both sides of its edges. -/
theorem schedule_by_birth_december2026_2 :
    ages (cell.answer december2026
        { born := { year := 1953, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 63 }, some { years := 55 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 64 }, some { years := 55 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 1, day := 22 }, careerStart := 22 }) =
      some [some { years := 64 }, some { years := 55 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 1, day := 23 }, careerStart := 22 }) =
      some [some { years := 64 }, some { years := 55, months := 6 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 64 }, some { years := 55, months := 6 }] ∧
    ages (cell.answer december2026
        { born := { year := 1955, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 56 }] ∧
    ages (cell.answer december2026
        { born := { year := 1955, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 56 }] ∧
    ages (cell.answer december2026
        { born := { year := 1956, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 56, months := 6 }] ∧
    ages (cell.answer december2026
        { born := { year := 1956, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 56, months := 6 }] ∧
    ages (cell.answer december2026
        { born := { year := 1957, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 57 }] := by
  and_intros <;> rfl

/-- The scale of article 26 for normal work and a career from 22, on both sides of its edges. -/
theorem schedule_by_birth_december2026_3 :
    ages (cell.answer december2026
        { born := { year := 1957, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 57 }] ∧
    ages (cell.answer december2026
        { born := { year := 1958, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 58 }] ∧
    ages (cell.answer december2026
        { born := { year := 1958, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 58 }] ∧
    ages (cell.answer december2026
        { born := { year := 1959, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.answer december2026
        { born := { year := 1959, month := 12, day := 31 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.answer december2026
        { born := { year := 1960, month := 1, day := 1 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 30 still has the years of the scale at a woman's age, and one from 31 does not. -/
theorem career_from_thirty :
    ages (cell.answer december2026
        { born := { year := 1953, month := 6, day := 1 }, careerStart := 30 }) =
      some [some { years := 63 }, some { years := 55 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 6, day := 1 }, careerStart := 30 }) =
      some [some { years := 64 }, some { years := 55, months := 6 }] ∧
    ages (cell.answer december2026
        { born := { year := 1957, month := 6, day := 1 }, careerStart := 30 }) =
      some [some { years := 65 }, some { years := 57 }] ∧
    ages (cell.answer december2026
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 30 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 31, on both sides of the edges of its schedule. -/
theorem career_from_31_1 :
    ages (cell.answer december2026
        { born := { year := 1953, month := 1, day := 22 }, careerStart := 31 }) =
      some [some { years := 63 }, some { years := 56 }] ∧
    ages (cell.answer december2026
        { born := { year := 1953, month := 1, day := 23 }, careerStart := 31 }) =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1953, month := 12, day := 31 }, careerStart := 31 }) =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 1, day := 1 }, careerStart := 31 }) =
      some [some { years := 64 }, some { years := 56, months := 6 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 12, day := 31 }, careerStart := 31 }) =
      some [some { years := 64 }, some { years := 56, months := 6 }] ∧
    ages (cell.answer december2026
        { born := { year := 1955, month := 1, day := 1 }, careerStart := 31 }) =
      some [some { years := 65 }, some { years := 57 }] ∧
    ages (cell.answer december2026
        { born := { year := 1955, month := 12, day := 31 }, careerStart := 31 }) =
      some [some { years := 65 }, some { years := 57 }] ∧
    ages (cell.answer december2026
        { born := { year := 1956, month := 1, day := 1 }, careerStart := 31 }) =
      some [some { years := 65 }, some { years := 57, months := 6 }] := by
  and_intros <;> rfl

/-- A career from 31, on both sides of the edges of its schedule. -/
theorem career_from_31_2 :
    ages (cell.answer june2020
        { born := { year := 1956, month := 12, day := 31 }, careerStart := 31 }) =
      some [some { years := 65 }, some { years := 57, months := 6 }] ∧
    ages (cell.answer june2020
        { born := { year := 1957, month := 1, day := 1 }, careerStart := 31 }) =
      some [some { years := 65 }, some { years := 58 }] ∧
    ages (cell.answer june2020
        { born := { year := 1957, month := 12, day := 31 }, careerStart := 31 }) =
      some [some { years := 65 }, some { years := 58 }] ∧
    ages (cell.answer june2020
        { born := { year := 1958, month := 1, day := 1 }, careerStart := 31 }) =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.answer june2020
        { born := { year := 1958, month := 12, day := 31 }, careerStart := 31 }) =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.answer june2020
        { born := { year := 1959, month := 1, day := 1 }, careerStart := 31 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 32, on both sides of the edges of its schedule. -/
theorem career_from_32_1 :
    ages (cell.answer december2026
        { born := { year := 1952, month := 1, day := 22 }, careerStart := 32 }) =
      some [some { years := 62 }, some { years := 57 }] ∧
    ages (cell.answer december2026
        { born := { year := 1952, month := 1, day := 23 }, careerStart := 32 }) =
      some [some { years := 62 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1953, month := 12, day := 31 }, careerStart := 32 }) =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 1, day := 1 }, careerStart := 32 }) =
      some [some { years := 64 }, some { years := 57, months := 6 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 12, day := 31 }, careerStart := 32 }) =
      some [some { years := 64 }, some { years := 57, months := 6 }] ∧
    ages (cell.answer december2026
        { born := { year := 1955, month := 1, day := 1 }, careerStart := 32 }) =
      some [some { years := 65 }, some { years := 58 }] ∧
    ages (cell.answer december2026
        { born := { year := 1955, month := 12, day := 31 }, careerStart := 32 }) =
      some [some { years := 65 }, some { years := 58 }] ∧
    ages (cell.answer december2026
        { born := { year := 1956, month := 1, day := 1 }, careerStart := 32 }) =
      some [some { years := 65 }, some { years := 58, months := 6 }] := by
  and_intros <;> rfl

/-- A career from 32, on both sides of the edges of its schedule. -/
theorem career_from_32_2 :
    ages (cell.answer june2020
        { born := { year := 1956, month := 12, day := 31 }, careerStart := 32 }) =
      some [some { years := 65 }, some { years := 58, months := 6 }] ∧
    ages (cell.answer june2020
        { born := { year := 1957, month := 1, day := 1 }, careerStart := 32 }) =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.answer june2020
        { born := { year := 1957, month := 12, day := 31 }, careerStart := 32 }) =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.answer june2020
        { born := { year := 1958, month := 1, day := 1 }, careerStart := 32 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 33, on both sides of the edges of its schedule. -/
theorem career_from_33_1 :
    ages (cell.answer december2026
        { born := { year := 1951, month := 1, day := 22 }, careerStart := 33 }) =
      some [some { years := 61, months := 6 }, some { years := 58 }] ∧
    ages (cell.answer december2026
        { born := { year := 1951, month := 1, day := 23 }, careerStart := 33 }) =
      some [some { years := 61, months := 6 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1953, month := 12, day := 31 }, careerStart := 33 }) =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 1, day := 1 }, careerStart := 33 }) =
      some [some { years := 64 }, some { years := 58, months := 6 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 12, day := 31 }, careerStart := 33 }) =
      some [some { years := 64 }, some { years := 58, months := 6 }] ∧
    ages (cell.answer december2026
        { born := { year := 1955, month := 1, day := 1 }, careerStart := 33 }) =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.answer december2026
        { born := { year := 1955, month := 12, day := 31 }, careerStart := 33 }) =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.answer december2026
        { born := { year := 1956, month := 1, day := 1 }, careerStart := 33 }) =
      some [some { years := 65 }, some { years := 59, months := 6 }] := by
  and_intros <;> rfl

/-- A career from 33, on both sides of the edges of its schedule. -/
theorem career_from_33_2 :
    ages (cell.answer june2020
        { born := { year := 1956, month := 12, day := 31 }, careerStart := 33 }) =
      some [some { years := 65 }, some { years := 59, months := 6 }] ∧
    ages (cell.answer june2020
        { born := { year := 1957, month := 1, day := 1 }, careerStart := 33 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 34, on both sides of the edges of its schedule. -/
theorem career_from_34_1 :
    ages (cell.answer december2026
        { born := { year := 1950, month := 1, day := 22 }, careerStart := 34 }) =
      some [some { years := 61 }, some { years := 59 }] ∧
    ages (cell.answer december2026
        { born := { year := 1950, month := 1, day := 23 }, careerStart := 34 }) =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1953, month := 12, day := 31 }, careerStart := 34 }) =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 1, day := 1 }, careerStart := 34 }) =
      some [some { years := 64 }, some { years := 59, months := 6 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 12, day := 31 }, careerStart := 34 }) =
      some [some { years := 64 }, some { years := 59, months := 6 }] ∧
    ages (cell.answer december2026
        { born := { year := 1955, month := 1, day := 1 }, careerStart := 34 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 35, on both sides of the edges of its schedule. -/
theorem career_from_35_1 :
    ages (cell.answer december2026
        { born := { year := 1949, month := 1, day := 22 }, careerStart := 35 }) =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1949, month := 1, day := 23 }, careerStart := 35 }) =
      some [some { years := 60, months := 6 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 12, day := 31 }, careerStart := 35 }) =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1955, month := 1, day := 1 }, careerStart := 35 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 36, on both sides of the edges of its schedule. -/
theorem career_from_36_1 :
    ages (cell.answer december2026
        { born := { year := 1948, month := 1, day := 22 }, careerStart := 36 }) =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1948, month := 1, day := 23 }, careerStart := 36 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1948, month := 12, day := 31 }, careerStart := 36 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1949, month := 1, day := 1 }, careerStart := 36 }) =
      some [some { years := 61, months := 6 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1949, month := 12, day := 31 }, careerStart := 36 }) =
      some [some { years := 61, months := 6 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1950, month := 1, day := 1 }, careerStart := 36 }) =
      some [some { years := 62 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1950, month := 12, day := 31 }, careerStart := 36 }) =
      some [some { years := 62 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1951, month := 1, day := 1 }, careerStart := 36 }) =
      some [some { years := 62, months := 6 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 36, on both sides of the edges of its schedule. -/
theorem career_from_36_2 :
    ages (cell.answer june2020
        { born := { year := 1951, month := 12, day := 31 }, careerStart := 36 }) =
      some [some { years := 62, months := 6 }, some { years := 60 }] ∧
    ages (cell.answer june2020
        { born := { year := 1952, month := 1, day := 1 }, careerStart := 36 }) =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.answer june2020
        { born := { year := 1952, month := 12, day := 31 }, careerStart := 36 }) =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.answer june2020
        { born := { year := 1953, month := 1, day := 1 }, careerStart := 36 }) =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.answer june2020
        { born := { year := 1953, month := 12, day := 31 }, careerStart := 36 }) =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.answer june2020
        { born := { year := 1954, month := 1, day := 1 }, careerStart := 36 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 37, on both sides of the edges of its schedule. -/
theorem career_from_37_1 :
    ages (cell.answer december2026
        { born := { year := 1947, month := 1, day := 22 }, careerStart := 37 }) =
      some [some { years := 62 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1947, month := 1, day := 23 }, careerStart := 37 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1948, month := 12, day := 31 }, careerStart := 37 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1949, month := 1, day := 1 }, careerStart := 37 }) =
      some [some { years := 62, months := 6 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1949, month := 12, day := 31 }, careerStart := 37 }) =
      some [some { years := 62, months := 6 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1950, month := 1, day := 1 }, careerStart := 37 }) =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1950, month := 12, day := 31 }, careerStart := 37 }) =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1951, month := 1, day := 1 }, careerStart := 37 }) =
      some [some { years := 63, months := 6 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 37, on both sides of the edges of its schedule. -/
theorem career_from_37_2 :
    ages (cell.answer june2020
        { born := { year := 1951, month := 12, day := 31 }, careerStart := 37 }) =
      some [some { years := 63, months := 6 }, some { years := 60 }] ∧
    ages (cell.answer june2020
        { born := { year := 1952, month := 1, day := 1 }, careerStart := 37 }) =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.answer june2020
        { born := { year := 1952, month := 12, day := 31 }, careerStart := 37 }) =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.answer june2020
        { born := { year := 1953, month := 1, day := 1 }, careerStart := 37 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 38, on both sides of the edges of its schedule. -/
theorem career_from_38_1 :
    ages (cell.answer december2026
        { born := { year := 1946, month := 1, day := 22 }, careerStart := 38 }) =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1946, month := 1, day := 23 }, careerStart := 38 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1948, month := 12, day := 31 }, careerStart := 38 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1949, month := 1, day := 1 }, careerStart := 38 }) =
      some [some { years := 63, months := 6 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1949, month := 12, day := 31 }, careerStart := 38 }) =
      some [some { years := 63, months := 6 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1950, month := 1, day := 1 }, careerStart := 38 }) =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1950, month := 12, day := 31 }, careerStart := 38 }) =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1951, month := 1, day := 1 }, careerStart := 38 }) =
      some [some { years := 64, months := 6 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 38, on both sides of the edges of its schedule. -/
theorem career_from_38_2 :
    ages (cell.answer june2020
        { born := { year := 1951, month := 12, day := 31 }, careerStart := 38 }) =
      some [some { years := 64, months := 6 }, some { years := 60 }] ∧
    ages (cell.answer june2020
        { born := { year := 1952, month := 1, day := 1 }, careerStart := 38 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 39, on both sides of the edges of its schedule. -/
theorem career_from_39_1 :
    ages (cell.answer december2026
        { born := { year := 1945, month := 1, day := 22 }, careerStart := 39 }) =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1945, month := 1, day := 23 }, careerStart := 39 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1948, month := 12, day := 31 }, careerStart := 39 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1949, month := 1, day := 1 }, careerStart := 39 }) =
      some [some { years := 64, months := 6 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1949, month := 12, day := 31 }, careerStart := 39 }) =
      some [some { years := 64, months := 6 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1950, month := 1, day := 1 }, careerStart := 39 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A career from 40, on both sides of the edges of its schedule. -/
theorem career_from_40_1 :
    ages (cell.answer december2026
        { born := { year := 1949, month := 1, day := 22 }, careerStart := 40 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1949, month := 1, day := 23 }, careerStart := 40 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1954, month := 12, day := 31 }, careerStart := 40 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer december2026
        { born := { year := 1955, month := 1, day := 1 }, careerStart := 40 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The edges of the branches by the start of the career. -/
theorem late_careers_name_their_branch :
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" := by
  and_intros <;> rfl

/-- A career from 41: the extraordinary pension at 60 and 65, or after twenty years. -/
theorem short_careers :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 42
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 62 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- The years of the extraordinary pension by year of birth, on both sides of each edge. -/
theorem short_careers_by_birth_1 :
    ages (cell.fire june2010
      { born := { year := 1943, month := 1, day := 1 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2010
      { born := { year := 1943, month := 12, day := 31 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2010
      { born := { year := 1944, month := 1, day := 1 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1944, month := 12, day := 31 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1945, month := 1, day := 1 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1945, month := 12, day := 31 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1946, month := 1, day := 1 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1946, month := 12, day := 31 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, none] := by
  and_intros <;> rfl

/-- The years of the extraordinary pension by year of birth, on both sides of each edge. -/
theorem short_careers_by_birth_2 :
    ages (cell.fire june2010
      { born := { year := 1947, month := 1, day := 1 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1947, month := 12, day := 31 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1948, month := 1, day := 1 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1949, month := 1, day := 1 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 62 }] ∧
    ages (cell.fire june2010
      { born := { year := 1949, month := 12, day := 31 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 62 }] ∧
    ages (cell.fire june2010
      { born := { year := 1950, month := 1, day := 1 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 63 }] ∧
    ages (cell.fire june2010
      { born := { year := 1950, month := 12, day := 31 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 63 }] := by
  and_intros <;> rfl

/-- The years of the extraordinary pension by year of birth, on both sides of each edge. -/
theorem short_careers_by_birth_3 :
    ages (cell.fire june2010
      { born := { year := 1951, month := 1, day := 1 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 64 }] ∧
    ages (cell.fire june2010
      { born := { year := 1951, month := 12, day := 31 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 64 }] ∧
    ages (cell.fire june2010
      { born := { year := 1952, month := 1, day := 1 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 65 }] ∧
    ages (cell.fire june2010
      { born := { year := 1952, month := 12, day := 31 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 65 }] ∧
    ages (cell.fire june2010
      { born := { year := 1953, month := 1, day := 1 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 66 }] ∧
    ages (cell.fire june2010
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 66 }] ∧
    ages (cell.fire june2010
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 67 }] ∧
    ages (cell.fire june2010
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 47
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 67 }] := by
  and_intros <;> rfl

/-- A career from 56 passes the ages the cell writes; who has no row is left to a person. -/
theorem short_careers_left_open :
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .common, fieldwork := false }).2 =
      [unwritten, unwritten] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1943, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .common, fieldwork := false }).2 =
      [earlierYears, earlierYears] := by
  and_intros <;> rfl

/-- A career from 45, in each version from the regulation. -/
theorem short_careers_in_each_version :
    ages (cell.answer june2009
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer june2010
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer june2011
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer november2012
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer june2013
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer march2014
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer march2016
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer june2017
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer june2020
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer december2020
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer april2021
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer june2021
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer september2021
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer november2021
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer june2022
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer june2023
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer june2024
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer october2024
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer june2025
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer october2025
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer june2026
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer october2026
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.answer december2026
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- Before the regulation: who already met the earlier requirements, who is in the gradual rise, and
who comes after it. -/
theorem before_the_regulation_by_birth :
    ages (cell.answer march2009
        { born := { year := 1949, month := 1, day := 22 }, careerStart := 22 }) =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.answer march2009
        { born := { year := 1949, month := 1, day := 23 }, careerStart := 22 }) =
      some [none, some { years := 55 }] ∧
    ages (cell.answer march2009
        { born := { year := 1954, month := 1, day := 22 }, careerStart := 22 }) =
      some [none, some { years := 55 }] ∧
    ages (cell.answer march2009
        { born := { year := 1954, month := 1, day := 23 }, careerStart := 22 }) =
      some [none, none] ∧
    ages (cell.answer march2009
        { born := { year := 1956, month := 1, day := 21 }, careerStart := 22 }) =
      some [none, none] ∧
    ages (cell.answer march2009
        { born := { year := 1956, month := 1, day := 22 }, careerStart := 22 }) =
      some [some { years := 65 }, none] ∧
    ages (cell.answer march2009
        { born := { year := 1961, month := 1, day := 21 }, careerStart := 22 }) =
      some [some { years := 65 }, none] ∧
    ages (cell.answer march2009
        { born := { year := 1961, month := 1, day := 22 }, careerStart := 22 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Before the regulation, a career from 31. -/
theorem before_the_regulation_career_from_31 :
    ages (cell.answer march2009
        { born := { year := 1953, month := 1, day := 22 }, careerStart := 31 }) =
      some [none, some { years := 56 }] ∧
    ages (cell.answer march2009
        { born := { year := 1953, month := 1, day := 23 }, careerStart := 31 }) =
      some [none, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1953, month := 12, day := 31 }, careerStart := 31 }) =
      some [none, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1954, month := 1, day := 1 }, careerStart := 31 }) =
      some [none, none] ∧
    ages (cell.answer march2009
        { born := { year := 1961, month := 1, day := 21 }, careerStart := 31 }) =
      some [some { years := 65 }, none] ∧
    ages (cell.answer march2009
        { born := { year := 1961, month := 1, day := 22 }, careerStart := 31 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1949, month := 1, day := 22 }, careerStart := 31 }) =
      some [some { years := 60 }, some { years := 56 }] ∧
    ages (cell.answer march2009
        { born := { year := 1949, month := 1, day := 23 }, careerStart := 31 }) =
      some [none, some { years := 56 }] := by
  and_intros <;> rfl

/-- Before the regulation, a career from 32. -/
theorem before_the_regulation_career_from_32 :
    ages (cell.answer march2009
        { born := { year := 1952, month := 1, day := 22 }, careerStart := 32 }) =
      some [none, some { years := 57 }] ∧
    ages (cell.answer march2009
        { born := { year := 1952, month := 1, day := 23 }, careerStart := 32 }) =
      some [none, some { years := 60 }] := by
  and_intros <;> rfl

/-- Before the regulation, a career from 33. -/
theorem before_the_regulation_career_from_33 :
    ages (cell.answer march2009
        { born := { year := 1951, month := 1, day := 22 }, careerStart := 33 }) =
      some [none, some { years := 58 }] ∧
    ages (cell.answer march2009
        { born := { year := 1951, month := 1, day := 23 }, careerStart := 33 }) =
      some [none, some { years := 60 }] := by
  and_intros <;> rfl

/-- Before the regulation, a career from 34. -/
theorem before_the_regulation_career_from_34 :
    ages (cell.answer march2009
        { born := { year := 1950, month := 1, day := 22 }, careerStart := 34 }) =
      some [none, some { years := 59 }] ∧
    ages (cell.answer march2009
        { born := { year := 1950, month := 1, day := 23 }, careerStart := 34 }) =
      some [none, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1954, month := 6, day := 1 }, careerStart := 34 }) =
      some [none, none] := by
  and_intros <;> rfl

/-- Before the regulation, a career from 35. -/
theorem before_the_regulation_career_from_35 :
    ages (cell.answer march2009
        { born := { year := 1954, month := 6, day := 1 }, careerStart := 35 }) =
      some [none, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1956, month := 1, day := 21 }, careerStart := 35 }) =
      some [none, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1956, month := 1, day := 22 }, careerStart := 35 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1949, month := 1, day := 22 }, careerStart := 35 }) =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1949, month := 1, day := 23 }, careerStart := 35 }) =
      some [none, some { years := 60 }] := by
  and_intros <;> rfl

/-- Before the regulation, a career from 36. -/
theorem before_the_regulation_career_from_36 :
    ages (cell.answer march2009
        { born := { year := 1948, month := 1, day := 22 }, careerStart := 36 }) =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1948, month := 1, day := 23 }, careerStart := 36 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1948, month := 12, day := 31 }, careerStart := 36 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1949, month := 1, day := 1 }, careerStart := 36 }) =
      some [none, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1956, month := 1, day := 21 }, careerStart := 36 }) =
      some [none, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1956, month := 1, day := 22 }, careerStart := 36 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Before the regulation, a career from 37. -/
theorem before_the_regulation_career_from_37 :
    ages (cell.answer march2009
        { born := { year := 1947, month := 1, day := 22 }, careerStart := 37 }) =
      some [some { years := 62 }, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1947, month := 1, day := 23 }, careerStart := 37 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Before the regulation, a career from 38. -/
theorem before_the_regulation_career_from_38 :
    ages (cell.answer march2009
        { born := { year := 1946, month := 1, day := 22 }, careerStart := 38 }) =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1946, month := 1, day := 23 }, careerStart := 38 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Before the regulation, a career from 39. -/
theorem before_the_regulation_career_from_39 :
    ages (cell.answer march2009
        { born := { year := 1945, month := 1, day := 22 }, careerStart := 39 }) =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1945, month := 1, day := 23 }, careerStart := 39 }) =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.answer march2009
        { born := { year := 1950, month := 6, day := 1 }, careerStart := 39 }) =
      some [none, some { years := 60 }] := by
  and_intros <;> rfl

/-- Before the regulation, a career from 40. -/
theorem before_the_regulation_career_from_40 :
    ages (cell.answer march2009
        { born := { year := 1950, month := 6, day := 1 }, careerStart := 40 }) =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Before the regulation, the ages left open are left to the Council of Ministers. -/
theorem before_the_regulation_delegates :
    ((cell.answer march2009
        { born := { year := 1954, month := 1, day := 23 }, careerStart := 22 }).map
      (·.women)).value? = some (.delegated (.body .cabinet) [gradual, gradualRules, regulator]) ∧
    ((cell.answer march2009
        { born := { year := 1949, month := 1, day := 23 }, careerStart := 22 }).map
      (·.men)).value? = some (.delegated (.body .cabinet) [gradual, gradualRules, regulator]) ∧
    ((cell.answer march2009
        { born := { year := 1954, month := 6, day := 1 }, careerStart := 31 }).map
      (·.women)).value? = some (.delegated (.body .cabinet) [gradual, gradualRules, regulator]) ∧
    ((cell.answer march2009
        { born := { year := 1950, month := 6, day := 1 }, careerStart := 31 }).map
      (·.men)).value? = some (.delegated (.body .cabinet) [gradual, gradualRules, regulator]) ∧
    ((cell.answer march2009
        { born := { year := 1950, month := 6, day := 1 }, careerStart := 36 }).map
      (·.men)).value? = some (.delegated (.body .cabinet) [gradual, gradualRules, regulator]) := by
  and_intros <;> rfl

/-- Before the regulation, careers from 41, on both sides of the edge of the first five years. -/
theorem before_the_regulation_short_careers :
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire march2009
      { born := { year := 1949, month := 1, day := 21 }, careerStart := 46
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1949, month := 1, day := 22 }, careerStart := 46
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, none] ∧
    ages (cell.fire march2009
      { born := { year := 1954, month := 1, day := 21 }, careerStart := 46
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, none] ∧
    ages (cell.fire march2009
      { born := { year := 1954, month := 1, day := 22 }, careerStart := 46
        work := .normal, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] := by
  and_intros <;> rfl

/-- Until the regulation set the years, the others were left to the Council of Ministers. -/
theorem before_the_regulation_short_careers_delegate :
    ((cell.answer march2009
        { born := { year := 1954, month := 1, day := 21 }, careerStart := 46 }).map
      (·.women)).value? =
      some (.delegated (.body .cabinet) [gradualYears, regulator]) ∧
    ((cell.answer march2009
        { born := { year := 1949, month := 1, day := 21 }, careerStart := 46 }).map
      (·.men)).value? =
      some (.delegated (.body .cabinet) [gradualYears, regulator]) ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" := by
  and_intros <;> rfl

/-- Heavy work, by year of birth, on both sides of each edge of the scale. -/
theorem heavy_work_by_birth_1 :
    ages (cell.fire december2026
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 55, months := 6 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 55, months := 6 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 56 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1955, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 56 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1956, month := 1, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 56, months := 6 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1956, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 56, months := 6 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1957, month := 1, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 57 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1957, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 57 }, none] := by
  and_intros <;> rfl

/-- Heavy work, by year of birth, on both sides of each edge of the scale. -/
theorem heavy_work_by_birth_2 :
    ages (cell.fire december2026
      { born := { year := 1958, month := 1, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 58 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1958, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 58 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1959, month := 1, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 50, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1959, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 50, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire december2026
      { born := { year := 1961, month := 1, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 51, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1961, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 51, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1962, month := 1, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 52 }] := by
  and_intros <;> rfl

/-- Heavy work, by year of birth, on both sides of each edge of the scale. -/
theorem heavy_work_by_birth_3 :
    ages (cell.fire december2026
      { born := { year := 1962, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire december2026
      { born := { year := 1963, month := 1, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 53 }] ∧
    ages (cell.fire december2026
      { born := { year := 1963, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 53 }] ∧
    ages (cell.fire december2026
      { born := { year := 1964, month := 1, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 54 }] ∧
    ages (cell.fire december2026
      { born := { year := 1964, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 54 }] ∧
    ages (cell.fire december2026
      { born := { year := 1965, month := 1, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire december2026
      { born := { year := 1965, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] := by
  and_intros <;> rfl

/-- The standard person in heavy work, in each version from the regulation: 60 for a man and 51 for
a woman. -/
theorem heavy_work_of_the_standard_person :
    ages (cell.fire june2009 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire june2010 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire june2011 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire november2012 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire june2013 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire march2014 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire march2016 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire june2017 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire june2020 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire december2020 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire april2021 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire june2021 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire september2021 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire november2021 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire june2022 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire june2023 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire june2024 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire october2024 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire june2025 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire october2025 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire june2026 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire october2026 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire december2026 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    (cell.fire december2026 heavy22).1 = "category-ii" := by
  and_intros <;> rfl

/-- Heavy work of a woman born before 1959 and a man born before 1954 is left to
a person. -/
theorem heavy_work_before_the_scale :
    blockersOf (cell.fire december2026
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      [earlierHeavy, earlierHeavy] := by
  and_intros <;> rfl

/-- Heavy work of who had 55 years, a woman, or 60, a man, on 22 January 2009 and completed the
twenty-five years of service at that age or later: every reading gives the same age. -/
theorem heavy_work_kept_from_the_earlier_law :
    ages (cell.fire december2026
      { born := { year := 1954, month := 1, day := 22 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 55, months := 6 }, some { years := 55 }] ∧
    ages (cell.fire december2026
      { born := { year := 1954, month := 1, day := 23 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 55, months := 6 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1954, month := 1, day := 22 }, careerStart := 29
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 55, months := 6 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1953, month := 1, day := 22 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 56 }] ∧
    ages (cell.fire december2026
      { born := { year := 1953, month := 1, day := 23 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1952, month := 1, day := 22 }, careerStart := 32
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 57 }] ∧
    ages (cell.fire december2026
      { born := { year := 1952, month := 1, day := 23 }, careerStart := 32
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1951, month := 1, day := 22 }, careerStart := 33
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 58 }] ∧
    ages (cell.fire december2026
      { born := { year := 1951, month := 1, day := 23 }, careerStart := 33
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1950, month := 1, day := 22 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 59 }] ∧
    ages (cell.fire december2026
      { born := { year := 1950, month := 1, day := 23 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1949, month := 1, day := 22 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 59 }] ∧
    ages (cell.fire december2026
      { born := { year := 1949, month := 1, day := 22 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1949, month := 1, day := 23 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1948, month := 1, day := 22 }, careerStart := 36
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1948, month := 1, day := 23 }, careerStart := 36
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1947, month := 1, day := 22 }, careerStart := 37
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 62 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1947, month := 1, day := 23 }, careerStart := 37
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1946, month := 1, day := 22 }, careerStart := 38
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1946, month := 1, day := 23 }, careerStart := 38
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1945, month := 1, day := 22 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1945, month := 1, day := 23 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 60 }] := by
  and_intros <;> rfl

/-- The same before the regulation. -/
theorem heavy_work_kept_before_the_regulation :
    ages (cell.fire march2009
      { born := { year := 1954, month := 1, day := 22 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 55 }] ∧
    ages (cell.fire march2009
      { born := { year := 1954, month := 1, day := 23 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1953, month := 1, day := 22 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 56 }] ∧
    ages (cell.fire march2009
      { born := { year := 1953, month := 1, day := 23 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1950, month := 1, day := 22 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 59 }] ∧
    ages (cell.fire march2009
      { born := { year := 1950, month := 1, day := 23 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1949, month := 1, day := 22 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1949, month := 1, day := 23 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1945, month := 1, day := 22 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1945, month := 1, day := 23 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 60 }] := by
  and_intros <;> rfl

/-- The example of issue 493: born in July 1970, in heavy work since 35, asked on 1 June 2010: the
extraordinary pension at 60 for a woman and 65 for a man. -/
theorem heavy_work_with_a_late_start :
    ages (cell.fire june2010
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire june2010
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire june2010
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 25
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" := by
  and_intros <;> rfl

/-- Heavy work after the rise: the start of the career plus thirty years, at most 60 and 65. -/
theorem heavy_work_after_the_rise_1 :
    ages (cell.fire december2026
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 26
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 56 }] ∧
    ages (cell.fire december2026
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 29
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 59 }] ∧
    ages (cell.fire december2026
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 40
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 41
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] := by
  and_intros <;> rfl

/-- Heavy work after the rise: the start of the career plus thirty years, at most 60 and 65. -/
theorem heavy_work_after_the_rise_2 :
    ages (cell.fire december2026
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 45
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire december2026
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 46
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire december2026
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 50
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] := by
  and_intros <;> rfl

/-- Heavy work with a career from 26, by year of birth, on both sides of the edges of the scale
for women. -/
theorem heavy_work_of_women_from_26 :
    ages (cell.fire december2026
      { born := { year := 1958, month := 12, day := 31 }, careerStart := 26
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 58 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1959, month := 1, day := 1 }, careerStart := 26
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 51, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 26
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire december2026
      { born := { year := 1961, month := 1, day := 1 }, careerStart := 26
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 52, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1962, month := 1, day := 1 }, careerStart := 26
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 53 }] ∧
    ages (cell.fire december2026
      { born := { year := 1963, month := 1, day := 1 }, careerStart := 26
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 54 }] ∧
    ages (cell.fire december2026
      { born := { year := 1964, month := 1, day := 1 }, careerStart := 26
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire december2026
      { born := { year := 1965, month := 1, day := 1 }, careerStart := 26
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 56 }] := by
  and_intros <;> rfl

/-- Heavy work with a career from 30, by year of birth, on both sides of the edges of the scale
for women. -/
theorem heavy_work_of_women_from_30 :
    ages (cell.fire december2026
      { born := { year := 1958, month := 12, day := 31 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 58 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1959, month := 1, day := 1 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 55, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 56 }] ∧
    ages (cell.fire december2026
      { born := { year := 1961, month := 1, day := 1 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 56, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1962, month := 1, day := 1 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 57 }] ∧
    ages (cell.fire december2026
      { born := { year := 1963, month := 1, day := 1 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 58 }] ∧
    ages (cell.fire december2026
      { born := { year := 1964, month := 1, day := 1 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 59 }] ∧
    ages (cell.fire december2026
      { born := { year := 1965, month := 1, day := 1 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Heavy work with a career from 34, by year of birth, on both sides of the edges of the scale
for women. -/
theorem heavy_work_of_women_from_34 :
    ages (cell.fire december2026
      { born := { year := 1958, month := 12, day := 31 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 62 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1959, month := 1, day := 1 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 63 }, some { years := 59, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1961, month := 1, day := 1 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1962, month := 1, day := 1 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1963, month := 1, day := 1 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1964, month := 1, day := 1 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1965, month := 1, day := 1 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Heavy work with a career from 31, by year of birth, on both sides of the edges of the scale
for men. -/
theorem heavy_work_of_men_from_31 :
    ages (cell.fire june2010
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2010
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 56, months := 6 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 57 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1956, month := 1, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 57, months := 6 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1957, month := 1, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 58 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1958, month := 1, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1959, month := 1, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 56, months := 6 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 57 }] := by
  and_intros <;> rfl

/-- Heavy work with a career from 35, by year of birth, on both sides of the edges of the scale
for men. -/
theorem heavy_work_of_men_from_35 :
    ages (cell.fire june2010
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1956, month := 1, day := 1 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 61, months := 6 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1957, month := 1, day := 1 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 62 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1958, month := 1, day := 1 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1959, month := 1, day := 1 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Heavy work with a career from 39, by year of birth, on both sides of the edges of the scale
for men. -/
theorem heavy_work_of_men_from_39 :
    ages (cell.fire june2010
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 64, months := 6 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1956, month := 1, day := 1 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1957, month := 1, day := 1 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1958, month := 1, day := 1 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1959, month := 1, day := 1 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The starts from which every year of birth waits for 60, a woman, or 65, a man. -/
theorem heavy_work_that_waits_for_the_last_age :
    ages (cell.fire june2020
      { born := { year := 1950, month := 6, day := 1 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2020
      { born := { year := 1950, month := 6, day := 1 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1950, month := 6, day := 1 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1950, month := 6, day := 1 }, careerStart := 40
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1950, month := 6, day := 1 }, careerStart := 47
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 63 }] := by
  and_intros <;> rfl

/-- What stays open in heavy work with a late start: who has no row in the scale. -/
theorem heavy_work_with_a_late_start_left_open :
    blockersOf (cell.fire december2026
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 26
        work := .heavy, standing := .common, fieldwork := false }).2 =
      [earlierHeavy, earlierHeavy] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1955, month := 6, day := 1 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      [] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1958, month := 12, day := 31 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      [earlierHeavy] := by
  and_intros <;> rfl

/-- Heavy work of the standard person with a career from 26 and from 31, in each version from the
regulation. -/
theorem heavy_work_with_a_late_start_in_each_version :
    ages (cell.fire june2009 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire june2010 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire june2011 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire november2012 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire june2013 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire march2014 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire march2016 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire june2017 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire june2020 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire december2020 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire april2021 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire june2021 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire september2021 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire november2021 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire june2022 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire june2023 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire june2024 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire october2024 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire june2025 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire october2025 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire june2026 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire october2026 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire december2026 heavy26).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire june2009 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire june2010 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire june2011 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire november2012 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire june2013 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire march2014 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire march2016 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire june2017 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire june2020 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire december2020 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire april2021 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire june2021 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire september2021 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire november2021 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire june2022 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire june2023 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire june2024 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire october2024 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire june2025 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire october2025 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire june2026 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire october2026 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] ∧
    ages (cell.fire december2026 heavy31).2 =
      some [some { years := 61 }, some { years := 57 }] := by
  and_intros <;> rfl

/-- Heavy work before the regulation: whether the gradual rise reached it is open, save for
who turns 50, a woman, or 55, a man, after its seven years. -/
theorem heavy_work_before_the_regulation_1 :
    ages (cell.fire march2009
      { born := { year := 1961, month := 1, day := 21 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1961, month := 1, day := 22 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire march2009
      { born := { year := 1966, month := 1, day := 21 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire march2009
      { born := { year := 1966, month := 1, day := 22 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire march2009
      { born := { year := 1961, month := 1, day := 22 }, careerStart := 26
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire march2009
      { born := { year := 1966, month := 1, day := 22 }, careerStart := 26
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 56 }] ∧
    ages (cell.fire march2009
      { born := { year := 1966, month := 1, day := 22 }, careerStart := 29
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 59 }] ∧
    ages (cell.fire march2009
      { born := { year := 1966, month := 1, day := 22 }, careerStart := 30
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Heavy work before the regulation: whether the gradual rise reached it is open, save for
who turns 50, a woman, or 55, a man, after its seven years. -/
theorem heavy_work_before_the_regulation_2 :
    ages (cell.fire march2009
      { born := { year := 1966, month := 1, day := 22 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1966, month := 1, day := 22 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1961, month := 1, day := 21 }, careerStart := 34
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1961, month := 1, day := 21 }, careerStart := 35
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1961, month := 1, day := 21 }, careerStart := 39
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1961, month := 1, day := 21 }, careerStart := 40
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1961, month := 1, day := 21 }, careerStart := 46
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire march2009
      { born := { year := 1954, month := 1, day := 21 }, careerStart := 46
        work := .heavy, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, none] := by
  and_intros <;> rfl

/-- The point left to a person before the regulation, and the branches. -/
theorem heavy_work_before_the_regulation_left_open :
    blockersOf (cell.fire march2009 heavy22).2 = [heavyRise, heavyRise] ∧
    (cell.fire march2009 heavy22).1 = "category-ii" ∧
    (cell.fire march2009 heavy26).1 = "category-ii-late-start" ∧
    blockersOf (cell.fire march2009 heavy31).2 = [heavyRise, heavyRise] := by
  and_intros <;> rfl

/-- A member of a cooperative with a career from 22, on both sides of the edges. -/
theorem cooperative_by_birth_1 :
    ages (cell.fire june2013
      { born := { year := 1952, month := 10, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2013
      { born := { year := 1952, month := 10, day := 2 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 62 }, some { years := 55 }] ∧
    ages (cell.fire june2013
      { born := { year := 1952, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 62 }, some { years := 55 }] ∧
    ages (cell.fire june2013
      { born := { year := 1953, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 63 }, some { years := 55 }] ∧
    ages (cell.fire june2013
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 63 }, some { years := 55 }] ∧
    ages (cell.fire june2013
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 55 }] ∧
    ages (cell.fire june2013
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 55 }] ∧
    ages (cell.fire june2013
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 55 }] := by
  and_intros <;> rfl

/-- A member of a cooperative with a career from 22, on both sides of the edges. -/
theorem cooperative_by_birth_2 :
    ages (cell.fire june2013
      { born := { year := 1957, month := 10, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 55 }] ∧
    ages (cell.fire june2013
      { born := { year := 1957, month := 10, day := 2 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 57 }] ∧
    ages (cell.fire june2013
      { born := { year := 1957, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 57 }] ∧
    ages (cell.fire june2013
      { born := { year := 1958, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 58 }] ∧
    ages (cell.fire june2013
      { born := { year := 1958, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 58 }] ∧
    ages (cell.fire june2013
      { born := { year := 1959, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.fire june2013
      { born := { year := 1959, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.fire june2013
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A member of a cooperative with a career from 31, on both sides of the edges. -/
theorem cooperative_from_31 :
    ages (cell.fire june2020
      { born := { year := 1956, month := 10, day := 1 }, careerStart := 31
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 56 }] ∧
    ages (cell.fire june2020
      { born := { year := 1956, month := 10, day := 2 }, careerStart := 31
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1957, month := 9, day := 30 }, careerStart := 31
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1957, month := 10, day := 1 }, careerStart := 31
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 58 }] ∧
    ages (cell.fire june2020
      { born := { year := 1957, month := 12, day := 31 }, careerStart := 31
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 58 }] ∧
    ages (cell.fire june2020
      { born := { year := 1958, month := 1, day := 1 }, careerStart := 31
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.fire june2020
      { born := { year := 1958, month := 12, day := 31 }, careerStart := 31
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.fire june2020
      { born := { year := 1959, month := 1, day := 1 }, careerStart := 31
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A member of a cooperative with a career from 32, on both sides of the edges. -/
theorem cooperative_from_32 :
    ages (cell.fire june2013
      { born := { year := 1955, month := 10, day := 1 }, careerStart := 32
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 57 }] ∧
    ages (cell.fire june2013
      { born := { year := 1955, month := 10, day := 2 }, careerStart := 32
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1957, month := 9, day := 30 }, careerStart := 32
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1957, month := 10, day := 1 }, careerStart := 32
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.fire june2013
      { born := { year := 1957, month := 12, day := 31 }, careerStart := 32
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 59 }] ∧
    ages (cell.fire june2013
      { born := { year := 1958, month := 1, day := 1 }, careerStart := 32
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A member of a cooperative with a career from 33, on both sides of the edges. -/
theorem cooperative_from_33 :
    ages (cell.fire june2020
      { born := { year := 1954, month := 10, day := 1 }, careerStart := 33
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 58 }] ∧
    ages (cell.fire june2020
      { born := { year := 1954, month := 10, day := 2 }, careerStart := 33
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A member of a cooperative with a career from 34, on both sides of the edges. -/
theorem cooperative_from_34 :
    ages (cell.fire june2013
      { born := { year := 1953, month := 10, day := 1 }, careerStart := 34
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 63 }, some { years := 59 }] ∧
    ages (cell.fire june2013
      { born := { year := 1953, month := 10, day := 2 }, careerStart := 34
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 63 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A member of a cooperative with a career from 36, on both sides of the edges. -/
theorem cooperative_from_36 :
    ages (cell.fire june2013
      { born := { year := 1951, month := 10, day := 1 }, careerStart := 36
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1951, month := 10, day := 2 }, careerStart := 36
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1952, month := 9, day := 30 }, careerStart := 36
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1952, month := 10, day := 1 }, careerStart := 36
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1952, month := 12, day := 31 }, careerStart := 36
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1953, month := 1, day := 1 }, careerStart := 36
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 36
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 36
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A member of a cooperative with a career from 37, on both sides of the edges. -/
theorem cooperative_from_37 :
    ages (cell.fire june2020
      { born := { year := 1950, month := 10, day := 1 }, careerStart := 37
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 62 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1950, month := 10, day := 2 }, careerStart := 37
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1952, month := 9, day := 30 }, careerStart := 37
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1952, month := 10, day := 1 }, careerStart := 37
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1952, month := 12, day := 31 }, careerStart := 37
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1953, month := 1, day := 1 }, careerStart := 37
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A member of a cooperative with a career from 38, on both sides of the edges. -/
theorem cooperative_from_38 :
    ages (cell.fire june2013
      { born := { year := 1949, month := 10, day := 1 }, careerStart := 38
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 63 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1949, month := 10, day := 2 }, careerStart := 38
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A member of a cooperative with a career from 39, on both sides of the edges. -/
theorem cooperative_from_39 :
    ages (cell.fire june2020
      { born := { year := 1948, month := 10, day := 1 }, careerStart := 39
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1948, month := 10, day := 2 }, careerStart := 39
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A member of a cooperative with a career from 35 or later. -/
theorem cooperative_late_careers_1 :
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] := by
  and_intros <;> rfl

/-- A member of a cooperative with a career from 35 or later. -/
theorem cooperative_late_careers_2 :
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2020
      { born := { year := 1949, month := 1, day := 1 }, careerStart := 46
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 61 }] ∧
    ages (cell.fire june2020
      { born := { year := 1950, month := 6, day := 1 }, careerStart := 46
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 62 }] ∧
    ages (cell.fire june2020
      { born := { year := 1953, month := 6, day := 1 }, careerStart := 46
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 65 }] ∧
    ages (cell.fire june2020
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2020
      { born := { year := 1943, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- Who brought land to a cooperative before August 1988 needs no years of service at 60 and 65. -/
theorem cooperative_founders :
    ages (cell.fire june2020
      { born := { year := 1943, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2020
      { born := { year := 1943, month := 6, day := 1 }, careerStart := 44
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1939, month := 6, day := 1 }, careerStart := 47
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1957, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 55 }] := by
  and_intros <;> rfl

/-- A holder of land in usufruct: thirty years at 60 and 65, or twenty at 62 and 67, or after. -/
theorem land_in_usufruct_1 :
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 62 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 62 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 62 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 37
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 62 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 42
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 62 }] := by
  and_intros <;> rfl

/-- A holder of land in usufruct: thirty years at 60 and 65, or twenty at 62 and 67, or after. -/
theorem land_in_usufruct_2 :
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 43
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 63 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 47
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 67 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 48
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 68 }, some { years := 68 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- A creator or artist of the special scheme: 60 and 65, or after twenty years. -/
theorem artists_1 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- A creator or artist of the special scheme: 60 and 65, or after twenty years. -/
theorem artists_2 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1950, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The special scheme of artists has no category of work. -/
theorem artists_in_heavy_work :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- An artist with a pension by seniority after fifteen years, in the special scheme. -/
theorem seniority_after_fifteen_years :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .figurant, standing := .artist, fieldwork := false }).2 =
      some [none, some { years := 33 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 44
        work := .figurant, standing := .artist, fieldwork := false }).2 =
      some [none, some { years := 59 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .figurant, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 49
        work := .figurant, standing := .artist, fieldwork := false }).2 =
      some [some { years := 69 }, some { years := 64 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .figurant, standing := .artist, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 65 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 44
        work := .figurant, standing := .artist, fieldwork := false }).2 =
      some [none, some { years := 59 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .figurant, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .figurant, standing := .artist, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 61 }] := by
  and_intros <;> rfl

/-- The same after fifteen years, for a salaried artist, against the general scheme. -/
theorem seniority_after_fifteen_years_of_a_salaried_artist :
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 33 }] ∧
    ages (cell.fire june2020
      { born := { year := 1956, month := 1, day := 1 }, careerStart := 44
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 59 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 44
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 59 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 44
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 59 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 61 }] := by
  and_intros <;> rfl

/-- An artist with a pension by seniority after twenty years, in the special scheme. -/
theorem seniority_after_twenty_years :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .dancer, standing := .artist, fieldwork := false }).2 =
      some [some { years := 38 }, some { years := 38 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 39
        work := .dancer, standing := .artist, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .dancer, standing := .artist, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 44
        work := .dancer, standing := .artist, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 64 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .dancer, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .dancer, standing := .artist, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] := by
  and_intros <;> rfl

/-- The same after twenty years, for a salaried artist, against the general scheme. -/
theorem seniority_after_twenty_years_of_a_salaried_artist_1 :
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 38 }, some { years := 38 }] ∧
    ages (cell.fire june2020
      { born := { year := 1954, month := 6, day := 1 }, careerStart := 35
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 55 }, some { years := 55 }] ∧
    ages (cell.fire june2020
      { born := { year := 1954, month := 6, day := 1 }, careerStart := 36
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 56 }, some { years := 56 }] ∧
    ages (cell.fire june2020
      { born := { year := 1955, month := 12, day := 31 }, careerStart := 36
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 56 }, some { years := 56 }] ∧
    ages (cell.fire june2020
      { born := { year := 1956, month := 1, day := 1 }, careerStart := 36
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 56 }, some { years := 56 }] ∧
    ages (cell.fire june2020
      { born := { year := 1957, month := 12, day := 31 }, careerStart := 37
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 57 }, some { years := 57 }] ∧
    ages (cell.fire june2020
      { born := { year := 1958, month := 1, day := 1 }, careerStart := 37
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 57 }, some { years := 57 }] ∧
    ages (cell.fire june2020
      { born := { year := 1958, month := 12, day := 31 }, careerStart := 38
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 58 }, some { years := 58 }] := by
  and_intros <;> rfl

/-- The same after twenty years, for a salaried artist, against the general scheme. -/
theorem seniority_after_twenty_years_of_a_salaried_artist_2 :
    ages (cell.fire june2020
      { born := { year := 1959, month := 1, day := 1 }, careerStart := 38
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 58 }, some { years := 58 }] ∧
    ages (cell.fire june2020
      { born := { year := 1959, month := 12, day := 31 }, careerStart := 39
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 39
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire june2020
      { born := { year := 1950, month := 12, day := 31 }, careerStart := 41
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1951, month := 1, day := 1 }, careerStart := 41
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1952, month := 12, day := 31 }, careerStart := 42
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 62 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1953, month := 1, day := 1 }, careerStart := 42
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 62 }, some { years := 61 }] ∧
    ages (cell.fire june2020
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 43
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 63 }, some { years := 62 }] := by
  and_intros <;> rfl

/-- The same after twenty years, for a salaried artist, against the general scheme. -/
theorem seniority_after_twenty_years_of_a_salaried_artist_3 :
    ages (cell.fire june2020
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 43
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 63 }, some { years := 63 }] ∧
    ages (cell.fire june2020
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 44
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 64 }] ∧
    ages (cell.fire june2020
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 44
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 64 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] := by
  and_intros <;> rfl

/-- An artist with a pension by seniority after twenty-five years, in the special scheme. -/
theorem seniority_after_twenty_five_years :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .vocalist, standing := .artist, fieldwork := false }).2 =
      some [some { years := 43 }, some { years := 43 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 34
        work := .vocalist, standing := .artist, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .vocalist, standing := .artist, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 39
        work := .vocalist, standing := .artist, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .vocalist, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .vocalist, standing := .artist, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] := by
  and_intros <;> rfl

/-- The same after twenty-five years, for a salaried artist, against the general scheme. -/
theorem seniority_after_twenty_five_years_of_a_salaried_artist :
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 43 }, some { years := 43 }] ∧
    ages (cell.fire june2020
      { born := { year := 1956, month := 1, day := 1 }, careerStart := 34
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 34
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 39
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] := by
  and_intros <;> rfl

/-- An artist with a pension by seniority after thirty years, in the special scheme. -/
theorem seniority_after_thirty_years :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .actor, standing := .artist, fieldwork := false }).2 =
      some [some { years := 48 }, some { years := 48 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 29
        work := .actor, standing := .artist, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .actor, standing := .artist, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 34
        work := .actor, standing := .artist, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .actor, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .actor, standing := .artist, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] := by
  and_intros <;> rfl

/-- The same after thirty years, for a salaried artist, against the general scheme. -/
theorem seniority_after_thirty_years_of_a_salaried_artist :
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 48 }, some { years := 48 }] ∧
    ages (cell.fire june2020
      { born := { year := 1956, month := 1, day := 1 }, careerStart := 29
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 56, months := 6 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 29
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 34
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] := by
  and_intros <;> rfl

/-- Whether a man is a figurante is left to a person. -/
theorem seniority_left_open :
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .figurant, standing := .artist, fieldwork := false }).2 =
      [figurantMan] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .artist, fieldwork := false }).2 =
      [] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 5
        work := .dancer, standing := .artist, fieldwork := false }).2 =
      [] := by
  and_intros <;> rfl

/-- The self-employed under Decreto-Ley 278/2010: thirty years at 60 and 65, or twenty at 62 and
67, or after. -/
theorem self_employed_1 :
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 62 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 62 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 62 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 37
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 62 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 42
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 62 }] := by
  and_intros <;> rfl

/-- The self-employed under Decreto-Ley 278/2010: thirty years at 60 and 65, or twenty at 62 and
67, or after. -/
theorem self_employed_2 :
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 43
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 63 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 47
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 67 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 48
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 68 }, some { years := 68 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- A member of a non-agricultural cooperative under Decreto-Ley 306/2012:
60 and 65, or after twenty years. -/
theorem non_farm_cooperatives_1 :
    ages (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- A member of a non-agricultural cooperative under Decreto-Ley 306/2012:
60 and 65, or after twenty years. -/
theorem non_farm_cooperatives_2 :
    ages (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] ∧
    ages (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2013
      { born := { year := 1943, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A member of a basic unit of production under Decreto-Ley 351/2017:
60 and 65, or after twenty years. -/
theorem basic_units_1 :
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- A member of a basic unit of production under Decreto-Ley 351/2017:
60 and 65, or after twenty years. -/
theorem basic_units_2 :
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2020
      { born := { year := 1943, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The same under Decreto-Ley 5/2020:
60 and 65, or after twenty years. -/
theorem basic_units_from_2021_1 :
    ages (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- The same under Decreto-Ley 5/2020:
60 and 65, or after twenty years. -/
theorem basic_units_from_2021_2 :
    ages (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] ∧
    ages (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2021
      { born := { year := 1943, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A seafarer under Decreto-Ley 382/2019:
60 and 65, or after twenty years. -/
theorem seafarers_1 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- A seafarer under Decreto-Ley 382/2019:
60 and 65, or after twenty years. -/
theorem seafarers_2 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1943, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The self-employed under Decreto-Ley 48/2021:
60 and 65, or after twenty years. -/
theorem private_sector_from_2021_1 :
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- The self-employed under Decreto-Ley 48/2021:
60 and 65, or after twenty years. -/
theorem private_sector_from_2021_2 :
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2023
      { born := { year := 1943, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The self-employed under Decreto-Ley 92/2024:
60 and 65, or after twenty years. -/
theorem private_sector_from_2024_1 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- The self-employed under Decreto-Ley 92/2024:
60 and 65, or after twenty years. -/
theorem private_sector_from_2024_2 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1943, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The holder of a local development project under Decreto-Ley 65/2022:
60 and 65, or after twenty years. -/
theorem local_projects_1 :
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- The holder of a local development project under Decreto-Ley 65/2022:
60 and 65, or after twenty years. -/
theorem local_projects_2 :
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2023
      { born := { year := 1943, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A creator in social communication under Decreto-Ley 57/2021:
60 and 65, or after twenty years. -/
theorem creators_1 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- A creator in social communication under Decreto-Ley 57/2021:
60 and 65, or after twenty years. -/
theorem creators_2 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1943, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Who contracts individually to work abroad, under Decreto-Ley 85/2024:
60 and 65, or after twenty years. -/
theorem work_abroad_1 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- Who contracts individually to work abroad, under Decreto-Ley 85/2024:
60 and 65, or after twenty years. -/
theorem work_abroad_2 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1943, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A farm producer under Decreto-Ley 80/2023 who is not linked directly to production:
60 and 65, or after twenty years. -/
theorem farming_sector_1 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- A farm producer under Decreto-Ley 80/2023 who is not linked directly to production:
60 and 65, or after twenty years. -/
theorem farming_sector_2 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1943, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Who represents a foreign commercial office. The age is given where the three years in the
scheme can be met, from 17 August 2026. -/
theorem foreign_offices_1 :
    ages (cell.fire december2026
      { born := { year := 1966, month := 8, day := 16 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1966, month := 8, day := 17 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1961, month := 8, day := 16 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1961, month := 8, day := 17 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1966, month := 8, day := 16 }, careerStart := 31
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1966, month := 8, day := 17 }, careerStart := 31
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1966, month := 8, day := 17 }, careerStart := 40
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1961, month := 8, day := 17 }, careerStart := 36
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, none] := by
  and_intros <;> rfl

/-- Who represents a foreign commercial office. The age is given where the three years in the
scheme can be met, from 17 August 2026. -/
theorem foreign_offices_2 :
    ages (cell.fire december2026
      { born := { year := 1961, month := 8, day := 17 }, careerStart := 45
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire december2026
      { born := { year := 1965, month := 8, day := 16 }, careerStart := 41
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1965, month := 8, day := 17 }, careerStart := 41
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire december2026
      { born := { year := 1961, month := 8, day := 16 }, careerStart := 45
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1961, month := 8, day := 17 }, careerStart := 45
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 8, day := 16 }, careerStart := 46
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 8, day := 17 }, careerStart := 46
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire december2026
      { born := { year := 1956, month := 8, day := 16 }, careerStart := 50
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- Who represents a foreign commercial office. The age is given where the three years in the
scheme can be met, from 17 August 2026. -/
theorem foreign_offices_3 :
    ages (cell.fire december2026
      { born := { year := 1956, month := 8, day := 17 }, careerStart := 50
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] ∧
    ages (cell.fire december2026
      { born := { year := 1951, month := 8, day := 16 }, careerStart := 55
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1951, month := 8, day := 17 }, careerStart := 55
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 31 }, careerStart := 46
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 9, day := 1 }, careerStart := 46
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire december2026
      { born := { year := 1972, month := 1, day := 1 }, careerStart := 55
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire december2026
      { born := { year := 1972, month := 1, day := 1 }, careerStart := 56
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- The standard person as a representative: whether the pension waits for the three years. -/
theorem foreign_offices_left_open :
    blockersOf (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).2 =
      [officeLeast, officeLeast] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).2 =
      [officeLeast, officeLeast] := by
  and_intros <;> rfl

/-- Who is linked directly to farm production: nine months of contribution count as a year. The
age is given where it is the same whether or not that reaches earlier contributions. -/
theorem farm_production_1 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1967, month := 12, day := 2 }, careerStart := 41
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1967, month := 12, day := 3 }, careerStart := 41
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Who is linked directly to farm production: nine months of contribution count as a year. The
age is given where it is the same whether or not that reaches earlier contributions. -/
theorem farm_production_2 :
    ages (cell.fire december2026
      { born := { year := 1970, month := 12, day := 2 }, careerStart := 42
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1970, month := 12, day := 3 }, careerStart := 42
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1973, month := 12, day := 2 }, careerStart := 43
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1973, month := 12, day := 3 }, careerStart := 43
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1976, month := 12, day := 2 }, careerStart := 44
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1976, month := 12, day := 3 }, careerStart := 44
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1979, month := 12, day := 2 }, careerStart := 45
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1979, month := 12, day := 3 }, careerStart := 45
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Who is linked directly to farm production: nine months of contribution count as a year. The
age is given where it is the same whether or not that reaches earlier contributions. -/
theorem farm_production_3 :
    ages (cell.fire december2026
      { born := { year := 1962, month := 12, day := 2 }, careerStart := 46
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1962, month := 12, day := 3 }, careerStart := 46
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1965, month := 12, day := 2 }, careerStart := 47
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1965, month := 12, day := 3 }, careerStart := 47
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1968, month := 12, day := 2 }, careerStart := 48
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1968, month := 12, day := 3 }, careerStart := 48
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1971, month := 12, day := 2 }, careerStart := 49
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1971, month := 12, day := 3 }, careerStart := 49
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, none] := by
  and_intros <;> rfl

/-- Who is linked directly to farm production: nine months of contribution count as a year. The
age is given where it is the same whether or not that reaches earlier contributions. -/
theorem farm_production_4 :
    ages (cell.fire december2026
      { born := { year := 1974, month := 12, day := 2 }, careerStart := 50
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1974, month := 12, day := 3 }, careerStart := 50
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire december2026
      { born := { year := 1978, month := 12, day := 2 }, careerStart := 46
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1978, month := 12, day := 3 }, careerStart := 46
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire december2026
      { born := { year := 1978, month := 11, day := 30 }, careerStart := 46
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1979, month := 1, day := 1 }, careerStart := 46
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire december2026
      { born := { year := 1973, month := 12, day := 2 }, careerStart := 51
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1973, month := 12, day := 3 }, careerStart := 51
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 66 }, some { years := 66 }] := by
  and_intros <;> rfl

/-- Who is linked directly to farm production: nine months of contribution count as a year. The
age is given where it is the same whether or not that reaches earlier contributions. -/
theorem farm_production_5 :
    ages (cell.fire december2026
      { born := { year := 1980, month := 1, day := 1 }, careerStart := 50
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire december2026
      { born := { year := 1980, month := 1, day := 1 }, careerStart := 51
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire december2026
      { born := { year := 1980, month := 1, day := 1 }, careerStart := 52
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 67 }, some { years := 67 }] ∧
    ages (cell.fire december2026
      { born := { year := 1980, month := 1, day := 1 }, careerStart := 60
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire december2026
      { born := { year := 1980, month := 1, day := 1 }, careerStart := 61
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- Whether the nine months reach contributions before 3 December 2024 is left to a person. -/
theorem farm_production_left_open :
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      [farmCount] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .cooperativeMember, fieldwork := true }).2 =
      [farmCount] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .landHolder, fieldwork := true }).2 =
      [farmCount] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .unitMember, fieldwork := true }).2 =
      [farmCount] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .farmProducer, fieldwork := true }).2 =
      [farmCount, farmCount] := by
  and_intros <;> rfl

/-- The self-employed, on both sides of each day on which their law changes. -/
theorem self_employed_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      .undetermined [selfBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" ∧
    (cell.fire { year := 2010, month := 9, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      .undetermined [selfBefore] ∧
    (cell.fire { year := 2010, month := 9, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" ∧
    ages (cell.fire { year := 2010, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2010, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" ∧
    ages (cell.fire { year := 2021, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2021, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" ∧
    ages (cell.fire { year := 2021, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2021, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" ∧
    ages (cell.fire { year := 2024, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" ∧
    ages (cell.fire { year := 2024, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- A career from 32 as self-employed: 62 for a woman until 17 September 2021, and 60 after it. -/
theorem self_employed_age_changes_in_2021 :
    ages (cell.fire { year := 2021, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 62 }] ∧
    (cell.fire { year := 2021, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" ∧
    ages (cell.fire { year := 2021, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .selfEmployed, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2021, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The members of non-agricultural cooperatives, on both sides of each day. -/
theorem non_farm_cooperatives_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      .undetermined [partnerBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire { year := 2012, month := 12, day := 10 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      .undetermined [partnerBefore] ∧
    (cell.fire { year := 2012, month := 12, day := 10 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    ages (cell.fire { year := 2012, month := 12, day := 11 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2012, month := 12, day := 11 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    ages (cell.fire { year := 2021, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2021, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    ages (cell.fire { year := 2021, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2021, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "private-sector" ∧
    ages (cell.fire { year := 2024, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "private-sector" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The partners of private micro, small and medium-sized companies, on both sides of each day. -/
theorem company_partners_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).2 =
      .undetermined [companyBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire { year := 2021, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).2 =
      .undetermined [companyBefore] ∧
    (cell.fire { year := 2021, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    ages (cell.fire { year := 2021, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2021, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "private-sector" ∧
    ages (cell.fire { year := 2024, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "private-sector" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The partners of larger private companies, on both sides of each day. -/
theorem larger_companies_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .largePartner, fieldwork := false }).2 =
      .undetermined [largeBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .largePartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire { year := 2021, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .largePartner, fieldwork := false }).2 =
      .undetermined [largeBefore] ∧
    (cell.fire { year := 2021, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .largePartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire { year := 2021, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .largePartner, fieldwork := false }).2 =
      .undetermined [largeBefore] ∧
    (cell.fire { year := 2021, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .largePartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire { year := 2024, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .largePartner, fieldwork := false }).2 =
      .undetermined [largeBefore] ∧
    (cell.fire { year := 2024, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .largePartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire { year := 2026, month := 11, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .largePartner, fieldwork := false }).2 =
      .undetermined [largeBefore] ∧
    (cell.fire { year := 2026, month := 11, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .largePartner, fieldwork := false }).1 =
      "company-partner" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .largePartner, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .largePartner, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The holders of local development projects, on both sides of each day. -/
theorem local_projects_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      .undetermined [projectBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire { year := 2022, month := 11, day := 10 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      .undetermined [projectBefore] ∧
    (cell.fire { year := 2022, month := 11, day := 10 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    ages (cell.fire { year := 2022, month := 11, day := 11 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2022, month := 11, day := 11 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    ages (cell.fire { year := 2024, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 9, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    ages (cell.fire { year := 2024, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 9, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "private-sector" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The creators in social communication, on both sides of the first day of Decreto-Ley 57/2021. -/
theorem creators_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      .undetermined [creatorBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire { year := 2021, month := 12, day := 9 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      .undetermined [creatorBefore] ∧
    (cell.fire { year := 2021, month := 12, day := 9 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    ages (cell.fire { year := 2021, month := 12, day := 10 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2021, month := 12, day := 10 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    ages (cell.fire { year := 2026, month := 11, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" := by
  and_intros <;> rfl

/-- Those who contract to work abroad, on both sides of each day. -/
theorem work_abroad_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      .undetermined [abroadBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire { year := 2025, month := 12, day := 15 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      .undetermined [abroadBefore] ∧
    (cell.fire { year := 2025, month := 12, day := 15 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    ages (cell.fire { year := 2025, month := 12, day := 16 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2025, month := 12, day := 16 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    ages (cell.fire { year := 2026, month := 11, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" := by
  and_intros <;> rfl

/-- The representatives of foreign commercial offices, born in 1970, on both sides of each day. -/
theorem foreign_offices_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).2 =
      .undetermined [officeBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire { year := 2023, month := 8, day := 16 }
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).2 =
      .undetermined [officeBefore] ∧
    (cell.fire { year := 2023, month := 8, day := 16 }
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    ages (cell.fire { year := 2023, month := 8, day := 17 }
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2023, month := 8, day := 17 }
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    ages (cell.fire { year := 2026, month := 11, day := 24 }
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 24 }
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1970, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" := by
  and_intros <;> rfl

/-- The seafarers, on both sides of the first day of Decreto-Ley 382/2019. -/
theorem seafarers_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      .undetermined [seaBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" ∧
    (cell.fire { year := 2020, month := 7, day := 8 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      .undetermined [seaBefore] ∧
    (cell.fire { year := 2020, month := 7, day := 8 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" ∧
    ages (cell.fire { year := 2020, month := 7, day := 9 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2020, month := 7, day := 9 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The members of the basic units of production, on both sides of each day. -/
theorem basic_units_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      .undetermined [unitBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire { year := 2018, month := 2, day := 5 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      .undetermined [unitBefore] ∧
    (cell.fire { year := 2018, month := 2, day := 5 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    ages (cell.fire { year := 2018, month := 2, day := 6 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2018, month := 2, day := 6 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    ages (cell.fire { year := 2021, month := 4, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2021, month := 4, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    ages (cell.fire { year := 2021, month := 4, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2021, month := 4, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    ages (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "farming-sector" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "farming-sector" := by
  and_intros <;> rfl

/-- The other producers of the farming sector, on both sides of Decreto-Ley 80/2023. -/
theorem farm_producers_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      .undetermined [producerBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      .undetermined [producerBefore] ∧
    (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    ages (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farming-sector" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farming-sector" := by
  and_intros <;> rfl

/-- A file open on 3 December 2024 goes on under the rules it began under. The age is given from
the day on which the three schemes exist, since the standard person has the same in each. -/
theorem farm_files_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      .undetermined [fileScheme] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" ∧
    (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      .undetermined [fileScheme] ∧
    (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" ∧
    (cell.fire { year := 2018, month := 2, day := 5 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      .undetermined [fileScheme] ∧
    (cell.fire { year := 2018, month := 2, day := 5 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" ∧
    ages (cell.fire { year := 2018, month := 2, day := 6 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2018, month := 2, day := 6 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" ∧
    ages (cell.fire { year := 2021, month := 4, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2021, month := 4, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" ∧
    ages (cell.fire { year := 2021, month := 4, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2021, month := 4, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" ∧
    ages (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" ∧
    ages (cell.fire { year := 2026, month := 11, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- A man born in 1955 with a full career has 65 in each scheme. A woman of the same day had 55 in
a cooperative alone. -/
theorem farm_files_men_born_in_1955 :
    ages (cell.fire june2020
      { born := { year := 1955, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    blockersOf (cell.fire june2020
      { born := { year := 1955, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1955, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1955, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] ∧
    ages (cell.fire december2026
      { born := { year := 1955, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1955, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] := by
  and_intros <;> rfl

/-- The last career on which the schemes agree, and the next: 30 and 31 for a woman, 35 and 36 for a
man. -/
theorem farm_files_by_career :
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [] ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [none, none] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, fileScheme] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [none, none] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater, fileScheme] := by
  and_intros <;> rfl

/-- The gradual rise of Decreto-Ley 297/2012 parts the schemes for a woman born before 1960 and a
man born before 1955. -/
theorem farm_files_by_birth :
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1959, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1959, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [] ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [none, none] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, fileScheme] ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] ∧
    ages (cell.fire december2026
      { born := { year := 1959, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1959, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [] ∧
    ages (cell.fire december2026
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [none, none] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, fileScheme] ∧
    ages (cell.fire december2026
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] := by
  and_intros <;> rfl

/-- With a late career the founder who brought land has 60 and 65, and the others the start plus
twenty years. -/
theorem farm_files_with_a_late_career :
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [none, none] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, fileScheme] ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 42
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [none, none] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 42
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, fileScheme] ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [none, none] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, fileScheme] ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 47
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [none, none] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 47
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, fileScheme] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [none, none] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater, fileScheme] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 42
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [none, none] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 42
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater, fileScheme] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [none, none] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater, fileScheme] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 47
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      some [none, none] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 47
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater, fileScheme] := by
  and_intros <;> rfl

/-- A file open on 3 December 2024 of who did not yet have the requirements of some of the rules it
can have been begun under: whether it goes on is left to a person, on both sides of each edge. -/
theorem farm_files_begun_early :
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1963, month := 12, day := 3 }, careerStart := 31
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1963, month := 12, day := 4 }, careerStart := 31
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1962, month := 12, day := 3 }, careerStart := 32
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1962, month := 12, day := 4 }, careerStart := 32
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1962, month := 12, day := 3 }, careerStart := 41
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater, fileScheme] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1962, month := 12, day := 4 }, careerStart := 41
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater, fileScheme, farmLater] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1964, month := 12, day := 3 }, careerStart := 42
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater, fileScheme] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1964, month := 12, day := 4 }, careerStart := 42
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater, fileScheme, farmLater] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1958, month := 12, day := 3 }, careerStart := 36
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, fileScheme] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1958, month := 12, day := 4 }, careerStart := 36
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater, fileScheme] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1957, month := 12, day := 3 }, careerStart := 46
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, fileScheme] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1957, month := 12, day := 4 }, careerStart := 46
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater, fileScheme] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1959, month := 12, day := 3 }, careerStart := 47
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, fileScheme] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1959, month := 12, day := 4 }, careerStart := 47
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater, fileScheme] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1958, month := 12, day := 3 }, careerStart := 46
        work := .normal, standing := .farmFile, fieldwork := true }).2 =
      [fileScheme, farmLater, fileScheme] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1958, month := 12, day := 4 }, careerStart := 46
        work := .normal, standing := .farmFile, fieldwork := true }).2 =
      [fileScheme, farmLater, fileScheme, farmLater] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1957, month := 12, day := 3 }, careerStart := 47
        work := .normal, standing := .farmFile, fieldwork := true }).2 =
      [fileScheme, fileScheme] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1957, month := 12, day := 4 }, careerStart := 47
        work := .normal, standing := .farmFile, fieldwork := true }).2 =
      [fileScheme, farmLater, fileScheme, farmLater] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 56
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, fileScheme, farmLater] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 56
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, fileScheme] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1970, month := 6, day := 1 }, careerStart := 35
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme, farmLater] ∧
    blockersOf (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1970, month := 6, day := 1 }, careerStart := 35
        work := .normal, standing := .farmFile, fieldwork := false }).2 =
      [fileScheme] := by
  and_intros <;> rfl

/-- The same career, from 47, on the last day of each scheme. The founder has an age apart. -/
theorem founder_and_others_with_a_late_career :
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 47
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 47
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 67 }] ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 47
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 67 }] ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 47
        work := .normal, standing := .unitMember, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 67 }] := by
  and_intros <;> rfl

/-- The members of agricultural cooperatives, on both sides of each day. -/
theorem cooperative_by_day :
    ages (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    ages (cell.fire { year := 2009, month := 4, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    (cell.fire { year := 2009, month := 4, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    ages (cell.fire { year := 2012, month := 9, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    (cell.fire { year := 2012, month := 9, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    ages (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    ages (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "farming-sector" ∧
    ages (cell.fire { year := 2026, month := 9, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "farming-sector" ∧
    ages (cell.fire { year := 2026, month := 9, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "farming-sector" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "farming-sector" := by
  and_intros <;> rfl

/-- Who brought land to a cooperative, on both sides of 1 October 2012. -/
theorem founders_by_day :
    ages (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).1 =
      "cooperative-member" ∧
    ages (cell.fire { year := 2012, month := 9, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    (cell.fire { year := 2012, month := 9, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).1 =
      "cooperative-member" ∧
    ages (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).1 =
      "cooperative-member" := by
  and_intros <;> rfl

/-- Who joined a cooperative at a late age without land, on both sides of each day. -/
theorem elders_by_day :
    ages (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    ages (cell.fire { year := 2012, month := 9, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    (cell.fire { year := 2012, month := 9, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    ages (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    ages (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "farming-sector" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "farming-sector" := by
  and_intros <;> rfl

/-- The holders of land for tobacco, coffee or cocoa, on both sides of each day. -/
theorem tobacco_by_day :
    ages (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    ages (cell.fire { year := 2012, month := 9, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    (cell.fire { year := 2012, month := 9, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    ages (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    ages (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    ages (cell.fire { year := 2026, month := 9, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    ages (cell.fire { year := 2026, month := 9, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "farming-sector" := by
  and_intros <;> rfl

/-- The holders of land for other crops, on both sides of each day. -/
theorem land_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      .undetermined [landOthers] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-for-other-crops" ∧
    (cell.fire { year := 2012, month := 9, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      .undetermined [landOthers] ∧
    (cell.fire { year := 2012, month := 9, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-for-other-crops" ∧
    ages (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    ages (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    ages (cell.fire { year := 2026, month := 9, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 9, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    ages (cell.fire { year := 2026, month := 9, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "farming-sector" := by
  and_intros <;> rfl

/-- A career from 32 on land in usufruct: 62 for a woman until 2 December 2024, and 60 after it. -/
theorem land_age_changes_in_2024 :
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 62 }] ∧
    (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    ages (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .landHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "farming-sector" := by
  and_intros <;> rfl

/-- Who brought land to a cooperative needs twenty years of service from 3 December 2024. -/
theorem founders_from_2024 :
    ages (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 44
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 2 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 44
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).1 =
      "cooperative-member" ∧
    ages (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 44
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 64 }] ∧
    (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 44
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).1 =
      "farming-sector" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_march2009_1 :
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_march2009_2 :
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-for-other-crops" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_march2009_3 :
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2009_1 :
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2009_2 :
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-for-other-crops" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2009_3 :
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2010_1 :
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2010_2 :
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "independent-artist" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-for-other-crops" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2010_3 :
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2011_1 :
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2011_2 :
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "independent-artist" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-for-other-crops" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2011_3 :
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_november2012_1 :
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_november2012_2 :
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "independent-artist" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_november2012_3 :
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2013_1 :
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2013_2 :
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "independent-artist" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2013_3 :
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_march2014_1 :
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_march2014_2 :
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_march2014_3 :
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_march2016_1 :
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_march2016_2 :
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_march2016_3 :
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2017_1 :
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2017_2 :
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2017_3 :
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2020_1 :
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2020_2 :
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2020_3 :
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_december2020_1 :
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_december2020_2 :
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_december2020_3 :
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_april2021_1 :
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_april2021_2 :
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_april2021_3 :
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2021_1 :
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2021_2 :
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2021_3 :
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_september2021_1 :
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_september2021_2 :
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "self-employed" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_september2021_3 :
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "non-farm-cooperative" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "company-partner" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_november2021_1 :
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_november2021_2 :
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_november2021_3 :
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2022_1 :
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2022_2 :
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2022_3 :
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2023_1 :
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2023_2 :
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2023_3 :
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2024_1 :
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2024_2 :
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2024_3 :
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "local-project" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_october2024_1 :
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_october2024_2 :
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "land-in-usufruct" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "cooperative-member" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "basic-unit-member" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farm-producer" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_october2024_3 :
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2025_1 :
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2025_2 :
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2025_3 :
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_october2025_1 :
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_october2025_2 :
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_october2025_3 :
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2026_1 :
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2026_2 :
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_june2026_3 :
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_october2026_1 :
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_october2026_2 :
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_october2026_3 :
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_december2026_1 :
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .common, fieldwork := false }).1 =
      "old-age-pension" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .common, fieldwork := false }).1 =
      "late-start" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .common, fieldwork := false }).1 =
      "short-career" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .heavy, standing := .common, fieldwork := false }).1 =
      "category-ii-late-start" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .seafarer, fieldwork := false }).1 =
      "seafarer" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_december2026_2 :
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .landHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .unitMember, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmProducer, fieldwork := false }).1 =
      "farming-sector" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .selfEmployed, fieldwork := false }).1 =
      "private-sector" := by
  and_intros <;> rfl

/-- The branch of each kind of person on this day. -/
theorem branches_december2026_3 :
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativePartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .companyPartner, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .projectHolder, fieldwork := false }).1 =
      "private-sector" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .communicator, fieldwork := false }).1 =
      "communication-creator" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .representative, fieldwork := false }).1 =
      "office-representative" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .contractor, fieldwork := false }).1 =
      "work-abroad" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .farmFile, fieldwork := false }).1 =
      "farm-file" := by
  and_intros <;> rfl

/-- The days of the scheme of creators: a gap before Decreto-Ley 270/2010. -/
theorem artists_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      .undetermined [artistsBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire { year := 2010, month := 2, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      .undetermined [artistsBefore] ∧
    (cell.fire { year := 2010, month := 2, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2010, month := 2, day := 4 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2010, month := 2, day := 4 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2010, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2010, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2013, month := 10, day := 6 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2013, month := 10, day := 6 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2013, month := 10, day := 7 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2013, month := 10, day := 7 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2014, month := 6, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2014, month := 6, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2026, month := 9, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" := by
  and_intros <;> rfl

/-- The days of the creators of plastic and applied arts: Decreto 259/1998 until 3 February 2010,
and then the scheme of all creators. -/
theorem plastic_artists_by_day :
    ages (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).1 =
      "plastic-artist" ∧
    ages (cell.fire { year := 2009, month := 4, day := 23 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    (cell.fire { year := 2009, month := 4, day := 23 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).1 =
      "plastic-artist" ∧
    ages (cell.fire { year := 2009, month := 4, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    (cell.fire { year := 2009, month := 4, day := 24 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).1 =
      "plastic-artist" ∧
    ages (cell.fire { year := 2010, month := 2, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    (cell.fire { year := 2010, month := 2, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).1 =
      "plastic-artist" ∧
    ages (cell.fire { year := 2010, month := 2, day := 4 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2010, month := 2, day := 4 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2010, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2010, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2013, month := 10, day := 6 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2013, month := 10, day := 6 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2013, month := 10, day := 7 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2013, month := 10, day := 7 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2014, month := 6, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2014, month := 6, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).1 =
      "artist-scheme" := by
  and_intros <;> rfl

/-- What stays open under Decreto 259/1998: a woman, a man with a career from 36, and who turned 65
before the scheme was five years old. -/
theorem plastic_artists_left_open :
    blockersOf (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      [plasticExtra] ∧
    blockersOf (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      [plasticExtra] ∧
    blockersOf (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      [plasticExtra, plasticExtra] ∧
    blockersOf (cell.fire june2009
      { born := { year := 1938, month := 12, day := 11 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      [plasticExtra] ∧
    blockersOf (cell.fire june2009
      { born := { year := 1938, month := 12, day := 10 }, careerStart := 22
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      [plasticExtra, plasticYears, plasticExtra, plasticYears] := by
  and_intros <;> rfl

/-- A dancer in the scheme who is a creator of plastic arts too: the pension by seniority from
Decreto-Ley 312/2013, as for the other creators. -/
theorem plastic_artists_with_seniority :
    ages (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .dancer, standing := .plasticArtist, fieldwork := false }).2 =
      some [some { years := 42 }, some { years := 42 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .plasticArtist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- The artists who are neither salaried nor creators: a gap before Decreto-Ley 312/2013. -/
theorem performers_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).2 =
      .undetermined [artistsBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire { year := 2010, month := 2, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).2 =
      .undetermined [artistsBefore] ∧
    (cell.fire { year := 2010, month := 2, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    (cell.fire { year := 2010, month := 2, day := 4 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).2 =
      .undetermined [performersBefore] ∧
    (cell.fire { year := 2010, month := 2, day := 4 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "independent-artist" ∧
    (cell.fire { year := 2013, month := 10, day := 6 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).2 =
      .undetermined [performersBefore] ∧
    (cell.fire { year := 2013, month := 10, day := 6 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "independent-artist" ∧
    ages (cell.fire { year := 2013, month := 10, day := 7 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2013, month := 10, day := 7 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .performer, fieldwork := false }).1 =
      "artist-scheme" := by
  and_intros <;> rfl

/-- A career from 32 as a creator: left open for a woman under Decreto-Ley 270/2010. -/
theorem creators_with_a_late_career_by_day :
    (cell.fire { year := 2010, month := 2, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .artist, fieldwork := false }).2 =
      .undetermined [artistsBefore] ∧
    (cell.fire { year := 2010, month := 2, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" ∧
    ages (cell.fire { year := 2013, month := 10, day := 7 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    (cell.fire { year := 2013, month := 10, day := 7 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .artist, fieldwork := false }).1 =
      "artist-scheme" := by
  and_intros <;> rfl

/-- The days of the pension by years of service of a salaried actor: a gap before Decreto-Ley
270/2010. -/
theorem seniority_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).2 =
      .undetermined [artistsBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    (cell.fire { year := 2010, month := 2, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).2 =
      .undetermined [artistsBefore] ∧
    (cell.fire { year := 2010, month := 2, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    ages (cell.fire { year := 2010, month := 2, day := 4 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2010, month := 2, day := 4 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    ages (cell.fire { year := 2010, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2010, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    ages (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2012, month := 10, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    ages (cell.fire { year := 2013, month := 10, day := 6 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2013, month := 10, day := 6 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    ages (cell.fire { year := 2013, month := 10, day := 7 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2013, month := 10, day := 7 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    ages (cell.fire { year := 2014, month := 6, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2014, month := 6, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    ages (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    ages (cell.fire { year := 2026, month := 9, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .common, fieldwork := false }).1 =
      "artist-seniority" := by
  and_intros <;> rfl

/-- The same for an actor of the special scheme, from the first day of Decreto-Ley 312/2013. -/
theorem seniority_in_the_scheme_by_day :
    ages (cell.fire { year := 2013, month := 10, day := 7 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .artist, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2013, month := 10, day := 7 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .artist, fieldwork := false }).1 =
      "artist-seniority" ∧
    ages (cell.fire { year := 2014, month := 6, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .artist, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2014, month := 6, day := 18 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .artist, fieldwork := false }).1 =
      "artist-seniority" ∧
    ages (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .artist, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2024, month := 12, day := 3 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .artist, fieldwork := false }).1 =
      "artist-seniority" ∧
    ages (cell.fire { year := 2026, month := 9, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .artist, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2026, month := 9, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .artist, fieldwork := false }).1 =
      "artist-seniority" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .artist, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .artist, fieldwork := false }).1 =
      "artist-seniority" := by
  and_intros <;> rfl

/-- A member of a cooperative under Decreto-Ley 217/2001: twenty-five years at 55 and 60, or fifteen
at 60 and 65, or after. -/
theorem cooperative_of_2001_1 :
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 56 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 34
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 59 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 39
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A member of a cooperative under Decreto-Ley 217/2001: twenty-five years at 55 and 60, or fifteen
at 60 and 65, or after. -/
theorem cooperative_of_2001_2 :
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 51
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 60
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] := by
  and_intros <;> rfl

/-- The same for who needs no years of service at 60 and 65. -/
theorem cooperative_of_2001_founders_1 :
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 56 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 34
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 59 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 39
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The same for who needs no years of service at 60 and 65. -/
theorem cooperative_of_2001_founders_2 :
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 51
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 60
        work := .normal, standing := .cooperativeFounder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The same for who needs no years of service at 60 and 65. -/
theorem cooperative_of_2001_elders_1 :
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 56 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 34
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 59 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 39
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The same for who needs no years of service at 60 and 65. -/
theorem cooperative_of_2001_elders_2 :
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 51
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 60
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The ages of Decreto-Ley 217/2001 do not turn on the year of birth. -/
theorem cooperative_of_2001_by_birth :
    ages (cell.fire june2011
      { born := { year := 1943, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2011
      { born := { year := 1943, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2011
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2011
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2011
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2011
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2011
      { born := { year := 1975, month := 1, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2011
      { born := { year := 1975, month := 1, day := 1 }, careerStart := 46
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] := by
  and_intros <;> rfl

/-- Who joined at a late age without land has no years apart from 1 October 2012. -/
theorem cooperative_elders :
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 47
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 67 }] ∧
    ages (cell.fire june2020
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      some [some { years := 65 }, none] := by
  and_intros <;> rfl

/-- Whether the fifteen years still serve from 1 October 2012 is left to a person. -/
theorem fifteen_years_left_open :
    blockersOf (cell.fire november2012
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      [earlierCoopYears] ∧
    blockersOf (cell.fire november2012
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .cooperativeElder, fieldwork := false }).2 =
      [earlierCoopYears] ∧
    blockersOf (cell.fire june2020
      { born := { year := 1943, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .cooperativeMember, fieldwork := false }).2 =
      [earlierCoopYears, earlierCoopYears] := by
  and_intros <;> rfl

/-- A holder of land for tobacco, coffee or cocoa under Decreto-Ley 247/2007: twenty-five years at
55 and 60, or after. -/
theorem tobacco_of_2007_1 :
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 56 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 34
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 59 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 61 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 39
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 64 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] := by
  and_intros <;> rfl

/-- A holder of land for tobacco, coffee or cocoa under Decreto-Ley 247/2007: twenty-five years at
55 and 60, or after. -/
theorem tobacco_of_2007_2 :
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 70 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 71 }, some { years := 71 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 51
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- The three years of contribution cannot be complete before 29 December 2010, nor perhaps
before 29 December 2011: on both sides of each edge. -/
theorem tobacco_of_2007_by_birth_1 :
    ages (cell.fire june2011
      { born := { year := 1955, month := 12, day := 28 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1955, month := 12, day := 29 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1950, month := 12, day := 28 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1950, month := 12, day := 29 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1955, month := 12, day := 28 }, careerStart := 30
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1955, month := 12, day := 29 }, careerStart := 30
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1950, month := 12, day := 28 }, careerStart := 35
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1950, month := 12, day := 29 }, careerStart := 35
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- The three years of contribution cannot be complete before 29 December 2010, nor perhaps
before 29 December 2011: on both sides of each edge. -/
theorem tobacco_of_2007_by_birth_2 :
    ages (cell.fire june2011
      { born := { year := 1954, month := 11, day := 30 }, careerStart := 31
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1954, month := 12, day := 28 }, careerStart := 31
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1954, month := 12, day := 29 }, careerStart := 31
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1949, month := 11, day := 30 }, careerStart := 36
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1949, month := 12, day := 28 }, careerStart := 36
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1949, month := 12, day := 29 }, careerStart := 36
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1945, month := 11, day := 30 }, careerStart := 40
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1945, month := 12, day := 28 }, careerStart := 40
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- The three years of contribution cannot be complete before 29 December 2010, nor perhaps
before 29 December 2011: on both sides of each edge. -/
theorem tobacco_of_2007_by_birth_3 :
    ages (cell.fire june2011
      { born := { year := 1945, month := 12, day := 29 }, careerStart := 40
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 31
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1950, month := 1, day := 1 }, careerStart := 36
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 31
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 36
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1956, month := 12, day := 28 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1956, month := 12, day := 29 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2011
      { born := { year := 1951, month := 12, day := 28 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- The three years of contribution cannot be complete before 29 December 2010, nor perhaps
before 29 December 2011: on both sides of each edge. -/
theorem tobacco_of_2007_by_birth_4 :
    ages (cell.fire june2011
      { born := { year := 1951, month := 12, day := 29 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1956, month := 12, day := 28 }, careerStart := 30
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1956, month := 12, day := 29 }, careerStart := 30
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2011
      { born := { year := 1951, month := 12, day := 28 }, careerStart := 35
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1951, month := 12, day := 29 }, careerStart := 35
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire june2011
      { born := { year := 1955, month := 11, day := 30 }, careerStart := 31
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1955, month := 12, day := 28 }, careerStart := 31
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2011
      { born := { year := 1955, month := 12, day := 29 }, careerStart := 31
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 56 }] := by
  and_intros <;> rfl

/-- The three years of contribution cannot be complete before 29 December 2010, nor perhaps
before 29 December 2011: on both sides of each edge. -/
theorem tobacco_of_2007_by_birth_5 :
    ages (cell.fire june2011
      { born := { year := 1950, month := 11, day := 30 }, careerStart := 36
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1950, month := 12, day := 28 }, careerStart := 36
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1950, month := 12, day := 29 }, careerStart := 36
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 61 }] ∧
    ages (cell.fire june2011
      { born := { year := 1946, month := 11, day := 30 }, careerStart := 40
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1946, month := 12, day := 28 }, careerStart := 40
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2011
      { born := { year := 1946, month := 12, day := 29 }, careerStart := 40
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire june2011
      { born := { year := 1956, month := 1, day := 1 }, careerStart := 31
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 56 }] ∧
    ages (cell.fire june2011
      { born := { year := 1951, month := 1, day := 1 }, careerStart := 36
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 61 }] := by
  and_intros <;> rfl

/-- What the answer waits for where the three years come last. -/
theorem tobacco_of_2007_waits :
    blockersOf (cell.fire march2009
      { born := { year := 1950, month := 12, day := 28 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      [landYears, landYears] ∧
    blockersOf (cell.fire june2011
      { born := { year := 1955, month := 12, day := 28 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      [landYears] := by
  and_intros <;> rfl

/-- Whether who already held land could join before 29 December 2008 is left to a person. -/
theorem tobacco_of_2007_from_the_first_year :
    blockersOf (cell.fire june2011
      { born := { year := 1955, month := 12, day := 29 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      [landFirstYear] ∧
    blockersOf (cell.fire june2011
      { born := { year := 1956, month := 12, day := 28 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      [landFirstYear] ∧
    blockersOf (cell.fire june2011
      { born := { year := 1956, month := 12, day := 29 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      [] ∧
    blockersOf (cell.fire june2011
      { born := { year := 1950, month := 12, day := 29 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      [landFirstYear, landYears] ∧
    blockersOf (cell.fire june2011
      { born := { year := 1951, month := 12, day := 28 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      [landFirstYear, landYears] ∧
    blockersOf (cell.fire june2011
      { born := { year := 1951, month := 12, day := 29 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      [landYears] ∧
    blockersOf (cell.fire march2009
      { born := { year := 1955, month := 12, day := 28 }, careerStart := 31
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      [landFirstYear] ∧
    blockersOf (cell.fire march2009
      { born := { year := 1955, month := 12, day := 29 }, careerStart := 31
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      [] := by
  and_intros <;> rfl

/-- The same holder under Decreto-Ley 298/2012. -/
theorem tobacco_from_2012 :
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 32
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 62 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 37
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 62 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 42
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 62 }] ∧
    ages (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 43
        work := .normal, standing := .tobaccoHolder, fieldwork := false }).2 =
      some [some { years := 67 }, some { years := 63 }] := by
  and_intros <;> rfl

/-- A creator under Decreto-Ley 270/2010: thirty years at 60 and 65; a later career
is left open. -/
theorem creators_of_2010 :
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .artist, fieldwork := false }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- What a later career waits for. -/
theorem creators_of_2010_left_open :
    blockersOf (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .artist, fieldwork := false }).2 =
      [creatorsLate] ∧
    blockersOf (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .artist, fieldwork := false }).2 =
      [creatorsLate, creatorsLate] ∧
    blockersOf (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .actor, standing := .artist, fieldwork := false }).2 =
      [] := by
  and_intros <;> rfl

/-- A salaried artist with a pension after fifteen years under Decreto-Ley 270/2010. -/
theorem seniority_of_2010_after_fifteen_years :
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 33 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 44
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 59 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 49
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [some { years := 69 }, some { years := 64 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 50
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [some { years := 70 }, some { years := 65 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 61 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 44
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [none, some { years := 59 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .figurant, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A salaried artist with a pension after twenty years under Decreto-Ley 270/2010. -/
theorem seniority_of_2010_after_twenty_years :
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 38 }, some { years := 38 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 39
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 44
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 64 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire june2010
      { born := { year := 1954, month := 6, day := 1 }, careerStart := 35
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 55 }, some { years := 55 }] ∧
    ages (cell.fire june2010
      { born := { year := 1954, month := 6, day := 1 }, careerStart := 36
        work := .dancer, standing := .common, fieldwork := false }).2 =
      some [some { years := 56 }, some { years := 56 }] := by
  and_intros <;> rfl

/-- A salaried artist with a pension after twenty-five years under Decreto-Ley 270/2010. -/
theorem seniority_of_2010_after_twenty_five_years :
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 43 }, some { years := 43 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 34
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 39
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire june2010
      { born := { year := 1954, month := 6, day := 1 }, careerStart := 30
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 55 }, some { years := 55 }] ∧
    ages (cell.fire june2010
      { born := { year := 1954, month := 6, day := 1 }, careerStart := 31
        work := .vocalist, standing := .common, fieldwork := false }).2 =
      some [some { years := 56 }, some { years := 56 }] := by
  and_intros <;> rfl

/-- A salaried artist with a pension after thirty years under Decreto-Ley 270/2010. -/
theorem seniority_of_2010_after_thirty_years :
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 48 }, some { years := 48 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 29
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 34
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire june2010
      { born := { year := 1954, month := 6, day := 1 }, careerStart := 25
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 55 }, some { years := 55 }] ∧
    ages (cell.fire june2010
      { born := { year := 1954, month := 6, day := 1 }, careerStart := 26
        work := .actor, standing := .common, fieldwork := false }).2 =
      some [some { years := 56 }, some { years := 55, months := 6 }] := by
  and_intros <;> rfl

/-- Whether a man is a figurante is left to a person under Decreto-Ley 270/2010 too. -/
theorem seniority_of_2010_left_open :
    blockersOf (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .figurant, standing := .common, fieldwork := false }).2 =
      [figurantMan2010] ∧
    blockersOf (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .dancer, standing := .common, fieldwork := false }).2 =
      [] := by
  and_intros <;> rfl

/-- A special scheme waits for its own legislation, in each version. -/
theorem special_scheme_is_undetermined :
    cell.fire march2009 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2009 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2010 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2011 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire november2012 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2013 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire march2014 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire march2016 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2017 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2020 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire december2020 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire april2021 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2021 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire september2021 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire november2021 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2022 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2023 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2024 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire october2024 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2025 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire october2025 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2026 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire october2026 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire december2026 scheme =
      ("special-scheme", .undetermined [ownSchemes]) := by
  and_intros <;> rfl

/-- The insurance of professionals waits for its laws, in each version. -/
theorem insured_professional_is_undetermined :
    cell.fire march2009 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire june2009 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire june2010 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire june2011 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire november2012 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire june2013 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire march2014 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire march2016 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire june2017 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire june2020 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire december2020 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire april2021 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire june2021 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire september2021 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire november2021 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire june2022 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire june2023 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire june2024 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire october2024 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire june2025 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire october2025 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire june2026 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire october2026 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire december2026 insuredPerson =
      ("insured-professional", .undetermined [insurance]) := by
  and_intros <;> rfl

/-- A file open in January 2009 of a person born in June 1948 with a career from 22: the ages of the
earlier law, in each version. -/
theorem pending_file_in_each_version :
    ages (cell.fire march2009
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2009
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2010
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2011
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire november2012
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2013
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire march2014
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire march2016
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2017
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2020
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire december2020
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire april2021
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2021
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire september2021
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire november2021
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2022
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2023
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2024
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire october2024
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2025
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire october2025
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2026
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire october2026
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire december2026
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    (cell.fire december2026
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).1 = "pending-file" := by
  and_intros <;> rfl

/-- The same in Category I on both sides of each edge: the requirements of Ley 24/1979 met on 22
January 2009, or not. -/
theorem pending_file_by_birth :
    ages (cell.fire june2009
      { born := { year := 1954, month := 1, day := 22 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, some { years := 55 }] ∧
    ages (cell.fire june2009
      { born := { year := 1954, month := 1, day := 23 }, careerStart := 22
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2009
      { born := { year := 1949, month := 1, day := 22 }, careerStart := 30
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire june2009
      { born := { year := 1949, month := 1, day := 23 }, careerStart := 35
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire june2009
      { born := { year := 1953, month := 1, day := 22 }, careerStart := 31
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, some { years := 56 }] ∧
    ages (cell.fire june2009
      { born := { year := 1953, month := 1, day := 23 }, careerStart := 31
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2009
      { born := { year := 1950, month := 1, day := 22 }, careerStart := 34
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, some { years := 59 }] ∧
    ages (cell.fire june2009
      { born := { year := 1950, month := 1, day := 23 }, careerStart := 34
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2009
      { born := { year := 1949, month := 1, day := 22 }, careerStart := 41
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2009
      { born := { year := 1949, month := 1, day := 23 }, careerStart := 41
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2009
      { born := { year := 1948, month := 1, day := 22 }, careerStart := 46
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2009
      { born := { year := 1948, month := 1, day := 23 }, careerStart := 46
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2009
      { born := { year := 1948, month := 1, day := 22 }, careerStart := 36
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 60 }] ∧
    ages (cell.fire june2009
      { born := { year := 1948, month := 1, day := 23 }, careerStart := 36
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire june2009
      { born := { year := 1945, month := 1, day := 22 }, careerStart := 39
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire june2009
      { born := { year := 1944, month := 1, day := 22 }, careerStart := 50
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire june2009
      { born := { year := 1943, month := 1, day := 22 }, careerStart := 51
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire june2009
      { born := { year := 1943, month := 1, day := 23 }, careerStart := 51
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2009
      { born := { year := 1934, month := 1, day := 22 }, careerStart := 60
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] := by
  and_intros <;> rfl

/-- The same in Category II, five years earlier. -/
theorem pending_file_in_heavy_work :
    ages (cell.fire march2009
      { born := { year := 1959, month := 1, day := 22 }, careerStart := 22
        work := .heavy, standing := .pendingFile, fieldwork := false }).2 =
      some [none, some { years := 50 }] ∧
    ages (cell.fire march2009
      { born := { year := 1959, month := 1, day := 23 }, careerStart := 22
        work := .heavy, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1959, month := 1, day := 22 }, careerStart := 25
        work := .heavy, standing := .pendingFile, fieldwork := false }).2 =
      some [none, some { years := 50 }] ∧
    ages (cell.fire march2009
      { born := { year := 1958, month := 1, day := 22 }, careerStart := 26
        work := .heavy, standing := .pendingFile, fieldwork := false }).2 =
      some [none, some { years := 51 }] ∧
    ages (cell.fire march2009
      { born := { year := 1958, month := 1, day := 23 }, careerStart := 26
        work := .heavy, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1954, month := 1, day := 22 }, careerStart := 30
        work := .heavy, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 55 }, some { years := 55 }] ∧
    ages (cell.fire march2009
      { born := { year := 1954, month := 1, day := 23 }, careerStart := 30
        work := .heavy, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1953, month := 1, day := 22 }, careerStart := 31
        work := .heavy, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 56 }, some { years := 56 }] ∧
    ages (cell.fire march2009
      { born := { year := 1953, month := 1, day := 23 }, careerStart := 31
        work := .heavy, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1945, month := 1, day := 22 }, careerStart := 39
        work := .heavy, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .heavy, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- A late career with a file, where article 29 has the years complete by 60 or 65, or asks fifteen:
open before the regulation, and then the same age on both readings. -/
theorem pending_file_with_a_row :
    ages (cell.fire march2009
      { born := { year := 1949, month := 12, day := 31 }, careerStart := 41
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire march2009
      { born := { year := 1950, month := 6, day := 1 }, careerStart := 44
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire march2009
      { born := { year := 1950, month := 6, day := 1 }, careerStart := 45
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire march2009
      { born := { year := 1953, month := 6, day := 1 }, careerStart := 41
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire march2009
      { born := { year := 1953, month := 6, day := 1 }, careerStart := 42
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire march2009
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 41
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire march2009
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 47
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1949, month := 6, day := 1 }, careerStart := 46
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1944, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, some { years := 61 }] ∧
    ages (cell.fire march2009
      { born := { year := 1945, month := 1, day := 1 }, careerStart := 46
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, some { years := 61 }] ∧
    ages (cell.fire march2009
      { born := { year := 1944, month := 6, day := 1 }, careerStart := 51
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1943, month := 12, day := 31 }, careerStart := 51
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2009
      { born := { year := 1949, month := 12, day := 31 }, careerStart := 41
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2009
      { born := { year := 1950, month := 6, day := 1 }, careerStart := 44
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2009
      { born := { year := 1950, month := 6, day := 1 }, careerStart := 45
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2009
      { born := { year := 1953, month := 6, day := 1 }, careerStart := 41
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire june2009
      { born := { year := 1953, month := 6, day := 1 }, careerStart := 42
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2009
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 41
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2009
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 47
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire june2009
      { born := { year := 1949, month := 6, day := 1 }, careerStart := 46
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, some { years := 61 }] ∧
    ages (cell.fire june2009
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire june2009
      { born := { year := 1944, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2009
      { born := { year := 1945, month := 1, day := 1 }, careerStart := 46
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire june2009
      { born := { year := 1944, month := 6, day := 1 }, careerStart := 51
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 66 }, none] ∧
    ages (cell.fire june2009
      { born := { year := 1943, month := 12, day := 31 }, careerStart := 51
        work := .normal, standing := .pendingFile, fieldwork := false }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1949, month := 12, day := 31 }, careerStart := 41
        work := .heavy, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1953, month := 6, day := 1 }, careerStart := 42
        work := .heavy, standing := .pendingFile, fieldwork := false }).2 =
      some [some { years := 65 }, none] := by
  and_intros <;> rfl

/-- What stays open in such a file: who had not yet met the requirements, and the artists. The
regulation of the earlier law, which is not held, could settle whether the file goes on. -/
theorem pending_file_left_open :
    blockersOf (cell.fire march2009 openFile2009).2 =
      [openLater, openRules, openLater, openRules] ∧
    blockersOf (cell.fire december2026 openFile2009).2 =
      [openLater, openRules, openLater, openRules] ∧
    (cell.fire june2009
      { born := { year := 1948, month := 6, day := 1 }, careerStart := 22
        work := .actor, standing := .pendingFile, fieldwork := false }).2 =
      .undetermined [artistsBefore, openRules] := by
  and_intros <;> rfl

/-- Whether a foreigner in a mission is protected is left to a person, in each version. -/
theorem foreigner_in_mission_is_undetermined :
    cell.fire march2009 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2009 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2010 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2011 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire november2012 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2013 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire march2014 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire march2016 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2017 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2020 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire december2020 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire april2021 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2021 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire september2021 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire november2021 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2022 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2023 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2024 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire october2024 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2025 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire october2025 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2026 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire october2026 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire december2026 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) := by
  and_intros <;> rfl

/-- A foreigner who is not a permanent resident, on both sides of the days of Ley 116/2013. -/
theorem not_permanent_resident_under_ley_116 :
    (cell.fire { year := 2014, month := 6, day := 17 } foreignWorker).1 =
      "old-age-pension" ∧
    (cell.fire { year := 2014, month := 6, day := 18 } foreignWorker).1 =
      "not-permanent-resident" ∧
    (cell.fire { year := 2026, month := 9, day := 24 } foreignWorker).1 =
      "not-permanent-resident" ∧
    (cell.fire { year := 2026, month := 9, day := 25 } foreignWorker).1 =
      "old-age-pension" ∧
    (cell.fire june2020 foreignWorker).2 = .undetermined [residence] ∧
    ages (cell.fire october2026 foreignWorker).2 =
      some [some { years := 65 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Under Ley 116/2013, whether such a foreigner is protected comes before the age. -/
theorem not_permanent_resident_prevails :
    cell.fire june2020 foreign31 =
      ("not-permanent-resident", .undetermined [residence]) ∧
    cell.fire june2020 foreign41 =
      ("not-permanent-resident", .undetermined [residence]) ∧
    cell.fire june2020 foreignHeavy =
      ("not-permanent-resident", .undetermined [residence]) ∧
    cell.fire june2020 foreignHeavy26 =
      ("not-permanent-resident", .undetermined [residence]) ∧
    cell.fire june2020 foreignActor =
      ("not-permanent-resident", .undetermined [residence]) := by
  and_intros <;> rfl

/-- Outside the days of Ley 116/2013, such a foreigner has the branch of the career or the work. -/
theorem not_permanent_resident_with_another_branch :
    (cell.fire october2026 foreign31).1 = "late-start" ∧
    (cell.fire october2026 foreign41).1 = "short-career" ∧
    (cell.fire october2026 foreignHeavy).1 = "category-ii" ∧
    (cell.fire october2026 foreignHeavy26).1 = "category-ii-late-start" ∧
    (cell.fire october2026 foreignActor).1 = "artist-seniority" ∧
    (cell.fire march2009 foreign31).1 = "late-start" ∧
    (cell.fire march2009 foreign41).1 = "short-career" ∧
    (cell.fire march2009 foreignHeavy).1 = "category-ii" ∧
    (cell.fire march2009 foreignHeavy26).1 = "category-ii-late-start" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_march2009 :
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_june2009 :
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire june2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_june2010 :
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire june2010
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_june2011 :
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire june2011
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_november2012 :
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire november2012
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_june2013 :
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire june2013
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_march2014 :
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire march2014
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_march2016 :
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire march2016
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_june2017 :
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire june2017
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_june2020 :
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire june2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_december2020 :
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire december2020
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_april2021 :
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire april2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_june2021 :
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire june2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_september2021 :
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior-discharged" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior-with-civilian-years" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire september2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_november2021 :
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior-discharged" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior-with-civilian-years" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire november2021
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_june2022 :
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior-discharged" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior-with-civilian-years" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire june2022
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_june2023 :
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior-discharged" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior-with-civilian-years" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire june2023
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_june2024 :
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior-discharged" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior-with-civilian-years" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire june2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_october2024 :
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior-discharged" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior-with-civilian-years" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire october2024
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_june2025 :
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior-discharged" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior-with-civilian-years" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire june2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_october2025 :
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior-discharged" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior-with-civilian-years" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire october2025
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_june2026 :
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior-discharged" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior-with-civilian-years" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire june2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_october2026 :
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior-discharged" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior-with-civilian-years" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire october2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- The branch of the military, the Interior, athletes and old combatants on this day. -/
theorem service_branches_december2026 :
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior-discharged" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior-with-civilian-years" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false }).1 =
      "war-combatant" := by
  and_intros <;> rfl

/-- A career from 22, on both sides of the days of Decretos-Leyes 344/2016 and 105/2025. -/
theorem military_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).2 =
      .undetermined [militaryBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    (cell.fire { year := 2017, month := 1, day := 16 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).2 =
      .undetermined [militaryBefore] ∧
    (cell.fire { year := 2017, month := 1, day := 16 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    ages (cell.fire { year := 2017, month := 1, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 46, months := 6 }, some { years := 46, months := 6 }] ∧
    (cell.fire { year := 2017, month := 1, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    ages (cell.fire { year := 2025, month := 7, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 46, months := 6 }, some { years := 46, months := 6 }] ∧
    (cell.fire { year := 2025, month := 7, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    ages (cell.fire { year := 2025, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 46, months := 6 }, some { years := 46, months := 6 }] ∧
    (cell.fire { year := 2025, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 46, months := 6 }, some { years := 46, months := 6 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .military, fieldwork := false }).1 =
      "military" := by
  and_intros <;> rfl

/-- A career from 22, on both sides of the days of Decretos-Leyes 344/2016 and 105/2025. -/
theorem military_discharged_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      .undetermined [militaryBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military" ∧
    (cell.fire { year := 2017, month := 1, day := 16 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      .undetermined [militaryBefore] ∧
    (cell.fire { year := 2017, month := 1, day := 16 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military" ∧
    ages (cell.fire { year := 2017, month := 1, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 41, months := 6 }, some { years := 41, months := 6 }] ∧
    (cell.fire { year := 2017, month := 1, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    ages (cell.fire { year := 2025, month := 7, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 41, months := 6 }, some { years := 41, months := 6 }] ∧
    (cell.fire { year := 2025, month := 7, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    ages (cell.fire { year := 2025, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 41, months := 6 }, some { years := 41, months := 6 }] ∧
    (cell.fire { year := 2025, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 41, months := 6 }, some { years := 41, months := 6 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryDischarged, fieldwork := false }).1 =
      "military-discharged" := by
  and_intros <;> rfl

/-- A career from 22, on both sides of the days of Decretos-Leyes 344/2016 and 105/2025. -/
theorem military_pilot_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      .undetermined [militaryBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military" ∧
    (cell.fire { year := 2017, month := 1, day := 16 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      .undetermined [militaryBefore] ∧
    (cell.fire { year := 2017, month := 1, day := 16 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military" ∧
    ages (cell.fire { year := 2017, month := 1, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 41, months := 6 }, some { years := 41, months := 6 }] ∧
    (cell.fire { year := 2017, month := 1, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    ages (cell.fire { year := 2025, month := 7, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 41, months := 6 }, some { years := 41, months := 6 }] ∧
    (cell.fire { year := 2025, month := 7, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    ages (cell.fire { year := 2025, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 41, months := 6 }, some { years := 41, months := 6 }] ∧
    (cell.fire { year := 2025, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 41, months := 6 }, some { years := 41, months := 6 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).1 =
      "military-pilot" := by
  and_intros <;> rfl

/-- A career from 22, on both sides of the days of Decretos-Leyes 344/2016 and 105/2025. -/
theorem military_with_civilian_years_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      .undetermined [militaryBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military" ∧
    (cell.fire { year := 2017, month := 1, day := 16 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      .undetermined [militaryBefore] ∧
    (cell.fire { year := 2017, month := 1, day := 16 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military" ∧
    ages (cell.fire { year := 2017, month := 1, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 51, months := 6 }, some { years := 51, months := 6 }] ∧
    (cell.fire { year := 2017, month := 1, day := 17 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    ages (cell.fire { year := 2025, month := 7, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 51, months := 6 }, some { years := 51, months := 6 }] ∧
    (cell.fire { year := 2025, month := 7, day := 30 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    ages (cell.fire { year := 2025, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 51, months := 6 }, some { years := 51, months := 6 }] ∧
    (cell.fire { year := 2025, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 51, months := 6 }, some { years := 51, months := 6 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryCombined, fieldwork := false }).1 =
      "military-with-civilian-years" := by
  and_intros <;> rfl

/-- A career from 22, on both sides of the first day of Decreto-Ley 40/2021. -/
theorem interior_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).2 =
      .undetermined [interiorBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire { year := 2021, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).2 =
      .undetermined [interiorBefore] ∧
    (cell.fire { year := 2021, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    ages (cell.fire { year := 2021, month := 8, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).2 =
      some [some { years := 46, months := 6 }, some { years := 46, months := 6 }] ∧
    (cell.fire { year := 2021, month := 8, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).2 =
      some [some { years := 46, months := 6 }, some { years := 46, months := 6 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interior, fieldwork := false }).1 =
      "interior" := by
  and_intros <;> rfl

/-- A career from 22, on both sides of the first day of Decreto-Ley 40/2021. -/
theorem interior_discharged_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      .undetermined [interiorBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire { year := 2021, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      .undetermined [interiorBefore] ∧
    (cell.fire { year := 2021, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior" ∧
    ages (cell.fire { year := 2021, month := 8, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      some [some { years := 45 }, some { years := 45 }] ∧
    (cell.fire { year := 2021, month := 8, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior-discharged" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      some [some { years := 45 }, some { years := 45 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorDischarged, fieldwork := false }).1 =
      "interior-discharged" := by
  and_intros <;> rfl

/-- A career from 22, on both sides of the first day of Decreto-Ley 40/2021. -/
theorem interior_with_civilian_years_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      .undetermined [interiorBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    (cell.fire { year := 2021, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      .undetermined [interiorBefore] ∧
    (cell.fire { year := 2021, month := 7, day := 31 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior" ∧
    ages (cell.fire { year := 2021, month := 8, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [some { years := 51, months := 6 }, some { years := 51, months := 6 }] ∧
    (cell.fire { year := 2021, month := 8, day := 1 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior-with-civilian-years" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [some { years := 51, months := 6 }, some { years := 51, months := 6 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .interiorCombined, fieldwork := false }).1 =
      "interior-with-civilian-years" := by
  and_intros <;> rfl

/-- A career from 22, on both sides of the first day of Decreto-Ley 27/2020. -/
theorem athletes_by_day :
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      .undetermined [athletesBefore] ∧
    (cell.fire { year := 2009, month := 1, day := 22 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    (cell.fire { year := 2021, month := 3, day := 9 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      .undetermined [athletesBefore] ∧
    (cell.fire { year := 2021, month := 3, day := 9 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    ages (cell.fire { year := 2021, month := 3, day := 10 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2021, month := 3, day := 10 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" ∧
    ages (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 52 }, some { years := 52 }] ∧
    (cell.fire { year := 2026, month := 11, day := 25 }
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .athlete, fieldwork := false }).1 =
      "athlete" := by
  and_intros <;> rfl

/-- The combatants of the war and of the underground wait for the Decreto-Ley 91 of 1985. -/
theorem war_combatants_are_undetermined :
    cell.fire march2009
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire june2009
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire june2010
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire june2011
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire november2012
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire june2013
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire march2014
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire march2016
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire june2017
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire june2020
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire december2020
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire april2021
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire june2021
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire september2021
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire november2021
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire june2022
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire june2023
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire june2024
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire october2024
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire june2025
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire october2025
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire june2026
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire october2026
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) ∧
    cell.fire december2026
      { born := { year := 1938, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .warCombatant, fieldwork := false } =
      ("war-combatant", .undetermined [veteranLaw]) := by
  and_intros <;> rfl

/-- The ages by the start of the career, on both sides of each edge. -/
theorem military_by_career_1 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 1
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 25, months := 6 }, some { years := 25, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 59, months := 6 }, some { years := 59, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 64, months := 6 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 42
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 62 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 75 }, some { years := 75 }] := by
  and_intros <;> rfl

/-- The ages by the start of the career, on both sides of each edge. -/
theorem military_by_career_2 :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- Where the pension by age of the general law may come first, on both sides of each edge. -/
theorem military_by_birth :
    ages (cell.fire october2025
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 41
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire october2025
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 41
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire october2025
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire october2025
      { born := { year := 1949, month := 1, day := 1 }, careerStart := 46
        work := .normal, standing := .military, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 61 }] := by
  and_intros <;> rfl

/-- The ages by the start of the career, on both sides of each edge. -/
theorem military_discharged_by_career :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 15
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 39, months := 6 }, some { years := 39, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 16
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 40 }, some { years := 40 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 20
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 40 }, some { years := 40 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 21
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 40, months := 6 }, some { years := 40, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 60, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 65, months := 6 }, some { years := 65, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 74, months := 6 }, some { years := 74, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [none, none] := by
  and_intros <;> rfl

/-- Where the pension by age of the general law may come first, on both sides of each edge. -/
theorem military_discharged_by_birth :
    ages (cell.fire october2025
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 41
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 60 }] ∧
    ages (cell.fire october2025
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 41
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 60, months := 6 }] ∧
    ages (cell.fire october2025
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire october2025
      { born := { year := 1949, month := 1, day := 1 }, careerStart := 46
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      some [some { years := 65, months := 6 }, some { years := 61 }] := by
  and_intros <;> rfl

/-- The ages by the start of the career, on both sides of each edge. -/
theorem military_pilot_by_career :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 6
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 25, months := 6 }, some { years := 25, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 37, months := 6 }, some { years := 37, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 22
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 41, months := 6 }, some { years := 41, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 60, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 65, months := 6 }, some { years := 65, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 74, months := 6 }, some { years := 74, months := 6 }] := by
  and_intros <;> rfl

/-- Where the pension by age of the general law may come first, on both sides of each edge. -/
theorem military_pilot_by_birth :
    ages (cell.fire october2025
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 41
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 60 }] ∧
    ages (cell.fire october2025
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 41
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 60, months := 6 }] ∧
    ages (cell.fire october2025
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire october2025
      { born := { year := 1949, month := 1, day := 1 }, careerStart := 46
        work := .normal, standing := .militaryPilot, fieldwork := false }).2 =
      some [some { years := 65, months := 6 }, some { years := 61 }] := by
  and_intros <;> rfl

/-- The ages by the start of the career, on both sides of each edge. -/
theorem military_with_civilian_years_by_career :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 47, months := 6 }, some { years := 47, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 59, months := 6 }, some { years := 59, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 64, months := 6 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] := by
  and_intros <;> rfl

/-- Where the pension by age of the general law may come first, on both sides of each edge. -/
theorem military_with_civilian_years_by_birth_1 :
    ages (cell.fire october2025
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 26
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 55, months := 6 }, some { years := 55, months := 6 }] ∧
    ages (cell.fire october2025
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 26
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 55, months := 6 }, some { years := 55, months := 6 }] ∧
    ages (cell.fire october2025
      { born := { year := 1956, month := 12, day := 31 }, careerStart := 27
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 56, months := 6 }, some { years := 56, months := 6 }] ∧
    ages (cell.fire october2025
      { born := { year := 1957, month := 1, day := 1 }, careerStart := 27
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 56, months := 6 }, some { years := 56, months := 6 }] ∧
    ages (cell.fire october2025
      { born := { year := 1959, month := 12, day := 31 }, careerStart := 30
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 59, months := 6 }, some { years := 59 }] ∧
    ages (cell.fire october2025
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 30
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 59, months := 6 }, some { years := 59, months := 6 }] ∧
    ages (cell.fire october2025
      { born := { year := 1949, month := 12, day := 31 }, careerStart := 31
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 56 }] ∧
    ages (cell.fire october2025
      { born := { year := 1950, month := 1, day := 1 }, careerStart := 31
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 56 }] := by
  and_intros <;> rfl

/-- Where the pension by age of the general law may come first, on both sides of each edge. -/
theorem military_with_civilian_years_by_birth_2 :
    ages (cell.fire october2025
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 35
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire october2025
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 35
        work := .normal, standing := .militaryCombined, fieldwork := false }).2 =
      some [some { years := 64, months := 6 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- The ages by the start of the career, on both sides of each edge. -/
theorem interior_by_career :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .normal, standing := .interior, fieldwork := false }).2 =
      some [some { years := 42, months := 6 }, some { years := 42, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .interior, fieldwork := false }).2 =
      some [some { years := 59, months := 6 }, some { years := 59, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 36
        work := .normal, standing := .interior, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .interior, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- Where the pension by age of the general law may come first, on both sides of each edge. -/
theorem interior_by_birth :
    ages (cell.fire october2025
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 41
        work := .normal, standing := .interior, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire october2025
      { born := { year := 1949, month := 1, day := 1 }, careerStart := 41
        work := .normal, standing := .interior, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire october2025
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .interior, fieldwork := false }).2 =
      some [some { years := 65 }, none] := by
  and_intros <;> rfl

/-- The ages by the start of the career, on both sides of each edge. -/
theorem interior_discharged_by_career :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 20
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      some [some { years := 44, months := 6 }, some { years := 44, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 21
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      some [some { years := 45 }, some { years := 45 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 25
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      some [some { years := 45 }, some { years := 45 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 26
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      some [some { years := 45, months := 6 }, some { years := 45, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 60, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      some [some { years := 65, months := 6 }, some { years := 65, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 55
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      some [some { years := 74, months := 6 }, some { years := 74, months := 6 }] := by
  and_intros <;> rfl

/-- Where the pension by age of the general law may come first, on both sides of each edge. -/
theorem interior_discharged_by_birth :
    ages (cell.fire october2025
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 41
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 60 }] ∧
    ages (cell.fire october2025
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 41
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      some [some { years := 60, months := 6 }, some { years := 60, months := 6 }] ∧
    ages (cell.fire october2025
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      some [some { years := 65 }, none] ∧
    ages (cell.fire october2025
      { born := { year := 1949, month := 1, day := 1 }, careerStart := 46
        work := .normal, standing := .interiorDischarged, fieldwork := false }).2 =
      some [some { years := 65, months := 6 }, some { years := 61 }] := by
  and_intros <;> rfl

/-- The ages by the start of the career, on both sides of each edge. -/
theorem interior_with_civilian_years_by_career :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [some { years := 47, months := 6 }, some { years := 47, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [some { years := 59, months := 6 }, some { years := 59, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [none, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 45
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 65 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] := by
  and_intros <;> rfl

/-- Where the pension by age of the general law may come first, on both sides of each edge. -/
theorem interior_with_civilian_years_by_birth :
    ages (cell.fire october2025
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 26
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [some { years := 55, months := 6 }, some { years := 55, months := 6 }] ∧
    ages (cell.fire october2025
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 26
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [some { years := 55, months := 6 }, some { years := 55, months := 6 }] ∧
    ages (cell.fire october2025
      { born := { year := 1959, month := 12, day := 31 }, careerStart := 30
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [some { years := 59, months := 6 }, some { years := 59 }] ∧
    ages (cell.fire october2025
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 30
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [some { years := 59, months := 6 }, some { years := 59, months := 6 }] ∧
    ages (cell.fire october2025
      { born := { year := 1949, month := 1, day := 22 }, careerStart := 31
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 56 }] ∧
    ages (cell.fire october2025
      { born := { year := 1949, month := 1, day := 23 }, careerStart := 31
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      some [none, some { years := 56 }] := by
  and_intros <;> rfl

/-- The ages by the start of the career, on both sides of each edge. -/
theorem athlete_by_career :
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 18
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 48 }, some { years := 48 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 29
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 60 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 34
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 35
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 65 }, some { years := 61 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 46
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 66 }, some { years := 66 }] := by
  and_intros <;> rfl

/-- Where the pension by age of the general law may come first, on both sides of each edge. -/
theorem athlete_by_birth_1 :
    ages (cell.fire october2025
      { born := { year := 1955, month := 12, day := 31 }, careerStart := 26
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 56 }, some { years := 56 }] ∧
    ages (cell.fire october2025
      { born := { year := 1956, month := 1, day := 1 }, careerStart := 26
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 56 }, some { years := 56 }] ∧
    ages (cell.fire october2025
      { born := { year := 1957, month := 12, day := 31 }, careerStart := 27
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 57 }, some { years := 57 }] ∧
    ages (cell.fire october2025
      { born := { year := 1958, month := 1, day := 1 }, careerStart := 27
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 57 }, some { years := 57 }] ∧
    ages (cell.fire october2025
      { born := { year := 1959, month := 12, day := 31 }, careerStart := 29
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire october2025
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 29
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 59 }, some { years := 59 }] ∧
    ages (cell.fire october2025
      { born := { year := 1950, month := 12, day := 31 }, careerStart := 31
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 56 }] ∧
    ages (cell.fire october2025
      { born := { year := 1951, month := 1, day := 1 }, careerStart := 31
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 61 }, some { years := 56 }] := by
  and_intros <;> rfl

/-- Where the pension by age of the general law may come first, on both sides of each edge. -/
theorem athlete_by_birth_2 :
    ages (cell.fire october2025
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 34
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 59, months := 6 }] ∧
    ages (cell.fire october2025
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 34
        work := .normal, standing := .athlete, fieldwork := false }).2 =
      some [some { years := 64 }, some { years := 60 }] := by
  and_intros <;> rfl

/-- What each open answer waits for. -/
theorem service_careers_left_open :
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        work := .normal, standing := .interior, fieldwork := false }).2 =
      [naturalYears, naturalYears] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      [interiorActive] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 44
        work := .normal, standing := .interiorCombined, fieldwork := false }).2 =
      [interiorActive] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 56
        work := .normal, standing := .militaryDischarged, fieldwork := false }).2 =
      [unwritten, unwritten] ∧
    blockersOf (cell.fire october2025
      { born := { year := 1948, month := 12, day := 31 }, careerStart := 46
        work := .normal, standing := .interior, fieldwork := false }).2 =
      [earlierYears] := by
  and_intros <;> rfl

end OWL.World.CU.Cells.LaborPensionAge
