import OWL.Topics.Gov.Legislature.Structure.V1

/-!
# Zedland's legislature: what the rule turns on

Nothing beyond the standard question: the constitution sets up one Assembly of one chamber. The law
is invented.
-/

namespace OWL.World.ZZ.Cells.GovLegislatureStructure

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovLegislatureStructure
