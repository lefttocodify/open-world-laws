import OWL.Topics.Gov.Powers.Veto.V1

/-!
# Zedland's President's veto: what the rule turns on

Nothing beyond the standard question: the constitution sets one way for the President to return a
law. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovPowersVeto

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovPowersVeto
