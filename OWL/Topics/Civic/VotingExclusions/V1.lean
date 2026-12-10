import OWL.Core

/-!
# Exclusion from voting, version 1

The topic `civic.voting-exclusions`.

- Question: who is excluded from voting: prisoners, citizens abroad, others?
- Standard facts: none, `NoFacts`. The question is about citizens who have reached the voting age,
  in a general election of the lower chamber, or of the only chamber, of the legislature.
- Answer: a `Narrowed` answer.
  - The headline is what the highest-ranking rule that gives the vote says about who has it, as a
    `Suffrage`: every citizen of voting age, naming no group left out, or a vote that the rule
    itself withholds from some, or lets a lower law withhold.
  - Every kind on the checklist is accounted for, found or searched for. A provision found is one
    that leaves members of that group out of the vote, at any rank, and its effect is `narrows`,
    or `suspends` where it withholds the vote only for a time the text sets.
  - The effective answer lists the groups left out once every provision found is applied, each a
    Core `Group` with the `Condition` on which its members are left out: all of them, only those
    a court deprives of the vote in their own case, or only those for whom a length that the text
    counts, such as a sentence or the time lived abroad, reaches or passes a duration. A group the
    checklist does not name is in the list as `other`, with its name as the text gives it.
- Silence: where no written rule gives citizens the vote at this tier, the headline is `noRule`,
  and so is the effective answer unless a provision found settles it. A kind on the checklist with
  no provision is accounted for by the searches that found none, and is not in the effective list.
  Where nothing is found, the effective answer is an empty list, citing the headline.
- Checklist, `Kind`: prisoners, people convicted of an offence whether or not in custody, people
  under guardianship or without legal capacity, citizens who live abroad, members of the armed
  forces and of the police, citizens by naturalisation, ministers of religion, and people who
  cannot read and write.
- Left out of version 1: how long an exclusion lasts after a sentence ends, and which offences a
  conviction must be for, which cells give in their notes; the vote of citizens of other countries
  who live in the jurisdiction; an exclusion from standing for election that leaves the vote
  intact; and whether a court uses a power to deprive a person of the vote, which is practice and
  not written law.

A proposal that adds a kind to the checklist makes a new version of this topic.
-/

namespace OWL.Topics.Civic.VotingExclusions.V1

open OWL

/-- What the highest-ranking rule that gives the vote says about who has it. -/
inductive Suffrage where
  /-- Every citizen of voting age may vote; the rule names no group left out. -/
  | universal
  /-- The rule itself leaves some citizens of voting age out of the vote, or lets a lower law do
  so. -/
  | qualified
  deriving DecidableEq, Repr

/-- The narrowing checklist: the groups of citizens a law may leave out of the vote. -/
inductive Kind where
  /-- People serving a custodial sentence. -/
  | prisoners
  /-- People convicted of an offence, whether or not in custody. -/
  | convicted
  /-- People under guardianship, or whom a court has declared without legal capacity. -/
  | underGuardianship
  /-- Citizens who live abroad. -/
  | abroad
  /-- Members of the armed forces. -/
  | military
  /-- Members of the police. -/
  | police
  /-- Citizens by naturalisation. -/
  | naturalised
  /-- Ministers of religion. -/
  | clergy
  /-- People who cannot read and write. -/
  | illiterate
  deriving DecidableEq, Repr

/-- The checklist, in order. -/
instance : Listed Kind where
  all :=
    [.prisoners, .convicted, .underGuardianship, .abroad, .military, .police, .naturalised,
      .clergy, .illiterate]
  complete := by intro k; cases k <;> decide
  distinct := by decide

/-- When the members of a group are left out of the vote. -/
inductive Condition where
  /-- All of them, for as long as they are in the group. -/
  | all
  /-- Only a member whom a court deprives of the vote in their own case. -/
  | byCourt
  /-- Only a member for whom the length the text counts, such as a sentence or the time lived
  abroad, reaches or passes this duration, as `bound` says. -/
  | beyond (length : Duration) (bound : Bound)
  deriving DecidableEq, Repr

/-- A condition holds no blocker. -/
instance : HasBlockers Condition := HasBlockers.plain Condition

/-- Whether two conditions mean the same: both all, both by a court, or the same length, compared
by value, with the same bound. -/
def Condition.same : Condition → Condition → Bool
  | .all, .all => true
  | .byCourt, .byCourt => true
  | .beyond l b, .beyond l' b' => l.equal l' && b == b'
  | _, _ => false

/-- Conditions mean the same as `Condition.same` says. -/
instance : Same Condition := ⟨Condition.same⟩

/-- A group left out of the vote, and when its members are. -/
structure Exclusion where
  /-- The group, as the text names it. -/
  group : Group
  /-- When its members are left out. -/
  condition : Outcome Condition
  deriving DecidableEq, Repr

/-- The blockers of an exclusion are those of its condition. -/
instance : HasBlockers Exclusion := ⟨fun e => blockersOf e.condition⟩

/-- Two exclusions mean the same when they name the same group on conditions that mean the same.
-/
instance : Same Exclusion :=
  ⟨fun a b => a.group == b.group && Same.same a.condition b.condition⟩

/-- Who is left out of the vote once every provision found is applied. -/
structure Excluded where
  /-- The groups left out, in any order; empty where no one is. -/
  groups : List Exclusion
  deriving DecidableEq, Repr

/-- The blockers of the groups left out are those of their conditions. -/
instance : HasBlockers Excluded := ⟨fun e => blockersOf e.groups⟩

/-- Two lists of groups left out mean the same when they hold the same exclusions, in any order.
-/
instance : Same Excluded := ⟨fun a b => Same.sets a.groups b.groups⟩

/-- What the highest-ranking rule says holds no blocker. -/
instance : HasBlockers Suffrage := HasBlockers.plain Suffrage

/-- Two headlines mean the same when they are equal. -/
instance : Same Suffrage := Same.byEq Suffrage

/-- The answer: the headline, the checklist accounted for, and who is left out. -/
abbrev Answer : Type :=
  Narrowed Kind Suffrage Excluded

/-- The topic `civic.voting-exclusions`, version 1. -/
abbrev topic : Topic :=
  { id := "civic.voting-exclusions"
    version := 1
    title := "Exclusion from voting"
    question := "Who is excluded from voting: prisoners, citizens abroad, others?"
    silence := "With no written rule giving the vote, the headline is noRule. A kind on the \
      checklist with no provision is accounted for by the searches made, and no one is left out \
      for it."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Civic.VotingExclusions.V1
