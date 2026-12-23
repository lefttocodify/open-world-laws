import OWL.World.ES.Cells.CivicAgeOfCriminalResponsibility.Encoding

/-!
# Spain's age of criminal responsibility: the cases of review 227

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.ES.Cells.CivicAgeOfCriminalResponsibility

open OWL OWL.Topics.Civic.AgeOfCriminalResponsibility.V1

/-- 12 January 2001, the day before the Organic Law 5/2000 came into force. -/
def r227_eve : Date := { year := 2001, month := 1, day := 12 }

/-- 13 January 2001, the day the mirror dates the Organic Law 5/2000. -/
def r227_firstDay : Date := { year := 2001, month := 1, day := 13 }

/-- A day in 2003, under the first wording of article 1 of that law. -/
def r227_in2003 : Date := { year := 2003, month := 9, day := 1 }

/-- 4 February 2007, the last day of the first wording of article 1. -/
def r227_lastDayOfFirstWording : Date := { year := 2007, month := 2, day := 4 }

/-- 5 February 2007, the day the mirror dates the second wording of article 1. -/
def r227_firstDayOfSecondWording : Date := { year := 2007, month := 2, day := 5 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r227_in2026 : Date := { year := 2026, month := 12, day := 1 }

/-- In 2026 nobody under fourteen can be held responsible: the Organic Law 5/2000 asks
responsibility of those over fourteen, article 1.1, and of nobody younger, article 3. -/
theorem r227_minimum_is_fourteen_in_2026 :
    ((cell.standard r227_in2026).2.bind (·.minimum)).value? = some { years := 14 } := by
  and_intros <;> rfl

/-- In 2026 a person of fourteen answers for every offence: article 1.1 covers the acts that the
Penal Code or the special penal laws make offences, with no list. -/
theorem r227_general_is_fourteen_in_2026 :
    ((cell.standard r227_in2026).2.bind (·.general)).value? = some { years := 14 } := by
  and_intros <;> rfl

/-- In 2026 the texts set no age below which a child is presumed not responsible until shown
otherwise: under fourteen there is no responsibility at all. The topic makes that "no rule". -/
theorem r227_no_presumption_in_2026 :
    Same.same ((cell.standard r227_in2026).2.bind (·.presumption))
      (.noRule ["the reader's searches"] []) = true := by
  and_intros <;> rfl

/-- In 2026 the answer leaves nothing open. -/
theorem r227_nothing_open_in_2026 :
    isPartial (cell.standard r227_in2026).2 = false := by
  and_intros <;> rfl

/-- On the day the Organic Law 5/2000 came into force the minimum is fourteen. -/
theorem r227_minimum_is_fourteen_on_the_first_day :
    ((cell.standard r227_firstDay).2.bind (·.minimum)).value? = some { years := 14 } := by
  and_intros <;> rfl

/-- On the day the Organic Law 5/2000 came into force a person of fourteen answers for every
offence. -/
theorem r227_general_is_fourteen_on_the_first_day :
    ((cell.standard r227_firstDay).2.bind (·.general)).value? = some { years := 14 } := by
  and_intros <;> rfl

/-- On the day the Organic Law 5/2000 came into force there is no presumption. -/
theorem r227_no_presumption_on_the_first_day :
    Same.same ((cell.standard r227_firstDay).2.bind (·.presumption))
      (.noRule ["the reader's searches"] []) = true := by
  and_intros <;> rfl

/-- The day before the Organic Law 5/2000 came into force is before the cell. -/
theorem r227_eve_of_the_law_is_outside :
    (cell.standard r227_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- In 2003 the law makes no difference between offences, so the general age is the minimum. -/
theorem r227_general_is_the_minimum_in_2003 :
    Same.same ((cell.standard r227_in2003).2.bind (·.general))
      ((cell.standard r227_in2003).2.bind (·.minimum)) = true ∧
    ((cell.standard r227_in2003).2.bind (·.minimum)).value? = some { years := 14 } := by
  and_intros <;> rfl

/-- On the last day of the first wording of article 1 the minimum is fourteen. -/
theorem r227_minimum_is_fourteen_on_the_last_day_of_the_first_wording :
    ((cell.standard r227_lastDayOfFirstWording).2.bind (·.minimum)).value? =
      some { years := 14 } := by
  and_intros <;> rfl

/-- On the first day of the second wording of article 1, which keeps its paragraph 1, the minimum
is still fourteen. -/
theorem r227_minimum_is_fourteen_on_the_first_day_of_the_second_wording :
    ((cell.standard r227_firstDayOfSecondWording).2.bind (·.minimum)).value? =
      some { years := 14 } := by
  and_intros <;> rfl

/-- On the first day of the second wording of article 1 a person of fourteen still answers for
every offence. -/
theorem r227_general_is_fourteen_on_the_first_day_of_the_second_wording :
    ((cell.standard r227_firstDayOfSecondWording).2.bind (·.general)).value? =
      some { years := 14 } := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicAgeOfCriminalResponsibility
