import OWL.World.ZZ.Harbour.Cells.GovOversightOmbudsman.Encoding

/-!
# Harbour City's ombudsman: cases

Each case is a theorem the kernel checks. Both places and their law are invented.
-/

namespace OWL.World.ZZ.Harbour.Cells.GovOversightOmbudsman

open OWL OWL.Topics.Gov.Oversight.Ombudsman.V1

/-- A day in October 2026. -/
def october2026 : Date := { year := 2026, month := 10, day := 1 }

/-- Before the bylaw, the city has no ombudsman, and says where it looked. -/
theorem no_ombudsman_before_the_bylaw :
    (cell.standard { year := 2026, month := 8, day := 31 }).1 = "no-city-ombudsman" ∧
    (cell.standard { year := 2026, month := 8, day := 31 }).2 = .noRule searches [] := by
  and_intros <;> rfl

/-- The bylaw's office from its first day. -/
theorem office_from_the_first_day :
    (cell.standard { year := 2026, month := 9, day := 1 }).1 = "city-ombudsman" := by
  and_intros <;> rfl

/-- The mayor proposes and two thirds of all councillors appoint. -/
theorem council_appoints_on_the_mayors_proposal :
    (cell.standard october2026).2.value?.map (·.nominate.value?) =
      some (some (.only [.actor .headOfGovernment])) ∧
    (cell.standard october2026).2.value?.map (·.appoint.value?) =
      some (some [.vote .legislature [twoThirdsOfAllMembers]]) := by
  and_intros <;> rfl

/-- The term is the council's to set at each appointment: delegated to it, citing the bylaw. -/
theorem term_is_left_to_the_council :
    (cell.standard october2026).2.value?.map (·.term) =
      some (.delegated (.body .legislature) [b3]) := by
  and_intros <;> rfl

/-- A delegated term is a finished answer: nothing is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard october2026).2 = false ∧
    humanPoints (cell.standard october2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the city's coverage starts is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2025, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Harbour.Cells.GovOversightOmbudsman
