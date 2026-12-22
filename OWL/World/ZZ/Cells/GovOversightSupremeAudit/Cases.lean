import OWL.World.ZZ.Cells.GovOversightSupremeAudit.Encoding

/-!
# Zedland's supreme audit body: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovOversightSupremeAudit

open OWL OWL.Topics.Gov.Oversight.SupremeAudit.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The Auditor General reports to the Assembly. -/
theorem reports_to_the_assembly :
    (cell.standard day2026).2.value?.map (·.reports.value?) = some (some [.legislature]) := by
  and_intros <;> rfl

/-- The Assembly elects, by more than half of all members, on its committee's proposal. -/
theorem elected_by_a_majority_of_all_members :
    (cell.standard day2026).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor (.other "committee on public accounts")])) ∧
    (cell.standard day2026).2.value?.map (·.appointment.appoint.value?) =
      some (some [.vote .legislature [majorityOfAllMembers]]) := by
  and_intros <;> rfl

/-- One term of eight years, and the Assembly may remove the holder for any reason, by two
thirds. -/
theorem one_term_and_removal_at_will :
    (cell.standard day2026).2.value?.map (·.appointment.term.value?) =
      some (some { term := some { count := 8, unit := .year }, limit := .total 1 }) ∧
    (cell.standard day2026).2.value?.map (·.appointment.remove.value?) =
      some (some [.atWill [.vote .legislature [twoThirdsOfAllMembers]]]) := by
  and_intros <;> rfl

/-- The answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovOversightSupremeAudit
