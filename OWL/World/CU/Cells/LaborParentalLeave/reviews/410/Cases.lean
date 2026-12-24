import OWL.World.CU.Cells.LaborParentalLeave.Encoding

/-!
# Cuba's parental leave: the cases of review 410

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.LaborParentalLeave

open OWL OWL.Topics.Labor.ParentalLeave.V1

/-- 13 December 2021, the day before Decree-Law 56 is held. -/
def r410_eve : Date := { year := 2021, month := 12, day := 13 }

/-- 14 December 2021, the day Decree-Law 56 is in force. -/
def r410_firstDay : Date := { year := 2021, month := 12, day := 14 }

/-- A day in 2022. -/
def r410_in2022 : Date := { year := 2022, month := 6, day := 1 }

/-- A day in 2025. -/
def r410_in2025 : Date := { year := 2025, month := 6, day := 1 }

/-- 1 December 2026. -/
def r410_dec2026 : Date := { year := 2026, month := 12, day := 1 }

/-- 6 weeks at the whole of the average pay. -/
def r410_weeks6 : Part :=
  { lasts := { count := 6, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- 8 weeks at the whole of the average pay. -/
def r410_weeks8 : Part :=
  { lasts := { count := 8, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- 12 weeks at the whole of the average pay. -/
def r410_weeks12 : Part :=
  { lasts := { count := 12, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- 6 weeks at the minimum wage of 2021, a month. -/
def r410_floor6 : Part :=
  { lasts := { count := 6, unit := .week }
    pay := .flat { amount := { minor := 210000, currency := "CUP" }, per := .month } }

/-- 12 weeks at the minimum wage of 2021, a month. -/
def r410_floor12 : Part :=
  { lasts := { count := 12, unit := .week }
    pay := .flat { amount := { minor := 210000, currency := "CUP" }, per := .month } }

/-- The minimum wage the cases suppose: 2100 pesos a month, item Primero of Resolution 29 of
2020. -/
def r410_wage : Outcome OWL.Topics.Labor.MinimumWage.V1.Answer :=
  .determined { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } }
    [{ source := "CU", provision := "goc-2020-794-ex69/primero", version := "2021-01-01"
       language := "es"
       quote := "Establecer el salario mínimo del país en 2100 pesos mensuales." }]

/-- Articles 5.2 and 6 of Decree-Law 56: six weeks before the birth and twelve after. -/
theorem r410_mother_first_day :
    (cell.standard r410_firstDay).2.value?.bind (fun a => a.mother.value?) =
      some [r410_weeks6, r410_weeks12] := by
  and_intros <;> rfl

/-- The same in 2025. -/
theorem r410_mother_in_2025 :
    (cell.standard r410_in2025).2.value?.bind (fun a => a.mother.value?) =
      some [r410_weeks6, r410_weeks12] := by
  and_intros <;> rfl

/-- The same under the Labour Code of 2026. -/
theorem r410_mother_in_2026 :
    (cell.standard r410_dec2026).2.value?.bind (fun a => a.mother.value?) =
      some [r410_weeks6, r410_weeks12] := by
  and_intros <;> rfl

/-- No text read gives the father a paid leave of his own. -/
theorem r410_father_none_2022 :
    (cell.standard r410_in2022).2.value?.map
      (fun a => Same.same a.otherParent (.noRule ["the reader's searches"] [])) = some true := by
  and_intros <;> rfl

/-- Nor does any in 2026. -/
theorem r410_father_none_2026 :
    (cell.standard r410_dec2026).2.value?.map
      (fun a => Same.same a.otherParent (.noRule ["the reader's searches"] [])) = some true := by
  and_intros <;> rfl

/-- Article 30.1: either parent may take the paid care of the child until it is one year old, a
length that no number of weeks states. -/
theorem r410_shared_2022 :
    (cell.standard r410_in2022).2.value?.map (fun a => a.shared.value?) = some none := by
  and_intros <;> rfl

/-- Article 8 as worded in 2024: until fifteen months, with no length stated either. -/
theorem r410_shared_2025 :
    (cell.standard r410_in2025).2.value?.map (fun a => a.shared.value?) = some none := by
  and_intros <;> rfl

/-- The day before is outside the cell. -/
theorem r410_day_before_is_outside :
    (cell.standard r410_eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 6.2: a multiple pregnancy gives eight weeks before the birth. -/
theorem r410_multiple :
    (cell.fire r410_in2022
      { work := .employee, multiple := true, birth := .inTime, child := .lives,
        mother := .survives, unfit := false, otherContributes := false, earns := .above,
        minimum := r410_wage }).2.value?.bind (fun a => a.mother.value?) =
      some [r410_weeks8, r410_weeks12] := by
  and_intros <;> rfl

/-- Article 22.1: six weeks after the birth where the child dies in the first four weeks. -/
theorem r410_child_dies_early :
    (cell.fire r410_in2022
      { work := .employee, multiple := false, birth := .inTime, child := .diesEarly,
        mother := .survives, unfit := false, otherContributes := false, earns := .above,
        minimum := r410_wage }).2.value?.bind (fun a => a.mother.value?) =
      some [r410_weeks6, r410_weeks6] := by
  and_intros <;> rfl

/-- Article 22.2: the benefit runs to the twelfth week where the child dies after the fourth. -/
theorem r410_child_dies_later :
    (cell.fire r410_in2022
      { work := .employee, multiple := false, birth := .inTime, child := .diesLater,
        mother := .survives, unfit := false, otherContributes := false, earns := .above,
        minimum := r410_wage }).2.value?.bind (fun a => a.mother.value?) =
      some [r410_weeks6, r410_weeks12] := by
  and_intros <;> rfl

/-- Article 21: a woman whose contract ended has the benefit of the leave. -/
theorem r410_contract_ended :
    (cell.fire r410_in2022
      { work := .ended, multiple := false, birth := .inTime, child := .lives,
        mother := .survives, unfit := false, otherContributes := false, earns := .above,
        minimum := r410_wage }).2.value?.bind (fun a => a.mother.value?) =
      some [r410_weeks6, r410_weeks12] := by
  and_intros <;> rfl

/-- The benefit of the leave is the whole average pay, above the minimum wage. -/
theorem r410_pay_between :
    (cell.fire r410_in2022
      { work := .employee, multiple := false, birth := .inTime, child := .lives,
        mother := .survives, unfit := false, otherContributes := false, earns := .between,
        minimum := r410_wage }).2.value?.bind (fun a => a.mother.value?) =
      some [r410_weeks6, r410_weeks12] := by
  and_intros <;> rfl

/-- Article 9: a benefit under the minimum wage is raised to it. -/
theorem r410_pay_below :
    (cell.fire r410_in2022
      { work := .employee, multiple := false, birth := .inTime, child := .lives,
        mother := .survives, unfit := false, otherContributes := false, earns := .below,
        minimum := r410_wage }).2.value?.bind (fun a => a.mother.value?) =
      some [r410_floor6, r410_floor12] := by
  and_intros <;> rfl

/-- Article 11.2: a woman certified unfit is paid from when she stops until the prenatal leave, a
length the question does not give. -/
theorem r410_unfit_before_leave :
    (cell.fire r410_in2022
      { work := .employee, multiple := false, birth := .inTime, child := .lives,
        mother := .survives, unfit := true, otherContributes := false, earns := .above,
        minimum := r410_wage }).2.value?.map (fun a => a.mother.value?) = some none := by
  and_intros <;> rfl

/-- Article 23: the father has the benefits the mother would have had, the second of which has no
length in weeks. -/
theorem r410_mother_dies_at_birth :
    (cell.fire r410_in2022
      { work := .employee, multiple := false, birth := .inTime, child := .lives,
        mother := .diesAtBirth, unfit := false, otherContributes := false, earns := .above,
        minimum := r410_wage }).2.value?.map (fun a => a.otherParent.value?) = some none := by
  and_intros <;> rfl

end OWL.World.CU.Cells.LaborParentalLeave
