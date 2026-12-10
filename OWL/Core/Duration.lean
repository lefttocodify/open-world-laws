import OWL.Core.Period

/-!
# Durations

A `Duration` is a length of time in the law's own unit, such as a term of five years. Two
durations mean the same when they are in the same unit and equal, or when one converts exactly
into the other: hours, calendar days and weeks convert among themselves, and so do months and
years. A month never converts into days, because months differ in length, so a duration in days
and one in months are never the same; nor does a working day convert into anything.

A `TimeRate` is a length of time per period, such as 40 hours a week of work or 30 calendar days
a year of leave. Two time rates mean the same when their lengths do and they are per the same
period; a query that compares hours a day with hours a week states its own assumptions.

What a later lint relies on: a duration in a cell is a literal structure instance with a numeral
for `count` and one of the periods for `unit`, so the number check can find it in the quoted text.
A time rate is a literal structure instance whose `amount` is such a duration and whose `per` is a
period.
-/

namespace OWL

/-- A length of time in the law's own unit. -/
structure Duration where
  /-- How many units. -/
  count : Nat
  /-- The unit. -/
  unit : Period
  deriving DecidableEq, Repr

namespace Duration

/-- The duration in hours, when its unit is an hour, a day or a week. -/
def hours? (d : Duration) : Option Nat :=
  match d.unit with
  | .hour => some d.count
  | .day => some (24 * d.count)
  | .workingDay => none
  | .week => some (168 * d.count)
  | .month => none
  | .year => none

/-- The duration in months, when its unit is a month or a year. -/
def months? (d : Duration) : Option Nat :=
  match d.unit with
  | .month => some d.count
  | .year => some (12 * d.count)
  | _ => none

/-- Whether `a` and `b` are equal in the same unit, or `a` converts exactly into `b`. -/
def equal (a b : Duration) : Bool :=
  if a.unit == b.unit then a.count == b.count else
  match a.hours?, b.hours?, a.months?, b.months? with
  | some x, some y, _, _ => x == y
  | _, _, some x, some y => x == y
  | _, _, _, _ => false

/-- Twenty-two working days are twenty-two working days, and never a number of calendar days or
weeks. -/
theorem working_days_stay_working_days :
    equal { count := 22, unit := .workingDay } { count := 22, unit := .workingDay } = true ∧
    equal { count := 5, unit := .workingDay } { count := 1, unit := .week } = false ∧
    equal { count := 7, unit := .day } { count := 1, unit := .week } = true := by
  decide

end Duration

/-- A length of time per period, such as 40 hours a week or 30 calendar days a year. -/
structure TimeRate where
  /-- The length of time. -/
  amount : Duration
  /-- The period it is per. -/
  per : Period
  deriving DecidableEq, Repr

/-- A duration holds no blocker. -/
instance : HasBlockers Duration := HasBlockers.plain Duration
/-- Durations mean the same when one converts exactly into the other. -/
instance : Same Duration := ⟨Duration.equal⟩
/-- A time rate holds no blocker. -/
instance : HasBlockers TimeRate := HasBlockers.plain TimeRate
/-- Time rates mean the same when their lengths do and they are per the same period. -/
instance : Same TimeRate := ⟨fun a b => a.amount.equal b.amount && a.per == b.per⟩

end OWL
