import OWL.Topics.Civic.Citizenship.ByBirth.V1

/-!
# Cuba's citizenship by birth: local facts

One fact beyond the standard question: which of the cases that the texts treat apart the child is
in, if any. The first two are about a child born in Cuba to foreign parents, the others about a
child born abroad.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipByBirth

/-- The cases that the texts treat apart, by who the parents are or what they did. -/
inductive Family where
  /-- None of the cases below. -/
  | ordinary
  /-- Born in Cuba to foreigners who are there in the service of their government or of an
  international organisation, in the terms of article 29 a) of the Constitution of 1976 and article
  34 a) of that of 2019. -/
  | service
  /-- Born in Cuba to foreigners who are not permanent residents of the country, and who are not
  in such a service. -/
  | nonresident
  /-- Born abroad to a Cuban mother or father who is on an official mission, in the terms of article
  29 b) of the Constitution of 1976. From 1 January 2018 the answer is that of any child of a
  Cuban. -/
  | mission
  /-- Born abroad, where the only parent who was ever Cuban is Cuban by birth and has lost that
  citizenship, renounced it or been deprived of it. -/
  | former
  /-- Born abroad to a parent who is Cuban, where the child, that parent or the child's legal
  representative acted against the foundations of the Cuban State, in the terms of the second
  special provision of Decreto-Ley 352/2017. -/
  | opposed
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Which of the cases that the texts treat apart the child is in, if any. -/
  family : Family
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicCitizenshipByBirth
