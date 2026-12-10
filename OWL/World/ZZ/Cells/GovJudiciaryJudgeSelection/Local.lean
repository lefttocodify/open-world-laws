import OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-!
# Zedland's judge selection: what the rule turns on

Judges of the district courts and of the courts of appeal are chosen in different ways, so the rule
turns on the court. The standard judge sits in a district court. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovJudiciaryJudgeSelection

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the judge sits in a court of appeal rather than a district court. -/
  appeal : Bool
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovJudiciaryJudgeSelection
