import OWL.World.ZZ.Cells.CivicVotingAge.Encoding

/-!
# Zedland's voting age: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicVotingAge

open OWL OWL.Topics.Civic.VotingAge.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- A citizen votes for President from 18, as section 2 says. -/
theorem president_from_18 :
    ((cell.standard day2026).2.map (·.headOfState)).value? =
      some (.determined { years := 18 } [s2]) := by
  and_intros <;> rfl

/-- A citizen votes for the Assembly from 18, the same section. -/
theorem assembly_from_18 :
    ((cell.standard day2026).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [s2]) := by
  and_intros <;> rfl

/-- There is no upper chamber to elect: the Assembly has a single chamber. -/
theorem no_upper_chamber :
    ((cell.standard day2026).2.map (·.upperChamber)).value? =
      some (.notApplicable "The Assembly has a single chamber." [c20]) := by
  and_intros <;> rfl

/-- The age must be reached on the day of the vote. -/
theorem reckoned_on_the_day :
    ((cell.standard day2026).2.map (·.reckoned)).value? = some (.determined .onTheDay [s2]) := by
  and_intros <;> rfl

/-- Nothing in the answer is left open or to a person. -/
theorem nothing_left_open :
    blockersOf (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the Elections Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 2005, month := 6, day := 30 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.CivicVotingAge
