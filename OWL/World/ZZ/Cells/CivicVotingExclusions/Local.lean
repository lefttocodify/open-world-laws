import OWL.Topics.Civic.VotingExclusions.V1

/-!
# Zedland's exclusion from voting: what the rule turns on

Nothing beyond the standard question. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicVotingExclusions

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.CivicVotingExclusions
