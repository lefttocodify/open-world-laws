import OWL.Topics.Gov.Elections.ElectoralSystem.V1

/-!
# Spain's electoral system: local facts

Nothing beyond the standard question: the question is a general election of the Congreso de los
Diputados, and the rule turns on no further fact.
-/

namespace OWL.World.ES.Cells.GovElectionsElectoralSystem

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovElectionsElectoralSystem
