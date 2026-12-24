import OWL.Topics.Gov.Powers.Veto.V1

/-!
# Cuba's veto: local facts

Nothing beyond the standard question: no text in the mirror gives the President of the Republic a
power to refuse a law or to return it, whatever the law or the circumstances.
-/

namespace OWL.World.CU.Cells.GovPowersVeto

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovPowersVeto
