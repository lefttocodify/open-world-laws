import OWL.Core.Date
import OWL.Core.Outcome

/-!
# Answers that mean the same

`Same` compares two answers by meaning, not by form. Lean's equality compares how a value is
written: two thirds written as 4/6 is a different value from 2/3, and a determined answer citing
the English text differs from the same answer citing the French. Comparisons across
jurisdictions, a blind reader's cases and the mutation check need the meaning instead.

For outcomes, two answers are the same when they have the same case and:

- both determined, with values that are the same; the citations are not compared;
- both undetermined, for the same kinds of reason: each blocker of one has a blocker of the same
  kind in the other (`Blocker.sameKind`);
- both not applicable, or both "no rule";
- both delegated, to the same tier, to the same body, or both to every tier below.

Core gives instances for Lean's own types, for lists, options and outcomes, and for its shared
vocabulary, where a ratio, a duration and a vote threshold compare by value. A topic gives one
for its answer type. `Same.byEq` serves a type whose equality already is its meaning, such as an
enumeration. There is deliberately no instance for every type with equality, which would compare
outcomes inside a structure by form.

What a later lint relies on: nothing; queries and the export call `Same.same`.
-/

namespace OWL

/-- How to tell whether two values mean the same. -/
class Same (α : Type) where
  /-- Whether the two values mean the same. -/
  same : α → α → Bool

namespace Same

/-- The instance for a type whose equality is its meaning, such as an enumeration. -/
abbrev byEq (α : Type) [DecidableEq α] : Same α :=
  ⟨fun a b => decide (a = b)⟩

end Same

/-- Booleans mean the same when they are equal. -/
instance : Same Bool := Same.byEq Bool
/-- Natural numbers mean the same when they are equal. -/
instance : Same Nat := Same.byEq Nat
/-- Integers mean the same when they are equal. -/
instance : Same Int := Same.byEq Int
/-- Strings mean the same when they are equal. -/
instance : Same String := Same.byEq String
/-- The unit value is always the same. -/
instance : Same Unit := Same.byEq Unit
/-- Dates mean the same when they are the same day. -/
instance : Same Date := Same.byEq Date
/-- Actors mean the same when they are equal. -/
instance : Same Actor := Same.byEq Actor

namespace Same

/-- Whether two lists have the same length and the same values, place by place. -/
def lists {α : Type} [Same α] : List α → List α → Bool
  | [], [] => true
  | a :: as, b :: bs => Same.same a b && lists as bs
  | _, _ => false

/-- Whether two lists hold the same values in any order: each item of one means the same as some
item of the other. -/
def sets {α : Type} [Same α] (xs ys : List α) : Bool :=
  xs.all (fun x => ys.any (Same.same x)) && ys.all (fun y => xs.any (Same.same y))

/-- Whether two lists of blockers give the same kinds of reason, each of one matched by one of
the other. -/
def reasons (xs ys : List Blocker) : Bool :=
  xs.all (fun x => ys.any (Blocker.sameKind x)) && ys.all (fun y => xs.any (Blocker.sameKind y))

/-- Whether two outcomes mean the same as the module comment describes, with their values
compared by `f`, such as `Same.sets` for a list whose order means nothing. -/
def outcomesBy {α : Type} (f : α → α → Bool) : Outcome α → Outcome α → Bool
  | .determined a _ _, .determined b _ _ => f a b
  | .undetermined xs _, .undetermined ys _ => Same.reasons xs ys
  | .notApplicable .., .notApplicable .. => true
  | .noRule .., .noRule .. => true
  | .delegated s _ _, .delegated t _ _ => decide (s = t)
  | _, _ => false

end Same

/-- Lists mean the same when they have the same values, place by place. -/
instance {α : Type} [Same α] : Same (List α) := ⟨Same.lists⟩

/-- Options mean the same when both are empty, or both hold values that mean the same. -/
instance {α : Type} [Same α] : Same (Option α) where
  same
    | some a, some b => Same.same a b
    | none, none => true
    | _, _ => false

/-- Outcomes mean the same as the module comment describes: same case, and the same values,
kinds of reason or target. -/
instance {α : Type} [Same α] : Same (Outcome α) := ⟨Same.outcomesBy Same.same⟩

end OWL
