import OWL.World.ZZ.Cells.LaborMinimumWage.Encoding

/-!
# Zedland's minimum wage: the cases of review 1

The cases of a worked example of a review, each a theorem the kernel checks. They were written
from the Wage Act's text and the cell's `Local.lean`. The law is invented.
-/

namespace OWL.World.ZZ.Cells.LaborMinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- On the day the Act's section 3 comes into force, the standard worker gets 12.50 an hour. -/
theorem rate_when_the_act_begins :
    (cell.answer { year := 2026, month := 1, day := 1 } standardWorker).value? =
      some { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } } := by
  and_intros <;> rfl

/-- In April 2026 the standard worker gets 12.50 an hour. -/
theorem rate_in_april_2026 :
    (cell.answer { year := 2026, month := 4, day := 15 } standardWorker).value? =
      some { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } } := by
  and_intros <;> rfl

/-- On 1 January 2027 the standard worker gets 13.00 an hour. -/
theorem rate_when_the_amendment_begins :
    (cell.answer { year := 2027, month := 1, day := 1 } standardWorker).value? =
      some { rate := { amount := { minor := 1300, currency := "ZZD" }, per := .hour } } := by
  and_intros <;> rfl

/-- No later text ends the rate of 13.00, so it still applies in 2028. -/
theorem amended_rate_in_2028 :
    (cell.answer { year := 2028, month := 6, day := 30 } standardWorker).value? =
      some { rate := { amount := { minor := 1300, currency := "ZZD" }, per := .hour } } := by
  and_intros <;> rfl

/-- An apprentice's lower rate turns on what is reasonable, which is left to a person. -/
theorem lower_apprentice_rate_needs_judgment :
    (cell.fire { year := 2026, month := 3, day := 1 }
      { apprentice := true, sector := .general }).2.stops.map Blocker.isHuman = [true] := by
  and_intros <;> rfl

/-- The same holds for an apprentice after the rate changes. -/
theorem apprentice_in_2027_still_needs_judgment :
    (cell.fire { year := 2027, month := 2, day := 1 }
      { apprentice := true, sector := .general }).2.stops.map Blocker.isHuman = [true] := by
  and_intros <;> rfl

/-- An agricultural worker's minimum wage is left to the Agricultural Wages Board, so the Act
sets no rate for it and nothing stands in the way of the answer, which the change to section 3
on 1 January 2027 leaves as it was. -/
theorem board_sets_the_agricultural_rate :
    (cell.fire { year := 2026, month := 5, day := 1 }
      { apprentice := false, sector := .agriculture }).2.isDetermined = false ∧
    (cell.fire { year := 2026, month := 5, day := 1 }
      { apprentice := false, sector := .agriculture }).2.stops = [] ∧
    (cell.fire { year := 2026, month := 5, day := 1 }
      { apprentice := false, sector := .agriculture }).2 =
    (cell.fire { year := 2027, month := 3, day := 15 }
      { apprentice := false, sector := .agriculture }).2 := by
  and_intros <;> rfl

/-- Section 4 does not apply to an agricultural worker, so an agricultural apprentice's minimum
wage is left to the board as well: the answer is any agricultural worker's. -/
theorem board_sets_an_agricultural_apprentice_rate :
    (cell.fire { year := 2027, month := 3, day := 15 }
      { apprentice := true, sector := .agriculture }).2 =
    (cell.fire { year := 2027, month := 3, day := 15 }
      { apprentice := false, sector := .agriculture }).2 := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.LaborMinimumWage
