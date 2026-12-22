import OWL.World.ZZ.Cells.GovElectionsManagementBody.Encoding

/-!
# Zedland's election management body: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovElectionsManagementBody

open OWL OWL.Topics.Gov.Elections.ManagementBody.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- A body set up for it runs the elections. -/
theorem an_election_body_runs_them :
    (cell.standard day2026).2.value?.map (·.body.value?) = some (some .electionBody) := by
  and_intros <;> rfl

/-- Five members by two routes: three elected by the Assembly and two drawn by lot. -/
theorem five_members_by_two_routes :
    (cell.standard day2026).2.value?.map (fun a => a.routes.value?.map (·.map (·.seats.value?))) =
      some (some [some (.exactly 3), some (.exactly 2)]) := by
  and_intros <;> rfl

/-- The members drawn by lot are put forward by no one: the nomination is not applicable, and the
Judicial Council holds the draw. -/
theorem lot_has_no_nomination :
    Same.same drawn.appointment.nominate (.notApplicable "drawn by lot" [s2lot]) = true ∧
    drawn.appointment.appoint.value? = some [.lot .judicialCouncil] := by
  and_intros <;> rfl

/-- Each member serves six years, once, and seventy-two months is the same term. -/
theorem six_years_once :
    Same.same elected.appointment.term
      (.determined { term := some { count := 72, unit := .month }, limit := .total 1 } [s3]) =
      true := by
  and_intros <;> rfl

/-- The answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the act came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovElectionsManagementBody
