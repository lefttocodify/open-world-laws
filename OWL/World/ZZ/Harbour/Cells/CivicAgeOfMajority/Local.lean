import OWL.Topics.Civic.AgeOfMajority.V1

/-!
# Harbour City's age of majority: what the rule turns on

Whether the person married before the age of 18, and whether they are domiciled outside the city.
The law is invented.
-/

namespace OWL.World.ZZ.Harbour.Cells.CivicAgeOfMajority

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the person married before the age of 18. -/
  marriedYoung : Bool
  /-- Whether the person is domiciled outside Harbour City. -/
  elsewhere : Bool
  deriving DecidableEq, Repr

end OWL.World.ZZ.Harbour.Cells.CivicAgeOfMajority
