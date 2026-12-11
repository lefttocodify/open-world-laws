import OWL.Topics.Gov.Powers.Veto.V1

/-!
# Spain's veto: local facts

Nothing beyond the standard question: article 91 of the Constitution binds the King for every law
that the Cortes Generales pass.
-/

namespace OWL.World.ES.Cells.GovPowersVeto

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovPowersVeto
