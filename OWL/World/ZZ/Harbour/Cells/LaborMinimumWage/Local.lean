import OWL.Topics.Labor.MinimumWage.V1

/-!
# Harbour City's minimum wage: what the rule turns on

The bylaw treats apprentices and share fishers differently, and gives an apprentice the national
minimum wage, which is Zedland's answer to the standard question, taken from Zedland's cell. The
law is invented.
-/

namespace OWL.World.ZZ.Harbour.Cells.LaborMinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the worker is an apprentice. -/
  apprentice : Bool
  /-- Whether the worker is a fisher paid a share of the catch. -/
  shareFisher : Bool
  /-- The national minimum wage: Zedland's answer to the standard question. -/
  national : Outcome Answer
  deriving DecidableEq, Repr

end OWL.World.ZZ.Harbour.Cells.LaborMinimumWage
