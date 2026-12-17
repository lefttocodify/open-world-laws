import OWL.Topics.Civic.AgeOfMajority.V1

/-!
# Zedland's age of majority: what the rule turns on

From 2026 each city sets the age for the persons domiciled in it, so the rule turns on whether the
person is domiciled in a city at all. The standard person is. The law is invented.
-/

namespace OWL.World.ZZ.Cells.CivicAgeOfMajority

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the person is domiciled in no city of Zedland. -/
  noCity : Bool
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.CivicAgeOfMajority
