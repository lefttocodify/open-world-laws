import OWL.Core.Ratio

/-!
# Vote thresholds

A `VoteThreshold` is the majority a decision needs: a share, what it is a share of, and whether
the share must be reached or passed. "At least two thirds of all members" and "more than half of
the votes cast" differ in all three, and the third matters: with 100 votes cast, half is 50 votes,
and more than half is 51. The base tells the votes cast from the valid votes, since an electoral
threshold of 3 per cent of the valid votes is not one of the votes cast.

The same type serves wherever the law sets a share of a base: the turnout a referendum needs, or
the share of the registered voters whose signatures start one.

Its last field is a proof that the share is above zero and not above one.

What a later lint relies on: a threshold in a cell is a literal structure instance whose share is
a literal ratio, so the number check can find it in the quoted text.
-/

namespace OWL

/-- What a required majority is a share of. -/
inductive VoteBase where
  /-- The votes cast. -/
  | votesCast
  /-- The valid votes: the votes cast, less those that are void. -/
  | validVotes
  /-- The members present. -/
  | membersPresent
  /-- All members of the body, present or not. -/
  | allMembers
  /-- All registered voters, voting or not. -/
  | registeredVoters
  deriving DecidableEq, Repr

/-- Whether the share must be reached or passed. -/
inductive Bound where
  /-- The share or more: "at least two thirds". -/
  | atLeast
  /-- More than the share: "more than half". -/
  | moreThan
  deriving DecidableEq, Repr

/-- The majority a decision needs. -/
structure VoteThreshold where
  /-- The share. -/
  share : Ratio
  /-- What it is a share of. -/
  base : VoteBase
  /-- Whether the share must be reached or passed. -/
  bound : Bound
  /-- The proof that the share is above zero and not above one. -/
  valid : 0 < share.num ∧ share.num ≤ share.den := by decide
  deriving DecidableEq, Repr

namespace VoteThreshold

/-- Whether `yes` votes out of a base of `total` meet the threshold. -/
def passes (t : VoteThreshold) (yes total : Nat) : Bool :=
  match t.bound with
  | .atLeast => t.share.num * total ≤ yes * t.share.den
  | .moreThan => t.share.num * total < yes * t.share.den

/-- Whether two thresholds are the same: equal shares as fractions, of the same base, with the
same bound. -/
def equal (a b : VoteThreshold) : Bool :=
  a.share.equal b.share && a.base == b.base && a.bound == b.bound

end VoteThreshold

/-- A vote base holds no blocker. -/
instance : HasBlockers VoteBase := HasBlockers.plain VoteBase
/-- A bound holds no blocker. -/
instance : HasBlockers Bound := HasBlockers.plain Bound
/-- A vote threshold holds no blocker. -/
instance : HasBlockers VoteThreshold := HasBlockers.plain VoteThreshold
/-- Vote bases mean the same when they are equal. -/
instance : Same VoteBase := Same.byEq VoteBase
/-- Bounds mean the same when they are equal. -/
instance : Same Bound := Same.byEq Bound
/-- Vote thresholds mean the same as `VoteThreshold.equal` says. -/
instance : Same VoteThreshold := ⟨VoteThreshold.equal⟩

end OWL
