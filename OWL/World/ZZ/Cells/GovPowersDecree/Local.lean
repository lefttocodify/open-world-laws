import OWL.Topics.Gov.Powers.Decree.V1

/-!
# Zedland's decrees: what the rule turns on

During a state of emergency a decree may also deal with the budget, so the rule turns on whether one
is in force. The standard question asks about ordinary times. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovPowersDecree

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether a state of emergency is in force. -/
  emergency : Bool
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovPowersDecree
