import OWL.Topics.Civic.DirectDemocracy.V1

/-!
# Spain's direct democracy: local facts

Article 134.6 of the Constitution makes a proposal of law that would raise the budget's credits
or lower its revenue need the Government's consent before it goes on.
-/

namespace OWL.World.ES.Cells.CivicDirectDemocracy

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the proposal would raise the budget's credits or lower its revenue, in the terms of
  article 134.6 of the Constitution. -/
  budgetary : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicDirectDemocracy
