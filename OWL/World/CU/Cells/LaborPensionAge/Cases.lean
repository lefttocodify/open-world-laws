import OWL.World.CU.Cells.LaborPensionAge.Encoding

/-!
# Cuba's pension age: cases

Each case is a theorem that the kernel checks. Two ages in a list are a man's, then a woman's.
-/

namespace OWL.World.CU.Cells.LaborPensionAge

open OWL OWL.Topics.Labor.PensionAge.V1

/-- A day before the regulation. -/
def march2009 : Date := { year := 2009, month := 3, day := 1 }

/-- A day under the regulation, before Ley 116/2013. -/
def june2010 : Date := { year := 2010, month := 6, day := 1 }

/-- A day under Ley 116/2013. -/
def june2020 : Date := { year := 2020, month := 6, day := 1 }

/-- A day after Ley 116/2013 and before the new list of special schemes. -/
def october2026 : Date := { year := 2026, month := 10, day := 15 }

/-- A day with the new list of special schemes. -/
def december2026 : Date := { year := 2026, month := 12, day := 24 }

/-- The standard person, in heavy work. -/
def heavy22 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, heavyWork := true
    standing := .common }

/-- The standard person with a career from 26, in heavy work. -/
def heavy26 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 26, heavyWork := true
    standing := .common }

/-- The standard person with a career from 31, in heavy work. -/
def heavy31 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 31, heavyWork := true
    standing := .common }

/-- The standard person, in a special scheme. -/
def scheme : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, heavyWork := false
    standing := .specialScheme }

/-- The standard person, insured under the Ley No. 1165 of 1964. -/
def insuredPerson : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, heavyWork := false
    standing := .insuredProfessional }

/-- The standard person, with a pension file open in January 2009. -/
def openFile2009 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, heavyWork := false
    standing := .pendingFile }

/-- The standard person, not Cuban and working in a mission. -/
def missionWorker : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, heavyWork := false
    standing := .foreignerInMission }

/-- The standard person, a foreigner without permanent residence. -/
def foreignWorker : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, heavyWork := false
    standing := .notPermanentResident }

/-- A foreigner without permanent residence with a career from 31. -/
def foreign31 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 31, heavyWork := false
    standing := .notPermanentResident }

/-- A foreigner without permanent residence with a career from 41. -/
def foreign41 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 41, heavyWork := false
    standing := .notPermanentResident }

/-- A foreigner without permanent residence in heavy work. -/
def foreignHeavy : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 22, heavyWork := true
    standing := .notPermanentResident }

/-- A foreigner without permanent residence in heavy work with a career from 26. -/
def foreignHeavy26 : Local :=
  { born := { year := 1960, month := 7, day := 1 }, careerStart := 26, heavyWork := true
    standing := .notPermanentResident }

/-- The ages of an answer: a man's, then a woman's; `none` where the answer does not state one. -/
def ages : Outcome Answer → Option (List (Option Age)) :=
  fun a => a.value?.map (fun x => [x.men.value?, x.women.value?])

/-- The standard person, in each version from the regulation: 65 for a man and 60 for a woman. -/
theorem standard_person_from_the_regulation :
    ages (cell.standard june2010).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard june2020).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard october2026).2 =
      some [some { years := 65 }, some { years := 60 }] ∧
    ages (cell.standard december2026).2 =
      some [some { years := 65 }, some { years := 60 }] := by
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
        heavyWork := false, standing := .common }).1 =
      "old-age-pension" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        heavyWork := false, standing := .common }).1 =
      "late-start" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 40
        heavyWork := false, standing := .common }).1 =
      "late-start" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        heavyWork := false, standing := .common }).1 =
      "short-career" := by
  and_intros <;> rfl

/-- A career from 41 to 45: the man has twenty years at 65, and the woman's age is not written. From
46 neither is. -/
theorem short_careers :
    ages (cell.answer december2026
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 41 }) =
      some [some { years := 65 }, none] ∧
    ages (cell.answer december2026
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      some [some { years := 65 }, none] ∧
    (cell.answer december2026
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      .determined
        { men := .determined { years := 65 } [extraordinary], women := .undetermined [lateYears] }
        [extraordinary, yearsScale] ∧
    (cell.answer december2026
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 46 }) =
      .undetermined [lateYears] := by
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

/-- Before the regulation, careers from 41. -/
theorem before_the_regulation_short_careers :
    (cell.answer march2009
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 45 }) =
      .determined
        { men := .determined { years := 65 } [extraordinary]
          women := .undetermined [lateYears2009] }
        [extraordinary, gradualYears] ∧
    (cell.answer march2009
        { born := { year := 1960, month := 7, day := 1 }, careerStart := 46 }) =
      .undetermined [lateYears2009] ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 31
        heavyWork := false, standing := .common }).1 =
      "late-start" ∧
    (cell.fire march2009
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 41
        heavyWork := false, standing := .common }).1 =
      "short-career" := by
  and_intros <;> rfl

/-- Heavy work, by year of birth, on both sides of each edge of the scale. -/
theorem heavy_work_by_birth_1 :
    ages (cell.fire december2026
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [none, none] ∧
    ages (cell.fire december2026
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 55, months := 6 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1954, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 55, months := 6 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1955, month := 1, day := 1 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 56 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1955, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 56 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1956, month := 1, day := 1 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 56, months := 6 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1956, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 56, months := 6 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1957, month := 1, day := 1 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 57 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1957, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 57 }, none] := by
  and_intros <;> rfl

/-- Heavy work, by year of birth, on both sides of each edge of the scale. -/
theorem heavy_work_by_birth_2 :
    ages (cell.fire december2026
      { born := { year := 1958, month := 1, day := 1 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 58 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1958, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 58 }, none] ∧
    ages (cell.fire december2026
      { born := { year := 1959, month := 1, day := 1 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 59 }, some { years := 50, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1959, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 59 }, some { years := 50, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 1, day := 1 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire december2026
      { born := { year := 1960, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire december2026
      { born := { year := 1961, month := 1, day := 1 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, some { years := 51, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1961, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, some { years := 51, months := 6 }] ∧
    ages (cell.fire december2026
      { born := { year := 1962, month := 1, day := 1 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, some { years := 52 }] := by
  and_intros <;> rfl

/-- Heavy work, by year of birth, on both sides of each edge of the scale. -/
theorem heavy_work_by_birth_3 :
    ages (cell.fire december2026
      { born := { year := 1962, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, some { years := 52 }] ∧
    ages (cell.fire december2026
      { born := { year := 1963, month := 1, day := 1 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, some { years := 53 }] ∧
    ages (cell.fire december2026
      { born := { year := 1963, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, some { years := 53 }] ∧
    ages (cell.fire december2026
      { born := { year := 1964, month := 1, day := 1 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, some { years := 54 }] ∧
    ages (cell.fire december2026
      { born := { year := 1964, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, some { years := 54 }] ∧
    ages (cell.fire december2026
      { born := { year := 1965, month := 1, day := 1 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    ages (cell.fire december2026
      { born := { year := 1965, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, some { years := 55 }] := by
  and_intros <;> rfl

/-- The standard person in heavy work, in each version from the regulation: 60 for a man and 51 for
a woman. -/
theorem heavy_work_of_the_standard_person :
    ages (cell.fire june2010 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire june2020 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire october2026 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    ages (cell.fire december2026 heavy22).2 =
      some [some { years := 60 }, some { years := 51 }] ∧
    (cell.fire december2026 heavy22).1 = "category-ii" := by
  and_intros <;> rfl

/-- Heavy work of a woman born before 1959 and a man born before 1954 waits for the earlier law. -/
theorem heavy_work_before_the_scale :
    blockersOf (cell.fire december2026
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      [earlierHeavy, earlierHeavy] := by
  and_intros <;> rfl

/-- Heavy work with a career from 26: a woman's age is not written, and a man's is the
scale's until 30. -/
theorem heavy_work_with_a_late_start :
    ages (cell.fire december2026 heavy26).2 =
      some [some { years := 60 }, none] ∧
    blockersOf (cell.fire december2026 heavy26).2 = [lateHeavy] ∧
    (cell.fire december2026 heavy26).1 = "category-ii-late-start" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 25
        heavyWork := true, standing := .common }).1 =
      "category-ii" ∧
    (cell.fire december2026
      { born := { year := 1960, month := 7, day := 1 }, careerStart := 30
        heavyWork := true, standing := .common }).2.value?.map
      (fun a => a.men.value?) = some (some { years := 60 }) ∧
    (cell.fire december2026 heavy31).2 = .undetermined [lateHeavy] ∧
    blockersOf (cell.fire december2026
      { born := { year := 1953, month := 12, day := 31 }, careerStart := 26
        heavyWork := true, standing := .common }).2 =
      [earlierHeavy, lateHeavy] ∧
    (cell.fire december2026
      { born := { year := 1954, month := 1, day := 1 }, careerStart := 26
        heavyWork := true, standing := .common }).2.value?.map
      (fun a => a.men.value?) = some (some { years := 55, months := 6 }) := by
  and_intros <;> rfl

/-- The same with a career from 26, in each version from the regulation. -/
theorem heavy_work_with_a_late_start_in_each_version :
    (cell.fire june2010 heavy26).1 = "category-ii-late-start" ∧
    (cell.fire june2020 heavy26).1 = "category-ii-late-start" ∧
    (cell.fire october2026 heavy26).1 = "category-ii-late-start" ∧
    (cell.fire december2026 heavy26).1 = "category-ii-late-start" ∧
    ages (cell.fire june2010 heavy26).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire june2020 heavy26).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire october2026 heavy26).2 =
      some [some { years := 60 }, none] := by
  and_intros <;> rfl

/-- Heavy work before the regulation: whether the gradual rise reached it is open, save for
who turns 50, a woman, or 55, a man, after its seven years. -/
theorem heavy_work_before_the_regulation :
    ages (cell.fire march2009
      { born := { year := 1961, month := 1, day := 21 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [none, none] ∧
    ages (cell.fire march2009
      { born := { year := 1961, month := 1, day := 22 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire march2009
      { born := { year := 1966, month := 1, day := 21 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, none] ∧
    ages (cell.fire march2009
      { born := { year := 1966, month := 1, day := 22 }, careerStart := 22
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, some { years := 55 }] ∧
    blockersOf (cell.fire march2009 heavy22).2 = [heavyRise, heavyRise] ∧
    (cell.fire march2009 heavy22).1 = "category-ii" := by
  and_intros <;> rfl

/-- Heavy work before the regulation, with a career from 26. -/
theorem heavy_work_before_the_regulation_late :
    (cell.fire march2009 heavy26).1 = "category-ii-late-start" ∧
    blockersOf (cell.fire march2009 heavy26).2 = [heavyRise, lateHeavy2009] ∧
    ages (cell.fire march2009
      { born := { year := 1961, month := 1, day := 22 }, careerStart := 30
        heavyWork := true, standing := .common }).2 =
      some [some { years := 60 }, none] ∧
    (cell.fire march2009 heavy31).2 = .undetermined [lateHeavy2009] := by
  and_intros <;> rfl

/-- A special scheme waits for its own legislation, in each version. -/
theorem special_scheme_is_undetermined :
    cell.fire march2009 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2010 scheme =
      ("special-scheme", .undetermined [ownSchemes]) ∧
    cell.fire june2020 scheme =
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
    cell.fire june2010 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire june2020 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire october2026 insuredPerson =
      ("insured-professional", .undetermined [insurance]) ∧
    cell.fire december2026 insuredPerson =
      ("insured-professional", .undetermined [insurance]) := by
  and_intros <;> rfl

/-- A file open in January 2009 waits for the earlier law, in each version. -/
theorem pending_file_is_undetermined :
    cell.fire march2009 openFile2009 =
      ("pending-file", .undetermined [earlierLaw]) ∧
    cell.fire june2010 openFile2009 =
      ("pending-file", .undetermined [earlierLaw]) ∧
    cell.fire june2020 openFile2009 =
      ("pending-file", .undetermined [earlierLaw]) ∧
    cell.fire october2026 openFile2009 =
      ("pending-file", .undetermined [earlierLaw]) ∧
    cell.fire december2026 openFile2009 =
      ("pending-file", .undetermined [earlierLaw]) := by
  and_intros <;> rfl

/-- Whether a foreigner in a mission is protected is left to a person, in each version. -/
theorem foreigner_in_mission_is_undetermined :
    cell.fire march2009 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2010 missionWorker =
      ("foreigner-in-mission", .undetermined [foreigners]) ∧
    cell.fire june2020 missionWorker =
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
      ("not-permanent-resident", .undetermined [residence]) := by
  and_intros <;> rfl

/-- Outside the days of Ley 116/2013, such a foreigner has the branch of the career or the work. -/
theorem not_permanent_resident_with_another_branch :
    (cell.fire october2026 foreign31).1 = "late-start" ∧
    (cell.fire october2026 foreign41).1 = "short-career" ∧
    (cell.fire october2026 foreignHeavy).1 = "category-ii" ∧
    (cell.fire october2026 foreignHeavy26).1 = "category-ii-late-start" ∧
    (cell.fire march2009 foreign31).1 = "late-start" ∧
    (cell.fire march2009 foreign41).1 = "short-career" ∧
    (cell.fire march2009 foreignHeavy).1 = "category-ii" ∧
    (cell.fire march2009 foreignHeavy26).1 = "category-ii-late-start" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.LaborPensionAge
