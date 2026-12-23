import OWL.World.ES.Cells.GovPowersVeto.Encoding

/-!
# Spain's veto: the cases of review 87

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978 as
the text mirror holds it: articles 56, 62, 64, 90 and 91 and its final provision.
-/

namespace OWL.World.ES.Cells.GovPowersVeto

open OWL OWL.Topics.Gov.Powers.Veto.V1

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r87first : Date := { year := 1978, month := 12, day := 29 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r87late : Date := { year := 2026, month := 12, day := 1 }

/-- Constitution, article 91, whole: the King sanctions, promulgates and has published. -/
def r87sanction : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-91", version := "1978-12-29"
    language := "es"
    quote := "El Rey sancionará en el plazo de quince días las leyes aprobadas por las Cortes \
      Generales, y las promulgará y ordenará su inmediata publicación." }

/-- Article 91: «El Rey sancionará […] las leyes aprobadas por las Cortes Generales, y las
promulgará». The text gives the King a duty and no choice, for every law the Cortes Generales
pass, so the King has no veto: the list of kinds is empty. -/
theorem king_must_sanction_every_law :
    (cell.standard r87late).2.value?.map (·.kinds.value?) = some (some []) := by
  and_intros <;> rfl

/-- Article 91 is in the Constitution's first wording, so the King has had no veto since the day
the Constitution came into force. -/
theorem no_veto_on_the_day_of_publication :
    (cell.standard r87first).2.value?.map (·.kinds.value?) = some (some []) := by
  and_intros <;> rfl

/-- The one veto the Constitution names is the Senate's, in article 90.2, against a bill that the
Congress has passed. It is a step in passing the law and not the head of state's, so the King has
neither a veto of the whole law nor one of a part. -/
theorem senate_veto_is_not_the_kings :
    ¬ ((cell.standard r87late).2.value?.map
        (·.kinds.value?.map (·.any fun k => k == .whole)) = some (some true)) ∧
    ¬ ((cell.standard r87late).2.value?.map
        (·.kinds.value?.map (·.any fun k => k == .part)) = some (some true)) := by
  decide +kernel

/-- Where the head of state has no veto there is nothing for the legislature to override: the
topic asks for "not applicable", on the first day and in 2026. -/
theorem nothing_for_the_cortes_to_override :
    (cell.standard r87first).2.value?.map (fun a => Same.same a.override
      (.notApplicable "The King has no veto." [r87sanction])) = some true ∧
    (cell.standard r87late).2.value?.map (fun a => Same.same a.override
      (.notApplicable "The King has no veto." [r87sanction])) = some true := by
  and_intros <;> rfl

/-- Article 91 gives the King «el plazo de quince días» to sanction. The text says fifteen days
and does not say calendar or working days, and no provision in the mirror says how the
Constitution's periods of days are counted, so the time is fifteen days as the text counts
them. -/
theorem fifteen_days_as_the_text_counts_them :
    (cell.standard r87first).2.value?.map (·.time.value?) =
      some (some { count := 15, unit := .unqualifiedDay }) ∧
    (cell.standard r87late).2.value?.map (·.time.value?) =
      some (some { count := 15, unit := .unqualifiedDay }) := by
  and_intros <;> rfl

/-- Where the Constitution means calendar days it says so: article 90.3 gives the Senate «veinte
días naturales». Article 91 does not, so the fifteen days are not written as calendar days, nor
as working days of a week of five or of six. -/
theorem fifteen_days_are_not_made_calendar_or_working_days :
    ¬ ((cell.standard r87late).2.value?.map (·.time.value?) =
      some (some { count := 15, unit := .day })) ∧
    ¬ ((cell.standard r87late).2.value?.map (·.time.value?) =
      some (some { count := 15, unit := .workingDay 5 })) ∧
    ¬ ((cell.standard r87late).2.value?.map (·.time.value?) =
      some (some { count := 15, unit := .workingDay 6 })) := by
  decide +kernel

/-- The answer leaves nothing open: no gap, no missing fact and no point left to a person. -/
theorem veto_answer_leaves_nothing_open :
    isPartial (cell.standard r87first).2 = false ∧ humanPoints (cell.standard r87first).2 = [] ∧
    isPartial (cell.standard r87late).2 = false ∧ humanPoints (cell.standard r87late).2 = [] := by
  and_intros <;> rfl

/-- The final provision brings the Constitution into force on the day it is published, which the
mirror dates 29 December 1978. The day before is outside what the cell covers, and the day itself
is not. -/
theorem eve_of_the_constitution_is_before_the_veto_cell :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    ¬ ((cell.standard r87first).1 = "outside-coverage") := by
  decide +kernel

/-- The Constitution's four later wordings in the mirror are of articles 13, 135, 49 and 69,
from 28 August 1992, 27 September 2011, 17 February 2024 and 20 May 2026, and the organic law on
religious freedom, which the mirror dates 13 August 1980, says nothing on the sanction of laws.
None touches articles 62, 90 or 91, so the answer on each of those days is the answer of the
first day. -/
theorem later_wordings_leave_the_veto_answer_as_it_was :
    cell.standard { year := 1980, month := 8, day := 13 } = cell.standard r87first ∧
    cell.standard { year := 1992, month := 8, day := 28 } = cell.standard r87first ∧
    cell.standard { year := 2011, month := 9, day := 27 } = cell.standard r87first ∧
    cell.standard { year := 2024, month := 2, day := 17 } = cell.standard r87first ∧
    cell.standard { year := 2026, month := 5, day := 20 } = cell.standard r87first ∧
    cell.standard r87late = cell.standard r87first := by
  and_intros <;> rfl

/-- The cell's rule turns on no fact of its own, so the answer in the cell's own terms is the
answer to the standard question. -/
theorem no_fact_of_the_cell_changes_the_veto_answer :
    cell.fire r87first {} = cell.standard r87first ∧
    cell.fire r87late {} = cell.standard r87late := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovPowersVeto
