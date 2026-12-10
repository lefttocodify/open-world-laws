import OWL.Core.Date
import OWL.Core.Outcome

/-!
# Gaps in an answer

One shared way to ask any answer what still stands in its way. An answer is often a structure
whose fields are outcomes of their own, so one unread clause leaves one field undetermined
instead of sinking the whole answer. `HasBlockers` collects the blockers from every outcome inside
a value, however deep.

- `OWL.blockersOf` lists every blocker inside a value.
- `OWL.isPartial` says whether any of them leaves the answer unfinished: a gap, or a fact the
  question does not supply. A cell whose answer to the standard question is partial is flagged
  partial and does not count as done.
- `OWL.humanPoints` lists the points left to a person's judgment.

Core gives instances for Lean's own types, for lists, options and outcomes, and for its shared
vocabulary. A topic gives one for its answer type, built from the instances of its fields, and
`HasBlockers.plain` serves any type that holds no outcome.

What a later lint relies on: nothing; the export calls these functions on each cell's answer.
-/

namespace OWL

/-- How to find every blocker inside a value, however deep. -/
class HasBlockers (α : Type) where
  /-- Every blocker inside the value. -/
  blockers : α → List Blocker

namespace HasBlockers

/-- The instance for a type that holds no outcome, and so no blocker. -/
abbrev plain (α : Type) : HasBlockers α :=
  ⟨fun _ => []⟩

end HasBlockers

/-- A Boolean holds no blocker. -/
instance : HasBlockers Bool := HasBlockers.plain Bool
/-- A natural number holds no blocker. -/
instance : HasBlockers Nat := HasBlockers.plain Nat
/-- An integer holds no blocker. -/
instance : HasBlockers Int := HasBlockers.plain Int
/-- A string holds no blocker. -/
instance : HasBlockers String := HasBlockers.plain String
/-- The unit value holds no blocker. -/
instance : HasBlockers Unit := HasBlockers.plain Unit
/-- A date holds no blocker. -/
instance : HasBlockers Date := HasBlockers.plain Date
/-- An actor holds no blocker. -/
instance : HasBlockers Actor := HasBlockers.plain Actor

/-- The blockers of a list are those of its items, in order. -/
instance {α : Type} [HasBlockers α] : HasBlockers (List α) where
  blockers xs := xs.flatMap HasBlockers.blockers

/-- The blockers of an option are those of its value, if it has one. -/
instance {α : Type} [HasBlockers α] : HasBlockers (Option α) where
  blockers
    | some a => HasBlockers.blockers a
    | none => []

/-- The blockers of an outcome: those listed when it is undetermined, those inside its value when
it is determined, and none otherwise. -/
instance {α : Type} [HasBlockers α] : HasBlockers (Outcome α) where
  blockers
    | .determined v _ _ => HasBlockers.blockers v
    | .undetermined bs _ => bs
    | .notApplicable .. => []
    | .noRule .. => []
    | .delegated .. => []

variable {α : Type} [HasBlockers α]

/-- Every blocker inside a value. -/
def blockersOf (a : α) : List Blocker :=
  HasBlockers.blockers a

/-- The blockers inside a value that leave it unfinished: gaps, and facts not supplied. -/
def gapsOf (a : α) : List Blocker :=
  (blockersOf a).filter Blocker.isOpen

/-- Whether a value still has a gap, or lacks a fact it needs. -/
def isPartial (a : α) : Bool :=
  !(gapsOf a).isEmpty

/-- The points inside a value that the text leaves to a person's judgment. -/
def humanPoints (a : α) : List Blocker :=
  (blockersOf a).filter Blocker.isHuman

end OWL
