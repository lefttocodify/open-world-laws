import OWL.Topics.Gov.Powers.Confidence.V1

/-!
# Cuba's confidence: local facts

Whether an exceptional or disaster situation lasts, during which the National Assembly ceases its
functions.
-/

namespace OWL.World.CU.Cells.GovPowersConfidence

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether one of the «situaciones excepcionales» lasts (Ley No. 75, article 25) or, under the
  Constitution of 2019, one of the «situaciones excepcionales y de desastre» (article 218). -/
  exceptional : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovPowersConfidence
