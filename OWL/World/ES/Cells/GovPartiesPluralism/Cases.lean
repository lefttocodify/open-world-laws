import OWL.World.ES.Cells.GovPartiesPluralism.Encoding

/-!
# Spain's party pluralism: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovPartiesPluralism

open OWL OWL.Topics.Gov.Parties.Pluralism.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Until the Organic Law 6/2002, the whole answer rests on the law then in force, which the
mirror does not hold: on the Constitution's first day and on 28 June 2002. -/
theorem the_law_then_in_force_is_a_gap_until_28_june_2002 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "partidos" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.stops = [earlier] ∧
    (cell.standard { year := 2002, month := 6, day := 28 }).2.stops = [earlier] ∧
    isPartial (cell.standard { year := 2002, month := 6, day := 28 }).2 = true := by
  and_intros <;> rfl

/-- From 29 June 2002 the headline allows several parties, and so does the effective answer. -/
theorem several_parties_from_29_june_2002 :
    (cell.standard { year := 2002, month := 6, day := 29 }).1 = "partidos" ∧
    (cell.standard { year := 2002, month := 6, day := 29 }).2.value?.map (·.headline.value?) =
      some (some .several) ∧
    (cell.standard { year := 2002, month := 6, day := 29 }).2.value?.map (·.effective.value?) =
      some (some .several) := by
  and_intros <;> rfl

/-- Under the law of 2002, three kinds on the checklist are found, in checklist order, on its
first day and on its last. -/
theorem three_kinds_found_from_29_june_2002_to_31_march_2015 :
    (cell.standard { year := 2002, month := 6, day := 29 }).2.value?.map (·.found) =
      some [.bannedKinds, .registrationThreshold, .dissolutionGrounds] ∧
    (cell.standard { year := 2015, month := 3, day := 31 }).2.value?.map (·.found) =
      some [.bannedKinds, .registrationThreshold, .dissolutionGrounds] := by
  and_intros <;> rfl

/-- Registration needs promoters who meet article 2.1 and a founding act in a public document,
and gives legal personality: article 3 as made in 2002, then as worded from 1 April 2015, with
what the statutes must hold. -/
theorem registration_needs_promoters_and_a_founding_act :
    (cell.standard { year := 2015, month := 3, day := 31 }).2.value?.map
        (·.conditions .registrationThreshold) =
      some (.found .narrows [act2002, registry2002, promoters]) ∧
    (cell.standard { year := 2015, month := 4, day := 1 }).2.value?.map
        (·.conditions .registrationThreshold) =
      some (.found .narrows [act2015, statutes2015, registry2015, promoters]) := by
  and_intros <;> rfl

/-- No party may succeed one declared illegal and dissolved, nor be an illicit association under
article 515 of the Penal Code, cited in the wording in force on each version's first day. -/
theorem banned_kinds_rest_on_the_penal_code_in_force :
    (cell.standard { year := 2015, month := 3, day := 31 }).2.value?.map
        (·.conditions .bannedKinds) =
      some (.found .narrows [successor, illicit2002, penal2000]) ∧
    (cell.standard { year := 2015, month := 4, day := 1 }).2.value?.map
        (·.conditions .bannedKinds) =
      some (.found .narrows [successor, illicit2015, penal2010]) := by
  and_intros <;> rfl

/-- The grounds of dissolution are those of article 10.2 until 31 March 2015, and from 1 April
2015 they take in the judicial extinction of article 12 bis, which the Registry enters with the
dissolutions. -/
theorem extinction_is_a_ground_from_1_april_2015 :
    (cell.standard { year := 2015, month := 3, day := 31 }).2.value?.map
        (·.conditions .dissolutionGrounds) =
      some (.found .narrows [dissolution2002, grounds2002, illegal2002]) ∧
    (cell.standard { year := 2015, month := 4, day := 1 }).1 = "partidos" ∧
    (cell.standard { year := 2015, month := 4, day := 1 }).2.value?.map
        (·.conditions .dissolutionGrounds) =
      some (.found .narrows
        [dissolution2015, grounds2015, illegal2015, extinction, entry2015]) := by
  and_intros <;> rfl

/-- No text names an ideology every party must follow, a leading party or a front, and emergency
law does not suspend parties: those kinds rest on the searches. -/
theorem four_kinds_rest_on_the_searches :
    (cell.standard day2026).2.value?.map (·.conditions .requiredIdeology) =
      some (.searched ideologySearches) ∧
    (cell.standard day2026).2.value?.map (·.conditions .leadingParty) =
      some (.searched partySearches) ∧
    (cell.standard day2026).2.value?.map (·.conditions .compulsoryFront) =
      some (.searched partySearches) ∧
    (cell.standard day2026).2.value?.map (·.conditions .emergencySuspension) =
      some (.searched emergencySearches) := by
  and_intros <;> rfl

/-- In 2026 several parties are allowed, and the same three kinds are found. -/
theorem same_in_2026 :
    (cell.standard day2026).1 = "partidos" ∧
    (cell.standard day2026).2.value?.map (·.headline.value?) = some (some .several) ∧
    (cell.standard day2026).2.value?.map (·.effective.value?) = some (some .several) ∧
    (cell.standard day2026).2.value?.map (·.found) =
      some [.bannedKinds, .registrationThreshold, .dissolutionGrounds] := by
  and_intros <;> rfl

/-- Every kind on the checklist is accounted for, found or searched for, in its order. -/
theorem every_kind_is_accounted_for :
    (cell.standard day2026).2.value?.map (·.accounted.map (·.1)) =
      some [.requiredIdeology, .leadingParty, .bannedKinds, .compulsoryFront,
        .registrationThreshold, .dissolutionGrounds, .emergencySuspension] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovPartiesPluralism
