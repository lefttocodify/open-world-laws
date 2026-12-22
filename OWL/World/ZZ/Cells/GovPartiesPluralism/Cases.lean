import OWL.World.ZZ.Cells.GovPartiesPluralism.Encoding

/-!
# Zedland's party pluralism: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovPartiesPluralism

open OWL OWL.Topics.Gov.Parties.Pluralism.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The headline allows several parties. -/
theorem headline_allows_several_parties :
    ((cell.standard day2026).2.value?.map (·.headline.value?)) = some (some .several) := by
  and_intros <;> rfl

/-- Once the conditions are taken into account, several parties are still allowed. -/
theorem effective_answer_is_several_parties :
    ((cell.standard day2026).2.value?.map (·.effective.value?)) = some (some .several) := by
  and_intros <;> rfl

/-- Three kinds on the checklist are found, in checklist order. -/
theorem three_conditions_found :
    ((cell.standard day2026).2.value?.map (·.found)) =
      some [.bannedKinds, .registrationThreshold, .emergencySuspension] := by
  and_intros <;> rfl

/-- Registration needs 500 members: section 4 of the Political Parties Act narrows the headline. -/
theorem registration_threshold_narrows :
    conditions .registrationThreshold = .found .narrows [p4] := by
  and_intros <;> rfl

/-- Emergency law can suspend any party. -/
theorem emergency_law_suspends :
    conditions .emergencySuspension = .found .suspends [e12] := by
  and_intros <;> rfl

/-- Every kind on the checklist is accounted for, found or searched for, in its order. -/
theorem every_kind_is_accounted_for :
    ((cell.standard day2026).2.value?.map (·.accounted.map (·.1))) =
      some [.requiredIdeology, .leadingParty, .bannedKinds, .compulsoryFront,
        .registrationThreshold, .dissolutionGrounds, .emergencySuspension] := by
  and_intros <;> rfl

/-- The day before the Political Parties Act came into force is a gap. -/
theorem day_before_the_party_act_is_a_gap :
    (cell.standard { year := 2015, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovPartiesPluralism
