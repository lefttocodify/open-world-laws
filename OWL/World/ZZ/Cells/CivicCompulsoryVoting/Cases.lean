import OWL.World.ZZ.Cells.CivicCompulsoryVoting.Encoding

/-!
# Zedland's compulsory voting: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicCompulsoryVoting

open OWL OWL.Topics.Civic.CompulsoryVoting.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Voting is a duty: a voter who gives no excuse is liable to a fine of 50.00, the duty ends
at 70, and no group is excused. -/
theorem duty_with_a_fine :
    (cell.standard day2026).1 = "no-excuse" ∧
    ((cell.standard day2026).2.map (·.duty)).value? =
      some
        (.compulsory (.determined [.fine { minor := 5000, currency := "ZZD" }] [s5])
          (.determined { years := 70 } [s6])
          (.determined [] [s4])) := by
  and_intros <;> rfl

/-- A voter who gives an excuse still owes the duty, but whether the fine is due turns on
whether the excuse is reasonable, which is left to a person. -/
theorem excuse_left_to_a_person :
    (cell.fire day2026 { excuse := true }).1 = "excuse" ∧
    humanPoints (cell.fire day2026 { excuse := true }).2 =
      [.human s5 "reasonable excuse"
        "Whether the excuse is reasonable decides whether the fine is due; the Act does not say \
          who judges it or how."] := by
  and_intros <;> rfl

/-- Without an excuse, nothing is left open or to a person. -/
theorem no_excuse_leaves_nothing_open :
    blockersOf (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- A duty is not the same answer as voting by choice. -/
theorem duty_is_not_voluntary :
    Same.same
      (Duty.compulsory (.determined [.fine { minor := 5000, currency := "ZZD" }] [s5])
        (.determined { years := 70 } [s6])
        (.determined [] [s4]))
      Duty.voluntary = false := by
  and_intros <;> rfl

/-- The day before the Elections Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 2005, month := 6, day := 30 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.CivicCompulsoryVoting
