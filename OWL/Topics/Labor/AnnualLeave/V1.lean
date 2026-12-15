import OWL.Core

/-!
# Annual leave, version 1

The topic `labor.annual-leave`.

- Question: what is the minimum paid annual leave for a worker?
- Standard facts: `standardWorker`, a worker aged 30 who works full time, five days a week from
  Monday to Friday, and has worked for the same employer for one full year. Nothing else about the
  worker is assumed: a cell whose rule turns on more, such as the sector or a disability, puts the
  standard worker in the general case.
- Answer: `Answer.leave`, the paid leave that a year of service gives, as a `Duration` in the
  law's own unit: calendar days, working days with the number of them in the law's week, or weeks.
  A cell never converts one unit into another; `Duration.weeks?` lets a query compare them.
- Silence: where no written rule at this tier sets a minimum of paid annual leave, as where leave
  comes only from contracts or collective agreements, the answer is `noRule`. Where the law leaves
  the minimum to a body, such as a wage board, the answer is `delegated` to it.
- Checklist: none. More leave for young workers or for longer service, like the leave of any
  other class the law treats differently, is an exception in the cell's rule.
- Left out of version 1: public holidays, which most laws give on top of annual leave; leave that
  collective agreements add; pay during the leave, and whether unused leave carries over or is paid
  out; leave in a worker's first year, which laws count month by month; and a length the law gives
  in a fraction of its unit, which a cell gives in the standard worker's working days where that
  makes it whole, as 5.6 weeks are 28 working days of a five-day week.
-/

namespace OWL.Topics.Labor.AnnualLeave.V1

open OWL

/-- The inputs of the standard question. -/
structure Facts where
  /-- The worker's age in years. -/
  age : Nat
  /-- How many days a week the worker works. -/
  daysPerWeek : Nat
  /-- The full years the worker has worked for the same employer. -/
  yearsOfService : Nat
  deriving DecidableEq, Repr

/-- The standard worker: aged 30, working five days a week, with one full year of service. -/
def standardWorker : Facts :=
  { age := 30, daysPerWeek := 5, yearsOfService := 1 }

/-- The minimum paid annual leave. -/
structure Answer where
  /-- The paid leave a year of service gives, in the law's own unit. -/
  leave : Duration
  deriving DecidableEq, Repr

/-- An answer holds no outcome inside it, so no blocker. -/
instance : HasBlockers Answer := HasBlockers.plain Answer

/-- Two answers mean the same when their lengths of leave do. -/
instance : Same Answer := ⟨fun a b => Same.same a.leave b.leave⟩

/-- The topic `labor.annual-leave`, version 1. -/
abbrev topic : Topic :=
  { id := "labor.annual-leave"
    version := 1
    title := "Annual leave"
    question := "What is the minimum paid annual leave for a worker?"
    silence := "With no written minimum of paid annual leave at this tier, the answer is noRule. \
      A minimum left to a body is delegated to it."
    Facts := Facts
    standard := standardWorker
    Answer := Answer }

end OWL.Topics.Labor.AnnualLeave.V1
