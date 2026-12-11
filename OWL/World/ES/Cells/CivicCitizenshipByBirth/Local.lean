import OWL.Topics.Civic.Citizenship.ByBirth.V1

/-!
# Spain's citizenship by birth: local facts

Nothing beyond the standard question: the rule does not turn on any fact of its own.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipByBirth

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicCitizenshipByBirth
