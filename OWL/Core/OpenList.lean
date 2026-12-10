import OWL.Core.Gaps
import OWL.Core.Same
import OWL.Core.Actor

/-!
# A list that is partly written

A text may name some items of a list and leave the others to another text, as a constitution
that names who may challenge a law and adds any other person an act allows. An outcome holds one
case, so such a list would be a gap as a whole, and the items the text names would be lost. An
`OpenList` keeps them:

- `named`: the items the text names. They are determined, with the citations of the outcome that
  holds the list.
- `rest`: the others, as an outcome of its own: the empty list where the text names every item,
  citing it; a gap where the text that names the others is not in the text mirror; delegated
  where a body names them.

The blockers of an open list are those of its items and of its rest, so a rest that waits for a
text leaves the answer partial while the named items stand. Two open lists mean the same when
their named items are the same in any order and their rests mean the same, compared by case as
`Same` compares outcomes. Where both rests are determined, the named items and the rest of each
list are compared together as one set, since a list that a second text completes means what one
text naming every item does.

A topic uses an open list only for a list that a text may leave open; any other list stays an
outcome of a list.

What a later lint relies on: an open list in a cell is a literal `OpenList` instance whose `named`
is a literal list and whose `rest` is a literal outcome, such as
`{ named := [.actor .courts], rest := .undetermined [.gap "…"] }`.
-/

namespace OWL

/-- A list that is partly written: the items a text names, and the others as an outcome of their
own. -/
structure OpenList (α : Type) where
  /-- The items the text names, determined with the citations of the outcome that holds the
  list. -/
  named : List α
  /-- The others: the empty list where the text names every item, or why they cannot be listed
  here. -/
  rest : Outcome (List α)
  deriving DecidableEq, Repr

/-- Whether two open lists mean the same: the same named items in any order, and rests that mean
the same, compared by case; where both rests are determined, the named items and the rest of each
list compared together as one set. -/
def OpenList.equal {α : Type} [Same α] (a b : OpenList α) : Bool :=
  match a.rest, b.rest with
  | .determined xs _ _, .determined ys _ _ => Same.sets (a.named ++ xs) (b.named ++ ys)
  | r, s => Same.sets a.named b.named && Same.outcomesBy Same.sets r s

/-- The blockers of an open list are those of its named items and of its rest. -/
instance {α : Type} [HasBlockers α] : HasBlockers (OpenList α) :=
  ⟨fun l => blockersOf l.named ++ blockersOf l.rest⟩

/-- Open lists mean the same as `OpenList.equal` says. -/
instance {α : Type} [Same α] : Same (OpenList α) := ⟨OpenList.equal⟩

/-- Two named items with the rest left to an act are the same in either order; an item that a
second text adds is the same as one the first text names; and a rest left open is not a rest that
is closed. -/
theorem OpenList.named_as_a_set_and_the_rest_by_its_case (c : Cite) :
    Same.same
        ({ named := [Actor.courts, .legislature], rest := .undetermined [.gap "an act"] } :
          OpenList Actor)
        { named := [.legislature, .courts], rest := .undetermined [.gap "another act"] } =
      true ∧
    Same.same ({ named := [Actor.courts], rest := .determined [.legislature] [c] } : OpenList Actor)
        { named := [.courts, .legislature], rest := .determined [] [c] } = true ∧
    Same.same
        ({ named := [Actor.courts], rest := .undetermined [.gap "an act"] } : OpenList Actor)
        { named := [.courts], rest := .determined [] [c] } = false :=
  ⟨rfl, rfl, rfl⟩

end OWL
