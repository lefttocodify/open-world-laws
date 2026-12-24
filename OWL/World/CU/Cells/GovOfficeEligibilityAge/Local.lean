import OWL.Topics.Gov.Office.EligibilityAge.V1

/-!
# Cuba's eligibility age for office: local facts

The texts set an upper limit of sixty years to be elected President of the Republic, and only for a
first period. They also give the office, in the interim, to the President of the National Assembly,
who is not elected to it. Two facts say which of these is the person asked about.
-/

namespace OWL.World.CU.Cells.GovOfficeEligibilityAge

/-- How the person would come to the office of President of the Republic. -/
inductive Accession where
  /-- Elected by the National Assembly, for a first period. -/
  | firstPeriod
  /-- Elected by the National Assembly, for a second period. -/
  | secondPeriod
  /-- As President of the National Assembly, who takes the office in the interim under
  article 131 of the Constitution. -/
  | interim
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the person is past the limit that article 127 of the Constitution set, "hasta sesenta
  años de edad". The standard question leaves it false. -/
  pastSixty : Bool
  /-- How the person would come to the office. The standard question takes a first period. -/
  accession : Accession
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.GovOfficeEligibilityAge
