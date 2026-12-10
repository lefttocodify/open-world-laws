import OWL.Topics.Labor.PensionAge.V1

/-!
# Zedland's pension age: what the rule turns on

The person's date of birth. The law is invented.
-/

namespace OWL.World.ZZ.Cells.LaborPensionAge

open OWL

/-- What this jurisdiction's rule turns on. -/
structure Local where
  /-- The person's date of birth. -/
  born : Date
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.LaborPensionAge
