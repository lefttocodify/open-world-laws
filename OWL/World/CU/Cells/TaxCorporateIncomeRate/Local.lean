import OWL.Topics.Tax.CorporateIncomeRate.V1

/-!
# Cuba's corporate income tax rate: local facts

Ley 113/2012, on the tax system, gives a rate, or a rule on the rate, of its own to foreign
companies with no permanent establishment (article 98), to companies that pay on their gross income
(articles 109 to 111), to cooperatives outside agriculture (articles 106 to 108) and to the
cooperatives and state entities of agriculture (articles 366 to 372). It exempts some bodies
(article 101), and lets the Council of Ministers raise the rate where natural resources are
exploited (article 97). Ley 77/1995, on foreign investment, gives a rate to joint ventures and to
the parties to contracts of international economic association until 27 June 2014 (article 39), and
lets others grant them more. Ley 118/2014 gives them another rate and years of exemption from the
next day (article 36), and keeps the benefits of the law before it. The budget laws exonerate some
cooperatives, and one of them stops the exemption that resolutions of the ministry of finance gave
new cooperatives outside agriculture from 2016 and new small companies from 2021. So the rule turns
on the company's kind, on whether it exploits natural resources, on whether its years of exemption
still run, and, for an agricultural cooperative, on its form, its sector and the source of its
income.
-/

namespace OWL.World.CU.Cells.TaxCorporateIncomeRate

/-- The kinds of company to which the law gives a rate, or a rule on the rate, of their own. A
company has the first of these kinds that fits it, and `ordinary` where none does. -/
inductive Kind where
  /-- A body that article 101 of Ley 113/2012 exempts: the Banco Central de Cuba, a religious or
  fraternal institution recognised in the Registro de Asociaciones, or an international non-profit
  institution with legal personality and its central seat in Cuba. -/
  | exemptBody
  /-- A company with foreign investment to which a rule or decision under Decreto-Ley 50 of 1982, or
  under article 39 a) or 43 of Ley 77 of 1995, gave an exemption, a rate or another benefit of its
  own in the tax on profits, which the first transitional provision of Ley 118/2014 keeps. -/
  | earlierForeign
  /-- A joint venture (empresa mixta), or a national or foreign party to a contract of international
  economic association, set up before 28 June 2014, the day Ley 118/2014 came into force, with no
  benefit of its own but the rate that article 39 a) of Ley 77 of 1995 gives them all. A party to a
  contract for management or professional services is of this kind if the contract was authorised as
  one of association, since Ley 77 takes none out. A wholly foreign company is not, by article 40 of
  Ley 77. -/
  | earlierAssociation
  /-- A joint venture (empresa mixta), or a national or foreign party to a contract of international
  economic association, as article 36.1 of Ley 118/2014 says, set up from 28 June 2014. For a day
  before that one, the cell gives it the answer of `earlierAssociation`. A party to a contract for
  the management of hotels, production or services, or for professional services, is not of this
  kind, by article 43.1. Nor is a wholly foreign company, by article 44. -/
  | association
  /-- A foreign company with income in Cuba and no permanent establishment there, as articles 73
  and 98 of Ley 113/2012 say. -/
  | nonresident
  /-- A company that pays on its gross income under article 109 of Ley 113/2012, because its
  taxable profit cannot be reliably determined. -/
  | grossIncome
  /-- A new cooperative outside agriculture or a new micro, small or medium company, in the time for
  which it was exempt from taxes. Until 17 September 2021 only a cooperative is of this kind, since
  no text held names small companies before: from 2 May 2016, in the month in which it registers as
  a taxpayer and the next six, as item Undécimo of Resolución 124/2016 and item Trigésimo of
  Resolución 361/2019 say. From 18 September 2021, also a company or cooperative that comes from the
  conversion of another business: the first six months of a company, the month in which a
  cooperative registers and the next six, or a year for one of new creation, as item Undécimo of
  Resolución 350/2021 and item Vigesimoctavo of Resolución 348/2021 say. In 2023, one constituted
  before that year, as the third special provision of Ley 157/2022 says. The cell reads it only
  until the end of 2023, since the third special provision of Ley 164/2023 ends the exemption from
  2024. -/
  | newSmall
  /-- A micro, small or medium company in the calendar month in which it formalises its registration
  in the register of taxpayers, as item Duodécimo of Resolución 306/2023 says for operations from 1
  January 2024. From 18 September 2021 to the end of 2022 the cell gives it the answer of
  `newSmall`, and before those days and in 2023 the general rate. -/
  | registering
  /-- A cooperative outside agriculture, a cooperativa no agropecuaria, as article 106 says. -/
  | workerCoop
  /-- A cooperative outside agriculture of catering, or of personal or technical services for the
  home, whose products or services have approved maximum prices, and to which the ministry of
  finance applied a reduction in the tax on profits, as item Octavo of Resolución 124/2016 and item
  Vigésimo Octavo of Resolución 361/2019 say, from 2 May 2016 to 17 September 2021. Until 1 May
  2016, one whose tax was reduced by a rule before them, if there was one. From 18 September 2021
  the cell gives it the answer of `workerCoop`. -/
  | cappedCoop
  /-- A cooperativa de producción agropecuaria or unidad básica de producción cooperativa, with at
  least half of its income from selling its farm products. -/
  | farmCoop
  /-- A cooperativa de producción agropecuaria or unidad básica de producción cooperativa with more
  than half of its income from elsewhere than the sale of its farm products. -/
  | mixedFarmCoop
  /-- A cooperativa de créditos y servicios in agriculture, with more than half of its income from
  selling farm products or from services tied to the sector, as article 371 says. -/
  | creditCoop
  /-- A cooperativa de créditos y servicios in agriculture with half of its income or less from
  those sources. Article 371 gives it the general rate, and article 53 of Ley 114/2012 exonerates
  every cooperativa de créditos y servicios for 2013. -/
  | otherCreditCoop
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
  paragraph of article 97 of Ley 113/2012, of article 39 b) of Ley 77/1995 and of article 36.4 of
  Ley 118/2014. The cell reads it only for a company of the `ordinary`, `otherCreditCoop`,
  `earlierForeign`, `earlierAssociation` or `association` kind, since the law sets the other kinds a
  rate apart from those articles. -/
  resources : Bool
  /-- Whether eight years have not passed since the joint venture or the association was
  constituted, or a longer time of exemption that the Council of Ministers approved still runs, as
  article 36.2 of Ley 118/2014 says. The cell reads it only for a company of the `association`
  kind. -/
  exemptYears : Bool
  /-- Whether the cooperative is a unidad básica de producción cooperativa, and not a cooperativa de
  producción agropecuaria. The cell reads this and the next two facts only for a company of the
  `farmCoop` or `mixedFarmCoop` kind. -/
  unit : Bool
  /-- Whether the cooperative is of the sugar-cane sector, the "sector cañero" of the budget laws.
  -/
  cane : Bool
  /-- Whether more than half of the cooperative's income comes from selling its farm products or
  from services tied to them, as the budget laws ask from 2014, in article 61 of Ley 117/2013
  first. -/
  tied : Bool
  deriving DecidableEq, Repr

end OWL.World.CU.Cells.TaxCorporateIncomeRate
