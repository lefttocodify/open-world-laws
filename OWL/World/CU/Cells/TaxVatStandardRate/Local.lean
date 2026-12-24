import OWL.Topics.Tax.VatStandardRate.V1

/-!
# Cuba's standard rate of consumption tax: local facts

Ley 113/2012, on the tax system, charges a tax on sales and a tax on services. The rate, or the
absence of one, turns on who sells, on what is supplied, on the money, on whether the sale is
wholesale, and, until 17 September 2024, on whether a self-employed worker pays one quota in place
of these taxes.
-/

namespace OWL.World.CU.Cells.TaxVatStandardRate

/-- Who makes the sale. -/
inductive Seller where
  /-- A legal person of none of the kinds below, such as a state company. -/
  | company
  /-- An association, a foundation or another associative form. -/
  | association
  /-- A cooperative outside agriculture, or a micro, small or medium company. -/
  | cooperative
  /-- A local development project. -/
  | project
  /-- A natural person, such as a self-employed worker. -/
  | person
  deriving DecidableEq, Repr

/-- What is supplied. -/
inductive Supply where
  /-- Goods. -/
  | goods
  /-- A service that is not catering. -/
  | service
  /-- Catering, "servicios gastronómicos". -/
  | catering
  deriving DecidableEq, Repr

/-- The money of the sale. -/
inductive Currency where
  /-- Cuban pesos, CUP. -/
  | pesos
  /-- Convertible pesos, CUC, which Decreto-Ley 21/2020 took out of these taxes in 2021. -/
  | convertible
  /-- Freely convertible currency, "moneda libremente convertible". -/
  | foreign
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- Who makes the sale. -/
  seller : Seller
  /-- What is supplied. -/
  supply : Supply
  /-- The money of the sale. -/
  money : Currency
  /-- Whether the goods are sold wholesale, or the service is not provided to the population. -/
  wholesale : Bool
  /-- Whether the seller is a self-employed worker under the simplified regime of article 60 of
  Ley 113/2012, which ended on 18 September 2024. -/
  simplified : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.TaxVatStandardRate
