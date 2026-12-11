import OWL.Topics.Civic.VotingExclusions.V1

/-!
# Spain's exclusion from voting: local facts

Nothing beyond the standard question: who lacks the vote does not turn on any other fact of the
citizen's than the groups the topic's answer lists.
-/

namespace OWL.World.ES.Cells.CivicVotingExclusions

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicVotingExclusions
