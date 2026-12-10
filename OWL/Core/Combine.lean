import OWL.Core.Outcome

/-!
# Combining outcomes

`and`, `or`, `all` and `any` combine yes-or-no outcomes in three-valued logic, so that no cell
writes its own version.

- A determined `false` settles a conjunction, and a determined `true` settles a disjunction, even
  when another part is undetermined. The settling part is returned with its own citations.
- When every part is determined, the answer is determined and cites every part.
- Otherwise the parts that settle nothing decide. If any of them is undetermined, the answer is
  undetermined and keeps every blocker of every undetermined part, so a reader sees all of them.
  If none is, the first not applicable, "no rule" or delegated part is carried through as it is,
  with its citations.

An outcome can hold only one case, so when an undetermined part meets a not applicable, "no rule"
or delegated part, the undetermined part wins and the other is not shown. That keeps the partial
flag honest: an answer with an open blocker is never reported as finished. A blocker that records
such a part is a candidate for a later version of Core.

`all` and `any` take a list that is not empty, because an empty conjunction would be a
determined answer with nothing to cite.

What a later lint relies on: nothing beyond the rules for outcomes. A cell combines outcomes with
these functions and never matches on a combination's parts itself.
-/

namespace OWL

namespace Outcome

/-- The negation: a determined answer flips and keeps its citations; any other case is kept. -/
def not : Outcome Bool → Outcome Bool
  | .determined b basis h => .determined (!b) basis h
  | o => o

/-- Both, in three-valued logic. A determined `false` settles it. -/
def and : Outcome Bool → Outcome Bool → Outcome Bool
  | .determined false b h, _ => .determined false b h
  | _, .determined false b h => .determined false b h
  | .determined true b h, .determined true c _ => .determined true (b ++ c) (by simp [h])
  | .determined true _ _, o => o
  | o, .determined true _ _ => o
  | .undetermined xs h, .undetermined ys _ => .undetermined (xs ++ ys) (by simp [h])
  | .undetermined xs h, _ => .undetermined xs h
  | _, .undetermined ys h => .undetermined ys h
  | o, _ => o

/-- Either, in three-valued logic. A determined `true` settles it. -/
def or : Outcome Bool → Outcome Bool → Outcome Bool
  | .determined true b h, _ => .determined true b h
  | _, .determined true b h => .determined true b h
  | .determined false b h, .determined false c _ => .determined false (b ++ c) (by simp [h])
  | .determined false _ _, o => o
  | o, .determined false _ _ => o
  | .undetermined xs h, .undetermined ys _ => .undetermined (xs ++ ys) (by simp [h])
  | .undetermined xs h, _ => .undetermined xs h
  | _, .undetermined ys h => .undetermined ys h
  | o, _ => o

/-- `first` and every outcome in `rest`, combined with `and` from the left. -/
def allFrom (first : Outcome Bool) : List (Outcome Bool) → Outcome Bool
  | [] => first
  | next :: rest => first.and (allFrom next rest)

/-- `first` or any outcome in `rest`, combined with `or` from the left. -/
def anyFrom (first : Outcome Bool) : List (Outcome Bool) → Outcome Bool
  | [] => first
  | next :: rest => first.or (anyFrom next rest)

/-- Every outcome in a list that is not empty. -/
def all (os : List (Outcome Bool)) (nonempty : os ≠ [] := by simp) : Outcome Bool :=
  match os, nonempty with
  | first :: rest, _ => allFrom first rest

/-- Any outcome in a list that is not empty. -/
def any (os : List (Outcome Bool)) (nonempty : os ≠ [] := by simp) : Outcome Bool :=
  match os, nonempty with
  | first :: rest, _ => anyFrom first rest

/-- A determined `false` settles a conjunction whatever the other part is. -/
theorem and_false_left (b : List Cite) (h : b ≠ []) (o : Outcome Bool) :
    (Outcome.determined false b h).and o = .determined false b h := by
  cases o <;> rfl

/-- A determined `true` settles a disjunction whatever the other part is. -/
theorem or_true_left (b : List Cite) (h : b ≠ []) (o : Outcome Bool) :
    (Outcome.determined true b h).or o = .determined true b h := by
  cases o <;> rfl

/-- A determined `false` on the right settles a conjunction with an undetermined part. -/
theorem undetermined_and_false (xs : List Blocker) (hx : xs ≠ []) (b : List Cite)
    (h : b ≠ []) :
    (Outcome.undetermined xs hx).and (.determined false b h) = .determined false b h := rfl

/-- Two undetermined parts keep every blocker of both. -/
theorem and_keeps_every_blocker (xs ys : List Blocker) (hx : xs ≠ []) (hy : ys ≠ []) :
    (Outcome.undetermined xs hx).and (.undetermined ys hy) =
      .undetermined (xs ++ ys) (by simp [hx]) := rfl

/-- Negating twice gives back the same outcome. -/
theorem not_not (o : Outcome Bool) : o.not.not = o := by
  cases o with
  | determined v b h => cases v <;> rfl
  | _ => rfl

end Outcome

end OWL
