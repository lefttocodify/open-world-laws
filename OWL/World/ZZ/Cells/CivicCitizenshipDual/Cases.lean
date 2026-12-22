import OWL.World.ZZ.Cells.CivicCitizenshipDual.Encoding

/-!
# Zedland's dual citizenship: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicCitizenshipDual

open OWL OWL.Topics.Civic.Citizenship.Dual.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- A citizen who takes another nationality loses Zedland's unless they declare in time. -/
theorem acquiring_loses_unless_declared :
    ((cell.standard day2026).2.map (·.acquiring)).value? =
      some (.determined .losesUnless [s6]) := by
  and_intros <;> rfl

/-- The standard applicant must give up their other nationality on naturalisation. -/
theorem naturalising_gives_up :
    (cell.standard day2026).1 = "nationality-act" ∧
    ((cell.standard day2026).2.map (·.naturalising)).value? = some (.determined true [s5]) := by
  and_intros <;> rfl

/-- Two nationalities from birth may be kept: section 6 reaches only a nationality acquired of
the citizen's own will. -/
theorem two_from_birth_kept :
    ((cell.standard day2026).2.map (·.fromBirth)).value? = some (.determined true [s6]) := by
  and_intros <;> rfl

/-- An applicant whose other country does not let them give it up keeps it, and the case names
the branch it expects. -/
theorem renunciation_barred_keeps_both :
    (cell.fire day2026 { renunciationBarred := true }).1 = "renunciation-barred" ∧
    ((cell.fire day2026 { renunciationBarred := true }).2.map (·.naturalising)).value? =
      some (.determined false [s5]) := by
  and_intros <;> rfl

/-- The day before the Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 1999, month := 9, day := 30 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.CivicCitizenshipDual
