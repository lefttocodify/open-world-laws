import OWL.Topics.Gov.HeadOfState.Removal.V1

/-!
# Cuba's removal of the head of state: local facts

Whether an exceptional or disaster situation lasts in the country when the President of the
Republic would be removed.
-/

namespace OWL.World.CU.Cells.GovHeadOfStateRemoval

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether one of the «situaciones excepcionales y de desastre», in which the Consejo de Defensa
  Nacional takes on the powers of the organs of the State (Constitution, article 218), lasts when
  the President would be removed. -/
  exceptional : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovHeadOfStateRemoval
