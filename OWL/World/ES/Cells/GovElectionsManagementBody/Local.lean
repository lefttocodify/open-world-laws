import OWL.Topics.Gov.Elections.ManagementBody.V1

/-!
# Spain's election management body: local facts

Nothing beyond the standard question: the general elections to the Congress of Deputies have one
electoral administration, whose central board's members come by two routes.
-/

namespace OWL.World.ES.Cells.GovElectionsManagementBody

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovElectionsManagementBody
