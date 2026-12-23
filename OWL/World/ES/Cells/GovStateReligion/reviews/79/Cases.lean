import OWL.World.ES.Cells.GovStateReligion.Encoding

/-!
# Spain's state religion: the cases of review 79

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Constitution of 1978,
articles 14, 16, 23 and 61, its repealing provision and its final provision, and the organic law
on religious freedom of 1980, article 1 and its repealing provision, as the text mirror holds
them.
-/

namespace OWL.World.ES.Cells.GovStateReligion

open OWL OWL.Topics.Gov.StateReligion.V1

/-- The day the Constitution was published and came into force, 29 December 1978. -/
def r79first : Date := { year := 1978, month := 12, day := 29 }

/-- The last day before the mirror's date for the organic law on religious freedom. -/
def r79before : Date := { year := 1980, month := 8, day := 12 }

/-- The day the mirror dates the organic law on religious freedom from, 13 August 1980. -/
def r79organic : Date := { year := 1980, month := 8, day := 13 }

/-- A day in December 2026, in the month the mirror's snapshots were retrieved. -/
def r79late : Date := { year := 2026, month := 12, day := 1 }

/-- Article 16.3 of the Constitution: «Ninguna confesión tendrá carácter estatal.» The State has
no official religion. The same paragraph names the Catholic Church, and only as one of the
confessions with which the public powers keep relations of cooperation. -/
theorem no_confession_is_of_the_state :
    (cell.standard r79late).2.value?.map (·.religion.value?) = some (some none) := by
  and_intros <;> rfl

/-- Article 16.3 is in the Constitution's first wording, so the State has had no official
religion since the day the Constitution came into force. -/
theorem no_state_religion_from_the_day_of_publication :
    (cell.standard r79first).2.value?.map (·.religion.value?) = some (some none) ∧
    (cell.standard r79before).2.value?.map (·.religion.value?) = some (some none) := by
  and_intros <;> rfl

/-- The Constitution says in words that no confession is of the State, so the answer for the
religion is determined on every day the cell covers, and not a "no rule" that rests on
searches. -/
theorem religion_rests_on_words_and_not_on_silence :
    (cell.standard r79first).2.value?.map (·.religion.isDetermined) = some true ∧
    (cell.standard r79organic).2.value?.map (·.religion.isDetermined) = some true ∧
    (cell.standard r79late).2.value?.map (·.religion.isDetermined) = some true := by
  and_intros <;> rfl

/-- Article 1.2 of the organic law on religious freedom: «No podrán alegarse motivos religiosos
para impedir a nadie el ejercicio de cualquier trabajo o actividad o el desempeño de cargos o
funciones públicas.» A text forbids a belief as a requirement for a public office, so the list of
tests is empty, from the day the mirror dates the law. -/
theorem no_office_requires_a_belief_under_the_organic_law :
    (cell.standard r79organic).2.value?.map (·.tests.value?) = some (some []) ∧
    (cell.standard r79late).2.value?.map (·.tests.value?) = some (some []) := by
  and_intros <;> rfl

/-- Article 61.1 has the King take an oath to carry out his functions faithfully and to keep the
Constitution and the laws. The oath names no belief, and no article of the Crown's title asks one
of the King, so no reading gives a test for the head of state. -/
theorem no_test_for_the_king :
    ¬ ((cell.standard r79first).2.value?.map
        (·.tests.value?.map (·.any fun t => t.office == .headOfState)) = some (some true)) ∧
    ¬ ((cell.standard r79late).2.value?.map
        (·.tests.value?.map (·.any fun t => t.office == .headOfState)) = some (some true)) := by
  decide +kernel

/-- The final provision brings the Constitution into force on the day it is published, which the
mirror dates 29 December 1978. The day before is outside what the cell covers, and the day itself
is not. -/
theorem eve_of_the_constitution_is_before_the_cell :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    ¬ ((cell.standard r79first).1 = "outside-coverage") := by
  decide +kernel

/-- The Constitution's four later wordings in the mirror are of articles 13, 135, 49 and 69,
from 28 August 1992, 27 September 2011, 17 February 2024 and 20 May 2026, and the mirror holds one
wording of the organic law. None touches articles 14, 16 or 23, so the answer on each of those
days is the answer of 13 August 1980. -/
theorem later_wordings_leave_the_answer_as_it_was :
    cell.standard { year := 1992, month := 8, day := 28 } = cell.standard r79organic ∧
    cell.standard { year := 2011, month := 9, day := 27 } = cell.standard r79organic ∧
    cell.standard { year := 2024, month := 2, day := 17 } = cell.standard r79organic ∧
    cell.standard { year := 2026, month := 5, day := 20 } = cell.standard r79organic ∧
    cell.standard r79late = cell.standard r79organic := by
  and_intros <;> rfl

/-- The cell's rule turns on no fact of its own, so the answer in the cell's own terms is the
answer to the standard question. -/
theorem no_fact_of_the_cell_changes_the_answer :
    cell.fire r79first {} = cell.standard r79first ∧
    cell.fire r79organic {} = cell.standard r79organic ∧
    cell.fire r79late {} = cell.standard r79late := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovStateReligion
