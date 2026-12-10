import OWL.Core.Actor
import OWL.Core.Gaps
import OWL.Core.Same

/-!
# Selection

How the holder of an office, or a seat in a chamber, is chosen, in the few ways a comparison of
how direct the vote is turns on: elected by the voters, elected by a body, appointed by an actor,
by birth, or by holding another office.

The head-of-state and legislature topics answer with the same `Selection`, so a query can count
the offices and seats the voters fill themselves. An electoral college or a federal convention is
`indirect .electoralCollege`, and a senate elected by the regional legislatures is
`indirect .regions`. A seat reserved for a group is still filled in one of these ways, so
reservation is left to the topics that ask about it. How an appointed holder is chosen in detail
is an `Appointment`.

What a later lint relies on: a selection in a cell is a literal constructor application with its
actor written out.
-/

namespace OWL

/-- How the holder of an office, or a seat, is chosen. -/
inductive Selection where
  /-- Elected by the voters. -/
  | direct
  /-- Elected by a body, such as the legislature, an electoral college or the regions. -/
  | indirect (body : Actor)
  /-- Appointed by an actor. -/
  | appointed (actor : Actor)
  /-- By birth or descent, as a monarch or a hereditary peer. -/
  | hereditary
  /-- Held by whoever holds another office. -/
  | exOfficio (office : Actor)
  deriving DecidableEq, Repr

/-- A selection holds no blocker. -/
instance : HasBlockers Selection := HasBlockers.plain Selection

/-- Selections mean the same when they are equal. -/
instance : Same Selection := Same.byEq Selection

end OWL
