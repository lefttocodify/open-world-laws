import OWL.Topics.Labor.AnnualLeave.V1

/-!
# Zedland's annual leave: what the rule turns on

The worker's age. The law is invented.
-/

namespace OWL.World.ZZ.Cells.LaborAnnualLeave

/-- What this jurisdiction's rule turns on. -/
structure Local where
  /-- The worker's age in years. -/
  age : Nat
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.LaborAnnualLeave
