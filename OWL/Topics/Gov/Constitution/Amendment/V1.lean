import OWL.Core

/-!
# Constitutional amendment, version 1

The topic `gov.constitution.amendment`.

- Question: what must an amendment to the constitution pass to be adopted?
- Standard facts: none, `NoFacts`. The standard question is about an amendment to a provision
  that no special rule protects. Where some parts are harder to amend, the cell's rule has an
  exception for them, and its local facts say which part an amendment touches.
- Answer: `steps`, every step an amendment must pass, in order, as Core's procedure steps: a
  vote in a body with the thresholds it needs, an actor's decision, a period that must pass, or
  a general election between two steps. A threshold says its share, what it is a share of, and
  whether the share must be reached or passed.
- Silence: where no written rule sets a procedure for amending the constitution, the answer is
  `noRule`.
- Checklist: none.

Version 1 does not record who may propose an amendment.
-/

namespace OWL.Topics.Gov.Constitution.Amendment.V1

open OWL

/-- What an amendment must pass. -/
structure Answer where
  /-- Every step an amendment must pass, in order. -/
  steps : List Step
  deriving DecidableEq, Repr

/-- An answer holds no outcome inside it, so no blocker. -/
instance : HasBlockers Answer := HasBlockers.plain Answer

/-- Two answers mean the same when their steps do, in order. -/
instance : Same Answer := ⟨fun a b => Same.same a.steps b.steps⟩

/-- The topic `gov.constitution.amendment`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.constitution.amendment"
    version := 1
    title := "Constitutional amendment"
    question := "What must an amendment to the constitution pass to be adopted?"
    silence := "With no written procedure for amending the constitution, the answer is noRule."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Constitution.Amendment.V1
