import OWL.World.ZZ.Cells.CivicAgeOfCriminalResponsibility.Encoding

/-!
# Zedland's age of criminal responsibility: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicAgeOfCriminalResponsibility

open OWL OWL.Topics.Civic.AgeOfCriminalResponsibility.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- No one under 12 can be charged with any offence. -/
theorem minimum_is_12 :
    ((cell.standard day2026).2.map (·.minimum)).value? =
      some (.determined { years := 12 } [s2, s3homicide]) := by
  and_intros <;> rfl

/-- A child of 12 or 13 can be charged with homicide only, so every offence waits until 14. -/
theorem every_offence_from_14 :
    ((cell.standard day2026).2.map (·.general)).value? =
      some (.determined { years := 14 } [s3any]) := by
  and_intros <;> rfl

/-- The presumption rests on case law, which the project does not encode: the one blocker is an
`outside` blocker of that kind, and it leaves the answer finished, not partial. -/
theorem presumption_rests_on_case_law :
    blockersOf (cell.standard day2026).2 =
      [.outside .caseLaw
        "the presumption that a child does not know an act is seriously wrong, a rule of the \
          courts that section 4 keeps"] ∧
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The Act's first day in force is covered, by the one branch the rule has. -/
theorem first_day_of_the_act :
    (cell.standard { year := 2008, month := 9, day := 1 }).1 = "youth-justice-act" := by
  and_intros <;> rfl

/-- Nothing has changed since: the answer on the Act's first day is the answer in 2026. -/
theorem same_answer_since_2008 :
    (cell.standard { year := 2008, month := 9, day := 1 }).2 = (cell.standard day2026).2 := by
  and_intros <;> rfl

/-- The day before the Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 2008, month := 8, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.CivicAgeOfCriminalResponsibility
