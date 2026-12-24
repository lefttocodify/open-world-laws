import OWL.Topics.Gov.Prosecution.Chief.V1

/-!
# Cuba's chief prosecutor: local facts

Whether an exceptional or disaster situation lasts, and whether the Fiscal General was already in
office when the Ley No. 83 of 1997 came into force.
-/

namespace OWL.World.CU.Cells.GovProsecutionChief

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether one of the «situaciones excepcionales» lasts (Ley No. 83/1997, article 9.5) or, under
  the Constitution of 2019, a situation of disaster (article 218). -/
  exceptional : Bool
  /-- Whether the holder was in office on 1 January 1998 and stays in it «sin necesidad de nueva
  ratificación» (Ley No. 83/1997, first special provision). -/
  keptOn : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovProsecutionChief
