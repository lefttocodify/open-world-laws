import OWL.Core

/-!
# Decree, version 1

The topic `gov.powers.decree`.

- Question: can the executive make law by decree, on what matters, and must the legislature
  approve it?
- Standard facts: none, `NoFacts`. A decree is a measure with the force of an act that the
  executive makes on its own authority, with no act of the legislature that empowers it, in
  ordinary times. Regulations made under an act, and delegated legislation under an enabling act,
  are not decrees here. A cell gives what changes during a state of emergency as an exception on a
  fact of its own.
- Answer: three outcomes. `make` is the procedure that makes a decree, in order, such as a
  decision of the government, or the head of state's decision on the government's proposal.
  `matters` says what a decree may deal with: `only` the matters listed, or `allBut` the matters
  listed, as Core's `Matter` names them. `approve` is the procedure by which the legislature must
  approve a decree for it to stay in force, with any deadline as a `deadline` step; empty where no
  approval is needed.
- Silence: where no text gives the executive a power to make decrees with the force of an act,
  the whole answer is `noRule`, resting on the searches made. Where the text gives the power and
  excludes no matter, `matters` is `allBut` the empty list, citing the power. Where it says
  nothing on approval, `approve` is the empty list, citing the power.
- Checklist: none.

Tested against four kinds of state. A presidential republic whose president may adopt provisional
measures with the force of law, except on nationality, elections, criminal law and the budget,
which lapse unless the two chambers convert them within sixty days, answers with a decision,
`allBut` four matters, and a deadline and two votes. A parliamentary monarchy whose government
may make decree-laws that may not touch the basic institutions, rights, the regions or electoral
law, and that the lower chamber must confirm within thirty days, answers with a decision, `allBut`
four matters, a deadline and a vote. A one-party state whose premier issues decrees only to carry
out the laws answers `noRule`, since those decrees do not have the force of an act. A federation
whose president issues decrees that bind until an act provides otherwise, with no approval,
answers with a decision, `allBut` the empty list and no steps to approve.

Left out of version 1: delegated legislation under an enabling act; the condition, such as
urgency, on which a decree may be made, and who judges it; whether a decree may amend an act; what
becomes of the effects of a decree that lapses; and the decrees of a region or a city.
-/

namespace OWL.Topics.Gov.Powers.Decree.V1

open OWL

/-- Which matters a decree may deal with. -/
inductive Matters where
  /-- Only these matters. -/
  | only (matters : List Matter)
  /-- Every matter but these. -/
  | allBut (matters : List Matter)
  deriving DecidableEq, Repr

/-- A list of matters holds no blocker. -/
instance : HasBlockers Matters := HasBlockers.plain Matters

/-- Whether two lists of matters mean the same: the same kind, with the matters in any order. -/
def Matters.equal : Matters → Matters → Bool
  | .only xs, .only ys => Same.sets xs ys
  | .allBut xs, .allBut ys => Same.sets xs ys
  | _, _ => false

/-- Lists of matters mean the same as `Matters.equal` says. -/
instance : Same Matters := ⟨Matters.equal⟩

/-- How the executive makes a decree, on what, and how the legislature approves it. -/
structure Answer where
  /-- The steps that make a decree, in order. -/
  make : Outcome (List Step)
  /-- Which matters a decree may deal with. -/
  matters : Outcome Matters
  /-- The steps by which the legislature must approve a decree for it to stay in force, in order;
  empty where no approval is needed. -/
  approve : Outcome (List Step)
  deriving DecidableEq, Repr

/-- The blockers of an answer are those of its three outcomes. -/
instance : HasBlockers Answer :=
  ⟨fun a => blockersOf a.make ++ blockersOf a.matters ++ blockersOf a.approve⟩

/-- Two answers mean the same when their three outcomes do, steps in order. -/
instance : Same Answer :=
  ⟨fun a b =>
    Same.same a.make b.make && Same.same a.matters b.matters && Same.same a.approve b.approve⟩

/-- Every matter but taxes and the budget is the same answer in either order, and not the same as
only those two. -/
theorem matters_are_a_set :
    Same.same (Matters.allBut [.tax, .budget]) (Matters.allBut [.budget, .tax]) = true ∧
    Same.same (Matters.allBut [.tax, .budget]) (Matters.only [.tax, .budget]) = false := by
  decide

/-- The topic `gov.powers.decree`, version 1. -/
abbrev topic : Topic :=
  { id := "gov.powers.decree"
    version := 1
    title := "Decree"
    question := "Can the executive make law by decree, on what matters, and must the legislature \
      approve it?"
    silence := "No power to make decrees with the force of an act is noRule. No matter excluded \
      is allBut the empty list, and nothing on approval is an empty list of steps, each citing \
      the power."
    Facts := NoFacts
    standard := {}
    Answer := Answer }

end OWL.Topics.Gov.Powers.Decree.V1
