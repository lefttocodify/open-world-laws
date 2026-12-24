import OWL.Topics.Tax.CorporateIncomeRate.V1

/-!
# Cuba's corporate income tax rate: local facts

Ley 113/2012, on the tax system, gives a rate, or a rule on the rate, of its own to foreign
companies with no permanent establishment (article 98), to companies that pay on their gross income
(articles 109 to 111), to cooperatives outside agriculture (articles 106 to 108) and to the
cooperatives and state entities of agriculture (articles 366 to 372). It exempts some bodies
(article 101), and lets the Council of Ministers raise the rate where natural resources are
exploited (article 97). The budget laws for 2025 and 2026 add the exceptions of Ley 118, on foreign
investment, and exonerate some cooperatives. So the rule turns on the company's kind and on whether
it exploits natural resources.
-/

namespace OWL.World.CU.Cells.TaxCorporateIncomeRate

/-- The kinds of company to which the law gives a rate, or a rule on the rate, of their own. A
company has the first of these kinds that fits it, and `ordinary` where none does. -/
inductive Kind where
  /-- A body that article 101 of Ley 113/2012 exempts: the Banco Central de Cuba, a religious or
  fraternal institution recognised in the Registro de Asociaciones, or an international non-profit
  institution with legal personality and its central seat in Cuba. -/
  | exemptBody
  /-- A company to which Ley 118, on foreign investment, or the law before it, gives a rate or an
  exemption of its own. -/
  | foreignInvestor
  /-- A foreign company with income in Cuba and no permanent establishment there, as articles 73 and
  98 of Ley 113/2012 say. -/
  | nonresident
  /-- A company that pays on its gross income under article 109 of Ley 113/2012, because its taxable
  profit cannot be reliably determined. -/
  | grossIncome
  /-- A cooperative outside agriculture, a cooperativa no agropecuaria, as article 106 says. -/
  | workerCoop
  /-- A cooperativa de producción agropecuaria or unidad básica de producción cooperativa, with at
  least half of its income from selling its farm products. -/
  | farmCoop
  /-- A cooperativa de producción agropecuaria or unidad básica de producción cooperativa with more
  than half of its income from elsewhere than the sale of its farm products. -/
  | mixedFarmCoop
  /-- A cooperativa de créditos y servicios in agriculture, with more than half of its income from
  selling farm products or from services tied to the sector, as article 371 says. One with less has
  the general rate, and is `ordinary`. -/
  | creditCoop
  /-- A state farm, or another state entity of agricultural production, with more than half of its
  income from selling its farm products, as article 372 says. One with less has the general rate,
  and is `ordinary`. -/
  | stateFarm
  /-- None of these. -/
  | ordinary
  deriving DecidableEq, Repr

/-- What this jurisdiction's rule turns on, beyond the standard question. -/
structure Local where
  /-- The company's kind. -/
  kind : Kind
  /-- Whether the company exploits natural resources, renewable or not, in the terms of the second
  paragraph of article 97 of Ley 113/2012. The cell reads it only for a company of the `ordinary`
  or `foreignInvestor` kind, since the law sets the other kinds a rate apart from article 97. -/
  resources : Bool
  /-- Whether the company is a unidad básica de producción cooperativa outside the sugar-cane sector
  with more than half of its income from selling its farm products or from services tied to them, as
  article 70 of Ley 174/2024 and article 54 of Ley 181/2025 say. The cell reads it only for a
  company of the `farmCoop` or `mixedFarmCoop` kind. -/
  noncaneUnit : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.TaxCorporateIncomeRate
