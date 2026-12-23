import OWL.World.ES.Cells.GovHeadOfStateSelection.Encoding

/-!
# Spain's selection of the head of state: the cases of review 64

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978 as
the text mirror holds it: articles 1, 56, 57, 59, 61, 66 and 74, its repealing provision and its
final provision. Two cases that the encoding failed were withdrawn, and `review.toml` records
them.
-/

namespace OWL.World.ES.Cells.GovHeadOfStateSelection

open OWL OWL.Topics.Gov.HeadOfState.Selection.V1

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r64first : Date := { year := 1978, month := 12, day := 29 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r64late : Date := { year := 2026, month := 12, day := 1 }

/-- Article 57.1: the Crown is hereditary. -/
def r64crown : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-57", version := "1978-12-29"
    language := "es"
    quote := "La Corona de España es hereditaria en los sucesores de S. M. Don Juan Carlos I de \
      Borbón" }

/-- On the day the Constitution came into force, the King is the head of state (article 56.1)
and the Crown passes by birth (article 57.1). -/
theorem crown_by_birth_on_the_day_of_publication :
    (cell.standard r64first).2.value?.map (·.method.value?) = some (some .hereditary) := by
  and_intros <;> rfl

/-- Articles 56 and 57 have one wording in the mirror, in force from 29 December 1978, so the
Crown still passes by birth in December 2026. A later text can end this. -/
theorem crown_by_birth_in_december_2026 :
    (cell.standard r64late).2.value?.map (·.method.value?) = some (some .hereditary) := by
  and_intros <;> rfl

/-- No one puts a candidate forward for an office that passes by birth: the topic makes
nomination not applicable, citing the text that settles the succession. -/
theorem no_one_puts_an_heir_forward :
    (cell.standard r64late).2.value?.map
      (fun a => Same.same a.nominate (.notApplicable "The Crown passes by birth." [r64crown])) =
      some true := by
  and_intros <;> rfl

/-- No body approves candidates for an office that passes by birth. Under article 61.1 the King
is proclaimed before the Cortes Generales and takes an oath; the article gives them no approval.
So vetting is not applicable. -/
theorem no_body_approves_an_heir :
    (cell.standard r64late).2.value?.map
      (fun a => Same.same a.vetting (.notApplicable "The Crown passes by birth." [r64crown])) =
      some true := by
  and_intros <;> rfl

/-- The standard answer leaves nothing open: no gap, no missing fact and no point left to a
person, on the first day as in December 2026. -/
theorem standard_answer_leaves_nothing_open :
    isPartial (cell.standard r64first).2 = false ∧ humanPoints (cell.standard r64first).2 = [] ∧
    isPartial (cell.standard r64late).2 = false ∧ humanPoints (cell.standard r64late).2 = [] := by
  and_intros <;> rfl

/-- The final provision brings the Constitution into force on the day it is published, which the
mirror dates 29 December 1978. The day before is outside what the cell covers, and the day itself
is not. -/
theorem eve_of_publication_is_not_covered :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    ¬ ((cell.standard r64first).1 = "outside-coverage") := by
  decide +kernel

/-- Article 57.3 speaks only once every line called by law is extinct, so the standard question,
which gives no facts, is the question with a line left. -/
theorem standard_question_has_a_line_left :
    cell.standard r64first = cell.fire r64first { extinct := false } ∧
    cell.standard r64late = cell.fire r64late { extinct := false } := by
  and_intros <;> rfl

/-- The Constitution's four later wordings in the mirror are of articles 13, 135, 49 and 69,
from 28 August 1992, 27 September 2011, 17 February 2024 and 20 May 2026. None touches articles
56 or 57, so the answer on each of those days is the answer of the first day. -/
theorem later_reforms_leave_the_crown_as_it_was :
    cell.standard { year := 1992, month := 8, day := 28 } = cell.standard r64first ∧
    cell.standard { year := 2011, month := 9, day := 27 } = cell.standard r64first ∧
    cell.standard { year := 2024, month := 2, day := 17 } = cell.standard r64first ∧
    cell.standard { year := 2026, month := 5, day := 20 } = cell.standard r64first ∧
    cell.standard r64late = cell.standard r64first := by
  and_intros <;> rfl

/-- Once every line called by law is extinct, no successor by birth is left, and article 57.3
has the Cortes Generales provide for the succession: the Crown is then not said to pass by
birth, and the answer is not the standard one. -/
theorem extinct_lines_end_the_succession_by_birth :
    ¬ ((cell.fire r64late { extinct := true }).2.value?.map (·.method.value?) =
      some (some .hereditary)) ∧
    ¬ ((cell.fire r64late { extinct := true }).2 = (cell.standard r64late).2) := by
  decide +kernel

/-- Article 57 has one wording, so the answer once every line is extinct is the same on the
first day as in December 2026. -/
theorem extinct_lines_answer_is_one_since_1978 :
    cell.fire r64first { extinct := true } = cell.fire r64late { extinct := true } := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovHeadOfStateSelection
