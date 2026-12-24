import OWL.World.CU.Cells.TaxVatStandardRate.Encoding

/-!
# Cuba's standard rate of consumption tax: cases

Each case is a theorem that the kernel checks. Each date is the day of the sale.
-/

namespace OWL.World.CU.Cells.TaxVatStandardRate

open OWL OWL.Topics.Tax.VatStandardRate.V1

/-- A day in June 2019. -/
def june2019 : Date := { year := 2019, month := 6, day := 1 }

/-- A day in June 2021. -/
def june2021 : Date := { year := 2021, month := 6, day := 1 }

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
    simplified := true }

/-- Goods sold retail by a natural person. -/
def personShop : Local :=
  { seller := .person, supply := .goods, money := .pesos, wholesale := false,
    simplified := false }

/-- Goods sold wholesale by a natural person. -/
def personBulk : Local :=
  { seller := .person, supply := .goods, money := .pesos, wholesale := true,
    simplified := false }

/-- A service of a natural person, not provided to the population. -/
def personWork : Local :=
  { seller := .person, supply := .service, money := .pesos, wholesale := true,
    simplified := false }

/-- Goods sold wholesale by a company. -/
def bulk : Local :=
  { seller := .company, supply := .goods, money := .pesos, wholesale := true,
    simplified := false }

/-- Goods sold wholesale by a company in freely convertible currency. -/
def bulkForeign : Local :=
  { seller := .company, supply := .goods, money := .foreign, wholesale := true,
    simplified := false }

/-- Goods sold wholesale by a cooperative or a small company. -/
def coopBulk : Local :=
  { seller := .cooperative, supply := .goods, money := .pesos, wholesale := true,
    simplified := false }

/-- Goods sold wholesale by a local development project. -/
def projectBulk : Local :=
  { seller := .project, supply := .goods, money := .pesos, wholesale := true,
    simplified := false }

/-- Goods sold wholesale by an association. -/
def assocBulk : Local :=
  { seller := .association, supply := .goods, money := .pesos, wholesale := true,
    simplified := false }

/-- Goods sold retail by an association. -/
def assocShop : Local :=
  { seller := .association, supply := .goods, money := .pesos, wholesale := false,
    simplified := false }

/-- A service of a company to the population. -/
def service : Local :=
  { seller := .company, supply := .service, money := .pesos, wholesale := false,
    simplified := false }

/-- A service of a company, not provided to the population. -/
def serviceBulk : Local :=
  { seller := .company, supply := .service, money := .pesos, wholesale := true,
    simplified := false }

/-- Goods sold retail by a company in convertible pesos. -/
def convertibleShop : Local :=
  { seller := .company, supply := .goods, money := .convertible, wholesale := false,
    simplified := false }

/-- Catering by a company in Cuban pesos. -/
def catering : Local :=
  { seller := .company, supply := .catering, money := .pesos, wholesale := false,
    simplified := false }

/-- Goods sold retail by a company in freely convertible currency. -/
def foreignShop : Local :=
  { seller := .company, supply := .goods, money := .foreign, wholesale := false,
    simplified := false }

/-- A service of a company in freely convertible currency, not provided to the population. -/
def foreignService : Local :=
  { seller := .company, supply := .service, money := .foreign, wholesale := true,
    simplified := false }

/-- Goods sold retail by a cooperative or a small company in freely convertible currency. -/
def foreignCoop : Local :=
  { seller := .cooperative, supply := .goods, money := .foreign, wholesale := false,
    simplified := false }

/-- Goods sold retail by a natural person in freely convertible currency. -/
def foreignPerson : Local :=
  { seller := .person, supply := .goods, money := .foreign, wholesale := false,
    simplified := false }

/-- Goods sold retail by an association in freely convertible currency. -/
def foreignAssoc : Local :=
  { seller := .association, supply := .goods, money := .foreign, wholesale := false,
    simplified := false }

/-- Goods sold retail by a local development project in freely convertible currency. -/
def foreignProject : Local :=
  { seller := .project, supply := .goods, money := .foreign, wholesale := false,
    simplified := false }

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

/-- In the other years the rate waits for the budget law of the year, and until 2020 for the rules
of the minister too. -/
theorem years_without_a_budget_law :
    (cell.standard june2019).1 = "year-without-budget-law" ∧
    (cell.standard june2019).2 =
      .undetermined [budgets2013, ministerial] ∧
    (cell.standard june2021).1 = "year-without-budget-law" ∧
    (cell.standard june2021).2 =
      .undetermined [budgets2021] ∧
    (cell.standard june2023).1 = "year-without-budget-law" ∧
    (cell.standard june2023).2 =
      .undetermined [budgets2021] ∧
    (cell.standard june2027).1 = "year-without-budget-law" ∧
    (cell.standard june2027).2 =
      .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- The cell's first day is inside it, and the day before is not. -/
theorem first_day_of_the_cell :
    (cell.standard { year := 2013, month := 1, day := 1 }).1 = "year-without-budget-law" ∧
    (cell.standard { year := 2012, month := 12, day := 31 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2012, month := 12, day := 31 }).2 = true := by
  and_intros <;> rfl

/-- From 1 January 2021 the gap names other laws. -/
theorem first_day_of_2021 :
    (cell.standard { year := 2020, month := 12, day := 31 }).2 =
      .undetermined [budgets2013, ministerial] ∧
    (cell.standard { year := 2021, month := 1, day := 1 }).2 =
      .undetermined [budgets2021] := by
  and_intros <;> rfl

/-- 10 per cent starts on 1 January 2024. -/
theorem first_day_of_2024 :
    (cell.standard { year := 2023, month := 12, day := 31 }).1 = "year-without-budget-law" ∧
    (cell.standard { year := 2023, month := 12, day := 31 }).2 =
      .undetermined [budgets2021] ∧
    (cell.standard { year := 2024, month := 1, day := 1 }).1 = "general-rate" ∧
    (cell.standard { year := 2024, month := 1, day := 1 }).2 =
      .determined { rate := { num := 10, den := 100 } }
        [general2024, term2024, salesTax, servicesTax, salesBase, servicesBase] := by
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
    (cell.fire june2019 quotaWorker).1 = "simplified-regime" ∧
    (cell.fire june2019 quotaWorker).2 =
      .undetermined [budgets2013, ministerial, quotaForm] ∧
    (cell.fire june2021 quotaWorker).1 = "simplified-regime" ∧
    (cell.fire june2021 quotaWorker).2 =
      .undetermined [budgets2021, quotaForm] ∧
    (cell.fire june2023 quotaWorker).1 = "simplified-regime" ∧
    (cell.fire june2023 quotaWorker).2 =
      .undetermined [budgets2021, quotaForm2021] ∧
    (cell.fire june2024 quotaWorker).1 = "simplified-regime" ∧
    (cell.fire june2024 quotaWorker).2 =
      .undetermined [quotaForm2021] := by
  and_intros <;> rfl

/-- From 1 January 2024 the quota no longer waits for a budget law. -/
theorem quota_and_the_budget_law_of_2024 :
    (cell.fire { year := 2023, month := 12, day := 31 } quotaWorker).2 =
      .undetermined [budgets2021, quotaForm2021] ∧
    (cell.fire { year := 2024, month := 1, day := 1 } quotaWorker).2 =
      .undetermined [quotaForm2021] := by
  and_intros <;> rfl

/-- Article 60 changes its words on 18 September 2021. -/
theorem new_words_of_the_quota :
    (cell.fire { year := 2021, month := 9, day := 17 } quotaWorker).2 =
      .undetermined [budgets2021, quotaForm] ∧
    (cell.fire { year := 2021, month := 9, day := 18 } quotaWorker).2 =
      .undetermined [budgets2021, quotaForm2021] := by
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

/-- Wholesale by legal persons has an article of its own until 2020, and none from 2021. -/
theorem wholesale_until_2020 :
    (cell.fire june2019 bulk).1 = "wholesale" ∧
    (cell.fire june2019 bulk).2 =
      .undetermined [budgets2013, ministerial] ∧
    (cell.fire june2019 coopBulk).1 = "wholesale" ∧
    (cell.fire june2019 personBulk).1 = "year-without-budget-law" ∧
    (cell.fire { year := 2020, month := 12, day := 31 } bulk).1 = "wholesale" ∧
    (cell.fire { year := 2021, month := 1, day := 1 } bulk).1 = "year-without-budget-law" := by
  and_intros <;> rfl

/-- Until 2020, Ley 113/2012 itself gives 10 per cent to these, which waits for the budget law. -/
theorem ten_per_cent_of_ley_113_until_2020 :
    (cell.fire june2019 personShop).1 = "rate-in-ley-113" ∧
    (cell.fire june2019 personWork).1 = "rate-in-ley-113" ∧
    (cell.fire june2019 convertibleShop).1 = "rate-in-ley-113" ∧
    (cell.fire june2019 catering).1 = "rate-in-ley-113" ∧
    (cell.fire june2019 convertibleShop).2 =
      .undetermined [budgets2013, ministerial] ∧
    (cell.fire june2019 service).1 = "year-without-budget-law" := by
  and_intros <;> rfl

/-- Ley 113/2012 itself gives 10 per cent to natural persons and to services to the population,
which waits for the budget law. -/
theorem ten_per_cent_of_ley_113_in_2021 :
    (cell.fire june2021 personShop).1 = "rate-in-ley-113" ∧
    (cell.fire june2021 personWork).1 = "rate-in-ley-113" ∧
    (cell.fire june2021 service).1 = "rate-in-ley-113" ∧
    (cell.fire june2021 catering).1 = "rate-in-ley-113" ∧
    (cell.fire june2021 service).2 =
      .undetermined [budgets2021] ∧
    (cell.fire june2021 serviceBulk).1 = "year-without-budget-law" ∧
    (cell.fire june2021 personBulk).1 = "year-without-budget-law" ∧
    (cell.fire june2021 assocShop).1 = "year-without-budget-law" := by
  and_intros <;> rfl

/-- Ley 113/2012 itself gives 10 per cent to natural persons and to services to the population,
which waits for the budget law. -/
theorem ten_per_cent_of_ley_113_in_2023 :
    (cell.fire june2023 personShop).1 = "rate-in-ley-113" ∧
    (cell.fire june2023 personWork).1 = "rate-in-ley-113" ∧
    (cell.fire june2023 service).1 = "rate-in-ley-113" ∧
    (cell.fire june2023 catering).1 = "rate-in-ley-113" ∧
    (cell.fire june2023 service).2 =
      .undetermined [budgets2021] ∧
    (cell.fire june2023 serviceBulk).1 = "year-without-budget-law" ∧
    (cell.fire june2023 personBulk).1 = "year-without-budget-law" ∧
    (cell.fire june2023 assocShop).1 = "year-without-budget-law" := by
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
    (cell.fire june2024 catering).1 = "general-rate" ∧
    (cell.fire june2024 personShop).1 = "general-rate" ∧
    (cell.fire june2024 personBulk).1 = "general-rate" ∧
    (cell.fire june2024 assocShop).1 = "general-rate" ∧
    (cell.fire june2024 coopBulk).1 = "general-rate" ∧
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
    (cell.fire june2026 personShop).1 = "general-rate" ∧
    (cell.fire june2026 assocShop).1 = "general-rate" ∧
    (cell.fire june2026 coopBulk).1 = "general-rate" ∧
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

end OWL.World.CU.Cells.TaxVatStandardRate
