import OWL.World.ZZ.Cells.GovHeadOfStateSelection.Encoding

/-!
# Zedland's choice of the President: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovHeadOfStateSelection

open OWL OWL.Topics.Gov.HeadOfState.Selection.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- A day in 2003, before the Elections Act. -/
def day2003 : Date := { year := 2003, month := 3, day := 1 }

/-- The voters elect the President, before the Act as since. -/
theorem elected_by_the_voters :
    (cell.standard day2003).2.value?.map (·.method.value?) = some (some .direct) ∧
    (cell.standard day2026).2.value?.map (·.method.value?) = some (some .direct) := by
  and_intros <;> rfl

/-- Before the Act, how candidates were nominated, and whether anyone vetted them, was left to
the Assembly. -/
theorem nomination_left_to_the_assembly :
    (cell.standard day2003).1 = "before-the-act" ∧
    (cell.standard day2003).2.value?.map (fun a => Same.same a
      { method := a.method
        nominate := .delegated (.body .legislature) [a33act]
        vetting := .delegated (.body .legislature) [a33act] }) = some true := by
  and_intros <;> rfl

/-- Since the Act, the signatures of 5,000 voters nominate a candidate. -/
theorem five_thousand_voters :
    (cell.standard day2026).1 = "elections-act" ∧
    (cell.standard day2026).2.value?.map (·.nominate.value?) =
      some (some (.only [.members .electorate (.number 5000)])) := by
  and_intros <;> rfl

/-- The Electoral Commission must accept a valid nomination, so no body vets the candidates. -/
theorem no_vetting :
    (cell.standard day2026).2.value?.map (·.vetting.value?) = some (some []) := by
  and_intros <;> rfl

/-- The Act applies from 1 July 2005, and not the day before. -/
theorem the_act_from_july_2005 :
    (cell.standard { year := 2005, month := 6, day := 30 }).1 = "before-the-act" ∧
    (cell.standard { year := 2005, month := 7, day := 1 }).1 = "elections-act" := by
  and_intros <;> rfl

/-- The answer is finished on both sides of the change: a rule left to the Assembly is delegated,
not open. -/
theorem answer_is_finished :
    isPartial (cell.standard day2003).2 = false ∧ isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovHeadOfStateSelection
