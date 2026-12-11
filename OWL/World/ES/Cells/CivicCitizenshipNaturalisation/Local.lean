import OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-!
# Spain's residence for naturalisation: local facts

The classes for which the Civil Code shortens the period of residence, among those the topic
names. Each is false for the standard applicant.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipNaturalisation

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the applicant is married to a Spanish citizen and not separated, legally or in fact.
  -/
  spouse : Bool
  /-- Whether the applicant has obtained refugee status. -/
  refugee : Bool
  /-- Whether the applicant was born in Spain. -/
  bornHere : Bool
  /-- Whether the applicant is a national of origin of an Ibero-American country or of the
  Philippines. -/
  iberoamerican : Bool
  /-- Whether the applicant is a national of origin of Andorra, Equatorial Guinea or Portugal. -/
  listed : Bool
  /-- Whether the applicant is Sephardic. -/
  sephardic : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicCitizenshipNaturalisation
