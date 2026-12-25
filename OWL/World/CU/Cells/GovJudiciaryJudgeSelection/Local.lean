import OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-!
# Cuba's judge selection: local facts

Which post the judge is chosen for, whether the competition is left out, whether the National
Assembly is between its sessions, whether an exceptional situation lasts, and whether a revocation
began before the Ley No. 140/2021.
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
  /-- A vice-president of the Tribunal Supremo Popular. -/
  | supremeVice
  /-- The President of the Tribunal Supremo Popular. -/
  | supremePresident
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The post the judge is chosen for. -/
  post : Post
  /-- Whether the judge is chosen exceptionally without the competition (Ley No. 82/1997, articles
  42.6 and 48; Ley No. 140/2021, article 68.2). -/
  direct : Bool
  /-- Whether the choice falls between two sessions of the National Assembly, so that the Consejo de
  Estado makes it (Constitution, article 122 k). -/
  recess : Bool
  /-- Whether an exceptional situation, or from 10 April 2019 one of disaster too, lasts in the
  country (Ley No. 75/1994, article 13; Constitution, article 218). -/
  exceptional : Bool
  /-- Whether the removal asked about is a revocation begun before 1 January 2022, which has not
  ended. It matters only from that day (Ley No. 140/2021, second transitional provision). -/
  earlier : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovJudiciaryJudgeSelection
