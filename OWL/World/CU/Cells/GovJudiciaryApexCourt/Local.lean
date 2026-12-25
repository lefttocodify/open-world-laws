import OWL.Topics.Gov.Judiciary.ApexCourt.V1

/-!
# Cuba's apex court: local facts

Four facts, beyond the topic's standard question: which body makes the election, how a lay judge's
seat came to be filled, how a professional judge came to the election, and whether a disciplinary
proceeding or a revocation began before the Ley 140/2021.
-/

namespace OWL.World.CU.Cells.GovJudiciaryApexCourt

/-- The setting in which the judges are elected. -/
inductive Elector where
  /-- On an ordinary day, by the National Assembly. -/
  | assembly
  /-- On an ordinary day, by the Consejo de Estado, «entre uno y otro período de sesiones» of the
  National Assembly (Constitution of 2019, articles 122 k) and 149). Until 9 April 2019 the value
  means an election that falls between two sessions, and whether that body may make it is left to a
  person (Constitution of 1976, articles 89 and 90). -/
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
  /-- The same, by an election to a vacancy or to a new post under the Ley No. 70 of 1990, «sólo por
  el término que reste del período del mandato» (article 47.2). From 1 January 2022 it has the
  answer of the value before. -/
  | heldOverVacancy
  deriving DecidableEq, Repr

/-- How a professional judge, other than the court's President and Vice-Presidents, came to the
election. -/
inductive Entry where
  /-- From outside the courts, by the competition. -/
  | competition
  /-- «Excepcionalmente», without it (Ley No. 82/1997, articles 42.6 and 48; Ley 140/2021, article
  68.2), from the courts or from outside them. -/
  | direct
  /-- From a lower court, as a professional judge who already sits there, and not by the exception
  above. In January 1998 the law can be read to ask the competition of them or not (Ley No. 82/1997,
  article 42.5). From 2 February 1998 a promotion needs a competition too (Reglamento of that law,
  articles 93.1 and 98.2; Ley 140/2021, articles 68.1 and 83), and this value changes nothing. -/
  | sitting
  deriving DecidableEq, Repr

/-- When the disciplinary proceeding against a judge, or the proceeding to revoke them, began, where
there is one. It matters only from 1 January 2022 (Ley 140/2021, second transitional provision). -/
inductive Began where
  /-- There is none, or it began under the law of the day. -/
  | current
  /-- A disciplinary proceeding, to correct a judge and not to revoke them, that began before 1
  January 2022 and has not ended. -/
  | proceeding
  /-- A proceeding to revoke a judge, outside the Sala de lo Militar, that began before 1 January
  2022 and has not ended. -/
  | revocation
  /-- The same against a judge of the Sala de lo Militar. -/
  | military
  /-- A disciplinary proceeding against a judge of that chamber that began from 1 to 31 January 2022
  and has not ended. It matters only from 1 February 2022 (Ley No. 146/2021, second transitional
  provision). -/
  | januaryProceeding
  /-- A proceeding to revoke a judge of that chamber, or the Vice-President who heads the Dirección
  de Tribunales Militares, that began on those days and has not ended. It matters from the same
  day. -/
  | januaryRevocation
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The setting in which the judges are elected. -/
  elector : Elector
  /-- How a lay judge's seat came to be filled. -/
  lay : Lay
  /-- How a professional judge came to the election. -/
  entry : Entry
  /-- When the disciplinary proceeding or the revocation began, where there is one. -/
  began : Began
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovJudiciaryApexCourt
