import OWL.World.CU.Cells.GovOfficeEligibilityAge.Encoding

/-!
# Cuba's eligibility age for office: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovOfficeEligibilityAge

open OWL OWL.Topics.Gov.Office.EligibilityAge.V1

/-- The Constitution's first day. -/
def firstDay : Date := { year := 2019, month := 4, day := 10 }

/-- The day before the Ley Electoral. -/
def lastBefore : Date := { year := 2019, month := 7, day := 12 }

/-- The first day of the Ley Electoral. -/
def electoralDay : Date := { year := 2019, month := 7, day := 13 }

/-- The day before the Ley No. 136/2020. -/
def lastElectoral : Date := { year := 2020, month := 12, day := 23 }

/-- The first day of the Ley No. 136/2020. -/
def lawDay : Date := { year := 2020, month := 12, day := 24 }

/-- The day before the reform of article 127. -/
def lastLimit : Date := { year := 2025, month := 7, day := 17 }

/-- The first day of the reform of article 127. -/
def reformDay : Date := { year := 2025, month := 7, day := 18 }

/-- A day in December 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Under the Constitution alone, on both ends of the version: thirty-five for the President and
eighteen for a deputy. -/
theorem ages_under_the_constitution_alone :
    (cell.standard firstDay).1 = "president-and-deputies" ∧
    ((cell.standard firstDay).2.map (·.headOfState)).value? =
      some (.determined { years := 35 } [c125, c127]) ∧
    ((cell.standard firstDay).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [c207]) ∧
    (cell.standard lastBefore).1 = "president-and-deputies" ∧
    ((cell.standard lastBefore).2.map (·.headOfState)).value? =
      some (.determined { years := 35 } [c125, c127]) ∧
    ((cell.standard lastBefore).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [c207]) := by
  and_intros <;> rfl

/-- The Ley Electoral repeats both ages, from its first day to the day before the next law. -/
theorem ages_under_the_electoral_law :
    (cell.standard electoralDay).1 = "president-and-deputies" ∧
    ((cell.standard electoralDay).2.map (·.headOfState)).value? =
      some (.determined { years := 35 } [c125, c127, e11president]) ∧
    ((cell.standard electoralDay).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [c207, e11deputy]) ∧
    (cell.standard lastElectoral).1 = "president-and-deputies" ∧
    ((cell.standard lastElectoral).2.map (·.headOfState)).value? =
      some (.determined { years := 35 } [c125, c127, e11president]) ∧
    ((cell.standard lastElectoral).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [c207, e11deputy]) := by
  and_intros <;> rfl

/-- The Ley No. 136/2020 repeats the President's age, until the day before the reform. -/
theorem ages_under_the_law_on_the_president :
    (cell.standard lawDay).1 = "president-and-deputies" ∧
    ((cell.standard lawDay).2.map (·.headOfState)).value? =
      some (.determined { years := 35 } [c125, c127, e11president, p7]) ∧
    ((cell.standard lawDay).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [c207, e11deputy]) ∧
    (cell.standard lastLimit).1 = "president-and-deputies" ∧
    ((cell.standard lastLimit).2.map (·.headOfState)).value? =
      some (.determined { years := 35 } [c125, c127, e11president, p7]) ∧
    ((cell.standard lastLimit).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [c207, e11deputy]) := by
  and_intros <;> rfl

/-- The reform keeps the thirty-five years, in the new wording of article 127. -/
theorem ages_since_the_reform :
    (cell.standard reformDay).1 = "president-and-deputies" ∧
    ((cell.standard reformDay).2.map (·.headOfState)).value? =
      some (.determined { years := 35 } [c125, c127reformed, e11president, p7]) ∧
    ((cell.standard reformDay).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [c207, e11deputy]) ∧
    (cell.standard day2026).1 = "president-and-deputies" ∧
    ((cell.standard day2026).2.map (·.headOfState)).value? =
      some (.determined { years := 35 } [c125, c127reformed, e11president, p7]) ∧
    ((cell.standard day2026).2.map (·.lowerChamber)).value? =
      some (.determined { years := 18 } [c207, e11deputy]) := by
  and_intros <;> rfl

/-- The Assembly is the only chamber, so there is no upper one, in every version. -/
theorem no_upper_chamber :
    ((cell.standard firstDay).2.map (·.upperChamber)).value? =
      some (.notApplicable "The Asamblea Nacional del Poder Popular is the only body with \
        legislative power, and has a single chamber, made up of deputies." [c103, c104]) ∧
    ((cell.standard electoralDay).2.map (·.upperChamber)).value? =
      some (.notApplicable "The Asamblea Nacional del Poder Popular is the only body with \
        legislative power, and has a single chamber, made up of deputies." [c103, c104]) ∧
    ((cell.standard lawDay).2.map (·.upperChamber)).value? =
      some (.notApplicable "The Asamblea Nacional del Poder Popular is the only body with \
        legislative power, and has a single chamber, made up of deputies." [c103, c104]) ∧
    ((cell.standard reformDay).2.map (·.upperChamber)).value? =
      some (.notApplicable "The Asamblea Nacional del Poder Popular is the only body with \
        legislative power, and has a single chamber, made up of deputies." [c103, c104]) := by
  and_intros <;> rfl

/-- Nothing stands in the way of the standard answer, in every version. -/
theorem standard_answer_is_whole :
    blockersOf (cell.standard firstDay).2 = [] ∧
    blockersOf (cell.standard electoralDay).2 = [] ∧
    blockersOf (cell.standard lawDay).2 = [] ∧
    blockersOf (cell.standard reformDay).2 = [] := by
  and_intros <;> rfl

/-- A person past sixty cannot be elected President for a first period, which the answer has no form
for. They may still be a deputy from eighteen. -/
theorem past_sixty_barred_before_the_law_on_the_president :
    (cell.fire firstDay { pastSixty := true, accession := .firstPeriod }).1 =
      "past-sixty-first-period" ∧
    ((cell.fire firstDay { pastSixty := true, accession := .firstPeriod }).2.map
      (·.headOfState)).value? = some (.undetermined [barred]) ∧
    ((cell.fire firstDay { pastSixty := true, accession := .firstPeriod }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207]) ∧
    (cell.fire lastBefore { pastSixty := true, accession := .firstPeriod }).1 =
      "past-sixty-first-period" ∧
    ((cell.fire lastBefore { pastSixty := true, accession := .firstPeriod }).2.map
      (·.headOfState)).value? = some (.undetermined [barred]) ∧
    ((cell.fire lastBefore { pastSixty := true, accession := .firstPeriod }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207]) ∧
    (cell.fire electoralDay { pastSixty := true, accession := .firstPeriod }).1 =
      "past-sixty-first-period" ∧
    ((cell.fire electoralDay { pastSixty := true, accession := .firstPeriod }).2.map
      (·.headOfState)).value? = some (.undetermined [barred]) ∧
    ((cell.fire electoralDay { pastSixty := true, accession := .firstPeriod }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207, e11deputy]) ∧
    (cell.fire lastElectoral { pastSixty := true, accession := .firstPeriod }).1 =
      "past-sixty-first-period" ∧
    ((cell.fire lastElectoral { pastSixty := true, accession := .firstPeriod }).2.map
      (·.headOfState)).value? = some (.undetermined [barred]) ∧
    ((cell.fire lastElectoral { pastSixty := true, accession := .firstPeriod }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207, e11deputy]) := by
  and_intros <;> rfl

/-- The bar holds under the Ley No. 136/2020, up to the day before the reform. -/
theorem past_sixty_barred_until_the_reform :
    (cell.fire lawDay { pastSixty := true, accession := .firstPeriod }).1 =
      "past-sixty-first-period" ∧
    ((cell.fire lawDay { pastSixty := true, accession := .firstPeriod }).2.map
      (·.headOfState)).value? = some (.undetermined [barred]) ∧
    ((cell.fire lawDay { pastSixty := true, accession := .firstPeriod }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207, e11deputy]) ∧
    (cell.fire lastLimit { pastSixty := true, accession := .firstPeriod }).1 =
      "past-sixty-first-period" ∧
    ((cell.fire lastLimit { pastSixty := true, accession := .firstPeriod }).2.map
      (·.headOfState)).value? = some (.undetermined [barred]) ∧
    ((cell.fire lastLimit { pastSixty := true, accession := .firstPeriod }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207, e11deputy]) := by
  and_intros <;> rfl

/-- From the reform's first day, whether the limit that the two laws print still binds is left to a
person. -/
theorem past_sixty_left_open_by_the_reform :
    (cell.fire reformDay { pastSixty := true, accession := .firstPeriod }).1 =
      "past-sixty-first-period" ∧
    ((cell.fire reformDay { pastSixty := true, accession := .firstPeriod }).2.map
      (·.headOfState)).value? = some (.undetermined [limitAfterReform]) ∧
    ((cell.fire reformDay { pastSixty := true, accession := .firstPeriod }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207, e11deputy]) ∧
    (cell.fire day2026 { pastSixty := true, accession := .firstPeriod }).1 =
      "past-sixty-first-period" ∧
    ((cell.fire day2026 { pastSixty := true, accession := .firstPeriod }).2.map
      (·.headOfState)).value? = some (.undetermined [limitAfterReform]) ∧
    ((cell.fire day2026 { pastSixty := true, accession := .firstPeriod }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207, e11deputy]) := by
  and_intros <;> rfl

/-- The limit is only for a first period: a person past sixty who would serve a second one has the
general answer, in every version. -/
theorem past_sixty_second_period_has_the_general_answer :
    (cell.fire firstDay { pastSixty := true, accession := .secondPeriod }).1 =
      "president-and-deputies" ∧
    ((cell.fire firstDay { pastSixty := true, accession := .secondPeriod }).2.value?.map
      (·.headOfState.value?)) = some (some { years := 35 }) ∧
    (cell.fire electoralDay { pastSixty := true, accession := .secondPeriod }).1 =
      "president-and-deputies" ∧
    ((cell.fire electoralDay { pastSixty := true, accession := .secondPeriod }).2.value?.map
      (·.headOfState.value?)) = some (some { years := 35 }) ∧
    (cell.fire lawDay { pastSixty := true, accession := .secondPeriod }).1 =
      "president-and-deputies" ∧
    ((cell.fire lawDay { pastSixty := true, accession := .secondPeriod }).2.value?.map
      (·.headOfState.value?)) = some (some { years := 35 }) ∧
    (cell.fire reformDay { pastSixty := true, accession := .secondPeriod }).1 =
      "president-and-deputies" ∧
    ((cell.fire reformDay { pastSixty := true, accession := .secondPeriod }).2.value?.map
      (·.headOfState.value?)) = some (some { years := 35 }) := by
  and_intros <;> rfl

/-- The President of the National Assembly who takes the office in the interim: thirty-five or
eighteen is left to a person, in every version. A deputy's age stays eighteen. -/
theorem interim_president_left_open :
    (cell.fire firstDay { pastSixty := false, accession := .interim }).1 =
      "interim-president" ∧
    ((cell.fire firstDay { pastSixty := false, accession := .interim }).2.map
      (·.headOfState)).value? = some (.undetermined [interimAge]) ∧
    ((cell.fire firstDay { pastSixty := false, accession := .interim }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207]) ∧
    (cell.fire electoralDay { pastSixty := false, accession := .interim }).1 =
      "interim-president" ∧
    ((cell.fire electoralDay { pastSixty := false, accession := .interim }).2.map
      (·.headOfState)).value? = some (.undetermined [interimAge]) ∧
    ((cell.fire electoralDay { pastSixty := false, accession := .interim }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207, e11deputy]) ∧
    (cell.fire lawDay { pastSixty := false, accession := .interim }).1 =
      "interim-president" ∧
    ((cell.fire lawDay { pastSixty := false, accession := .interim }).2.map
      (·.headOfState)).value? = some (.undetermined [interimAge]) ∧
    ((cell.fire lawDay { pastSixty := false, accession := .interim }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207, e11deputy]) ∧
    (cell.fire reformDay { pastSixty := false, accession := .interim }).1 =
      "interim-president" ∧
    ((cell.fire reformDay { pastSixty := false, accession := .interim }).2.map
      (·.headOfState)).value? = some (.undetermined [interimAge]) ∧
    ((cell.fire reformDay { pastSixty := false, accession := .interim }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207, e11deputy]) := by
  and_intros <;> rfl

/-- The limit of sixty is to be elected, so past sixty the interim holder keeps their own branch, in
every version. -/
theorem interim_president_past_sixty_is_not_barred :
    (cell.fire firstDay { pastSixty := true, accession := .interim }).1 =
      "interim-president" ∧
    ((cell.fire firstDay { pastSixty := true, accession := .interim }).2.map
      (·.headOfState)).value? = some (.undetermined [interimAge]) ∧
    ((cell.fire firstDay { pastSixty := true, accession := .interim }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207]) ∧
    (cell.fire electoralDay { pastSixty := true, accession := .interim }).1 =
      "interim-president" ∧
    ((cell.fire electoralDay { pastSixty := true, accession := .interim }).2.map
      (·.headOfState)).value? = some (.undetermined [interimAge]) ∧
    ((cell.fire electoralDay { pastSixty := true, accession := .interim }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207, e11deputy]) ∧
    (cell.fire lawDay { pastSixty := true, accession := .interim }).1 =
      "interim-president" ∧
    ((cell.fire lawDay { pastSixty := true, accession := .interim }).2.map
      (·.headOfState)).value? = some (.undetermined [interimAge]) ∧
    ((cell.fire lawDay { pastSixty := true, accession := .interim }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207, e11deputy]) ∧
    (cell.fire reformDay { pastSixty := true, accession := .interim }).1 =
      "interim-president" ∧
    ((cell.fire reformDay { pastSixty := true, accession := .interim }).2.map
      (·.headOfState)).value? = some (.undetermined [interimAge]) ∧
    ((cell.fire reformDay { pastSixty := true, accession := .interim }).2.map
      (·.lowerChamber)).value? = some (.determined { years := 18 } [c207, e11deputy]) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovOfficeEligibilityAge
