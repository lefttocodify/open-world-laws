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
  and_intros <;> rfl

/-- No other body confirms the choice, and a judge serves until 68. -/
theorem no_confirmation_and_retirement_at_68 :
    (cell.standard day2026).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.standard day2026).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 68 } }) := by
  and_intros <;> rfl

/-- A judge of a court of appeal is proposed by the Judicial Council, with no examination. -/
theorem appeal_judges_on_proposal :
    (cell.fire day2026 { post := .appeal }).1 = "appeal-judge" ∧
    (cell.fire day2026 { post := .appeal }).2.value?.map (·.nominate.value?) =
      some (some (.only [.actor .judicialCouncil])) := by
  and_intros <;> rfl

/-- Five judges of the Supreme Court are elected by the Assembly, by at least three fifths of all
members, from candidates that the Judicial Council proposes. -/
theorem five_elected_by_the_assembly :
    (cell.fire day2026 { post := .elected }).1 = "supreme-court-elected" ∧
    (cell.fire day2026 { post := .elected }).2.value?.map (·.nominate.value?) =
      some (some (.only [.actor .judicialCouncil])) ∧
    (cell.fire day2026 { post := .elected }).2.value?.map (·.appoint.value?) =
      some (some [.vote .legislature
        [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }]]) := by
  and_intros <;> rfl

/-- The other four are appointed by the President on the Judicial Council's proposal, with no
examination and no vote. -/
theorem four_appointed_by_the_president :
    (cell.fire day2026 { post := .appointed }).1 = "supreme-court-appointed" ∧
    (cell.fire day2026 { post := .appointed }).2.value?.map (·.appoint.value?) =
      some (some [.decision .headOfState]) := by
  and_intros <;> rfl

/-- However they are chosen, the judges of the Supreme Court serve one term of twelve years, which
ends at 68 if that comes first. -/
theorem one_term_of_twelve_years :
    (cell.fire day2026 { post := .elected }).2.value?.map (·.term.value?) =
      some (some
        { term := some { count := 12, unit := .year }, retirement := some { years := 68 }
          limit := .total 1 }) ∧
    (cell.fire day2026 { post := .appointed }).2.value?.map (·.term.value?) =
      (cell.fire day2026 { post := .elected }).2.value?.map (·.term.value?) := by
  and_intros <;> rfl

/-- The standard judge sits in a district court, so the general branch answers for them. -/
theorem standard_judge_sits_in_a_district_court :
    cell.standard day2026 = cell.fire day2026 { post := .district } := by
  and_intros <;> rfl

/-- Removal for cause by four sixths of all the Supreme Court's judges is the same removal as by
two thirds. -/
theorem removal_compares_by_meaning :
    (cell.standard day2026).2.value?.map (fun a => Same.same a.remove
      (.determined
        [.forCause [.vote .apexCourt
          [{ share := { num := 4, den := 6 }, base := .allMembers, bound := .atLeast }]]]
        [a53])) = some true := by
  and_intros <;> rfl

/-- The answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the Courts Act came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovJudiciaryJudgeSelection
