import OWL.Core

/-!
# Confidence, version 1

The topic `gov.powers.confidence`.

- Question: can the legislature remove the government by a vote of no confidence, and by what
  vote?
- Standard facts: none, `NoFacts`. The government is the head of government and the ministers
  together, and the motion is one of censure or no confidence in the government as a whole,
  moved in the lower or only chamber of this tier's legislature.
- Answer: two outcomes. `motion` is the procedure that adopts the motion, in order: who may move
  it, as an `initiative` with its movers, any period that must pass before the vote, as a `wait`,
  and the vote with its threshold. `follows` is what happens when the motion is adopted: the
  government must `resign`; the motion names a `successor`, who takes the head of government's
  place; or the government must resign unless the legislature is dissolved, `resignOrDissolve`.
- Silence: where the government does not answer to the legislature, as where the head of state
  heads it for a fixed term, the whole answer is `notApplicable`, citing the text that sets up the
  executive. Where the government answers to the legislature and no text provides a motion,
  `motion` and `follows` are `noRule`. Where the text provides a motion and says nothing on what
  follows, `follows` is `noRule`; where what follows rests on convention, it is undetermined with
  an `outside` blocker.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose president heads the
government for a fixed term answers `notApplicable`, citing the text that gives the president the
executive power. A parliamentary monarchy whose lower chamber may adopt a motion of censure,
moved by a tenth of the deputies and naming a candidate, by a majority of all deputies, answers
with an initiative, a vote and `successor`. A one-party state whose national congress may remove
the premier and the ministers on the motion of its presidium, by a majority of all deputies,
answers with an initiative, a vote and `resign`. A federation whose lower chamber may express its
lack of confidence only by electing a successor by a majority of all members, forty-eight hours
after the motion, answers with an initiative, a wait, a vote and `successor`.

Left out of version 1: motions against a single minister; the question of confidence that the
government puts to the legislature, and the vote that invests a new government; motions in an
upper chamber; limits on moving a motion again; and who governs after the government resigns.
-/

namespace OWL.Topics.Gov.Powers.Confidence.V1

open OWL

/-- What happens when the legislature adopts a motion of no confidence. -/
inductive Consequence where
  /-- The government must resign. -/
  | resign
  /-- The motion names a successor, who takes the head of government's place. -/
  | successor
  /-- The government must resign unless the legislature is dissolved. -/
  | resignOrDissolve
  deriving DecidableEq, Repr

/-- A consequence holds no blocker. -/
instance : HasBlockers Consequence := HasBlockers.plain Consequence

/-- Consequences mean the same when they are equal. -/
instance : Same Consequence := Same.byEq Consequence

/-- How the legislature adopts a motion of no confidence, and what follows. -/
structure Answer where
  /-- The steps that adopt the motion, in order. -/
  motion : Outcome (List Step)
  /-- What happens when the motion is adopted. -/
  follows : Outcome Consequence
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its two outcomes. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.motion ++ blockersOf a.follows⟩

/-- Two answers mean the same when their motions do, steps in order, and what follows does. -/
instance : Same Answer :=
  ⟨fun a b => Same.same a.motion b.motion && Same.same a.follows b.follows⟩

/-- The topic `gov.powers.confidence`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.powers.confidence"
    version := 1
    title := "Confidence"
    question := "Can the legislature remove the government by a vote of no confidence, and by \
      what vote?"
    silence := "A government that does not answer to the legislature is notApplicable. No text on \
      a motion is noRule for the motion and what follows; nothing on what follows is noRule for \
      that part."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Powers.Confidence.V1
