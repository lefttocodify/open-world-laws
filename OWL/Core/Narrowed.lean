import OWL.Core.Gaps
import OWL.Core.Listed
import OWL.Core.Same

/-!
# Headlines and the laws that narrow them

What the highest law grants, a lower law can take back: a constitution may let parties form
freely while a statute bans whole kinds of party. An answer that reads only the constitution
would be accurate and still mislead. A topic where other laws can narrow the headline answers
with `Narrowed`:

- `headline`: the general rule from the highest-ranking text that has one, or "no rule".
- `conditions`: for each kind on the topic's checklist, either the provisions found, with what
  they do to the headline (`Effect`), or the searches that found none (`Accounted`).
- `effective`: the answer with the conditions applied. The cell writes it down and its cases
  check it; Core does not derive it.

`conditions` is a function on the checklist's kinds, so a cell cannot skip a kind, and the
checklist is `Listed`, so tools walk it in order with `Narrowed.accounted`. A found condition
cites at least one provision, and a search lists at least one search made. That records that each
kind was looked for; whether the search missed something is for the reviewers to find.

What a later lint relies on: a cell writes `conditions` as a `fun` that matches every kind with an
arm of its own and no wildcard, so that when the cell moves to a topic version whose checklist has
a new kind, it does not compile until the new kind is accounted for.
-/

namespace OWL

/-- What a provision in another instrument does to the headline rule. -/
inductive Effect where
  /-- It limits or conditions what the headline grants. -/
  | narrows
  /-- It suspends the headline, for a time or in some circumstances. -/
  | suspends
  /-- It sets the headline aside. -/
  | overrides
  deriving DecidableEq, Repr

/-- How one kind on a checklist is accounted for: found, with citations, or searched for. -/
inductive Accounted where
  /-- Provisions of this kind were found, with what they do to the headline. -/
  | found (effect : Effect) (basis : List Cite) (cited : basis ≠ [] := by simp)
  /-- None was found; `terms` lists the indexes searched and the terms used. -/
  | searched (terms : List String) (made : terms ≠ [] := by simp)
  deriving DecidableEq, Repr

namespace Accounted

/-- Whether provisions of this kind were found. -/
def isFound : Accounted → Bool
  | .found .. => true
  | .searched .. => false

/-- Whether two accounts mean the same: both found with the same effect, or both searched. -/
def equal : Accounted → Accounted → Bool
  | .found e _ _, .found e' _ _ => e == e'
  | .searched .., .searched .. => true
  | _, _ => false

end Accounted

/-- The shape for topics where other laws can narrow the headline. `Kind` is the topic's
checklist. Because `conditions` is a function on `Kind`, a cell cannot skip a kind. -/
structure Narrowed (Kind : Type) [Listed Kind] (H E : Type) where
  /-- The general rule, at the highest rank where there is one. -/
  headline : Outcome H
  /-- How each kind on the checklist is accounted for. -/
  conditions : Kind → Accounted
  /-- The answer once the conditions are taken into account. -/
  effective : Outcome E

namespace Narrowed

variable {Kind : Type} [Listed Kind] {H E : Type}

/-- Every kind on the checklist, in order, with how it is accounted for. -/
def accounted (n : Narrowed Kind H E) : List (Kind × Accounted) :=
  (Listed.all : List Kind).map (fun k => (k, n.conditions k))

/-- The kinds for which provisions were found, in checklist order. -/
def found (n : Narrowed Kind H E) : List Kind :=
  (Listed.all : List Kind).filter (fun k => (n.conditions k).isFound)

end Narrowed

/-- The blockers of a narrowed answer are those of its headline and its effective answer. -/
instance {Kind : Type} [Listed Kind] {H E : Type} [HasBlockers H] [HasBlockers E] :
    HasBlockers (Narrowed Kind H E) where
  blockers n := blockersOf n.headline ++ blockersOf n.effective

/-- Narrowed answers mean the same when their headlines, their effective answers and their
account of every kind on the checklist do. -/
instance {Kind : Type} [Listed Kind] {H E : Type} [Same H] [Same E] :
    Same (Narrowed Kind H E) where
  same a b :=
    Same.same a.headline b.headline && Same.same a.effective b.effective &&
      (Listed.all : List Kind).all (fun k => (a.conditions k).equal (b.conditions k))

end OWL
