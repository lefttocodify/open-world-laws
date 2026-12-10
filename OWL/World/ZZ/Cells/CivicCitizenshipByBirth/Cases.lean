import OWL.World.ZZ.Cells.CivicCitizenshipByBirth.Encoding

/-!
# Zedland's citizenship by birth: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicCitizenshipByBirth

open OWL OWL.Topics.Civic.Citizenship.ByBirth.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Birth in Zedland makes a citizen only on a condition about the parents. -/
theorem soil_is_conditional :
    ((cell.standard day2026).2.map (·.soil)).value? = some (.determined .conditional [s2]) := by
  decide +kernel

/-- Descent runs through either parent, and both answers cite section 3. -/
theorem descent_through_either_parent :
    ((cell.standard day2026).2.map (·.throughMother)).value? = some (.determined true [s3]) ∧
    ((cell.standard day2026).2.map (·.throughFather)).value? = some (.determined true [s3]) := by
  decide +kernel

/-- Zedland's answer is not the same as one where every child born on the territory is a citizen.
-/
theorem not_the_same_as_unconditional_soil :
    Same.same (cell.standard day2026).2
      (.determined
        { soil := .determined .unconditional [s2]
          throughMother := .determined true [s3]
          throughFather := .determined true [s3] }
        [s2, s3]) = false := by
  decide +kernel

/-- The day before the Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 1999, month := 9, day := 30 }).1 = "outside-coverage" := by
  decide

end OWL.World.ZZ.Cells.CivicCitizenshipByBirth
