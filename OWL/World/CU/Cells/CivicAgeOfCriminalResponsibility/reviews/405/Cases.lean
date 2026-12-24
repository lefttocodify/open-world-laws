import OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility.Encoding

/-!
# Cuba's age of criminal responsibility: the cases of review 405

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility

open OWL OWL.Topics.Civic.AgeOfCriminalResponsibility.V1

/-- 28 November 2022, the day before the cell's first day. -/
def r405_eve : Date := { year := 2022, month := 11, day := 28 }

/-- 29 November 2022, the day the mirror dates the Penal Code, Law 151. -/
def r405_firstDay : Date := { year := 2022, month := 11, day := 29 }

/-- A day in 2024, under the Penal Code alone. -/
def r405_in2024 : Date := { year := 2024, month := 6, day := 1 }

/-- 27 January 2026, the day before the Code on childhood, Law 178. -/
def r405_codeEve : Date := { year := 2026, month := 1, day := 27 }

/-- 28 January 2026, the day that Code comes into force. -/
def r405_codeDay : Date := { year := 2026, month := 1, day := 28 }

/-- 1 December 2026. -/
def r405_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Article 18.1 of the Penal Code asks responsibility of a person of sixteen, and of nobody
younger. -/
theorem r405_minimum_in_2024 :
    ((cell.standard r405_in2024).2.bind (·.minimum)).value? =
      some { years := 16 } := by
  and_intros <;> rfl

/-- Article 18.2 asks it of a person of sixteen or seventeen only in three cases, none of which the
standard question has, so eighteen is the age for every offence. -/
theorem r405_general_in_2024 :
    ((cell.standard r405_in2024).2.bind (·.general)).value? =
      some { years := 18 } := by
  and_intros <;> rfl

/-- No text read sets an age below which a child is presumed, until shown otherwise, not to be
responsible. -/
theorem r405_no_presumption_in_2024 :
    Same.same ((cell.standard r405_in2024).2.bind (·.presumption))
      (.noRule ["the reader's searches"] []) = true := by
  and_intros <;> rfl

/-- On the Penal Code's first day in the mirror the minimum is sixteen. -/
theorem r405_minimum_on_the_first_day :
    ((cell.standard r405_firstDay).2.bind (·.minimum)).value? =
      some { years := 16 } := by
  and_intros <;> rfl

/-- On the same day the age for every offence is eighteen. -/
theorem r405_general_on_the_first_day :
    ((cell.standard r405_firstDay).2.bind (·.general)).value? =
      some { years := 18 } := by
  and_intros <;> rfl

/-- The day before the Penal Code is outside the cell. -/
theorem r405_day_before_is_outside :
    (cell.standard r405_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The day before the Code on childhood the minimum is sixteen. -/
theorem r405_minimum_before_the_code :
    ((cell.standard r405_codeEve).2.bind (·.minimum)).value? =
      some { years := 16 } := by
  and_intros <;> rfl

/-- Article 95.3 of that Code says that nobody under sixteen may be held responsible: the minimum
stays sixteen. -/
theorem r405_minimum_on_the_codes_day :
    ((cell.standard r405_codeDay).2.bind (·.minimum)).value? =
      some { years := 16 } := by
  and_intros <;> rfl

/-- The Code on childhood leaves the three cases of article 18.2 as they were: the age for every
offence is eighteen. -/
theorem r405_general_in_2026 :
    ((cell.standard r405_in2026).2.bind (·.general)).value? =
      some { years := 18 } := by
  and_intros <;> rfl

/-- The Code on childhood adds no presumption that can be rebutted. -/
theorem r405_no_presumption_in_2026 :
    Same.same ((cell.standard r405_in2026).2.bind (·.presumption))
      (.noRule ["the reader's searches"] []) = true := by
  and_intros <;> rfl

/-- Article 18.2 b): whoever uses means that show contempt for human life answers from sixteen,
whatever the offence. -/
theorem r405_contempt_general :
    ((cell.fire r405_in2024 { contempt := true, reiterative := false }).2.bind (·.general)).value? =
      some { years := 16 } := by
  and_intros <;> rfl

/-- For the same person the minimum is sixteen. -/
theorem r405_contempt_minimum :
    ((cell.fire r405_in2024 { contempt := true, reiterative := false }).2.bind (·.minimum)).value? =
      some { years := 16 } := by
  and_intros <;> rfl

/-- Article 18.2 c): a person who repeats offences answers from sixteen, whatever the offence. -/
theorem r405_reiterative_general :
    ((cell.fire r405_in2024 { contempt := false, reiterative := true }).2.bind (·.general)).value? =
      some { years := 16 } := by
  and_intros <;> rfl

/-- The cases of article 18.2 are alternatives, joined by «o»: a person in both b) and c) answers
from sixteen. -/
theorem r405_both_general :
    ((cell.fire r405_in2024 { contempt := true, reiterative := true }).2.bind (·.general)).value? =
      some { years := 16 } := by
  and_intros <;> rfl

/-- The case of article 18.2 b) holds from the first day. -/
theorem r405_contempt_general_on_the_first_day :
    ((cell.fire r405_firstDay { contempt := true, reiterative := false }).2.bind (·.general)).value?
      =
      some { years := 16 } := by
  and_intros <;> rfl

/-- So does the case of article 18.2 c). -/
theorem r405_reiterative_general_on_the_first_day :
    ((cell.fire r405_firstDay { contempt := false, reiterative := true }).2.bind (·.general)).value?
      =
      some { years := 16 } := by
  and_intros <;> rfl

/-- And the case of b) holds after the Code on childhood. -/
theorem r405_contempt_general_in_2026 :
    ((cell.fire r405_in2026 { contempt := true, reiterative := false }).2.bind (·.general)).value? =
      some { years := 16 } := by
  and_intros <;> rfl

/-- So does the case of c). -/
theorem r405_reiterative_general_in_2026 :
    ((cell.fire r405_in2026 { contempt := false, reiterative := true }).2.bind (·.general)).value? =
      some { years := 16 } := by
  and_intros <;> rfl

/-- A person in both cases still answers from sixteen in 2026. -/
theorem r405_both_general_in_2026 :
    ((cell.fire r405_in2026 { contempt := true, reiterative := true }).2.bind (·.general)).value? =
      some { years := 16 } := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility
