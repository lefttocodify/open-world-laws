import OWL.Topics.Gov.HeadOfState.Selection.V1

/-!
# Spain's selection of the head of state: local facts

Article 57.3 of the Constitution gives the Cortes Generales the succession once every line called
by law is extinct, so the rule turns on whether one is left.
-/

namespace OWL.World.ES.Cells.GovHeadOfStateSelection

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether every line called by law to the succession to the Crown is extinct. -/
  extinct : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovHeadOfStateSelection
