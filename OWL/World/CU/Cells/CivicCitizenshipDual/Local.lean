import OWL.Topics.Civic.Citizenship.Dual.V1

/-!
# Cuba's dual citizenship: local facts

The rule turns on nothing beyond the topic's standard question: no provision read gives a class of
person or case a different answer.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipDual

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicCitizenshipDual
