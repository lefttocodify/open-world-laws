import OWL.Topics.Gov.Oversight.SupremeAudit.V1

/-!
# Cuba's supreme audit body: local facts

Who elects the head of the body: the National Assembly, the Consejo de Estado in its place, or
whoever may do so during an exceptional or disaster situation.
-/

namespace OWL.World.CU.Cells.GovOversightSupremeAudit

/-- The setting in which the Contralor General is elected and the body reports. -/
inductive Setting where
  /-- On an ordinary day, with the election made by the National Assembly. -/
  | assembly
  /-- On an ordinary day, with the election to be made by the Consejo de Estado «en su defecto», in
  place of the National Assembly (Ley No. 107/2009, article 40.1). -/
  | council
  /-- While one of the «situaciones excepcionales» lasts (Ley No. 107/2009, ninth special provision;
  Ley 158/2022, second special provision), or, under the Constitution of 2019, a situation of
  disaster (article 218). -/
  | exceptional
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The setting in which the head is elected and the body reports. -/
  setting : Setting
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovOversightSupremeAudit
