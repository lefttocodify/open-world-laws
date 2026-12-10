import OWL.Topics.Tax.VatStandardRate.V1

/-!
# Zedland's sales tax: what the rule turns on

Nothing beyond the standard question. The law is invented.
-/

namespace OWL.World.ZZ.Cells.TaxVatStandardRate

/-- What this jurisdiction's rule turns on, beyond the standard question: nothing. -/
structure Local where
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.TaxVatStandardRate
