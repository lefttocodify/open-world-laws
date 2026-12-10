import OWL.Topics.Gov.Legislature.Selection.V1

/-!
# Zedland's Assembly's members: what the rule turns on

Nothing beyond the standard question: every member of the Assembly is elected the same way. The law
is invented.
-/

namespace OWL.World.ZZ.Cells.GovLegislatureSelection

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovLegislatureSelection
