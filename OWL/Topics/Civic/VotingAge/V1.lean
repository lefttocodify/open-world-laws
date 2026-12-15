import OWL.Core

/-!
# Voting age, version 1

The topic `civic.voting-age`.

- Question: what is the minimum age to vote in national elections?
- Standard facts: none, `NoFacts`. The voter is a citizen who lives in the jurisdiction, is
  unmarried, does not serve in the armed forces, is in no other class the law treats differently,
  and is in no group the law leaves out of the vote; who is left out is the topic
  `civic.voting-exclusions`.
- Answer: four outcomes, so that each can be settled on its own.
  - `headOfState`, `lowerChamber` and `upperChamber`: the minimum age to vote in a direct
    election of the head of state, of the lower chamber of a legislature with two or of the only
    chamber of one, and of the upper chamber, each an `Age`.
  - `reckoned`: the day by which a voter must have reached the age, as a `Reckoning`: the day of
    the vote, any day of the calendar year of the vote, or an earlier day fixed for the register
    of voters.
- Silence: an election that does not exist here, such as a direct election of a head of state who
  is a monarch or is chosen by the legislature, or of an upper chamber that is appointed or that a
  legislature with one chamber does not have, is `notApplicable` for that field, citing the text
  that sets up what exists instead. A minimum that follows from another written rule, such as a
  vote given to citizens who are of age, is determined and cites both provisions. Where no written
  rule sets a minimum for an election that exists, that field is `noRule`; where a text of this
  tier leaves the qualifications of voters to the tiers below, it is `delegated` to `.below`. A
  text that sets the age without naming the day by which it must be reached is read as the day of
  the vote: `reckoned` is `onTheDay`, citing it.
- Checklist: none.
- Left out of version 1: a vote at a younger age for married people or members of the armed
  forces, and the age of any other class the law treats differently, which cells encode as
  exceptions; a lower age that the law makes optional while it makes
  voting a duty from a higher one, which the topic `civic.compulsory-voting` meets; national
  referendums, local and regional elections, and elections to a supranational parliament; and
  ages counted in another calendar, which an `Age` cannot hold, where a cell answers with a `gap`
  blocker.
-/

namespace OWL.Topics.Civic.VotingAge.V1

open OWL

/-- The day by which a voter must have reached the minimum age. -/
inductive Reckoning where
  /-- On or before the day of the vote. -/
  | onTheDay
  /-- On any day of the calendar year in which the vote is held, so a voter may vote before
  reaching the age. -/
  | inTheYear
  /-- On a day fixed for the register of voters, before the day of the vote, so a voter who
  reaches the age after it waits for the next register. -/
  | byRegister
  deriving DecidableEq, Repr

/-- A day of reckoning holds no blocker. -/
instance : HasBlockers Reckoning := HasBlockers.plain Reckoning

/-- Days of reckoning mean the same when they are equal. -/
instance : Same Reckoning := Same.byEq Reckoning

/-- The minimum ages to vote, and the day by which they must be reached. -/
structure Answer where
  /-- The minimum age to vote in a direct election of the head of state. -/
  headOfState : Outcome Age
  /-- The minimum age to vote in an election of the lower chamber, or of the only chamber. -/
  lowerChamber : Outcome Age
  /-- The minimum age to vote in an election of the upper chamber. -/
  upperChamber : Outcome Age
  /-- The day by which a voter must have reached the age. -/
  reckoned : Outcome Reckoning
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its four outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a =>
    blockersOf a.headOfState ++ blockersOf a.lowerChamber ++ blockersOf a.upperChamber ++
      blockersOf a.reckoned⟩

/-- Two answers mean the same when each of their four outcomes does. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.same a.headOfState b.headOfState && Same.same a.lowerChamber b.lowerChamber &&
      Same.same a.upperChamber b.upperChamber && Same.same a.reckoned b.reckoned⟩

/-- The topic `civic.voting-age`, version 1. -/
abbrev topic : Topic :=
  { id := "civic.voting-age"
    version := 1
    title := "Voting age"
    question := "What is the minimum age to vote in national elections?"
    silence := "An election that does not exist here is notApplicable for it. No written minimum \
      for an election that exists is noRule for it. An age with no day named is reckoned on the \
      day of the vote."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Civic.VotingAge.V1
