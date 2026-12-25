import OWL.Topics.Gov.Prosecution.Chief.V1

/-!
# Cuba's chief prosecutor: local facts

Whether an exceptional or disaster situation lasts, when the Fiscal General in office was elected,
before or since the reform of the Constitution of 1976 on 13 July 1992 or since the Ley No. 83 of
1997 came into force, and whether the Consejo de Estado did it between two sessions of the National
Assembly.
-/

namespace OWL.World.CU.Cells.GovProsecutionChief

/-- When the Fiscal General in office was chosen, and by whom. -/
inductive Holder where
  /-- Elected by the National Assembly under the law of the day asked about: from 1 January 1998 on,
  one elected on or after that day. -/
  | elected
  /-- Elected by the National Assembly from 13 July 1992, the first day of the reform of the
  Constitution of 1976, to 31 December 1997, and in office on the day asked about. Until 31 December
  1997 the answer is that of `elected`. -/
  | keptSince1992
  /-- Elected by the National Assembly before 13 July 1992, under the Ley No. 4 of 1977, and in
  office on the day asked about. Until 12 July 1992 the answer is that of `elected`. -/
  | keptBefore1992
  /-- Elected by the Consejo de Estado, between two sessions of the National Assembly, under the law
  of the day asked about: from 1 January 1998 on, one elected on or after that day. From 10 April
  2019 that council may only suspend the Fiscal General (Constitution, article 122 k)), so the
  answer is that of `elected`. -/
  | byCouncil
  /-- Elected by the Consejo de Estado, between two sessions of the National Assembly, before 1
  January 1998, and in office on the day asked about. Until 31 December 1997 the answer is that of
  `byCouncil`. -/
  | keptByCouncil
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether one of the «situaciones excepcionales» lasts (Ley No. 83/1997, article 9.5), or,
  before the Ley No. 75 of 1994, a war, a general mobilisation or an emergency (Constitution of
  1976, article 101 from 13 July 1992), or, under the Constitution of 2019, a situation of disaster
  (article 218). -/
  exceptional : Bool
  /-- When the holder was elected, and by whom. One in office on 1 January 1998 stays in it «sin
  necesidad de nueva ratificación» (Ley No. 83/1997, first special provision). -/
  holder : Holder
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovProsecutionChief
