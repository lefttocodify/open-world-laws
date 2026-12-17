import OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-!
# Spain's judge selection: local facts

The standard judge is a Juez, the first of the three categories of the Carrera Judicial, in a
first post. From 1 February 1980 the rule also turns on whether the first Consejo General del
Poder Judicial had been constituted on the day: until then, the Organic Law 1/1980 leaves the
earlier bodies their powers. The standard question is asked of a day on which it had been.
-/

namespace OWL.World.ES.Cells.GovJudiciaryJudgeSelection

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The day is before the first Consejo General del Poder Judicial was constituted. -/
  unconstituted : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovJudiciaryJudgeSelection
