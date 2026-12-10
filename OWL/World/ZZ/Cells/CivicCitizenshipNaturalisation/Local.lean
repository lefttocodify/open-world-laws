import OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-!
# Zedland's residence for naturalisation: what the rule turns on

Whether the applicant is the spouse of a citizen, and whether they are a refugee. The law is
invented.
-/

namespace OWL.World.ZZ.Cells.CivicCitizenshipNaturalisation

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the applicant is the spouse of a citizen. -/
  spouse : Bool
  /-- Whether the applicant is a refugee. -/
  refugee : Bool
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.CivicCitizenshipNaturalisation
