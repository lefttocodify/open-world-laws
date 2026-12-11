import OWL.Topics.Civic.VotingAge.V1

/-!
# Spain's voting age: local facts

Nothing beyond the standard question: no text in the mirror gives a younger voter the vote in a
general election, so the rule has no exception to turn on.
-/

namespace OWL.World.ES.Cells.CivicVotingAge

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicVotingAge
