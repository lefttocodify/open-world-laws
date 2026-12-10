import OWL.World.ZZ.Cells.GovJudiciaryJudgeSelection.Encoding

/-!
# Zedland's judge selection: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovJudiciaryJudgeSelection

open OWL OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Any lawyer with five years of practice may apply; the Judicial Council examines and the
President appoints. -/
theorem district_judges_by_examination :
    (cell.standard day2026).1 = "district-judge" ∧
    (cell.standard day2026).2.value?.map (·.nominate.value?) = some (some .application) ∧
    (cell.standard day2026).2.value?.map (·.appoint.value?) =
      some (some [.examination .judicialCouncil, .decision .headOfState]) := by
  decide +kernel

/-- No other body confirms the choice, and a judge serves until 68. -/
theorem no_confirmation_and_retirement_at_68 :
    (cell.standard day2026).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.standard day2026).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 68 } }) := by
  decide +kernel

/-- A judge of a court of appeal is proposed by the Judicial Council, with no examination. -/
theorem appeal_judges_on_proposal :
    (cell.fire day2026 { appeal := true }).1 = "appeal-judge" ∧
    (cell.fire day2026 { appeal := true }).2.value?.map (·.nominate.value?) =
      some (some (.only [.actor .judicialCouncil])) := by
  decide +kernel

/-- Removal for cause by four sixths of all the Supreme Court's judges is the same removal as by
two thirds. -/
theorem removal_compares_by_meaning :
    (cell.standard day2026).2.value?.map (fun a => Same.same a.remove
      (.determined
        [.forCause [.vote .apexCourt
          [{ share := { num := 4, den := 6 }, base := .allMembers, bound := .atLeast }]]]
        [a53])) = some true := by
  decide +kernel

/-- The answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  decide +kernel

/-- The day before the Courts Act came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  decide

end OWL.World.ZZ.Cells.GovJudiciaryJudgeSelection
