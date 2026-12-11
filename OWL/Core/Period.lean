import OWL.Core.Gaps
import OWL.Core.Same

/-!
# Periods of time

A `Period` is the unit a rate is paid per, or a duration is counted in: an hour, a calendar day,
a working day, a day as the text counts it, a week, a month or a year. A law's own unit is kept. A
monthly wage stays monthly, because converting between periods needs assumptions about hours
worked, and only a query that states them may make them.

Laws count days in two ways: thirty calendar days of leave, or twenty-two working days. A working
day is a day on which work is normally done, as the law that counts them defines it, and how many
of them make the law's week differs from one law to another: six where every day but Sundays and
public holidays counts, five where only Monday to Friday do. A working day carries that number,
written `.workingDay 6` or `.workingDay 5`, so a query can tell that twenty-four days of the one
and twenty of the other are both four weeks. Which days of the week are working days is the law's
own, so a working day never converts into calendar days.

Many texts count in days without saying which kind: a constitution may give the head of state
fifteen days to promulgate a law, say calendar days where it means them elsewhere, and say nowhere
how its periods of days are counted, while the default differs from one field of law to another.
So a day that a duration counts, in a deadline, a term or a length of leave, is `day` where the
text says calendar days, such as "días naturales", "calendar days" or "jours calendaires", or a
provision the cell cites gives the counting rule; `workingDay` likewise for working days; and
`unqualifiedDay` otherwise, a day as the text counts it. A cell does not choose the likely reading
and adds no blocker for the unit, since the unit says it, and its notes say which searches found
no counting rule. A day as the text counts it converts into nothing.

A rate or a time rate per day counts no days: a limit of 10 hours in a day, or a wage per day, is
per one day, whichever day it is. Its `per` is `day`, or `workingDay` where the text says working
days, and never `unqualifiedDay`, which would keep every daily rate from comparing with every
other for no gain.

What a later lint relies on: a period in a cell is one of the seven constructors, written out,
with a numeral for the working days in a week, such as `.year` or `.workingDay 6`, and the `per`
of a rate or a time rate is never `unqualifiedDay`.
-/

namespace OWL

/-- A unit of time that a law counts in. A day that a duration counts is `day` where the text says
calendar days or a provision the cell cites gives the counting rule, `workingDay` likewise for
working days, and `unqualifiedDay` otherwise. A rate or a time rate per day counts no days, so its
`per` is never `unqualifiedDay`. -/
inductive Period where
  /-- An hour. -/
  | hour
  /-- A calendar day. A duration counts in it where the text says calendar days, such as "días
  naturales", "calendar days" or "jours calendaires", or a provision the cell cites gives that
  counting rule. A rate or a time rate per day, such as 10 hours in a day or a wage per day, is per
  it whichever day it is, unless the text says working days. -/
  | day
  /-- A working day: a day on which work is normally done, as the law that counts it defines it,
  where the text says working days or a provision the cell cites gives that counting rule.
  `perWeek` is how many of them the law's week has, from one to seven: six where every day but
  Sundays and public holidays counts, five where only Monday to Friday do. `decide` finds the
  proof for a numeral. -/
  | workingDay (perWeek : Nat) (ok : 1 ≤ perWeek ∧ perWeek ≤ 7 := by decide)
  /-- A day as the text counts it, where neither the text nor a provision the cell cites says
  whether it is a calendar day or a working day, as in "within fifteen days". The cell does not
  choose the likely reading and adds no blocker for it: the unit says it. It converts into
  nothing. It is the unit of a duration alone, and so of a deadline or a bar built on one, never
  the `per` of a rate or a time rate, since a rate per day counts no days. -/
  | unqualifiedDay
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
