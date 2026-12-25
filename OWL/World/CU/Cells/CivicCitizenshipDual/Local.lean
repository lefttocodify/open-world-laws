import OWL.Topics.Civic.Citizenship.Dual.V1

/-!
# Cuba's dual citizenship: local facts

One fact beyond the standard question: which of the persons that the texts before Ley 172/2024 treat
apart the question is about, if any.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipDual

/-- The persons that the texts treat apart, by how they are or become Cuban. -/
inductive Standing where
  /-- None of the cases below. -/
  | ordinary
  /-- A foreign national who asks for naturalisation as the husband or wife of a Cuban, in the terms
  of article 8 b) of the Decreto 358 of 1944. -/
  | spouse
  /-- A person born abroad who asks for naturalisation because, while they were under age, their
  father or mother became Cuban by naturalisation, in the terms of article 8 g) of that decree. -/
  | child
  /-- A Cuban by naturalisation who still holds the citizenship they had from birth. -/
  | naturalised
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Which of the persons that the texts treat apart the question is about, if any. -/
  standing : Standing
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicCitizenshipDual
