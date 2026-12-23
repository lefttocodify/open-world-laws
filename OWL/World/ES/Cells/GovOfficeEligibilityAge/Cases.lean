import OWL.World.ES.Cells.GovOfficeEligibilityAge.Encoding

/-!
# Spain's eligibility age for office: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovOfficeEligibilityAge

open OWL OWL.Topics.Gov.Office.EligibilityAge.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- From the Constitution's first day a Diputado must be eighteen: the decree of 1977 makes eligible
the Spaniards of age, and the Constitution sets the age of majority at eighteen. -/
theorem the_congreso_from_eighteen_under_the_decree_of_1977 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "cortes-generales" ∧
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [d3, c12, cdt8, c68]) ∧
    ((cell.standard { year := 1985, month := 6, day := 20 }).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [d3, c12, cdt8, c68]) := by
  and_intros <;> rfl

/-- The same age for the Senadores the voters elect, and nothing stands in the way of the answer. -/
theorem the_senado_from_eighteen_under_the_decree_of_1977 :
    ((cell.standard { year := 1978, month := 12, day := 29 }).2.map (·.upperChamber)).value? =
      some (.determined { years := 18 } [d3, c12, cdt8, c69]) ∧
    ((cell.standard { year := 1985, month := 6, day := 20 }).2.map (·.upperChamber)).value? =
      some (.determined { years := 18 } [d3, c12, cdt8, c69]) ∧
    blockersOf (cell.standard { year := 1978, month := 12, day := 29 }).2 = [] := by
  and_intros <;> rfl

/-- The age of a Senador that an Autonomous Community designates waits for the Statutes of Autonomy
in both versions, and the Congreso's stays eighteen. -/
theorem a_designated_senador_waits_for_the_statutes :
    (cell.fire { year := 1985, month := 6, day := 20 } { designated := true }).1 =
      "senador-designado" ∧
    ((cell.fire { year := 1985, month := 6, day := 20 } { designated := true }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [d3, c12, cdt8, c68]) ∧
    ((cell.fire { year := 1985, month := 6, day := 20 } { designated := true }).2.map
      (·.upperChamber)).value? = some (.undetermined [statutes]) ∧
    (cell.fire { year := 1985, month := 6, day := 21 } { designated := true }).1 =
      "senador-designado" ∧
    ((cell.fire { year := 1985, month := 6, day := 21 } { designated := true }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [l6, c12, l1, c68]) ∧
    ((cell.fire { year := 1985, month := 6, day := 21 } { designated := true }).2.map
      (·.upperChamber)).value? = some (.undetermined [statutes]) ∧
    (cell.fire day2026 { designated := true }).1 = "senador-designado" := by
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
