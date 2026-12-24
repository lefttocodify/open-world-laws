import OWL.World.CU.Cells.LaborParentalLeave.Encoding

/-!
# Cuba's parental leave: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.LaborParentalLeave

open OWL OWL.Topics.Labor.ParentalLeave.V1

/-- The first day of Decreto-Ley 56/2021. -/
def firstDay : Date := { year := 2021, month := 12, day := 14 }

/-- A day of the first version. -/
def june2022 : Date := { year := 2022, month := 6, day := 1 }

/-- The day before Decreto-Ley 71/2023. -/
def before71 : Date := { year := 2023, month := 5, day := 9 }

/-- The first day of Decreto-Ley 71/2023. -/
def from71 : Date := { year := 2023, month := 5, day := 10 }

/-- A day of the second version. -/
def june2023 : Date := { year := 2023, month := 6, day := 1 }

/-- The day before Decreto-Ley 84/2024. -/
def before84 : Date := { year := 2024, month := 5, day := 27 }

/-- The first day of Decreto-Ley 84/2024. -/
def from84 : Date := { year := 2024, month := 5, day := 28 }

/-- A day of the third version. -/
def june2025 : Date := { year := 2025, month := 6, day := 1 }

/-- The day before the Código de Trabajo of 2026. -/
def beforeCode : Date := { year := 2026, month := 9, day := 24 }

/-- The first day of the Código de Trabajo of 2026. -/
def fromCode : Date := { year := 2026, month := 9, day := 25 }

/-- A day of the fourth version. -/
def october2026 : Date := { year := 2026, month := 10, day := 1 }

/-- The minimum wage of 2021, which Cuba's minimum-wage cell is to answer. Written out here because
a cell never imports another. -/
def wageCite2021 : Cite :=
  { source := "CU", provision := "goc-2020-794-ex69/primero", version := "2021-01-01"
    language := "es"
    quote := "Establecer el salario mínimo del país en 2100 pesos mensuales." }

/-- The minimum wage from 1 July 2026, written out in the same way. -/
def wageCite2026 : Cite :=
  { source := "CU", provision := "goc-2026-393-o60/primero", version := "2026-07-01"
    language := "es"
    quote := "Actualizar el salario mínimo de la escala del país, el que queda fijado en 3 210 \
      pesos mensuales." }

/-- A minimum wage of 2,100 pesos a month, supposed for the cases. -/
def wage2021 : Outcome OWL.Topics.Labor.MinimumWage.V1.Answer :=
  .determined { rate := { amount := { minor := 210000, currency := "CUP" }, per := .month } }
    [wageCite2021]

/-- A minimum wage of 3,210 pesos a month, supposed for the cases. -/
def wage2026 : Outcome OWL.Topics.Labor.MinimumWage.V1.Answer :=
  .determined { rate := { amount := { minor := 321000, currency := "CUP" }, per := .month } }
    [wageCite2026]

/-- One week at the whole average pay. -/
def full1 : Part :=
  { lasts := { count := 1, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Two weeks at the whole average pay. -/
def full2 : Part :=
  { lasts := { count := 2, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Six weeks at the whole average pay. -/
def full6 : Part :=
  { lasts := { count := 6, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Eight weeks at the whole average pay. -/
def full8 : Part :=
  { lasts := { count := 8, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Twelve weeks at the whole average pay. -/
def full12 : Part :=
  { lasts := { count := 12, unit := .week }, pay := .share { num := 100, den := 100 } none }

/-- Six weeks at a minimum wage of 2,100 pesos a month. -/
def flat6 : Part :=
  { lasts := { count := 6, unit := .week }
    pay := .flat { amount := { minor := 210000, currency := "CUP" }, per := .month } }

/-- Twelve weeks at a minimum wage of 2,100 pesos a month. -/
def flat12 : Part :=
  { lasts := { count := 12, unit := .week }
    pay := .flat { amount := { minor := 210000, currency := "CUP" }, per := .month } }

/-- Six weeks at a minimum wage of 3,210 pesos a month. -/
def flat6Raised : Part :=
  { lasts := { count := 6, unit := .week }
    pay := .flat { amount := { minor := 321000, currency := "CUP" }, per := .month } }

/-- Twelve weeks at a minimum wage of 3,210 pesos a month. -/
def flat12Raised : Part :=
  { lasts := { count := 12, unit := .week }
    pay := .flat { amount := { minor := 321000, currency := "CUP" }, per := .month } }

/-- The standard parents, with the minimum wage supposed. -/
def typical : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A mother who is a student and does not work. -/
def studying : Local :=
  { work := .student, multiple := false, birth := .inTime, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A mother whose last contract ended two months before the leave. -/
def lapsed : Local :=
  { work := .ended, multiple := false, birth := .inTime, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- The same mother, expecting twins. -/
def lapsedTwins : Local :=
  { work := .ended, multiple := true, birth := .inTime, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- The same mother, who dies at the birth. -/
def lapsedDead : Local :=
  { work := .ended, multiple := false, birth := .inTime, child := .lives
    mother := .diesAtBirth, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- The same mother, who dies at the birth with her child. -/
def lapsedBothDead : Local :=
  { work := .ended, multiple := false, birth := .inTime, child := .diesEarly
    mother := .diesAtBirth, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A mother who contributes to a special scheme. -/
def contributing : Local :=
  { work := .contributor, multiple := false, birth := .inTime, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- Both parents contribute to a special scheme. -/
def contributingPair : Local :=
  { work := .contributor, multiple := false, birth := .inTime, child := .lives
    mother := .survives, unfit := false, otherContributes := true
    earns := .above, minimum := wage2021 }

/-- A mother who contributes on a base below the minimum wage. -/
def contributingLow : Local :=
  { work := .contributor, multiple := false, birth := .inTime, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .below, minimum := wage2021 }

/-- A mother who contributes and cannot work in the pregnancy. -/
def contributingUnfit : Local :=
  { work := .contributor, multiple := false, birth := .inTime, child := .lives
    mother := .survives, unfit := true, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- The other parent contributes to a special scheme. -/
def partnerContributing : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .lives
    mother := .survives, unfit := false, otherContributes := true
    earns := .above, minimum := wage2021 }

/-- The same parents, and a birth before the prenatal leave. -/
def partnerEarly : Local :=
  { work := .employee, multiple := false, birth := .beforeLeave, child := .lives
    mother := .survives, unfit := false, otherContributes := true
    earns := .above, minimum := wage2021 }

/-- Parents whose average pay is below the minimum wage. -/
def lowPaid : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .below, minimum := wage2021 }

/-- The same parents, with the minimum wage of July 2026. -/
def lowPaidLater : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .below, minimum := wage2026 }

/-- The same parents, with no minimum wage given. -/
def lowPaidUnknown : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .below, minimum := .undetermined [.fact "cell:CU:labor.minimum-wage"] }

/-- Parents of whose pay sixty per cent is below the minimum wage. -/
def modest : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .between, minimum := wage2021 }

/-- A mother with a certificate that she cannot work in the pregnancy. -/
def unfitMother : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .lives
    mother := .survives, unfit := true, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- The same mother, and a birth before the prenatal leave. -/
def unfitEarly : Local :=
  { work := .employee, multiple := false, birth := .beforeLeave, child := .lives
    mother := .survives, unfit := true, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A birth before the prenatal leave begins. -/
def bornBefore : Local :=
  { work := .employee, multiple := false, birth := .beforeLeave, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A birth up to a week after the prenatal leave ends. -/
def weekOver : Local :=
  { work := .employee, multiple := false, birth := .weekLate, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A birth more than a week after the prenatal leave ends. -/
def monthOver : Local :=
  { work := .employee, multiple := false, birth := .later, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A pregnancy of twins, born in time. -/
def twinsBorn : Local :=
  { work := .employee, multiple := true, birth := .inTime, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A pregnancy of twins, born up to a week late. -/
def twinsWeekOver : Local :=
  { work := .employee, multiple := true, birth := .weekLate, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A pregnancy of twins, born more than a week late. -/
def twinsOver : Local :=
  { work := .employee, multiple := true, birth := .later, child := .lives
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A child who dies at the birth. -/
def stillborn : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .diesEarly
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- Twins who both die at the birth. -/
def stillbornTwins : Local :=
  { work := .employee, multiple := true, birth := .inTime, child := .diesEarly
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A child who dies at a birth up to a week late. -/
def stillbornWeek : Local :=
  { work := .employee, multiple := false, birth := .weekLate, child := .diesEarly
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A child who dies at a birth more than a week late. -/
def stillbornOver : Local :=
  { work := .employee, multiple := false, birth := .later, child := .diesEarly
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A child who dies in the sixth week. -/
def lostLater : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .diesLater
    mother := .survives, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A mother who dies at the birth. -/
def orphaned : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .lives
    mother := .diesAtBirth, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A mother who dies at a birth up to a week late. -/
def orphanedWeek : Local :=
  { work := .employee, multiple := false, birth := .weekLate, child := .lives
    mother := .diesAtBirth, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A mother who dies at a birth more than a week late. -/
def orphanedOver : Local :=
  { work := .employee, multiple := false, birth := .later, child := .lives
    mother := .diesAtBirth, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A mother of twins who dies at the birth. -/
def orphanedTwins : Local :=
  { work := .employee, multiple := true, birth := .inTime, child := .lives
    mother := .diesAtBirth, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A mother who dies during the postnatal leave. -/
def orphanedLater : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .lives
    mother := .diesOnLeave, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- A mother who dies at the birth, and a father who contributes to a special scheme. -/
def orphanedPartner : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .lives
    mother := .diesAtBirth, unfit := false, otherContributes := true
    earns := .above, minimum := wage2021 }

/-- A mother who dies at the birth, and a father whose sixty per cent is below the minimum wage. -/
def orphanedModest : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .lives
    mother := .diesAtBirth, unfit := false, otherContributes := false
    earns := .between, minimum := wage2021 }

/-- A mother and a child who die at the birth. -/
def bothLost : Local :=
  { work := .employee, multiple := false, birth := .inTime, child := .diesEarly
    mother := .diesAtBirth, unfit := false, otherContributes := false
    earns := .above, minimum := wage2021 }

/-- The day before Decreto-Ley 56/2021 is outside the cell. -/
theorem day_before_coverage :
    (cell.standard { year := 2021, month := 12, day := 13 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2021, month := 12, day := 13 }).2 = true := by
  and_intros <;> rfl

/-- From the first day to the day before Decreto-Ley 71/2023: six weeks before the birth and twelve
after it for the mother, none of the other parent's own, and a benefit until the child is one. -/
theorem first_version_standard :
    (cell.standard firstDay).1 = "maternity-leave" ∧
    ((cell.standard firstDay).2.bind (·.mother)).value? = some [full6, full12] ∧
    ((cell.standard firstDay).2.bind (·.shared)).stops = [untilOne] ∧
    (cell.standard june2022).1 = "maternity-leave" ∧
    ((cell.standard june2022).2.bind (·.mother)).value? = some [full6, full12] ∧
    ((cell.standard june2022).2.bind (·.shared)).stops = [untilOne] ∧
    (cell.standard before71).1 = "maternity-leave" ∧
    ((cell.standard before71).2.bind (·.mother)).value? = some [full6, full12] ∧
    ((cell.standard before71).2.bind (·.shared)).stops = [untilOne] := by
  and_intros <;> rfl

/-- Decreto-Ley 71/2023 changes nothing for the standard parents, from its first day to its last. -/
theorem second_version_standard :
    (cell.standard from71).1 = "maternity-leave" ∧
    ((cell.standard from71).2.bind (·.mother)).value? = some [full6, full12] ∧
    ((cell.standard from71).2.bind (·.shared)).stops = [untilOne] ∧
    (cell.standard june2023).1 = "maternity-leave" ∧
    ((cell.standard june2023).2.bind (·.mother)).value? = some [full6, full12] ∧
    ((cell.standard june2023).2.bind (·.shared)).stops = [untilOne] ∧
    (cell.standard before84).1 = "maternity-leave" ∧
    ((cell.standard before84).2.bind (·.mother)).value? = some [full6, full12] ∧
    ((cell.standard before84).2.bind (·.shared)).stops = [untilOne] := by
  and_intros <;> rfl

/-- From the first day of Decreto-Ley 84/2024 the benefit lasts until the child is
fifteen months old. -/
theorem third_version_standard :
    (cell.standard from84).1 = "maternity-leave" ∧
    ((cell.standard from84).2.bind (·.mother)).value? = some [full6, full12] ∧
    ((cell.standard from84).2.bind (·.shared)).stops = [untilFifteen] ∧
    (cell.standard june2025).1 = "maternity-leave" ∧
    ((cell.standard june2025).2.bind (·.mother)).value? = some [full6, full12] ∧
    ((cell.standard june2025).2.bind (·.shared)).stops = [untilFifteen] ∧
    (cell.standard beforeCode).1 = "maternity-leave" ∧
    ((cell.standard beforeCode).2.bind (·.mother)).value? = some [full6, full12] ∧
    ((cell.standard beforeCode).2.bind (·.shared)).stops = [untilFifteen] := by
  and_intros <;> rfl

/-- The Código de Trabajo of 2026 leaves the weeks and the pay as they were. -/
theorem fourth_version_standard :
    (cell.standard fromCode).1 = "maternity-leave" ∧
    ((cell.standard fromCode).2.bind (·.mother)).value? = some [full6, full12] ∧
    ((cell.standard fromCode).2.bind (·.shared)).stops = [untilFifteen] ∧
    (cell.standard october2026).1 = "maternity-leave" ∧
    ((cell.standard october2026).2.bind (·.mother)).value? = some [full6, full12] ∧
    ((cell.standard october2026).2.bind (·.shared)).stops = [untilFifteen] := by
  and_intros <;> rfl

/-- No text gives the other parent leave of their own, in the first version or in the last. -/
theorem no_leave_of_the_other_parents_own :
    (cell.standard firstDay).2.bind (·.otherParent) =
      .noRule searches [economic, choice] ∧
    (cell.standard october2026).2.bind (·.otherParent) =
      .noRule searches [economic, choice] := by
  and_intros <;> rfl

/-- The standard answer has no gap and waits for no other cell: one point is given to a person. -/
theorem standard_answer_has_no_gap :
    isPartial (cell.standard firstDay).2 = false ∧
    isPartial (cell.standard october2026).2 = false ∧
    blockersOf (cell.standard firstDay).2 = [untilOne] ∧
    blockersOf (cell.standard october2026).2 = [untilFifteen] := by
  and_intros <;> rfl

/-- The Código de Trabajo of 2026 is cited for the mother from its first day, and not before. -/
theorem code_is_cited_from_its_first_day :
    (cell.standard beforeCode).2.bind (·.mother) =
      .determined [full6, full12] [comprises, prenatal, postnatal, average] ∧
    (cell.standard fromCode).2.bind (·.mother) =
      .determined [full6, full12] [comprises, prenatal, postnatal, average, code, codeRight] := by
  and_intros <;> rfl

/-- The minimum wage changes nothing where every benefit exceeds it. -/
theorem typical_parents_with_a_wage :
    (cell.fire june2022 typical).1 = "maternity-leave" ∧
    (cell.fire june2023 typical).1 = "maternity-leave" ∧
    (cell.fire june2025 typical).1 = "maternity-leave" ∧
    (cell.fire october2026 typical).1 = "maternity-leave" ∧
    ((cell.fire june2025 typical).2.bind (·.mother)).value? =
      some [full6, full12] := by
  and_intros <;> rfl

/-- A mother who studies and does not work has no leave, nor has the father, and a grandparent may
have the benefit. -/
theorem student_mother :
    (cell.fire june2022 studying).1 = "student-mother" ∧
    (cell.fire june2023 studying).1 = "student-mother" ∧
    (cell.fire june2025 studying).1 = "student-mother" ∧
    (cell.fire october2026 studying).1 = "student-mother" ∧
    (cell.fire june2025 studying).2.bind (·.mother) = .noRule searches [origin, linked] ∧
    (cell.fire june2025 studying).2.bind (·.otherParent) =
      .noRule searches [origin, grandparent] ∧
    ((cell.fire june2025 studying).2.bind (·.shared)).stops =
      [forGrandparent] := by
  and_intros <;> rfl

/-- A mother whose contract had ended has the same weeks, and neither parent the social benefit. -/
theorem contract_ended :
    (cell.fire june2022 lapsed).1 = "contract-ended" ∧
    (cell.fire june2023 lapsed).1 = "contract-ended" ∧
    (cell.fire june2025 lapsed).1 = "contract-ended" ∧
    (cell.fire october2026 lapsed).1 = "contract-ended" ∧
    ((cell.fire june2022 lapsed).2.bind (·.mother)).value? =
      some [full6, full12] ∧
    ((cell.fire october2026 lapsed).2.bind (·.mother)).value? =
      some [full6, full12] ∧
    (cell.fire june2025 lapsed).2.bind (·.shared) = .noRule searches [expired, linked] ∧
    ((cell.fire june2025 lapsedTwins).2.bind (·.mother)).value? =
      some [full8, full12] := by
  and_intros <;> rfl

/-- A child who dies by the end of the fourth week: the mother keeps six weeks after the birth. -/
theorem child_dies_early :
    (cell.fire june2022 stillborn).1 = "child-dies-early" ∧
    (cell.fire june2023 stillborn).1 = "child-dies-early" ∧
    (cell.fire june2025 stillborn).1 = "child-dies-early" ∧
    (cell.fire october2026 stillborn).1 = "child-dies-early" ∧
    ((cell.fire june2022 stillborn).2.bind (·.mother)).value? =
      some [full6, full6] ∧
    ((cell.fire october2026 stillborn).2.bind (·.mother)).value? =
      some [full6, full6] ∧
    (cell.fire june2022 stillborn).2.bind (·.shared) = .noRule searches [social21] ∧
    (cell.fire june2025 stillborn).2.bind (·.shared) = .noRule searches [social24] := by
  and_intros <;> rfl

/-- The weeks before the birth change with twins or a late birth, and the six after it do not. -/
theorem child_dies_early_with_other_weeks_before :
    ((cell.fire june2025 stillbornTwins).2.bind (·.mother)).value? =
      some [full8, full6] ∧
    ((cell.fire june2025 stillbornWeek).2.bind (·.mother)).value? =
      some [full6, full1, full6] ∧
    ((cell.fire june2025 stillbornOver).2.bind (·.mother)).value? =
      some [full6, full2, full6] := by
  and_intros <;> rfl

/-- A child who dies after the fourth week: the mother keeps all twelve weeks, and the
benefit ends. -/
theorem child_dies_later :
    (cell.fire june2022 lostLater).1 = "child-dies-later" ∧
    (cell.fire june2023 lostLater).1 = "child-dies-later" ∧
    (cell.fire june2025 lostLater).1 = "child-dies-later" ∧
    (cell.fire october2026 lostLater).1 = "child-dies-later" ∧
    ((cell.fire june2022 lostLater).2.bind (·.mother)).value? =
      some [full6, full12] ∧
    ((cell.fire october2026 lostLater).2.bind (·.mother)).value? =
      some [full6, full12] ∧
    (cell.fire june2025 lostLater).2.bind (·.shared) = .noRule searches [social24] := by
  and_intros <;> rfl

/-- A mother who dies at the birth had the weeks before it, and her benefits pass to the father. -/
theorem mother_dies_at_the_birth :
    (cell.fire june2022 orphaned).1 = "mother-dies" ∧
    (cell.fire june2023 orphaned).1 = "mother-dies" ∧
    (cell.fire june2025 orphaned).1 = "mother-dies" ∧
    (cell.fire october2026 orphaned).1 = "mother-dies" ∧
    ((cell.fire june2022 orphaned).2.bind (·.mother)).value? =
      some [full6] ∧
    ((cell.fire october2026 orphaned).2.bind (·.mother)).value? =
      some [full6] ∧
    ((cell.fire june2022 orphaned).2.bind (·.otherParent)).stops =
      [bereaved] ∧
    ((cell.fire october2026 orphaned).2.bind (·.otherParent)).stops =
      [bereaved] ∧
    (cell.fire june2025 orphaned).2.bind (·.shared) = .noRule searches [widower] := by
  and_intros <;> rfl

/-- The weeks before the birth of a mother who dies at it, for twins and for a late birth. -/
theorem mother_dies_after_other_weeks_before :
    ((cell.fire june2025 orphanedTwins).2.bind (·.mother)).value? =
      some [full8] ∧
    ((cell.fire june2025 orphanedWeek).2.bind (·.mother)).value? =
      some [full6, full1] ∧
    ((cell.fire june2025 orphanedOver).2.bind (·.mother)).value? =
      some [full6, full2] := by
  and_intros <;> rfl

/-- A mother who dies during the postnatal leave: her weeks turn on the day of her death. -/
theorem mother_dies_on_leave :
    (cell.fire june2022 orphanedLater).1 = "mother-dies" ∧
    (cell.fire june2023 orphanedLater).1 = "mother-dies" ∧
    (cell.fire june2025 orphanedLater).1 = "mother-dies" ∧
    (cell.fire october2026 orphanedLater).1 = "mother-dies" ∧
    ((cell.fire june2025 orphanedLater).2.bind (·.mother)).stops =
      [untilDeath] ∧
    ((cell.fire june2025 orphanedLater).2.bind (·.otherParent)).stops =
      [bereaved] := by
  and_intros <;> rfl

/-- What stands in the way of the father's answer by his scheme, his pay, the child's death and the
mother's ended contract. -/
theorem other_blockers_after_the_mothers_death :
    ((cell.fire june2025 orphanedPartner).2.bind (·.otherParent)).stops =
      [bereaved, bereavedBase] ∧
    ((cell.fire june2025 orphanedModest).2.bind (·.otherParent)).stops =
      [bereaved, raised] ∧
    ((cell.fire june2025 bothLost).2.bind (·.otherParent)).stops =
      [bothDie] ∧
    ((cell.fire june2025 lapsedDead).2.bind (·.otherParent)).stops =
      [noWidower] ∧
    ((cell.fire june2025 lapsedBothDead).2.bind (·.otherParent)).stops =
      [noWidower, bothDie] := by
  and_intros <;> rfl

/-- A mother who contributes to a special scheme has benefits counted from her contribution base. -/
theorem special_scheme_mother :
    (cell.fire june2022 contributing).1 = "special-scheme-mother" ∧
    (cell.fire june2023 contributing).1 = "special-scheme-mother" ∧
    (cell.fire june2025 contributing).1 = "special-scheme-mother" ∧
    (cell.fire october2026 contributing).1 = "special-scheme-mother" ∧
    ((cell.fire june2022 contributing).2.bind (·.mother)).stops =
      [motherBase] ∧
    ((cell.fire october2026 contributing).2.bind (·.mother)).stops =
      [motherBase] ∧
    ((cell.fire june2022 contributing).2.bind (·.shared)).stops =
      [untilOne, motherBase] ∧
    ((cell.fire june2025 contributing).2.bind (·.shared)).stops =
      [untilFifteen, motherBase] ∧
    ((cell.fire june2025 contributingPair).2.bind (·.shared)).stops =
      [untilFifteen, motherBase, otherBase] ∧
    (cell.fire june2025 contributingPair).1 = "special-scheme-mother" := by
  and_intros <;> rfl

/-- The same mother on a base below the minimum wage is paid the minimum wage, and with a
certificate she has both points. -/
theorem special_scheme_mother_and_other_classes :
    (cell.fire june2025 contributingLow).1 = "special-scheme-mother" ∧
    ((cell.fire june2025 contributingLow).2.bind (·.mother)).value? =
      some [flat6, flat12] ∧
    ((cell.fire june2025 contributingUnfit).2.bind (·.mother)).stops =
      [certified, motherBase] := by
  and_intros <;> rfl

/-- The other parent's scheme changes the shared benefit alone. -/
theorem special_scheme_other_parent :
    (cell.fire june2022 partnerContributing).1 = "special-scheme-other-parent" ∧
    (cell.fire june2023 partnerContributing).1 = "special-scheme-other-parent" ∧
    (cell.fire june2025 partnerContributing).1 = "special-scheme-other-parent" ∧
    (cell.fire october2026 partnerContributing).1 = "special-scheme-other-parent" ∧
    ((cell.fire june2022 partnerContributing).2.bind (·.mother)).value? =
      some [full6, full12] ∧
    ((cell.fire october2026 partnerContributing).2.bind (·.mother)).value? =
      some [full6, full12] ∧
    ((cell.fire june2022 partnerContributing).2.bind (·.shared)).stops =
      [untilOne, otherBase] ∧
    ((cell.fire june2025 partnerContributing).2.bind (·.shared)).stops =
      [untilFifteen, otherBase] ∧
    ((cell.fire june2025 partnerEarly).2.bind (·.mother)).stops =
      [bornEarly] := by
  and_intros <;> rfl

/-- Pay below the minimum wage is raised to it: 2,100 pesos a month, with the wage of
2021 supposed. -/
theorem pay_below_the_minimum_wage :
    (cell.fire june2022 lowPaid).1 = "pay-below-minimum-wage" ∧
    (cell.fire june2023 lowPaid).1 = "pay-below-minimum-wage" ∧
    (cell.fire june2025 lowPaid).1 = "pay-below-minimum-wage" ∧
    (cell.fire october2026 lowPaid).1 = "pay-below-minimum-wage" ∧
    ((cell.fire june2022 lowPaid).2.bind (·.mother)).value? =
      some [flat6, flat12] ∧
    ((cell.fire june2025 lowPaid).2.bind (·.mother)).value? =
      some [flat6, flat12] ∧
    ((cell.fire june2022 lowPaid).2.bind (·.shared)).stops =
      [untilOne, raised] ∧
    ((cell.fire june2025 lowPaid).2.bind (·.shared)).stops =
      [untilFifteen, raised] := by
  and_intros <;> rfl

/-- The same with the wage of July 2026 supposed: 3,210 pesos a month, citing that wage. -/
theorem pay_below_the_minimum_wage_of_2026 :
    ((cell.fire october2026 lowPaidLater).2.bind (·.mother)).value? =
      some [flat6Raised, flat12Raised] ∧
    (cell.fire october2026 lowPaidLater).2.bind (·.mother) =
      .determined [flat6Raised, flat12Raised]
        [prenatal, twins, postnatal, late, whole, loss, lossLater, floor, baseFloor,
          wageCite2026] := by
  and_intros <;> rfl

/-- With no minimum wage given, the mother's pay waits for Cuba's minimum-wage cell. -/
theorem missing_minimum_wage :
    ((cell.fire june2025 lowPaidUnknown).2.bind (·.mother)).stops =
      [.fact "cell:CU:labor.minimum-wage"] ∧
    isPartial (cell.fire june2025 lowPaidUnknown).2 = true := by
  and_intros <;> rfl

/-- Pay of which sixty per cent is below the minimum wage: the mother's weeks are at her whole pay,
and the shared benefit is raised. -/
theorem social_benefit_raised :
    (cell.fire june2022 modest).1 = "social-benefit-raised" ∧
    (cell.fire june2023 modest).1 = "social-benefit-raised" ∧
    (cell.fire june2025 modest).1 = "social-benefit-raised" ∧
    (cell.fire october2026 modest).1 = "social-benefit-raised" ∧
    ((cell.fire june2022 modest).2.bind (·.mother)).value? =
      some [full6, full12] ∧
    ((cell.fire october2026 modest).2.bind (·.mother)).value? =
      some [full6, full12] ∧
    ((cell.fire june2022 modest).2.bind (·.shared)).stops =
      [untilOne, raised] ∧
    ((cell.fire june2025 modest).2.bind (·.shared)).stops =
      [untilFifteen, raised] := by
  and_intros <;> rfl

/-- A mother who cannot work in the pregnancy is paid from the day she stops. -/
theorem unfit_in_pregnancy :
    (cell.fire june2022 unfitMother).1 = "unfit-in-pregnancy" ∧
    (cell.fire june2023 unfitMother).1 = "unfit-in-pregnancy" ∧
    (cell.fire june2025 unfitMother).1 = "unfit-in-pregnancy" ∧
    (cell.fire october2026 unfitMother).1 = "unfit-in-pregnancy" ∧
    ((cell.fire june2022 unfitMother).2.bind (·.mother)).stops =
      [certified] ∧
    ((cell.fire october2026 unfitMother).2.bind (·.mother)).stops =
      [certified] ∧
    ((cell.fire june2022 unfitMother).2.bind (·.shared)).stops =
      [untilOne] ∧
    ((cell.fire june2025 unfitEarly).2.bind (·.mother)).stops =
      [certified, bornEarly] := by
  and_intros <;> rfl

/-- A birth before the prenatal leave: the money is settled, and the weeks are not. -/
theorem early_birth :
    (cell.fire june2022 bornBefore).1 = "early-birth" ∧
    (cell.fire june2023 bornBefore).1 = "early-birth" ∧
    (cell.fire june2025 bornBefore).1 = "early-birth" ∧
    (cell.fire october2026 bornBefore).1 = "early-birth" ∧
    ((cell.fire june2022 bornBefore).2.bind (·.mother)).stops =
      [bornEarly] ∧
    ((cell.fire october2026 bornBefore).2.bind (·.mother)).stops =
      [bornEarly] ∧
    ((cell.fire june2025 bornBefore).2.bind (·.shared)).stops =
      [untilFifteen] := by
  and_intros <;> rfl

/-- A late birth adds a week, or two at most, before the twelve. -/
theorem late_birth :
    (cell.fire june2022 weekOver).1 = "late-birth" ∧
    (cell.fire june2023 weekOver).1 = "late-birth" ∧
    (cell.fire june2025 weekOver).1 = "late-birth" ∧
    (cell.fire october2026 weekOver).1 = "late-birth" ∧
    ((cell.fire june2022 weekOver).2.bind (·.mother)).value? =
      some [full6, full1, full12] ∧
    ((cell.fire june2025 weekOver).2.bind (·.mother)).value? =
      some [full6, full1, full12] ∧
    ((cell.fire june2022 monthOver).2.bind (·.mother)).value? =
      some [full6, full2, full12] ∧
    ((cell.fire october2026 monthOver).2.bind (·.mother)).value? =
      some [full6, full2, full12] ∧
    (cell.fire june2025 twinsOver).1 = "late-birth" ∧
    ((cell.fire june2025 twinsWeekOver).2.bind (·.mother)).value? =
      some [full8, full1, full12] ∧
    ((cell.fire june2025 twinsOver).2.bind (·.mother)).value? =
      some [full8, full2, full12] := by
  and_intros <;> rfl

/-- A pregnancy of twins: eight weeks before the birth, and the same twelve after it. -/
theorem multiple_birth :
    (cell.fire june2022 twinsBorn).1 = "multiple-birth" ∧
    (cell.fire june2023 twinsBorn).1 = "multiple-birth" ∧
    (cell.fire june2025 twinsBorn).1 = "multiple-birth" ∧
    (cell.fire october2026 twinsBorn).1 = "multiple-birth" ∧
    ((cell.fire june2022 twinsBorn).2.bind (·.mother)).value? =
      some [full8, full12] ∧
    ((cell.fire june2023 twinsBorn).2.bind (·.mother)).value? =
      some [full8, full12] ∧
    ((cell.fire june2025 twinsBorn).2.bind (·.mother)).value? =
      some [full8, full12] ∧
    ((cell.fire october2026 twinsBorn).2.bind (·.mother)).value? =
      some [full8, full12] ∧
    ((cell.fire june2022 twinsBorn).2.bind (·.shared)).stops =
      [untilOne] ∧
    ((cell.fire june2025 twinsBorn).2.bind (·.shared)).stops =
      [untilFifteen] := by
  and_intros <;> rfl

end OWL.World.CU.Cells.LaborParentalLeave
