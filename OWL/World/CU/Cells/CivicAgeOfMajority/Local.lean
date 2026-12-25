import OWL.Topics.Civic.AgeOfMajority.V1

/-!
# Cuba's age of majority: local facts

Whose law sets the age, and the classes that Cuban law treats differently. Article 12 of the Civil
Code makes the law of the State of which a person is a citizen govern their capacity, and gives
Cuban law to a person with no citizenship who lives in Cuba. Under Cuban law, a person who married
before eighteen until 26 September 2022, one whom a court provided with supports, one declared
incapable, and until 26 September 2022 one whose capacity article 30 restricted, are classes of
their own.
-/

namespace OWL.World.CU.Cells.CivicAgeOfMajority

/-- The class the person is in. A person in more than one is in the first of these that holds:
`notCitizen`, `several`, `statelessAbroad`, `dual`, `early`, `limited`, `declared`, `restricted`,
`statelessResident`. A person "under Cuban law" is a Cuban citizen who is not `dual`, or a person
with no citizenship who lives in Cuba. -/
inductive Standing where
  /-- A Cuban citizen in none of the classes below: the standard person. -/
  | citizen
  /-- A person who is a citizen of one State, other than Cuba. Until 9 April 2019 one who lost the
  Cuban citizenship under article 32 of the Constitution of 1976, by acquiring that one or, until 12
  July 1992, by accepting it as a naturalised Cuban, is here. -/
  | notCitizen
  /-- A person who is a citizen of two States or more, none of them Cuba. -/
  | several
  /-- A person with no citizenship who does not live in Cuba. -/
  | statelessAbroad
  /-- A Cuban citizen who is also a citizen of another State, where no text held says that the Cuban
  citizenship counts: until 9 April 2019, anywhere; from 10 April 2019, outside the national
  territory (article 36 of the Constitution); and from 1 November 2026, outside it and Cuba's
  diplomatic and consular representations too (article 15.1 of the Ley de Ciudadanía). Elsewhere
  such a person is in the classes of a Cuban citizen. -/
  | dual
  /-- A person under Cuban law who acquired full capacity by marrying before eighteen, under article
  29.1 b) of the Civil Code, in the wording in force until 26 September 2022. -/
  | early
  /-- A person under Cuban law whom a court provided with supports: from 1 January 2022, under
  articles 565 to 571 of the Código de Procesos; from 27 September 2022, by a judgment that limits
  some of their acts, under article 31.3 of the Civil Code. No text held has such a judgment before
  1 January 2022. -/
  | limited
  /-- A person under Cuban law declared incapable of governing their person and property: until 26
  September 2022, under article 31 b) of the Civil Code; since then, one so declared before that
  day, whose file the courts have not yet reviewed under the third transitional provision of the
  Código de las Familias. -/
  | declared
  /-- A person of age under Cuban law with an illness or a mental impairment that does not wholly
  deprive them of discernment, or with a physical impediment that keeps them from expressing their
  will unequivocally. Until 26 September 2022 article 30 b) and c) of the Civil Code restricted
  their capacity. From 27 September 2022 the text gives them no different answer. -/
  | restricted
  /-- A person with no citizenship who lives in Cuba, in none of the classes above. -/
  | statelessResident
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The class the person is in. The standard question takes a citizen in no other class. -/
  standing : Standing
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicAgeOfMajority
