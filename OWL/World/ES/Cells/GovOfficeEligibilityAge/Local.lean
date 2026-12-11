import OWL.Topics.Gov.Office.EligibilityAge.V1

/-!
# Spain's eligibility age for office: local facts

Nothing beyond the standard question: the minimum ages turn on no fact of the candidate's.
-/

namespace OWL.World.ES.Cells.GovOfficeEligibilityAge

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovOfficeEligibilityAge
