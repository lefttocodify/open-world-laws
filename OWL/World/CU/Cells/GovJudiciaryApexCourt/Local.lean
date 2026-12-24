import OWL.Topics.Gov.Judiciary.ApexCourt.V1

/-!
# Cuba's apex court: local facts

Four facts, beyond the topic's standard question: which body makes the election, how a lay judge's
seat came to be filled, whether a professional judge passed the competition, and whether a
disciplinary proceeding began before the Ley 140/2021.
-/

namespace OWL.World.CU.Cells.GovJudiciaryApexCourt

/-- The setting in which the judges are elected. -/
inductive Elector where
  /-- On an ordinary day, by the National Assembly. -/
  | assembly
  /-- On an ordinary day, by the Consejo de Estado, «entre uno y otro período de sesiones» of the
  National Assembly (Constitution of 2019, articles 122 k) and 149). Before 10 April 2019 no text
  read has that body elect, and this value changes nothing. -/
  | council
  /-- While one of the «situaciones excepcionales» lasts (Ley No. 75/1994, article 13), or, under
  the Constitution of 2019, a situation of disaster (article 218). -/
  | exceptional
  deriving DecidableEq, Repr

/-- How a lay judge's seat came to be filled. -/
inductive Lay where
  /-- By an election for a whole mandate, under the law of the day. -/
  | ordinary
  /-- By an election to one of «las vacantes que ocurran dentro del término del mandato» (Ley No.
  82/1997, article 52.4). -/
  | vacancy
  /-- By an election under an earlier law, held by a judge in office when the law of the day came
  into force: until 31 December 2021 under the Ley No. 70 of 1990 (Ley No. 82/1997, second final
  provision), and since then under the Ley No. 82/1997 (Ley 140/2021, third transitional
  provision). -/
  | heldOver
  deriving DecidableEq, Repr

/-- How a professional judge, other than the court's President and Vice-Presidents, was chosen. -/
inductive Entry where
  /-- From those who passed the competition. -/
  | competition
  /-- «Excepcionalmente», without it (Ley No. 82/1997, articles 42.6 and 48; Ley 140/2021, article
  68.2). -/
  | direct
  deriving DecidableEq, Repr

/-- When the disciplinary proceeding against a judge began, where there is one. It matters only from
1 January 2022 (Ley 140/2021, second transitional provision). -/
inductive Began where
  /-- There is none, or it began under the law of the day. -/
  | current
  /-- It was «iniciado con anterioridad» to 1 January 2022 and has not ended. A proceeding to revoke
  a judge is not one of these. -/
  | proceeding
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The setting in which the judges are elected. -/
  elector : Elector
  /-- How a lay judge's seat came to be filled. -/
  lay : Lay
  /-- How a professional judge was chosen. -/
  entry : Entry
  /-- When the disciplinary proceeding began, where there is one. -/
  began : Began
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovJudiciaryApexCourt
