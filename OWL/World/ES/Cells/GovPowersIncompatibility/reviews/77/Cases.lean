import OWL.World.ES.Cells.GovPowersIncompatibility.Encoding

/-!
# Spain's incompatible offices: the cases of review 77

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978 as
the text mirror holds it: articles 70, 98, 127 and 159, its eighth transitional provision and its
final provision.
-/

namespace OWL.World.ES.Cells.GovPowersIncompatibility

open OWL OWL.Topics.Gov.Powers.Incompatibility.V1

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r77first : Date := { year := 1978, month := 12, day := 29 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r77late : Date := { year := 2026, month := 12, day := 1 }

/-- Article 98.3 bars a member of the Government from every representative function but «las
propias del mandato parlamentario», and article 70.1 b) takes the members of the Government out
of the high officials whom the electoral law must make ineligible and incompatible. The text lets
one person be a member of the Government and of the Cortes Generales. -/
theorem member_of_the_government_may_sit_in_the_cortes :
    (cell.standard r77late).2.value?.map (·.ministerInLegislature.value?) =
      some (some .allowed) := by
  and_intros <;> rfl

/-- No text makes a member of the Government sit in the Cortes Generales, and none bars it: the
answer for that pair is neither `required` nor `barred`. -/
theorem a_seat_is_neither_required_nor_barred_for_a_minister :
    ¬ ((cell.standard r77late).2.value?.map (·.ministerInLegislature.value?) =
      some (some .required)) ∧
    ¬ ((cell.standard r77late).2.value?.map (·.ministerInLegislature.value?) =
      some (some .barred)) := by
  decide +kernel

/-- Article 127.1 bars a judge in active service from every other public office, article 70.1 d)
puts «los Magistrados, Jueces y Fiscales en activo» among those the electoral law must make
ineligible and incompatible, and article 159.4 makes a member of the Constitutional Court
incompatible «con todo mandato representativo». A judge may not sit in the Cortes Generales. -/
theorem judge_may_not_sit_in_the_cortes :
    (cell.standard r77late).2.value?.map (·.judgeInLegislature.value?) =
      some (some .barred) := by
  and_intros <;> rfl

/-- Article 127.1 bars a judge in active service from every other public office, and article
159.4 makes a member of the Constitutional Court incompatible «con los cargos políticos o
administrativos». A judge may not be a member of the Government. -/
theorem judge_may_not_be_a_member_of_the_government :
    (cell.standard r77late).2.value?.map (·.judgeInGovernment.value?) =
      some (some .barred) := by
  and_intros <;> rfl

/-- The three answers hold from the first day. The eighth transitional provision applies the
exception of article 70.1 b) for the members of the Government directly, even before an electoral
law. -/
theorem three_pairs_on_the_day_of_publication :
    (cell.standard r77first).2.value?.map (·.ministerInLegislature.value?) =
      some (some .allowed) ∧
    (cell.standard r77first).2.value?.map (·.judgeInLegislature.value?) =
      some (some .barred) ∧
    (cell.standard r77first).2.value?.map (·.judgeInGovernment.value?) =
      some (some .barred) := by
  and_intros <;> rfl

/-- The answer leaves nothing open: no gap, no missing fact and no point left to a person.
Article 127.2 asks a law for a regime that secures «la total independencia» of the judges, but the
bars of articles 127.1, 70.1 d) and 159.4 are written in the Constitution itself and do not turn
on that standard. -/
theorem incompatibility_answer_leaves_nothing_open :
    isPartial (cell.standard r77first).2 = false ∧ humanPoints (cell.standard r77first).2 = [] ∧
    isPartial (cell.standard r77late).2 = false ∧ humanPoints (cell.standard r77late).2 = [] := by
  and_intros <;> rfl

/-- The final provision brings the Constitution into force on the day it is published, which the
mirror dates 29 December 1978. The day before is outside what the cell covers, and the day itself
is not. -/
theorem eve_of_publication_is_before_the_cell :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    ¬ ((cell.standard r77first).1 = "outside-coverage") := by
  decide +kernel

/-- The Constitution's four later wordings in the mirror are of articles 13, 135, 49 and 69,
from 28 August 1992, 27 September 2011, 17 February 2024 and 20 May 2026. None touches articles
70, 98, 127 or 159, so the answer on each of those days is the answer of the first day. -/
theorem later_wordings_leave_the_three_pairs_as_they_were :
    cell.standard { year := 1992, month := 8, day := 28 } = cell.standard r77first ∧
    cell.standard { year := 2011, month := 9, day := 27 } = cell.standard r77first ∧
    cell.standard { year := 2024, month := 2, day := 17 } = cell.standard r77first ∧
    cell.standard { year := 2026, month := 5, day := 20 } = cell.standard r77first ∧
    cell.standard r77late = cell.standard r77first := by
  and_intros <;> rfl

/-- The cell's rule turns on no fact of its own, so the answer in the cell's own terms is the
answer to the standard question. -/
theorem no_fact_of_the_cell_changes_the_three_pairs :
    cell.fire r77first {} = cell.standard r77first ∧
    cell.fire r77late {} = cell.standard r77late := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovPowersIncompatibility
