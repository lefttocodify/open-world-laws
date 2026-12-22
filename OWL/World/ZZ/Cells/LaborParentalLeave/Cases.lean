import OWL.World.ZZ.Cells.LaborParentalLeave.Encoding

/-!
# Zedland's parental leave: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.LaborParentalLeave

open OWL OWL.Topics.Labor.ParentalLeave.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The mother's leave: 18 weeks at 80 per cent of her pay, up to 900.00 a week. -/
def mothersLeave : Part :=
  { lasts := { count := 18, unit := .week }
    pay :=
      .share { num := 80, den := 100 }
        (some { amount := { minor := 90000, currency := "ZZD" }, per := .week }) }

/-- A mother gets 18 weeks at 80 per cent of her pay, up to 900.00 a week. -/
theorem mother_gets_18_weeks :
    ((cell.standard day2026).2.map (·.mother)).value? =
      some (.determined [mothersLeave] [s2]) := by
  and_intros <;> rfl

/-- The Act gives the other parent nothing: no rule, resting on the searches. -/
theorem nothing_for_the_other_parent :
    ((cell.standard day2026).2.map (·.otherParent)).value? = some (.noRule searches [s2]) := by
  and_intros <;> rfl

/-- Nor does it give leave the parents may share. -/
theorem nothing_to_share :
    ((cell.standard day2026).2.map (·.shared)).value? = some (.noRule searches [s2]) := by
  and_intros <;> rfl

/-- 18 weeks are 126 days, and 80 per cent is four fifths. -/
theorem weeks_and_shares_compare_by_value :
    Same.same mothersLeave
      { lasts := { count := 126, unit := .day }
        pay :=
          .share { num := 4, den := 5 }
            (some { amount := { minor := 90000, currency := "ZZD" }, per := .week }) } = true := by
  and_intros <;> rfl

/-- The cap matters: the same share with no cap is a different answer. -/
theorem the_cap_matters :
    Same.same mothersLeave
      { lasts := { count := 18, unit := .week }, pay := .share { num := 80, den := 100 } none } =
      false := by
  and_intros <;> rfl

/-- The day before the Family Leave Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 2016, month := 3, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.LaborParentalLeave
