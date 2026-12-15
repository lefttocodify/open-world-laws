import OWL.Core

/-!
# Minimum wage, version 1

The topic `labor.minimum-wage`.

- Question: what is the statutory minimum wage for an adult worker?
- Standard facts: a worker aged 30, `standardWorker`. Nothing else about the worker is assumed:
  a cell whose rule turns on more, such as being an apprentice or the sector, puts the standard
  worker in the general case.
- Answer: `Answer.rate`, the minimum as an amount per hour, day, week, month or year, in the
  law's own unit. A cell never converts between periods.
- Silence: where no written rule at this tier sets a general minimum wage, as where pay floors
  come only from collective agreements, the answer is `noRule`. Where the law leaves the rate to a
  wage board or to another tier, the answer is `delegated` to it.
- Checklist: none. A lower rate for apprentices, young workers or a sector is an exception in the
  cell's rule, not a narrowing condition.
-/

namespace OWL.Topics.Labor.MinimumWage.V1

open OWL

/-- The inputs of the standard question. -/
structure Facts where
  /-- The worker's age in years. -/
  age : Nat
  deriving DecidableEq, Repr

/-- The statutory minimum wage. -/
structure Answer where
  /-- The minimum, per hour, day, week, month or year, in the law's own unit. -/
  rate : Rate
  deriving DecidableEq, Repr

/-- An answer holds no outcome inside it, so no blocker. -/
instance : HasBlockers Answer := HasBlockers.plain Answer

/-- Two answers mean the same when their rates do. -/
instance : Same Answer := ⟨fun a b => Same.same a.rate b.rate⟩

/-- The standard worker: an adult aged 30. -/
def standardWorker : Facts :=
  { age := 30 }

/-- The topic `labor.minimum-wage`, version 1. -/
abbrev topic : Topic :=
  { id := "labor.minimum-wage"
    version := 1
    title := "Minimum wage"
    question := "What is the statutory minimum wage for an adult worker?"
    silence := "With no written general minimum at this tier, the answer is noRule. A rate left \
      to a wage board or another tier is delegated to it."
    Facts := Facts
    standard := standardWorker
    Answer := Answer }

-- A CI timing test adds this line, and its pull request is closed without merging.

end OWL.Topics.Labor.MinimumWage.V1
