import OWL.World.ZZ.Cells.TaxVatStandardRate.Local

/-!
# Zedland's sales tax: the encoding

The Sales Tax Act 2009 charges sales tax at 15 per cent of the price of goods and services, from 1
January 2010. The law is invented.
-/

namespace OWL.World.ZZ.Cells.TaxVatStandardRate

open OWL OWL.Topics.Tax.VatStandardRate.V1

/-- Sales Tax Act 2009, section 3: the standard rate. -/
def s3 : Cite :=
  { source := "ZZ", provision := "sales-tax-act/3", version := "2010-01-01", language := "en"
    quote := "Sales tax is charged at 15 per cent of the price of goods and services." }

/-- Since the Sales Tax Act came into force. -/
def sinceSalesTaxAct : Rule Local Answer :=
  { inForce := { start := { year := 2010, month := 1, day := 1 } }
    general :=
      { name := "standard-rate"
        summary := "Any sale of goods or services."
        basis := [s3]
        outcome := fun _ _ => .determined { rate := { num := 15, den := 100 } } [s3] } }

/-- Zedland's sales-tax cell. -/
def cell : Cell topic :=
  { jurisdiction := "ZZ"
    covers := { start := { year := 2010, month := 1, day := 1 } }
    Local := Local
    fromStandard := fun _ _ => {}
    versions := [sinceSalesTaxAct] }

end OWL.World.ZZ.Cells.TaxVatStandardRate
