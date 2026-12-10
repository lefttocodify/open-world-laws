import OWL.Core.Gaps
import OWL.Core.Same

/-!
# Periods of time

A `Period` is the unit a rate is paid per, or a duration is counted in: an hour, a calendar day,
a working day, a week, a month or a year. A law's own unit is kept. A monthly wage stays monthly,
because converting between periods needs assumptions about hours worked, and only a query that
states them may make them.

Laws count days in two ways: thirty calendar days of leave, or twenty-two working days. A working
day is a day on which work is normally done, as the law that counts them defines it. How many of
them make a week differs from one law to another, so a working day never converts into calendar
days or weeks.

What a later lint relies on: a period in a cell is one of the six constructors, written out.
-/

namespace OWL

/-- A unit of time that a law counts in. -/
inductive Period where
  /-- An hour. -/
  | hour
  /-- A calendar day. -/
  | day
  /-- A working day: a day on which work is normally done, as the law that counts it defines it. -/
  | workingDay
  /-- A week. -/
  | week
  /-- A calendar month. -/
  | month
  /-- A calendar year. -/
  | year
  deriving DecidableEq, Repr

/-- A period holds no blocker. -/
instance : HasBlockers Period := HasBlockers.plain Period
/-- Periods mean the same when they are equal. -/
instance : Same Period := Same.byEq Period

end OWL
