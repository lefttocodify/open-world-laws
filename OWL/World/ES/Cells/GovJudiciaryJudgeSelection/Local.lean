import OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-!
# Spain's judge selection: local facts

The standard judge is a Juez, the first of the three categories of the Carrera Judicial, who
enters it by the open examination, in a first post. The rule also turns on how a judge comes to the
post: the other routes into the categories of Magistrado and Magistrado del Tribunal Supremo, the
seat of a jurist in a Tribunal Superior de Justicia, and the rehabilitation of a former judge. It
turns on three facts of the day as well: whether the first Consejo General del Poder Judicial had
been constituted, from 1 February 1980; whether the tests or competition were called before the
Judiciary Act came into force, from 3 July 1985; and whether the Consejo is in office past its
term, from 31 March 2021. The standard question is asked of a day on which the first Consejo had
been constituted and the Consejo is not past its term, for tests called under the Judiciary Act.
-/

namespace OWL.World.ES.Cells.GovJudiciaryJudgeSelection

/-- How a judge comes to the post. -/
inductive Access where
  /-- A Juez who enters the Carrera Judicial by the open examination: the standard question. -/
  | entry
  /-- A Juez promoted to Magistrado by seniority, in two of every four vacancies (article 311.1),
  to a Magistrado's post. -/
  | seniority
  /-- A Juez who becomes Magistrado by the selective tests in civil and criminal law, or by the
  specialisation tests in contentious-administrative and labour law (article 311.1). -/
  | tests
  /-- A Juez who becomes Magistrado by the specialisation tests in commercial law, which article
  311.1 adds from 5 November 2009. -/
  | commercial
  /-- A Juez who becomes Magistrado by the specialisation tests on violence against women, which
  article 311.1 adds from 18 January 2019. -/
  | violence
  /-- A jurist of recognised competence who enters the Carrera as Magistrado by competition, in
  the fourth vacancy (article 311.1). -/
  | jurist
  /-- A member of the Carrera Fiscal who enters the Carrera Judicial as Magistrado by the
  specialisation tests in contentious-administrative or labour law (article 311.2, from 9 December
  1994). -/
  | prosecutor
  /-- A member of the Carrera Fiscal who enters as Magistrado by the selective tests in civil or
  criminal law, or by the specialisation tests in commercial law or on violence against women,
  which article 311.2 adds from 18 January 2019. -/
  | prosecutorWide
  /-- A Magistrado of the Tribunal Supremo, from the Carrera Judicial or from among lawyers and
  other jurists (article 343), in a chamber other than the Sala de lo Militar. -/
  | supreme
  /-- A jurist named to the civil and criminal chamber of a Tribunal Superior de Justicia from a
  list of three that the regional legislative assembly presents (article 330). -/
  | assembly
  /-- One who lost the condition of judge by renunciation, by the loss of Spanish nationality or
  by disciplinary separation, or retired for permanent incapacity, and asks to be rehabilitated
  (articles 323.1, 380 and 387.3). -/
  | rehabilitation
  /-- One who lost the condition of judge by a criminal sentence and asks to be rehabilitated,
  which article 380 allows from 9 December 1994. -/
  | sentenced
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- How the judge comes to the post. -/
  access : Access
  /-- The day is before the first Consejo General del Poder Judicial was constituted. -/
  unconstituted : Bool
  /-- The tests or competition were called before the Judiciary Act came into force. -/
  called : Bool
  /-- The Consejo is in office past its term, under article 570 bis. -/
  lapsed : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovJudiciaryJudgeSelection
