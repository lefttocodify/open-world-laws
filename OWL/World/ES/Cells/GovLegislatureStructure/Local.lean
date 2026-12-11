import OWL.Topics.Gov.Legislature.Structure.V1

/-!
# Spain's structure of the legislature: local facts

Nothing beyond the standard question: the Constitution makes up the Cortes Generales of the
Congreso de los Diputados and the Senado.
-/

namespace OWL.World.ES.Cells.GovLegislatureStructure

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovLegislatureStructure
