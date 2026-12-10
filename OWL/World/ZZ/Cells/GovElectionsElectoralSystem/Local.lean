import OWL.Topics.Gov.Elections.ElectoralSystem.V1

/-!
# Zedland's electoral system: what the rule turns on

Nothing beyond the standard question: one act sets how the whole Assembly is elected. The law is
invented.
-/

namespace OWL.World.ZZ.Cells.GovElectionsElectoralSystem

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovElectionsElectoralSystem
