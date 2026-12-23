import OWL.Topics.Gov.Office.EligibilityAge.V1

/-!
# Spain's eligibility age for office: local facts

One class has an answer of its own: a Senator that an Autonomous Community designates. The standard
question asks about those whom the voters elect.
-/

namespace OWL.World.ES.Cells.GovOfficeEligibilityAge

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Whether the Senator asked about is one that an Autonomous Community designates, under
  article 69.5 of the Constitution: "Las Comunidades Autónomas designarán además un Senador y otro
  más por cada millón de habitantes de su respectivo territorio." The standard question leaves it
  false. -/
  designated : Bool
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.GovOfficeEligibilityAge
