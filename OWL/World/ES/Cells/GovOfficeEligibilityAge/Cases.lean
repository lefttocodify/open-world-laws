import OWL.World.ES.Cells.GovOfficeEligibilityAge.Encoding

/-!
# Spain's eligibility age for office: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovOfficeEligibilityAge

open OWL OWL.Topics.Gov.Office.EligibilityAge.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Until the electoral law, elections follow the earlier electoral rules, which the mirror does
not hold: both chambers are a gap on the Constitution's first day and on 20 June 1985. -/
theorem the_earlier_rules_are_a_gap_until_20_june_1985 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "cortes-generales" ∧
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.map
      (·.lowerChamber)).value? = some (.undetermined [decree1977]) ∧
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.map
      (·.upperChamber)).value? = some (.undetermined [decree1977]) ∧
    ((cell.standard { year := 1985, month := 6, day := 20 }).2.map
      (·.lowerChamber)).value? = some (.undetermined [decree1977]) := by
  and_intros <;> rfl

/-- The King is the head of state and the Crown is hereditary, so there is no elected head of
state, in both versions. -/
theorem no_elected_head_of_state :
    [((cell.standard { year := 1978, month := 12, day := 29 }).2.map (·.headOfState)).value?,
      ((cell.standard day2026).2.map (·.headOfState)).value?] =
    [some (.notApplicable "The head of state is the King, a hereditary monarch." [a56, a57]),
      some (.notApplicable "The head of state is the King, a hereditary monarch." [a56, a57])] := by
  and_intros <;> rfl

/-- On the electoral law's first day a Diputado must be eighteen: the eligible are the Spaniards
of age, and the Constitution sets the age of majority at eighteen. -/
theorem the_congreso_from_eighteen_on_21_june_1985 :
    (cell.standard { year := 1985, month := 6, day := 21 }).1 = "cortes-generales" ∧
    ((cell.standard { year := 1985, month := 6, day := 21 }).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [l6, c12, l1, c68]) := by
  and_intros <;> rfl

/-- The same age for the Senadores the voters elect. -/
theorem the_senado_from_eighteen_on_21_june_1985 :
    ((cell.standard { year := 1985, month := 6, day := 21 }).2.map (·.upperChamber)).value? =
      some (.determined { years := 18 } [l6, c12, l1, c69]) := by
  and_intros <;> rfl

/-- On a day in 2026 both chambers are eighteen, and nothing stands in the way of the answer. -/
theorem both_chambers_from_eighteen_in_2026 :
    (cell.standard day2026).1 = "cortes-generales" ∧
    ((cell.standard day2026).2.value?.map (·.lowerChamber.value?)) = some (some { years := 18 }) ∧
    ((cell.standard day2026).2.value?.map (·.upperChamber.value?)) = some (some { years := 18 }) ∧
    blockersOf (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovOfficeEligibilityAge
