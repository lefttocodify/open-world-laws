import OWL.Topics.Civic.Candidacy.Independent.V1

/-!
# Cuba's independent candidacy: local facts

The texts treat one case apart from an election by the voters: a seat of the National Assembly that
was left vacant, or fell vacant, and that the municipal delegates fill in the voters' place.
-/

namespace OWL.World.CU.Cells.CivicCandidacyIndependent

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the candidate stands for a seat that the Consejo de Estado has had the municipal
  assembly or its delegates, constituted as an electoral college, fill, because the election left it
  vacant or it fell vacant during the mandate. The standard question leaves it false. -/
  college : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicCandidacyIndependent
