import OWL.Topics.Civic.CompulsoryVoting.V1

/-!
# Cuba's compulsory voting: local facts

Nothing beyond the standard question: the Constitution says of every Cuban who votes that the vote
is exercised voluntarily.
-/

namespace OWL.World.CU.Cells.CivicCompulsoryVoting

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicCompulsoryVoting
