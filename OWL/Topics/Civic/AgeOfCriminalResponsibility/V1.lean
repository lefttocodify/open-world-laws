import OWL.Core

/-!
# Age of criminal responsibility, version 1

The topic `civic.age-of-criminal-responsibility`.

- Question: from what age can a person be held criminally responsible?
- Standard facts: none, `NoFacts`.
- Answer: three outcomes, so that each can be settled on its own, each an `Age`.
  - `minimum`: the youngest age at which the written law lets a person be held criminally
    responsible for any offence at all. No one younger can be, whatever the offence.
  - `general`: the age from which a person can be held responsible for every offence. Some laws
    allow it first for a list of serious offences only, as from 14 for those and from 16 for the
    rest; where the law makes no such difference, `general` is the same age as `minimum`.
  - `presumption`: the age below which the law presumes that a child cannot be responsible, a
    presumption that the prosecution may rebut in a given case.
- Silence: each field on its own. A law that sets only a rebuttable presumption has no age below
  which responsibility is impossible, so `minimum` is `noRule` there; a law without a presumption
  makes `presumption` `noRule`. A rule that rests on case law, such as a presumption that courts
  apply, is undetermined with an `outside` blocker of kind `caseLaw`.
- Checklist: none.
- Left out of version 1: a condition that a child above the minimum be shown mature enough in each
  case, which a cell records in its notes; the age from which adult rather than juvenile criminal
  law applies; the measures a law provides for children below the minimum, other than penalties;
  and ages counted in another calendar, which an `Age` cannot hold, where a cell answers with a
  `gap` blocker.
-/

namespace OWL.Topics.Civic.AgeOfCriminalResponsibility.V1

open OWL

/-- The ages of criminal responsibility. -/
structure Answer where
  /-- The youngest age at which a person can be held responsible for any offence. -/
  minimum : Outcome Age
  /-- The age from which a person can be held responsible for every offence. -/
  general : Outcome Age
  /-- The age below which the law presumes, until shown otherwise, that a child is not
  responsible. -/
  presumption : Outcome Age
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a => blockersOf a.minimum ++ blockersOf a.general ++ blockersOf a.presumption⟩

/-- Two answers mean the same when each of their three outcomes does. -/
instance : Same Answer :=
  ⟨fun a b => Same.same a.minimum b.minimum && Same.same a.general b.general &&
    Same.same a.presumption b.presumption⟩

/-- The topic `civic.age-of-criminal-responsibility`, version 1. -/
abbrev topic : Topic :=
  { id := "civic.age-of-criminal-responsibility"
    version := 1
    title := "Age of criminal responsibility"
    question := "From what age can a person be held criminally responsible?"
    silence := "Each age on its own: no written minimum, as where the law sets only a \
      rebuttable presumption, is noRule for the minimum, and no written presumption is noRule \
      for the presumption."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Civic.AgeOfCriminalResponsibility.V1
