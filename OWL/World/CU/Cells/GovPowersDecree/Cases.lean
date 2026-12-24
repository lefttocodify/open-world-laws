import OWL.World.CU.Cells.GovPowersDecree.Encoding

/-!
# Cuba's decree: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovPowersDecree

open OWL OWL.Topics.Gov.Powers.Decree.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- In ordinary times no text gives the executive a decree with the force of an act. The answer
keeps the decree-laws of the Consejo de Estado, the Assembly's organ, as evidence. -/
theorem no_executive_decree_in_2026 :
    (cell.standard day2026).1 = "no-executive-decree" ∧
    (cell.standard day2026).2 =
      .noRule searches [c133, c137, c128, c122suspend, c122make, c107, c121, l252, l263] := by
  and_intros <;> rfl

/-- Nothing in the standard answer is left to a person, and nothing waits for a text. -/
theorem standard_answer_leaves_nothing_open :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The first day of the Constitution has the same answer, on the Constitution alone. -/
theorem first_day_is_covered :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "no-executive-decree" ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2 =
      .noRule searches [c133, c137, c128, c122suspend, c122make, c107, c121] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

/-- On the last day before Ley 131/2019 the answer still rests on the Constitution alone. -/
theorem last_day_before_law_131 :
    (cell.standard { year := 2020, month := 1, day := 15 }).2 =
      .noRule searches [c133, c137, c128, c122suspend, c122make, c107, c121] := by
  and_intros <;> rfl

/-- From 16 January 2020 the answer cites Ley 131/2019 too. -/
theorem first_day_of_law_131 :
    (cell.standard { year := 2020, month := 1, day := 16 }).2 =
      .noRule searches [c133, c137, c128, c122suspend, c122make, c107, c121, l252, l263] := by
  and_intros <;> rfl

/-- During an exceptional or disaster situation the Consejo de Defensa Nacional makes the decree, on
any matter but the constitution. -/
theorem the_defence_council_decides :
    (cell.fire day2026 { exceptional := true }).1 = "exceptional-situation" ∧
    (cell.fire day2026 { exceptional := true }).2.value?.map (·.make) =
      some (.determined [.decision (.other "Consejo de Defensa Nacional")]
        [c103, c218, c219, l236]) ∧
    (cell.fire day2026 { exceptional := true }).2.value?.map (·.matters) =
      some (.determined (.allBut [.constitution .anyPart]) [c218, l236constituent]) := by
  and_intros <;> rfl

/-- Whether the legislature must ratify what the Consejo de Defensa Nacional makes is left to a
person, with a gap for the texts that the mirror does not hold. -/
theorem ratification_is_left_open :
    (cell.fire day2026 { exceptional := true }).2.value?.map (·.approve) =
      some (.undetermined [ratification, councilRules]) ∧
    isPartial (cell.fire day2026 { exceptional := true }).2 = true := by
  and_intros <;> rfl

/-- The same class on the Constitution's first day, before Ley 131/2019. -/
theorem the_defence_council_on_the_first_day :
    (cell.fire { year := 2019, month := 4, day := 10 } { exceptional := true }).1 =
      "exceptional-situation" ∧
    (cell.fire { year := 2019, month := 4, day := 10 } { exceptional := true }).2.value?.map
      (·.make) =
      some (.determined [.decision (.other "Consejo de Defensa Nacional")] [c103, c218, c219]) ∧
    (cell.fire { year := 2019, month := 4, day := 10 } { exceptional := true }).2.value?.map
      (·.matters) = some (.determined (.allBut [.constitution .anyPart]) [c218]) ∧
    (cell.fire { year := 2019, month := 4, day := 10 } { exceptional := true }).2.value?.map
      (·.approve) = some (.undetermined [ratification, councilRules]) := by
  and_intros <;> rfl

/-- Ley 131/2019 adds its article 236 to the class on 16 January 2020, and not a day before. -/
theorem law_131_reaches_the_exceptional_class :
    (cell.fire { year := 2020, month := 1, day := 15 } { exceptional := true }).2.value?.map
      (·.matters) = some (.determined (.allBut [.constitution .anyPart]) [c218]) ∧
    (cell.fire { year := 2020, month := 1, day := 16 } { exceptional := true }).2.value?.map
      (·.matters) =
      some (.determined (.allBut [.constitution .anyPart]) [c218, l236constituent]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPowersDecree
