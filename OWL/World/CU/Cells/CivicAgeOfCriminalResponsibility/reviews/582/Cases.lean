import OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility.Encoding

/-!
# Cuba's age of criminal responsibility: the cases of review 582

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility

open OWL OWL.Topics.Civic.AgeOfCriminalResponsibility.V1

def r582_minimum : Date → Bool → Bool → Option (Option Age) :=
  fun d c r => (cell.fire d { contempt := c, reiterative := r }).2.value?.map fun a =>
    a.minimum.value?

def r582_general : Date → Bool → Bool → Option (Option Age) :=
  fun d c r => (cell.fire d { contempt := c, reiterative := r }).2.value?.map fun a =>
    a.general.value?

/-- Whether the presumption is left with no rule: no value and nothing that stops it. -/
def r582_noPresumption : Date → Bool → Bool → Option Bool :=
  fun d c r => (cell.fire d { contempt := c, reiterative := r }).2.value?.map fun a =>
    !a.presumption.isDetermined && a.presumption.stops == []

/-- The mirror holds no wording of article 16 of the Penal Code of 1987 before 25 August 1997. -/
theorem r582_before_coverage :
    (cell.standard { year := 1997, month := 8, day := 24 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 16.2 of the Penal Code of 1987: sixteen, for every offence. -/
theorem r582_first_day :
    r582_minimum { year := 1997, month := 8, day := 25 } false false =
      some (some { years := 16 }) ∧
    r582_general { year := 1997, month := 8, day := 25 } false false =
      some (some { years := 16 }) := by
  and_intros <;> rfl

/-- The same on the last day of the Penal Code of 1987. -/
theorem r582_last_day_of_1987_code :
    r582_minimum { year := 2022, month := 11, day := 28 } false false =
      some (some { years := 16 }) ∧
    r582_general { year := 2022, month := 11, day := 28 } false false =
      some (some { years := 16 }) := by
  and_intros <;> rfl

/-- Before the Penal Code of 2022 neither fact changes an age. -/
theorem r582_facts_before_2022 :
    r582_minimum { year := 2022, month := 11, day := 28 } true false =
      some (some { years := 16 }) ∧
    r582_general { year := 2022, month := 11, day := 28 } true false =
      some (some { years := 16 }) ∧
    r582_minimum { year := 2022, month := 11, day := 28 } false true =
      some (some { years := 16 }) ∧
    r582_general { year := 2022, month := 11, day := 28 } false true =
      some (some { years := 16 }) := by
  and_intros <;> rfl

/-- Article 18 of the Penal Code of 2022: from sixteen only in the three cases of 18.2. -/
theorem r582_first_day_of_2022_code :
    r582_minimum { year := 2022, month := 11, day := 29 } false false =
      some (some { years := 16 }) ∧
    r582_general { year := 2022, month := 11, day := 29 } false false =
      some (some { years := 18 }) := by
  and_intros <;> rfl

/-- Article 18.2 b): the way the offence was carried out. -/
theorem r582_contempt :
    r582_minimum { year := 2022, month := 11, day := 29 } true false =
      some (some { years := 16 }) ∧
    r582_general { year := 2022, month := 11, day := 29 } true false =
      some (some { years := 16 }) ∧
    r582_minimum { year := 2026, month := 12, day := 24 } true false =
      some (some { years := 16 }) ∧
    r582_general { year := 2026, month := 12, day := 24 } true false =
      some (some { years := 16 }) := by
  and_intros <;> rfl

/-- Article 18.2 c): a person who offends again and again. -/
theorem r582_reiterative :
    r582_minimum { year := 2022, month := 11, day := 29 } false true =
      some (some { years := 16 }) ∧
    r582_general { year := 2022, month := 11, day := 29 } false true =
      some (some { years := 16 }) ∧
    r582_minimum { year := 2026, month := 12, day := 24 } false true =
      some (some { years := 16 }) ∧
    r582_general { year := 2026, month := 12, day := 24 } false true =
      some (some { years := 16 }) := by
  and_intros <;> rfl

/-- Both facts together change nothing more. -/
theorem r582_both_facts :
    r582_minimum { year := 2026, month := 12, day := 24 } true true =
      some (some { years := 16 }) ∧
    r582_general { year := 2026, month := 12, day := 24 } true true =
      some (some { years := 16 }) := by
  and_intros <;> rfl

/-- The Code on childhood, adolescence and youth keeps the ages. -/
theorem r582_childhood_code_day :
    r582_minimum { year := 2026, month := 1, day := 28 } false false =
      some (some { years := 16 }) ∧
    r582_general { year := 2026, month := 1, day := 28 } false false =
      some (some { years := 18 }) := by
  and_intros <;> rfl

/-- The standard question late in 2026. -/
theorem r582_late_2026 :
    r582_minimum { year := 2026, month := 12, day := 24 } false false =
      some (some { years := 16 }) ∧
    r582_general { year := 2026, month := 12, day := 24 } false false =
      some (some { years := 18 }) := by
  and_intros <;> rfl

/-- The standard person is the one of whom neither fact is true. -/
theorem r582_standard_person :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (fun a => a.general.value?) =
      some (some { years := 18 }) := by
  and_intros <;> rfl

/-- No text read sets a rebuttable presumption of irresponsibility. -/
theorem r582_no_presumption :
    r582_noPresumption { year := 1997, month := 8, day := 25 } false false = some true ∧
    r582_noPresumption { year := 2022, month := 11, day := 29 } false false = some true ∧
    r582_noPresumption { year := 2026, month := 12, day := 24 } true true = some true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility
