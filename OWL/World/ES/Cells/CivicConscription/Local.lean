import OWL.Topics.Civic.Conscription.V1

/-!
# Spain's conscription: local facts

Nothing beyond the standard question: the law draws no line by sex or by any other fact the
answer would turn on.
-/

namespace OWL.World.ES.Cells.CivicConscription

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicConscription
