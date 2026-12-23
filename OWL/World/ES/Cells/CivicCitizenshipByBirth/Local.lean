import OWL.Topics.Civic.Citizenship.ByBirth.V1

/-!
# Spain's citizenship by birth: local facts

Three facts beyond the standard question: whether a foreign parent of a child born in Spain is in
a foreign diplomatic or consular service there; whether the child's filiation or birth in Spain
was determined only after the age of eighteen; and, under article 17 as worded in 1954, whether
it is known that the child of a Spanish mother does not follow the foreign father's nationality.
-/

namespace OWL.World.ES.Cells.CivicCitizenshipByBirth

/-- The service of the foreign parents of a child born in Spain, which each wording of article
17 of the Civil Code excepts in its own words. -/
inductive Service where
  /-- No parent is in a foreign diplomatic or consular service in Spain. -/
  | ordinary
  /-- A foreign parent is in a foreign State's diplomatic service in Spain. -/
  | diplomatic
  /-- A foreign parent is in a foreign State's consular service in Spain. -/
  | consular
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The service of the foreign parents of the child born in Spain. -/
  service : Service
  /-- Whether the child's filiation, or birth in Spain, was determined only after the age of
  eighteen, in the terms of article 17.2 of the Civil Code as worded on 7 January 1991. -/
  late : Bool
  /-- Whether it is known that the child of a Spanish mother and a foreign father does not follow
  the father's nationality, in the terms of article 17, «Segundo», of the Civil Code as worded in
  1954. -/
  apart : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.CivicCitizenshipByBirth
