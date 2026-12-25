import OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-!
# Cuba's judge selection: local facts

Which post the judge is chosen for, whether the competition is left out, whether the National
Assembly is between its sessions, whether an exceptional situation lasts, whether a revocation began
before the Ley No. 140/2021, whether the judge holds a post of direction, and whether a final
exercise stands for the competition.
-/

namespace OWL.World.CU.Cells.GovJudiciaryJudgeSelection

/-- The post a professional judge is chosen for. -/
inductive Post where
  /-- A judge of a Tribunal Municipal Popular, or its president: the standard question. -/
  | municipal
  /-- A judge of a Tribunal Provincial Popular, or the president of one of its chambers. -/
  | provincial
  /-- The president or a vice-president of a Tribunal Provincial Popular. -/
  | provincialHead
  /-- A judge of the courts of the special municipality of Isla de la Juventud, or the president of
  one of their chambers. -/
  | island
  /-- The president or a vice-president of the special court of Isla de la Juventud, the Tribunal
  Especial Popular. -/
  | islandHead
  /-- A judge of the Tribunal Supremo Popular, called «magistrado» from 2019, or the president of
  one of its chambers, other than the military one. -/
  | supreme
  /-- A vice-president of the Tribunal Supremo Popular, other than the next one. -/
  | supremeVice
  /-- The vice-president of that court who heads the Dirección de Tribunales Militares. It matters
  from 27 December 2000 to 8 May 2003 (Decreto-Ley No. 215/2000, article 2) and from 1 February 2022
  (Ley No. 146/2021, article 62.1). -/
  | militaryVice
  /-- The President of the Tribunal Supremo Popular. -/
  | supremePresident
  deriving DecidableEq, Repr

/-- When the revocation asked about began, and who had elected the judge. -/
inductive Began where
  /-- Under the law of the day, or there is none. -/
  | current
  /-- Before 1 January 2022, against a judge whom an assembly elected, or the Consejo de Estado in
  place of the National Assembly. -/
  | byAssembly
  /-- Before 1 January 2022, against a judge whom a Provincial Council elected under the Acuerdo No.
  24/2020. For a judge whom no such council elects it means the same as the value before. -/
  | byCouncil
  /-- From 1 to 31 January 2022, against the vice-president who heads the Dirección de Tribunales
  Militares. For any other judge it means the same as the first value (Ley No. 146/2021, second
  transitional provision). -/
  | inJanuary
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The post the judge is chosen for. -/
  post : Post
  /-- Whether the judge is chosen exceptionally without the competition (Ley No. 82/1997, articles
  42.6 and 48; Ley No. 140/2021, article 68.2). -/
  direct : Bool
  /-- Whether the choice falls between two sessions of the National Assembly, so that the Consejo de
  Estado makes it (Constitution, article 122 k). Until 9 April 2019 whether that council may make it
  is left to a person (Constitution of 1976, articles 89 and 90). -/
  recess : Bool
  /-- Whether an exceptional situation, or from 10 April 2019 one of disaster too, lasts in the
  country (Ley No. 75/1994, article 13; Constitution, article 218). -/
  exceptional : Bool
  /-- Whether the removal asked about is a revocation begun under an earlier law, which has not
  ended, and who had elected the judge. It matters only from that day (Ley No. 140/2021, second
  transitional provision; its Reglamento, first transitional provision). -/
  began : Began
  /-- Whether the judge also presides a chamber, a section or a municipal court. The president and
  the vice-presidents of the other courts have posts of their own above, and need no such fact. It
  matters only from 19 January 2022 (Reglamento of the Ley No. 140/2021, article 166.1). -/
  directs : Bool
  /-- Whether the judge is a graduate linked to the courts before graduating, whose final exercise
  the Governing Council of the Supreme Court counts as the competition. It matters only from 19
  January 2022, and only for a municipal court, the one that a recent graduate may enter (Reglamento
  of the Ley No. 140/2021, article 76.3; that law, article 60.2). -/
  graduate : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovJudiciaryJudgeSelection
