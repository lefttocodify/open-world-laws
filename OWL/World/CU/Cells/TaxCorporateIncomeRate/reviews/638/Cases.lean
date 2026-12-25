import OWL.World.CU.Cells.TaxCorporateIncomeRate.Encoding

/-!
# Cuba's corporate income tax rate: the cases of review 638

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The kinds of company are those of the
cell's `Local.lean`, which the reading allows.

Where the text gives no rate, a case says that the cell gives none. Where an exemption or an
exoneration applies, a case only says that the cell gives no rate above zero.
-/

namespace OWL.World.CU.Cells.TaxCorporateIncomeRate

open OWL OWL.Topics.Tax.CorporateIncomeRate.V1

def r638_co : Kind → Local :=
  fun k => { kind := k, resources := false, exemptYears := false, unit := false, cane := false,
             tied := true }

def r638_resources : Kind → Local :=
  fun k => { kind := k, resources := true, exemptYears := false, unit := false, cane := false,
             tied := true }

def r638_young : Local :=
  { kind := .association, resources := false, exemptYears := true, unit := false, cane := false,
    tied := true }

def r638_unit : Kind → Local :=
  fun k => { kind := k, resources := false, exemptYears := false, unit := true, cane := false,
             tied := true }

def r638_cane : Local :=
  { kind := .farmCoop, resources := false, exemptYears := false, unit := true, cane := true,
    tied := true }

def r638_untied : Local :=
  { kind := .mixedFarmCoop, resources := false, exemptYears := false, unit := true,
    cane := false, tied := false }

def r638_at : Date → Local → Outcome Answer :=
  fun d l => (cell.fire d l).2

def r638_rate : Date → Local → Ratio → Bool :=
  fun d l r => (r638_at d l).value?.any (fun a =>
    a.rates.bands.all (fun b => b.rate.equal r))

def r638_none : Date → Local → Bool :=
  fun d l => !(r638_at d l).value?.any (fun _ => true)

def r638_nothing : Date → Local → Bool :=
  fun d l => (r638_at d l).value?.all (fun a =>
    a.rates.bands.all (fun b => b.rate.equal { num := 0, den := 1 }))

/-- Ley 114 article 52: thirty-five per cent in general. -/
theorem r638_general_2013_first_day :
    r638_rate { year := 2013, month := 1, day := 1 } (r638_co .ordinary)
      { num := 35, den := 100 } = true := by
  and_intros <;> rfl

/-- The budget law holds for its whole year. -/
theorem r638_general_2013_last_day :
    r638_rate { year := 2013, month := 12, day := 31 } (r638_co .ordinary)
      { num := 35, den := 100 } = true := by
  and_intros <;> rfl

/-- The budget law of 2019: thirty-five per cent in general. -/
theorem r638_general_2019 :
    r638_rate { year := 2019, month := 1, day := 1 } (r638_co .ordinary)
      { num := 35, den := 100 } = true := by
  and_intros <;> rfl

/-- The budget law of 2020: thirty-five per cent in general. -/
theorem r638_general_2020 :
    r638_rate { year := 2020, month := 1, day := 1 } (r638_co .ordinary)
      { num := 35, den := 100 } = true := by
  and_intros <;> rfl

/-- The budget law of 2021: thirty-five per cent in general. -/
theorem r638_general_2021 :
    r638_rate { year := 2021, month := 1, day := 1 } (r638_co .ordinary)
      { num := 35, den := 100 } = true := by
  and_intros <;> rfl

/-- The budget law of 2022: thirty-five per cent in general. -/
theorem r638_general_2022 :
    r638_rate { year := 2022, month := 1, day := 1 } (r638_co .ordinary)
      { num := 35, den := 100 } = true := by
  and_intros <;> rfl

/-- The budget law of 2023: thirty-five per cent in general. -/
theorem r638_general_2023 :
    r638_rate { year := 2023, month := 1, day := 1 } (r638_co .ordinary)
      { num := 35, den := 100 } = true := by
  and_intros <;> rfl

/-- The budget law of 2024: thirty-five per cent in general. -/
theorem r638_general_2024 :
    r638_rate { year := 2024, month := 1, day := 1 } (r638_co .ordinary)
      { num := 35, den := 100 } = true := by
  and_intros <;> rfl

/-- The budget law of 2025: thirty-five per cent in general. -/
theorem r638_general_2025 :
    r638_rate { year := 2025, month := 1, day := 1 } (r638_co .ordinary)
      { num := 35, den := 100 } = true := by
  and_intros <;> rfl

/-- Ley 181 article 53.1, to the end of its year. -/
theorem r638_general_2026_last_day :
    r638_rate { year := 2026, month := 12, day := 31 } (r638_co .ordinary)
      { num := 35, den := 100 } = true := by
  and_intros <;> rfl

/-- No budget law is held for 2027. -/
theorem r638_general_2027_not_fixed :
    r638_none { year := 2027, month := 1, day := 1 } (r638_co .ordinary) = true := by
  and_intros <;> rfl

/-- Article 97: the Council of Ministers may raise the rate to fifty. -/
theorem r638_resources_2019_not_fixed :
    r638_none { year := 2019, month := 1, day := 1 } (r638_resources .ordinary) = true := by
  and_intros <;> rfl

/-- Article 101: exempt. -/
theorem r638_exempt_body :
    r638_nothing { year := 2013, month := 1, day := 1 } (r638_co .exemptBody) = true ∧
      r638_nothing { year := 2019, month := 1, day := 1 } (r638_co .exemptBody) = true := by
  and_intros <;> rfl

/-- Article 98: four per cent. -/
theorem r638_nonresident_2013 :
    r638_rate { year := 2013, month := 1, day := 1 } (r638_co .nonresident)
      { num := 4, den := 100 } = true := by
  and_intros <;> rfl

/-- A year with no general rate keeps the rate of article 98. -/
theorem r638_nonresident_2015 :
    r638_rate { year := 2015, month := 1, day := 1 } (r638_co .nonresident)
      { num := 4, den := 100 } = true := by
  and_intros <;> rfl

/-- The same in 2026. -/
theorem r638_nonresident_2026 :
    r638_rate { year := 2026, month := 1, day := 1 } (r638_co .nonresident)
      { num := 4, den := 100 } = true := by
  and_intros <;> rfl

/-- The law of 1995 on foreign investment is not held. -/
theorem r638_association_before_ley_118 :
    r638_none { year := 2013, month := 1, day := 1 } (r638_co .association) = true := by
  and_intros <;> rfl

/-- Ley 118 article 36.1: fifteen per cent. -/
theorem r638_association_2015 :
    r638_rate { year := 2015, month := 1, day := 1 } (r638_co .association)
      { num := 15, den := 100 } = true := by
  and_intros <;> rfl

/-- The same, in a year of thirty-five in general. -/
theorem r638_association_2019 :
    r638_rate { year := 2019, month := 1, day := 1 } (r638_co .association)
      { num := 15, den := 100 } = true := by
  and_intros <;> rfl

/-- Article 36.2: exempt for eight years. -/
theorem r638_association_young :
    r638_nothing { year := 2019, month := 1, day := 1 } r638_young = true := by
  and_intros <;> rfl

/-- Article 36.4: the rate may be raised. -/
theorem r638_association_resources :
    r638_none { year := 2019, month := 1, day := 1 } (r638_resources .association) = true := by
  and_intros <;> rfl

/-- The benefits of the earlier law are kept, and it is not held. -/
theorem r638_earlier_foreign :
    r638_none { year := 2019, month := 1, day := 1 } (r638_co .earlierForeign) = true := by
  and_intros <;> rfl

/-- Article 111: the rate turns on the activity, by annex 1. -/
theorem r638_gross_income :
    r638_none { year := 2019, month := 1, day := 1 } (r638_co .grossIncome) = true := by
  and_intros <;> rfl

/-- Exonerated while its term runs. -/
theorem r638_new_small_2023 :
    r638_nothing { year := 2023, month := 6, day := 1 } (r638_co .newSmall) = true := by
  and_intros <;> rfl

/-- The exoneration has ended: the general rate. -/
theorem r638_new_small_2024 :
    r638_rate { year := 2024, month := 1, day := 1 } (r638_co .newSmall)
      { num := 35, den := 100 } = true := by
  and_intros <;> rfl

/-- Article 108: a scale by profit per member, not by the company's profit. -/
theorem r638_worker_coop_2015 :
    r638_none { year := 2015, month := 1, day := 1 } (r638_co .workerCoop) = true := by
  and_intros <;> rfl

/-- The same in 2024. -/
theorem r638_worker_coop_2024 :
    r638_none { year := 2024, month := 1, day := 1 } (r638_co .workerCoop) = true := by
  and_intros <;> rfl

/-- Ley 114 article 53. -/
theorem r638_farm_coop_exonerated_2013 :
    r638_nothing { year := 2013, month := 1, day := 1 } (r638_co .farmCoop) = true ∧
      r638_nothing { year := 2013, month := 1, day := 1 } (r638_unit .farmCoop) = true := by
  and_intros <;> rfl

/-- Ley 126 article 82: a unit of basic production. -/
theorem r638_farm_unit_exonerated_2019 :
    r638_nothing { year := 2019, month := 1, day := 1 } (r638_unit .farmCoop) = true := by
  and_intros <;> rfl

/-- From 2015 the budget laws name the units only. -/
theorem r638_farm_cpa_2019 :
    r638_none { year := 2019, month := 1, day := 1 } (r638_co .farmCoop) = true := by
  and_intros <;> rfl

/-- The cane sector is not exonerated, and its scale is per member. -/
theorem r638_farm_cane_2019 :
    r638_none { year := 2019, month := 1, day := 1 } r638_cane = true := by
  and_intros <;> rfl

/-- Article 369: the last step, seventeen and a half, as a fixed rate. -/
theorem r638_mixed_farm_coop :
    r638_rate { year := 2015, month := 1, day := 1 } r638_untied
      { num := 175, den := 1000 } = true ∧
      r638_rate { year := 2019, month := 1, day := 1 } r638_untied
        { num := 175, den := 1000 } = true := by
  and_intros <;> rfl

/-- Ley 114 article 53 and Ley 119 article 74. -/
theorem r638_credit_coop_exonerated :
    r638_nothing { year := 2013, month := 1, day := 1 } (r638_co .creditCoop) = true ∧
      r638_nothing { year := 2015, month := 1, day := 1 } (r638_co .creditCoop) = true := by
  and_intros <;> rfl

/-- Article 371: seventeen and a half per cent. -/
theorem r638_credit_coop_2019 :
    r638_rate { year := 2019, month := 1, day := 1 } (r638_co .creditCoop)
      { num := 175, den := 1000 } = true := by
  and_intros <;> rfl

/-- Article 371: the general rate. -/
theorem r638_other_credit_coop_2019 :
    r638_rate { year := 2019, month := 1, day := 1 } (r638_co .otherCreditCoop)
      { num := 35, den := 100 } = true := by
  and_intros <;> rfl

/-- Article 372: seventeen and a half per cent. -/
theorem r638_state_farm :
    r638_rate { year := 2013, month := 1, day := 1 } (r638_co .stateFarm)
      { num := 175, den := 1000 } = true ∧
      r638_rate { year := 2019, month := 1, day := 1 } (r638_co .stateFarm)
        { num := 175, den := 1000 } = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.TaxCorporateIncomeRate
