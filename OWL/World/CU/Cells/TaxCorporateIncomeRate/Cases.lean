import OWL.World.CU.Cells.TaxCorporateIncomeRate.Encoding

/-!
# Cuba's corporate income tax rate: cases

The standard company on days of every version, each kind of company to which the law gives an answer
of its own, and the days on which the versions meet.
-/

namespace OWL.World.CU.Cells.TaxCorporateIncomeRate

open OWL OWL.Topics.Tax.CorporateIncomeRate.V1

/-- A day in June 2013. -/
def june2013 : Date := { year := 2013, month := 6, day := 1 }

/-- A day in March 2014, before Ley 118/2014. -/
def march2014 : Date := { year := 2014, month := 3, day := 1 }

/-- A day in October 2014, with Ley 118/2014 in force. -/
def october2014 : Date := { year := 2014, month := 10, day := 1 }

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

/-- A day in October 2021. -/
def october2021 : Date := { year := 2021, month := 10, day := 1 }

/-- A day in June 2022. -/
def june2022 : Date := { year := 2022, month := 6, day := 1 }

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
  { kind := .ordinary, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A body that article 101 exempts. -/
def coExempt : Local :=
  { kind := .exemptBody, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A company with a benefit of its own by the law on foreign investment before Ley 118/2014. -/
def coEarlier : Local :=
  { kind := .earlierForeign, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A joint venture from before Ley 118/2014 with no benefit of its own. -/
def coOld : Local :=
  { kind := .earlierAssociation, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A joint venture from before Ley 118/2014 with no benefit of its own, which exploits natural
resources. -/
def coOldMine : Local :=
  { kind := .earlierAssociation, resources := true, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A joint venture whose years of exemption have passed. -/
def coJoint : Local :=
  { kind := .association, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A foreign company with no permanent establishment. -/
def coAbroad : Local :=
  { kind := .nonresident, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A company that pays on its gross income. -/
def coGross : Local :=
  { kind := .grossIncome, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A new cooperative outside agriculture, or from 18 September 2021 a new small company, in its
time of exemption. -/
def coSmall : Local :=
  { kind := .newSmall, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A small company in the month in which it registers as a taxpayer. -/
def coRegistering : Local :=
  { kind := .registering, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A cooperative outside agriculture. -/
def coWorkers : Local :=
  { kind := .workerCoop, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A cooperative outside agriculture with capped prices and a reduction in the tax. -/
def coCapped : Local :=
  { kind := .cappedCoop, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A CPA with most of its income from its farm products. -/
def coFarm : Local :=
  { kind := .farmCoop, resources := false, exemptYears := false, unit := false
    cane := false, tied := true }

/-- A CPA with most of its income from elsewhere. -/
def coMixed : Local :=
  { kind := .mixedFarmCoop, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A CCS with most of its income from farm products or services. -/
def coCredit : Local :=
  { kind := .creditCoop, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A CCS with most of its income from elsewhere. -/
def coCreditOther : Local :=
  { kind := .otherCreditCoop, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A CPA of the sugar-cane sector with most of its income from its farm products. -/
def coCaneFarm : Local :=
  { kind := .farmCoop, resources := false, exemptYears := false, unit := false
    cane := true, tied := true }

/-- A CPA of the sugar-cane sector with most of its income from elsewhere, not tied to its products.
-/
def coCaneMixed : Local :=
  { kind := .mixedFarmCoop, resources := false, exemptYears := false, unit := false
    cane := true, tied := false }

/-- A UBPC outside the sugar-cane sector with most of its income from elsewhere, not tied to its
products. -/
def coLooseUnit : Local :=
  { kind := .mixedFarmCoop, resources := false, exemptYears := false, unit := true
    cane := false, tied := false }

/-- A state farm with most of its income from its farm products. -/
def coState : Local :=
  { kind := .stateFarm, resources := false, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A company of no kind apart, which exploits natural resources. -/
def coOrdinaryMine : Local :=
  { kind := .ordinary, resources := true, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A company with a benefit of its own by the earlier law, which exploits natural resources. -/
def coEarlierMine : Local :=
  { kind := .earlierForeign, resources := true, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A joint venture past its years of exemption, which exploits natural resources. -/
def coJointMine : Local :=
  { kind := .association, resources := true, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A joint venture in its first eight years. -/
def coJointNew : Local :=
  { kind := .association, resources := false, exemptYears := true, unit := false
    cane := false, tied := false }

/-- A joint venture in its first eight years, which exploits natural resources. -/
def coJointNewMine : Local :=
  { kind := .association, resources := true, exemptYears := true, unit := false
    cane := false, tied := false }

/-- A state farm that exploits natural resources. -/
def coStateMine : Local :=
  { kind := .stateFarm, resources := true, exemptYears := false, unit := false
    cane := false, tied := false }

/-- A UBPC with most of its income from its farm products, in the terms of the budget laws'
exoneration. -/
def coFarmUnit : Local :=
  { kind := .farmCoop, resources := false, exemptYears := false, unit := true
    cane := false, tied := true }

/-- A UBPC with most of its income from services tied to its products, in the terms of the budget
laws' exoneration. -/
def coMixedUnit : Local :=
  { kind := .mixedFarmCoop, resources := false, exemptYears := false, unit := true
    cane := false, tied := true }

/-- A UBPC of the sugar-cane sector with most of its income from its farm products. -/
def coFarmCane : Local :=
  { kind := .farmCoop, resources := false, exemptYears := false, unit := true
    cane := true, tied := true }

/-- A UBPC of the sugar-cane sector with most of its income from elsewhere. -/
def coMixedCane : Local :=
  { kind := .mixedFarmCoop, resources := false, exemptYears := false, unit := true
    cane := true, tied := false }

/-- The standard company in 2013: 35 per cent, flat, by the budget law for 2013. -/
theorem standard_company_in_2013 :
    (cell.standard june2013).1 = "general-rate" ∧
    (cell.standard june2013).2 =
      .determined pct35 [general2013, term2013, ceiling, payers, force2013] ∧
    (cell.answer june2013 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The classes with a rate of their own in 2013, by Ley 113/2012. -/
theorem rates_of_the_classes_in_2013 :
    (cell.fire june2013 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2013 coAbroad).2.value? = some pct4 ∧
    (cell.fire june2013 coState).1 = "state-farm" ∧
    (cell.fire june2013 coState).2.value? = some pct175 ∧
    (cell.fire june2013 coMixedCane).1 = "cooperative-with-other-income" ∧
    (cell.fire june2013 coMixedCane).2.value? = some pct175 := by
  and_intros <;> rfl

/-- The standard company in early 2014: 35 per cent, flat, by the budget law for 2014. -/
theorem standard_company_in_early_2014 :
    (cell.standard march2014).1 = "general-rate" ∧
    (cell.standard march2014).2 =
      .determined pct35 [general2014, term2014, ceiling, payers] ∧
    (cell.answer march2014 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The classes with a rate of their own in early 2014, by Ley 113/2012. -/
theorem rates_of_the_classes_in_early_2014 :
    (cell.fire march2014 coAbroad).1 = "no-establishment" ∧
    (cell.fire march2014 coAbroad).2.value? = some pct4 ∧
    (cell.fire march2014 coState).1 = "state-farm" ∧
    (cell.fire march2014 coState).2.value? = some pct175 ∧
    (cell.fire march2014 coMixedCane).1 = "cooperative-with-other-income" ∧
    (cell.fire march2014 coMixedCane).2.value? = some pct175 ∧
    (cell.fire march2014 coCreditOther).1 = "general-rate" ∧
    (cell.fire march2014 coCreditOther).2.value? = some pct35 := by
  and_intros <;> rfl

/-- The standard company in late 2014: 35 per cent, flat, by the budget law for 2014. -/
theorem standard_company_in_late_2014 :
    (cell.standard october2014).1 = "general-rate" ∧
    (cell.standard october2014).2 =
      .determined pct35 [general2014, term2014, ceiling, payers] ∧
    (cell.answer october2014 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The classes with a rate of their own in late 2014, by Ley 113/2012 and Ley 118/2014. -/
theorem rates_of_the_classes_in_late_2014 :
    (cell.fire october2014 coAbroad).1 = "no-establishment" ∧
    (cell.fire october2014 coAbroad).2.value? = some pct4 ∧
    (cell.fire october2014 coState).1 = "state-farm" ∧
    (cell.fire october2014 coState).2.value? = some pct175 ∧
    (cell.fire october2014 coMixedCane).1 = "cooperative-with-other-income" ∧
    (cell.fire october2014 coMixedCane).2.value? = some pct175 ∧
    (cell.fire october2014 coCreditOther).1 = "general-rate" ∧
    (cell.fire october2014 coCreditOther).2.value? = some pct35 ∧
    (cell.fire october2014 coJoint).1 = "international-association" ∧
    (cell.fire october2014 coJoint).2.value? = some pct15 := by
  and_intros <;> rfl

/-- The standard company in 2015: 35 per cent, flat, by the budget law for 2015. -/
theorem standard_company_in_2015 :
    (cell.standard june2015).1 = "general-rate" ∧
    (cell.standard june2015).2 =
      .determined pct35 [general2015, term2015, ceiling, payers] ∧
    (cell.answer june2015 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The classes with a rate of their own in 2015, by Ley 113/2012 and Ley 118/2014. -/
theorem rates_of_the_classes_in_2015 :
    (cell.fire june2015 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2015 coAbroad).2.value? = some pct4 ∧
    (cell.fire june2015 coState).1 = "state-farm" ∧
    (cell.fire june2015 coState).2.value? = some pct175 ∧
    (cell.fire june2015 coMixedCane).1 = "cooperative-with-other-income" ∧
    (cell.fire june2015 coMixedCane).2.value? = some pct175 ∧
    (cell.fire june2015 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2015 coMixed).2.value? = some pct175 ∧
    (cell.fire june2015 coLooseUnit).1 = "cooperative-with-other-income" ∧
    (cell.fire june2015 coLooseUnit).2.value? = some pct175 ∧
    (cell.fire june2015 coCreditOther).1 = "general-rate" ∧
    (cell.fire june2015 coCreditOther).2.value? = some pct35 ∧
    (cell.fire june2015 coJoint).1 = "international-association" ∧
    (cell.fire june2015 coJoint).2.value? = some pct15 := by
  and_intros <;> rfl

/-- The standard company in 2016: 35 per cent, flat, by the budget law for 2016. -/
theorem standard_company_in_2016 :
    (cell.standard june2016).1 = "general-rate" ∧
    (cell.standard june2016).2 =
      .determined pct35 [general2016, term2016, ceiling, payers] ∧
    (cell.answer june2016 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The classes with a rate of their own in 2016, by Ley 113/2012 and Ley 118/2014. -/
theorem rates_of_the_classes_in_2016 :
    (cell.fire june2016 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2016 coAbroad).2.value? = some pct4 ∧
    (cell.fire june2016 coState).1 = "state-farm" ∧
    (cell.fire june2016 coState).2.value? = some pct175 ∧
    (cell.fire june2016 coMixedCane).1 = "cooperative-with-other-income" ∧
    (cell.fire june2016 coMixedCane).2.value? = some pct175 ∧
    (cell.fire june2016 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2016 coMixed).2.value? = some pct175 ∧
    (cell.fire june2016 coLooseUnit).1 = "cooperative-with-other-income" ∧
    (cell.fire june2016 coLooseUnit).2.value? = some pct175 ∧
    (cell.fire june2016 coCreditOther).1 = "general-rate" ∧
    (cell.fire june2016 coCreditOther).2.value? = some pct35 ∧
    (cell.fire june2016 coJoint).1 = "international-association" ∧
    (cell.fire june2016 coJoint).2.value? = some pct15 := by
  and_intros <;> rfl

/-- The standard company in 2017: 35 per cent, flat, by the budget law for 2017. -/
theorem standard_company_in_2017 :
    (cell.standard june2017).1 = "general-rate" ∧
    (cell.standard june2017).2 =
      .determined pct35 [general2017, term2017, ceiling, payers] ∧
    (cell.answer june2017 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The classes with a rate of their own in 2017, by Ley 113/2012 and Ley 118/2014. -/
theorem rates_of_the_classes_in_2017 :
    (cell.fire june2017 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2017 coAbroad).2.value? = some pct4 ∧
    (cell.fire june2017 coState).1 = "state-farm" ∧
    (cell.fire june2017 coState).2.value? = some pct175 ∧
    (cell.fire june2017 coMixedCane).1 = "cooperative-with-other-income" ∧
    (cell.fire june2017 coMixedCane).2.value? = some pct175 ∧
    (cell.fire june2017 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2017 coMixed).2.value? = some pct175 ∧
    (cell.fire june2017 coLooseUnit).1 = "cooperative-with-other-income" ∧
    (cell.fire june2017 coLooseUnit).2.value? = some pct175 ∧
    (cell.fire june2017 coCreditOther).1 = "general-rate" ∧
    (cell.fire june2017 coCreditOther).2.value? = some pct35 ∧
    (cell.fire june2017 coJoint).1 = "international-association" ∧
    (cell.fire june2017 coJoint).2.value? = some pct15 := by
  and_intros <;> rfl

/-- The standard company in 2018: 35 per cent, flat, by the budget law for 2018. -/
theorem standard_company_in_2018 :
    (cell.standard june2018).1 = "general-rate" ∧
    (cell.standard june2018).2 =
      .determined pct35 [general2018, term2018, ceiling, payers] ∧
    (cell.answer june2018 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The classes with a rate of their own in 2018, by Ley 113/2012 and Ley 118/2014. -/
theorem rates_of_the_classes_in_2018 :
    (cell.fire june2018 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2018 coAbroad).2.value? = some pct4 ∧
    (cell.fire june2018 coState).1 = "state-farm" ∧
    (cell.fire june2018 coState).2.value? = some pct175 ∧
    (cell.fire june2018 coMixedCane).1 = "cooperative-with-other-income" ∧
    (cell.fire june2018 coMixedCane).2.value? = some pct175 ∧
    (cell.fire june2018 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2018 coMixed).2.value? = some pct175 ∧
    (cell.fire june2018 coLooseUnit).1 = "cooperative-with-other-income" ∧
    (cell.fire june2018 coLooseUnit).2.value? = some pct175 ∧
    (cell.fire june2018 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2018 coCredit).2.value? = some pct175 ∧
    (cell.fire june2018 coCreditOther).1 = "general-rate" ∧
    (cell.fire june2018 coCreditOther).2.value? = some pct35 ∧
    (cell.fire june2018 coJoint).1 = "international-association" ∧
    (cell.fire june2018 coJoint).2.value? = some pct15 := by
  and_intros <;> rfl

/-- The standard company in 2019: 35 per cent, flat, by the budget law for 2019. -/
theorem standard_company_in_2019 :
    (cell.standard june2019).1 = "general-rate" ∧
    (cell.standard june2019).2 =
      .determined pct35 [general2019, term2019, ceiling, payers] ∧
    (cell.answer june2019 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The classes with a rate of their own in 2019, by Ley 113/2012 and Ley 118/2014. -/
theorem rates_of_the_classes_in_2019 :
    (cell.fire june2019 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2019 coAbroad).2.value? = some pct4 ∧
    (cell.fire june2019 coState).1 = "state-farm" ∧
    (cell.fire june2019 coState).2.value? = some pct175 ∧
    (cell.fire june2019 coMixedCane).1 = "cooperative-with-other-income" ∧
    (cell.fire june2019 coMixedCane).2.value? = some pct175 ∧
    (cell.fire june2019 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2019 coMixed).2.value? = some pct175 ∧
    (cell.fire june2019 coLooseUnit).1 = "cooperative-with-other-income" ∧
    (cell.fire june2019 coLooseUnit).2.value? = some pct175 ∧
    (cell.fire june2019 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2019 coCredit).2.value? = some pct175 ∧
    (cell.fire june2019 coCreditOther).1 = "general-rate" ∧
    (cell.fire june2019 coCreditOther).2.value? = some pct35 ∧
    (cell.fire june2019 coJoint).1 = "international-association" ∧
    (cell.fire june2019 coJoint).2.value? = some pct15 := by
  and_intros <;> rfl

/-- The standard company in 2020: 35 per cent, flat, by the budget law for 2020. -/
theorem standard_company_in_2020 :
    (cell.standard june2020).1 = "general-rate" ∧
    (cell.standard june2020).2 =
      .determined pct35 [general2020, term2020, ceiling, payers] ∧
    (cell.answer june2020 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The classes with a rate of their own in 2020, by Ley 113/2012 and Ley 118/2014. -/
theorem rates_of_the_classes_in_2020 :
    (cell.fire june2020 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2020 coAbroad).2.value? = some pct4 ∧
    (cell.fire june2020 coState).1 = "state-farm" ∧
    (cell.fire june2020 coState).2.value? = some pct175 ∧
    (cell.fire june2020 coMixedCane).1 = "cooperative-with-other-income" ∧
    (cell.fire june2020 coMixedCane).2.value? = some pct175 ∧
    (cell.fire june2020 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2020 coMixed).2.value? = some pct175 ∧
    (cell.fire june2020 coLooseUnit).1 = "cooperative-with-other-income" ∧
    (cell.fire june2020 coLooseUnit).2.value? = some pct175 ∧
    (cell.fire june2020 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2020 coCredit).2.value? = some pct175 ∧
    (cell.fire june2020 coCreditOther).1 = "general-rate" ∧
    (cell.fire june2020 coCreditOther).2.value? = some pct35 ∧
    (cell.fire june2020 coJoint).1 = "international-association" ∧
    (cell.fire june2020 coJoint).2.value? = some pct15 := by
  and_intros <;> rfl

/-- The standard company in 2021: 35 per cent, flat, by the budget law for 2021. -/
theorem standard_company_in_2021 :
    (cell.standard june2021).1 = "general-rate" ∧
    (cell.standard june2021).2 =
      .determined pct35 [general2021, term2021, ceiling, payers] ∧
    (cell.answer june2021 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The classes with a rate of their own in 2021, by Ley 113/2012 and Ley 118/2014. -/
theorem rates_of_the_classes_in_2021 :
    (cell.fire june2021 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2021 coAbroad).2.value? = some pct4 ∧
    (cell.fire june2021 coState).1 = "state-farm" ∧
    (cell.fire june2021 coState).2.value? = some pct175 ∧
    (cell.fire june2021 coMixedCane).1 = "cooperative-with-other-income" ∧
    (cell.fire june2021 coMixedCane).2.value? = some pct175 ∧
    (cell.fire june2021 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2021 coMixed).2.value? = some pct175 ∧
    (cell.fire june2021 coLooseUnit).1 = "cooperative-with-other-income" ∧
    (cell.fire june2021 coLooseUnit).2.value? = some pct175 ∧
    (cell.fire june2021 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2021 coCredit).2.value? = some pct175 ∧
    (cell.fire june2021 coCreditOther).1 = "general-rate" ∧
    (cell.fire june2021 coCreditOther).2.value? = some pct35 ∧
    (cell.fire june2021 coJoint).1 = "international-association" ∧
    (cell.fire june2021 coJoint).2.value? = some pct15 := by
  and_intros <;> rfl

/-- The same classes from 18 September 2021, by Ley 113/2012 and Ley 118/2014. -/
theorem rates_of_the_classes_in_late_2021 :
    (cell.fire october2021 coAbroad).1 = "no-establishment" ∧
    (cell.fire october2021 coAbroad).2.value? = some pct4 ∧
    (cell.fire october2021 coState).1 = "state-farm" ∧
    (cell.fire october2021 coState).2.value? = some pct175 ∧
    (cell.fire october2021 coMixedCane).1 = "cooperative-with-other-income" ∧
    (cell.fire october2021 coMixedCane).2.value? = some pct175 ∧
    (cell.fire october2021 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire october2021 coMixed).2.value? = some pct175 ∧
    (cell.fire october2021 coLooseUnit).1 = "cooperative-with-other-income" ∧
    (cell.fire october2021 coLooseUnit).2.value? = some pct175 ∧
    (cell.fire october2021 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire october2021 coCredit).2.value? = some pct175 ∧
    (cell.fire october2021 coCreditOther).1 = "general-rate" ∧
    (cell.fire october2021 coCreditOther).2.value? = some pct35 ∧
    (cell.fire october2021 coJoint).1 = "international-association" ∧
    (cell.fire october2021 coJoint).2.value? = some pct15 := by
  and_intros <;> rfl

/-- The standard company in 2022: 35 per cent, flat, by the budget law for 2022. -/
theorem standard_company_in_2022 :
    (cell.standard june2022).1 = "general-rate" ∧
    (cell.standard june2022).2 =
      .determined pct35 [general2022, term2022, ceiling, payers] ∧
    (cell.answer june2022 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The classes with a rate of their own in 2022, by Ley 113/2012 and Ley 118/2014. -/
theorem rates_of_the_classes_in_2022 :
    (cell.fire june2022 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2022 coAbroad).2.value? = some pct4 ∧
    (cell.fire june2022 coState).1 = "state-farm" ∧
    (cell.fire june2022 coState).2.value? = some pct175 ∧
    (cell.fire june2022 coMixedCane).1 = "cooperative-with-other-income" ∧
    (cell.fire june2022 coMixedCane).2.value? = some pct175 ∧
    (cell.fire june2022 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2022 coMixed).2.value? = some pct175 ∧
    (cell.fire june2022 coLooseUnit).1 = "cooperative-with-other-income" ∧
    (cell.fire june2022 coLooseUnit).2.value? = some pct175 ∧
    (cell.fire june2022 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2022 coCredit).2.value? = some pct175 ∧
    (cell.fire june2022 coCreditOther).1 = "general-rate" ∧
    (cell.fire june2022 coCreditOther).2.value? = some pct35 ∧
    (cell.fire june2022 coJoint).1 = "international-association" ∧
    (cell.fire june2022 coJoint).2.value? = some pct15 := by
  and_intros <;> rfl

/-- The standard company in 2023: 35 per cent, flat, by the budget law for 2023. -/
theorem standard_company_in_2023 :
    (cell.standard june2023).1 = "general-rate" ∧
    (cell.standard june2023).2 =
      .determined pct35 [general2023, term2023, ceiling, payers] ∧
    (cell.answer june2023 {}).value? =
      some { rates :=
        { bands :=
            [{ above := { minor := 0, currency := "CUP" }, rate := { num := 35, den := 100 } }]
          marginal := false } } := by
  and_intros <;> rfl

/-- The classes with a rate of their own in 2023, by Ley 113/2012 and Ley 118/2014. -/
theorem rates_of_the_classes_in_2023 :
    (cell.fire june2023 coAbroad).1 = "no-establishment" ∧
    (cell.fire june2023 coAbroad).2.value? = some pct4 ∧
    (cell.fire june2023 coState).1 = "state-farm" ∧
    (cell.fire june2023 coState).2.value? = some pct175 ∧
    (cell.fire june2023 coMixedCane).1 = "cooperative-with-other-income" ∧
    (cell.fire june2023 coMixedCane).2.value? = some pct175 ∧
    (cell.fire june2023 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2023 coMixed).2.value? = some pct175 ∧
    (cell.fire june2023 coLooseUnit).1 = "cooperative-with-other-income" ∧
    (cell.fire june2023 coLooseUnit).2.value? = some pct175 ∧
    (cell.fire june2023 coCredit).1 = "credit-and-services-cooperative" ∧
    (cell.fire june2023 coCredit).2.value? = some pct175 ∧
    (cell.fire june2023 coCreditOther).1 = "general-rate" ∧
    (cell.fire june2023 coCreditOther).2.value? = some pct35 ∧
    (cell.fire june2023 coJoint).1 = "international-association" ∧
    (cell.fire june2023 coJoint).2.value? = some pct15 := by
  and_intros <;> rfl

/-- A body that article 101 exempts: no rate falls on it, from 2013 to 2023. -/
theorem exempt_bodies_from_2013_to_2023 :
    (cell.fire june2013 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2013]) ∧
    (cell.fire march2014 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2014]) ∧
    (cell.fire october2014 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2014]) ∧
    (cell.fire june2015 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2015]) ∧
    (cell.fire june2016 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2016]) ∧
    (cell.fire june2017 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2017]) ∧
    (cell.fire june2018 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2018]) ∧
    (cell.fire june2019 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2019]) ∧
    (cell.fire june2020 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2020]) ∧
    (cell.fire june2021 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2021]) ∧
    (cell.fire june2022 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2022]) ∧
    (cell.fire june2023 coExempt) =
      ("exempt", .notApplicable "Article 101 of Ley 113/2012 exempts the body from the tax, \
        so that no rate of the tax falls on it."
        [exempted, exemptBank, exemptFaith, exemptWorld, general2023]) := by
  and_intros <;> rfl

/-- A joint venture in its first eight years is exempt from the day Ley 118/2014 starts. -/
theorem new_joint_ventures_from_2014_to_2023 :
    (cell.fire october2014 coJointNew) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2014]) ∧
    (cell.fire june2015 coJointNew) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2015]) ∧
    (cell.fire june2016 coJointNew) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2016]) ∧
    (cell.fire june2017 coJointNew) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2017]) ∧
    (cell.fire june2018 coJointNew) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2018]) ∧
    (cell.fire june2019 coJointNew) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2019]) ∧
    (cell.fire june2020 coJointNew) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2020]) ∧
    (cell.fire june2021 coJointNew) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2021]) ∧
    (cell.fire june2022 coJointNew) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2022]) ∧
    (cell.fire june2023 coJointNew) =
      ("new-international-association", .notApplicable "Article 36.2 of Ley 118/2014 exempts \
        the company from the tax in these years, so that no rate of the tax falls on its profit."
        [jointFree, contractsOut, general2023]) := by
  and_intros <;> rfl

/-- From 2013 to 2017 the budget laws exonerate the CCS: every one in 2013, and then those with more
than half of their income from farming. -/
theorem credit_and_services_cooperatives_exonerated :
    (cell.fire june2013 coCredit) =
      ("credit-and-services-cooperative", .notApplicable "Article 53 of Ley 114/2012 exonerates \
        the cooperative from the tax for 2013, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2013, general2013]) ∧
    (cell.fire june2013 coCreditOther) =
      ("credit-and-services-cooperative", .notApplicable "Article 53 of Ley 114/2012 exonerates \
        the cooperative from the tax for 2013, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2013, general2013]) ∧
    (cell.fire march2014 coCredit) =
      ("credit-and-services-cooperative", .notApplicable "Article 61 of Ley 117/2013 exonerates \
        the cooperative from the tax for 2014, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2014, general2014]) ∧
    (cell.fire october2014 coCredit) =
      ("credit-and-services-cooperative", .notApplicable "Article 61 of Ley 117/2013 exonerates \
        the cooperative from the tax for 2014, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2014, general2014]) ∧
    (cell.fire june2015 coCredit) =
      ("credit-and-services-cooperative", .notApplicable "Article 74 of Ley 119/2014 exonerates \
        the cooperative from the tax for 2015, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2015, general2015]) ∧
    (cell.fire june2016 coCredit) =
      ("credit-and-services-cooperative", .notApplicable "Article 80 of Ley 120/2015 exonerates \
        the cooperative from the tax for 2016, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2016, general2016]) ∧
    (cell.fire june2017 coCredit) =
      ("credit-and-services-cooperative", .notApplicable "Article 82 of Ley 122/2016 exonerates \
        the cooperative from the tax for 2017, so that no rate of the tax falls on its profit of \
        that year."
        [exonerated2017, general2017]) := by
  and_intros <;> rfl

/-- In 2013 and 2014 the budget laws exonerate the CPA with the UBPC, outside the sugar-cane sector.
-/
theorem agricultural_cooperatives_exonerated :
    (cell.fire june2013 coFarm) =
      ("exonerated-agricultural-cooperative", .notApplicable "Article 53 of Ley 114/2012 \
        exonerates the cooperative from the yearly settlement of the tax for 2013, so that no rate \
        of the tax falls on its profit of that year."
        [exonerated2013, general2013]) ∧
    (cell.fire june2013 coFarmUnit) =
      ("exonerated-agricultural-cooperative", .notApplicable "Article 53 of Ley 114/2012 \
        exonerates the cooperative from the yearly settlement of the tax for 2013, so that no rate \
        of the tax falls on its profit of that year."
        [exonerated2013, general2013]) ∧
    (cell.fire june2013 coMixedUnit) =
      ("exonerated-agricultural-cooperative", .notApplicable "Article 53 of Ley 114/2012 \
        exonerates the cooperative from the yearly settlement of the tax for 2013, so that no rate \
        of the tax falls on its profit of that year."
        [exonerated2013, general2013]) ∧
    (cell.fire june2013 coMixed) =
      ("exonerated-agricultural-cooperative", .notApplicable "Article 53 of Ley 114/2012 \
        exonerates the cooperative from the yearly settlement of the tax for 2013, so that no rate \
        of the tax falls on its profit of that year."
        [exonerated2013, general2013]) ∧
    (cell.fire june2013 coLooseUnit) =
      ("exonerated-agricultural-cooperative", .notApplicable "Article 53 of Ley 114/2012 \
        exonerates the cooperative from the yearly settlement of the tax for 2013, so that no rate \
        of the tax falls on its profit of that year."
        [exonerated2013, general2013]) ∧
    (cell.fire march2014 coFarm) =
      ("exonerated-agricultural-cooperative", .notApplicable "Article 61 of Ley 117/2013 \
        exonerates the cooperative from the yearly settlement of the tax for 2014, so that no rate \
        of the tax falls on its profit of that year."
        [exonerated2014, general2014]) ∧
    (cell.fire march2014 coFarmUnit) =
      ("exonerated-agricultural-cooperative", .notApplicable "Article 61 of Ley 117/2013 \
        exonerates the cooperative from the yearly settlement of the tax for 2014, so that no rate \
        of the tax falls on its profit of that year."
        [exonerated2014, general2014]) ∧
    (cell.fire march2014 coMixedUnit) =
      ("exonerated-agricultural-cooperative", .notApplicable "Article 61 of Ley 117/2013 \
        exonerates the cooperative from the yearly settlement of the tax for 2014, so that no rate \
        of the tax falls on its profit of that year."
        [exonerated2014, general2014]) ∧
    (cell.fire october2014 coFarm) =
      ("exonerated-agricultural-cooperative", .notApplicable "Article 61 of Ley 117/2013 \
        exonerates the cooperative from the yearly settlement of the tax for 2014, so that no rate \
        of the tax falls on its profit of that year."
        [exonerated2014, general2014]) ∧
    (cell.fire october2014 coFarmUnit) =
      ("exonerated-agricultural-cooperative", .notApplicable "Article 61 of Ley 117/2013 \
        exonerates the cooperative from the yearly settlement of the tax for 2014, so that no rate \
        of the tax falls on its profit of that year."
        [exonerated2014, general2014]) ∧
    (cell.fire october2014 coMixedUnit) =
      ("exonerated-agricultural-cooperative", .notApplicable "Article 61 of Ley 117/2013 \
        exonerates the cooperative from the yearly settlement of the tax for 2014, so that no rate \
        of the tax falls on its profit of that year."
        [exonerated2014, general2014]) := by
  and_intros <;> rfl

/-- Whether "del sector no cañero" goes with the CPA, in 2013 and 2014, and whether the condition of
2014 goes with the CPA and the UBPC, is open to a person. -/
theorem cooperatives_the_text_leaves_open :
    (cell.fire june2013 coCaneFarm) =
      ("agricultural-cooperative", .undetermined [sector2013, farmForm]) ∧
    (cell.fire june2013 coCaneMixed) =
      ("cooperative-with-other-income", .undetermined [sector2013]) ∧
    (cell.fire march2014 coCaneFarm).2 = .undetermined [sector2014, farmForm] ∧
    (cell.fire march2014 coCaneMixed).2 = .undetermined [sector2014, condition2014] ∧
    (cell.fire march2014 coMixed).2 = .undetermined [condition2014] ∧
    (cell.fire october2014 coCaneFarm).2 = .undetermined [sector2014, farmForm] ∧
    (cell.fire october2014 coLooseUnit).2 = .undetermined [condition2014] ∧
    (cell.fire june2015 coCaneMixed).2.value? = some pct175 := by
  and_intros <;> rfl

/-- A cooperative unit outside the sugar-cane sector is exonerated for the operations of each year
from 2015 to 2022. For 2022 it is the budget law of 2023 that says so. -/
theorem exonerated_units_from_2015_to_2022 :
    (cell.fire june2015 coFarmUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 74 of Ley 119/2014 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2015, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2015, general2015]) ∧
    (cell.fire june2015 coMixedUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 74 of Ley 119/2014 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2015, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2015, general2015]) ∧
    (cell.fire june2016 coFarmUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 80 of Ley 120/2015 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2016, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2016, general2016]) ∧
    (cell.fire june2016 coMixedUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 80 of Ley 120/2015 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2016, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2016, general2016]) ∧
    (cell.fire june2017 coFarmUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 82 of Ley 122/2016 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2017, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2017, general2017]) ∧
    (cell.fire june2017 coMixedUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 82 of Ley 122/2016 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2017, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2017, general2017]) ∧
    (cell.fire june2018 coFarmUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 80 of Ley 125/2017 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2018, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2018, general2018]) ∧
    (cell.fire june2018 coMixedUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 80 of Ley 125/2017 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2018, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2018, general2018]) ∧
    (cell.fire june2019 coFarmUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 82 of Ley 126/2018 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2019, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2019, general2019]) ∧
    (cell.fire june2019 coMixedUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 82 of Ley 126/2018 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2019, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2019, general2019]) ∧
    (cell.fire june2020 coFarmUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 83 of Ley 130/2019 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2020, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2020, general2020]) ∧
    (cell.fire june2020 coMixedUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 83 of Ley 130/2019 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2020, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2020, general2020]) ∧
    (cell.fire june2021 coFarmUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 74 of Ley 137/2020 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2021, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2021, again2021, general2021]) ∧
    (cell.fire june2021 coMixedUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 74 of Ley 137/2020 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2021, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2021, again2021, general2021]) ∧
    (cell.fire june2022 coFarmUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 72 of Ley 157/2022 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2022, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2022, general2022]) ∧
    (cell.fire june2022 coMixedUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 72 of Ley 157/2022 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2022, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2022, general2022]) := by
  and_intros <;> rfl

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

/-- From 2027 no budget law is held, and the rate waits for it. -/
theorem standard_company_without_budget_law :
    (cell.standard june2027).1 = "year-without-budget-law" ∧
    (cell.standard june2027).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- The cell starts on 1 January 2013. -/
theorem first_day :
    (cell.standard { year := 2013, month := 1, day := 1 }).1 = "general-rate" := by
  and_intros <;> rfl

/-- The general rate is known from the first day of 2013 to the last of 2026. -/
theorem days_the_general_rate_starts_and_ends :
    (cell.standard { year := 2013, month := 1, day := 1 }).1 = "general-rate" ∧
    (cell.standard { year := 2023, month := 12, day := 31 }).1 = "general-rate" ∧
    (cell.standard { year := 2024, month := 1, day := 1 }).1 = "general-rate" ∧
    (cell.standard { year := 2026, month := 12, day := 31 }).1 = "general-rate" ∧
    (cell.standard { year := 2027, month := 1, day := 1 }).1 = "year-without-budget-law" := by
  and_intros <;> rfl

/-- Each budget law is cited from the first day of its year to the last. -/
theorem each_budget_law_rules_its_year :
    (cell.standard { year := 2013, month := 1, day := 1 }).2 =
      .determined pct35 [general2013, term2013, ceiling, payers, force2013] ∧
    (cell.standard { year := 2013, month := 12, day := 31 }).2 =
      .determined pct35 [general2013, term2013, ceiling, payers, force2013] ∧
    (cell.standard { year := 2014, month := 1, day := 1 }).2 =
      .determined pct35 [general2014, term2014, ceiling, payers] ∧
    (cell.standard { year := 2014, month := 12, day := 31 }).2 =
      .determined pct35 [general2014, term2014, ceiling, payers] ∧
    (cell.standard { year := 2015, month := 1, day := 1 }).2 =
      .determined pct35 [general2015, term2015, ceiling, payers] ∧
    (cell.standard { year := 2015, month := 12, day := 31 }).2 =
      .determined pct35 [general2015, term2015, ceiling, payers] ∧
    (cell.standard { year := 2016, month := 1, day := 1 }).2 =
      .determined pct35 [general2016, term2016, ceiling, payers] ∧
    (cell.standard { year := 2016, month := 12, day := 31 }).2 =
      .determined pct35 [general2016, term2016, ceiling, payers] ∧
    (cell.standard { year := 2017, month := 1, day := 1 }).2 =
      .determined pct35 [general2017, term2017, ceiling, payers] ∧
    (cell.standard { year := 2017, month := 12, day := 31 }).2 =
      .determined pct35 [general2017, term2017, ceiling, payers] ∧
    (cell.standard { year := 2018, month := 1, day := 1 }).2 =
      .determined pct35 [general2018, term2018, ceiling, payers] ∧
    (cell.standard { year := 2018, month := 12, day := 31 }).2 =
      .determined pct35 [general2018, term2018, ceiling, payers] ∧
    (cell.standard { year := 2019, month := 1, day := 1 }).2 =
      .determined pct35 [general2019, term2019, ceiling, payers] ∧
    (cell.standard { year := 2019, month := 12, day := 31 }).2 =
      .determined pct35 [general2019, term2019, ceiling, payers] ∧
    (cell.standard { year := 2020, month := 1, day := 1 }).2 =
      .determined pct35 [general2020, term2020, ceiling, payers] ∧
    (cell.standard { year := 2020, month := 12, day := 31 }).2 =
      .determined pct35 [general2020, term2020, ceiling, payers] ∧
    (cell.standard { year := 2021, month := 1, day := 1 }).2 =
      .determined pct35 [general2021, term2021, ceiling, payers] ∧
    (cell.standard { year := 2021, month := 12, day := 31 }).2 =
      .determined pct35 [general2021, term2021, ceiling, payers] ∧
    (cell.standard { year := 2022, month := 1, day := 1 }).2 =
      .determined pct35 [general2022, term2022, ceiling, payers] ∧
    (cell.standard { year := 2022, month := 12, day := 31 }).2 =
      .determined pct35 [general2022, term2022, ceiling, payers] ∧
    (cell.standard { year := 2023, month := 1, day := 1 }).2 =
      .determined pct35 [general2023, term2023, ceiling, payers] ∧
    (cell.standard { year := 2023, month := 12, day := 31 }).2 =
      .determined pct35 [general2023, term2023, ceiling, payers] ∧
    (cell.standard { year := 2024, month := 1, day := 1 }).2 =
      .determined pct35 [general2024, term2024, ceiling, payers] ∧
    (cell.standard { year := 2024, month := 12, day := 31 }).2 =
      .determined pct35 [general2024, term2024, ceiling, payers] ∧
    (cell.standard { year := 2025, month := 1, day := 1 }).2 =
      .determined pct35 [general2025, term2025, ceiling, payers] ∧
    (cell.standard { year := 2025, month := 12, day := 31 }).2 =
      .determined pct35 [general2025, term2025, ceiling, payers] ∧
    (cell.standard { year := 2026, month := 1, day := 1 }).2 =
      .determined pct35 [general2026, term2026, ceiling, payers] ∧
    (cell.standard { year := 2026, month := 12, day := 31 }).2 =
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

/-- The same class waits for the budget law from 2027. -/
theorem no_establishment_without_budget_law :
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

/-- The same class waits for the budget law from 2027. -/
theorem state_farm_without_budget_law :
    (cell.fire june2027 coState).1 = "state-farm" ∧
    (cell.fire june2027 coState).2 = .undetermined [budgets2027] := by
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

/-- The same class waits for the budget law from 2027. -/
theorem cooperative_with_other_income_without_budget_law :
    (cell.fire june2027 coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire june2027 coMixed).2 = .undetermined [budgets2027] := by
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

/-- The same class waits for the budget law from 2027. -/
theorem credit_and_services_cooperative_without_budget_law :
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
    (cell.fire october2014 coJointMine).1 = "international-association" ∧
    (cell.fire october2014 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2015 coJointMine).1 = "international-association" ∧
    (cell.fire june2015 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2016 coJointMine).1 = "international-association" ∧
    (cell.fire june2016 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2017 coJointMine).1 = "international-association" ∧
    (cell.fire june2017 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2018 coJointMine).1 = "international-association" ∧
    (cell.fire june2018 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2019 coJointMine).1 = "international-association" ∧
    (cell.fire june2019 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2020 coJointMine).1 = "international-association" ∧
    (cell.fire june2020 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2021 coJointMine).1 = "international-association" ∧
    (cell.fire june2021 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2022 coJointMine).1 = "international-association" ∧
    (cell.fire june2022 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2023 coJointMine).1 = "international-association" ∧
    (cell.fire june2023 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2024 coJointMine).1 = "international-association" ∧
    (cell.fire june2024 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2025 coJointMine).1 = "international-association" ∧
    (cell.fire june2025 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2026 coJointMine).1 = "international-association" ∧
    (cell.fire june2026 coJointMine).2 = .undetermined [raisedJoint] ∧
    (cell.fire june2027 coJointMine).1 = "international-association" ∧
    (cell.fire june2027 coJointMine).2 = .undetermined [budgets2027, raisedJoint] := by
  and_intros <;> rfl

/-- A joint venture waits for the budget law from 2027. -/
theorem joint_venture_without_budget_law :
    (cell.fire june2027 coJoint).1 = "international-association" ∧
    (cell.fire june2027 coJoint).2 = .undetermined [budgets2027] ∧
    (cell.fire june2027 coJointNew).1 = "new-international-association" ∧
    (cell.fire june2027 coJointNew).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- Until 27 June 2014 a joint venture pays the 30 per cent of Ley 77/1995. Ley 118/2014 is held
from the next day: 15 per cent for one set up from then on, and for an older one a person says
whether it keeps the 30. -/
theorem days_ley_118_starts :
    (cell.fire { year := 2014, month := 6, day := 27 } coJoint).1 =
      "earlier-international-association" ∧
    (cell.fire { year := 2014, month := 6, day := 28 } coJoint).1 =
      "international-association" ∧
    (cell.fire { year := 2014, month := 6, day := 27 } coJoint).2.value? = some pct30 ∧
    (cell.fire { year := 2014, month := 6, day := 28 } coJoint).2.value? = some pct15 ∧
    (cell.fire { year := 2014, month := 6, day := 27 } coOld).2.value? = some pct30 ∧
    (cell.fire { year := 2014, month := 6, day := 28 } coOld).1 =
      "earlier-international-association" ∧
    (cell.fire { year := 2014, month := 6, day := 28 } coOld).2 = .undetermined [keptRate] := by
  and_intros <;> rfl

/-- In 2013 a joint venture pays 30 per cent, by article 39 a) of Ley 77/1995, which the budget law
of the year ratifies. -/
theorem joint_venture_in_2013 :
    (cell.fire june2013 coOld) =
      ("earlier-international-association", .determined
        { rates :=
            { bands :=
                [{ above := { minor := 0, currency := "CUP" }
                   rate := { num := 30, den := 100 } }]
              marginal := false } }
        [payers77, regime77, rate77, special, general2013, ratified2013]) ∧
    (cell.fire { year := 2013, month := 1, day := 1 } coJoint).2.value? = some pct30 := by
  and_intros <;> rfl

/-- The same rate from 1 January to 27 June 2014. -/
theorem joint_venture_in_early_2014 :
    (cell.fire march2014 coOld) =
      ("earlier-international-association", .determined
        { rates :=
            { bands :=
                [{ above := { minor := 0, currency := "CUP" }
                   rate := { num := 30, den := 100 } }]
              marginal := false } }
        [payers77, regime77, rate77, special, general2014]) ∧
    (cell.fire { year := 2014, month := 1, day := 1 } coJoint).2.value? = some pct30 := by
  and_intros <;> rfl

/-- A joint venture from before Ley 118/2014, from the day that law is in force. -/
theorem earlier_joint_venture_under_ley_118 :
    (cell.fire october2014 coOld).1 = "earlier-international-association" ∧
    (cell.fire october2014 coOld).2 = .undetermined [keptRate] ∧
    (cell.fire june2015 coOld).1 = "earlier-international-association" ∧
    (cell.fire june2015 coOld).2 = .undetermined [keptRate] ∧
    (cell.fire june2016 coOld).1 = "earlier-international-association" ∧
    (cell.fire june2016 coOld).2 = .undetermined [keptRate] ∧
    (cell.fire june2017 coOld).1 = "earlier-international-association" ∧
    (cell.fire june2017 coOld).2 = .undetermined [keptRate] ∧
    (cell.fire june2018 coOld).1 = "earlier-international-association" ∧
    (cell.fire june2018 coOld).2 = .undetermined [keptRate] ∧
    (cell.fire june2019 coOld).1 = "earlier-international-association" ∧
    (cell.fire june2019 coOld).2 = .undetermined [keptRate] ∧
    (cell.fire june2020 coOld).1 = "earlier-international-association" ∧
    (cell.fire june2020 coOld).2 = .undetermined [keptRate] ∧
    (cell.fire june2021 coOld).1 = "earlier-international-association" ∧
    (cell.fire june2021 coOld).2 = .undetermined [keptRate] ∧
    (cell.fire june2022 coOld).1 = "earlier-international-association" ∧
    (cell.fire june2022 coOld).2 = .undetermined [keptRate] ∧
    (cell.fire june2023 coOld).1 = "earlier-international-association" ∧
    (cell.fire june2023 coOld).2 = .undetermined [keptRate] ∧
    (cell.fire june2024 coOld).1 = "earlier-international-association" ∧
    (cell.fire june2024 coOld).2 = .undetermined [keptRate] ∧
    (cell.fire june2025 coOld).1 = "earlier-international-association" ∧
    (cell.fire june2025 coOld).2 = .undetermined [keptRate] ∧
    (cell.fire june2026 coOld).1 = "earlier-international-association" ∧
    (cell.fire june2026 coOld).2 = .undetermined [keptRate] ∧
    (cell.fire june2027 coOld).1 = "earlier-international-association" ∧
    (cell.fire june2027 coOld).2 = .undetermined [budgets2027, keptRate] := by
  and_intros <;> rfl

/-- The same joint venture, where it exploits natural resources. -/
theorem earlier_joint_venture_in_resources :
    (cell.fire june2013 coOldMine).2 = .undetermined [raisedEarlier] ∧
    (cell.fire june2013 coJointMine).2 = .undetermined [raisedEarlier] ∧
    (cell.fire march2014 coOldMine).2 = .undetermined [raisedEarlier] ∧
    (cell.fire march2014 coJointMine).2 = .undetermined [raisedEarlier] ∧
    (cell.fire october2014 coOldMine).2 = .undetermined [keptRate, raisedEarlier] ∧
    (cell.fire june2015 coOldMine).2 = .undetermined [keptRate, raisedEarlier] ∧
    (cell.fire june2016 coOldMine).2 = .undetermined [keptRate, raisedEarlier] ∧
    (cell.fire june2017 coOldMine).2 = .undetermined [keptRate, raisedEarlier] ∧
    (cell.fire june2018 coOldMine).2 = .undetermined [keptRate, raisedEarlier] ∧
    (cell.fire june2019 coOldMine).2 = .undetermined [keptRate, raisedEarlier] ∧
    (cell.fire june2020 coOldMine).2 = .undetermined [keptRate, raisedEarlier] ∧
    (cell.fire june2021 coOldMine).2 = .undetermined [keptRate, raisedEarlier] ∧
    (cell.fire june2022 coOldMine).2 = .undetermined [keptRate, raisedEarlier] ∧
    (cell.fire june2023 coOldMine).2 = .undetermined [keptRate, raisedEarlier] ∧
    (cell.fire june2024 coOldMine).2 = .undetermined [keptRate, raisedEarlier] ∧
    (cell.fire june2025 coOldMine).2 = .undetermined [keptRate, raisedEarlier] ∧
    (cell.fire june2026 coOldMine).2 = .undetermined [keptRate, raisedEarlier] ∧
    (cell.fire june2027 coOldMine).2 = .undetermined [budgets2027, keptRate, raisedEarlier] := by
  and_intros <;> rfl

/-- A benefit of its own by the earlier law goes on, and what granted it is not held. -/
theorem earlier_foreign_investment :
    (cell.fire june2013 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2013 coEarlier).2 = .undetermined [investBefore] ∧
    (cell.fire march2014 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire march2014 coEarlier).2 = .undetermined [investBefore] ∧
    (cell.fire october2014 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire october2014 coEarlier).2 = .undetermined [kept] ∧
    (cell.fire june2015 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2015 coEarlier).2 = .undetermined [kept] ∧
    (cell.fire june2016 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2016 coEarlier).2 = .undetermined [kept] ∧
    (cell.fire june2017 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2017 coEarlier).2 = .undetermined [kept] ∧
    (cell.fire june2018 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2018 coEarlier).2 = .undetermined [kept] ∧
    (cell.fire june2019 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2019 coEarlier).2 = .undetermined [kept] ∧
    (cell.fire june2020 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2020 coEarlier).2 = .undetermined [kept] ∧
    (cell.fire june2021 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2021 coEarlier).2 = .undetermined [kept] ∧
    (cell.fire june2022 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2022 coEarlier).2 = .undetermined [kept] ∧
    (cell.fire june2023 coEarlier).1 = "earlier-foreign-investment" ∧
    (cell.fire june2023 coEarlier).2 = .undetermined [kept] ∧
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
    (cell.fire june2013 coEarlierMine).2 = .undetermined [investBefore, raisedEarlier] ∧
    (cell.fire march2014 coEarlierMine).2 = .undetermined [investBefore, raisedEarlier] ∧
    (cell.fire october2014 coEarlierMine).2 = .undetermined [kept, raisedEarlier] ∧
    (cell.fire june2015 coEarlierMine).2 = .undetermined [kept, raisedEarlier] ∧
    (cell.fire june2016 coEarlierMine).2 = .undetermined [kept, raisedEarlier] ∧
    (cell.fire june2017 coEarlierMine).2 = .undetermined [kept, raisedEarlier] ∧
    (cell.fire june2018 coEarlierMine).2 = .undetermined [kept, raisedEarlier] ∧
    (cell.fire june2019 coEarlierMine).2 = .undetermined [kept, raisedEarlier] ∧
    (cell.fire june2020 coEarlierMine).2 = .undetermined [kept, raisedEarlier] ∧
    (cell.fire june2021 coEarlierMine).2 = .undetermined [kept, raisedEarlier] ∧
    (cell.fire june2022 coEarlierMine).2 = .undetermined [kept, raisedEarlier] ∧
    (cell.fire june2023 coEarlierMine).2 = .undetermined [kept, raisedEarlier] ∧
    (cell.fire june2024 coEarlierMine).2 = .undetermined [kept, raisedEarlier] ∧
    (cell.fire june2025 coEarlierMine).2 = .undetermined [kept, raisedEarlier] ∧
    (cell.fire june2026 coEarlierMine).2 = .undetermined [kept, raisedEarlier] ∧
    (cell.fire june2027 coEarlierMine).2 = .undetermined [budgets2027, kept, raisedEarlier] := by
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

/-- The same bodies, from 2027. -/
theorem exempt_body_without_budget_law :
    (cell.fire june2027 coExempt).1 = "exempt" ∧
    (cell.fire june2027 coExempt).2 = .undetermined [budgets2027] := by
  and_intros <;> rfl

/-- A company that pays on its gross income: the text gives the rate, on another base. -/
theorem gross_income :
    (cell.fire june2013 coGross).1 = "gross-income" ∧
    (cell.fire june2013 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire march2014 coGross).1 = "gross-income" ∧
    (cell.fire march2014 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire october2014 coGross).1 = "gross-income" ∧
    (cell.fire october2014 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire june2015 coGross).1 = "gross-income" ∧
    (cell.fire june2015 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire june2016 coGross).1 = "gross-income" ∧
    (cell.fire june2016 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire june2017 coGross).1 = "gross-income" ∧
    (cell.fire june2017 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire june2018 coGross).1 = "gross-income" ∧
    (cell.fire june2018 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire june2019 coGross).1 = "gross-income" ∧
    (cell.fire june2019 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire june2020 coGross).1 = "gross-income" ∧
    (cell.fire june2020 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire june2021 coGross).1 = "gross-income" ∧
    (cell.fire june2021 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire june2022 coGross).1 = "gross-income" ∧
    (cell.fire june2022 coGross).2 = .undetermined [grossForm] ∧
    (cell.fire june2023 coGross).1 = "gross-income" ∧
    (cell.fire june2023 coGross).2 = .undetermined [grossForm] ∧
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
    (cell.fire june2013 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2013 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire march2014 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire march2014 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire october2014 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire october2014 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2015 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2015 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2016 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2016 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2017 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2017 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2018 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2018 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2019 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2019 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2020 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2020 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2021 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2021 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2022 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2022 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2023 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2023 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2024 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2024 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2025 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2025 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2026 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2026 coWorkers).2 = .undetermined [coopForm] ∧
    (cell.fire june2027 coWorkers).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2027 coWorkers).2 = .undetermined [budgets2027, coopForm] := by
  and_intros <;> rfl

/-- A CPA, or a UBPC of the sugar-cane sector, with most of its income from its farm products: the
text gives a scale by member. -/
theorem agricultural_cooperative :
    (cell.fire june2013 coFarmCane).1 = "agricultural-cooperative" ∧
    (cell.fire june2013 coFarmCane).2 = .undetermined [farmForm] ∧
    (cell.fire march2014 coFarmCane).1 = "agricultural-cooperative" ∧
    (cell.fire march2014 coFarmCane).2 = .undetermined [farmForm] ∧
    (cell.fire october2014 coFarmCane).1 = "agricultural-cooperative" ∧
    (cell.fire october2014 coFarmCane).2 = .undetermined [farmForm] ∧
    (cell.fire june2015 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2015 coFarm).2 = .undetermined [farmForm] ∧
    (cell.fire june2016 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2016 coFarm).2 = .undetermined [farmForm] ∧
    (cell.fire june2017 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2017 coFarm).2 = .undetermined [farmForm] ∧
    (cell.fire june2018 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2018 coFarm).2 = .undetermined [farmForm] ∧
    (cell.fire june2019 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2019 coFarm).2 = .undetermined [farmForm] ∧
    (cell.fire june2020 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2020 coFarm).2 = .undetermined [farmForm] ∧
    (cell.fire june2021 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2021 coFarm).2 = .undetermined [farmForm] ∧
    (cell.fire june2022 coFarm).1 = "agricultural-cooperative" ∧
    (cell.fire june2022 coFarm).2 = .undetermined [farmForm] ∧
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

/-- A company that exploits natural resources: the Council of Ministers may have raised its rate. -/
theorem natural_resources :
    (cell.fire june2013 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2013 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire march2014 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire march2014 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire october2014 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire october2014 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2015 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2015 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2016 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2016 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2017 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2017 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2018 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2018 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2019 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2019 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2020 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2020 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2021 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2021 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2022 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2022 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2023 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2023 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2024 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2024 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2025 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2025 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2026 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2026 coOrdinaryMine).2 = .undetermined [council] ∧
    (cell.fire june2027 coOrdinaryMine).1 = "natural-resources" ∧
    (cell.fire june2027 coOrdinaryMine).2 = .undetermined [budgets2027, council] := by
  and_intros <;> rfl

/-- What exempted new cooperatives until 1 May 2016 is not held. Resoluciones 124/2016 and 361/2019
exempt them until 17 September 2021. Ley 157/2022 has new companies and cooperatives keep the
exemption of 2021 in 2023, and from 2024 a company has the general rate. -/
theorem new_small_company :
    cell.fire june2013 coSmall = ("new-small-company", .undetermined [newCompanies]) ∧
    cell.fire march2014 coSmall = ("new-small-company", .undetermined [newCompanies]) ∧
    cell.fire october2014 coSmall = ("new-small-company", .undetermined [newCompanies]) ∧
    cell.fire june2015 coSmall = ("new-small-company", .undetermined [newCompanies]) ∧
    cell.fire { year := 2016, month := 5, day := 1 } coSmall =
      ("new-small-company", .undetermined [newCompanies]) ∧
    cell.fire { year := 2016, month := 5, day := 2 } coSmall =
      ("new-small-company", .notApplicable "Item Undécimo of Resolución 124/2016 exempts it from \
        the tax on profits for the month in which it registers as a taxpayer and the next six, so \
        that no rate of the tax falls on it."
        [firstCoop2016, general2016]) ∧
    cell.fire june2017 coSmall =
      ("new-small-company", .notApplicable "Item Undécimo of Resolución 124/2016 exempts it from \
        the tax on profits for the month in which it registers as a taxpayer and the next six, so \
        that no rate of the tax falls on it."
        [firstCoop2016, general2017]) ∧
    cell.fire june2018 coSmall =
      ("new-small-company", .notApplicable "Item Undécimo of Resolución 124/2016 exempts it from \
        the tax on profits for the month in which it registers as a taxpayer and the next six, so \
        that no rate of the tax falls on it."
        [firstCoop2016, general2018]) ∧
    cell.fire { year := 2019, month := 10, day := 28 } coSmall =
      ("new-small-company", .notApplicable "Item Undécimo of Resolución 124/2016 exempts it from \
        the tax on profits for the month in which it registers as a taxpayer and the next six, so \
        that no rate of the tax falls on it."
        [firstCoop2016, general2019]) ∧
    cell.fire { year := 2019, month := 10, day := 29 } coSmall =
      ("new-small-company", .notApplicable "Item Trigésimo of Resolución 361/2019 exempts it from \
        the tax on profits for the month in which it registers as a taxpayer and the next six, so \
        that no rate of the tax falls on it."
        [firstCoop2019, general2019]) ∧
    cell.fire june2020 coSmall =
      ("new-small-company", .notApplicable "Item Trigésimo of Resolución 361/2019 exempts it from \
        the tax on profits for the month in which it registers as a taxpayer and the next six, so \
        that no rate of the tax falls on it."
        [firstCoop2019, general2020]) ∧
    cell.fire june2021 coSmall =
      ("new-small-company", .notApplicable "Item Trigésimo of Resolución 361/2019 exempts it from \
        the tax on profits for the month in which it registers as a taxpayer and the next six, so \
        that no rate of the tax falls on it."
        [firstCoop2019, general2021]) ∧
    (cell.fire june2022 coSmall).1 = "new-small-company" ∧
    (cell.fire june2023 coSmall) =
      ("new-small-company", .notApplicable "The third special provision of Ley 157/2022 has \
        the company keep, until its time runs out, its exoneration from the tax on profits, so \
        that no rate of the tax falls on it."
        [newFree, newKept, general2023]) ∧
    (cell.fire { year := 2023, month := 12, day := 31 } coSmall).1 = "new-small-company" ∧
    (cell.fire { year := 2024, month := 1, day := 1 } coSmall).1 = "general-rate" := by
  and_intros <;> rfl

/-- On each side of 18 September 2021, the first day of Resoluciones 348 and 350 of 2021. -/
theorem new_small_company_in_september_2021 :
    cell.fire { year := 2021, month := 9, day := 17 } coSmall =
      ("new-small-company", .notApplicable "Item Trigésimo of Resolución 361/2019 exempts it from \
        the tax on profits for the month in which it registers as a taxpayer and the next six, so \
        that no rate of the tax falls on it."
        [firstCoop2019, general2021]) ∧
    cell.fire { year := 2021, month := 9, day := 18 } coSmall =
      ("new-small-company", .notApplicable "Item Undécimo of Resolución 350/2021, for \
        companies, and item Vigesimoctavo of Resolución 348/2021, for cooperatives, exempt it \
        from the tax on profits in its first months, so that no rate of the tax falls on it."
        [firstCompany, firstCompanyYear, firstCoop, firstCoopYear, general2021]) ∧
    cell.fire { year := 2022, month := 1, day := 1 } coSmall =
      ("new-small-company", .notApplicable "Item Undécimo of Resolución 350/2021, for \
        companies, and item Vigesimoctavo of Resolución 348/2021, for cooperatives, exempt it \
        from the tax on profits in its first months, so that no rate of the tax falls on it."
        [firstCompany, firstCompanyYear, firstCoop, firstCoopYear, general2022]) ∧
    (cell.fire { year := 2022, month := 12, day := 31 } coSmall).1 = "new-small-company" ∧
    (cell.standard { year := 2021, month := 9, day := 17 }).2.value? = some pct35 ∧
    (cell.standard { year := 2021, month := 9, day := 18 }).2.value? = some pct35 := by
  and_intros <;> rfl

/-- A small company in the month of its registration: at the general rate until 17 September 2021
and in 2023, as a new one between, and exempt for that month from 1 January 2024, by Resolución
306/2023. -/
theorem company_in_its_first_month :
    (cell.fire june2013 coRegistering).1 = "general-rate" ∧
    (cell.fire { year := 2021, month := 9, day := 17 } coRegistering).1 = "general-rate" ∧
    (cell.fire { year := 2021, month := 9, day := 18 } coRegistering).1 = "new-small-company" ∧
    (cell.fire june2022 coRegistering).1 = "new-small-company" ∧
    (cell.fire { year := 2023, month := 12, day := 31 } coRegistering).1 = "general-rate" ∧
    cell.fire { year := 2024, month := 1, day := 1 } coRegistering =
      ("company-in-its-first-month", .notApplicable "Item Duodécimo of Resolución 306/2023 \
        exempts the company from the tax on profits for that month, so that no rate of the tax \
        falls on it."
        [firstMonth, firstMonthDay, general2024]) ∧
    cell.fire { year := 2025, month := 6, day := 1 } coRegistering =
      ("company-in-its-first-month", .notApplicable "Item Duodécimo of Resolución 306/2023 \
        exempts the company from the tax on profits for that month, so that no rate of the tax \
        falls on it."
        [firstMonth, firstMonthDay, general2025]) ∧
    cell.fire june2026 coRegistering =
      ("company-in-its-first-month", .notApplicable "Item Duodécimo of Resolución 306/2023 \
        exempts the company from the tax on profits for that month, so that no rate of the tax \
        falls on it."
        [firstMonth, firstMonthDay, general2026]) ∧
    cell.fire june2027 coRegistering =
      ("company-in-its-first-month", .undetermined [budgets2027]) := by
  and_intros <;> rfl

/-- A state farm keeps its own rate where it exploits natural resources. -/
theorem state_farm_in_resources :
    (cell.fire june2026 coStateMine).1 = "state-farm" ∧
    (cell.fire june2026 coStateMine).2.value? = some pct175 := by
  and_intros <;> rfl

/-- A unit of the sugar-cane sector pays by Ley 113/2012, though article 74 of Ley 157/2022 and
article 74 of Ley 164/2023 do not name it. -/
theorem cane_unit_in_2023 :
    (cell.fire june2023 coFarmCane).2 = .undetermined [farmForm] ∧
    (cell.fire june2023 coMixedCane).2.value? = some pct175 ∧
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
        [exonerated2023, general2023]) ∧
    (cell.fire june2023 coMixedUnit) =
      ("exonerated-cooperative-unit", .notApplicable "Article 72 of Ley 164/2023 exonerates \
        the unit from the yearly settlement of the tax for the operations of 2023, so that no \
        rate of the tax falls on its profit of that year."
        [exonerated2023, general2023]) := by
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

/-- The exoneration takes in the CPA until the end of 2014, and the units until the end of 2025: no
text held gives it for a later year. -/
theorem exoneration_by_years :
    (cell.fire { year := 2014, month := 12, day := 31 } coFarm).1 =
      "exonerated-agricultural-cooperative" ∧
    (cell.fire { year := 2015, month := 1, day := 1 } coFarm).1 =
      "agricultural-cooperative" ∧
    (cell.fire { year := 2014, month := 12, day := 31 } coFarmUnit).1 =
      "exonerated-agricultural-cooperative" ∧
    (cell.fire { year := 2015, month := 1, day := 1 } coFarmUnit).1 =
      "exonerated-cooperative-unit" ∧
    (cell.fire { year := 2025, month := 12, day := 31 } coFarmUnit).1 =
      "exonerated-cooperative-unit" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coFarmUnit).1 =
      "agricultural-cooperative" ∧
    (cell.fire june2026 coMixedUnit).2.value? = some pct175 := by
  and_intros <;> rfl

/-- The rates until 1 May 2016 are those of the rest of the year. -/
theorem rates_until_may_2016 :
    (cell.standard { year := 2016, month := 5, day := 1 }).1 = "general-rate" ∧
    (cell.standard { year := 2016, month := 5, day := 1 }).2.value? = some pct35 ∧
    (cell.fire { year := 2016, month := 5, day := 1 } coAbroad).1 = "no-establishment" ∧
    (cell.fire { year := 2016, month := 5, day := 1 } coAbroad).2.value? = some pct4 ∧
    (cell.fire { year := 2016, month := 5, day := 1 } coState).1 = "state-farm" ∧
    (cell.fire { year := 2016, month := 5, day := 1 } coState).2.value? = some pct175 ∧
    (cell.fire { year := 2016, month := 5, day := 1 } coMixed).1 = "cooperative-with-other-income" ∧
    (cell.fire { year := 2016, month := 5, day := 1 } coMixed).2.value? = some pct175 ∧
    (cell.fire { year := 2016, month := 5, day := 1 } coJoint).1 = "international-association" ∧
    (cell.fire { year := 2016, month := 5, day := 1 } coJoint).2.value? = some pct15 := by
  and_intros <;> rfl

/-- The rates from 29 October 2019 are those of the rest of the year. -/
theorem rates_from_october_2019 :
    (cell.standard { year := 2019, month := 10, day := 29 }).1 = "general-rate" ∧
    (cell.standard { year := 2019, month := 10, day := 29 }).2.value? = some pct35 ∧
    (cell.fire { year := 2019, month := 10, day := 29 } coAbroad).1 = "no-establishment" ∧
    (cell.fire { year := 2019, month := 10, day := 29 } coAbroad).2.value? = some pct4 ∧
    (cell.fire { year := 2019, month := 10, day := 29 } coState).1 = "state-farm" ∧
    (cell.fire { year := 2019, month := 10, day := 29 } coState).2.value? = some pct175 ∧
    (cell.fire { year := 2019, month := 10, day := 29 } coMixed).1 =
      "cooperative-with-other-income" ∧
    (cell.fire { year := 2019, month := 10, day := 29 } coMixed).2.value? = some pct175 ∧
    (cell.fire { year := 2019, month := 10, day := 29 } coJoint).1 = "international-association" ∧
    (cell.fire { year := 2019, month := 10, day := 29 } coJoint).2.value? = some pct15 ∧
    (cell.fire { year := 2019, month := 10, day := 29 } coCredit).1 =
      "credit-and-services-cooperative" ∧
    (cell.fire { year := 2019, month := 10, day := 29 } coCredit).2.value? = some pct175 := by
  and_intros <;> rfl

/-- From 2 May 2016 to 17 September 2021 the ministry could reduce the tax of cooperatives with
capped prices, up to 10 per cent. Whether it could before is a gap, and from 18 September 2021 they
are with the other cooperatives. -/
theorem cooperative_with_capped_prices :
    cell.fire june2013 coCapped =
      ("cooperative-with-capped-prices", .undetermined [coopForm, reductionBefore]) ∧
    cell.fire march2014 coCapped =
      ("cooperative-with-capped-prices", .undetermined [coopForm, reductionBefore]) ∧
    cell.fire october2014 coCapped =
      ("cooperative-with-capped-prices", .undetermined [coopForm, reductionBefore]) ∧
    cell.fire june2015 coCapped =
      ("cooperative-with-capped-prices", .undetermined [coopForm, reductionBefore]) ∧
    cell.fire { year := 2016, month := 5, day := 1 } coCapped =
      ("cooperative-with-capped-prices", .undetermined [coopForm, reductionBefore]) ∧
    (cell.fire { year := 2021, month := 9, day := 18 } coCapped).1 =
      "non-agricultural-cooperative" ∧
    (cell.fire june2022 coCapped).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2023 coCapped).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2024 coCapped).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2025 coCapped).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2026 coCapped).1 = "non-agricultural-cooperative" ∧
    (cell.fire june2027 coCapped).1 = "non-agricultural-cooperative" ∧
    cell.fire { year := 2016, month := 5, day := 2 } coCapped =
      ("cooperative-with-capped-prices", .undetermined [coopForm, reduction]) ∧
    cell.fire june2017 coCapped =
      ("cooperative-with-capped-prices", .undetermined [coopForm, reduction]) ∧
    cell.fire june2018 coCapped =
      ("cooperative-with-capped-prices", .undetermined [coopForm, reduction]) ∧
    cell.fire { year := 2019, month := 10, day := 28 } coCapped =
      ("cooperative-with-capped-prices", .undetermined [coopForm, reduction]) ∧
    cell.fire { year := 2019, month := 10, day := 29 } coCapped =
      ("cooperative-with-capped-prices", .undetermined [coopForm, reduction]) ∧
    cell.fire june2020 coCapped =
      ("cooperative-with-capped-prices", .undetermined [coopForm, reduction]) ∧
    cell.fire { year := 2021, month := 9, day := 17 } coCapped =
      ("cooperative-with-capped-prices", .undetermined [coopForm, reduction]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.TaxCorporateIncomeRate
