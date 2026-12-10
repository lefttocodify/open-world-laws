import OWL.Core

/-!
# Head of state removal, version 1

The topic `gov.head-of-state.removal`.

- Question: who can remove the head of state, and by what vote?
- Standard facts: none, `NoFacts`. A removal ends the holder's time in office before the term
  ends and against the holder's will: by impeachment, by a vote of dismissal, by a recall vote of
  the electorate, or by another body's declaration that the holder can no longer serve. Death,
  resignation, abdication and the end of the term are not removals.
- Answer: `ways`, Core's `Removal` for each way: the steps, in order, each naming its actors, with
  who may start a removal as an `initiative` with its movers, and whether the way is open to any
  reason or only to a cause the text states. The ways compare as a set.
- Silence: where the text says nothing on removing the head of state, `ways` is `noRule`. An empty
  list says that the text rules removal out in so many words. A removal that rests on convention
  is undetermined with an `outside` blocker.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose lower chamber impeaches by a
majority and whose senate convicts by two thirds answers with one way for cause, two votes in
order. A parliamentary monarchy whose monarch's person is inviolable and whose text sets no way to
remove the monarch answers `noRule`, or an empty list where the text rules removal out. A
one-party state whose national congress may remove the state president by a majority of all
deputies, on the motion of its presidium or of a number of deputies, answers with one way at
will. A federation whose president is impeached by either chamber before the constitutional court
answers with a way for cause whose last step is the court's decision.

Left out of version 1: suspension from office pending a decision; regency, where another person
exercises the office while the holder keeps it; the removal of an acting head of state; and the
bar on standing again after removal.
-/

namespace OWL.Topics.Gov.HeadOfState.Removal.V1

open OWL

/-- The ways the head of state may be removed. -/
structure Answer where
  /-- Each way to remove the head of state before the term ends; empty where the text rules
  removal out. -/
  ways : Outcome (List Removal)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its ways. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.ways⟩

/-- Two answers mean the same when their ways do, in any order. -/
instance : Same Answer := ⟨fun a b => Same.outcomesBy Same.sets a.ways b.ways⟩

/-- The topic `gov.head-of-state.removal`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.head-of-state.removal"
    version := 1
    title := "Head of state removal"
    question := "Who can remove the head of state, and by what vote?"
    silence := "No text on removing the head of state is noRule. An empty list says the text \
      rules removal out."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.HeadOfState.Removal.V1
