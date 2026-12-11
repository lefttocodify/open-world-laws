import OWL.Topics.Civic.AgeOfCriminalResponsibility.V1

/-!
# Spain's age of criminal responsibility: local facts

The rule turns on no fact beyond the standard question.
-/

namespace OWL.World.ES.Cells.CivicAgeOfCriminalResponsibility

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicAgeOfCriminalResponsibility
