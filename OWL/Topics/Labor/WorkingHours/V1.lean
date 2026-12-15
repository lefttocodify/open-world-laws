import OWL.Core

/-!
# Working hours, version 1

The topic `labor.working-hours`.

- Question: what are the standard weekly working hours, and from when is work overtime?
- Standard facts: `standardWorker`, a worker aged 30 who works full time, five days a week from
  Monday to Friday, by day. The worker is not a manager, works in no sector that the law treats
  apart, such as transport or health care, and is in no other class the law treats differently.
- Answer: three outcomes, each a list of `TimeRate`s, such as 8 hours a day and 40 hours a week,
  since many laws set a limit per day and one per week together:
  - `normal`: the normal working time that the law sets.
  - `overtime`: the working time beyond which work is overtime, which the law pays at a higher
    rate or holds to limits of its own. It is often the normal time, and the cell then cites the
    text that says so.
  - `maximum`: the most a worker may work, overtime included.
- Silence: where no written rule at this tier sets one of the three, that outcome is `noRule`, as
  where a law says when overtime starts and sets no normal working time, or limits the hours only
  of young workers. Where the law leaves one of them to collective agreements or to a body, it is
  `delegated` to it.
- Checklist: none. Other limits for young workers, for work at night or for any other class the
  law treats differently are exceptions in the cell's rule.
- Left out of version 1: the period over which a limit is averaged, such as 48 hours a week on
  average over four months, where the cell gives the limit and notes the period; a worker's
  agreement to work beyond the maximum, which a cell encodes as an exception; how overtime is
  paid; breaks, daily and weekly rest; and hours that collective agreements set below the law's.
-/

namespace OWL.Topics.Labor.WorkingHours.V1

open OWL

/-- The inputs of the standard question. -/
structure Facts where
  /-- The worker's age in years. -/
  age : Nat
  /-- How many days a week the worker works. -/
  daysPerWeek : Nat
  deriving DecidableEq, Repr

/-- The standard worker: aged 30, working five days a week. -/
def standardWorker : Facts :=
  { age := 30, daysPerWeek := 5 }

/-- The normal working time, the start of overtime and the maximum. -/
structure Answer where
  /-- The normal working time the law sets, per day, per week or both. -/
  normal : Outcome (List TimeRate)
  /-- The working time beyond which work is overtime. -/
  overtime : Outcome (List TimeRate)
  /-- The most a worker may work, overtime included. -/
  maximum : Outcome (List TimeRate)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a => blockersOf a.normal ++ blockersOf a.overtime ++ blockersOf a.maximum⟩

/-- Two answers mean the same when their three outcomes do, the limits of each in any order. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.outcomesBy Same.sets a.normal b.normal &&
      Same.outcomesBy Same.sets a.overtime b.overtime &&
      Same.outcomesBy Same.sets a.maximum b.maximum⟩

/-- The topic `labor.working-hours`, version 1. -/
abbrev topic : Topic :=
  { id := "labor.working-hours"
    version := 1
    title := "Working hours"
    question := "What are the standard weekly working hours, and from when is work overtime?"
    silence := "Each of the normal working time, the start of overtime and the maximum that no \
      written rule at this tier sets is noRule. One left to collective agreements or a body is \
      delegated to it."
    Facts := Facts
    standard := standardWorker
    Answer := Answer }

end OWL.Topics.Labor.WorkingHours.V1
