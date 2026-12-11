import OWL.World.ES.Cells.GovStateReligion.Encoding

/-!
# Spain's state religion: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovStateReligion

open OWL OWL.Topics.Gov.StateReligion.V1

/-- A day in 2026, after the newest wording of the Constitution that the mirror holds. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- No confession has the character of the State, so the State has no religion. -/
theorem no_state_religion :
    ((cell.standard day2026).2.value?.map (·.religion)) = some (.determined none [a16state]) := by
  decide +kernel

/-- Whether an office may require its holder to profess a religion is left to a person. -/
theorem a_belief_for_an_office_is_left_to_a_person :
    ((cell.standard day2026).2.value?.map (·.tests.stops)) =
      some [.human a16declare "obligado a declarar sobre su ideología, religión o creencias"
        "Whether articles 14 and 16.2, with article 23.2, forbid an office to require its \
          holder to profess a religion: no article requires a belief for any office, and none \
          forbids such a requirement in so many words."] := by
  decide +kernel

/-- Nothing in the answer is a gap: the one open point is a person's. -/
theorem answer_has_no_gap :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 ≠ [] := by
  decide +kernel

/-- The first day the Constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "no-state-confession" := by
  decide

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  decide +kernel

end OWL.World.ES.Cells.GovStateReligion
