import OWL.Core

/-!
# Veto, version 1

The topic `gov.powers.veto`.

- Question: can the head of state block a law, and how is the veto overridden?
- Standard facts: none, `NoFacts`. The law is an ordinary law that the legislature has passed,
  and a veto is the head of state's refusal to sign or promulgate it, or its return to the
  legislature. A referral to a court is not a veto: the judicial-review topic asks about it.
- Answer: three outcomes. `kinds` lists the vetoes the head of state has: `whole`, against the
  whole law, and `part`, against some of its provisions, which the rest may pass without; empty
  where the head of state must promulgate every law. `override` is the procedure by which the
  legislature makes the law pass despite a veto. `time` is how long the head of state has to
  promulgate or veto.
- Silence: where the head of state has no veto, `kinds` is the empty list, citing the duty to
  promulgate, and `override` is `notApplicable`. Where a veto is final and cannot be overridden,
  `override` is `notApplicable`, citing the veto. Where the text sets no time, `time` is `noRule`;
  where the time rests on convention, `time` is undetermined with an `outside` blocker.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose president returns a whole bill
within ten days, overridden by two thirds of each chamber, answers with a veto of the whole law,
two votes and ten days. A parliamentary monarchy whose monarch must sanction each law within
fifteen days answers with no veto and a time of fifteen days. A one-party state whose president
promulgates the laws the national congress adopts answers with no veto. A federation whose
president may refuse to sign a law only for a breach of the constitution answers with a veto of
the whole law that the legislature cannot override.

Left out of version 1: the pocket veto, where a law dies unsigned when the legislature rises; how
many times a law may be returned; vetoes of a regional governor or a governor-general; and vetoes
of the budget alone.
-/

namespace OWL.Topics.Gov.Powers.Veto.V1

open OWL

/-- A kind of veto. -/
inductive Veto where
  /-- Against the whole law. -/
  | whole
  /-- Against some of the law's provisions, which the rest may pass without. -/
  | part
  deriving DecidableEq, Repr

/-- A veto holds no blocker. -/
instance : HasBlockers Veto := HasBlockers.plain Veto

/-- Vetoes mean the same when they are equal. -/
instance : Same Veto := Same.byEq Veto

/-- Whether the head of state can block a law, and how a veto is overridden. -/
structure Answer where
  /-- The kinds of veto the head of state has; empty where every law must be promulgated. -/
  kinds : Outcome (List Veto)
  /-- The steps by which the legislature overrides a veto, in order. -/
  override : Outcome (List Step)
  /-- How long the head of state has to promulgate or veto. -/
  time : Outcome Duration
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a => blockersOf a.kinds ++ blockersOf a.override ++ blockersOf a.time⟩

/-- Two answers mean the same when their kinds do, in any order, and their overrides and times
do. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.outcomesBy Same.sets a.kinds b.kinds && Same.same a.override b.override &&
      Same.same a.time b.time⟩

/-- The topic `gov.powers.veto`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.powers.veto"
    version := 1
    title := "Veto"
    question := "Can the head of state block a law, and how is the veto overridden?"
    silence := "No veto is an empty list of kinds, and the override is notApplicable. A final \
      veto's override is notApplicable. No time set is noRule; a time by convention is an \
      outside blocker."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Powers.Veto.V1
