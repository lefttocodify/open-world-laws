import OWL.Core

/-!
# Dissolution of the legislature, version 1

The topic `gov.legislature.dissolution`.

- Question: can the executive dissolve the legislature?
- Standard facts: none, `NoFacts`. The chamber is the lower or only chamber of this tier's
  legislature, and a dissolution ends its term early and calls a general election.
- Answer: two outcomes. `ways` lists each way the chamber may be dissolved, the chamber's own vote
  to dissolve itself among them: the steps, in order, each naming its actors, so that a
  dissolution by the head of state on the head of government's proposal is an `initiative` and a
  `decision`, and the ground, `discretion` where the actor may dissolve for any reason and
  `stated` where only on a ground the text states, such as the failure to elect a head of
  government. The ways compare as a set. `bars` lists the periods and conditions in which no
  dissolution may happen, such as the year after an election or a state of emergency; they
  compare as a set.
- Silence: where the chamber serves a fixed term and no text gives anyone the power to dissolve
  it, `ways` is the empty list, citing the provision that fixes the term, and `bars` is
  `notApplicable`. Where the text gives a power to dissolve and says nothing on when it may not be
  used, `bars` is the empty list, citing the power. A dissolution that rests on convention is
  undetermined with an `outside` blocker.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose chambers serve fixed terms that
no one may cut short answers with no ways. A parliamentary monarchy whose monarch dissolves on the
prime minister's proposal, not within a year of the last dissolution, nor while a motion of
censure is pending, nor during a state of emergency, answers with one way at discretion and three
bars. A one-party state whose national congress serves a fixed term, extended only in an
emergency, answers with no ways. A federation whose president may dissolve the lower chamber only
when it fails to elect a chancellor, or loses a vote of confidence, answers with two ways on
stated grounds.

Left out of version 1: upper chambers, and regional legislatures that the centre may dissolve; the
date of the new election; who governs until it; and whether a dissolved chamber's standing
committee sits on.
-/

namespace OWL.Topics.Gov.Legislature.Dissolution.V1

open OWL

/-- On what ground a dissolution may happen. -/
inductive Ground where
  /-- For any reason, at the actor's discretion. -/
  | discretion
  /-- Only on a ground the text states, such as the failure to elect a head of government. -/
  | stated
  deriving DecidableEq, Repr

/-- One way the chamber may be dissolved. -/
structure Way where
  /-- On what ground. -/
  ground : Ground
  /-- The steps, in order. -/
  steps : List Step
  /-- A way has at least one step. -/
  listed : steps ≠ [] := by simp
  deriving DecidableEq, Repr

/-- A period or a condition in which no dissolution may happen. -/
inductive Bar where
  /-- Within this period after a general election. -/
  | afterElection (period : Duration)
  /-- Within this period after the last dissolution. -/
  | afterDissolution (period : Duration)
  /-- Within this period before the chamber's term ends. -/
  | beforeTermEnds (period : Duration)
  /-- During a state of emergency. -/
  | emergency
  /-- While a motion of censure or no confidence is pending. -/
  | motionPending
  /-- Any other bar, as the text names it. -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- A ground holds no blocker. -/
instance : HasBlockers Ground := HasBlockers.plain Ground

/-- Grounds mean the same when they are equal. -/
instance : Same Ground := Same.byEq Ground

/-- A way holds no blocker. -/
instance : HasBlockers Way := HasBlockers.plain Way

/-- Two ways mean the same when their grounds are equal and their steps mean the same in order. -/
instance : Same Way := ⟨fun a b => a.ground == b.ground && Same.lists a.steps b.steps⟩

/-- A bar holds no blocker. -/
instance : HasBlockers Bar := HasBlockers.plain Bar

/-- Whether two bars mean the same: the same kind, with periods compared by meaning. -/
def Bar.equal : Bar → Bar → Bool
  | .afterElection p, .afterElection q => p.equal q
  | .afterDissolution p, .afterDissolution q => p.equal q
  | .beforeTermEnds p, .beforeTermEnds q => p.equal q
  | .emergency, .emergency => true
  | .motionPending, .motionPending => true
  | .other m, .other n => m == n
  | _, _ => false

/-- Bars mean the same as `Bar.equal` says. -/
instance : Same Bar := ⟨Bar.equal⟩

/-- How the chamber may be dissolved, and when it may not. -/
structure Answer where
  /-- Each way the chamber may be dissolved; empty where no one may. -/
  ways : Outcome (List Way)
  /-- When no dissolution may happen. -/
  bars : Outcome (List Bar)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its two outcomes. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.ways ++ blockersOf a.bars⟩

/-- Two answers mean the same when their ways and their bars do, in any order. -/
instance : Same Answer :=
  ⟨fun a b => Same.outcomesBy Same.sets a.ways b.ways && Same.outcomesBy Same.sets a.bars b.bars⟩

/-- A year after an election is the same bar as twelve months after it, and not the same as a
year after the last dissolution. -/
theorem bars_by_meaning :
    Same.same (Bar.afterElection { count := 1, unit := .year })
      (Bar.afterElection { count := 12, unit := .month }) = true ∧
    Same.same (Bar.afterElection { count := 1, unit := .year })
      (Bar.afterDissolution { count := 1, unit := .year }) = false := by
  decide

/-- The topic `gov.legislature.dissolution`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.legislature.dissolution"
    version := 1
    title := "Dissolution of the legislature"
    question := "Can the executive dissolve the legislature?"
    silence := "A fixed term that no text lets anyone cut short is an empty list of ways, and bars \
      are notApplicable. A power to dissolve with nothing on when it may not be used has no bars."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Legislature.Dissolution.V1
