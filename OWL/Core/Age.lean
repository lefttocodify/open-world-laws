import OWL.Core.Gaps
import OWL.Core.InForce
import OWL.Core.Same

/-!
# Ages

An `Age` is a number of whole years and months, such as 66 years and 4 months. Most ages in law are
whole years, and `months` is then left out: `{ years := 18 }`. Its last field is a proof that the
months are fewer than twelve, so an age has one way to be written and two equal ages are equal
values.

Where an age depends on the date of birth, as a pension age that rises with the year of birth, the
law gives a schedule. Each row is a `Cohort`: the people born in a period, the age for them, and
the provisions that say so. `Cohort.outcome` gives the age for a date of birth, citing the row
that covers it, and a gap when no row does.

What a later lint relies on: an age in a cell is a literal structure instance with numerals for
`years` and `months`, so the number check can find it in the quoted text. A schedule is a literal
list of `Cohort` instances whose periods are literal dates and whose citations are written out or
named.
-/

namespace OWL

/-- An age in whole years and months. -/
structure Age where
  /-- The whole years. -/
  years : Nat
  /-- The months beyond the whole years, from 0 to 11. -/
  months : Nat := 0
  /-- The proof that the months are fewer than twelve; `decide` finds it for numerals. -/
  ok : months < 12 := by decide
  deriving DecidableEq, Repr

namespace Age

/-- The age in months. -/
def inMonths (a : Age) : Nat :=
  12 * a.years + a.months

/-- How `a` compares with `b`. -/
def compare (a b : Age) : Ordering :=
  Ord.compare a.inMonths b.inMonths

/-- 66 years and 4 months is 796 months. -/
theorem sixty_six_and_four_months : ({ years := 66, months := 4 } : Age).inMonths = 796 := by
  decide

end Age

/-- One row of a schedule by date of birth: the people born in a period, and the age for them. -/
structure Cohort where
  /-- The dates of birth the row covers, both ends included. -/
  born : InForce
  /-- The age for people born on those dates. -/
  age : Age
  /-- The provisions that set the age for them. -/
  basis : List Cite
  /-- The proof that the row cites something. -/
  cited : basis ≠ [] := by simp
  deriving DecidableEq, Repr

namespace Cohort

/-- The age for a person born on a date: the first row whose dates include it, citing that row,
and a gap when no row does. -/
def outcome (rows : List Cohort) (birth : Date) : Outcome Age :=
  match rows.find? (·.born.contains birth) with
  | some row => .determined row.age row.basis row.cited
  | none => .undetermined [.gap "the schedule has no row for that date of birth"]

end Cohort

/-- An age holds no blocker. -/
instance : HasBlockers Age := HasBlockers.plain Age
/-- Ages mean the same when they are equal. -/
instance : Same Age := Same.byEq Age
/-- A row of a schedule holds no blocker. -/
instance : HasBlockers Cohort := HasBlockers.plain Cohort
/-- Rows mean the same when they cover the same dates of birth with the same age; the citations
are not compared. -/
instance : Same Cohort := ⟨fun a b => a.born == b.born && a.age == b.age⟩

end OWL
