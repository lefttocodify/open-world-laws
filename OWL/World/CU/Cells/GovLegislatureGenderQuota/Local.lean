import OWL.Topics.Gov.Legislature.GenderQuota.V1

/-!
# Cuba's gender quota in the legislature: local facts

No provision read gives a class of list or of candidate a different answer, so the rule turns on
nothing beyond the topic's standard question.
-/

namespace OWL.World.CU.Cells.GovLegislatureGenderQuota

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovLegislatureGenderQuota
