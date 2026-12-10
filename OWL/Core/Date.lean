/-!
# Dates

A `Date` is one day of the Gregorian calendar. Its last field is a proof that the day exists, so
an impossible date such as 31 February does not type-check, and a cell can only name real days.

Every rule takes the date of the facts it is asked about. A law dated in another calendar keeps
its date as written inside the quote; tables that convert it are added to Core, by proposal, with
the first jurisdiction that needs them.

What a later lint relies on: a date in a cell is a literal structure instance,
`{ year := 2026, month := 1, day := 1 }`, with numerals for its three fields, so a tool reads it
without running the cell.
-/

namespace OWL

/-- The number of days in a month of a year, from 28 to 31. -/
def Date.lastDay (year month : Nat) : Nat :=
  let leap := (year % 4 == 0 && year % 100 != 0) || year % 400 == 0
  if month == 2 then (if leap then 29 else 28)
  else if month == 4 || month == 6 || month == 9 || month == 11 then 30
  else 31

/-- Whether a year, a month and a day name a real Gregorian date. -/
def Date.valid (year month day : Nat) : Bool :=
  1 ≤ month && month ≤ 12 && 1 ≤ day && day ≤ Date.lastDay year month

/-- A Gregorian calendar date. An impossible date such as 31 February does not type-check. -/
structure Date where
  /-- The year, such as 2026. -/
  year : Nat
  /-- The month, from 1 to 12. -/
  month : Nat
  /-- The day of the month, from 1. -/
  day : Nat
  /-- The proof that the day exists; `decide` finds it when the fields are numerals. -/
  ok : Date.valid year month day = true := by decide
  deriving DecidableEq, Repr

namespace Date

/-- Whether `a` is on or before `b`. -/
def le (a b : Date) : Bool :=
  a.year < b.year ||
    (a.year == b.year && (a.month < b.month || (a.month == b.month && a.day ≤ b.day)))

/-- Whether `a` is strictly before `b`. -/
def lt (a b : Date) : Bool :=
  a.le b && !b.le a

/-- Whether `b` is the day after `a`. -/
def follows (b a : Date) : Bool :=
  if a.day < Date.lastDay a.year a.month then
    b.year == a.year && b.month == a.month && b.day == a.day + 1
  else if a.month < 12 then
    b.year == a.year && b.month == a.month + 1 && b.day == 1
  else
    b.year == a.year + 1 && b.month == 1 && b.day == 1

end Date

end OWL
