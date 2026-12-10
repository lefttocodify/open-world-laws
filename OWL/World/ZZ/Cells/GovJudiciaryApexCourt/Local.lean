import OWL.Topics.Gov.Judiciary.ApexCourt.V1
import OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-!
# Zedland's apex court: what the rule turns on

A judge of the Supreme Court leaves office at the age at which judges of the ordinary courts
retire, which the Courts Act sets, so the rule takes the judge-selection cell's answer as a fact.
The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovJudiciaryApexCourt

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- How an ordinary judge is chosen, serves and leaves: Zedland's judge-selection answer. -/
  ordinary : Outcome OWL.Topics.Gov.Judiciary.JudgeSelection.V1.Answer
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovJudiciaryApexCourt
