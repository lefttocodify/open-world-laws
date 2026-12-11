import OWL.Topics.Labor.PensionAge.V1

/-!
# Spain's pension age: local facts

The topic's two facts, the date of birth and the age from which the person has paid in, and three
facts on which exceptions turn: work of an arduous kind, a disability, and an earlier law that the
General Social Security Act keeps for some people.
-/

namespace OWL.World.ES.Cells.LaborPensionAge

open OWL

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
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.LaborPensionAge
