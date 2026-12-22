import OWL.World.ES.Cells.GovStateReligion.Encoding

/-!
# Spain's state religion: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovStateReligion

open OWL OWL.Topics.Gov.StateReligion.V1

/-- A day in 2026, after the newest wording of each text that the mirror holds. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- A day in 1979, under the Constitution alone. -/
def day1979 : Date := { year := 1979, month := 6, day := 1 }

/-- No confession has the character of the State, so the State has no religion. -/
theorem no_state_religion :
    (cell.standard day2026).2.value?.map (·.religion.value?) = some (some none) := by
  and_intros <;> rfl

/-- No office may require its holder to profess a religion: the list of tests is empty, as the
Organic Law forbids keeping anyone from a public office on religious grounds. -/
theorem no_test_for_any_office :
    (cell.standard day2026).2.value?.map (·.tests.value?) = some (some []) := by
  and_intros <;> rfl

/-- Nothing in the answer is left open or to a person. -/
theorem nothing_left_open :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- Under the Constitution alone the State had no religion either. -/
theorem no_state_religion_in_1979 :
    (cell.standard day1979).2.value?.map (·.religion.value?) = some (some none) := by
  and_intros <;> rfl

/-- Under the Constitution alone, whether an office could require its holder to profess a
religion is left to a person, and Law 44/1967, in force then, is missing from the mirror. -/
theorem a_belief_for_an_office_was_open_in_1979 :
    (cell.standard day1979).2.value?.map (·.tests.stops) =
      some [.human a16declare "obligado a declarar sobre su ideología, religión o creencias"
        "Whether articles 14 and 16.2, with article 23.2, forbid an office to require its \
          holder to profess a religion: no article requires a belief for any office, and none \
          forbids such a requirement in so many words.",
        .gap "Law 44/1967 of 28 June, which was in force until the repealing provision of the \
          Organic Law on religious freedom repealed it, and which the text mirror does not \
          hold"] ∧
    isPartial (cell.standard day1979).2 = true := by
  and_intros <;> rfl

/-- The first day the Constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "no-state-confession" := by
  and_intros <;> rfl

/-- The last day before the Organic Law came into force is still under the Constitution alone. -/
theorem last_day_before_the_organic_law :
    (cell.standard { year := 1980, month := 8, day := 12 }).1 = "no-state-confession" ∧
    (cell.standard { year := 1980, month := 8, day := 12 }).2.value?.map (·.tests.value?) =
      some none := by
  and_intros <;> rfl

/-- From the day the Organic Law came into force, no office may require a belief. -/
theorem first_day_of_the_organic_law :
    (cell.standard { year := 1980, month := 8, day := 13 }).1 = "no-religious-test" ∧
    (cell.standard { year := 1980, month := 8, day := 13 }).2.value?.map (·.tests.value?) =
      some (some []) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovStateReligion
