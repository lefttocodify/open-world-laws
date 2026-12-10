import OWL.Core

/-!
# Emergency powers, version 1

The topic `gov.emergency-powers`.

- Question: who can declare an emergency, for how long, and who must approve it?
- Standard facts: none, `NoFacts`. The emergency is the general state of emergency: the one
  declared for a grave threat to the life of the nation or to public order, other than war or an
  armed attack. Where the text has several grades, it is the gravest short of war.
- Answer: five outcomes. `declare` is the procedure that declares the emergency and has it
  approved, in order, with any deadline for the approval as a `deadline` step. `lasts` is how
  long one declaration lasts at most, and `renew` the procedure that extends it. `longest` is how
  long an emergency may last in all, with every renewal, and `none` where renewals have no limit.
  `rights` says which rights an emergency may suspend: `only` the rights listed, or `allBut` the
  rights listed, as Core's `Right` names them.
- Silence: where no text provides for a state of emergency, the whole answer is `noRule`, resting
  on the searches made. Where the text sets no length for one declaration, `lasts` is `noRule`.
  Where the text forbids renewal, `renew` is `notApplicable`, citing it, and `longest` is the
  length. Where the text allows renewal and sets no limit on it, `longest` is `none`, citing the
  renewal; where it says nothing on renewal, `renew` and `longest` are `noRule`. Where the text
  says nothing on rights, `rights` is `noRule`. A list of rights that the text takes from another
  text the encoding cannot read is undetermined with a `gap` blocker.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose president declares a national
emergency by statute, which lasts a year unless the president continues it, answers with a
decision, a length of one year, a renewal by the president's decision, `none` for the longest, and
`noRule` for rights. A parliamentary monarchy whose government declares a state of exception with
the lower chamber's prior consent, for thirty days, renewable once for thirty more, suspending only
listed rights, answers with an initiative and a vote, a longest of sixty days and `only`. A
one-party state whose standing committee of the national congress decides an emergency and whose
president proclaims it, with no limit in time, answers with two steps and `noRule` for the length.
A federation whose federal government declares an internal emergency with the upper chamber's
consent answers with a decision and a vote of the upper chamber.

Left out of version 1: war and states of siege; emergencies that one region declares; emergency
powers that an ordinary statute grants alone; the length of each renewal, where it differs from
that of a declaration; the measures an emergency allows beyond the suspension of rights, and its
effects on elections and on the legislature; and the courts' review of a declaration.
-/

namespace OWL.Topics.Gov.EmergencyPowers.V1

open OWL

/-- Which rights an emergency may suspend. -/
inductive Rights where
  /-- Only these rights. -/
  | only (rights : List Right)
  /-- Every right but these. -/
  | allBut (rights : List Right)
  deriving DecidableEq, Repr

/-- A list of rights holds no blocker. -/
instance : HasBlockers Rights := HasBlockers.plain Rights

/-- Whether two lists of rights mean the same: the same kind, with the rights in any order. -/
def Rights.equal : Rights → Rights → Bool
  | .only xs, .only ys => Same.sets xs ys
  | .allBut xs, .allBut ys => Same.sets xs ys
  | _, _ => false

/-- Lists of rights mean the same as `Rights.equal` says. -/
instance : Same Rights := ⟨Rights.equal⟩

/-- Who declares an emergency, for how long, and what it may suspend. -/
structure Answer where
  /-- The steps that declare the emergency and have it approved, in order. -/
  declare : Outcome (List Step)
  /-- How long one declaration lasts at most. -/
  lasts : Outcome Duration
  /-- The steps that extend the emergency, in order. -/
  renew : Outcome (List Step)
  /-- How long an emergency may last in all, with every renewal; `none` where renewals have no
  limit. -/
  longest : Outcome (Option Duration)
  /-- Which rights an emergency may suspend. -/
  rights : Outcome Rights
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its five outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a =>
    blockersOf a.declare ++ blockersOf a.lasts ++ blockersOf a.renew ++ blockersOf a.longest ++
      blockersOf a.rights⟩

/-- Two answers mean the same when their five outcomes do, steps in order and durations by
meaning. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.same a.declare b.declare && Same.same a.lasts b.lasts && Same.same a.renew b.renew &&
      Same.same a.longest b.longest && Same.same a.rights b.rights⟩

/-- Only the rights listed, and every right but those, are different answers even when the lists
are the same. -/
theorem only_is_not_all_but :
    Same.same (Rights.only [.assembly, .movement]) (Rights.allBut [.movement, .assembly]) = false ∧
    Same.same (Rights.only [.assembly, .movement]) (Rights.only [.movement, .assembly]) = true := by
  decide

/-- The topic `gov.emergency-powers`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.emergency-powers"
    version := 1
    title := "Emergency powers"
    question := "Who can declare an emergency, for how long, and who must approve it?"
    silence := "No text on a state of emergency is noRule. Renewal the text forbids is \
      notApplicable. Renewal with no limit is none for the longest. Nothing on renewal or on \
      rights is noRule for that part."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.EmergencyPowers.V1
