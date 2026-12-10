import OWL.Core.Gaps
import OWL.Core.Same

/-!
# Actors

One list of the actors the launch topics refer to, so that comparisons can line them up. Without
it, every appointment and powers topic would invent its own names for the same bodies, and a
comparison of the separation of powers could not be computed.

A body that is none of the named ones is an `independentBody`, such as an electoral board, or
`other`, with its name as the text gives it.

What a later lint relies on: an actor in a cell is one of the constructors, written out, with a
string literal for a name.
-/

namespace OWL

/-- An actor that the launch topics refer to. -/
inductive Actor where
  /-- The head of state. -/
  | headOfState
  /-- The head of government. -/
  | headOfGovernment
  /-- The cabinet or council of ministers. -/
  | cabinet
  /-- The lower chamber of a legislature with two. -/
  | lowerChamber
  /-- The upper chamber of a legislature with two. -/
  | upperChamber
  /-- The legislature as a whole, or its only chamber. -/
  | legislature
  /-- The highest court, or the constitutional court. -/
  | apexCourt
  /-- The council that governs the judiciary. -/
  | judicialCouncil
  /-- The voters. -/
  | electorate
  /-- A body independent of the others, such as an electoral board, as the text names it. -/
  | independentBody (name : String)
  /-- Any other actor, as the text names it. -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- An actor holds no blocker. -/
instance : HasBlockers Actor := HasBlockers.plain Actor
/-- Actors mean the same when they are equal. -/
instance : Same Actor := Same.byEq Actor

end OWL
