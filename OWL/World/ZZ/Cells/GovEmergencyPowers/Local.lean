import OWL.Topics.Gov.EmergencyPowers.V1

/-!
# Zedland's state of emergency: what the rule turns on

Nothing beyond the standard question: the constitution sets up one state of emergency. The law is
invented.
-/

namespace OWL.World.ZZ.Cells.GovEmergencyPowers

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovEmergencyPowers
