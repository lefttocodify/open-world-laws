import OWL.Core

/-!
# Parental leave, version 1

The topic `labor.parental-leave`.

- Question: how many weeks of paid leave do mothers and fathers get?
- Standard facts: none, `NoFacts`. A mother gives birth to one child, at full term, and the other
  parent is her partner, the child's father. Both are employees who have worked full time for the
  same employer for more than a year and meet every condition of contributions the law sets.
- Answer: three outcomes, each a list of the parts of paid leave in the order they are taken, as
  `Part` values: how long the part `lasts`, as a `Duration` in the law's unit, and what is paid
  during it, as a `Pay`: a share of the parent's pay, up to a cap where the law sets one, or a flat
  amount.
  - `mother`: the leave the mother may take and the other parent may not, before and after the
    birth.
  - `otherParent`: the leave the other parent may take and the mother may not.
  - `shared`: the leave either parent may take, as they choose between them.
  Leave that is reserved to one parent within a longer entitlement, lost if that parent does not
  take it, is in that parent's field, and only the rest in `shared`.
- Silence: where no written rule at this tier gives a parent leave of their own, that field is
  `noRule`, and so is `shared` where none gives leave the parents may share. Where the law gives a
  parent leave with no pay, that field is an empty list, citing it: the question asks about paid
  leave. Where the pay is a benefit whose amount another law sets, the part gives it as that law
  states it.
- Checklist: none. Longer leave for more than one child or for a premature birth, like the leave of
  any other class the law treats differently, is an exception in the cell's rule.
- Left out of version 1: adoption and surrogacy; leave for a child's illness and for older
  children; unpaid leave; leave taken part time or spread out, and the time within which it must
  be taken; who pays, and how the pay is financed; the conditions of employment and contribution,
  which the standard parents meet; parents who are self-employed; and a second parent of the same
  sex, whom laws do not all name, which a later version should ask about.
-/

namespace OWL.Topics.Labor.ParentalLeave.V1

open OWL

/-- What a parent is paid during a part of their leave. -/
inductive Pay where
  /-- A share of the parent's own pay, up to a cap per period where the law sets one. -/
  | share (ratio : Ratio) (cap : Option Rate)
  /-- A flat amount per period, whatever the parent earned. -/
  | flat (amount : Rate)
  deriving DecidableEq, Repr

/-- A pay holds no blocker. -/
instance : HasBlockers Pay := HasBlockers.plain Pay

/-- Whether two pays mean the same: equal shares, as fractions, with the same cap, or the same
flat amount. -/
def Pay.same : Pay → Pay → Bool
  | .share r c, .share r' c' => r.equal r' && c == c'
  | .flat a, .flat a' => a == a'
  | _, _ => false

/-- Pays mean the same as `Pay.same` says. -/
instance : Same Pay := ⟨Pay.same⟩

/-- A part of a parent's paid leave. -/
structure Part where
  /-- How long the part lasts, in the law's own unit. -/
  lasts : Duration
  /-- What the parent is paid during it. -/
  pay : Pay
  deriving DecidableEq, Repr

/-- A part holds no blocker. -/
instance : HasBlockers Part := HasBlockers.plain Part

/-- Two parts mean the same when how long they last and their pay do. -/
instance : Same Part := ⟨fun a b => Same.same a.lasts b.lasts && Same.same a.pay b.pay⟩

/-- The paid leave of each parent, and the leave they may share. -/
structure Answer where
  /-- The leave only the mother may take, in order. -/
  mother : Outcome (List Part)
  /-- The leave only the other parent may take, in order. -/
  otherParent : Outcome (List Part)
  /-- The leave either parent may take, in order. -/
  shared : Outcome (List Part)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a => blockersOf a.mother ++ blockersOf a.otherParent ++ blockersOf a.shared⟩

/-- Two answers mean the same when their three outcomes do, part by part in order. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.same a.mother b.mother && Same.same a.otherParent b.otherParent &&
      Same.same a.shared b.shared⟩

/-- The topic `labor.parental-leave`, version 1. -/
abbrev topic : Topic :=
  { id := "labor.parental-leave"
    version := 1
    title := "Parental leave"
    question := "How many weeks of paid leave do mothers and fathers get?"
    silence := "A parent whom no written rule at this tier gives leave of their own is noRule, and \
      so is shared leave that none gives. Leave the law gives with no pay is an empty list."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Labor.ParentalLeave.V1
