import OWL.Core.Gaps
import OWL.Core.Same

/-!
# Periods of time

A `Period` is the unit a rate is paid per, or a duration is counted in: an hour, a day, a week, a
month or a year. A law's own unit is kept. A monthly wage stays monthly, because converting
between periods needs assumptions about hours worked, and only a query that states them may make
them.

What a later lint relies on: a period in a cell is one of the five constructors, written out.
-/

namespace OWL

/-- A unit of time that a law counts in. -/
inductive Period where
  /-- An hour. -/
  | hour
  /-- A day. -/
  | day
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
