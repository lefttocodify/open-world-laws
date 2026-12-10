import OWL.Core

/-!
# Constitutional amendment, version 1

The topic `gov.constitution.amendment`.

- Question: what must an amendment to the constitution pass to be adopted?
- Standard facts: none, `NoFacts`. The standard question is about an amendment to a provision
  that no special rule protects. Where some parts are harder to amend, the cell's rule has an
  exception for them, and its local facts say which part an amendment touches.
- Answer: `steps`, every step an amendment must pass, in order: a vote in a body with the
  threshold it needs, the assent of an actor, a period that must pass, or a general election
  between two steps. A threshold says its share, what it is a share of, and whether the share
  must be reached or passed.
- Silence: where no written rule sets a procedure for amending the constitution, the answer is
  `noRule`.
- Checklist: none.

Version 1 does not record who may propose an amendment.
-/

namespace OWL.Topics.Gov.Constitution.Amendment.V1

open OWL

/-- One step an amendment must pass. -/
inductive Step where
  /-- A vote in a body, with the threshold it needs. -/
  | vote (body : Actor) (threshold : VoteThreshold)
  /-- The assent of an actor, such as a head of state who signs the amendment. -/
  | assent (actor : Actor)
  /-- A period that must pass before the next step. -/
  | wait (period : Duration)
  /-- A general election of the legislature before the next step. -/
  | election
  deriving DecidableEq, Repr

/-- Whether two steps mean the same: thresholds and periods compare by value. -/
def Step.equal : Step → Step → Bool
  | .vote b t, .vote b' t' => b == b' && Same.same t t'
  | .assent a, .assent a' => a == a'
  | .wait p, .wait p' => Same.same p p'
  | .election, .election => true
  | _, _ => false

/-- What an amendment must pass. -/
structure Answer where
  /-- Every step an amendment must pass, in order. -/
  steps : List Step
  deriving DecidableEq, Repr

/-- A step holds no blocker. -/
instance : HasBlockers Step := HasBlockers.plain Step

/-- Steps mean the same as `Step.equal` says. -/
instance : Same Step := ⟨Step.equal⟩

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
