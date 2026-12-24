import OWL.World.CU.Cells.TaxCorporateIncomeRate.Encoding

/-!
# Cuba's corporate income tax rate: cases

Each case is a theorem that the kernel checks. Each date is a day of the year in which the company
makes the profit.
-/

namespace OWL.World.CU.Cells.TaxCorporateIncomeRate

open OWL OWL.Topics.Tax.CorporateIncomeRate.V1

/-- A day in June 2019, a year whose budget law is not held. -/
def june2019 : Date := { year := 2019, month := 6, day := 1 }

/-- A day in June 2024. -/
def june2024 : Date := { year := 2024, month := 6, day := 1 }

/-- A day in June 2025. -/
def june2025 : Date := { year := 2025, month := 6, day := 1 }

/-- A day in June 2026. -/
def june2026 : Date := { year := 2026, month := 6, day := 1 }

/-- A day in June 2027. -/
def june2027 : Date := { year := 2027, month := 6, day := 1 }

/-- A foreign company with no permanent establishment. -/
def coAbroad : Local :=
  { kind := .nonresident, resources := false, noncaneUnit := false }

/-- A CPA or UBPC with most of its income from elsewhere. -/
def coMixed : Local :=
  { kind := .mixedFarmCoop, resources := false, noncaneUnit := false }

/-- A CCS with most of its income from farm products or services. -/
def coCredit : Local :=
  { kind := .creditCoop, resources := false, noncaneUnit := false }

/-- A state farm with most of its income from its farm products. -/
def coState : Local :=
  { kind := .stateFarm, resources := false, noncaneUnit := false }

/-- A body that article 101 exempts. -/
def coExempt : Local :=
  { kind := .exemptBody, resources := false, noncaneUnit := false }

/-- A company that pays on its gross income. -/
def coGross : Local :=
  { kind := .grossIncome, resources := false, noncaneUnit := false }

/-- A cooperative outside agriculture. -/
def coWorkers : Local :=
  { kind := .workerCoop, resources := false, noncaneUnit := false }

/-- A CPA or UBPC with most of its income from its farm products. -/
def coFarm : Local :=
  { kind := .farmCoop, resources := false, noncaneUnit := false }

/-- A company under the law on foreign investment. -/
def coForeign : Local :=
  { kind := .foreignInvestor, resources := false, noncaneUnit := false }

/-- A company under the law on foreign investment, which exploits natural resources. -/
def coForeignMine : Local :=
  { kind := .foreignInvestor, resources := true, noncaneUnit := false }

/-- A company of no kind apart, which exploits natural resources. -/
def coOrdinaryMine : Local :=
  { kind := .ordinary, resources := true, noncaneUnit := false }

/-- A state farm with most of its income from its farm products, which exploits natural resources.
-/
def coStateMine : Local :=
  { kind := .stateFarm, resources := true, noncaneUnit := false }

/-- A foreign company with no permanent establishment, which exploits natural resources. -/
def coAbroadMine : Local :=
  { kind := .nonresident, resources := true, noncaneUnit := false }

/-- A CPA or UBPC with most of its income from its farm products, in the terms of the budget laws'
exoneration of units outside the sugar-cane sector. -/
def coFarmUnit : Local :=
  { kind := .farmCoop, resources := false, noncaneUnit := true }

/-- A CPA or UBPC with most of its income from elsewhere, in the terms of the budget laws'
exoneration of units outside the sugar-cane sector. -/
def coMixedUnit : Local :=
  { kind := .mixedFarmCoop, resources := false, noncaneUnit := true }

/-- The standard company in 2025: 35 per cent, flat. -/
theorem standard_company_in_2025 :
    (cell.standard june2025).1 = "general-rate" ∧
    (cell.answer june2025 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The answer of 2025 rests on the budget law of that year and on Ley 113/2012. -/
theorem citations_of_2025 :
    (cell.standard june2025).2 =
      .determined pct35 [general2025, term2025, ceiling, payers] := by
  and_intros <;> rfl

/-- The standard company in 2026: 35 per cent, flat. -/
theorem standard_company_in_2026 :
    (cell.standard june2026).1 = "general-rate" ∧
    (cell.answer june2026 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The answer of 2026 rests on the budget law of that year and on Ley 113/2012. -/
theorem citations_of_2026 :
    (cell.standard june2026).2 =
      .determined pct35 [general2026, term2026, ceiling, payers] := by
  and_intros <;> rfl

/-- Before 2025 the rate waits for the budget law of the year. -/
theorem standard_company_in_2019_and_2024 :
    (cell.standard june2019).1 = "year-without-budget-law" ∧
    (cell.standard june2019).2 = .undetermined [budgets2013] ∧
    (cell.standard june2024).1 = "year-without-budget-law" ∧
    (cell.standard june2024).2 = .undetermined [budget2024] := by
  and_intros <;> rfl

/-- From 2027 the rate waits for a later budget law. -/
theorem standard_company_in_2027 :
    (cell.standard june2027).1 = "year-without-budget-law" ∧
    (cell.standard june2027).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- The cell's first day is inside it, and the day before is not. -/
theorem first_day_of_the_cell :
    (cell.standard { year := 2013, month := 1, day := 1 }).1 = "year-without-budget-law" ∧
    (cell.standard { year := 2012, month := 12, day := 31 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2012, month := 12, day := 31 }).2 = true := by
  and_intros <;> rfl

/-- The general rate starts on 1 January 2025. -/
theorem first_day_of_2025 :
    (cell.standard { year := 2024, month := 12, day := 31 }).1 = "year-without-budget-law" ∧
    (cell.standard { year := 2025, month := 1, day := 1 }).1 = "general-rate" := by
  and_intros <;> rfl

/-- Ley 174/2024 is cited to its last day, and Ley 181/2025 from its first. -/
theorem change_of_budget_law :
    (cell.standard { year := 2025, month := 12, day := 31 }).2 =
      .determined pct35 [general2025, term2025, ceiling, payers] ∧
    (cell.standard { year := 2026, month := 1, day := 1 }).2 =
      .determined pct35 [general2026, term2026, ceiling, payers] := by
  and_intros <;> rfl

/-- Ley 181/2025 ends on 31 December 2026. -/
theorem last_day_of_2026 :
    (cell.standard { year := 2026, month := 12, day := 31 }).1 = "general-rate" ∧
    (cell.standard { year := 2027, month := 1, day := 1 }).1 = "year-without-budget-law" := by
  and_intros <;> rfl

/-- A foreign company with no permanent establishment: 4 per cent, in 2025. -/
theorem no_establishment_in_2025 :
    (cell.fire june2025 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2025 coAbroad).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 4, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A foreign company with no permanent establishment: 4 per cent, in 2026. -/
theorem no_establishment_in_2026 :
    (cell.fire june2026 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2026 coAbroad).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 4, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The same class waits for the budget law in the years whose law is not held. -/
theorem no_establishment_without_budget_law :
    (cell.fire june2019 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2019 coAbroad).2 = .undetermined [budgets2013] ∧
    (cell.fire june2024 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2024 coAbroad).2 = .undetermined [budget2024] ∧
    (cell.fire june2027 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2027 coAbroad).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- A CPA or UBPC with most of its income from elsewhere: 17.5 per cent, in 2025. -/
theorem cooperative_with_other_income_in_2025 :
    (cell.fire june2025 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2025 coMixed).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- Ley 174/2024 settles the tax of agricultural cooperatives on their income of 2024 by Ley
113/2012, so the 17.5 per cent of that year is known, and that of the last day of 2023 is not. -/
theorem agricultural_cooperatives_in_2024 :
    (cell.fire june2024 coMixed) =
      ("cooperative-with-other-income",
        .determined pct175 [farmWho, farmTop, farmFixed, farmTotal, settled2024]) ∧
    (cell.fire june2024 coCredit) =
      ("credit-and-services-cooperative",
        .determined pct175 [farmWho, creditRate, settled2024]) ∧
    (cell.fire { year := 2023, month := 12, day := 31 } coCredit).2 =
      .undetermined [budgets2013] ∧
    (cell.fire { year := 2024, month := 1, day := 1 } coCredit).2.value? = some pct175 := by
  and_intros <;> rfl

/-- A CPA or UBPC with most of its income from elsewhere: 17.5 per cent, in 2026. -/
theorem cooperative_with_other_income_in_2026 :
    (cell.fire june2026 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2026 coMixed).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The same class waits for the budget law in the years whose law is not held. -/
theorem cooperative_with_other_income_without_budget_law :
    (cell.fire june2019 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2019 coMixed).2 = .undetermined [budgets2013] ∧
    (cell.fire june2027 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2027 coMixed).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- A CCS with most of its income from farm products or services: 17.5 per cent, in 2025. -/
theorem credit_and_services_cooperative_in_2025 :
    (cell.fire june2025 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2025 coCredit).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A CCS with most of its income from farm products or services: 17.5 per cent, in 2026. -/
theorem credit_and_services_cooperative_in_2026 :
    (cell.fire june2026 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2026 coCredit).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The same class waits for the budget law in the years whose law is not held. -/
theorem credit_and_services_cooperative_without_budget_law :
    (cell.fire june2019 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2019 coCredit).2 = .undetermined [budgets2013] ∧
    (cell.fire june2027 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2027 coCredit).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- A state farm with most of its income from its farm products: 17.5 per cent, in 2025. -/
theorem state_farm_in_2025 :
    (cell.fire june2025 coState).1 = "state-farm" ∧
    (cell.fire june2025 coState).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A state farm with most of its income from its farm products: 17.5 per cent, in 2026. -/
theorem state_farm_in_2026 :
    (cell.fire june2026 coState).1 = "state-farm" ∧
    (cell.fire june2026 coState).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The same class waits for the budget law in the years whose law is not held. -/
theorem state_farm_without_budget_law :
    (cell.fire june2019 coState).1 = "state-farm" ∧
    (cell.fire june2019 coState).2 = .undetermined [budgets2013] ∧
    (cell.fire june2024 coState).1 = "state-farm" ∧
    (cell.fire june2024 coState).2 = .undetermined [budget2024] ∧
    (cell.fire june2027 coState).1 = "state-farm" ∧
    (cell.fire june2027 coState).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- A body that article 101 exempts: no rate falls on it, in 2025 and 2026. -/
theorem exempt_body :
    (cell.fire june2025 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2025]) ∧
    (cell.fire june2026 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2026]) := by
  and_intros <;> rfl

/-- In the years whose budget law is not held, whether the exemption stood is open. -/
theorem exempt_body_without_budget_law :
    (cell.fire june2019 coExempt).1 = "exempt" ∧
    (cell.fire june2019 coExempt).2 = .undetermined [budgets2013] ∧
    (cell.fire june2024 coExempt).1 = "exempt" ∧
    (cell.fire june2024 coExempt).2 = .undetermined [budget2024] ∧
    (cell.fire june2027 coExempt).1 = "exempt" ∧
    (cell.fire june2027 coExempt).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- A company that pays on its gross income: the text gives rates the cell cannot write. -/
theorem gross_income :
    (cell.fire june2025 coGross).1 = "gross-income" ∧
    (cell.fire june2025 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire june2026 coGross).1 = "gross-income" ∧
    (cell.fire june2026 coGross).2 = .undetermined [grossForm] := by
  and_intros <;> rfl

/-- The same class, in the years whose budget law is not held. -/
theorem gross_income_without_budget_law :
    (cell.fire june2019 coGross).1 = "gross-income" ∧
    (cell.fire june2019 coGross).2 = .undetermined [budgets2013, grossForm] ∧
    (cell.fire june2024 coGross).1 = "gross-income" ∧
    (cell.fire june2024 coGross).2 = .undetermined [budget2024, grossForm] ∧
    (cell.fire june2027 coGross).1 = "gross-income" ∧
    (cell.fire june2027 coGross).2 = .undetermined [budgets2027, grossForm] := by
  and_intros <;> rfl

/-- A cooperative outside agriculture: the text gives a scale the cell cannot write. -/
theorem non_agricultural_cooperative :
    (cell.fire june2025 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2025 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2026 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2026 coWorkers).2 = .undetermined [coopForm] := by
  and_intros <;> rfl

/-- The same class, in the years whose budget law is not held. -/
theorem non_agricultural_cooperative_without_budget_law :
    (cell.fire june2019 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2019 coWorkers).2 = .undetermined [budgets2013, coopForm] ∧
    (cell.fire june2024 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2024 coWorkers).2 = .undetermined [budget2024, coopForm] ∧
    (cell.fire june2027 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2027 coWorkers).2 = .undetermined [budgets2027, coopForm] := by
  and_intros <;> rfl

/-- A CPA or UBPC with most of its income from its farm products: the text gives a scale the cell
cannot write. -/
theorem agricultural_cooperative :
    (cell.fire june2024 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2024 coFarm).2 = .undetermined [farmForm] ∧
    (cell.fire june2025 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2025 coFarm).2 = .undetermined [farmForm] ∧
    (cell.fire june2026 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2026 coFarm).2 = .undetermined [farmForm] := by
  and_intros <;> rfl

/-- The same class, in the years whose budget law is not held. -/
theorem agricultural_cooperative_without_budget_law :
    (cell.fire june2019 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2019 coFarm).2 = .undetermined [budgets2013, farmForm] ∧
    (cell.fire june2027 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2027 coFarm).2 = .undetermined [budgets2027, farmForm] := by
  and_intros <;> rfl

/-- Foreign investment waits for Ley 118 and, before 2025 and from 2027, for the budget law too. -/
theorem foreign_investment :
    (cell.fire june2019 coForeign).1 = "foreign-investment" ∧
    (cell.fire june2019 coForeign).2 = .undetermined [budgets2013, investBefore] ∧
    (cell.fire june2024 coForeign).1 = "foreign-investment" ∧
    (cell.fire june2024 coForeign).2 = .undetermined [budget2024, invest] ∧
    (cell.fire june2025 coForeign).1 = "foreign-investment" ∧
    (cell.fire june2025 coForeign).2 = .undetermined [invest] ∧
    (cell.fire june2026 coForeign).1 = "foreign-investment" ∧
    (cell.fire june2026 coForeign).2 = .undetermined [invest] ∧
    (cell.fire june2027 coForeign).1 = "foreign-investment" ∧
    (cell.fire june2027 coForeign).2 = .undetermined [budgets2027, invest] := by
  and_intros <;> rfl

/-- Foreign investment in natural resources waits for the decisions of the Council of Ministers
too. -/
theorem foreign_investment_in_resources :
    (cell.fire june2019 coForeignMine).2 = .undetermined [budgets2013, investBefore, council] ∧
    (cell.fire june2024 coForeignMine).2 = .undetermined [budget2024, invest, council] ∧
    (cell.fire june2025 coForeignMine).2 = .undetermined [invest, council] ∧
    (cell.fire june2026 coForeignMine).2 = .undetermined [invest, council] ∧
    (cell.fire june2027 coForeignMine).2 = .undetermined [budgets2027, invest, council] := by
  and_intros <;> rfl

/-- A company that exploits natural resources: the Council of Ministers may have raised its rate.
-/
theorem natural_resources :
    (cell.fire june2019 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2019 coOrdinaryMine).2 = .undetermined [budgets2013, council] ∧
    (cell.fire june2024 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2024 coOrdinaryMine).2 = .undetermined [budget2024, council] ∧
    (cell.fire june2025 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2025 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2026 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2026 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2027 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2027 coOrdinaryMine).2 = .undetermined [budgets2027, council] := by
  and_intros <;> rfl

/-- The other kinds keep their own rate where they exploit natural resources. -/
theorem other_kinds_in_resources :
    (cell.fire june2026 coStateMine).1 = "state-farm" ∧
    (cell.fire june2026 coAbroadMine).1 = "no-establishment" := by
  and_intros <;> rfl

/-- A cooperative unit outside the sugar-cane sector is exonerated for the operations of 2024,
whether its income comes from its products or from services tied to them. -/
theorem exonerated_unit_of_2024 :
    (cell.fire june2024 coFarmUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 70 of Ley 174/2024 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2024, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2024]) ∧
    (cell.fire june2024 coMixedUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 70 of Ley 174/2024 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2024, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2024]) := by
  and_intros <;> rfl

/-- A cooperative unit outside the sugar-cane sector is exonerated for the operations of 2025,
whether its income comes from its products or from services tied to them. -/
theorem exonerated_unit_of_2025 :
    (cell.fire june2025 coFarmUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 54 of Ley 181/2025 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2025, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2025]) ∧
    (cell.fire june2025 coMixedUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 54 of Ley 181/2025 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2025, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2025]) := by
  and_intros <;> rfl

/-- The exoneration starts with the operations of 2024 and ends with those of 2025: no text held
gives it for another year. -/
theorem exoneration_has_two_years :
    (cell.fire { year := 2023, month := 12, day := 31 } coFarmUnit).1 = "agricultural-cooperative" ∧
    (cell.fire { year := 2024, month := 1, day := 1 } coFarmUnit).1 =
      "exonerated-cooperative-unit" ∧
    (cell.fire { year := 2025, month := 12, day := 31 } coFarmUnit).1 =
      "exonerated-cooperative-unit" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coFarmUnit).1 = "agricultural-cooperative" ∧
    (cell.fire june2026 coMixedUnit).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

end OWL.World.CU.Cells.TaxCorporateIncomeRate
