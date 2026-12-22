import OWL.World.ZZ.Cells.GovLegislatureDissolution.Encoding

/-!
# Zedland's dissolution of the Assembly: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovLegislatureDissolution

open OWL OWL.Topics.Gov.Legislature.Dissolution.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The President dissolves, for any reason, on the Prime Minister's proposal. -/
theorem the_president_on_the_prime_ministers_proposal :
    (cell.standard day2026).2.value?.map (·.ways.value?) =
      some (some
        [ { ground := .discretion
            steps := [.initiative [.actor .headOfGovernment], .decision .headOfState] } ]) := by
  and_intros <;> rfl

/-- Not within a year of the election, nor during an emergency; the topic compares the bars as a
set and a year as twelve months. -/
theorem not_in_the_first_year_nor_in_an_emergency :
    (cell.standard day2026).2.value?.map (·.bars.value?) =
      some (some [.afterElection { count := 1, unit := .year }, .emergency]) ∧
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { ways := a.ways
        bars := .determined [.emergency, .afterElection { count := 12, unit := .month }]
          [a26bars] }) = some true := by
  and_intros <;> rfl

/-- The answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The way is open for any reason: the same steps on a stated ground only would be a different
answer. -/
theorem for_any_reason :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { ways := .determined
          [ { ground := .stated
              steps := [.initiative [.actor .headOfGovernment], .decision .headOfState] } ]
          [a26]
        bars := a.bars }) = some false := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovLegislatureDissolution
