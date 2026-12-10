import OWL.Core

/-!
# Incompatible offices, version 1

The topic `gov.powers.incompatibility`.

- Question: may a member of the government sit in the legislature, and may a judge sit in the
  legislature or the government?
- Standard facts: none, `NoFacts`. The government is the head of government and the ministers; a
  seat in the legislature is a seat in either chamber of this tier's legislature; a judge is a
  judge of the ordinary courts or of the apex court, in a permanent post.
- Answer: three outcomes, one for each pair of offices, so that each can be settled on its own.
  `ministerInLegislature` is whether a member of the government may sit in the legislature,
  `judgeInLegislature` whether a judge may, and `judgeInGovernment` whether a judge may be a
  member of the government. Each is `barred`, where the text forbids holding both, by a bar or by
  the loss of one office on taking the other; `allowed`, where the text lets one person hold both;
  or `required`, where the holder of the first must hold the second, as a minister who must sit
  in the legislature.
- Silence: where no text bars, allows or requires holding both offices, that pair is `noRule`. A
  text that bars only the offices incompatible with an open standard, such as the independence of
  the judiciary, leaves each pair undetermined with a `human` blocker. A pair that rests on
  convention or case law is undetermined with an `outside` blocker.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose members of the legislature may
hold no office under the government answers `barred` for both pairs with the legislature, and
`noRule` for a judge in the government where no text speaks to it. A parliamentary monarchy whose
ministers sit in the legislature by convention, and whose judges are disqualified from it by
statute, answers with an `outside` blocker for ministers and `barred` for judges. A one-party
state whose constitution lets deputies of the national congress serve as ministers answers
`allowed` for them. A federation whose judges may belong neither to the legislature nor to the
government, and whose ministers keep their seats, answers `barred` twice and `allowed` once.

Left out of version 1: the head of state's incompatibilities; the offices and private work that a
member of the legislature may not hold; regional offices held with national ones; and the
incompatibilities of the chief prosecutor, the ombudsman and the members of the election body.
-/

namespace OWL.Topics.Gov.Powers.Incompatibility.V1

open OWL

/-- Whether one person may hold two offices. -/
inductive Combination where
  /-- The text forbids holding both. -/
  | barred
  /-- The text lets one person hold both. -/
  | allowed
  /-- The holder of the first office must hold the second. -/
  | required
  deriving DecidableEq, Repr

/-- A combination holds no blocker. -/
instance : HasBlockers Combination := HasBlockers.plain Combination

/-- Combinations mean the same when they are equal. -/
instance : Same Combination := Same.byEq Combination

/-- Whether three pairs of offices may be held together. -/
structure Answer where
  /-- Whether a member of the government may sit in the legislature. -/
  ministerInLegislature : Outcome Combination
  /-- Whether a judge may sit in the legislature. -/
  judgeInLegislature : Outcome Combination
  /-- Whether a judge may be a member of the government. -/
  judgeInGovernment : Outcome Combination
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a =>
    blockersOf a.ministerInLegislature ++ blockersOf a.judgeInLegislature ++
      blockersOf a.judgeInGovernment⟩

/-- Two answers mean the same when their three outcomes do. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.same a.ministerInLegislature b.ministerInLegislature &&
      Same.same a.judgeInLegislature b.judgeInLegislature &&
      Same.same a.judgeInGovernment b.judgeInGovernment⟩

/-- The topic `gov.powers.incompatibility`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.powers.incompatibility"
    version := 1
    title := "Incompatible offices"
    question := "May a member of the government sit in the legislature, and may a judge sit in \
      the legislature or the government?"
    silence := "No text that bars, allows or requires holding both offices is noRule for that \
      pair. A bar on offices incompatible with an open standard is a human blocker."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Powers.Incompatibility.V1
