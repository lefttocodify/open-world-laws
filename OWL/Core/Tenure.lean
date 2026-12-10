import OWL.Core.Actor
import OWL.Core.Age
import OWL.Core.Duration

/-!
# Tenure

How long the holder of an office serves.

- `Limit`: how many terms one person may serve: no limit, a number in a lifetime, or a number in
  a row. One term in a lifetime is a term that cannot be renewed.
- `Tenure`: the length of one term, the age at which the holder must leave, the limit on terms,
  and an actor whose own term ends the holder's, as a chief prosecutor may leave office with the
  government that proposed them. A tenure that sets none of these is for life.

A term is a `Duration` in the law's own unit, so five years and sixty months mean the same, and a
retirement age is an `Age`. Whether silence on serving again means no limit is for each topic to
say.

What a later lint relies on: a tenure in a cell is a literal `Tenure` instance whose term is a
literal duration and whose retirement is a literal age, and a limit is a literal constructor
application with a numeral, such as `.total 2`.
-/

namespace OWL

/-- How many terms one person may serve. -/
inductive Limit where
  /-- No limit on the number of terms. -/
  | unlimited
  /-- At most this many terms in a lifetime. -/
  | total (terms : Nat) (positive : 0 < terms := by decide)
  /-- At most this many terms in a row; after a break, the same person may serve again. -/
  | consecutive (terms : Nat) (positive : 0 < terms := by decide)
  deriving DecidableEq, Repr

/-- A limit holds no blocker. -/
instance : HasBlockers Limit := HasBlockers.plain Limit

/-- Limits mean the same when they are equal. -/
instance : Same Limit := Same.byEq Limit

/-- How long the holder of an office serves. -/
structure Tenure where
  /-- The length of one term, in the law's own unit; `none` where the law sets no term. -/
  term : Option Duration := none
  /-- The age at which the holder must leave office; `none` where the law sets none. -/
  retirement : Option Age := none
  /-- How many terms one person may serve. -/
  limit : Limit := .unlimited
  /-- An actor whose own term ends the holder's, such as the government that proposed a chief
  prosecutor; `none` where there is none. -/
  endsWith : Option Actor := none
  deriving DecidableEq, Repr

/-- A tenure holds no blocker. -/
instance : HasBlockers Tenure := HasBlockers.plain Tenure

/-- Two tenures mean the same when their terms do by value and the rest are equal. -/
instance : Same Tenure :=
  ⟨fun a b =>
    Same.same a.term b.term && a.retirement == b.retirement && a.limit == b.limit &&
      a.endsWith == b.endsWith⟩

namespace Tenure

/-- A single term of twelve years, to the age of sixty-eight at most, is the same tenure written
in months. -/
theorem twelve_years_is_one_hundred_and_forty_four_months :
    Same.same
      ({ term := some { count := 12, unit := .year }, retirement := some { years := 68 }
         limit := .total 1 } : Tenure)
      { term := some { count := 144, unit := .month }, retirement := some { years := 68 }
        limit := .total 1 } = true := by
  decide

/-- A tenure that sets nothing is for life, and differs from a term of nine years. -/
theorem life_is_not_nine_years :
    Same.same ({} : Tenure) { term := some { count := 9, unit := .year } } = false := by
  decide

end Tenure

end OWL
