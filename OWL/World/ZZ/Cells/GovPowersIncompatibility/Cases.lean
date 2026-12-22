import OWL.World.ZZ.Cells.GovPowersIncompatibility.Encoding

/-!
# Zedland's incompatible offices: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovPowersIncompatibility

open OWL OWL.Topics.Gov.Powers.Incompatibility.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- No member of the Government may sit in the Assembly. -/
theorem ministers_may_not_sit :
    (cell.standard day2026).2.value?.map (·.ministerInLegislature.value?) =
      some (some .barred) := by
  and_intros <;> rfl

/-- Whether a judge may sit in the Assembly or the Government is left to a person, under the
open standard of article 58. The answer is finished: those points are a person's to decide, not
law left unencoded. -/
theorem two_points_left_to_a_person :
    humanPoints (cell.standard day2026).2 =
      [ .human a58 "incompatible with the independence of the judiciary"
          "Whether a seat in the Assembly is a public office incompatible with the independence \
          of the judiciary.",
        .human a58 "incompatible with the independence of the judiciary"
          "Whether membership of the Government is a public office incompatible with the \
          independence of the judiciary." ] ∧
    isPartial (cell.standard day2026).2 = false := by
  and_intros <;> rfl

/-- Barred, not allowed: an answer that let a minister keep the seat would be a different one. -/
theorem barred_not_allowed :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { ministerInLegislature := .determined .allowed [a25]
        judgeInLegislature := a.judgeInLegislature
        judgeInGovernment := a.judgeInGovernment }) = some false := by
  and_intros <;> rfl

/-- Neither pair with a judge is settled by the text. -/
theorem judges_pairs_unsettled :
    (cell.standard day2026).2.value?.map (·.judgeInLegislature.value?) = some none ∧
    (cell.standard day2026).2.value?.map (·.judgeInGovernment.value?) = some none := by
  and_intros <;> rfl

/-- The day before the constitution came into force is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2000, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.GovPowersIncompatibility
