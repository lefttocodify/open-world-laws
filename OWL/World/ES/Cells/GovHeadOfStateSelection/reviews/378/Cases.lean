import OWL.World.ES.Cells.GovHeadOfStateSelection.Encoding

/-!
# Spain's selection of the head of state: the cases of review 378

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. `NOTES.md` says what was seen before.
-/

namespace OWL.World.ES.Cells.GovHeadOfStateSelection

open OWL OWL.Topics.Gov.HeadOfState.Selection.V1

/-- Article 57.1: the Crown is hereditary in the successors of the King. -/
def r378_s571 : Cite :=
  { source := "ES"
    provision := "boe-a-1978-31229/articulo-57"
    version := "1978-12-29"
    language := "es"
    quote := "La Corona de España es hereditaria en los sucesores de S. M. Don Juan Carlos I de \
      Borbón, legítimo heredero de la dinastía histórica." }

/-- Article 57.3: with every line extinct, the Cortes Generales provide for the succession. -/
def r378_s573 : Cite :=
  { source := "ES"
    provision := "boe-a-1978-31229/articulo-57"
    version := "1978-12-29"
    language := "es"
    quote := "Extinguidas todas las líneas llamadas en Derecho, las Cortes Generales proveerán a \
      la sucesión en la Corona en la forma que más convenga a los intereses de España." }

/-- On the day the Constitution came into force, the head of state is chosen by birth. -/
theorem r378_by_birth_on_the_first_day :
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map
      (fun a => a.method.value?)) = some (some .hereditary) := by
  and_intros <;> rfl

/-- The same on the day the mirror retrieved the text. A later text can end it. -/
theorem r378_by_birth_at_the_retrieval :
    ((cell.standard { year := 2026, month := 12, day := 11 }).2.value?.map
      (fun a => a.method.value?)) = some (some .hereditary) := by
  and_intros <;> rfl

/-- The office passes by birth, so who may put a candidate forward does not apply. -/
theorem r378_nobody_puts_a_candidate_forward :
    Same.same
      ((cell.standard { year := 2026, month := 12, day := 11 }).2.value?.map
        (fun a => a.nominate))
      (some (.notApplicable "The Crown passes by birth." [r378_s571])) = true := by
  and_intros <;> rfl

/-- The office passes by birth, so approval of candidates does not apply. -/
theorem r378_no_body_vets_a_candidate :
    Same.same
      ((cell.standard { year := 2026, month := 12, day := 11 }).2.value?.map
        (fun a => a.vetting))
      (some (.notApplicable "The Crown passes by birth." [r378_s571])) = true := by
  and_intros <;> rfl

/-- While a line called by law is left, the answer is that of the standard question. -/
theorem r378_a_line_left_is_the_standard_question :
    (cell.fire { year := 2026, month := 12, day := 11 } { extinct := false }).2 =
      (cell.standard { year := 2026, month := 12, day := 11 }).2 := by
  and_intros <;> rfl

/-- With every line extinct, the text leaves the succession to the Cortes Generales. -/
theorem r378_extinct_lines_are_left_to_the_cortes :
    Same.same
      (cell.fire { year := 1978, month := 12, day := 29 } { extinct := true }).2
      (.delegated (.body .legislature) [r378_s573]) = true := by
  and_intros <;> rfl

/-- The same on the day the mirror retrieved the text. A later text can end it. -/
theorem r378_extinct_lines_at_the_retrieval :
    Same.same
      (cell.fire { year := 2026, month := 12, day := 11 } { extinct := true }).2
      (.delegated (.body .legislature) [r378_s573]) = true := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell. -/
theorem r378_the_day_before_is_outside :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    (cell.standard { year := 1978, month := 12, day := 28 }).2.isDetermined = false := by
  and_intros <;> rfl

/-- The day before, the extinction of the lines gets no answer either. -/
theorem r378_extinct_lines_the_day_before_are_outside :
    (cell.fire { year := 1978, month := 12, day := 28 } { extinct := true }).1 =
      "outside-coverage" ∧
    (cell.fire { year := 1978, month := 12, day := 28 } { extinct := true }).2.isDetermined =
      false := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovHeadOfStateSelection
