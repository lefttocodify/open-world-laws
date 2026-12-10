import OWL.Topics.Tax.CorporateIncomeRate.V1

/-!
# Zedland's company tax: what the rule turns on

Whether the company is a bank. The law is invented.
-/

namespace OWL.World.ZZ.Cells.TaxCorporateIncomeRate

/-- What this jurisdiction's rule turns on. -/
structure Local where
  /-- Whether the company is a bank. -/
  bank : Bool
  deriving DecidableEq, Repr

end OWL.World.ZZ.Cells.TaxCorporateIncomeRate
