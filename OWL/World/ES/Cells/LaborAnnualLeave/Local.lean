import OWL.Topics.Labor.AnnualLeave.V1

/-!
# Spain's annual leave: local facts

Nothing beyond the standard question: article 38.1 of the Workers' Statute sets one least length
for every worker.
-/

namespace OWL.World.ES.Cells.LaborAnnualLeave

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.LaborAnnualLeave
