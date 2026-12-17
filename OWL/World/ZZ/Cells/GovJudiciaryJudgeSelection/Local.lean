import OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-!
# Zedland's judge selection: what the rule turns on

Judges of the district courts, of the courts of appeal and of the Supreme Court are chosen in
different ways, and those of the Supreme Court in two, so the rule turns on the post the judge
holds. The standard judge sits in a district court. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovJudiciaryJudgeSelection

/-- The posts of judge that Zedland's texts fill in different ways. A judge holds one of them, so
no two exceptions of the rule meet. -/
inductive Post where
  /-- A judge of a district court. -/
  | district
  /-- A judge of a court of appeal. -/
  | appeal
  /-- One of the five judges of the Supreme Court whom the Assembly elects. -/
  | elected
  /-- One of the four judges of the Supreme Court whom the President appoints. -/
  | appointed
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The post the judge holds. -/
  post : Post
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovJudiciaryJudgeSelection
