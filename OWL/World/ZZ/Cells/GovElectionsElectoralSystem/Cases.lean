import OWL.World.ZZ.Cells.GovElectionsElectoralSystem.Encoding

/-!
# Zedland's electoral system: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovElectionsElectoralSystem

open OWL OWL.Topics.Gov.Elections.ElectoralSystem.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The part the whole Assembly is elected by, as the cell gives it. -/
def lists : Part :=
  { seats := .determined (.exactly 99) [a22, s3]
    formula := .proportional .dHondt
    magnitude := .determined (.exactly 11) [s3]
    threshold := .delegated (.body .electionBody) [s5, s5bounds] }

/-- One part: all 99 seats, by lists. -/
theorem one_part_by_lists :
    (cell.standard day2026).1 = "assembly" ∧
    (cell.standard day2026).2.value?.map (·.parts.value?) = some (some [lists]) := by
  and_intros <;> rfl

/-- Eleven seats in each constituency, shared by the d'Hondt method. -/
theorem eleven_seats_by_dhondt :
    lists.magnitude.value? = some (.exactly 11) ∧ lists.formula = .proportional .dHondt := by
  and_intros <;> rfl

/-- The d'Hondt method is not the Sainte-Laguë method: the same part by Sainte-Laguë would be a
different answer. -/
theorem not_sainte_lague :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { parts := .determined
          [ { seats := lists.seats
              formula := .proportional .sainteLague
              magnitude := lists.magnitude
              threshold := lists.threshold } ]
          [s4] }) = some false := by
  and_intros <;> rfl

/-- The Electoral Commission fixes the threshold before each election, so it is delegated to the
Commission and is not a share the cell can give. -/
theorem the_commission_fixes_the_threshold :
    Same.same lists.threshold (.delegated (.body .electionBody) [s5]) = true ∧
    lists.threshold.value? = none := by
  and_intros <;> rfl

/-- The answer is finished: a threshold left to the Commission is delegated, not open. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovElectionsElectoralSystem
