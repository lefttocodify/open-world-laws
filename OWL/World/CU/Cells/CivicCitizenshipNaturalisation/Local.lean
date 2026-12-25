import OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-!
# Cuba's residence for naturalisation: local facts

Every class of applicant to which the texts give an answer other than the standard one. The classes
of Ley 172/2024, the Ley de Ciudadanía, have a fact each, false for the standard applicant, and some
of them have another answer before that law too. The classes that only the earlier texts treat apart
are the values of one fact more, `earlier`, which changes no answer from 1 November 2026.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipNaturalisation

/-- The classes of applicant that only the texts in force until 31 October 2026 treat apart. -/
inductive Earlier where
  /-- None of the cases below. -/
  | ordinary
  /-- Married to a person who is Cuban by naturalisation, with no child of that marriage. -/
  | married
  /-- Married to a Cuban, by birth or by naturalisation, with a child of that marriage. -/
  | issue
  /-- A foreign woman married to a Cuban before 10 October 1940. -/
  | wife
  /-- Born abroad, of a father or mother who became Cuban by naturalisation while the applicant was
  under age, and now of age. -/
  | descendant
  /-- In a registered «unión de hecho afectiva» with a person who is Cuban by naturalisation. -/
  | united
  /-- One whose citizenship an organ of the State grants, or whose merits the texts recognise, in
  the terms in force on the day: until 9 April 2019, those of article 30 b) and c) of the
  Constitution of 1976; from 10 April 2019, those of article 35 b) of the Constitution of 2019; and
  on all those days those of article 8 c), numbers 2 and 3, of the Decreto 358 of 1944. -/
  | honoured
  deriving DecidableEq, Repr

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
  /-- Which of the classes of the earlier texts the applicant is in, if any. -/
  earlier : Earlier
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.CivicCitizenshipNaturalisation
