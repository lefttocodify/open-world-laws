import OWL.World.ES.Cells.CivicAgeOfCriminalResponsibility.Encoding

/-!
# Spain's age of criminal responsibility: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicAgeOfCriminalResponsibility

open OWL OWL.Topics.Civic.AgeOfCriminalResponsibility.V1

/-- The first day of the cell, the day the Ley Orgánica 5/2000 came into force. -/
def opening : Date := { year := 2001, month := 1, day := 13 }

/-- The first day of article 1 of the Ley Orgánica 5/2000 as worded on 5 February 2007. -/
def reworded : Date := { year := 2007, month := 2, day := 5 }

/-- A day in December 2026. -/
def later : Date := { year := 2026, month := 12, day := 11 }

/-- Fourteen years. -/
def fourteen : Age := { years := 14 }

/-- The day before the Ley Orgánica 5/2000 came into force is outside the cell. -/
theorem day_before_coverage :
    (cell.standard { year := 2001, month := 1, day := 12 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The standard question on the first day: fourteen for any offence, and no presumption. -/
theorem standard_question_on_the_first_day :
    (cell.standard opening).1 = "minors-law" ∧
    (cell.standard opening).2 =
      .determined
        { minimum := .determined fourteen [ages, younger]
          general := .determined fourteen [ages]
          presumption := .noRule searches [] }
        [ages, younger, penal] := by
  and_intros <;> rfl

/-- The minimum and the age for every offence are both fourteen, on every day of the cell. -/
theorem fourteen_for_every_offence :
    ((cell.standard opening).2.bind (·.minimum)).value? = some fourteen ∧
    ((cell.standard opening).2.bind (·.general)).value? = some fourteen ∧
    ((cell.standard later).2.bind (·.minimum)).value? = some fourteen ∧
    ((cell.standard later).2.bind (·.general)).value? = some fourteen := by
  and_intros <;> rfl

/-- Thirteen years and fifteen years are not the minimum. -/
theorem neither_thirteen_nor_fifteen :
    ¬ ((cell.standard opening).2.bind (·.minimum)).value? = some { years := 13 } ∧
    ¬ ((cell.standard opening).2.bind (·.minimum)).value? = some { years := 15 } := by
  decide +kernel

/-- No text presumes a child not to be responsible below an age: the presumption is no rule,
resting on the searches. -/
theorem no_presumption :
    (cell.standard opening).2.bind (·.presumption) = .noRule searches [] ∧
    ((cell.standard later).2.bind (·.presumption)).value? = none := by
  and_intros <;> rfl

/-- Article 1 as worded on 5 February 2007 keeps the words the cell quotes, so the answer is the
same, from the same branch. -/
theorem same_answer_after_february_2007 :
    (cell.standard reworded).1 = "minors-law" ∧
    ((cell.standard reworded).2.bind (·.minimum)).value? = some fourteen ∧
    ((cell.standard reworded).2.bind (·.general)).value? = some fourteen ∧
    (cell.standard later).1 = "minors-law" := by
  and_intros <;> rfl

/-- Nothing is left open or to a person. -/
theorem nothing_left_open :
    blockersOf (cell.standard opening).2 = [] ∧
    blockersOf (cell.standard later).2 = [] := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicAgeOfCriminalResponsibility
