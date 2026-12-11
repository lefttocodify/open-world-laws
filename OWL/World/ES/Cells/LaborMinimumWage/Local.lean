import OWL.Topics.Labor.MinimumWage.V1

/-!
# Spain's minimum wage: local facts

How the salary is fixed, and the two classes of worker for whom the yearly decree sets a figure of
their own: fixed-term contracts whose services to one company do not exceed 120 days, and domestic
employees who work by the hour and live out.
-/

namespace OWL.World.ES.Cells.LaborMinimumWage

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the salary is fixed by days; otherwise it is fixed by months. -/
  byDays : Bool
  /-- Whether the contract is for a fixed term and the worker's services to the same company do
  not exceed 120 days. -/
  shortContract : Bool
  /-- Whether the worker is a domestic employee who works by the hour and lives out. -/
  hourlyDomestic : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.LaborMinimumWage
