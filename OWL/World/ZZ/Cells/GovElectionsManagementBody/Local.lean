import OWL.Topics.Gov.Elections.ManagementBody.V1

/-!
# Zedland's election management body: what the rule turns on

Nothing beyond the standard question: one act sets up one Electoral Commission. The law is
invented.
-/

namespace OWL.World.ZZ.Cells.GovElectionsManagementBody

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovElectionsManagementBody
