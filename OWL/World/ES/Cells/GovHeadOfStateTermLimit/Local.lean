import OWL.Topics.Gov.HeadOfState.TermLimit.V1

/-!
# Spain's head-of-state term limit: local facts

Nothing beyond the standard question: the Constitution makes the King the head of state and the
Crown hereditary, whoever reigns.
-/

namespace OWL.World.ES.Cells.GovHeadOfStateTermLimit

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovHeadOfStateTermLimit
