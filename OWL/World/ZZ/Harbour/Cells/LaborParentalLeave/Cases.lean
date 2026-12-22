import OWL.World.ZZ.Harbour.Cells.LaborParentalLeave.Encoding

/-!
# Harbour City's parental leave: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Harbour.Cells.LaborParentalLeave

open OWL OWL.Topics.Labor.ParentalLeave.V1

/-- A day in November 2026, after the bylaw came into force. -/
def november2026 : Date := { year := 2026, month := 11, day := 1 }

/-- Before the bylaw the city gives no leave of its own: no rule, resting on the searches. -/
theorem no_city_leave_before_the_bylaw :
    cell.standard { year := 2026, month := 3, day := 1 } =
      ("no-city-leave", .noRule searches []) := by
  and_intros <;> rfl

/-- From the bylaw, the other parent gets 2 weeks on full pay, with no cap. -/
theorem two_weeks_for_the_other_parent :
    (cell.standard { year := 2026, month := 10, day := 1 }).1 = "city-leave" ∧
    ((cell.standard november2026).2.map (·.otherParent)).value? =
      some
        (.determined
          [{ lasts := { count := 2, unit := .week }
             pay := .share { num := 100, den := 100 } none }]
          [b1]) := by
  and_intros <;> rfl

/-- The bylaw gives the mother nothing of her own; Zedland's Act answers for her. -/
theorem nothing_of_the_city_for_the_mother :
    ((cell.standard november2026).2.map (·.mother)).value? = some (.noRule searches [b1]) ∧
    ((cell.standard november2026).2.map (·.shared)).value? = some (.noRule searches [b1]) := by
  and_intros <;> rfl

/-- Two weeks on full pay mean the same as fourteen days at the whole of the pay. -/
theorem full_pay_compares_by_value :
    Same.same
      ({ lasts := { count := 2, unit := .week }, pay := .share { num := 100, den := 100 } none } :
        Part)
      { lasts := { count := 14, unit := .day }, pay := .share { num := 1, den := 1 } none } =
      true := by
  and_intros <;> rfl

/-- Nothing in the city's answer is left open or to a person. -/
theorem nothing_left_open :
    blockersOf (cell.standard november2026).2 = [] := by
  and_intros <;> rfl

/-- Before Harbour City was a city of Zedland, the cell covers nothing. -/
theorem day_before_the_city_is_a_gap :
    (cell.standard { year := 2025, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Harbour.Cells.LaborParentalLeave
