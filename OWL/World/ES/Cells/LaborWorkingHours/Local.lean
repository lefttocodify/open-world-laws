import OWL.Topics.Labor.WorkingHours.V1

/-!
# Spain's working hours: local facts

The worker's age, which the standard question gives, and whether the worker is a night worker as
article 36.1 of the Workers' Statute defines one.
-/

namespace OWL.World.ES.Cells.LaborWorkingHours

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The worker's age in years, from the standard question. -/
  age : Nat
  /-- Whether the worker is a night worker: one who normally works at least three hours of the
  daily working time between ten at night and six in the morning, or who is expected to work at
  least a third of the yearly working time in those hours. -/
  nightWorker : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.LaborWorkingHours
