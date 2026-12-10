import OWL.Core.Gaps
import OWL.Core.Same
import OWL.Core.Matter

/-!
# Only these, or all but these

Laws say what a power reaches in two ways: by listing what it may reach, as "a decree may deal
only with these matters", or by listing what it may not, as "a decree may not deal with the
constitution, elections or taxes", which leaves everything else. `Among` holds either, over one of
Core's lists such as `Right` or `Matter`, so that every topic writes the two alike.

- `only`: these, and nothing else.
- `allBut`: everything but these.

The two are never the same, even where a list names everything Core's list holds, since the answer
records how the text writes it. Two values of one kind mean the same when their lists hold the
same items in any order. The items are plain values, so an `Among` holds no blocker: it is for
Core's lists, not for outcomes.

What a later lint relies on: an `Among` in a cell is a literal constructor application with a
literal list, such as `.allBut [.constitution .anyPart, .elections]`.
-/

namespace OWL

/-- Only these, or all but these: what a power reaches, as a list of what it may reach or of what
it may not. -/
inductive Among (α : Type) where
  /-- These, and nothing else. -/
  | only (items : List α)
  /-- Everything but these. -/
  | allBut (items : List α)
  deriving DecidableEq, Repr

/-- Whether two values mean the same: the same kind, with the same items in any order. -/
def Among.equal {α : Type} [Same α] : Among α → Among α → Bool
  | .only xs, .only ys => Same.sets xs ys
  | .allBut xs, .allBut ys => Same.sets xs ys
  | _, _ => false

/-- An `Among` holds no blocker: its items are plain values. -/
instance {α : Type} : HasBlockers (Among α) := HasBlockers.plain (Among α)

/-- Values mean the same as `Among.equal` says. -/
instance {α : Type} [Same α] : Same (Among α) := ⟨Among.equal⟩

/-- Every matter but taxes and the budget is the same in either order, and is not the same as
only those two. -/
theorem Among.one_kind_and_a_set :
    Same.same (Among.allBut [Matter.tax, .budget]) (.allBut [.budget, .tax]) = true ∧
    Same.same (Among.allBut [Matter.tax, .budget]) (.only [.tax, .budget]) = false := by
  decide

end OWL
