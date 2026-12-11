import OWL.Core.Period
import OWL.Core.Ratio

/-!
# Money and rates

`Money` is an amount in its currency's minor unit, so 12.50 in a currency with cents is
`{ minor := 1250, currency := "ZZD" }`. There are no fractional numbers anywhere in Core. A
`Rate` is an amount per period in the law's own unit; cells never convert it.

Two rates compare only when they are in the same currency and per the same period. `Rate.compare?`
says so by returning `none` otherwise, and a query that converts states its assumptions.

Some amounts are set as a multiple of another, such as an income threshold of twice the monthly
minimum wage. `Money.scale` and `Rate.scale` multiply by a `Ratio` and round the result to a step
of the minor unit, in the direction a `Rounding` states, so no amount is ever fractional and no
rounding is ever assumed. Where the law states no rounding for a minimum that a person must reach,
rounding up to the minor unit loses nothing: an amount in whole minor units reaches the exact
minimum exactly when it reaches the rounded one.

What a later lint relies on: an amount in a cell is a literal structure instance with a numeral
for `minor` and a string literal for `currency`, so the number check can find the amount in the
quoted text without running the cell. A rounding is a literal structure instance with a numeral
for `step` and one of the three modes, written out.
-/

namespace OWL

/-- An amount of money in the currency's minor unit. No floats anywhere. -/
structure Money where
  /-- The amount in the minor unit, such as cents: 1250 for 12.50. -/
  minor : Int
  /-- The currency code: ISO 4217, or an invented code such as `ZZD`. -/
  currency : String
  deriving DecidableEq, Repr

/-- An amount per period, kept in the law's own unit. -/
structure Rate where
  /-- The amount. -/
  amount : Money
  /-- The period it is per. A day here is `day`, whichever day it is, unless the text says working
  days, and never `unqualifiedDay`: a wage per day counts no days. -/
  per : Period
  deriving DecidableEq, Repr

/-- Which way an amount is rounded to its step. -/
inductive RoundingMode where
  /-- Down: to the step at or below the amount. -/
  | down
  /-- Up: to the step at or above the amount. -/
  | up
  /-- To the nearest step; an amount exactly halfway between two steps goes up. -/
  | nearest
  deriving DecidableEq, Repr

/-- How an amount is rounded: to a step of the currency's minor unit, in one direction. -/
structure Rounding where
  /-- The step, in the minor unit: 1 for a cent, 100 for a whole unit of a currency with cents. -/
  step : Nat
  /-- Which way to round. -/
  mode : RoundingMode
  /-- The proof that the step is above zero; `decide` finds it for a numeral. -/
  positive : 0 < step := by decide
  deriving DecidableEq, Repr

/-- `x` divided by `d`, rounded as the mode says. Lean's division of integers rounds down for a
divisor above zero. -/
def RoundingMode.divide (mode : RoundingMode) (x : Int) (d : Nat) : Int :=
  match mode with
  | .down => x / d
  | .up => -((-x) / d)
  | .nearest => (2 * x + d) / (2 * d)

namespace Money

/-- How `a` compares with `b`, when both are in the same currency. -/
def compare? (a b : Money) : Option Ordering :=
  if a.currency == b.currency then some (compare a.minor b.minor) else none

/-- The amount multiplied by a ratio and rounded as stated, in the same currency. -/
def scale (m : Money) (k : Ratio) (r : Rounding) : Money :=
  { minor := r.mode.divide (m.minor * k.num) (k.den * r.step) * r.step, currency := m.currency }

/-- Twice 1,184.00 is 2,368.00, with nothing to round. -/
theorem twice_a_monthly_minimum :
    scale { minor := 118400, currency := "ZZD" } { num := 2, den := 1 } { step := 1, mode := .up } =
      { minor := 236800, currency := "ZZD" } := by
  decide

/-- A third of 12.50 is 4.1666...: 4.16 rounded down to the cent, 4.17 up or to the nearest, and
5.00 rounded up to a whole unit. -/
theorem a_third_rounded :
    (scale { minor := 1250, currency := "ZZD" } { num := 1, den := 3 } { step := 1, mode := .down }
      ).minor = 416 ∧
    (scale { minor := 1250, currency := "ZZD" } { num := 1, den := 3 } { step := 1, mode := .up }
      ).minor = 417 ∧
    (scale { minor := 1250, currency := "ZZD" } { num := 1, den := 3 }
      { step := 1, mode := .nearest }).minor = 417 ∧
    (scale { minor := 1250, currency := "ZZD" } { num := 1, den := 3 }
      { step := 100, mode := .up }).minor = 500 := by
  decide

end Money

namespace Rate

/-- How `a` compares with `b`, when both are in the same currency and per the same period. -/
def compare? (a b : Rate) : Option Ordering :=
  if a.per == b.per then a.amount.compare? b.amount else none

/-- The rate multiplied by a ratio and rounded as stated, per the same period. -/
def scale (rate : Rate) (k : Ratio) (r : Rounding) : Rate :=
  { amount := rate.amount.scale k r, per := rate.per }

end Rate

/-- An amount holds no blocker. -/
instance : HasBlockers Money := HasBlockers.plain Money
/-- A rate holds no blocker. -/
instance : HasBlockers Rate := HasBlockers.plain Rate
/-- Amounts mean the same when they are equal in the same currency. -/
instance : Same Money := Same.byEq Money
/-- Rates mean the same when they are equal in the same currency and per the same period. No
conversion between periods is made. -/
instance : Same Rate := Same.byEq Rate
/-- A rounding mode holds no blocker. -/
instance : HasBlockers RoundingMode := HasBlockers.plain RoundingMode
/-- A rounding holds no blocker. -/
instance : HasBlockers Rounding := HasBlockers.plain Rounding
/-- Rounding modes mean the same when they are equal. -/
instance : Same RoundingMode := Same.byEq RoundingMode
/-- Roundings mean the same when they are equal. -/
instance : Same Rounding := Same.byEq Rounding

end OWL
