import OWL.World.ZZ.Cells.GovPowersJudicialReview.Encoding

/-!
# Zedland's review of laws: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovPowersJudicialReview

open OWL OWL.Topics.Gov.Powers.JudicialReview.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Only the Supreme Court reviews laws, and its ruling strikes a law down for everyone. -/
theorem the_supreme_court_annuls :
    (cell.standard day2026).2.value?.map (·.courts.value?) =
      some (some [{ court := .apexCourt, remedy := .annul }]) := by
  and_intros <;> rfl

/-- Before a law is in force, only the President may bring it before the Supreme Court. -/
theorem the_president_refers_before_promulgation :
    (cell.standard day2026).2.value?.map (·.before.value?) =
      some (some [.actor .headOfState]) := by
  and_intros <;> rfl

/-- A court in a case and twenty members of the Assembly may challenge a law in force, as article
57 names them. -/
theorem article_57_names_two_challengers :
    (cell.standard day2026).2.value?.map (·.after.value?.map (·.named)) =
      some (some [.actor .courts, .members .legislature (.number 20)]) := by
  and_intros <;> rfl

/-- The others who may challenge a law in force wait for the Supreme Court Act, so the answer is
partial, and nothing in it is left to a person. -/
theorem the_others_wait_for_the_supreme_court_act :
    (cell.standard day2026).2.value?.map (·.after.value?.map (·.rest.isDetermined)) =
      some (some false) ∧
    isPartial (cell.standard day2026).2 = true ∧ humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- A law declared void is void for everyone: a ruling that set it aside in one case would be a
different answer. -/
theorem void_for_everyone :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { courts := .determined [{ court := .apexCourt, remedy := .disapply }] [a55]
        before := a.before
        after := a.after }) = some false := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovPowersJudicialReview
