import OWL.Core.Period

/-!
# Money and rates

`Money` is an amount in its currency's minor unit, so 12.50 in a currency with cents is
`{ minor := 1250, currency := "ZZD" }`. There are no fractional numbers anywhere in Core. A
`Rate` is an amount per period in the law's own unit; cells never convert it.

Two rates compare only when they are in the same currency and per the same period. `Rate.compare?`
says so by returning `none` otherwise, and a query that converts states its assumptions.

What a later lint relies on: an amount in a cell is a literal structure instance with a numeral
for `minor` and a string literal for `currency`, so the number check can find the amount in the
quoted text without running the cell.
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
  /-- The period it is per. -/
  per : Period
  deriving DecidableEq, Repr

namespace Money

/-- How `a` compares with `b`, when both are in the same currency. -/
def compare? (a b : Money) : Option Ordering :=
  if a.currency == b.currency then some (compare a.minor b.minor) else none

end Money

namespace Rate

/-- How `a` compares with `b`, when both are in the same currency and per the same period. -/
def compare? (a b : Rate) : Option Ordering :=
  if a.per == b.per then a.amount.compare? b.amount else none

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

end OWL
