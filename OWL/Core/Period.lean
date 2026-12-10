import OWL.Core.Gaps
import OWL.Core.Same

/-!
# Periods of time

A `Period` is the unit a rate is paid per, or a duration is counted in: an hour, a calendar day,
a working day, a week, a month or a year. A law's own unit is kept. A monthly wage stays monthly,
because converting between periods needs assumptions about hours worked, and only a query that
states them may make them.

Laws count days in two ways: thirty calendar days of leave, or twenty-two working days. A working
day is a day on which work is normally done, as the law that counts them defines it, and how many
of them make the law's week differs from one law to another: six where every day but Sundays and
public holidays counts, five where only Monday to Friday do. A working day carries that number,
written `.workingDay 6` or `.workingDay 5`, so a query can tell that twenty-four days of the one
and twenty of the other are both four weeks. Which days of the week are working days is the law's
own, so a working day never converts into calendar days.

What a later lint relies on: a period in a cell is one of the six constructors, written out, with
a numeral for the working days in a week, such as `.year` or `.workingDay 6`.
-/

namespace OWL

/-- A unit of time that a law counts in. -/
inductive Period where
  /-- An hour. -/
  | hour
  /-- A calendar day. -/
  | day
  /-- A working day: a day on which work is normally done, as the law that counts it defines it.
  `perWeek` is how many of them the law's week has, from one to seven: six where every day but
  Sundays and public holidays counts, five where only Monday to Friday do. `decide` finds the
  proof for a numeral. -/
  | workingDay (perWeek : Nat) (ok : 1 ≤ perWeek ∧ perWeek ≤ 7 := by decide)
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
