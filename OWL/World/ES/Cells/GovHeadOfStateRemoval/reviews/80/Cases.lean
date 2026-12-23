import OWL.World.ES.Cells.GovHeadOfStateRemoval.Encoding

/-!
# Spain's removal of the head of state: the cases of review 80

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978 as
the text mirror holds it: articles 56, 57, 59, 64 and 102 and its final provision.
-/

namespace OWL.World.ES.Cells.GovHeadOfStateRemoval

open OWL OWL.Topics.Gov.HeadOfState.Removal.V1

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r80first : Date := { year := 1978, month := 12, day := 29 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r80late : Date := { year := 2026, month := 12, day := 1 }

/-- Constitution, article 57.5: abdications and renunciations go to an organic law. -/
def r80abdication : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-57", version := "1978-12-29"
    language := "es"
    quote := "Las abdicaciones y renuncias y cualquier duda de hecho o de derecho que ocurra en \
      el orden de sucesión a la Corona se resolverán por una ley orgánica." }

/-- No provision in the mirror sets a way to end the King's time in office against his will: no
impeachment, no vote of dismissal, no recall and no declaration that ends his reign. The answer is
"no rule", whether the cell writes it for the ways or for the whole answer. -/
theorem no_text_sets_a_way_to_remove_the_king :
    Same.same (cell.standard r80late).2
      (.noRule ["text mirror, ES at 1c07a11, every snapshot: destit, remoci, cese, depon, revoc"]
        []) = true ∨
    (cell.standard r80late).2.value?.map (fun a => Same.same a.ways
      (.noRule ["text mirror, ES at 1c07a11, every snapshot: destit, remoci, cese, depon, revoc"]
        [])) = some true := by
  decide +kernel

/-- The articles on the Crown are in the Constitution's first wording, and the mirror holds no
later wording of any of them, so the answer was "no rule" on the day the Constitution came into
force too. -/
theorem no_way_on_the_day_of_publication :
    Same.same (cell.standard r80first).2
      (.noRule ["text mirror, ES at 1c07a11, every snapshot: destit, remoci, cese, depon, revoc"]
        []) = true ∨
    (cell.standard r80first).2.value?.map (fun a => Same.same a.ways
      (.noRule ["text mirror, ES at 1c07a11, every snapshot: destit, remoci, cese, depon, revoc"]
        [])) = some true := by
  decide +kernel

/-- Article 56.3 says «La persona del Rey es inviolable y no está sujeta a responsabilidad.» It
does not speak of removing the King, so the text does not rule removal out in so many words, and
the answer is not an empty list of ways. -/
theorem removal_is_not_ruled_out_in_so_many_words :
    ¬ ((cell.standard r80first).2.value?.map (·.ways.value?) = some (some [])) ∧
    ¬ ((cell.standard r80late).2.value?.map (·.ways.value?) = some (some [])) := by
  decide +kernel

/-- Article 59.2 has the Cortes Generales recognise that the King cannot exercise his authority,
and what follows is a Regency, which article 59.5 says is exercised «siempre en nombre del Rey»:
the King keeps the office, and the topic leaves a regency out. Article 102 sets how the President
and the other members of the Government answer for crimes, and does not name the King. Neither is
a way to remove the head of state, so the answer determines no way. -/
theorem recognised_incapacity_and_the_charge_of_article_102_are_no_ways :
    ¬ ((cell.standard r80first).2.value?.map (·.ways.isDetermined) = some true) ∧
    ¬ ((cell.standard r80late).2.value?.map (·.ways.isDetermined) = some true) := by
  decide +kernel

/-- Article 57.5 leaves abdications and renunciations to an organic law. An abdication is not a
removal, so the text does not leave the removal of the King to the legislature, and the answer is
not a delegated one. -/
theorem abdication_by_organic_law_is_not_a_delegated_removal :
    Same.same (cell.standard r80late).2 (.delegated (.body .legislature) [r80abdication]) =
      false ∧
    ¬ ((cell.standard r80late).2.value?.map (fun a => Same.same a.ways
      (.delegated (.body .legislature) [r80abdication])) = some true) := by
  decide +kernel

/-- Silence leaves nothing open: no gap, no missing fact and no point left to a person. -/
theorem removal_answer_leaves_nothing_open :
    isPartial (cell.standard r80first).2 = false ∧ humanPoints (cell.standard r80first).2 = [] ∧
    isPartial (cell.standard r80late).2 = false ∧ humanPoints (cell.standard r80late).2 = [] := by
  and_intros <;> rfl

/-- The final provision brings the Constitution into force on the day it is published, which the
mirror dates 29 December 1978. The day before is outside what the cell covers, and the day itself
is not. -/
theorem eve_of_the_constitution_is_before_the_removal_cell :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    ¬ ((cell.standard r80first).1 = "outside-coverage") := by
  decide +kernel

/-- The Constitution's four later wordings in the mirror are of articles 13, 135, 49 and 69,
from 28 August 1992, 27 September 2011, 17 February 2024 and 20 May 2026, and the organic law on
religious freedom, which the mirror dates 13 August 1980, says nothing on the Crown. So the answer
on each of those days is the answer of the first day. -/
theorem later_wordings_leave_removal_as_it_was :
    cell.standard { year := 1980, month := 8, day := 13 } = cell.standard r80first ∧
    cell.standard { year := 1992, month := 8, day := 28 } = cell.standard r80first ∧
    cell.standard { year := 2011, month := 9, day := 27 } = cell.standard r80first ∧
    cell.standard { year := 2024, month := 2, day := 17 } = cell.standard r80first ∧
    cell.standard { year := 2026, month := 5, day := 20 } = cell.standard r80first ∧
    cell.standard r80late = cell.standard r80first := by
  and_intros <;> rfl

/-- The cell's rule turns on no fact of its own, so the answer in the cell's own terms is the
answer to the standard question. -/
theorem no_fact_of_the_cell_changes_removal :
    cell.fire r80first {} = cell.standard r80first ∧
    cell.fire r80late {} = cell.standard r80late := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovHeadOfStateRemoval
