import OWL.Topics.Civic.AgeOfCriminalResponsibility.V1

/-!
# Cuba's age of criminal responsibility: local facts

From 29 November 2022, article 18.2 of the Penal Code of 2022 holds a person from sixteen to
eighteen responsible in three cases. The first turns on the offence, which the topic's answer has
two ages for. The other two turn on how the offence was carried out and on the person's record,
whatever the offence, so each is a fact here. Neither changes anything before that day: article 16
of the Penal Code of 1987 has one age for everyone.
-/

namespace OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the person carried out the offence by means or in ways that show contempt for human
  life, or showed notorious disrespect for the rights of others, in the terms of article 18.2 b)
  of the Penal Code. -/
  contempt : Bool
  /-- Whether the person is «reiterativa en la comisión de hechos delictivos», in the terms of
  article 18.2 c) of the Penal Code. -/
  reiterative : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicAgeOfCriminalResponsibility
