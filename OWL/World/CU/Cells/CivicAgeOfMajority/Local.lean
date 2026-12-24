import OWL.Topics.Civic.AgeOfMajority.V1

/-!
# Cuba's age of majority: local facts

Four classes of person for whom the text does not leave eighteen as it stands: a person who is not
a Cuban citizen, since the Civil Code makes the law of a person's own State govern their civil
status; a person who had full capacity before eighteen under a rule that the Código de las Familias
repeals; a person whose acts a court's judgment limits when it provides them with support; and a
person declared incapable under the earlier law, whose file the courts are to review.
-/

namespace OWL.World.CU.Cells.CivicAgeOfMajority

/-- The class the person is in. A person in more than one is in the first of these that holds:
`notCitizen`, `early`, `limited`, `declared`. -/
inductive Standing where
  /-- A Cuban citizen in none of the classes below: the standard person. -/
  | citizen
  /-- A person who is not a Cuban citizen: a citizen of another State, or of none. -/
  | notCitizen
  /-- A Cuban citizen who had acquired full capacity before eighteen under article 29.1 b) of the
  Civil Code, in the wording in force until 26 September 2022. -/
  | early
  /-- A Cuban citizen in a situation of disability whose acts a court's judgment limits when it
  designates their supports, under article 31.3 of the Civil Code. -/
  | limited
  /-- A Cuban citizen declared incapable under the law before the Código de las Familias, whose
  file the courts have not yet reviewed under its third transitional provision. -/
  | declared
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The class the person is in. The standard question takes a citizen in no other class. -/
  standing : Standing
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicAgeOfMajority
