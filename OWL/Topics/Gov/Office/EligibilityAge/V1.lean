import OWL.Core

/-!
# Eligibility age for office, version 1

The topic `gov.office.eligibility-age`.

- Question: what is the minimum age to become head of state, and to be elected to each chamber of
  the legislature?
- Standard facts: none, `NoFacts`.
- Answer: three outcomes, one per office, each an age in whole years. `lowerChamber` is the lower
  chamber of a legislature with two, or the only chamber of a legislature with one.
- Silence: where no written rule sets a minimum age for an office, that field is `noRule`. A
  minimum that follows from another written rule, such as a requirement to be a voter, is
  determined and cites both provisions. Where the office does not exist, such as an upper chamber
  in a legislature with one chamber, or an elected head of state in a hereditary monarchy, that
  field is `notApplicable`, citing the text that sets up what exists instead.
- Checklist: none.
-/

namespace OWL.Topics.Gov.Office.EligibilityAge.V1

open OWL

/-- The minimum ages, in whole years. -/
structure Answer where
  /-- The minimum age to become head of state. -/
  headOfState : Outcome Nat
  /-- The minimum age to be elected to the lower chamber, or to the only chamber. -/
  lowerChamber : Outcome Nat
  /-- The minimum age to sit in the upper chamber. -/
  upperChamber : Outcome Nat
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a => blockersOf a.headOfState ++ blockersOf a.lowerChamber ++ blockersOf a.upperChamber⟩

/-- Two answers mean the same when each of their three outcomes does. -/
instance : Same Answer :=
  ⟨fun a b => Same.same a.headOfState b.headOfState && Same.same a.lowerChamber b.lowerChamber &&
    Same.same a.upperChamber b.upperChamber⟩

/-- The topic `gov.office.eligibility-age`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.office.eligibility-age"
    version := 1
    title := "Eligibility age for office"
    question := "What is the minimum age to become head of state, and to be elected to each \
      chamber of the legislature?"
    silence := "No written minimum for an office is noRule for that office. An office that does \
      not exist here is notApplicable."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Office.EligibilityAge.V1
