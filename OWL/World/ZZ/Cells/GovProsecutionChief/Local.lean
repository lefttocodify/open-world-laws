import OWL.Topics.Gov.Prosecution.Chief.V1
import OWL.Topics.Gov.Judiciary.ApexCourt.V1

/-!
# Zedland's chief prosecutor: what the rule turns on

The Prosecutor General's term of office is that of a judge of the Supreme Court, so the rule takes
the apex-court cell's answer as a fact. The law is invented.
-/

namespace OWL.World.ZZ.Cells.GovProsecutionChief

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- How the judges of the Supreme Court are appointed: Zedland's apex-court answer. -/
  apex : Outcome OWL.Topics.Gov.Judiciary.ApexCourt.V1.Answer
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.GovProsecutionChief
