import OWL.World.ES.Cells.GovHeadOfStateTermLimit.Encoding

/-!
# Spain's head-of-state term limit: the cases of review 65

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978 as
the text mirror holds it: articles 1, 56, 57 and 59 and its final provision.
-/

namespace OWL.World.ES.Cells.GovHeadOfStateTermLimit

open OWL OWL.Topics.Gov.HeadOfState.TermLimit.V1

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r65first : Date := { year := 1978, month := 12, day := 29 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r65late : Date := { year := 2026, month := 12, day := 1 }

/-- Article 57.1: the Crown is hereditary. -/
def r65crown : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-57", version := "1978-12-29"
    language := "es"
    quote := "La Corona de España es hereditaria en los sucesores de S. M. Don Juan Carlos I de \
      Borbón" }

/-- On the day the Constitution came into force, the head of state is the King (article 56.1)
and the Crown is hereditary (article 57.1). The topic makes the whole answer not applicable for a
hereditary monarch. -/
theorem question_does_not_apply_on_the_day_of_publication :
    Same.same (cell.standard r65first).2
      (.notApplicable "The head of state is a hereditary monarch." [r65crown]) = true := by
  and_intros <;> rfl

/-- Articles 56 and 57 have one wording in the mirror, in force from 29 December 1978, so the
question still does not apply in December 2026. A later text can end this. -/
theorem question_does_not_apply_in_december_2026 :
    Same.same (cell.standard r65late).2
      (.notApplicable "The head of state is a hereditary monarch." [r65crown]) = true := by
  and_intros <;> rfl

/-- No provision gives the King a term or says how many times one person may reign, so the cell
gives no term and no limit. -/
theorem no_term_and_no_limit_are_given :
    (cell.standard r65first).2.value? = none ∧ (cell.standard r65late).2.value? = none := by
  and_intros <;> rfl

/-- Nothing stands in the way of the answer: no blocker, no gap, no missing fact and no point
left to a person, on the first day as in December 2026. -/
theorem nothing_stands_in_the_way :
    (cell.standard r65first).2.stops = [] ∧ (cell.standard r65late).2.stops = [] ∧
    isPartial (cell.standard r65first).2 = false ∧ isPartial (cell.standard r65late).2 = false ∧
    humanPoints (cell.standard r65first).2 = [] ∧ humanPoints (cell.standard r65late).2 = [] := by
  and_intros <;> rfl

/-- The answer is not that no written rule fixes a term. The text makes the Crown hereditary, and
the topic keeps "no rule" for an office whose term no text fixes, apart from a hereditary one. -/
theorem a_hereditary_crown_is_not_a_missing_rule :
    Same.same (cell.standard r65late).2
      (.noRule ["text mirror, ES at f0969ee, every snapshot: mandato, años, período"] []) =
      false := by
  and_intros <;> rfl

/-- The final provision brings the Constitution into force on the day it is published, which the
mirror dates 29 December 1978. The day before is outside what the cell covers, and the day itself
is not. -/
theorem eve_of_publication_is_outside_the_cell :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    ¬ ((cell.standard r65first).1 = "outside-coverage") := by
  decide +kernel

/-- The Constitution's four later wordings in the mirror are of articles 13, 135, 49 and 69,
from 28 August 1992, 27 September 2011, 17 February 2024 and 20 May 2026. None touches articles
56 or 57, so the answer on each of those days is the answer of the first day. -/
theorem later_wordings_leave_the_answer_as_it_was :
    cell.standard { year := 1992, month := 8, day := 28 } = cell.standard r65first ∧
    cell.standard { year := 2011, month := 9, day := 27 } = cell.standard r65first ∧
    cell.standard { year := 2024, month := 2, day := 17 } = cell.standard r65first ∧
    cell.standard { year := 2026, month := 5, day := 20 } = cell.standard r65first ∧
    cell.standard r65late = cell.standard r65first := by
  and_intros <;> rfl

/-- The cell's rule turns on no fact of its own, so the answer in the cell's own terms is the
answer to the standard question. -/
theorem no_local_fact_changes_the_answer :
    cell.fire r65first {} = cell.standard r65first ∧
    cell.fire r65late {} = cell.standard r65late := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovHeadOfStateTermLimit
