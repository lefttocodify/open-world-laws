import OWL.Core.Period
import OWL.Core.Ratio

/-!
# Durations

A `Duration` is a length of time in the law's own unit, such as a term of five years. Two
durations mean the same when they are in the same unit and equal, or when one converts exactly
into the other: hours, calendar days and weeks convert among themselves, and so do months and
years. A month never converts into days, because months differ in length, so a duration in days
and one in months are never the same. Nor does a working day convert into anything: two durations
in working days mean the same only when their counts are equal and so are the working days in
their weeks. Nor does a day as the text counts it: fifteen such days mean the same as fifteen such
days only, never as fifteen calendar days or fifteen working days, since the text does not say
which they are.

`Duration.weeks?` gives a duration as a number of weeks, for a query that compares annual leave
across laws: a working day is one of the working days in the law's week, so twenty-four working
days of a six-day week and twenty of a five-day week are both four weeks. Months and years have
none, since a month is no whole number of weeks, and nor does a day as the text counts it, which
may be either kind of day.

A `TimeRate` is a length of time per period, such as 40 hours a week of work or 30 calendar days
a year of leave. Two time rates mean the same when their lengths do and they are per the same
period; a query that compares hours a day with hours a week states its own assumptions. Its length
may be in days as the text counts them, such as 30 days of leave a year, but it is never per such
a day: 10 hours in a day is per `day`, whichever day it is.

What a later lint relies on: a duration in a cell is a literal structure instance with a numeral
for `count` and one of the periods for `unit`, so the number check can find it in the quoted text.
A time rate is a literal structure instance whose `amount` is such a duration and whose `per` is a
period other than `unqualifiedDay`.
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
  | .workingDay .. => none
  | .unqualifiedDay => none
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

/-- The duration as a number of weeks, when its unit is an hour, a calendar day, a working day or
a week: a working day is one of the working days in the law's week. -/
def weeks? (d : Duration) : Option Ratio :=
  match d.unit with
  | .hour => some { num := d.count, den := 168 }
  | .day => some { num := d.count, den := 7 }
  | .workingDay perWeek ok => some { num := d.count, den := perWeek, positive := ok.1 }
  | .unqualifiedDay => none
  | .week => some { num := d.count, den := 1 }
  | .month => none
  | .year => none

/-- Twenty-two working days are twenty-two working days of the same week, never as many of a
different week, and never a number of calendar days or weeks. -/
theorem working_days_stay_working_days :
    equal { count := 22, unit := .workingDay 5 } { count := 22, unit := .workingDay 5 } = true ∧
    equal { count := 22, unit := .workingDay 5 } { count := 22, unit := .workingDay 6 } = false ∧
    equal { count := 5, unit := .workingDay 5 } { count := 1, unit := .week } = false ∧
    equal { count := 7, unit := .day } { count := 1, unit := .week } = true := by
  decide

/-- Twenty-four working days of a six-day week and twenty of a five-day week are both four weeks,
though neither duration is the same as the other. -/
theorem four_weeks_of_working_days :
    ({ count := 24, unit := .workingDay 6 } : Duration).weeks?.map
        (Ratio.equal · { num := 4, den := 1 }) = some true ∧
    ({ count := 20, unit := .workingDay 5 } : Duration).weeks?.map
        (Ratio.equal · { num := 4, den := 1 }) = some true ∧
    equal { count := 24, unit := .workingDay 6 }
        { count := 20, unit := .workingDay 5 } = false := by
  decide

/-- Fifteen days as the text counts them are fifteen such days, never fifteen calendar days or
fifteen working days, and no number of weeks, since the text does not say which kind they are. -/
theorem days_as_counted_stay_as_counted :
    equal { count := 15, unit := .unqualifiedDay } { count := 15, unit := .unqualifiedDay } =
      true ∧
    equal { count := 15, unit := .unqualifiedDay } { count := 16, unit := .unqualifiedDay } =
      false ∧
    equal { count := 15, unit := .unqualifiedDay } { count := 15, unit := .day } = false ∧
    equal { count := 15, unit := .day } { count := 15, unit := .unqualifiedDay } = false ∧
    equal { count := 15, unit := .unqualifiedDay } { count := 15, unit := .workingDay 5 } =
      false ∧
    equal { count := 14, unit := .unqualifiedDay } { count := 2, unit := .week } = false ∧
    ({ count := 15, unit := .unqualifiedDay } : Duration).weeks?.isNone = true := by
  decide

end Duration

/-- A length of time per period, such as 40 hours a week or 30 calendar days a year. -/
structure TimeRate where
  /-- The length of time. -/
  amount : Duration
  /-- The period it is per. A day here is `day`, whichever day it is, unless the text says working
  days, and never `unqualifiedDay`: a time rate per day counts no days. -/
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

/-- Fifteen days as the text counts them are not the same answer as fifteen calendar days, and
leave of thirty such days a year is not the same as thirty calendar days a year. -/
theorem days_as_counted_are_not_calendar_days :
    Same.same ({ count := 15, unit := .unqualifiedDay } : Duration)
      { count := 15, unit := .day } = false ∧
    Same.same ({ amount := { count := 30, unit := .unqualifiedDay }, per := .year } : TimeRate)
      { amount := { count := 30, unit := .day }, per := .year } = false := by
  decide

end OWL
