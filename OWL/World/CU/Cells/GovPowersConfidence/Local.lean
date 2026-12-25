import OWL.Topics.Gov.Powers.Confidence.V1

/-!
# Cuba's confidence: local facts

Whether an exceptional or disaster situation lasts, during which the Consejo de Defensa Nacional
directs the country.
-/

namespace OWL.World.CU.Cells.GovPowersConfidence

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether one of the «situaciones excepcionales» lasts (Ley No. 75, article 25), or before that
  law one of the states of article 101 of the Constitution of 1976, or under the Constitution of
  2019 one of the «situaciones excepcionales y de desastre» (article 218). -/
  exceptional : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovPowersConfidence
