import OWL.Topics.Labor.PensionAge.V1

/-!
# Spain's pension age: local facts

The topic's two facts, the date of birth and the age from which the person has paid in, and the
facts on which exceptions turn: work of an arduous kind, a disability, an earlier law that the
General Social Security Act keeps for some people, a group to which the Act gives an age of its
own, and work part-time.
-/

namespace OWL.World.ES.Cells.LaborPensionAge

open OWL

/-- A group to which the General Social Security Act itself gives a lower age, or whose reducing
coefficients it leaves to earlier rules. A value names a class only in the versions whose
provisions give it; on other days the cell answers for it as for `other`. -/
inductive Corps where
  /-- None of the groups below: the standard question's. -/
  | other
  /-- A member of the Cuerpo de la Ertzaintza, or of «los colectivos que quedaron incluidos en el
  mismo» (twentieth additional provision of the Act). -/
  | ertzaintza
  /-- A member of the Cuerpo de Mossos d'Esquadra (twentieth additional provision bis, from 1
  January 2022). -/
  | mossos
  /-- A member of the Policía Foral de Navarra (twentieth additional provision ter, from 1 January
  2022). -/
  | foral
  /-- A worker of one of «los diferentes regímenes especiales que, en la fecha de entrada en vigor
  de la citada ley tuviesen reconocidos coeficientes reductores de la edad de jubilación», the
  Ley 40/2007 (eleventh transitional provision of the Act). -/
  | coefficients
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The person's date of birth. The seventh transitional provision of the General Social
  Security Act asks for a period paid in that depends on the year in which the age is reached. -/
  born : Date
  /-- The age from which the person has paid in without a break. -/
  careerStart : Nat
  /-- Whether the person works in a group or activity whose work is of an exceptionally arduous,
  toxic, dangerous or unhealthy kind, for which article 206.1 of the Act lets a royal decree
  lower the age. -/
  arduous : Bool
  /-- Whether the person has a disability of 65 per cent or more, or of 45 per cent or more of a
  kind that regulation sets, for which article 206.2 of the Act, and from 1 January 2022 its
  article 206 bis.1, lets the age be reduced. -/
  disability : Bool
  /-- Whether the fourth transitional provision of the Act, in its paragraphs 2 to 5 as worded on
  the day, keeps an earlier law for the person or lets them choose one. -/
  earlierLaw : Bool
  /-- The group to which the Act gives an age of its own, if any. -/
  group : Corps
  /-- Whether the person has worked part-time during the career, «con un contrato a tiempo
  parcial» (article 247 of the Act). -/
  partTime : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.LaborPensionAge
