import OWL.Core

/-!
# Head of state term limit, version 1

The topic `gov.head-of-state.term-limit`.

- Question: how long is the head of state's term, and how many terms may one person serve?
- Standard facts: none, `NoFacts`.
- Answer: two outcomes, so that each can be settled on its own. `term` is the length of one term
  as a `Duration` in the law's own unit. `limit` is how many terms one person may serve: no
  limit, a number in a lifetime, or a number in a row.
- Silence: where the head of state is a hereditary monarch or holds office for life, the question
  does not apply, and the whole answer is `notApplicable`, citing the text that sets up the
  office. Where no written rule fixes a term, `term` is `noRule`. Where the term is written and
  the text says nothing about serving again, `limit` is determined as `unlimited`, citing the
  provision that sets the term. A limit that rests on convention or case law is undetermined with
  an `outside` blocker.
- Checklist: none.
-/

namespace OWL.Topics.Gov.HeadOfState.TermLimit.V1

open OWL

/-- How many terms one person may serve. -/
inductive Limit where
  /-- No limit on the number of terms. -/
  | unlimited
  /-- At most this many terms in a lifetime. -/
  | total (terms : Nat) (positive : 0 < terms := by decide)
  /-- At most this many terms in a row; after a break, the same person may serve again. -/
  | consecutive (terms : Nat) (positive : 0 < terms := by decide)
  deriving DecidableEq, Repr

/-- The term and the limit on terms. -/
structure Answer where
  /-- The length of one term, in the law's own unit. -/
  term : Outcome Duration
  /-- How many terms one person may serve. -/
  limit : Outcome Limit
  deriving DecidableEq, Repr

/-- A limit holds no blocker. -/
instance : HasBlockers Limit := HasBlockers.plain Limit

/-- Limits mean the same when they are equal. -/
instance : Same Limit := Same.byEq Limit

/-- The blockers of an answer are those of its two outcomes. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.term ++ blockersOf a.limit⟩

/-- Two answers mean the same when their terms and their limits do. -/
instance : Same Answer := ⟨fun a b => Same.same a.term b.term && Same.same a.limit b.limit⟩

/-- The topic `gov.head-of-state.term-limit`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.head-of-state.term-limit"
    version := 1
    title := "Head of state term limit"
    question := "How long is the head of state's term, and how many terms may one person serve?"
    silence := "A hereditary or life office is notApplicable. No written term is noRule for the \
      term. A written term with nothing on serving again is an unlimited limit."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.HeadOfState.TermLimit.V1
