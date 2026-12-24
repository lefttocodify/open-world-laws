import OWL.Topics.Civic.VotingAge.V1

/-!
# Cuba's voting age: local facts

Nothing beyond the standard question: the Constitution and the electoral law give every voter the
same age, the members of the armed institutions among them.
-/

namespace OWL.World.CU.Cells.CivicVotingAge

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicVotingAge
