import OWL.Core.Gaps
import OWL.Core.Same

/-!
# Ratios

A `Ratio` is a share such as two thirds or 5 per cent, kept exact as a numerator and a
denominator. Its last field is a proof that the denominator is above zero, so a ratio over zero
does not type-check. Two ratios mean the same when they are equal as fractions: 2/3 and 4/6 are
the same.

What a later lint relies on: a ratio in a cell is a literal structure instance with numerals for
both fields, so the number check can find it in the quoted text.
-/

namespace OWL

/-- A share such as two thirds or 5 per cent, kept exact. -/
structure Ratio where
  /-- The numerator. -/
  num : Nat
  /-- The denominator, above zero. -/
  den : Nat
  /-- The proof that the denominator is above zero; `decide` finds it for numerals. -/
  positive : 0 < den := by decide
  deriving DecidableEq, Repr

namespace Ratio

/-- How `a` compares with `b` as fractions. -/
def compare (a b : Ratio) : Ordering :=
  Ord.compare (a.num * b.den) (b.num * a.den)

/-- Whether `a` and `b` are equal as fractions. -/
def equal (a b : Ratio) : Bool :=
  a.num * b.den == b.num * a.den

end Ratio

/-- A ratio holds no blocker. -/
instance : HasBlockers Ratio := HasBlockers.plain Ratio
/-- Ratios mean the same when they are equal as fractions. -/
instance : Same Ratio := ⟨Ratio.equal⟩

end OWL
