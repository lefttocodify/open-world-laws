import OWL.Topics.Gov.Prosecution.Chief.V1

/-!
# Cuba's chief prosecutor: local facts

Whether an exceptional or disaster situation lasts, and when the Fiscal General in office was
elected: before the Decreto-Ley No. 67 of 19 April 1983, from then to the reform of the Constitution
on 13 July 1992, from then until the Ley No. 83 of 1997 came into force, or since.
-/

namespace OWL.World.CU.Cells.GovProsecutionChief

/-- When the Fiscal General in office was chosen. -/
inductive Holder where
  /-- Elected under the law of the day asked about: from 1 January 1998 on, one elected on or after
  that day. -/
  | elected
  /-- Chosen from 13 July 1992, the first day on which the mirror holds the Constitution of 1976, to
  31 December 1997, and in office on the day asked about. Until 31 December 1997 the answer is that
  of `elected`. -/
  | keptSince1992
  /-- Chosen from 19 April 1983, the first day of the Decreto-Ley No. 67, to 12 July 1992, under the
  Ley No. 4 of 1977, and in office on the day asked about. Until 12 July 1992 the answer is that of
  `elected`. -/
  | keptBefore1992
  /-- Chosen before 19 April 1983, under the Ley No. 4 of 1977 alone, and in office on the day asked
  about. Until 18 April 1983 the answer is that of `elected`. -/
  | keptBefore1983
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether one of the «situaciones excepcionales» lasts (Ley No. 83/1997, article 9.5), or,
  before the Ley No. 75 of 1994, a war, a general mobilisation or an emergency (Constitution of
  1976, article 101), or, under the Constitution of 2019, a situation of disaster (article 218). -/
  exceptional : Bool
  /-- When the holder was elected. One in office on 1 January 1998 stays in it «sin necesidad de
  nueva ratificación» (Ley No. 83/1997, first special provision). -/
  holder : Holder
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovProsecutionChief
