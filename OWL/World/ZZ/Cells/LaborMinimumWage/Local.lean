import OWL.Topics.Labor.MinimumWage.V1

/-!
# Zedland's minimum wage: what the rule turns on

Zedland's Wage Act treats apprentices and agricultural workers differently from other workers, so
the rule turns on whether the worker is an apprentice and on the sector they work in. The law is
invented.
-/

namespace OWL.World.ZZ.Cells.LaborMinimumWage

/-- The sectors the Wage Act treats differently. -/
inductive Sector where
  /-- Any sector the Act does not single out. -/
  | general
  /-- Agriculture. -/
  | agriculture
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the worker is an apprentice. -/
  apprentice : Bool
  /-- The sector the worker works in. -/
  sector : Sector
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.LaborMinimumWage
