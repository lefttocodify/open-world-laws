import OWL.Topics.Tax.VatStandardRate.V1

/-!
# Spain's standard rate of consumption tax: local facts

Nothing beyond the standard question: the general rate of article 90 of the Law 37/1992 turns on
no fact of the sale.
-/

namespace OWL.World.ES.Cells.TaxVatStandardRate

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ES.Cells.TaxVatStandardRate
