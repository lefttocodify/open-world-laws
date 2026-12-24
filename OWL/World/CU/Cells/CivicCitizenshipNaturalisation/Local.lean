import OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-!
# Cuba's residence for naturalisation: local facts

Every class of applicant to which Ley 172/2024, the Ley de Ciudadanía, gives an answer other than
the standard one, each on a fact of its own, false for the standard applicant. No fact changes the
answer before that law came into force.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipNaturalisation

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the applicant is married to a Cuban citizen by birth. -/
  spouse : Bool
  /-- Whether the applicant is the mother or father of a Cuban citizen by birth. -/
  progenitor : Bool
  /-- Whether the applicant is in a «unión de hecho afectiva» with a Cuban citizen by birth,
  instrumented by a notary or recognised by a court, and registered. -/
  partner : Bool
  /-- Whether the applicant is a minor whom a Cuban father or mother adopted abroad, or whose
  socio-affective kinship with one a court abroad recognised. -/
  adopted : Bool
  /-- Whether the applicant is a minor for whom a parent who is Cuban by naturalisation asks for
  citizenship. -/
  child : Bool
  /-- Whether the application is one of the cases of article 40 of Ley 172/2024, which the President
  of the Republic decides. -/
  presidential : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicCitizenshipNaturalisation
