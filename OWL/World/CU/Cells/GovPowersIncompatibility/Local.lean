import OWL.Topics.Gov.Powers.Incompatibility.V1

/-!
# Cuba's incompatible offices: local facts

The members of the Government and the judges to whom the texts give an answer of their own.
-/

namespace OWL.World.CU.Cells.GovPowersIncompatibility

/-- The person the question is asked about, as the texts tell them apart. -/
inductive Person where
  /-- A member of the Consejo de Ministros with no rule of their own, or a professional judge in a
  permanent post. -/
  | ordinary
  /-- A member of the Consejo de Ministros whose office is also one of the Consejo de Estado: the
  President of both councils and, from 13 August 2010, the First Vice President of both. From 10
  April 2019 it is one who still holds both offices, until the bodies of the Constitution of 2019
  take their place. -/
  | bothCouncils
  /-- The Prime Minister, an office of the Constitution of 2019. -/
  | primeMinister
  /-- A lay judge: «juez lego». -/
  | layJudge
  /-- A professional judge elected as a «suplente no permanente», under the Ley No. 70 of 1990 or
  the Ley No. 82 of 1997. -/
  | substituteJudge
  /-- From 27 December 1996 to 31 December 1997, the president of the Tribunal Supremo Popular, whom
  the Reglamento of the National Assembly of 1996 names. -/
  | courtHead
  /-- A judge of the courts from before the Ley No. 4 of 1977, which went on until the judges
  elected under that law took office. -/
  | earlierCourt
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The person the question is asked about. -/
  person : Person
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovPowersIncompatibility
