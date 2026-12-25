import OWL.Topics.Gov.Prosecution.Chief.V1

/-!
# Cuba's chief prosecutor: local facts

Whether an exceptional or disaster situation lasts, and whether the Fiscal General was already in
office when the Ley No. 83 of 1997 came into force, and since when.
-/

namespace OWL.World.CU.Cells.GovProsecutionChief

/-- When the Fiscal General in office was chosen. -/
inductive Holder where
  /-- Elected on or after 1 January 1998, under the law of the cell's days. -/
  | elected
  /-- In office on 1 January 1998, and chosen on or after 13 July 1992, the first day on which the
  mirror holds the Constitution of 1976. -/
  | keptSince1992
  /-- In office on 1 January 1998, and chosen before 13 July 1992. -/
  | keptBefore1992
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether one of the «situaciones excepcionales» lasts (Ley No. 83/1997, article 9.5) or, under
  the Constitution of 2019, a situation of disaster (article 218). -/
  exceptional : Bool
  /-- Whether the holder was elected since 1 January 1998, or was in office on that day and stays in
  it «sin necesidad de nueva ratificación» (Ley No. 83/1997, first special provision), and then
  when they were chosen. -/
  holder : Holder
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovProsecutionChief
