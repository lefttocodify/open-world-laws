import OWL.Core.Vote

/-!
# Counts and sizes

Two kinds of number recur in procedures and in the make-up of bodies.

A `Count` is how many people a step needs on its side: an absolute number, such as 500,000
signatures or 50 deputies, or a share of a base, such as one tenth of the members of a chamber or
1 per cent of the registered voters. A share is a `VoteThreshold`, so it says what it is a share
of and whether it must be reached or passed.

A `Size` is how many members a body has, as the law fixes it: exactly, at least, at most, or
between two numbers. A body of no members is no body, so every number in a size is above zero,
with a proof that `decide` finds. Where a constitution sets a range and a statute the exact
number, the cell gives the exact number and cites both.

What a later lint relies on: a count is a literal constructor application with a numeral or a
literal threshold, and a size is a literal constructor application with numerals, so the number
check can find each number in the quoted text.
-/

namespace OWL

/-- How many people a step needs on its side. -/
inductive Count where
  /-- At least this many people. -/
  | number (n : Nat) (positive : 0 < n := by decide)
  /-- A share of a base, reached or passed. -/
  | share (threshold : VoteThreshold)
  deriving DecidableEq, Repr

/-- Whether two counts are the same: equal numbers, or shares that are the same threshold. -/
def Count.equal : Count → Count → Bool
  | .number a _, .number b _ => a == b
  | .share a, .share b => a.equal b
  | _, _ => false

/-- How many members a body has, as the law fixes it. -/
inductive Size where
  /-- Exactly this many, above zero. -/
  | exactly (n : Nat) (positive : 0 < n := by decide)
  /-- At least this many, above zero, with no maximum. -/
  | atLeast (n : Nat) (positive : 0 < n := by decide)
  /-- At most this many, above zero. -/
  | atMost (n : Nat) (positive : 0 < n := by decide)
  /-- From `least` to `most`, both included, `least` above zero and below `most`. -/
  | between (least most : Nat) (positive : 0 < least := by decide)
      (ordered : least < most := by decide)
  deriving DecidableEq, Repr

namespace Size

/-- Whether a body of `n` members has a size the law allows. -/
def allows (s : Size) (n : Nat) : Bool :=
  match s with
  | .exactly m _ => n == m
  | .atLeast m _ => m ≤ n
  | .atMost m _ => n ≤ m
  | .between least most _ _ => least ≤ n && n ≤ most

/-- A chamber of between 300 and 400 members may have 350, and not 299. -/
theorem between_three_and_four_hundred :
    (Size.between 300 400).allows 350 = true ∧ (Size.between 300 400).allows 299 = false := by
  decide

end Size

/-- A count holds no blocker. -/
instance : HasBlockers Count := HasBlockers.plain Count
/-- Counts mean the same as `Count.equal` says. -/
instance : Same Count := ⟨Count.equal⟩
/-- A size holds no blocker. -/
instance : HasBlockers Size := HasBlockers.plain Size
/-- Sizes mean the same when they are equal. -/
instance : Same Size := Same.byEq Size

end OWL
