import OWL.World.CU.Cells.GovPartiesPluralism.Encoding

/-!
# Cuba's party pluralism: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovPartiesPluralism

open OWL OWL.Topics.Gov.Parties.Pluralism.V1

/-- The standard question, on a day in 2026: one party, in the headline and once the conditions
are applied, on article 5 of the Constitution. -/
theorem one_party_in_2026 :
    (cell.standard { year := 2026, month := 12, day := 24 }).1 = "partido" ∧
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map (·.headline) =
      some (.determined .single [c5]) ∧
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map (·.effective) =
      some (.determined .single [c5]) ∧
    isPartial (cell.standard { year := 2026, month := 12, day := 24 }).2 = false := by
  and_intros <;> rfl

/-- One party is allowed from the first day of the Constitution of 2019, under the Penal Code of
1987. -/
theorem one_party_from_10_april_2019 :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "partido" ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.stops = [] ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.headline.value?) =
      some (some .single) ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.effective.value?) =
      some (some .single) := by
  and_intros <;> rfl

/-- The change of penal code changes nothing: the last day of the Ley 62/1987 and the first of the
Ley 151/2022 have the same answer and the same two kinds found. -/
theorem same_answer_under_both_penal_codes :
    (cell.standard { year := 2022, month := 11, day := 28 }).2.value?.map (·.effective) =
      some (.determined .single [c5]) ∧
    (cell.standard { year := 2022, month := 11, day := 28 }).2.value?.map (·.found) =
      some [.requiredIdeology, .leadingParty] ∧
    (cell.standard { year := 2022, month := 11, day := 29 }).2.value?.map (·.effective) =
      some (.determined .single [c5]) ∧
    (cell.standard { year := 2022, month := 11, day := 29 }).2.value?.map (·.found) =
      some [.requiredIdeology, .leadingParty] := by
  and_intros <;> rfl

/-- Two kinds are found, both on article 5: the party's ideology and its place as leading
force. -/
theorem ideology_and_leading_party_are_found :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.found) =
      some [.requiredIdeology, .leadingParty] ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (·.conditions .requiredIdeology) = some (.found .narrows [c5]) ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (·.conditions .leadingParty) = some (.found .narrows [c5]) := by
  and_intros <;> rfl

/-- The other five kinds rest on the searches. -/
theorem five_kinds_rest_on_the_searches :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (·.conditions .bannedKinds) = some (.searched bannedSearches) ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (·.conditions .compulsoryFront) = some (.searched frontSearches) ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (·.conditions .registrationThreshold) = some (.searched registrationSearches) ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (·.conditions .dissolutionGrounds) = some (.searched dissolutionSearches) ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
        (·.conditions .emergencySuspension) = some (.searched emergencySearches) := by
  and_intros <;> rfl

/-- Every kind on the checklist is accounted for, found or searched for, in its order. -/
theorem every_kind_is_accounted_for :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
        (·.accounted.map (·.1)) =
      some [.requiredIdeology, .leadingParty, .bannedKinds, .compulsoryFront,
        .registrationThreshold, .dissolutionGrounds, .emergencySuspension] := by
  and_intros <;> rfl

/-- The day before the Constitution of 2019 is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPartiesPluralism
