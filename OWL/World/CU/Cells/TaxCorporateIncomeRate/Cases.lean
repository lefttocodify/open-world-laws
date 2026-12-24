import OWL.World.CU.Cells.TaxCorporateIncomeRate.Encoding

/-!
# Cuba's corporate income tax rate: cases

The standard company on days of every version, each kind of company to which the law gives an answer
of its own, and the days on which the versions meet.
-/

namespace OWL.World.CU.Cells.TaxCorporateIncomeRate

open OWL OWL.Topics.Tax.CorporateIncomeRate.V1

/-- A day in March 2014. -/
def march2014 : Date := { year := 2014, month := 3, day := 1 }

/-- A day in June 2019. -/
def june2019 : Date := { year := 2019, month := 6, day := 1 }

/-- A day in June 2023. -/
def june2023 : Date := { year := 2023, month := 6, day := 1 }

/-- A day in June 2024. -/
def june2024 : Date := { year := 2024, month := 6, day := 1 }

/-- A day in June 2025. -/
def june2025 : Date := { year := 2025, month := 6, day := 1 }

/-- A day in June 2026. -/
def june2026 : Date := { year := 2026, month := 6, day := 1 }

/-- A day in June 2027. -/
def june2027 : Date := { year := 2027, month := 6, day := 1 }

/-- A company of no kind apart. -/
def coOrdinary : Local :=
  { kind := .ordinary, resources := false, exemptYears := false, crop := .other }

/-- A body that article 101 exempts. -/
def coExempt : Local :=
  { kind := .exemptBody, resources := false, exemptYears := false, crop := .other }

/-- A company with the benefits of the law on foreign investment before Ley 118/2014. -/
def coEarlier : Local :=
  { kind := .earlierForeign, resources := false, exemptYears := false, crop := .other }

/-- A joint venture whose years of exemption have passed. -/
def coJoint : Local :=
  { kind := .association, resources := false, exemptYears := false, crop := .other }

/-- A foreign company with no permanent establishment. -/
def coAbroad : Local :=
  { kind := .nonresident, resources := false, exemptYears := false, crop := .other }

/-- A company that pays on its gross income. -/
def coGross : Local :=
  { kind := .grossIncome, resources := false, exemptYears := false, crop := .other }

/-- A new small company in its time of exoneration. -/
def coSmall : Local :=
  { kind := .newSmall, resources := false, exemptYears := false, crop := .other }

/-- A cooperative outside agriculture. -/
def coWorkers : Local :=
  { kind := .workerCoop, resources := false, exemptYears := false, crop := .other }

/-- A CPA with most of its income from its farm products. -/
def coFarm : Local :=
  { kind := .farmCoop, resources := false, exemptYears := false, crop := .other }

/-- A CPA with most of its income from elsewhere. -/
def coMixed : Local :=
  { kind := .mixedFarmCoop, resources := false, exemptYears := false, crop := .other }

/-- A CCS with most of its income from farm products or services. -/
def coCredit : Local :=
  { kind := .creditCoop, resources := false, exemptYears := false, crop := .other }

/-- A state farm with most of its income from its farm products. -/
def coState : Local :=
  { kind := .stateFarm, resources := false, exemptYears := false, crop := .other }

/-- A company of no kind apart, which exploits natural resources. -/
def coOrdinaryMine : Local :=
  { kind := .ordinary, resources := true, exemptYears := false, crop := .other }

/-- A company with the benefits of the earlier law, which exploits natural resources. -/
def coEarlierMine : Local :=
  { kind := .earlierForeign, resources := true, exemptYears := false, crop := .other }

/-- A joint venture past its years of exemption, which exploits natural resources. -/
def coJointMine : Local :=
  { kind := .association, resources := true, exemptYears := false, crop := .other }

/-- A joint venture in its first eight years. -/
def coJointNew : Local :=
  { kind := .association, resources := false, exemptYears := true, crop := .other }

/-- A joint venture in its first eight years, which exploits natural resources. -/
def coJointNewMine : Local :=
  { kind := .association, resources := true, exemptYears := true, crop := .other }

/-- A state farm that exploits natural resources. -/
def coStateMine : Local :=
  { kind := .stateFarm, resources := true, exemptYears := false, crop := .other }

/-- A UBPC with most of its income from its farm products, in the terms of the budget laws'
exoneration. -/
def coFarmUnit : Local :=
  { kind := .farmCoop, resources := false, exemptYears := false, crop := .noncane }

/-- A UBPC with most of its income from services tied to its products, in the terms of the budget
laws' exoneration. -/
def coMixedUnit : Local :=
  { kind := .mixedFarmCoop, resources := false, exemptYears := false, crop := .noncane }

/-- A UBPC of the sugar-cane sector with most of its income from its farm products. -/
def coFarmCane : Local :=
  { kind := .farmCoop, resources := false, exemptYears := false, crop := .cane }

/-- A UBPC of the sugar-cane sector with most of its income from elsewhere. -/
def coMixedCane : Local :=
  { kind := .mixedFarmCoop, resources := false, exemptYears := false, crop := .cane }

/-- The standard company in 2024: 35 per cent, flat. -/
theorem standard_company_in_2024 :
    (cell.standard june2024).1 = "general-rate" ∧
    (cell.answer june2024 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The answer of 2024 rests on the budget law of that year and on Ley 113/2012. -/
theorem citations_of_2024 :
    (cell.standard june2024).2 =
      .determined pct35 [general2024, term2024, ceiling, payers] := by
  and_intros <;> rfl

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

/-- Where the budget law of the year is not held, the rate waits for it. -/
theorem standard_company_without_budget_law :
    (cell.standard march2014).1 = "year-without-budget-law" ∧
    (cell.standard march2014).2 = .undetermined [budgets2013] ∧
    (cell.standard june2019).1 = "year-without-budget-law" ∧
    (cell.standard june2019).2 = .undetermined [budgets2014] ∧
    (cell.standard june2023).1 = "year-without-budget-law" ∧
    (cell.standard june2023).2 = .undetermined [budget2023] ∧
    (cell.standard june2027).1 = "year-without-budget-law" ∧
    (cell.standard june2027).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- The cell starts on 1 January 2013. -/
theorem first_day :
    (cell.standard { year := 2013, month := 1, day := 1 }).1 = "year-without-budget-law" := by
  and_intros <;> rfl

/-- The general rate is known from the first day of 2024 to the last of 2026. -/
theorem days_the_general_rate_starts_and_ends :
    (cell.standard { year := 2023, month := 12, day := 31 }).1 = "year-without-budget-law" ∧
    (cell.standard { year := 2024, month := 1, day := 1 }).1 = "general-rate" ∧
    (cell.standard { year := 2024, month := 12, day := 31 }).1 = "general-rate" ∧
    (cell.standard { year := 2025, month := 1, day := 1 }).1 = "general-rate" ∧
    (cell.standard { year := 2025, month := 12, day := 31 }).1 = "general-rate" ∧
    (cell.standard { year := 2026, month := 1, day := 1 }).1 = "general-rate" ∧
    (cell.standard { year := 2026, month := 12, day := 31 }).1 = "general-rate" ∧
    (cell.standard { year := 2027, month := 1, day := 1 }).1 = "year-without-budget-law" := by
  and_intros <;> rfl

/-- Each budget law is cited to its last day, and the next from its first. -/
theorem each_budget_law_rules_its_year :
    (cell.standard { year := 2024, month := 12, day := 31 }).2 =
      .determined pct35 [general2024, term2024, ceiling, payers] ∧
    (cell.standard { year := 2025, month := 1, day := 1 }).2 =
      .determined pct35 [general2025, term2025, ceiling, payers] ∧
    (cell.standard { year := 2025, month := 12, day := 31 }).2 =
      .determined pct35 [general2025, term2025, ceiling, payers] ∧
    (cell.standard { year := 2026, month := 1, day := 1 }).2 =
      .determined pct35 [general2026, term2026, ceiling, payers] := by
  and_intros <;> rfl

/-- A foreign company with no establishment: 4 per cent, in 2024. -/
theorem no_establishment_in_2024 :
    (cell.fire june2024 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2024 coAbroad).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 4, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A foreign company with no establishment: 4 per cent, in 2025. -/
theorem no_establishment_in_2025 :
    (cell.fire june2025 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2025 coAbroad).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 4, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A foreign company with no establishment: 4 per cent, in 2026. -/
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
    (cell.fire march2014 coAbroad).1 = "no-establishment" ∧
    (cell.fire march2014 coAbroad).2 = .undetermined [budgets2013] ∧
    (cell.fire june2019 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2019 coAbroad).2 = .undetermined [budgets2014] ∧
    (cell.fire june2023 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2023 coAbroad).2 = .undetermined [budget2023] ∧
    (cell.fire june2027 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2027 coAbroad).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- A state farm: 17.5 per cent, in 2024. -/
theorem state_farm_in_2024 :
    (cell.fire june2024 coState).1 = "state-farm" ∧
    (cell.fire june2024 coState).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A state farm: 17.5 per cent, in 2025. -/
theorem state_farm_in_2025 :
    (cell.fire june2025 coState).1 = "state-farm" ∧
    (cell.fire june2025 coState).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A state farm: 17.5 per cent, in 2026. -/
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
    (cell.fire march2014 coState).1 = "state-farm" ∧
    (cell.fire march2014 coState).2 = .undetermined [budgets2013] ∧
    (cell.fire june2019 coState).1 = "state-farm" ∧
    (cell.fire june2019 coState).2 = .undetermined [budgets2014] ∧
    (cell.fire june2023 coState).1 = "state-farm" ∧
    (cell.fire june2023 coState).2 = .undetermined [budget2023] ∧
    (cell.fire june2027 coState).1 = "state-farm" ∧
    (cell.fire june2027 coState).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- A CPA with most of its income from elsewhere: 17.5 per cent, in 2023. -/
theorem cooperative_with_other_income_in_2023 :
    (cell.fire june2023 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2023 coMixed).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A CPA with most of its income from elsewhere: 17.5 per cent, in 2024. -/
theorem cooperative_with_other_income_in_2024 :
    (cell.fire june2024 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2024 coMixed).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A CPA with most of its income from elsewhere: 17.5 per cent, in 2025. -/
theorem cooperative_with_other_income_in_2025 :
    (cell.fire june2025 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2025 coMixed).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A CPA with most of its income from elsewhere: 17.5 per cent, in 2026. -/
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
    (cell.fire march2014 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire march2014 coMixed).2 = .undetermined [budgets2013] ∧
    (cell.fire june2019 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2019 coMixed).2 = .undetermined [budgets2014] ∧
    (cell.fire june2027 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2027 coMixed).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- A CCS with most of its income from farming: 17.5 per cent, in 2023. -/
theorem credit_and_services_cooperative_in_2023 :
    (cell.fire june2023 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2023 coCredit).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A CCS with most of its income from farming: 17.5 per cent, in 2024. -/
theorem credit_and_services_cooperative_in_2024 :
    (cell.fire june2024 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2024 coCredit).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A CCS with most of its income from farming: 17.5 per cent, in 2025. -/
theorem credit_and_services_cooperative_in_2025 :
    (cell.fire june2025 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2025 coCredit).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 175, den := 1000 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A CCS with most of its income from farming: 17.5 per cent, in 2026. -/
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
    (cell.fire march2014 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire march2014 coCredit).2 = .undetermined [budgets2013] ∧
    (cell.fire june2019 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2019 coCredit).2 = .undetermined [budgets2014] ∧
    (cell.fire june2027 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2027 coCredit).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- A joint venture past its years of exemption: 15 per cent, in 2024. -/
theorem joint_venture_in_2024 :
    (cell.fire june2024 coJoint).1 = "international-association" ∧
    (cell.fire june2024 coJoint).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 15, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A joint venture in its first eight years is exempt in 2024, whether or not it exploits natural
resources. -/
theorem new_joint_venture_in_2024 :
    (cell.fire june2024 coJointNew) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2024]) ∧
    (cell.fire june2024 coJointNewMine) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2024]) := by
  and_intros <;> rfl

/-- A joint venture past its years of exemption: 15 per cent, in 2025. -/
theorem joint_venture_in_2025 :
    (cell.fire june2025 coJoint).1 = "international-association" ∧
    (cell.fire june2025 coJoint).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 15, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A joint venture in its first eight years is exempt in 2025, whether or not it exploits natural
resources. -/
theorem new_joint_venture_in_2025 :
    (cell.fire june2025 coJointNew) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2025]) ∧
    (cell.fire june2025 coJointNewMine) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2025]) := by
  and_intros <;> rfl

/-- A joint venture past its years of exemption: 15 per cent, in 2026. -/
theorem joint_venture_in_2026 :
    (cell.fire june2026 coJoint).1 = "international-association" ∧
    (cell.fire june2026 coJoint).2.value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 15, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- A joint venture in its first eight years is exempt in 2026, whether or not it exploits natural
resources. -/
theorem new_joint_venture_in_2026 :
    (cell.fire june2026 coJointNew) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2026]) ∧
    (cell.fire june2026 coJointNewMine) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2026]) := by
  and_intros <;> rfl

/-- Where it exploits natural resources, the Council of Ministers may have raised the 15 per cent.
-/
theorem joint_venture_in_resources :
    (cell.fire june2019 coJointMine).1 = "international-association" ∧
    (cell.fire june2019 coJointMine).2 = .undetermined [budgets2014, raisedJoint] ∧
    (cell.fire june2023 coJointMine).1 = "international-association" ∧
    (cell.fire june2023 coJointMine).2 = .undetermined [budget2023, raisedJoint] ∧
    (cell.fire june2024 coJointMine).1 = "international-association" ∧
    (cell.fire june2024 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2025 coJointMine).1 = "international-association" ∧
    (cell.fire june2025 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2026 coJointMine).1 = "international-association" ∧
    (cell.fire june2026 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2027 coJointMine).1 = "international-association" ∧
    (cell.fire june2027 coJointMine).2 = .undetermined [budgets2027, raisedJoint] := by
  and_intros <;> rfl

/-- A joint venture waits for the budget law in the years whose law is not held. -/
theorem joint_venture_without_budget_law :
    (cell.fire june2019 coJoint).1 = "international-association" ∧
    (cell.fire june2019 coJoint).2 = .undetermined [budgets2014] ∧
    (cell.fire june2019 coJointNew).1 = "new-international-association" ∧
    (cell.fire june2019 coJointNew).2 = .undetermined [budgets2014] ∧
    (cell.fire june2023 coJoint).1 = "international-association" ∧
    (cell.fire june2023 coJoint).2 = .undetermined [budget2023] ∧
    (cell.fire june2023 coJointNew).1 = "new-international-association" ∧
    (cell.fire june2023 coJointNew).2 = .undetermined [budget2023] ∧
    (cell.fire june2027 coJoint).1 = "international-association" ∧
    (cell.fire june2027 coJoint).2 = .undetermined [budgets2027] ∧
    (cell.fire june2027 coJointNew).1 = "new-international-association" ∧
    (cell.fire june2027 coJointNew).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- Until 27 June 2014 the law on foreign investment is another, which is not held. Ley 118/2014 is
held from the next day. -/
theorem days_ley_118_starts :
    (cell.fire { year := 2014, month := 6, day := 27 } coJoint).1 =
      "earlier-foreign-investment" ∧
    (cell.fire { year := 2014, month := 6, day := 28 } coJoint).1 =
      "international-association" ∧
    (cell.fire { year := 2014, month := 6, day := 27 } coJoint).2 =
      .undetermined [budgets2013, investBefore] ∧
    (cell.fire { year := 2014, month := 6, day := 28 } coJoint).2 =
      .undetermined [budgets2014] := by
  and_intros <;> rfl

/-- The benefits of the earlier law go on, and that law is not held. -/
theorem earlier_foreign_investment :
    (cell.fire march2014 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire march2014 coEarlier).2 = .undetermined [budgets2013, investBefore] ∧
    (cell.fire june2019 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2019 coEarlier).2 = .undetermined [budgets2014, kept] ∧
    (cell.fire june2023 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2023 coEarlier).2 = .undetermined [budget2023, kept] ∧
    (cell.fire june2024 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2024 coEarlier).2 = .undetermined [kept] ∧
    (cell.fire june2025 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2025 coEarlier).2 = .undetermined [kept] ∧
    (cell.fire june2026 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2026 coEarlier).2 = .undetermined [kept] ∧
    (cell.fire june2027 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2027 coEarlier).2 = .undetermined [budgets2027, kept] := by
  and_intros <;> rfl

/-- The same company, where it exploits natural resources. -/
theorem earlier_foreign_investment_in_resources :
    (cell.fire march2014 coEarlierMine).2 = .undetermined [budgets2013, investBefore, council] ∧
    (cell.fire june2019 coEarlierMine).2 = .undetermined [budgets2014, kept, council] ∧
    (cell.fire june2023 coEarlierMine).2 = .undetermined [budget2023, kept, council] ∧
    (cell.fire june2024 coEarlierMine).2 = .undetermined [kept, council] ∧
    (cell.fire june2025 coEarlierMine).2 = .undetermined [kept, council] ∧
    (cell.fire june2026 coEarlierMine).2 = .undetermined [kept, council] ∧
    (cell.fire june2027 coEarlierMine).2 = .undetermined [budgets2027, kept, council] := by
  and_intros <;> rfl

/-- A body that article 101 exempts: no rate falls on it in 2024. -/
theorem exempt_body_in_2024 :
    (cell.fire june2024 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2024]) := by
  and_intros <;> rfl

/-- A body that article 101 exempts: no rate falls on it in 2025. -/
theorem exempt_body_in_2025 :
    (cell.fire june2025 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2025]) := by
  and_intros <;> rfl

/-- A body that article 101 exempts: no rate falls on it in 2026. -/
theorem exempt_body_in_2026 :
    (cell.fire june2026 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2026]) := by
  and_intros <;> rfl

/-- The same bodies, in the years whose budget law is not held. -/
theorem exempt_body_without_budget_law :
    (cell.fire march2014 coExempt).1 = "exempt" ∧
    (cell.fire march2014 coExempt).2 = .undetermined [budgets2013] ∧
    (cell.fire june2019 coExempt).1 = "exempt" ∧
    (cell.fire june2019 coExempt).2 = .undetermined [budgets2014] ∧
    (cell.fire june2023 coExempt).1 = "exempt" ∧
    (cell.fire june2023 coExempt).2 = .undetermined [budget2023] ∧
    (cell.fire june2027 coExempt).1 = "exempt" ∧
    (cell.fire june2027 coExempt).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- A company that pays on its gross income: the text gives the rate, on another base. -/
theorem gross_income :
    (cell.fire march2014 coGross).1 = "gross-income" ∧
    (cell.fire march2014 coGross).2 = .undetermined [budgets2013, grossForm] ∧
    (cell.fire june2019 coGross).1 = "gross-income" ∧
    (cell.fire june2019 coGross).2 = .undetermined [budgets2014, grossForm] ∧
    (cell.fire june2023 coGross).1 = "gross-income" ∧
    (cell.fire june2023 coGross).2 = .undetermined [budget2023, grossForm] ∧
    (cell.fire june2024 coGross).1 = "gross-income" ∧
    (cell.fire june2024 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire june2025 coGross).1 = "gross-income" ∧
    (cell.fire june2025 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire june2026 coGross).1 = "gross-income" ∧
    (cell.fire june2026 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire june2027 coGross).1 = "gross-income" ∧
    (cell.fire june2027 coGross).2 = .undetermined [budgets2027, grossForm] := by
  and_intros <;> rfl

/-- A cooperative outside agriculture: the text gives a scale by member. -/
theorem non_agricultural_cooperative :
    (cell.fire march2014 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire march2014 coWorkers).2 = .undetermined [budgets2013, coopForm] ∧
    (cell.fire june2019 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2019 coWorkers).2 = .undetermined [budgets2014, coopForm] ∧
    (cell.fire june2023 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2023 coWorkers).2 = .undetermined [budget2023, coopForm] ∧
    (cell.fire june2024 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2024 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2025 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2025 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2026 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2026 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2027 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2027 coWorkers).2 = .undetermined [budgets2027, coopForm] := by
  and_intros <;> rfl

/-- A CPA with most of its income from its farm products: the text gives a scale by member. -/
theorem agricultural_cooperative :
    (cell.fire march2014 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire march2014 coFarm).2 = .undetermined [budgets2013, farmForm] ∧
    (cell.fire june2019 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2019 coFarm).2 = .undetermined [budgets2014, farmForm] ∧
    (cell.fire june2023 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2023 coFarm).2 = .undetermined [farmForm] ∧
    (cell.fire june2024 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2024 coFarm).2 = .undetermined [farmForm] ∧
    (cell.fire june2025 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2025 coFarm).2 = .undetermined [farmForm] ∧
    (cell.fire june2026 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2026 coFarm).2 = .undetermined [farmForm] ∧
    (cell.fire june2027 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2027 coFarm).2 = .undetermined [budgets2027, farmForm] := by
  and_intros <;> rfl

/-- A company that exploits natural resources: the Council of Ministers may have raised its rate.
-/
theorem natural_resources :
    (cell.fire march2014 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire march2014 coOrdinaryMine).2 = .undetermined [budgets2013, council] ∧
    (cell.fire june2019 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2019 coOrdinaryMine).2 = .undetermined [budgets2014, council] ∧
    (cell.fire june2023 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2023 coOrdinaryMine).2 = .undetermined [budget2023, council] ∧
    (cell.fire june2024 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2024 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2025 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2025 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2026 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2026 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2027 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2027 coOrdinaryMine).2 = .undetermined [budgets2027, council] := by
  and_intros <;> rfl

/-- A new small company was exonerated until the end of 2023, by a provision that is not held. From
2024 it has the general rate. -/
theorem new_small_company :
    (cell.fire march2014 coSmall).1 = "new-small-company" ∧
    (cell.fire march2014 coSmall).2 = .undetermined [budgets2013, newCompanies] ∧
    (cell.fire june2019 coSmall).1 = "new-small-company" ∧
    (cell.fire june2019 coSmall).2 = .undetermined [budgets2014, newCompanies] ∧
    (cell.fire june2023 coSmall).1 = "new-small-company" ∧
    (cell.fire june2023 coSmall).2 = .undetermined [budget2023, newCompanies] ∧
    (cell.fire { year := 2023, month := 12, day := 31 } coSmall).1 = "new-small-company" ∧
    (cell.fire { year := 2024, month := 1, day := 1 } coSmall).1 = "general-rate" := by
  and_intros <;> rfl

/-- A state farm keeps its own rate where it exploits natural resources. -/
theorem state_farm_in_resources :
    (cell.fire june2026 coStateMine).1 = "state-farm" ∧
    (cell.fire june2026 coStateMine).2.value? = some pct175 := by
  and_intros <;> rfl

/-- Article 74 of Ley 164/2023 does not name the units of the sugar-cane sector, so they wait for
the budget law for 2023. Article 72 of Ley 174/2024 names every unit. -/
theorem cane_unit_in_2023 :
    (cell.fire june2023 coFarmCane).2 = .undetermined [budget2023, farmForm] ∧
    (cell.fire june2023 coMixedCane).2 = .undetermined [budget2023] ∧
    (cell.fire june2024 coFarmCane).2 = .undetermined [farmForm] ∧
    (cell.fire june2024 coMixedCane).2.value? = some pct175 := by
  and_intros <;> rfl

/-- A cooperative unit outside the sugar-cane sector is exonerated for the operations of 2023,
whether its income comes from its products or from services tied to them. -/
theorem exonerated_unit_of_2023 :
    (cell.fire june2023 coFarmUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 72 of Ley 164/2023 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2023, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2023]) ∧
    (cell.fire june2023 coMixedUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 72 of Ley 164/2023 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2023, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2023]) := by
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

/-- The exoneration starts with the operations of 2023 and ends with those of 2025: no text held
gives it for another year. -/
theorem exoneration_has_three_years :
    (cell.fire { year := 2022, month := 12, day := 31 } coFarmUnit).1 =
      "agricultural-cooperative" ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coFarmUnit).1 =
      "exonerated-cooperative-unit" ∧
    (cell.fire { year := 2025, month := 12, day := 31 } coFarmUnit).1 =
      "exonerated-cooperative-unit" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coFarmUnit).1 =
      "agricultural-cooperative" ∧
    (cell.fire june2026 coMixedUnit).2.value? = some pct175 := by
  and_intros <;> rfl

end OWL.World.CU.Cells.TaxCorporateIncomeRate
