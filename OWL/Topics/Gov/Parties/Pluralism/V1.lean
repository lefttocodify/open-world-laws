import OWL.Core

/-!
# Party pluralism, version 1

The topic `gov.parties.pluralism`.

- Question: does the written law allow more than one political party, and what limits what a
  party may be?
- Standard facts: none, `NoFacts`.
- Answer: a `Narrowed` answer. The headline is what the highest-ranking rule on parties allows:
  several parties, several with one named as leading, a single named party, or none. Every kind on
  the checklist is then accounted for, found or searched for, and the effective answer is what
  the law allows once the conditions found are taken into account.
- Silence: where no written rule speaks of political parties, the headline is `noRule`, and so is
  the effective answer unless a condition found settles it. A kind on the checklist with no
  provision is accounted for by the searches that found none.
- Checklist, `Kind`: a required ideology or loyalty, a party named as leading, banned kinds of
  party, membership of a compulsory front, registration thresholds, grounds for dissolution, and
  suspension under emergency law.

A proposal that adds a kind to the checklist makes a new version of this topic.
-/

namespace OWL.Topics.Gov.Parties.Pluralism.V1

open OWL

/-- What the written law allows. -/
inductive Pluralism where
  /-- Several parties may form and compete. -/
  | several
  /-- Several parties may exist, and the law names one as leading the state or society. -/
  | leading
  /-- Only one party, named by the law, is allowed. -/
  | single
  /-- No political party is allowed. -/
  | banned
  deriving DecidableEq, Repr

/-- The narrowing checklist: the kinds of provision that can limit what a party may be. -/
inductive Kind where
  /-- An ideology or loyalty every party must follow. -/
  | requiredIdeology
  /-- A party named as leading the state or society. -/
  | leadingParty
  /-- Kinds of party that may not be formed, such as ethnic, religious or regional parties. -/
  | bannedKinds
  /-- A front or coalition every party must belong to. -/
  | compulsoryFront
  /-- What a party needs to be registered, such as a number of members or signatures. -/
  | registrationThreshold
  /-- The grounds on which a party may be dissolved. -/
  | dissolutionGrounds
  /-- The suspension of parties under emergency law. -/
  | emergencySuspension
  deriving DecidableEq, Repr

/-- The checklist, in order. -/
instance : Listed Kind where
  all :=
    [.requiredIdeology, .leadingParty, .bannedKinds, .compulsoryFront, .registrationThreshold,
      .dissolutionGrounds, .emergencySuspension]
  complete := by intro k; cases k <;> decide
  distinct := by decide

/-- What the law allows holds no blocker. -/
instance : HasBlockers Pluralism := HasBlockers.plain Pluralism

/-- Two values of what the law allows mean the same when they are equal. -/
instance : Same Pluralism := Same.byEq Pluralism

/-- The answer: the headline, the checklist accounted for, and the effective answer. -/
abbrev Answer : Type :=
  Narrowed Kind Pluralism Pluralism

/-- The topic `gov.parties.pluralism`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.parties.pluralism"
    version := 1
    title := "Party pluralism"
    question := "Does the written law allow more than one political party, and what limits \
      what a party may be?"
    silence := "With no written rule on parties, the headline is noRule. A kind on the \
      checklist with no provision is accounted for by the searches made."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Parties.Pluralism.V1
