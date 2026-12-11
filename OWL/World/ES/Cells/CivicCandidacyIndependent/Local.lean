import OWL.Topics.Civic.Candidacy.Independent.V1

/-!
# Spain's independent candidacy: local facts

Nothing beyond the standard question: whether a citizen who belongs to no party may stand, and
what it takes, turns on no other fact of the candidate's.
-/

namespace OWL.World.ES.Cells.CivicCandidacyIndependent

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicCandidacyIndependent
