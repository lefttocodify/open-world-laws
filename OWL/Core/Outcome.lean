import OWL.Core.Actor
import OWL.Core.Blocker

/-!
# Outcomes

An `Outcome` is the answer to a legal question under an encoding. Its five cases say five
different things about the law, and none can stand in for another without making a cell say
something false.

- `determined`: the text settles it, and the answer cites the text.
- `undetermined`: something specific stands in the way, and every blocker is listed.
- `notApplicable`: the institution the question is about does not exist here, as the text that
  sets up what exists instead shows.
- `noRule`: there is no written rule on this at this tier. The outcome lists the official indexes
  searched and the terms used, and cites what was read on the point and found silent: the nearest
  provisions, or a statement by an authority that there is no rule, where one exists.
- `delegated`: another tier or another body sets the rule, or every tier below this one sets it
  for itself, and the answer cites the text that leaves it to them.

Each case carries a proof that what it must hold is there: a determined, not applicable or
delegated answer cites at least one provision, an undetermined answer lists at least one blocker,
and a "no rule" answer lists at least one search. The proofs are found by `simp` when the list is
written out, so a cell never writes one by hand, and the export leaves them out.

What a later lint relies on: an outcome in a cell is a literal constructor application whose
citations are `Cite` values written out or named, whose amounts are numerals, and whose target is
written out: `.tier` with a string literal, `.body` with an actor written out, such as
`.body .legislature` or `.body (.other "wage board")`, or `.below`.
-/

namespace OWL

/-- Who sets a rule that this tier leaves to someone else. -/
inductive Target where
  /-- Another jurisdiction, such as a region, a city or a union, by its id. -/
  | tier (jurisdiction : String)
  /-- A body of this jurisdiction, such as a wage board, as Core's `Actor`: one the list names,
  such as `.legislature`, or `.other` or `.independentBody` with the name the text gives it. -/
  | body (actor : Actor)
  /-- Every jurisdiction below this one by id, each for itself, as a federation leaves the age of
  majority to its states: from `ZZ`, every jurisdiction whose id continues `ZZ` with `/` or `-`,
  such as `ZZ/harbour`. `Target.reaches` says which. -/
  | below
  deriving DecidableEq, Repr

/-- The answer to a legal question under an encoding. -/
inductive Outcome (α : Type) where
  /-- The text settles it: `value` is the answer and `basis` the citations it rests on. -/
  | determined (value : α) (basis : List Cite) (cited : basis ≠ [] := by simp)
  /-- Something specific stands in the way; every blocker is listed. -/
  | undetermined (blockers : List Blocker) (listed : blockers ≠ [] := by simp)
  /-- The institution the question is about does not exist here; `basis` cites the text that
  sets up what exists instead. -/
  | notApplicable (why : String) (basis : List Cite) (cited : basis ≠ [] := by simp)
  /-- No written rule on this at this tier: `searched` lists the official indexes searched and
  the terms used, and `evidence` cites what was read on the point and found silent, the nearest
  provisions, or a statement by an authority that there is no rule, where one exists. It is empty
  where there is neither. -/
  | noRule (searched : List String) (evidence : List Cite) (made : searched ≠ [] := by simp)
  /-- The rule is set by another tier or body; `basis` cites the text that leaves it to them. -/
  | delegated (to : Target) (basis : List Cite) (cited : basis ≠ [] := by simp)
  deriving DecidableEq, Repr

namespace Outcome

variable {α β : Type}

/-- Whether the text settles the answer. -/
def isDetermined : Outcome α → Bool
  | .determined .. => true
  | _ => false

/-- The answer, when the text settles it. -/
def value? : Outcome α → Option α
  | .determined v _ _ => some v
  | _ => none

/-- The blockers of an undetermined outcome, and none for any other case. Blockers inside a
determined value are not included; `OWL.blockersOf` finds those too. -/
def stops : Outcome α → List Blocker
  | .undetermined bs _ => bs
  | _ => []

/-- The same outcome with a function applied to a determined value. Citations, blockers and
every other case are kept. -/
def map (f : α → β) : Outcome α → Outcome β
  | .determined v b h => .determined (f v) b h
  | .undetermined bs h => .undetermined bs h
  | .notApplicable w b h => .notApplicable w b h
  | .noRule s e h => .noRule s e h
  | .delegated t b h => .delegated t b h

/-- The outcome of `f` on a determined value, with every other case kept as it is. For a need
that takes one field of another cell's answer when that field is itself an outcome, as a
prosecutor's term taken from a judge's: the term's own outcome, not applicable or "no rule"
included, comes through whole, with its own citations and blockers. The citations of the
determined value are dropped, since `f`'s outcome cites what it rests on and `cite` adds the
provision that refers to it. An outcome that is not determined is kept with its blockers,
citations, searches or target, and `f` is not applied, so the result never merges the blockers
of the two. -/
def bind (f : α → Outcome β) : Outcome α → Outcome β
  | .determined v _ _ => f v
  | .undetermined bs h => .undetermined bs h
  | .notApplicable w b h => .notApplicable w b h
  | .noRule s e h => .noRule s e h
  | .delegated t b h => .delegated t b h

/-- Chaining gives the second outcome when the first is determined, and keeps the first when it
is not: a field taken from an answer that is not applicable stays not applicable. -/
theorem bind_takes_the_second_or_keeps_the_first (c : Cite) :
    (Outcome.determined [68] [c]).bind (fun ages => Outcome.determined ages.length [c]) =
      Outcome.determined 1 [c] ∧
    (Outcome.notApplicable "no such court" [c] : Outcome (List Nat)).bind
        (fun ages => Outcome.determined ages.length [c]) =
      Outcome.notApplicable "no such court" [c] :=
  ⟨rfl, rfl⟩

/-- The same outcome with `extra` citations in front of its basis, for an answer taken over from
somewhere else through a provision that refers to it. Undetermined and "no rule" outcomes are
kept as they are. -/
def cite (extra : List Cite) : Outcome α → Outcome α
  | .determined v b h => .determined v (extra ++ b) (by simp [h])
  | .notApplicable w b h => .notApplicable w (extra ++ b) (by simp [h])
  | .delegated t b h => .delegated t (extra ++ b) (by simp [h])
  | o => o

end Outcome

end OWL
