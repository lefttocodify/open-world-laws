import OWL.Topics.Civic.CompulsoryVoting.V1

/-!
# Spain's compulsory voting: local facts

Nothing beyond the standard question: whether voting is a duty does not turn on any other fact of
the voter's.
-/

namespace OWL.World.ES.Cells.CivicCompulsoryVoting

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicCompulsoryVoting
