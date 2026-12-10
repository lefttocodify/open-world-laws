import OWL.Topics.Gov.HeadOfState.TermLimit.V1

/-!
# Zedland's head-of-state term limit: what the rule turns on

Nothing beyond the standard question: the constitution sets one term and one limit for every
President. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovHeadOfStateTermLimit

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovHeadOfStateTermLimit
