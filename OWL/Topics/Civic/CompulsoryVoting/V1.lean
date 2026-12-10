import OWL.Core

/-!
# Compulsory voting, version 1

The topic `civic.compulsory-voting`.

- Question: is voting required, and what is the penalty?
- Standard facts: none, `NoFacts`. The voter is a citizen aged 30 who lives in the jurisdiction,
  is registered to vote, belongs to no group the law treats apart, and does not vote in a general
  election of the lower chamber, or of the only chamber, without giving any excuse.
- Answer: `Answer.duty`, a `Duty`: `compulsory`, with what a voter who does not vote may suffer,
  the age from which the duty ends and the groups excused from it; or `voluntary`.
  - `penalties`: what the law lets an authority or a court impose on a voter who fails to vote for
    the first time, as `Penalty` values: a fine, taking the voter off the register of voters, or a
    bar on public posts, documents or services. A fine is the largest the law allows for a first
    failure. Where the law makes voting a duty and sets no penalty, the list is empty, citing the
    duty.
  - `endsAt`: the age from which a voter no longer has to vote.
  - `exempt`: the groups the law excuses from the duty, as Core's `Group`.
- Silence: voting is a duty only where a written rule makes it one. Where none does, the answer is
  `voluntary`, citing the provision that gives the right to vote. Within a duty, an age at which it
  ends that no text gives is `noRule` for `endsAt`, and a duty that excuses no group has an empty
  list of groups, citing the duty. Whether an excuse is good enough, where the law accepts a
  "reasonable" or "valid" one, is left to a person, and a cell's rule records it as an exception
  with a `human` blocker.
- Checklist: none.
- Left out of version 1: a duty that starts at a higher age than the vote, as where voting is
  optional at 16 and 17 and a duty from 18; harder penalties for a failure repeated; elections
  other than those of the legislature, which a cell notes where the duty differs; a duty only to
  register; and whether the penalties are imposed in practice, which is not written law.
-/

namespace OWL.Topics.Civic.CompulsoryVoting.V1

open OWL

/-- What a voter who fails to vote may suffer. -/
inductive Penalty where
  /-- A fine: the largest the law allows for a first failure to vote. -/
  | fine (amount : Money)
  /-- The voter is taken off the register of voters, until put back on it. -/
  | struckOff
  /-- The voter is barred from public posts, documents or services that the law names, such as
  public employment or a passport. -/
  | barred
  deriving DecidableEq, Repr

/-- A penalty holds no blocker. -/
instance : HasBlockers Penalty := HasBlockers.plain Penalty

/-- Penalties mean the same when they are equal. -/
instance : Same Penalty := Same.byEq Penalty

/-- Whether voting is a duty, and what the duty asks where it is one. -/
inductive Duty where
  /-- Voting is a duty: the penalties for a first failure to vote without an excuse the law
  accepts, the age from which the duty ends, and the groups excused from it. -/
  | compulsory (penalties : Outcome (List Penalty)) (endsAt : Outcome Age)
      (exempt : Outcome (List Group))
  /-- Voting is a right and not a duty. -/
  | voluntary
  deriving DecidableEq, Repr

/-- The blockers of a duty are those of its three outcomes, where it is compulsory. -/
instance : HasBlockers Duty :=
  ⟨fun
    | .compulsory penalties endsAt exempt =>
      blockersOf penalties ++ blockersOf endsAt ++ blockersOf exempt
    | .voluntary => []⟩

/-- Whether two duties mean the same: both compulsory with the same penalties and groups in any
order and ages that mean the same, or both voluntary. -/
def Duty.same : Duty → Duty → Bool
  | .compulsory p e x, .compulsory p' e' x' =>
    Same.outcomesBy Same.sets p p' && Same.same e e' && Same.outcomesBy Same.sets x x'
  | .voluntary, .voluntary => true
  | _, _ => false

/-- Duties mean the same as `Duty.same` says. -/
instance : Same Duty := ⟨Duty.same⟩

/-- Whether voting is required, and what follows from not voting. -/
structure Answer where
  /-- The duty to vote, or its absence. -/
  duty : Duty
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its duty. -/
instance : HasBlockers Answer := ⟨fun a => blockersOf a.duty⟩

/-- Two answers mean the same when their duties do. -/
instance : Same Answer := ⟨fun a b => Same.same a.duty b.duty⟩

/-- The topic `civic.compulsory-voting`, version 1. -/
abbrev topic : Topic :=
  { id := "civic.compulsory-voting"
    version := 1
    title := "Compulsory voting"
    question := "Is voting required, and what is the penalty?"
    silence := "Voting is voluntary unless a written rule makes it a duty, citing the provision \
      that gives the right to vote. Within a duty, no written age at which it ends is noRule for \
      that age."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Civic.CompulsoryVoting.V1
