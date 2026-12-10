import OWL.Core

/-!
# Direct democracy, version 1

The topic `civic.direct-democracy`.

- Question: can citizens force a vote themselves?
- Standard facts: none, `NoFacts`. The question is about the jurisdiction's own legislation and
  constitution, and about voters acting by themselves, with no body of the state joining in.
- Answer: four outcomes, one for each way the law may give citizens to force a vote, and one for
  the changes that go to the voters whoever asks.
  - `initiative`: voters propose a law or an amendment of their own, and it goes to a vote of the
    voters.
  - `referendum`: voters force a vote of the voters on a law the legislature has passed, to keep
    or repeal it.
  - `agenda`: voters propose a law that the legislature must take up and vote on.
  - Each of the three is a `Device`: how many voters must sign, as Core's `Count`; the time
    allowed to gather the signatures; the steps that follow, in order, as Core's `Step`s, such as
    a vote of the electorate with the thresholds and the turnout it needs, or a deadline for the
    legislature and its vote; and the matters it may not be used on, as Core's `Matter`.
  - `mandatory`: the changes that must go to a vote of the voters whoever proposes them, such as
    an amendment to the constitution, as `Matter` values.
- Silence: a way to force a vote that no written rule sets up is `noRule` for it. Within a
  device, no written time to gather signatures is `noRule` for `period`, and a device that
  excludes no matter has an empty list, citing the rule that sets it up. Where the written
  procedure for amending the constitution sends nothing to the voters, `mandatory` is an empty
  list, citing that procedure; with no written procedure at all, it is `noRule`.
- Checklist: none.
- Left out of version 1: votes that only an official or a body can call, such as a referendum the
  head of state or the legislature may call; a vote that needs both voters and members of the
  legislature to ask for it; votes to remove an office-holder before the end of their term;
  votes whose result does not bind, which a cell notes; who checks the signatures, and how; and
  local and regional votes, which a city's or a region's own cell answers.
-/

namespace OWL.Topics.Civic.DirectDemocracy.V1

open OWL

/-- One way citizens can force a vote: what it takes, what follows, and what it may not touch. -/
structure Device where
  /-- How many voters must sign. -/
  signatures : Outcome Count
  /-- The time allowed to gather the signatures, in the law's own unit. -/
  period : Outcome Duration
  /-- The steps that follow once the signatures are gathered, in order. -/
  steps : Outcome (List Step)
  /-- The matters on which the device may not be used; empty where none is excluded. -/
  excluded : Outcome (List Matter)
  deriving DecidableEq, Repr

/-- The blockers of a device are those of its four outcomes. -/
instance : HasBlockers Device :=
  ⟨fun d =>
    blockersOf d.signatures ++ blockersOf d.period ++ blockersOf d.steps ++ blockersOf d.excluded⟩

/-- Two devices mean the same when their four outcomes do, the steps in order and the matters
excluded in any order. -/
instance : Same Device :=
  ⟨fun a b =>
    Same.same a.signatures b.signatures && Same.same a.period b.period &&
      Same.same a.steps b.steps && Same.outcomesBy Same.sets a.excluded b.excluded⟩

/-- The ways citizens can force a vote, and the changes that go to the voters whoever asks. -/
structure Answer where
  /-- Voters propose a law or an amendment, and it goes to a vote of the voters. -/
  initiative : Outcome Device
  /-- Voters force a vote of the voters on a law the legislature has passed. -/
  referendum : Outcome Device
  /-- Voters propose a law that the legislature must take up and vote on. -/
  agenda : Outcome Device
  /-- The changes that must go to a vote of the voters, whoever proposes them. -/
  mandatory : Outcome (List Matter)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its four outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a =>
    blockersOf a.initiative ++ blockersOf a.referendum ++ blockersOf a.agenda ++
      blockersOf a.mandatory⟩

/-- Two answers mean the same when their four outcomes do, the changes that go to the voters in
any order. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.same a.initiative b.initiative && Same.same a.referendum b.referendum &&
      Same.same a.agenda b.agenda && Same.outcomesBy Same.sets a.mandatory b.mandatory⟩

/-- The topic `civic.direct-democracy`, version 1. -/
abbrev topic : Topic :=
  { id := "civic.direct-democracy"
    version := 1
    title := "Direct democracy"
    question := "Can citizens force a vote themselves?"
    silence := "A way to force a vote that no written rule sets up is noRule for it. An amendment \
      procedure that sends nothing to the voters makes the changes that must go to them an empty \
      list."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Civic.DirectDemocracy.V1
