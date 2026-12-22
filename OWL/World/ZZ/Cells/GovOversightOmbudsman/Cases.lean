import OWL.World.ZZ.Cells.GovOversightOmbudsman.Encoding

/-!
# Zedland's ombudsman: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovOversightOmbudsman

open OWL OWL.Topics.Gov.Oversight.Ombudsman.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- No law sets up an ombudsman: the answer is "no rule", and says where it looked. -/
theorem no_ombudsman :
    (cell.standard day2026).1 = "no-ombudsman" ∧
    (cell.standard day2026).2 = .noRule searches [] := by
  and_intros <;> rfl

/-- The answer is the same from the day the constitution came into force. -/
theorem no_ombudsman_from_the_start :
    (cell.standard { year := 2001, month := 1, day := 1 }).1 = "no-ombudsman" ∧
    (cell.standard { year := 2001, month := 1, day := 1 }).2 = .noRule searches [] := by
  and_intros <;> rfl

/-- The branch cites no text and rests on the searches its answer reports. -/
theorem rests_on_searches :
    since2001.general.basis = [] ∧ since2001.general.searched = searches := by
  and_intros <;> rfl

/-- A "no rule" answer is finished: nothing in it is left open or to a person. -/
theorem answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovOversightOmbudsman
