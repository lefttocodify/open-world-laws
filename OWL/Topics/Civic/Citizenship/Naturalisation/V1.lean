import OWL.Core

/-!
# Residence for naturalisation, version 1

The topic `civic.citizenship.naturalisation`.

- Question: how many years of residence does naturalisation require?
- Standard facts: none, `NoFacts`. The applicant is an adult foreign national who has lived in the
  jurisdiction lawfully and without a break, is not married to a citizen, is not a refugee or
  stateless, was not born there, holds no nationality the law favours, and is in no other class the
  law treats differently.
- Answer: `Answer.residence`, the shortest period of residence after which the applicant may
  apply, as a `Duration` in the law's own unit. Where the law counts only residence under a
  particular permit, the period counts from that permit.
- Silence: where the jurisdiction has no naturalisation at all, the answer is `notApplicable`,
  citing the text that sets up how citizenship is acquired instead. Where naturalisation exists
  and no written rule sets a period, as where it is granted by decree at discretion, the answer is
  `noRule`. Where a federation adds periods at more than one tier, each tier answers for its own
  period.
- Checklist: none.
- Left out of version 1: the other conditions, such as language, income, conduct or a test, and the
  discretion to refuse; how much absence the period allows; shorter periods for spouses, refugees,
  people born in the jurisdiction or nationals of favoured countries, and the period of any other
  class the law treats differently, which cells encode as exceptions; and periods of an earlier
  permit that must come first.
-/

namespace OWL.Topics.Civic.Citizenship.Naturalisation.V1

open OWL

/-- The residence that naturalisation requires. -/
structure Answer where
  /-- The shortest period of residence after which the applicant may apply. -/
  residence : Duration
  deriving DecidableEq, Repr

/-- A period holds no blocker. -/
instance : HasBlockers Answer := HasBlockers.plain Answer

/-- Two answers mean the same when their periods do. -/
instance : Same Answer := ⟨fun a b => Same.same a.residence b.residence⟩

/-- The topic `civic.citizenship.naturalisation`, version 1. -/
abbrev topic : Topic :=
  { id := "civic.citizenship.naturalisation"
    version := 1
    title := "Residence for naturalisation"
    question := "How many years of residence does naturalisation require?"
    silence := "No naturalisation at all is notApplicable. Naturalisation with no written period \
      is noRule."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Civic.Citizenship.Naturalisation.V1
