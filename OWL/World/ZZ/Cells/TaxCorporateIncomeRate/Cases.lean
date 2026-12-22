import OWL.World.ZZ.Cells.TaxCorporateIncomeRate.Encoding

/-!
# Zedland's company tax: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.TaxCorporateIncomeRate

open OWL OWL.Topics.Tax.CorporateIncomeRate.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The schedule section 4 sets: 20 per cent of the first 100,000.00, 25 per cent of the rest. -/
def twoBands : Schedule :=
  { bands :=
      [{ above := { minor := 0, currency := "ZZD" }, rate := { num := 20, den := 100 } },
        { above := { minor := 10000000, currency := "ZZD" }, rate := { num := 25, den := 100 } }]
    marginal := true }

/-- A company that is not a bank pays on the two marginal bands of section 4. -/
theorem two_marginal_bands :
    (cell.standard day2026).1 = "company" ∧
    (cell.standard day2026).2 = .determined { rates := twoBands } [s4] := by
  and_intros <;> rfl

/-- A profit of 50,000.00 falls in the 20 per cent band; one of 150,000.00 reaches the 25 per
cent band, which applies to the part above 100,000.00. -/
theorem the_band_a_profit_reaches :
    ((cell.standard day2026).2.map (·.rates.rateFor? { minor := 5000000, currency := "ZZD" }
      )).value? = some (some { num := 20, den := 100 }) ∧
    ((cell.standard day2026).2.map (·.rates.rateFor? { minor := 15000000, currency := "ZZD" }
      )).value? = some (some { num := 25, den := 100 }) := by
  and_intros <;> rfl

/-- A bank's rates are in Schedule 3, which the mirror does not hold: a gap, so the answer is
partial. -/
theorem banks_wait_for_schedule_3 :
    (cell.fire day2026 { bank := true }).1 = "bank" ∧
    gapsOf (cell.fire day2026 { bank := true }).2 =
      [.gap "the rates for banks in Schedule 3 of the Company Tax Act 2014, which the text mirror \
        does not hold"] ∧
    isPartial (cell.fire day2026 { bank := true }).2 = true := by
  and_intros <;> rfl

/-- A flat 20 per cent is a different answer: the second band matters. -/
theorem not_a_flat_rate :
    Same.same (cell.standard day2026).2
      (.determined
        { rates :=
            { bands :=
                [{ above := { minor := 0, currency := "ZZD" }, rate := { num := 1, den := 5 } }]
              marginal := true } }
        [s4]) = false := by
  and_intros <;> rfl

/-- Rates compare as fractions: a fifth and a quarter are the same two bands. -/
theorem a_fifth_and_a_quarter :
    Same.same (cell.standard day2026).2
      (.determined
        { rates :=
            { bands :=
                [{ above := { minor := 0, currency := "ZZD" }, rate := { num := 1, den := 5 } },
                  { above := { minor := 10000000, currency := "ZZD" }
                    rate := { num := 1, den := 4 } }]
              marginal := true } }
        [s4]) = true := by
  and_intros <;> rfl

/-- The day before the Company Tax Act came into force is a gap. -/
theorem day_before_the_act_is_a_gap :
    (cell.standard { year := 2014, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.TaxCorporateIncomeRate
