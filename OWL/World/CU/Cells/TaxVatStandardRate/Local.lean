import OWL.Topics.Tax.VatStandardRate.V1

/-!
# Cuba's standard rate of consumption tax: local facts

Ley 113/2012, on the tax system, charges a tax on sales and a tax on services. The rate, or the
absence of one, turns on who sells, on what is supplied, on the money, on whether the sale is
wholesale, from 2015 to 2020 on whether wholesale goes at once to final consumption, in 2022 and
2023 on whether the sale is made through digital channels, and, until 17 September 2024, on
whether a self-employed worker pays one quota in place of these taxes. The minister's resolutions
add farm products and what state suppliers sell to those who provide catering.
-/

namespace OWL.World.CU.Cells.TaxVatStandardRate

/-- Who makes the sale. -/
inductive Seller where
  /-- A legal person of none of the kinds below, such as a state company. -/
  | company
  /-- A company of the ministry of tourism, of the office of the historian of Havana, of the
  business group of the armed forces or of the PALCO group. The budget laws for 2014 to 2020 name
  them for sales in convertible pesos. From 2021 they are as `company`. -/
  | tourism
  /-- A company that one of those four bodies attends to, "atendidas", and that is not of it. The
  budget laws for 2015 to 2020 name them with the others, and that for 2014 does not. From 2021 they
  are as `company`. -/
  | attended
  /-- A company subordinate to the business groups of commerce and catering, "comercio y
  gastronomía". The budget laws for 2017 to 2020 name them for catering. In the other years they
  are as `company`. -/
  | commerce
  /-- A joint venture set up before 28 June 2014, under Ley 77/1995, or a national or foreign party
  to a contract of international economic association authorised before that day. Those set up later
  are as `company`. -/
  | venture
  /-- An association, a foundation or another associative form. -/
  | association
  /-- A cooperative outside agriculture. -/
  | cooperative
  /-- A micro, small or medium company. The budget laws name them from 2022. -/
  | small
  /-- A local development project. -/
  | project
  /-- A natural person, such as a self-employed worker. -/
  | person
  deriving DecidableEq, Repr

/-- What is supplied. -/
inductive Supply where
  /-- Goods that are none of those below. -/
  | goods
  /-- Farm products, "productos agropecuarios", outside `farmWest`. The minister has rules of their
  own for their retail sale. On days for which the cell has no branch for them, they are as
  `goods`. -/
  | farm
  /-- Farm products sold in the provinces of Artemisa and Mayabeque, for whose retail sale
  Resolución 86/2018 set a rate. It is set apart from 3 October 2018 to 18 February 2021. On the
  other days it is as `farm`. -/
  | farmWest
  /-- Goods that a company subordinate to the Unión Nacional de Acopio sells in those two provinces,
  and that item Segundo of Resolución 86/2018 names: those bought wholesale from the business groups
  that it lists, and what national and local industries produce. It is set apart on the same days.
  On the others it is as `goods`. -/
  | acopio
  /-- Goods that a state supplier sells, for their use and consumption, to a self-employed worker
  authorised to provide catering, outside `foodCompany`. It is set apart from 25 March 2014 to the
  end of 2026, in 2014 only where the sale is retail. On the other days it is as `goods`. -/
  | caterer
  /-- Goods that the Empresa Provincial de la Industria Alimentaria sells to such a worker. It is
  set apart on the same days as `caterer`. -/
  | foodCompany
  /-- Supplies, raw materials, parts or equipment that a state entity sells to a cooperative outside
  agriculture that provides catering. It is set apart until 17 September 2021, in 2013 and 2014
  only where the sale is retail. On the other days it is as `goods`. -/
  | coopCaterer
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
  /-- Whether goods sold wholesale go at once to final consumption, "con destino inmediato al
  consumo final". The cell reads it only for wholesale by legal persons from 2015 to 2020. -/
  direct : Bool
  /-- Whether the sale is made through digital channels or platforms. The cell reads it only in
  2022 and 2023. -/
  digital : Bool
  /-- Whether the seller is a self-employed worker under the simplified regime of article 60 of
  Ley 113/2012, which ended on 18 September 2024. In 2023 and 2024 the budget laws keep the
  general regime for the self-employed, save for hired workers and the commercial fisher, so the
  fact is only of whoever was still in the simplified one. -/
  simplified : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.TaxVatStandardRate
