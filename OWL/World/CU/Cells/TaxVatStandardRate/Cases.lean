import OWL.World.CU.Cells.TaxVatStandardRate.Encoding

/-!
# Cuba's standard rate of consumption tax: cases

Each case is a theorem that the kernel checks. Each date is the day of the sale.
-/

namespace OWL.World.CU.Cells.TaxVatStandardRate

open OWL OWL.Topics.Tax.VatStandardRate.V1

/-- A day in June 2013. -/
def june2013 : Date := { year := 2013, month := 6, day := 1 }

/-- A day in June 2014. -/
def june2014 : Date := { year := 2014, month := 6, day := 1 }

/-- A day in June 2015. -/
def june2015 : Date := { year := 2015, month := 6, day := 1 }

/-- A day in June 2016. -/
def june2016 : Date := { year := 2016, month := 6, day := 1 }

/-- A day in June 2017. -/
def june2017 : Date := { year := 2017, month := 6, day := 1 }

/-- A day in June 2018. -/
def june2018 : Date := { year := 2018, month := 6, day := 1 }

/-- A day in June 2019. -/
def june2019 : Date := { year := 2019, month := 6, day := 1 }

/-- A day in June 2020. -/
def june2020 : Date := { year := 2020, month := 6, day := 1 }

/-- A day in June 2021. -/
def june2021 : Date := { year := 2021, month := 6, day := 1 }

/-- A day in November 2021. -/
def november2021 : Date := { year := 2021, month := 11, day := 1 }

/-- A day in June 2022. -/
def june2022 : Date := { year := 2022, month := 6, day := 1 }

/-- A day in June 2023. -/
def june2023 : Date := { year := 2023, month := 6, day := 1 }

/-- A day in June 2024. -/
def june2024 : Date := { year := 2024, month := 6, day := 1 }

/-- A day in November 2024. -/
def november2024 : Date := { year := 2024, month := 11, day := 1 }

/-- A day in June 2025. -/
def june2025 : Date := { year := 2025, month := 6, day := 1 }

/-- A day in June 2026. -/
def june2026 : Date := { year := 2026, month := 6, day := 1 }

/-- A day in June 2027. -/
def june2027 : Date := { year := 2027, month := 6, day := 1 }

/-- A self-employed worker under the simplified regime, who provides a service. -/
def quotaWorker : Local :=
  { seller := .person, supply := .service, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := true }

/-- Goods sold retail by a natural person. -/
def personShop : Local :=
  { seller := .person, supply := .goods, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold wholesale by a natural person. -/
def personBulk : Local :=
  { seller := .person, supply := .goods, money := .pesos, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- A service of a natural person, not provided to the population. -/
def personWork : Local :=
  { seller := .person, supply := .service, money := .pesos, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- Goods sold wholesale by a company. -/
def bulk : Local :=
  { seller := .company, supply := .goods, money := .pesos, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- Goods sold wholesale by a company in freely convertible currency. -/
def bulkForeign : Local :=
  { seller := .company, supply := .goods, money := .foreign, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- Goods sold wholesale by a cooperative outside agriculture. -/
def coopBulk : Local :=
  { seller := .cooperative, supply := .goods, money := .pesos, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- Goods sold wholesale by a local development project. -/
def projectBulk : Local :=
  { seller := .project, supply := .goods, money := .pesos, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- Goods sold wholesale by an association. -/
def assocBulk : Local :=
  { seller := .association, supply := .goods, money := .pesos, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by an association. -/
def assocShop : Local :=
  { seller := .association, supply := .goods, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- A service of a company to the population. -/
def service : Local :=
  { seller := .company, supply := .service, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- A service of a company, not provided to the population. -/
def serviceBulk : Local :=
  { seller := .company, supply := .service, money := .pesos, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by a company in convertible pesos. -/
def convertibleShop : Local :=
  { seller := .company, supply := .goods, money := .convertible, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Catering by a company in Cuban pesos. -/
def catering : Local :=
  { seller := .company, supply := .catering, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by a company in freely convertible currency. -/
def foreignShop : Local :=
  { seller := .company, supply := .goods, money := .foreign, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- A service of a company in freely convertible currency, not provided to the population. -/
def foreignService : Local :=
  { seller := .company, supply := .service, money := .foreign, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by a cooperative outside agriculture in freely convertible currency. -/
def foreignCoop : Local :=
  { seller := .cooperative, supply := .goods, money := .foreign, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold wholesale by a company, for immediate final consumption. -/
def bulkDirect : Local :=
  { seller := .company, supply := .goods, money := .pesos, wholesale := true,
    direct := true, digital := false, simplified := false }

/-- Goods sold wholesale by a micro, small or medium company. -/
def smallBulk : Local :=
  { seller := .small, supply := .goods, money := .pesos, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by a micro, small or medium company. -/
def smallShop : Local :=
  { seller := .small, supply := .goods, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by a small company in freely convertible currency. -/
def foreignSmall : Local :=
  { seller := .small, supply := .goods, money := .foreign, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by a cooperative outside agriculture. -/
def coopShop : Local :=
  { seller := .cooperative, supply := .goods, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- A service of a cooperative outside agriculture, in Cuban pesos. -/
def coopWork : Local :=
  { seller := .cooperative, supply := .service, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Catering by a cooperative outside agriculture, in Cuban pesos. -/
def coopCatering : Local :=
  { seller := .cooperative, supply := .catering, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by a cooperative outside agriculture in convertible pesos. -/
def coopConvertible : Local :=
  { seller := .cooperative, supply := .goods, money := .convertible, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- A service of a company to the population in convertible pesos. -/
def convertibleService : Local :=
  { seller := .company, supply := .service, money := .convertible, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail in convertible pesos by a company of the four bodies. -/
def tourismShop : Local :=
  { seller := .tourism, supply := .goods, money := .convertible, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail in convertible pesos by a company that the four bodies only attend to. -/
def attendedShop : Local :=
  { seller := .attended, supply := .goods, money := .convertible, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- A service of a company in convertible pesos, not provided to the population. -/
def convertibleBulk : Local :=
  { seller := .company, supply := .service, money := .convertible, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- Catering in convertible pesos by a company of the four bodies. -/
def tourismCatering : Local :=
  { seller := .tourism, supply := .catering, money := .convertible, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail in Cuban pesos by a company of the four bodies. -/
def tourismPesos : Local :=
  { seller := .tourism, supply := .goods, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Catering in Cuban pesos by a company of the commerce and catering groups. -/
def groupCatering : Local :=
  { seller := .commerce, supply := .catering, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Catering in convertible pesos by a company of the commerce and catering groups. -/
def groupConvertible : Local :=
  { seller := .commerce, supply := .catering, money := .convertible, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail in Cuban pesos by a company of the commerce and catering groups. -/
def groupShop : Local :=
  { seller := .commerce, supply := .goods, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by a natural person in convertible pesos. -/
def personConvertible : Local :=
  { seller := .person, supply := .goods, money := .convertible, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by a company through digital channels. -/
def digitalShop : Local :=
  { seller := .company, supply := .goods, money := .pesos, wholesale := false,
    direct := false, digital := true, simplified := false }

/-- Goods sold wholesale by a cooperative through digital channels. -/
def digitalCoop : Local :=
  { seller := .cooperative, supply := .goods, money := .pesos, wholesale := true,
    direct := false, digital := true, simplified := false }

/-- Goods sold retail by a natural person in freely convertible currency. -/
def foreignPerson : Local :=
  { seller := .person, supply := .goods, money := .foreign, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by an association in freely convertible currency. -/
def foreignAssoc : Local :=
  { seller := .association, supply := .goods, money := .foreign, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by a local development project in freely convertible currency. -/
def foreignProject : Local :=
  { seller := .project, supply := .goods, money := .foreign, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by a joint venture. -/
def ventureShop : Local :=
  { seller := .venture, supply := .goods, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold wholesale by a joint venture, for immediate final consumption. -/
def ventureBulk : Local :=
  { seller := .venture, supply := .goods, money := .pesos, wholesale := true,
    direct := true, digital := false, simplified := false }

/-- A service of a joint venture. -/
def ventureWork : Local :=
  { seller := .venture, supply := .service, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Catering by a joint venture. -/
def ventureCatering : Local :=
  { seller := .venture, supply := .catering, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Farm products sold retail by a joint venture. -/
def ventureFarm : Local :=
  { seller := .venture, supply := .farm, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold retail by a joint venture in convertible pesos. -/
def ventureConvertible : Local :=
  { seller := .venture, supply := .goods, money := .convertible, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Farm products sold retail by a company. -/
def farmShop : Local :=
  { seller := .company, supply := .farm, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Farm products sold retail by a natural person. -/
def farmPerson : Local :=
  { seller := .person, supply := .farm, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Farm products sold retail by a cooperative outside agriculture. -/
def farmCoop : Local :=
  { seller := .cooperative, supply := .farm, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Farm products sold wholesale by a company. -/
def farmBulk : Local :=
  { seller := .company, supply := .farm, money := .pesos, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- Farm products sold retail by a company in Artemisa or Mayabeque. -/
def westShop : Local :=
  { seller := .company, supply := .farmWest, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Farm products sold retail by a natural person in Artemisa or Mayabeque. -/
def westPerson : Local :=
  { seller := .person, supply := .farmWest, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods of an Acopio company that Resolución 86/2018 names. -/
def acopioShop : Local :=
  { seller := .company, supply := .acopio, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- Goods sold by a state supplier to a self-employed caterer. -/
def catererGoods : Local :=
  { seller := .company, supply := .caterer, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- The same, as wholesale for immediate final consumption. -/
def catererBulk : Local :=
  { seller := .company, supply := .caterer, money := .pesos, wholesale := true,
    direct := true, digital := false, simplified := false }

/-- The same, as wholesale that does not go at once to final consumption. -/
def catererOther : Local :=
  { seller := .company, supply := .caterer, money := .pesos, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- Goods sold by the provincial food company to a self-employed caterer. -/
def foodGoods : Local :=
  { seller := .company, supply := .foodCompany, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- The same, as wholesale for immediate final consumption. -/
def foodBulk : Local :=
  { seller := .company, supply := .foodCompany, money := .pesos, wholesale := true,
    direct := true, digital := false, simplified := false }

/-- The same, as wholesale that does not go at once to final consumption. -/
def foodOther : Local :=
  { seller := .company, supply := .foodCompany, money := .pesos, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- Supplies sold by a state entity to a catering cooperative. -/
def coopSupplies : Local :=
  { seller := .company, supply := .coopCaterer, money := .pesos, wholesale := false,
    direct := false, digital := false, simplified := false }

/-- The same, as wholesale for immediate final consumption. -/
def coopSuppliesBulk : Local :=
  { seller := .company, supply := .coopCaterer, money := .pesos, wholesale := true,
    direct := true, digital := false, simplified := false }

/-- The same, as wholesale that does not go at once to final consumption. -/
def coopSuppliesOther : Local :=
  { seller := .company, supply := .coopCaterer, money := .pesos, wholesale := true,
    direct := false, digital := false, simplified := false }

/-- The standard sale in 2024: 10 per cent, by the budget law of that year. -/
theorem standard_sale_in_2024 :
    (cell.standard june2024).1 = "general-rate" ∧
    (cell.answer june2024 {}).value? = some { rate := { num := 10, den := 100 } } ∧
    (cell.standard june2024).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2024, term2024, salesTax, servicesTax, salesBase, servicesBase] ∧
    (cell.standard november2024).1 = "general-rate" ∧
    (cell.standard november2024).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2024, term2024, salesTax, servicesTax, salesBase, servicesBase] := by
  and_intros <;> rfl

/-- The standard sale in 2025: 10 per cent, by the budget law of that year. -/
theorem standard_sale_in_2025 :
    (cell.standard june2025).1 = "general-rate" ∧
    (cell.answer june2025 {}).value? = some { rate := { num := 10, den := 100 } } ∧
    (cell.standard june2025).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2025, term2025, salesTax, servicesTax, salesBase, servicesBase] := by
  and_intros <;> rfl

/-- The standard sale in 2026: 10 per cent, by the budget law of that year. -/
theorem standard_sale_in_2026 :
    (cell.standard june2026).1 = "general-rate" ∧
    (cell.answer june2026 {}).value? = some { rate := { num := 10, den := 100 } } ∧
    (cell.standard june2026).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2026, term2026, salesTax, servicesTax, salesBase, servicesBase] := by
  and_intros <;> rfl

/-- The standard sale in 2013: the rates of retail in Cuban pesos are the minister's. -/
theorem standard_sale_in_2013 :
    (cell.standard june2013).1 = "rate-of-the-minister" ∧
    (cell.standard june2013).2 =
      .undetermined [ministerial, freePrices, oneRate2013] ∧
    (cell.fire june2013 service).1 = "no-rate-in-the-text" := by
  and_intros <;> rfl

/-- The standard sale in 2014: the rates of retail in Cuban pesos are the minister's. -/
theorem standard_sale_in_2014 :
    (cell.standard june2014).1 = "rate-of-the-minister" ∧
    (cell.standard june2014).2 =
      .undetermined [ministerial, freePrices, oneRate2014] ∧
    (cell.fire june2014 service).1 = "no-rate-in-the-text" ∧
    (cell.fire june2014 tourismPesos).1 = "rate-of-the-minister" := by
  and_intros <;> rfl

/-- The standard sale in 2015: the rates of retail in Cuban pesos are the minister's. -/
theorem standard_sale_in_2015 :
    (cell.standard june2015).1 = "rate-of-the-minister" ∧
    (cell.standard june2015).2 =
      .undetermined [ministerial, freePrices, oneRate2015] ∧
    (cell.fire june2015 service).1 = "no-rate-in-the-text" ∧
    (cell.fire june2015 tourismPesos).1 = "rate-of-the-minister" := by
  and_intros <;> rfl

/-- The standard sale in 2016: the rates of retail in Cuban pesos are the minister's. -/
theorem standard_sale_in_2016 :
    (cell.standard june2016).1 = "rate-of-the-minister" ∧
    (cell.standard june2016).2 =
      .undetermined [ministerial, freePrices, oneRate2016] ∧
    (cell.fire june2016 service).1 = "no-rate-in-the-text" ∧
    (cell.fire june2016 tourismPesos).1 = "rate-of-the-minister" := by
  and_intros <;> rfl

/-- The standard sale in 2017: the rates of retail in Cuban pesos are the minister's. -/
theorem standard_sale_in_2017 :
    (cell.standard june2017).1 = "rate-of-the-minister" ∧
    (cell.standard june2017).2 =
      .undetermined [ministerial, freePrices, oneRate2017] ∧
    (cell.fire june2017 service).1 = "rate-of-the-minister" ∧
    (cell.fire june2017 tourismPesos).1 = "rate-of-the-minister" := by
  and_intros <;> rfl

/-- The standard sale in 2018: the rates of retail in Cuban pesos are the minister's. -/
theorem standard_sale_in_2018 :
    (cell.standard june2018).1 = "rate-of-the-minister" ∧
    (cell.standard june2018).2 =
      .undetermined [ministerial, freePrices, oneRate2018] ∧
    (cell.fire june2018 service).1 = "rate-of-the-minister" ∧
    (cell.fire june2018 tourismPesos).1 = "rate-of-the-minister" := by
  and_intros <;> rfl

/-- The standard sale in 2019: the rates of retail in Cuban pesos are the minister's. -/
theorem standard_sale_in_2019 :
    (cell.standard june2019).1 = "rate-of-the-minister" ∧
    (cell.standard june2019).2 =
      .undetermined [ministerial, freePrices, oneRate2019] ∧
    (cell.fire june2019 service).1 = "rate-of-the-minister" ∧
    (cell.fire june2019 tourismPesos).1 = "rate-of-the-minister" := by
  and_intros <;> rfl

/-- The standard sale in 2020: the rates of retail in Cuban pesos are the minister's. -/
theorem standard_sale_in_2020 :
    (cell.standard june2020).1 = "rate-of-the-minister" ∧
    (cell.standard june2020).2 =
      .undetermined [ministerial, freePrices, oneRate2020] ∧
    (cell.fire june2020 service).1 = "rate-of-the-minister" ∧
    (cell.fire june2020 tourismPesos).1 = "rate-of-the-minister" := by
  and_intros <;> rfl

/-- The standard sale on a day of 2021: 10 per cent, by the budget law of that year. -/
theorem standard_sale_in_june2021 :
    (cell.standard june2021).1 = "general-rate" ∧
    (cell.answer june2021 {}).value? = some { rate := { num := 10, den := 100 } } ∧
    (cell.standard june2021).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2021, term2021, salesTax, servicesTax, salesBase, servicesBase] := by
  and_intros <;> rfl

/-- The standard sale on a day of 2021: 10 per cent, by the budget law of that year. -/
theorem standard_sale_in_november2021 :
    (cell.standard november2021).1 = "general-rate" ∧
    (cell.answer november2021 {}).value? = some { rate := { num := 10, den := 100 } } ∧
    (cell.standard november2021).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2021, term2021, salesTax, servicesTax, salesBase, servicesBase] := by
  and_intros <;> rfl

/-- The standard sale on a day of 2022: 10 per cent, by the budget law of that year. -/
theorem standard_sale_in_june2022 :
    (cell.standard june2022).1 = "general-rate" ∧
    (cell.answer june2022 {}).value? = some { rate := { num := 10, den := 100 } } ∧
    (cell.standard june2022).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2022, term2022, salesTax, servicesTax, salesBase, servicesBase] := by
  and_intros <;> rfl

/-- The standard sale on a day of 2023: 10 per cent, by the budget law of that year. -/
theorem standard_sale_in_june2023 :
    (cell.standard june2023).1 = "general-rate" ∧
    (cell.answer june2023 {}).value? = some { rate := { num := 10, den := 100 } } ∧
    (cell.standard june2023).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2023, term2023, salesTax, servicesTax, salesBase, servicesBase] := by
  and_intros <;> rfl

/-- From 2027 the rate waits for the budget law of the year. -/
theorem standard_sale_in_2027 :
    (cell.standard june2027).1 = "year-without-budget-law" ∧
    (cell.standard june2027).2 =
      .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- The cell's first day is inside it, and the day before is not. -/
theorem first_day_of_the_cell :
    (cell.standard { year := 2013, month := 1, day := 1 }).1 = "rate-of-the-minister" ∧
    (cell.standard { year := 2012, month := 12, day := 31 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2012, month := 12, day := 31 }).2 = true := by
  and_intros <;> rfl

/-- 10 per cent starts on 1 January 2021, by the budget law of that year. For goods that legal
persons sell retail in Cuban pesos it is open until 14 January, while Resolución 41/1997 stands. -/
theorem first_day_of_2021 :
    (cell.standard { year := 2020, month := 12, day := 31 }).2 =
      .undetermined [ministerial, freePrices, oneRate2020] ∧
    (cell.standard { year := 2021, month := 1, day := 1 }).1 = "general-rate-or-earlier-rules" ∧
    (cell.standard { year := 2021, month := 1, day := 1 }).2 =
      .undetermined [exceptFree, endedRules] ∧
    (cell.standard { year := 2021, month := 1, day := 14 }).2 =
      .undetermined [exceptFree, endedRules] ∧
    (cell.standard { year := 2021, month := 1, day := 15 }).1 = "general-rate" ∧
    (cell.standard { year := 2021, month := 1, day := 15 }).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- From 1 to 14 January 2021 the sales that Resolución 41/1997 does not reach have the 10 per cent,
and the other classes answer as on the days after. -/
theorem other_sales_at_the_start_of_2021 :
    (cell.fire { year := 2021, month := 1, day := 1 } service).1 = "general-rate" ∧
    (cell.fire { year := 2021, month := 1, day := 1 } service).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2021, month := 1, day := 14 } catering).1 = "general-rate" ∧
    (cell.fire { year := 2021, month := 1, day := 14 } foreignShop).1 = "general-rate" ∧
    (cell.fire { year := 2021, month := 1, day := 14 } personShop).1 = "general-rate" ∧
    (cell.fire { year := 2021, month := 1, day := 14 } personShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2021, month := 1, day := 14 } farmPerson).1 = "general-rate" ∧
    (cell.fire { year := 2021, month := 1, day := 14 } coopShop).1 = "general-rate" ∧
    (cell.fire { year := 2021, month := 1, day := 14 } coopBulk).1 = "general-rate" ∧
    (cell.fire { year := 2021, month := 1, day := 14 } assocShop).1 =
      "general-rate-or-earlier-rules" ∧
    (cell.fire { year := 2021, month := 1, day := 15 } assocShop).1 = "general-rate" ∧
    (cell.fire { year := 2021, month := 1, day := 14 } bulk).1 = "not-to-the-population" ∧
    (cell.fire { year := 2021, month := 1, day := 14 } acopioShop).1 = "acopio-companies" ∧
    (cell.fire { year := 2021, month := 1, day := 14 } ventureWork).1 =
      "earlier-foreign-investment" ∧
    (cell.fire { year := 2021, month := 1, day := 14 } quotaWorker).1 = "simplified-regime" := by
  and_intros <;> rfl

/-- The budget law cited changes on 1 January 2022. -/
theorem first_day_of_2022 :
    (cell.standard { year := 2021, month := 12, day := 31 }).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2021, term2021, salesTax, servicesTax, salesBase, servicesBase] ∧
    (cell.standard { year := 2022, month := 1, day := 1 }).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2022, term2022, salesTax, servicesTax, salesBase, servicesBase] := by
  and_intros <;> rfl

/-- The budget law cited changes on 1 January 2023. -/
theorem first_day_of_2023 :
    (cell.standard { year := 2022, month := 12, day := 31 }).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2022, term2022, salesTax, servicesTax, salesBase, servicesBase] ∧
    (cell.standard { year := 2023, month := 1, day := 1 }).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2023, term2023, salesTax, servicesTax, salesBase, servicesBase] := by
  and_intros <;> rfl

/-- The budget law cited changes on 1 January 2024. -/
theorem first_day_of_2024 :
    (cell.standard { year := 2023, month := 12, day := 31 }).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2023, term2023, salesTax, servicesTax, salesBase, servicesBase] ∧
    (cell.standard { year := 2024, month := 1, day := 1 }).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2024, term2024, salesTax, servicesTax, salesBase, servicesBase] := by
  and_intros <;> rfl

/-- Retail in convertible pesos on the first day of 2014. -/
theorem first_day_of_2014 :
    (cell.fire { year := 2013, month := 12, day := 31 } convertibleShop).1 =
      "not-applied-in-the-year" ∧
    (cell.fire { year := 2014, month := 1, day := 1 } convertibleShop).1 =
      "convertible-pesos-other-seller" := by
  and_intros <;> rfl

/-- Wholesale on the first day of 2015. -/
theorem first_day_of_2015 :
    (cell.fire { year := 2014, month := 12, day := 31 } bulk).1 =
      "not-applied-in-the-year" ∧
    (cell.fire { year := 2015, month := 1, day := 1 } bulkDirect).1 = "wholesale" := by
  and_intros <;> rfl

/-- Wholesale that does not go at once to final consumption, on the first day of 2016. -/
theorem first_day_of_2016 :
    (cell.fire { year := 2015, month := 12, day := 31 } bulk).2.value? = none ∧
    (cell.fire { year := 2015, month := 12, day := 31 } bulk).1 = "wholesale-other-sale" ∧
    isPartial (cell.fire { year := 2015, month := 12, day := 31 } bulk).2 = false ∧
    isPartial (cell.fire { year := 2016, month := 1, day := 1 } bulk).2 = false ∧
    (cell.fire { year := 2016, month := 1, day := 1 } bulk).1 = "wholesale-other-sale" := by
  and_intros <;> rfl

/-- Catering by the commerce and catering groups on the first day of 2017. -/
theorem first_day_of_2017 :
    (cell.fire { year := 2016, month := 12, day := 31 } groupCatering).1 =
      "rate-in-ley-113" ∧
    (cell.fire { year := 2017, month := 1, day := 1 } groupCatering).1 =
      "catering-of-commerce-groups" := by
  and_intros <;> rfl

/-- The budget law cited changes on 1 January 2025 and on 1 January 2026. -/
theorem first_and_last_day_of_2025 :
    (cell.standard { year := 2024, month := 12, day := 31 }).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2024, term2024, salesTax, servicesTax, salesBase, servicesBase] ∧
    (cell.standard { year := 2025, month := 1, day := 1 }).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2025, term2025, salesTax, servicesTax, salesBase, servicesBase] ∧
    (cell.standard { year := 2025, month := 12, day := 31 }).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2025, term2025, salesTax, servicesTax, salesBase, servicesBase] ∧
    (cell.standard { year := 2026, month := 1, day := 1 }).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2026, term2026, salesTax, servicesTax, salesBase, servicesBase] := by
  and_intros <;> rfl

/-- Ley 181/2025 ends on 31 December 2026. -/
theorem last_day_of_2026 :
    (cell.standard { year := 2026, month := 12, day := 31 }).1 = "general-rate" ∧
    (cell.standard { year := 2027, month := 1, day := 1 }).1 = "year-without-budget-law" := by
  and_intros <;> rfl

/-- The simplified regime: one quota, and no rate, until 17 September 2024. -/
theorem simplified_regime :
    (cell.fire june2013 quotaWorker).1 = "simplified-regime" ∧
    (cell.fire june2013 quotaWorker).2 =
      .undetermined [quotaForm] ∧
    (cell.fire june2019 quotaWorker).1 = "simplified-regime" ∧
    (cell.fire june2019 quotaWorker).2 =
      .undetermined [quotaForm] ∧
    (cell.fire june2021 quotaWorker).1 = "simplified-regime" ∧
    (cell.fire june2021 quotaWorker).2 =
      .undetermined [quotaForm] ∧
    (cell.fire november2021 quotaWorker).1 = "simplified-regime" ∧
    (cell.fire november2021 quotaWorker).2 =
      .undetermined [quotaForm2021] ∧
    (cell.fire june2022 quotaWorker).1 = "simplified-regime" ∧
    (cell.fire june2022 quotaWorker).2 =
      .undetermined [quotaForm2021] ∧
    (cell.fire june2023 quotaWorker).1 = "simplified-regime" ∧
    (cell.fire june2023 quotaWorker).2 =
      .undetermined [quotaForm2021] ∧
    (cell.fire june2024 quotaWorker).1 = "simplified-regime" ∧
    (cell.fire june2024 quotaWorker).2 =
      .undetermined [quotaForm2021] := by
  and_intros <;> rfl

/-- Article 60 changes its words on 18 September 2021. -/
theorem new_words_of_the_quota :
    (cell.fire { year := 2021, month := 9, day := 17 } quotaWorker).2 =
      .undetermined [quotaForm] ∧
    (cell.fire { year := 2021, month := 9, day := 18 } quotaWorker).2 =
      .undetermined [quotaForm2021] := by
  and_intros <;> rfl

/-- From 18 September 2024 the self-employed have no simplified regime. -/
theorem end_of_the_quota :
    (cell.fire { year := 2024, month := 9, day := 17 } quotaWorker).1 = "simplified-regime" ∧
    (cell.fire { year := 2024, month := 9, day := 18 } quotaWorker).1 = "general-rate" ∧
    (cell.fire { year := 2024, month := 9, day := 18 } quotaWorker).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2025 quotaWorker).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- In 2013 the tax is not applied to wholesale, or to retail in convertible pesos by entities. -/
theorem not_applied_in_2013 :
    (cell.fire june2013 bulk).1 = "not-applied-in-the-year" ∧
    (cell.fire june2013 personBulk).1 = "not-applied-in-the-year" ∧
    (cell.fire june2013 convertibleShop).1 = "not-applied-in-the-year" ∧
    (cell.fire june2013 convertibleService).1 = "rate-in-ley-113" ∧
    (cell.fire june2013 personConvertible).1 = "rate-in-ley-113" := by
  and_intros <;> rfl

/-- In 2014 the tax is not applied to wholesale. -/
theorem not_applied_in_2014 :
    (cell.fire june2014 bulk).1 = "not-applied-in-the-year" ∧
    (cell.fire june2014 bulkDirect).1 = "not-applied-in-the-year" ∧
    (cell.fire june2014 personBulk).1 = "not-applied-in-the-year" := by
  and_intros <;> rfl

/-- Until 2014, two rules speak to wholesale by cooperatives outside agriculture, and in 2013 to
their retail in convertible pesos. -/
theorem cooperatives_with_two_rules :
    (cell.fire june2013 coopBulk).1 = "cooperative-two-rules" ∧
    (cell.fire june2013 coopBulk).2 =
      .undetermined [coopTwo2013] ∧
    (cell.fire june2013 coopConvertible).1 = "cooperative-two-rules" ∧
    (cell.fire june2014 coopBulk).1 = "cooperative-two-rules" ∧
    (cell.fire june2014 coopBulk).2 =
      .undetermined [coopTwo2014] := by
  and_intros <;> rfl

/-- Cooperatives outside agriculture in 2013: 10 per cent. -/
theorem cooperatives_in_2013 :
    (cell.fire june2013 coopShop).1 = "cooperative" ∧
    (cell.fire june2013 coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2013 coopWork).1 = "no-rate-in-the-text" ∧
    (cell.fire june2013 coopCatering).1 = "rate-in-ley-113" := by
  and_intros <;> rfl

/-- Cooperatives outside agriculture in 2014: 10 per cent. -/
theorem cooperatives_in_2014 :
    (cell.fire june2014 coopShop).1 = "cooperative" ∧
    (cell.fire june2014 coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2014 coopWork).1 = "cooperative" ∧
    (cell.fire june2014 coopConvertible).1 = "cooperative" := by
  and_intros <;> rfl

/-- Cooperatives outside agriculture in 2015: 10 per cent. -/
theorem cooperatives_in_2015 :
    (cell.fire june2015 coopShop).1 = "cooperative" ∧
    (cell.fire june2015 coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2015 coopWork).1 = "cooperative" ∧
    (cell.fire june2015 coopConvertible).1 = "cooperative" ∧
    (cell.fire june2015 coopBulk).1 = "cooperative" ∧
    (cell.fire june2015 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- Cooperatives outside agriculture in 2016: 10 per cent. -/
theorem cooperatives_in_2016 :
    (cell.fire june2016 coopShop).1 = "cooperative" ∧
    (cell.fire june2016 coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2016 coopWork).1 = "cooperative" ∧
    (cell.fire june2016 coopConvertible).1 = "cooperative" ∧
    (cell.fire june2016 coopBulk).1 = "cooperative" ∧
    (cell.fire june2016 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- Cooperatives outside agriculture in 2017: 10 per cent. -/
theorem cooperatives_in_2017 :
    (cell.fire june2017 coopShop).1 = "cooperative" ∧
    (cell.fire june2017 coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2017 coopWork).1 = "cooperative" ∧
    (cell.fire june2017 coopConvertible).1 = "cooperative" ∧
    (cell.fire june2017 coopBulk).1 = "cooperative" ∧
    (cell.fire june2017 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- Cooperatives outside agriculture in 2018: 10 per cent. -/
theorem cooperatives_in_2018 :
    (cell.fire june2018 coopShop).1 = "cooperative" ∧
    (cell.fire june2018 coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2018 coopWork).1 = "cooperative" ∧
    (cell.fire june2018 coopConvertible).1 = "cooperative" ∧
    (cell.fire june2018 coopBulk).1 = "cooperative" ∧
    (cell.fire june2018 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- Cooperatives outside agriculture in 2019: 10 per cent. -/
theorem cooperatives_in_2019 :
    (cell.fire june2019 coopShop).1 = "cooperative" ∧
    (cell.fire june2019 coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2019 coopWork).1 = "cooperative" ∧
    (cell.fire june2019 coopConvertible).1 = "cooperative" ∧
    (cell.fire june2019 coopBulk).1 = "cooperative" ∧
    (cell.fire june2019 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- Cooperatives outside agriculture in 2020: 10 per cent. -/
theorem cooperatives_in_2020 :
    (cell.fire june2020 coopShop).1 = "cooperative" ∧
    (cell.fire june2020 coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2020 coopWork).1 = "cooperative" ∧
    (cell.fire june2020 coopConvertible).1 = "cooperative" ∧
    (cell.fire june2020 coopBulk).1 = "cooperative" ∧
    (cell.fire june2020 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- Convertible pesos in 2014: 10 per cent for the companies of four bodies, and an open point for
the other entities. -/
theorem convertible_pesos_in_2014 :
    (cell.fire june2014 tourismShop).1 = "convertible-pesos" ∧
    (cell.fire june2014 tourismShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2014 tourismCatering).1 = "convertible-pesos" ∧
    (cell.fire june2014 convertibleShop).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2014 convertibleService).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2014 convertibleShop).2 =
      .undetermined [otherSeller2014] ∧
    (cell.fire june2014 attendedShop).1 = "convertible-pesos-other-seller" := by
  and_intros <;> rfl

/-- Convertible pesos in 2015: 10 per cent for the companies of four bodies, and an open point for
the other entities. -/
theorem convertible_pesos_in_2015 :
    (cell.fire june2015 tourismShop).1 = "convertible-pesos" ∧
    (cell.fire june2015 tourismShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2015 tourismCatering).1 = "convertible-pesos" ∧
    (cell.fire june2015 convertibleShop).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2015 convertibleService).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2015 convertibleShop).2 =
      .undetermined [otherSeller2015] ∧
    (cell.fire june2015 attendedShop).1 = "convertible-pesos" := by
  and_intros <;> rfl

/-- Convertible pesos in 2016: 10 per cent for the companies of four bodies, and an open point for
the other entities. -/
theorem convertible_pesos_in_2016 :
    (cell.fire june2016 tourismShop).1 = "convertible-pesos" ∧
    (cell.fire june2016 tourismShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2016 tourismCatering).1 = "convertible-pesos" ∧
    (cell.fire june2016 convertibleShop).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2016 convertibleService).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2016 convertibleShop).2 =
      .undetermined [otherSeller2016] ∧
    (cell.fire june2016 attendedShop).1 = "convertible-pesos" := by
  and_intros <;> rfl

/-- Convertible pesos in 2017: 10 per cent for the companies of four bodies, and an open point for
the other entities. -/
theorem convertible_pesos_in_2017 :
    (cell.fire june2017 tourismShop).1 = "convertible-pesos" ∧
    (cell.fire june2017 tourismShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2017 tourismCatering).1 = "convertible-pesos" ∧
    (cell.fire june2017 convertibleShop).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2017 convertibleService).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2017 convertibleShop).2 =
      .undetermined [otherSeller2017] ∧
    (cell.fire june2017 attendedShop).1 = "convertible-pesos" := by
  and_intros <;> rfl

/-- Convertible pesos in 2018: 10 per cent for the companies of four bodies, and an open point for
the other entities. -/
theorem convertible_pesos_in_2018 :
    (cell.fire june2018 tourismShop).1 = "convertible-pesos" ∧
    (cell.fire june2018 tourismShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2018 tourismCatering).1 = "convertible-pesos" ∧
    (cell.fire june2018 convertibleShop).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2018 convertibleService).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2018 convertibleShop).2 =
      .undetermined [otherSeller2018] ∧
    (cell.fire june2018 attendedShop).1 = "convertible-pesos" := by
  and_intros <;> rfl

/-- Convertible pesos in 2019: 10 per cent for the companies of four bodies, and an open point for
the other entities. -/
theorem convertible_pesos_in_2019 :
    (cell.fire june2019 tourismShop).1 = "convertible-pesos" ∧
    (cell.fire june2019 tourismShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2019 tourismCatering).1 = "convertible-pesos" ∧
    (cell.fire june2019 convertibleShop).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2019 convertibleService).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2019 convertibleShop).2 =
      .undetermined [otherSeller2019] ∧
    (cell.fire june2019 attendedShop).1 = "convertible-pesos" := by
  and_intros <;> rfl

/-- Convertible pesos in 2020: 10 per cent for the companies of four bodies, and an open point for
the other entities. -/
theorem convertible_pesos_in_2020 :
    (cell.fire june2020 tourismShop).1 = "convertible-pesos" ∧
    (cell.fire june2020 tourismShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2020 tourismCatering).1 = "convertible-pesos" ∧
    (cell.fire june2020 convertibleShop).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2020 convertibleService).1 = "convertible-pesos-other-seller" ∧
    (cell.fire june2020 convertibleShop).2 =
      .undetermined [otherSeller2020] ∧
    (cell.fire june2020 attendedShop).1 = "convertible-pesos" := by
  and_intros <;> rfl

/-- Wholesale in 2015: 2 per cent where a legal person sells for immediate final consumption, and no
tax on its other wholesale. -/
theorem wholesale_in_2015 :
    (cell.fire june2015 bulkDirect).1 = "wholesale" ∧
    (cell.fire june2015 bulkDirect).2.value? =
      some { rate := { num := 2, den := 100 } } ∧
    (cell.fire { year := 2015, month := 1, day := 1 } bulk).1 = "wholesale-other-sale" ∧
    (cell.fire june2015 bulk).1 = "wholesale-other-sale" ∧
    (cell.fire june2015 assocBulk).1 = "wholesale-other-sale" ∧
    (cell.fire june2015 bulk).2 =
      .notApplicable "Resolución 345/2015 applies the tax on wholesale in 2015 only where the \
        goods go at once to final consumption, and says that other legal persons do not pay it."
        [bulkFree2015, bulkScope2015, since2015] ∧
    (cell.fire june2015 personBulk).1 = "no-rate-in-the-text" := by
  and_intros <;> rfl

/-- Wholesale in 2016: 2 per cent where a company sells for immediate final consumption. -/
theorem wholesale_in_2016 :
    (cell.fire june2016 bulkDirect).1 = "wholesale" ∧
    (cell.fire june2016 bulkDirect).2.value? =
      some { rate := { num := 2, den := 100 } } ∧
    (cell.fire june2016 bulk).1 = "wholesale-other-sale" ∧
    (cell.fire june2016 assocBulk).1 = "wholesale-other-sale" ∧
    (cell.fire june2016 bulk).2 =
      .undetermined [otherBulk2016] ∧
    (cell.fire june2016 personBulk).1 = "no-rate-in-the-text" := by
  and_intros <;> rfl

/-- Wholesale in 2017: 2 per cent where a company sells for immediate final consumption. -/
theorem wholesale_in_2017 :
    (cell.fire june2017 bulkDirect).1 = "wholesale" ∧
    (cell.fire june2017 bulkDirect).2.value? =
      some { rate := { num := 2, den := 100 } } ∧
    (cell.fire june2017 bulk).1 = "wholesale-other-sale" ∧
    (cell.fire june2017 assocBulk).1 = "wholesale-other-sale" ∧
    (cell.fire june2017 bulk).2 =
      .undetermined [otherBulk2017] ∧
    (cell.fire june2017 personBulk).1 = "no-rate-in-the-text" := by
  and_intros <;> rfl

/-- Wholesale in 2018: 2 per cent where a company sells for immediate final consumption. -/
theorem wholesale_in_2018 :
    (cell.fire june2018 bulkDirect).1 = "wholesale" ∧
    (cell.fire june2018 bulkDirect).2.value? =
      some { rate := { num := 2, den := 100 } } ∧
    (cell.fire june2018 bulk).1 = "wholesale-other-sale" ∧
    (cell.fire june2018 assocBulk).1 = "wholesale-other-sale" ∧
    (cell.fire june2018 bulk).2 =
      .undetermined [otherBulk2018] ∧
    (cell.fire june2018 personBulk).1 = "no-rate-in-the-text" := by
  and_intros <;> rfl

/-- Wholesale in 2019: 2 per cent where a company sells for immediate final consumption. -/
theorem wholesale_in_2019 :
    (cell.fire june2019 bulkDirect).1 = "wholesale" ∧
    (cell.fire june2019 bulkDirect).2.value? =
      some { rate := { num := 2, den := 100 } } ∧
    (cell.fire june2019 bulk).1 = "wholesale-other-sale" ∧
    (cell.fire june2019 assocBulk).1 = "wholesale-other-sale" ∧
    (cell.fire june2019 bulk).2 =
      .undetermined [otherBulk2019] ∧
    (cell.fire june2019 personBulk).1 = "no-rate-in-the-text" := by
  and_intros <;> rfl

/-- Wholesale in 2020: 2 per cent where a company sells for immediate final consumption. -/
theorem wholesale_in_2020 :
    (cell.fire june2020 bulkDirect).1 = "wholesale" ∧
    (cell.fire june2020 bulkDirect).2.value? =
      some { rate := { num := 2, den := 100 } } ∧
    (cell.fire june2020 bulk).1 = "wholesale-other-sale" ∧
    (cell.fire june2020 assocBulk).1 = "wholesale-other-sale" ∧
    (cell.fire june2020 bulk).2 =
      .undetermined [otherBulk2020] ∧
    (cell.fire june2020 personBulk).1 = "no-rate-in-the-text" := by
  and_intros <;> rfl

/-- The 10 per cent of Ley 113/2012 in 2013. -/
theorem rates_of_ley_113_in_2013 :
    (cell.fire june2013 personConvertible).1 = "rate-in-ley-113" ∧
    (cell.fire june2013 personConvertible).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2013 personShop).1 = "rate-in-ley-113" ∧
    (cell.fire june2013 personShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2013 personWork).1 = "rate-in-ley-113" ∧
    (cell.fire june2013 catering).1 = "rate-in-ley-113" ∧
    (cell.fire june2013 catering).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2013 groupCatering).1 = "rate-in-ley-113" := by
  and_intros <;> rfl

/-- The 10 per cent of Ley 113/2012 in 2014. -/
theorem rates_of_ley_113_in_2014 :
    (cell.fire june2014 personConvertible).1 = "rate-in-ley-113" ∧
    (cell.fire june2014 personConvertible).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2014 personShop).1 = "rate-in-ley-113" ∧
    (cell.fire june2014 personShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2014 personWork).1 = "rate-in-ley-113" ∧
    (cell.fire june2014 catering).1 = "rate-in-ley-113" ∧
    (cell.fire june2014 catering).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2014 groupCatering).1 = "rate-in-ley-113" := by
  and_intros <;> rfl

/-- The 10 per cent of Ley 113/2012 in 2015, which the minister may change for retail in Cuban
pesos. -/
theorem rates_of_ley_113_in_2015 :
    (cell.fire june2015 personConvertible).1 = "rate-in-ley-113" ∧
    (cell.fire june2015 personConvertible).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2015 personShop).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2015 personShop).2 =
      .undetermined [overTen] ∧
    (cell.fire june2015 personWork).1 = "rate-in-ley-113" ∧
    (cell.fire june2015 catering).1 = "rate-in-ley-113" ∧
    (cell.fire june2015 catering).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2015 groupCatering).1 = "rate-in-ley-113" := by
  and_intros <;> rfl

/-- The 10 per cent of Ley 113/2012 in 2016, which the minister may change for retail in Cuban
pesos. -/
theorem rates_of_ley_113_in_2016 :
    (cell.fire june2016 personConvertible).1 = "rate-in-ley-113" ∧
    (cell.fire june2016 personConvertible).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2016 personShop).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2016 personShop).2 =
      .undetermined [overTen] ∧
    (cell.fire june2016 personWork).1 = "rate-in-ley-113" ∧
    (cell.fire june2016 catering).1 = "rate-in-ley-113" ∧
    (cell.fire june2016 catering).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2016 groupCatering).1 = "rate-in-ley-113" := by
  and_intros <;> rfl

/-- The 10 per cent of Ley 113/2012 in 2017, which the minister may change for sales and services in
Cuban pesos. -/
theorem rates_of_ley_113_in_2017 :
    (cell.fire june2017 personConvertible).1 = "rate-in-ley-113" ∧
    (cell.fire june2017 personConvertible).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2017 personShop).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2017 personShop).2 =
      .undetermined [overTen] ∧
    (cell.fire june2017 personWork).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2017 catering).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2017 groupCatering).1 = "catering-of-commerce-groups" ∧
    (cell.fire june2017 groupCatering).2.value? =
      some { rate := { num := 25, den := 100 } } ∧
    (cell.fire june2017 groupConvertible).1 = "catering-of-commerce-groups" ∧
    (cell.fire june2017 groupShop).1 = "rate-of-the-minister" := by
  and_intros <;> rfl

/-- The 10 per cent of Ley 113/2012 in 2018, which the minister may change for sales and services in
Cuban pesos. -/
theorem rates_of_ley_113_in_2018 :
    (cell.fire june2018 personConvertible).1 = "rate-in-ley-113" ∧
    (cell.fire june2018 personConvertible).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2018 personShop).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2018 personShop).2 =
      .undetermined [overTen] ∧
    (cell.fire june2018 personWork).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2018 catering).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2018 groupCatering).1 = "catering-of-commerce-groups" ∧
    (cell.fire june2018 groupCatering).2.value? =
      some { rate := { num := 25, den := 100 } } ∧
    (cell.fire june2018 groupConvertible).1 = "catering-of-commerce-groups" ∧
    (cell.fire june2018 groupShop).1 = "rate-of-the-minister" := by
  and_intros <;> rfl

/-- The 10 per cent of Ley 113/2012 in 2019, which the minister may change for sales and services in
Cuban pesos. -/
theorem rates_of_ley_113_in_2019 :
    (cell.fire june2019 personConvertible).1 = "rate-in-ley-113" ∧
    (cell.fire june2019 personConvertible).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2019 personShop).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2019 personShop).2 =
      .undetermined [overTen] ∧
    (cell.fire june2019 personWork).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2019 catering).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2019 groupCatering).1 = "catering-of-commerce-groups" ∧
    (cell.fire june2019 groupCatering).2.value? =
      some { rate := { num := 25, den := 100 } } ∧
    (cell.fire june2019 groupConvertible).1 = "catering-of-commerce-groups" ∧
    (cell.fire june2019 groupShop).1 = "rate-of-the-minister" := by
  and_intros <;> rfl

/-- The 10 per cent of Ley 113/2012 in 2020, which the minister may change for sales and services in
Cuban pesos. -/
theorem rates_of_ley_113_in_2020 :
    (cell.fire june2020 personConvertible).1 = "rate-in-ley-113" ∧
    (cell.fire june2020 personConvertible).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2020 personShop).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2020 personShop).2 =
      .undetermined [overTen] ∧
    (cell.fire june2020 personWork).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2020 catering).1 = "rate-in-ley-113-or-of-the-minister" ∧
    (cell.fire june2020 groupCatering).1 = "catering-of-commerce-groups" ∧
    (cell.fire june2020 groupCatering).2.value? =
      some { rate := { num := 25, den := 100 } } ∧
    (cell.fire june2020 groupConvertible).1 = "catering-of-commerce-groups" ∧
    (cell.fire june2020 groupShop).1 = "rate-of-the-minister" := by
  and_intros <;> rfl

/-- In 2013 no text gives these sales a rate. -/
theorem sales_with_no_rate_in_2013 :
    (cell.fire june2013 convertibleBulk).1 = "no-rate-in-the-text" ∧
    (cell.fire june2013 foreignShop).1 = "no-rate-in-the-text" ∧
    (cell.fire june2013 foreignService).1 = "no-rate-in-the-text" ∧
    (cell.fire june2013 foreignShop).2 =
      .undetermined [unrated, unratedRules] := by
  and_intros <;> rfl

/-- In 2014 no text gives these sales a rate. -/
theorem sales_with_no_rate_in_2014 :
    (cell.fire june2014 convertibleBulk).1 = "no-rate-in-the-text" ∧
    (cell.fire june2014 foreignShop).1 = "no-rate-in-the-text" ∧
    (cell.fire june2014 foreignService).1 = "no-rate-in-the-text" ∧
    (cell.fire june2014 foreignShop).2 =
      .undetermined [unrated, unratedRules] := by
  and_intros <;> rfl

/-- In 2015 no text gives these sales a rate. -/
theorem sales_with_no_rate_in_2015 :
    (cell.fire june2015 convertibleBulk).1 = "no-rate-in-the-text" ∧
    (cell.fire june2015 foreignShop).1 = "no-rate-in-the-text" ∧
    (cell.fire june2015 foreignService).1 = "no-rate-in-the-text" ∧
    (cell.fire june2015 foreignShop).2 =
      .undetermined [unrated, unratedRules] := by
  and_intros <;> rfl

/-- In 2016 no text gives these sales a rate. -/
theorem sales_with_no_rate_in_2016 :
    (cell.fire june2016 convertibleBulk).1 = "no-rate-in-the-text" ∧
    (cell.fire june2016 foreignShop).1 = "no-rate-in-the-text" ∧
    (cell.fire june2016 foreignService).1 = "no-rate-in-the-text" ∧
    (cell.fire june2016 foreignShop).2 =
      .undetermined [unrated, unratedRules] := by
  and_intros <;> rfl

/-- In 2017 no text gives these sales a rate. -/
theorem sales_with_no_rate_in_2017 :
    (cell.fire june2017 convertibleBulk).1 = "no-rate-in-the-text" ∧
    (cell.fire june2017 foreignShop).1 = "no-rate-in-the-text" ∧
    (cell.fire june2017 foreignService).1 = "no-rate-in-the-text" ∧
    (cell.fire june2017 foreignShop).2 =
      .undetermined [unrated, unratedRules] := by
  and_intros <;> rfl

/-- In 2018 no text gives these sales a rate. -/
theorem sales_with_no_rate_in_2018 :
    (cell.fire june2018 convertibleBulk).1 = "no-rate-in-the-text" ∧
    (cell.fire june2018 foreignShop).1 = "no-rate-in-the-text" ∧
    (cell.fire june2018 foreignService).1 = "no-rate-in-the-text" ∧
    (cell.fire june2018 foreignShop).2 =
      .undetermined [unrated, unratedRules] := by
  and_intros <;> rfl

/-- In 2019 no text gives these sales a rate. -/
theorem sales_with_no_rate_in_2019 :
    (cell.fire june2019 convertibleBulk).1 = "no-rate-in-the-text" ∧
    (cell.fire june2019 foreignShop).1 = "no-rate-in-the-text" ∧
    (cell.fire june2019 foreignService).1 = "no-rate-in-the-text" ∧
    (cell.fire june2019 foreignShop).2 =
      .undetermined [unrated, unratedRules] := by
  and_intros <;> rfl

/-- In 2020 no text gives these sales a rate. -/
theorem sales_with_no_rate_in_2020 :
    (cell.fire june2020 convertibleBulk).1 = "no-rate-in-the-text" ∧
    (cell.fire june2020 foreignShop).1 = "no-rate-in-the-text" ∧
    (cell.fire june2020 foreignService).1 = "no-rate-in-the-text" ∧
    (cell.fire june2020 foreignShop).2 =
      .undetermined [unrated, unratedRules] := by
  and_intros <;> rfl

/-- From 1 January 2017 the budget law sends services in Cuban pesos to the minister. -/
theorem services_in_pesos_from_2017 :
    (cell.fire { year := 2016, month := 12, day := 31 } service).1 =
      "no-rate-in-the-text" ∧
    (cell.fire { year := 2017, month := 1, day := 1 } service).1 = "rate-of-the-minister" := by
  and_intros <;> rfl

/-- From 1 January 2015 the 10 per cent reaches the companies that the four bodies attend to. -/
theorem companies_attended_to_from_2015 :
    (cell.fire { year := 2014, month := 12, day := 31 } attendedShop).1 =
      "convertible-pesos-other-seller" ∧
    (cell.fire { year := 2015, month := 1, day := 1 } attendedShop).1 =
      "convertible-pesos" := by
  and_intros <;> rfl

/-- On a day of 2021, these sellers and sales have the same 10 per cent. -/
theorem ten_per_cent_for_the_others_in_june2021 :
    (cell.fire june2021 service).1 = "general-rate" ∧
    (cell.fire june2021 catering).1 = "general-rate" ∧
    (cell.fire june2021 personShop).1 = "general-rate" ∧
    (cell.fire june2021 personWork).1 = "general-rate" ∧
    (cell.fire june2021 personBulk).1 = "general-rate" ∧
    (cell.fire june2021 assocShop).1 = "general-rate" ∧
    (cell.fire june2021 coopBulk).1 = "general-rate" ∧
    (cell.fire june2021 smallShop).1 = "general-rate" ∧
    (cell.fire june2021 foreignShop).1 = "general-rate" ∧
    (cell.fire june2021 foreignProject).1 = "general-rate" ∧
    (cell.fire june2021 service).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2021 personShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2021 assocShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2021 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- On a day of 2021, wholesale by legal persons whose whole sales are not taxed. -/
theorem not_to_the_population_in_june2021 :
    (cell.fire june2021 bulk).1 = "not-to-the-population" ∧
    (cell.fire june2021 bulkDirect).1 = "not-to-the-population" ∧
    (cell.fire june2021 bulkForeign).1 = "not-to-the-population" ∧
    (cell.fire june2021 assocBulk).1 = "not-to-the-population" ∧
    (cell.fire june2021 projectBulk).1 = "not-to-the-population" ∧
    (cell.fire june2021 serviceBulk).1 = "not-to-the-population" ∧
    (cell.fire june2021 smallBulk).1 = "not-to-the-population" ∧
    (cell.fire june2021 bulk).2 =
      .undetermined [beyondPublic, beyondRules] := by
  and_intros <;> rfl

/-- On a day of 2021, these sellers and sales have the same 10 per cent. -/
theorem ten_per_cent_for_the_others_in_november2021 :
    (cell.fire november2021 service).1 = "general-rate" ∧
    (cell.fire november2021 catering).1 = "general-rate" ∧
    (cell.fire november2021 personShop).1 = "general-rate" ∧
    (cell.fire november2021 personWork).1 = "general-rate" ∧
    (cell.fire november2021 personBulk).1 = "general-rate" ∧
    (cell.fire november2021 assocShop).1 = "general-rate" ∧
    (cell.fire november2021 coopBulk).1 = "general-rate" ∧
    (cell.fire november2021 smallShop).1 = "general-rate" ∧
    (cell.fire november2021 foreignShop).1 = "general-rate" ∧
    (cell.fire november2021 foreignProject).1 = "general-rate" ∧
    (cell.fire november2021 service).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire november2021 personShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire november2021 assocShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire november2021 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- On a day of 2021, wholesale by legal persons whose whole sales are not taxed. -/
theorem not_to_the_population_in_november2021 :
    (cell.fire november2021 bulk).1 = "not-to-the-population" ∧
    (cell.fire november2021 bulkDirect).1 = "not-to-the-population" ∧
    (cell.fire november2021 bulkForeign).1 = "not-to-the-population" ∧
    (cell.fire november2021 assocBulk).1 = "not-to-the-population" ∧
    (cell.fire november2021 projectBulk).1 = "not-to-the-population" ∧
    (cell.fire november2021 serviceBulk).1 = "not-to-the-population" ∧
    (cell.fire november2021 bulk).2 =
      .undetermined [beyondPublic, beyondRules] := by
  and_intros <;> rfl

/-- On a day of 2022, these sellers and sales have the same 10 per cent. -/
theorem ten_per_cent_for_the_others_in_june2022 :
    (cell.fire june2022 service).1 = "general-rate" ∧
    (cell.fire june2022 catering).1 = "general-rate" ∧
    (cell.fire june2022 personShop).1 = "general-rate" ∧
    (cell.fire june2022 personWork).1 = "general-rate" ∧
    (cell.fire june2022 personBulk).1 = "general-rate" ∧
    (cell.fire june2022 assocShop).1 = "general-rate" ∧
    (cell.fire june2022 coopBulk).1 = "general-rate" ∧
    (cell.fire june2022 smallShop).1 = "general-rate" ∧
    (cell.fire june2022 foreignShop).1 = "general-rate" ∧
    (cell.fire june2022 foreignProject).1 = "general-rate" ∧
    (cell.fire june2022 service).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2022 personShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2022 assocShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2022 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- On a day of 2022, wholesale by legal persons whose whole sales are not taxed. -/
theorem not_to_the_population_in_june2022 :
    (cell.fire june2022 bulk).1 = "not-to-the-population" ∧
    (cell.fire june2022 bulkDirect).1 = "not-to-the-population" ∧
    (cell.fire june2022 bulkForeign).1 = "not-to-the-population" ∧
    (cell.fire june2022 assocBulk).1 = "not-to-the-population" ∧
    (cell.fire june2022 projectBulk).1 = "not-to-the-population" ∧
    (cell.fire june2022 serviceBulk).1 = "not-to-the-population" ∧
    (cell.fire june2022 bulk).2 =
      .undetermined [beyondPublic, beyondRules] := by
  and_intros <;> rfl

/-- On a day of 2023, these sellers and sales have the same 10 per cent. -/
theorem ten_per_cent_for_the_others_in_june2023 :
    (cell.fire june2023 service).1 = "general-rate" ∧
    (cell.fire june2023 catering).1 = "general-rate" ∧
    (cell.fire june2023 personShop).1 = "general-rate" ∧
    (cell.fire june2023 personWork).1 = "general-rate" ∧
    (cell.fire june2023 personBulk).1 = "general-rate" ∧
    (cell.fire june2023 assocShop).1 = "general-rate" ∧
    (cell.fire june2023 coopBulk).1 = "general-rate" ∧
    (cell.fire june2023 smallShop).1 = "general-rate" ∧
    (cell.fire june2023 foreignShop).1 = "general-rate" ∧
    (cell.fire june2023 foreignProject).1 = "general-rate" ∧
    (cell.fire june2023 smallBulk).1 = "general-rate" ∧
    (cell.fire june2023 service).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2023 personShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2023 assocShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2023 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- On a day of 2023, wholesale by legal persons whose whole sales are not taxed. -/
theorem not_to_the_population_in_june2023 :
    (cell.fire june2023 bulk).1 = "not-to-the-population" ∧
    (cell.fire june2023 bulkDirect).1 = "not-to-the-population" ∧
    (cell.fire june2023 bulkForeign).1 = "not-to-the-population" ∧
    (cell.fire june2023 assocBulk).1 = "not-to-the-population" ∧
    (cell.fire june2023 projectBulk).1 = "not-to-the-population" ∧
    (cell.fire june2023 serviceBulk).1 = "not-to-the-population" ∧
    (cell.fire june2023 bulk).2 =
      .undetermined [beyondPublic, beyondRules] := by
  and_intros <;> rfl

/-- In 2022 the budget law leaves the rate of sales through digital channels to the minister. -/
theorem digital_channels_in_2022 :
    (cell.fire june2022 digitalShop).1 = "digital-channels" ∧
    (cell.fire june2022 digitalShop).2 =
      .delegated (.body .minister) [digitalRate2022, digital2022] ∧
    (cell.fire june2022 digitalCoop).1 = "digital-channels" := by
  and_intros <;> rfl

/-- In 2023 the budget law leaves the rate of sales through digital channels to the minister. -/
theorem digital_channels_in_2023 :
    (cell.fire june2023 digitalShop).1 = "digital-channels" ∧
    (cell.fire june2023 digitalShop).2 =
      .delegated (.body .minister) [digitalRate2023, digital2023] ∧
    (cell.fire june2023 digitalCoop).1 = "digital-channels" := by
  and_intros <;> rfl

/-- In the years around them no article sets digital channels apart. -/
theorem digital_channels_in_other_years :
    (cell.fire { year := 2021, month := 12, day := 31 } digitalShop).1 = "general-rate" ∧
    (cell.fire { year := 2024, month := 1, day := 1 } digitalShop).1 = "general-rate" := by
  and_intros <;> rfl

/-- Ley 113/2012 itself gives 10 per cent to natural persons and to services to the population,
which waits for the budget law. -/
theorem ten_per_cent_of_ley_113_in_2027 :
    (cell.fire june2027 personShop).1 = "rate-in-ley-113" ∧
    (cell.fire june2027 personWork).1 = "rate-in-ley-113" ∧
    (cell.fire june2027 service).1 = "rate-in-ley-113" ∧
    (cell.fire june2027 catering).1 = "rate-in-ley-113" ∧
    (cell.fire june2027 service).2 =
      .undetermined [budgets2027] ∧
    (cell.fire june2027 serviceBulk).1 = "year-without-budget-law" ∧
    (cell.fire june2027 personBulk).1 = "year-without-budget-law" ∧
    (cell.fire june2027 assocShop).1 = "year-without-budget-law" := by
  and_intros <;> rfl

/-- Until 17 September 2024, these sellers and sales have the same 10 per cent. -/
theorem ten_per_cent_for_the_others_in_early_2024 :
    (cell.fire june2024 service).1 = "general-rate" ∧
    (cell.fire june2024 groupCatering).1 = "general-rate" ∧
    (cell.fire june2024 catering).1 = "general-rate" ∧
    (cell.fire june2024 personShop).1 = "general-rate" ∧
    (cell.fire june2024 personBulk).1 = "general-rate" ∧
    (cell.fire june2024 assocShop).1 = "general-rate" ∧
    (cell.fire june2024 coopBulk).1 = "general-rate" ∧
    (cell.fire june2024 smallBulk).1 = "general-rate" ∧
    (cell.fire june2024 service).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2024 personShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2024 assocShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2024 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- Until 17 September 2024, no article sets sales in freely convertible currency apart. -/
theorem foreign_currency_in_early_2024 :
    (cell.fire june2024 foreignShop).1 = "general-rate" ∧
    (cell.fire june2024 foreignCoop).1 = "general-rate" ∧
    (cell.fire june2024 foreignPerson).1 = "general-rate" ∧
    (cell.fire june2024 foreignAssoc).1 = "general-rate" ∧
    (cell.fire june2024 foreignProject).1 = "general-rate" ∧
    (cell.fire june2024 foreignShop).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- Until 17 September 2024, wholesale by legal persons whose whole sales are not taxed. -/
theorem not_to_the_population_in_early_2024 :
    (cell.fire june2024 bulk).1 = "not-to-the-population" ∧
    (cell.fire june2024 bulkForeign).1 = "not-to-the-population" ∧
    (cell.fire june2024 assocBulk).1 = "not-to-the-population" ∧
    (cell.fire june2024 projectBulk).1 = "not-to-the-population" ∧
    (cell.fire june2024 serviceBulk).1 = "not-to-the-population" ∧
    (cell.fire june2024 foreignService).1 = "not-to-the-population" ∧
    (cell.fire june2024 bulk).2 =
      .undetermined [beyondPublic, beyondRules] := by
  and_intros <;> rfl

/-- From 18 September 2024, these sellers and sales have the same 10 per cent. -/
theorem ten_per_cent_for_the_others_in_late_2024 :
    (cell.fire november2024 service).1 = "general-rate" ∧
    (cell.fire november2024 catering).1 = "general-rate" ∧
    (cell.fire november2024 personShop).1 = "general-rate" ∧
    (cell.fire november2024 personBulk).1 = "general-rate" ∧
    (cell.fire november2024 assocShop).1 = "general-rate" ∧
    (cell.fire november2024 coopBulk).1 = "general-rate" ∧
    (cell.fire november2024 smallBulk).1 = "general-rate" ∧
    (cell.fire november2024 service).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire november2024 personShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire november2024 assocShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire november2024 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- From 18 September 2024, no article sets sales in freely convertible currency apart. -/
theorem foreign_currency_in_late_2024 :
    (cell.fire november2024 foreignShop).1 = "general-rate" ∧
    (cell.fire november2024 foreignCoop).1 = "general-rate" ∧
    (cell.fire november2024 foreignPerson).1 = "general-rate" ∧
    (cell.fire november2024 foreignAssoc).1 = "general-rate" ∧
    (cell.fire november2024 foreignProject).1 = "general-rate" ∧
    (cell.fire november2024 foreignShop).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- From 18 September 2024, wholesale by legal persons whose whole sales are not taxed. -/
theorem not_to_the_population_in_late_2024 :
    (cell.fire november2024 bulk).1 = "not-to-the-population" ∧
    (cell.fire november2024 bulkForeign).1 = "not-to-the-population" ∧
    (cell.fire november2024 assocBulk).1 = "not-to-the-population" ∧
    (cell.fire november2024 projectBulk).1 = "not-to-the-population" ∧
    (cell.fire november2024 serviceBulk).1 = "not-to-the-population" ∧
    (cell.fire november2024 foreignService).1 = "not-to-the-population" ∧
    (cell.fire november2024 bulk).2 =
      .undetermined [beyondPublic, beyondRules] := by
  and_intros <;> rfl

/-- In 2025 these sellers and sales have the same 10 per cent. -/
theorem ten_per_cent_for_the_others_in_2025 :
    (cell.fire june2025 service).1 = "general-rate" ∧
    (cell.fire june2025 personShop).1 = "general-rate" ∧
    (cell.fire june2025 assocShop).1 = "general-rate" ∧
    (cell.fire june2025 coopBulk).1 = "general-rate" ∧
    (cell.fire june2025 smallBulk).1 = "general-rate" ∧
    (cell.fire june2025 service).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2025 personShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2025 assocShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2025 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- In 2025 the budget law leaves sales in freely convertible currency to the minister. -/
theorem foreign_currency_in_2025 :
    (cell.fire june2025 foreignShop).1 = "foreign-currency" ∧
    (cell.fire june2025 foreignShop).2 = .delegated (.body .minister) [foreign2025] ∧
    (cell.fire june2025 foreignService).1 = "foreign-currency" := by
  and_intros <;> rfl

/-- In 2025 two articles speak to these sales, and none prevails. -/
theorem foreign_currency_with_two_rules_in_2025 :
    (cell.fire june2025 foreignCoop).1 = "foreign-currency-two-rules" ∧
    (cell.fire june2025 foreignSmall).1 = "foreign-currency-two-rules" ∧
    (cell.fire june2025 foreignPerson).1 = "foreign-currency-two-rules" ∧
    (cell.fire june2025 foreignAssoc).1 = "foreign-currency-two-rules" ∧
    (cell.fire june2025 foreignCoop).2 =
      .undetermined [twoRules2025] := by
  and_intros <;> rfl

/-- In 2025, wholesale by legal persons whose whole sales are not taxed. -/
theorem not_to_the_population_in_2025 :
    (cell.fire june2025 bulk).1 = "not-to-the-population" ∧
    (cell.fire june2025 bulkForeign).1 = "not-to-the-population" ∧
    (cell.fire june2025 assocBulk).1 = "not-to-the-population" ∧
    (cell.fire june2025 serviceBulk).1 = "not-to-the-population" ∧
    (cell.fire june2025 bulk).2 =
      .undetermined [beyondPublic, beyondRules] := by
  and_intros <;> rfl

/-- In 2026 these sellers and sales have the same 10 per cent. -/
theorem ten_per_cent_for_the_others_in_2026 :
    (cell.fire june2026 service).1 = "general-rate" ∧
    (cell.fire june2026 groupCatering).1 = "general-rate" ∧
    (cell.fire june2026 personShop).1 = "general-rate" ∧
    (cell.fire june2026 assocShop).1 = "general-rate" ∧
    (cell.fire june2026 coopBulk).1 = "general-rate" ∧
    (cell.fire june2026 smallBulk).1 = "general-rate" ∧
    (cell.fire june2026 service).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2026 personShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2026 assocShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2026 coopBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- In 2026 the budget law leaves sales in freely convertible currency to the minister. -/
theorem foreign_currency_in_2026 :
    (cell.fire june2026 foreignShop).1 = "foreign-currency" ∧
    (cell.fire june2026 foreignShop).2 = .delegated (.body .minister) [foreign2026] ∧
    (cell.fire june2026 foreignService).1 = "foreign-currency" := by
  and_intros <;> rfl

/-- In 2026 two articles speak to these sales, and none prevails. -/
theorem foreign_currency_with_two_rules_in_2026 :
    (cell.fire june2026 foreignCoop).1 = "foreign-currency-two-rules" ∧
    (cell.fire june2026 foreignSmall).1 = "foreign-currency-two-rules" ∧
    (cell.fire june2026 foreignPerson).1 = "foreign-currency-two-rules" ∧
    (cell.fire june2026 foreignAssoc).1 = "foreign-currency-two-rules" ∧
    (cell.fire june2026 foreignCoop).2 =
      .undetermined [twoRules2026] := by
  and_intros <;> rfl

/-- In 2026, wholesale by legal persons whose whole sales are not taxed. -/
theorem not_to_the_population_in_2026 :
    (cell.fire june2026 bulk).1 = "not-to-the-population" ∧
    (cell.fire june2026 bulkForeign).1 = "not-to-the-population" ∧
    (cell.fire june2026 assocBulk).1 = "not-to-the-population" ∧
    (cell.fire june2026 serviceBulk).1 = "not-to-the-population" ∧
    (cell.fire june2026 bulk).2 =
      .undetermined [beyondPublic, beyondRules] := by
  and_intros <;> rfl

/-- The budget law for 2026 is the first of the three to tax all the sales of local development
projects. -/
theorem local_development_projects :
    (cell.fire june2025 projectBulk).1 = "not-to-the-population" ∧
    (cell.fire june2026 projectBulk).1 = "general-rate" ∧
    (cell.fire june2026 projectBulk).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2025 foreignProject).1 = "foreign-currency" ∧
    (cell.fire june2026 foreignProject).1 = "foreign-currency-two-rules" := by
  and_intros <;> rfl

/-- Farm products until 2020: the rules of the ministry are not held. -/
theorem farm_products_until_2020 :
    (cell.fire june2013 farmShop).1 = "farm-products" ∧
    (cell.fire june2013 farmShop).2 =
      .undetermined [farmRules] ∧
    (cell.fire june2014 farmShop).1 = "farm-products" ∧
    (cell.fire june2014 farmShop).2 =
      .undetermined [farmRules] ∧
    (cell.fire june2015 farmShop).1 = "farm-products" ∧
    (cell.fire june2015 farmShop).2 =
      .undetermined [farmRules] ∧
    (cell.fire june2016 farmShop).1 = "farm-products" ∧
    (cell.fire june2016 farmShop).2 =
      .undetermined [farmRules] ∧
    (cell.fire june2017 farmShop).1 = "farm-products" ∧
    (cell.fire june2017 farmShop).2 =
      .undetermined [farmRules] ∧
    (cell.fire june2018 farmShop).1 = "farm-products" ∧
    (cell.fire june2018 farmShop).2 =
      .undetermined [farmRules] ∧
    (cell.fire june2019 farmShop).1 = "farm-products" ∧
    (cell.fire june2019 farmShop).2 =
      .undetermined [farmRules] ∧
    (cell.fire june2020 farmShop).1 = "farm-products" ∧
    (cell.fire june2020 farmShop).2 =
      .undetermined [farmRules] := by
  and_intros <;> rfl

/-- Farm products sold by natural persons until 2020 have the same open point, and those of
cooperatives outside agriculture have the 10 per cent of these cooperatives. -/
theorem farm_products_of_natural_persons_until_2020 :
    (cell.fire june2013 farmPerson).1 = "farm-products" ∧
    (cell.fire june2014 farmPerson).1 = "farm-products" ∧
    (cell.fire june2015 farmPerson).1 = "farm-products" ∧
    (cell.fire june2016 farmPerson).1 = "farm-products" ∧
    (cell.fire june2017 farmPerson).1 = "farm-products" ∧
    (cell.fire june2018 farmPerson).1 = "farm-products" ∧
    (cell.fire june2019 farmPerson).1 = "farm-products" ∧
    (cell.fire june2020 farmPerson).1 = "farm-products" ∧
    (cell.fire june2017 farmCoop).1 = "cooperative" ∧
    (cell.fire june2017 farmCoop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2017 farmBulk).1 = "wholesale-other-sale" := by
  and_intros <;> rfl

/-- Resolución 86/2018 holds from 3 October 2018, with 5 per cent in Artemisa and Mayabeque. -/
theorem farm_products_in_two_provinces :
    (cell.fire { year := 2018, month := 10, day := 2 } westShop).1 = "farm-products" ∧
    (cell.fire { year := 2018, month := 10, day := 3 } westShop).1 =
      "farm-products-artemisa-mayabeque" ∧
    (cell.fire { year := 2018, month := 10, day := 3 } westShop).2.value? =
      some { rate := { num := 5, den := 100 } } ∧
    (cell.fire june2019 westShop).1 = "farm-products-artemisa-mayabeque" ∧
    (cell.fire june2019 westShop).2.value? =
      some { rate := { num := 5, den := 100 } } ∧
    (cell.fire { year := 2019, month := 12, day := 1 } westShop).1 =
      "farm-products-artemisa-mayabeque" ∧
    (cell.fire { year := 2019, month := 12, day := 1 } westShop).2.value? =
      some { rate := { num := 5, den := 100 } } ∧
    (cell.fire { year := 2020, month := 12, day := 31 } westShop).1 =
      "farm-products-artemisa-mayabeque" ∧
    (cell.fire { year := 2020, month := 12, day := 31 } westShop).2.value? =
      some { rate := { num := 5, den := 100 } } ∧
    (cell.fire { year := 2018, month := 10, day := 3 } westPerson).1 =
      "farm-products-of-a-natural-person" ∧
    (cell.fire { year := 2018, month := 10, day := 3 } westPerson).2 =
      .undetermined [farmSeller, overTen] ∧
    (cell.fire june2020 westPerson).1 = "farm-products-of-a-natural-person" := by
  and_intros <;> rfl

/-- The same resolution gives 70 per cent to some goods of the Acopio companies. -/
theorem acopio_companies :
    (cell.fire { year := 2018, month := 10, day := 2 } acopioShop).1 = "rate-of-the-minister" ∧
    (cell.fire { year := 2018, month := 10, day := 3 } acopioShop).1 = "acopio-companies" ∧
    (cell.fire { year := 2018, month := 10, day := 3 } acopioShop).2.value? =
      some { rate := { num := 70, den := 100 } } ∧
    (cell.fire june2019 acopioShop).1 = "acopio-companies" ∧
    (cell.fire june2019 acopioShop).2.value? =
      some { rate := { num := 70, den := 100 } } ∧
    (cell.fire { year := 2020, month := 12, day := 31 } acopioShop).1 = "acopio-companies" ∧
    (cell.fire { year := 2020, month := 12, day := 31 } acopioShop).2.value? =
      some { rate := { num := 70, den := 100 } } := by
  and_intros <;> rfl

/-- From 1 January to 18 February 2021 the earlier rules stand beside the 10 per cent of the budget
law. -/
theorem earlier_rules_at_the_start_of_2021 :
    (cell.fire { year := 2021, month := 1, day := 1 } farmShop).1 = "farm-products" ∧
    (cell.fire { year := 2021, month := 1, day := 1 } farmShop).2 =
      .undetermined [exceptFarm, farmRules] ∧
    (cell.fire { year := 2021, month := 1, day := 1 } westShop).1 =
      "farm-products-artemisa-mayabeque" ∧
    (cell.fire { year := 2021, month := 1, day := 1 } westShop).2 =
      .undetermined [exceptWest] ∧
    (cell.fire { year := 2021, month := 2, day := 18 } acopioShop).1 = "acopio-companies" ∧
    (cell.fire { year := 2021, month := 2, day := 18 } acopioShop).2 =
      .undetermined [exceptWest] ∧
    (cell.fire { year := 2021, month := 2, day := 18 } farmPerson).1 = "general-rate" ∧
    (cell.fire { year := 2021, month := 2, day := 18 } farmPerson).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2021, month := 2, day := 19 } acopioShop).1 = "general-rate" := by
  and_intros <;> rfl

/-- Farm products from 19 February 2021: 10 per cent, by the resolution of the ministry. -/
theorem farm_products_from_2021 :
    (cell.fire { year := 2021, month := 2, day := 19 } farmShop).1 = "farm-products" ∧
    (cell.fire { year := 2021, month := 2, day := 19 } farmShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2021, month := 2, day := 19 } westPerson).1 = "farm-products" ∧
    (cell.fire { year := 2021, month := 2, day := 19 } westPerson).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire november2021 farmShop).1 = "farm-products" ∧
    (cell.fire november2021 farmShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2022, month := 1, day := 1 } farmShop).1 = "farm-products" ∧
    (cell.fire { year := 2022, month := 1, day := 1 } farmShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2023 farmShop).1 = "farm-products" ∧
    (cell.fire june2023 farmShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2024 farmShop).1 = "farm-products" ∧
    (cell.fire june2024 farmShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire november2024 farmShop).1 = "farm-products" ∧
    (cell.fire november2024 farmShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2025 farmShop).1 = "farm-products" ∧
    (cell.fire june2025 farmShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2026, month := 1, day := 1 } farmShop).1 = "farm-products" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } farmShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2022 farmCoop).1 = "general-rate" ∧
    (cell.fire june2022 farmCoop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire june2027 farmShop).1 = "year-without-budget-law" := by
  and_intros <;> rfl

/-- The classes with 10 per cent in 2014 have it from the first day of the year, before the cut at
25 March. -/
theorem other_sales_at_the_start_of_2014 :
    (cell.fire { year := 2014, month := 1, day := 1 } coopShop).1 = "cooperative" ∧
    (cell.fire { year := 2014, month := 1, day := 1 } coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2014, month := 3, day := 24 } tourismShop).1 = "convertible-pesos" ∧
    (cell.fire { year := 2014, month := 3, day := 24 } tourismShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2014, month := 3, day := 24 } personShop).1 = "rate-in-ley-113" ∧
    (cell.fire { year := 2014, month := 3, day := 24 } personShop).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- Before Resolución 434/2017, from 25 March 2014, the rules on sales to self-employed caterers are
not held. In 2014 the budget law applies no tax to those that are wholesale. -/
theorem sales_to_self_employed_caterers_before_2017 :
    (cell.fire { year := 2014, month := 3, day := 24 } catererGoods).1 = "rate-of-the-minister" ∧
    (cell.fire { year := 2014, month := 3, day := 25 } catererGoods).1 =
      "sale-to-self-employed-caterer" ∧
    (cell.fire { year := 2014, month := 3, day := 25 } catererGoods).2 =
      .undetermined [catererRules] ∧
    (cell.fire { year := 2014, month := 12, day := 31 } foodGoods).2 =
      .undetermined [catererRules] ∧
    (cell.fire june2014 catererBulk).1 = "not-applied-in-the-year" ∧
    (cell.fire { year := 2014, month := 12, day := 31 } foodOther).1 = "not-applied-in-the-year" ∧
    (cell.fire june2015 catererGoods).2 = .undetermined [catererRules] ∧
    (cell.fire june2015 catererBulk).1 = "sale-to-self-employed-caterer" ∧
    (cell.fire june2015 catererBulk).2 = .undetermined [catererRules] ∧
    (cell.fire june2015 catererOther).1 = "sale-to-self-employed-caterer" ∧
    (cell.fire june2015 foodBulk).2 = .undetermined [catererRules] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } catererBulk).2 =
      .undetermined [catererRules] ∧
    (cell.fire { year := 2016, month := 5, day := 1 } foodOther).2 =
      .undetermined [catererRules] ∧
    (cell.fire june2016 catererBulk).2 = .undetermined [catererRules] ∧
    (cell.fire june2016 foodGoods).2 = .undetermined [catererRules] := by
  and_intros <;> rfl

/-- Resolución 434/2017 gives state suppliers 35 per cent on what they sell to self-employed
caterers, from 1 January 2017, wholesale or not. -/
theorem sales_to_self_employed_caterers :
    (cell.fire { year := 2016, month := 12, day := 31 } catererGoods).1 =
      "sale-to-self-employed-caterer" ∧
    (cell.fire { year := 2016, month := 12, day := 31 } catererGoods).2 =
      .undetermined [catererRules] ∧
    (cell.fire { year := 2017, month := 1, day := 1 } catererGoods).1 =
      "sale-to-self-employed-caterer" ∧
    (cell.fire { year := 2017, month := 1, day := 1 } catererGoods).2.value? =
      some { rate := { num := 35, den := 100 } } ∧
    (cell.fire { year := 2017, month := 7, day := 10 } catererGoods).1 =
      "sale-to-self-employed-caterer" ∧
    (cell.fire { year := 2017, month := 7, day := 10 } catererGoods).2.value? =
      some { rate := { num := 35, den := 100 } } ∧
    (cell.fire june2018 catererBulk).1 = "sale-to-self-employed-caterer" ∧
    (cell.fire june2018 catererBulk).2.value? =
      some { rate := { num := 35, den := 100 } } ∧
    (cell.fire { year := 2018, month := 12, day := 1 } catererOther).1 =
      "sale-to-self-employed-caterer" ∧
    (cell.fire { year := 2018, month := 12, day := 1 } catererOther).2.value? =
      some { rate := { num := 35, den := 100 } } ∧
    (cell.fire june2019 catererGoods).1 = "sale-to-self-employed-caterer" ∧
    (cell.fire june2019 catererGoods).2.value? =
      some { rate := { num := 35, den := 100 } } ∧
    (cell.fire { year := 2019, month := 12, day := 1 } catererGoods).1 =
      "sale-to-self-employed-caterer" ∧
    (cell.fire { year := 2019, month := 12, day := 1 } catererGoods).2.value? =
      some { rate := { num := 35, den := 100 } } ∧
    (cell.fire { year := 2020, month := 12, day := 31 } catererBulk).1 =
      "sale-to-self-employed-caterer" ∧
    (cell.fire { year := 2020, month := 12, day := 31 } catererBulk).2.value? =
      some { rate := { num := 35, den := 100 } } := by
  and_intros <;> rfl

/-- It gives the provincial food company 50 per cent, from 10 July 2017. -/
theorem sales_of_the_provincial_food_company :
    (cell.fire { year := 2017, month := 7, day := 9 } foodGoods).1 =
      "food-company-sale-to-caterer" ∧
    (cell.fire { year := 2017, month := 7, day := 9 } foodGoods).2 =
      .undetermined [foodBefore, catererRules] ∧
    (cell.fire { year := 2017, month := 7, day := 10 } foodGoods).1 =
      "food-company-sale-to-caterer" ∧
    (cell.fire { year := 2017, month := 7, day := 10 } foodGoods).2.value? =
      some { rate := { num := 50, den := 100 } } ∧
    (cell.fire june2018 foodBulk).1 = "food-company-sale-to-caterer" ∧
    (cell.fire june2018 foodBulk).2.value? =
      some { rate := { num := 50, den := 100 } } ∧
    (cell.fire { year := 2018, month := 12, day := 1 } foodOther).1 =
      "food-company-sale-to-caterer" ∧
    (cell.fire { year := 2018, month := 12, day := 1 } foodOther).2.value? =
      some { rate := { num := 50, den := 100 } } ∧
    (cell.fire june2019 foodGoods).1 = "food-company-sale-to-caterer" ∧
    (cell.fire june2019 foodGoods).2.value? =
      some { rate := { num := 50, den := 100 } } ∧
    (cell.fire { year := 2019, month := 12, day := 1 } foodGoods).1 =
      "food-company-sale-to-caterer" ∧
    (cell.fire { year := 2019, month := 12, day := 1 } foodGoods).2.value? =
      some { rate := { num := 50, den := 100 } } ∧
    (cell.fire { year := 2020, month := 12, day := 31 } foodGoods).1 =
      "food-company-sale-to-caterer" ∧
    (cell.fire { year := 2020, month := 12, day := 31 } foodGoods).2.value? =
      some { rate := { num := 50, den := 100 } } := by
  and_intros <;> rfl

/-- From 2021 it is open whether those rates still stand beside the budget law. -/
theorem sales_to_self_employed_caterers_from_2021 :
    (cell.fire { year := 2021, month := 1, day := 1 } foodGoods).1 =
      "sale-to-self-employed-caterer" ∧
    (cell.fire june2021 catererGoods).1 = "sale-to-self-employed-caterer" ∧
    (cell.fire june2021 catererGoods).2 =
      .undetermined [catererAfter2021] ∧
    (cell.fire june2022 catererGoods).1 = "sale-to-self-employed-caterer" ∧
    (cell.fire june2022 catererGoods).2 =
      .undetermined [catererAfter2022] ∧
    (cell.fire june2023 catererGoods).1 = "sale-to-self-employed-caterer" ∧
    (cell.fire june2023 catererGoods).2 =
      .undetermined [catererAfter2023] ∧
    (cell.fire june2024 catererGoods).1 = "sale-to-self-employed-caterer" ∧
    (cell.fire june2024 catererGoods).2 =
      .undetermined [catererAfter2024] ∧
    (cell.fire june2025 catererGoods).1 = "sale-to-self-employed-caterer" ∧
    (cell.fire june2025 catererGoods).2 =
      .undetermined [catererAfter2025] ∧
    (cell.fire june2026 catererGoods).1 = "sale-to-self-employed-caterer" ∧
    (cell.fire june2026 catererGoods).2 =
      .undetermined [catererAfter2026] ∧
    (cell.fire november2021 catererBulk).1 = "sale-to-self-employed-caterer" ∧
    (cell.fire november2024 foodGoods).1 = "sale-to-self-employed-caterer" ∧
    (cell.fire june2027 catererGoods).1 = "year-without-budget-law" := by
  and_intros <;> rfl

/-- What state entities pay on sales to catering cooperatives is not held until 17 September 2021.
In 2013 and 2014 the budget law applies no tax to those that are wholesale. -/
theorem sales_to_catering_cooperatives :
    (cell.fire { year := 2013, month := 1, day := 1 } coopSupplies).1 =
      "sale-to-catering-cooperative" ∧
    (cell.fire { year := 2013, month := 1, day := 1 } coopSupplies).2 =
      .undetermined [coopSupplierBefore] ∧
    (cell.fire june2013 coopSuppliesBulk).1 = "not-applied-in-the-year" ∧
    (cell.fire { year := 2014, month := 1, day := 1 } coopSupplies).2 =
      .undetermined [coopSupplierBefore] ∧
    (cell.fire june2014 coopSupplies).2 = .undetermined [coopSupplierBefore] ∧
    (cell.fire { year := 2014, month := 12, day := 31 } coopSupplies).2 =
      .undetermined [coopSupplierBefore] ∧
    (cell.fire { year := 2014, month := 12, day := 31 } coopSuppliesOther).1 =
      "not-applied-in-the-year" ∧
    (cell.fire june2015 coopSuppliesBulk).2 = .undetermined [coopSupplierBefore] ∧
    (cell.fire june2015 coopSuppliesOther).2 = .undetermined [coopSupplierBefore] ∧
    (cell.fire { year := 2016, month := 5, day := 1 } coopSuppliesBulk).2 =
      .undetermined [coopSupplierBefore] ∧
    (cell.fire { year := 2016, month := 5, day := 1 } coopSupplies).2 =
      .undetermined [coopSupplierBefore] ∧
    (cell.fire { year := 2016, month := 5, day := 2 } coopSupplies).1 =
      "sale-to-catering-cooperative" ∧
    (cell.fire { year := 2016, month := 5, day := 2 } coopSupplies).2 =
      .undetermined [coopSupplier] ∧
    (cell.fire june2017 coopSuppliesBulk).1 = "sale-to-catering-cooperative" ∧
    (cell.fire { year := 2017, month := 7, day := 10 } coopSuppliesOther).1 =
      "sale-to-catering-cooperative" ∧
    (cell.fire june2018 coopSupplies).1 = "sale-to-catering-cooperative" ∧
    (cell.fire { year := 2018, month := 10, day := 3 } coopSupplies).1 =
      "sale-to-catering-cooperative" ∧
    (cell.fire { year := 2019, month := 10, day := 28 } coopSuppliesBulk).1 =
      "sale-to-catering-cooperative" ∧
    (cell.fire { year := 2019, month := 10, day := 29 } coopSuppliesOther).1 =
      "sale-to-catering-cooperative" ∧
    (cell.fire june2020 coopSuppliesBulk).1 = "sale-to-catering-cooperative" ∧
    (cell.fire { year := 2021, month := 1, day := 1 } coopSuppliesBulk).1 =
      "sale-to-catering-cooperative" ∧
    (cell.fire { year := 2021, month := 9, day := 17 } coopSupplies).1 =
      "sale-to-catering-cooperative" ∧
    (cell.fire { year := 2021, month := 9, day := 18 } coopSupplies).1 = "general-rate" := by
  and_intros <;> rfl

/-- From 18 September 2021 to the end of 2022, Resolución 350/2021 leaves open the wholesale of
small companies. -/
theorem other_sales_of_small_companies :
    (cell.fire { year := 2021, month := 9, day := 17 } smallBulk).1 = "not-to-the-population" ∧
    (cell.fire { year := 2021, month := 9, day := 18 } smallBulk).1 = "small-company-other-sale" ∧
    (cell.fire { year := 2021, month := 9, day := 18 } smallBulk).2 =
      .undetermined [smallOther] ∧
    (cell.fire { year := 2022, month := 12, day := 31 } smallBulk).1 = "small-company-other-sale" ∧
    (cell.fire { year := 2022, month := 12, day := 31 } smallBulk).2 =
      .undetermined [smallOther] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } smallBulk).1 = "general-rate" ∧
    (cell.fire { year := 2023, month := 1, day := 1 } smallBulk).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- While Ley 77/1995 stands, its list of the taxes of joint ventures names neither tax. -/
theorem joint_ventures_until_june_2014 :
    (cell.fire june2013 ventureShop).2 =
      .undetermined [ventureList] ∧
    (cell.fire june2013 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire june2013 ventureWork).1 = "earlier-foreign-investment" ∧
    (cell.fire june2013 ventureCatering).1 = "earlier-foreign-investment" ∧
    (cell.fire june2013 ventureFarm).1 = "earlier-foreign-investment" ∧
    (cell.fire june2014 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire june2014 ventureWork).1 = "earlier-foreign-investment" ∧
    (cell.fire june2014 ventureCatering).1 = "earlier-foreign-investment" ∧
    (cell.fire june2014 ventureFarm).1 = "earlier-foreign-investment" ∧
    (cell.fire june2013 ventureBulk).1 = "not-applied-in-the-year" ∧
    (cell.fire june2014 ventureBulk).1 = "not-applied-in-the-year" ∧
    (cell.fire june2013 ventureConvertible).1 = "not-applied-in-the-year" ∧
    (cell.fire { year := 2014, month := 6, day := 27 } ventureConvertible).1 =
      "earlier-foreign-investment" := by
  and_intros <;> rfl

/-- From 28 June 2014 it is open whether the older ones keep that regime. -/
theorem joint_ventures_from_28_june_2014 :
    (cell.fire { year := 2014, month := 6, day := 28 } ventureShop).1 =
      "earlier-foreign-investment" ∧
    (cell.fire { year := 2014, month := 6, day := 28 } ventureShop).2 =
      .undetermined [ventureAfter] ∧
    (cell.fire june2015 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire june2016 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire june2017 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire june2018 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire { year := 2018, month := 12, day := 1 } ventureShop).1 =
      "earlier-foreign-investment" ∧
    (cell.fire june2019 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire { year := 2019, month := 12, day := 1 } ventureShop).1 =
      "earlier-foreign-investment" ∧
    (cell.fire june2020 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire { year := 2021, month := 1, day := 1 } ventureShop).1 =
      "earlier-foreign-investment" ∧
    (cell.fire june2021 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire november2021 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire june2022 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire june2023 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire june2024 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire november2024 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire june2025 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire june2026 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire june2027 ventureShop).1 = "earlier-foreign-investment" ∧
    (cell.fire june2015 ventureBulk).1 = "earlier-foreign-investment" ∧
    (cell.fire june2018 ventureBulk).1 = "earlier-foreign-investment" ∧
    (cell.fire june2025 ventureBulk).1 = "earlier-foreign-investment" ∧
    (cell.fire june2017 ventureCatering).1 = "earlier-foreign-investment" ∧
    (cell.fire june2027 ventureCatering).1 = "earlier-foreign-investment" ∧
    (cell.fire june2019 ventureFarm).1 = "earlier-foreign-investment" ∧
    (cell.fire june2016 ventureWork).1 = "earlier-foreign-investment" ∧
    (cell.fire june2019 ventureConvertible).1 = "earlier-foreign-investment" ∧
    (cell.fire { year := 2014, month := 11, day := 1 } ventureBulk).1 =
      "not-applied-in-the-year" := by
  and_intros <;> rfl

/-- The rates of the budget law and of Ley 113/2012 stand from 28 June 2014 too. -/
theorem rates_in_late_2014 :
    (cell.fire { year := 2014, month := 6, day := 28 } coopShop).1 = "cooperative" ∧
    (cell.fire { year := 2014, month := 6, day := 28 } coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2014, month := 6, day := 28 } personConvertible).1 = "rate-in-ley-113" ∧
    (cell.fire { year := 2014, month := 6, day := 28 } personConvertible).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- The rates of the budget law and of Ley 113/2012 stand from 1 January to 1 May 2016 too. -/
theorem rates_in_early_2016 :
    (cell.fire { year := 2016, month := 1, day := 1 } coopShop).1 = "cooperative" ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2016, month := 1, day := 1 } tourismShop).1 = "convertible-pesos" ∧
    (cell.fire { year := 2016, month := 1, day := 1 } tourismShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2016, month := 1, day := 1 } bulkDirect).1 = "wholesale" ∧
    (cell.fire { year := 2016, month := 1, day := 1 } bulkDirect).2.value? =
      some { rate := { num := 2, den := 100 } } ∧
    (cell.fire { year := 2016, month := 1, day := 1 } personConvertible).1 = "rate-in-ley-113" ∧
    (cell.fire { year := 2016, month := 1, day := 1 } personConvertible).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- The rates of the budget law and of Ley 113/2012 stand from 10 July to 31 December 2017 too. -/
theorem rates_in_late_2017 :
    (cell.fire { year := 2017, month := 7, day := 10 } coopShop).1 = "cooperative" ∧
    (cell.fire { year := 2017, month := 7, day := 10 } coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2017, month := 7, day := 10 } tourismShop).1 = "convertible-pesos" ∧
    (cell.fire { year := 2017, month := 7, day := 10 } tourismShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2017, month := 7, day := 10 } bulkDirect).1 = "wholesale" ∧
    (cell.fire { year := 2017, month := 7, day := 10 } bulkDirect).2.value? =
      some { rate := { num := 2, den := 100 } } ∧
    (cell.fire { year := 2017, month := 7, day := 10 } groupCatering).1 =
      "catering-of-commerce-groups" ∧
    (cell.fire { year := 2017, month := 7, day := 10 } groupCatering).2.value? =
      some { rate := { num := 25, den := 100 } } ∧
    (cell.fire { year := 2017, month := 7, day := 10 } personConvertible).1 = "rate-in-ley-113" ∧
    (cell.fire { year := 2017, month := 7, day := 10 } personConvertible).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- The rates of the budget law and of Ley 113/2012 stand from 3 October to 31 December 2018 too. -/
theorem rates_in_late_2018 :
    (cell.fire { year := 2018, month := 10, day := 3 } coopShop).1 = "cooperative" ∧
    (cell.fire { year := 2018, month := 10, day := 3 } coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2018, month := 10, day := 3 } tourismShop).1 = "convertible-pesos" ∧
    (cell.fire { year := 2018, month := 10, day := 3 } tourismShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2018, month := 10, day := 3 } bulkDirect).1 = "wholesale" ∧
    (cell.fire { year := 2018, month := 10, day := 3 } bulkDirect).2.value? =
      some { rate := { num := 2, den := 100 } } ∧
    (cell.fire { year := 2018, month := 10, day := 3 } groupCatering).1 =
      "catering-of-commerce-groups" ∧
    (cell.fire { year := 2018, month := 10, day := 3 } groupCatering).2.value? =
      some { rate := { num := 25, den := 100 } } ∧
    (cell.fire { year := 2018, month := 10, day := 3 } personConvertible).1 = "rate-in-ley-113" ∧
    (cell.fire { year := 2018, month := 10, day := 3 } personConvertible).2.value? =
      some { rate := { num := 10, den := 100 } } := by
  and_intros <;> rfl

/-- The rates of the budget law and of Ley 113/2012 stand from 29 October to 31 December 2019 too.
-/
theorem rates_in_late_2019 :
    (cell.fire { year := 2019, month := 10, day := 29 } coopShop).1 = "cooperative" ∧
    (cell.fire { year := 2019, month := 10, day := 29 } coopShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2019, month := 10, day := 29 } tourismShop).1 = "convertible-pesos" ∧
    (cell.fire { year := 2019, month := 10, day := 29 } tourismShop).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2019, month := 10, day := 29 } bulkDirect).1 = "wholesale" ∧
    (cell.fire { year := 2019, month := 10, day := 29 } bulkDirect).2.value? =
      some { rate := { num := 2, den := 100 } } ∧
    (cell.fire { year := 2019, month := 10, day := 29 } groupCatering).1 =
      "catering-of-commerce-groups" ∧
    (cell.fire { year := 2019, month := 10, day := 29 } groupCatering).2.value? =
      some { rate := { num := 25, den := 100 } } ∧
    (cell.fire { year := 2019, month := 10, day := 29 } personConvertible).1 = "rate-in-ley-113" ∧
    (cell.fire { year := 2019, month := 10, day := 29 } personConvertible).2.value? =
      some { rate := { num := 10, den := 100 } } ∧
    (cell.fire { year := 2019, month := 10, day := 29 } acopioShop).1 = "acopio-companies" ∧
    (cell.fire { year := 2019, month := 10, day := 29 } acopioShop).2.value? =
      some { rate := { num := 70, den := 100 } } := by
  and_intros <;> rfl

end OWL.World.CU.Cells.TaxVatStandardRate
