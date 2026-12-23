import OWL.World.ES.Cells.TaxCorporateIncomeRate.Encoding

/-!
# Spain's corporate income tax rate: the cases of review 228

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is the Law 27/2014, articles 9,
29, 69, 101, 112 and 115 and its twenty-second, thirty-fourth and forty-fourth transitional
provisions, and the eighth final provision of the Law 7/2024, as the text mirror holds them. A
date stands for the day on which the tax period begins.
-/

namespace OWL.World.ES.Cells.TaxCorporateIncomeRate

open OWL OWL.Topics.Tax.CorporateIncomeRate.V1

/-- 31 December 2014, the day before the law applied. -/
def r228eve : Date := { year := 2014, month := 12, day := 31 }

/-- 1 January 2015, the first day of a tax period that begins in 2015. -/
def r228y2015 : Date := { year := 2015, month := 1, day := 1 }

/-- 31 December 2015, the last day on which a tax period of 2015 begins. -/
def r228y2015end : Date := { year := 2015, month := 12, day := 31 }

/-- 1 January 2016, the first day without the rates of 2015. -/
def r228y2016 : Date := { year := 2016, month := 1, day := 1 }

/-- 31 December 2022, the last day before the rate of small turnover. -/
def r228y2022 : Date := { year := 2022, month := 12, day := 31 }

/-- 1 January 2023, the first day of the rate of small turnover. -/
def r228y2023 : Date := { year := 2023, month := 1, day := 1 }

/-- 31 December 2024, the day before the rates of the Law 7/2024 apply. -/
def r228y2024 : Date := { year := 2024, month := 12, day := 31 }

/-- 1 January 2025, the first day of the rates of 2025. -/
def r228y2025 : Date := { year := 2025, month := 1, day := 1 }

/-- 1 January 2026, the first day of the rates of 2026. -/
def r228y2026 : Date := { year := 2026, month := 1, day := 1 }

/-- 1 January 2027, the first day of the rates of 2027. -/
def r228y2027 : Date := { year := 2027, month := 1, day := 1 }

/-- 1 January 2028, the first day of the rates of 2028. -/
def r228y2028 : Date := { year := 2028, month := 1, day := 1 }

/-- 1 January 2029, the first day without transitional rates. -/
def r228y2029 : Date := { year := 2029, month := 1, day := 1 }

/-- The standard company, of no kind of its own. -/
def r228plain : Local :=
  { sector := .general, standing := .settled, turnover := .large, letterK := false, letterI :=
    false }

/-- A company of article 101, with a turnover of 1 million euros or more. -/
def r228small : Local :=
  { sector := .general, standing := .settled, turnover := .medium, letterK := false, letterI :=
    false }

/-- A company with a turnover under 1 million euros. -/
def r228tiny : Local :=
  { sector := .general, standing := .settled, turnover := .micro, letterK := false, letterI :=
    false }

/-- A company that meets letter k) of the thirty-fourth transitional provision. -/
def r228staffed : Local :=
  { sector := .general, standing := .settled, turnover := .large, letterK := true, letterI :=
    false }

/-- A company of a kind that letter i) of the same provision lists. -/
def r228listed : Local :=
  { sector := .general, standing := .settled, turnover := .large, letterK := false, letterI :=
    true }

/-- A new company, in its first period with a positive base or the next. -/
def r228young : Local :=
  { sector := .general, standing := .recent, turnover := .large, letterK := false, letterI :=
    false }

/-- A new company set up in 2013 or 2014. -/
def r228earlier : Local :=
  { sector := .general, standing := .early, turnover := .large, letterK := false, letterI :=
    false }

/-- A credit institution. -/
def r228bank : Local :=
  { sector := .credit, standing := .settled, turnover := .large, letterK := false, letterI :=
    false }

/-- A credit institution with a turnover under 1 million euros. -/
def r228tinyBank : Local :=
  { sector := .credit, standing := .settled, turnover := .micro, letterK := false, letterI :=
    false }

/-- A company that explores for and exploits hydrocarbons. -/
def r228driller : Local :=
  { sector := .hydrocarbons, standing := .settled, turnover := .large, letterK := false, letterI
    := false }

/-- A company that only stores the hydrocarbons of others. -/
def r228storer : Local :=
  { sector := .storage, standing := .settled, turnover := .large, letterK := false, letterI :=
    false }

/-- A fiscally protected cooperative. -/
def r228coop : Local :=
  { sector := .cooperative, standing := .settled, turnover := .large, letterK := false, letterI
    := false }

/-- A credit cooperative that is not fiscally protected. -/
def r228ruralBank : Local :=
  { sector := .creditCooperative, standing := .settled, turnover := .large, letterK := false,
    letterI := false }

/-- An entity under the regime of the Law 49/2002. -/
def r228charitable : Local :=
  { sector := .charity, standing := .settled, turnover := .large, letterK := false, letterI :=
    false }

/-- An investment fund of article 29.4. -/
def r228fund : Local :=
  { sector := .investment, standing := .settled, turnover := .large, letterK := false, letterI
    := false }

/-- A pension fund. -/
def r228pensions : Local :=
  { sector := .pension, standing := .settled, turnover := .large, letterK := false, letterI :=
    false }

/-- A shipping company taxed by tonnage. -/
def r228fleet : Local :=
  { sector := .shipping, standing := .settled, turnover := .large, letterK := false, letterI :=
    false }

/-- A community that owns common woodland. -/
def r228commons : Local :=
  { sector := .woodland, standing := .settled, turnover := .large, letterK := false, letterI :=
    false }

/-- A tax group that holds a credit institution. -/
def r228bankGroup : Local :=
  { sector := .creditGroup, standing := .settled, turnover := .large, letterK := false, letterI
    := false }

/-- An entity that article 9.1 exempts. -/
def r228state : Local :=
  { sector := .exempt, standing := .settled, turnover := .large, letterK := false, letterI :=
    false }

/-- An entity whose income is attributed to its members. -/
def r228estate : Local :=
  { sector := .attributed, standing := .settled, turnover := .large, letterK := false, letterI
    := false }

/-- A SOCIMI. -/
def r228realEstate : Local :=
  { sector := .socimi, standing := .settled, turnover := .large, letterK := false, letterI :=
    false }

/-- Whether, on a day and for a company, a statement holds of the answer. -/
def r228says : Date → Local → (Answer → Bool) → Bool := fun d l p =>
  (cell.fire d l).2.value?.map p == some true

/-- Whether these bands are the rates, whether they are marginal or not. -/
def r228flat : List Band → Answer → Bool := fun b a =>
  Same.same a.rates.bands b

/-- Whether these bands are the rates, each on its own part of the profit. -/
def r228split : List Band → Answer → Bool := fun b a =>
  a.rates.marginal && Same.same a.rates.bands b

/-- Whether, on a day and for a company, no rate is given. -/
def r228none : Date → Local → Bool := fun d l =>
  (cell.fire d l).2.value? == none

/-- 0 per cent of the whole profit. -/
def r228at0 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 0, den := 100 } }]

/-- 1 per cent of the whole profit. -/
def r228at1 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 1, den := 100 } }]

/-- 10 per cent of the whole profit. -/
def r228at10 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 10, den := 100 } }]

/-- 15 per cent of the whole profit. -/
def r228at15 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 15, den := 100 } }]

/-- 20 per cent of the whole profit. -/
def r228at20 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 20, den := 100 } }]

/-- 21 per cent of the whole profit. -/
def r228at21 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 21, den := 100 } }]

/-- 22 per cent of the whole profit. -/
def r228at22 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 22, den := 100 } }]

/-- 23 per cent of the whole profit. -/
def r228at23 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 23, den := 100 } }]

/-- 24 per cent of the whole profit. -/
def r228at24 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 24, den := 100 } }]

/-- 25 per cent of the whole profit. -/
def r228at25 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 25, den := 100 } }]

/-- 28 per cent of the whole profit. -/
def r228at28 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 28, den := 100 } }]

/-- 30 per cent of the whole profit. -/
def r228at30 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 30, den := 100 } }]

/-- 33 per cent of the whole profit. -/
def r228at33 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 33, den := 100 } }]

/-- 17 per cent to 50,000 euros and 20 per cent above. -/
def r228at17then20 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 17, den := 100 } },
    { above := { minor := 5000000, currency := "EUR" }, rate := { num := 20, den := 100 } }]

/-- 19 per cent to 50,000 euros and 21 per cent above. -/
def r228at19then21 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 19, den := 100 } },
    { above := { minor := 5000000, currency := "EUR" }, rate := { num := 21, den := 100 } }]

/-- 21 per cent to 50,000 euros and 22 per cent above. -/
def r228at21then22 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 21, den := 100 } },
    { above := { minor := 5000000, currency := "EUR" }, rate := { num := 22, den := 100 } }]

/-- 25 per cent to 300,000 euros and 28 per cent above. -/
def r228at25then28 : List Band :=
  [{ above := { minor := 0, currency := "EUR" }, rate := { num := 25, den := 100 } },
    { above := { minor := 30000000, currency := "EUR" }, rate := { num := 28, den := 100 } }]

/-- The twelfth final provision: in force on 1 January 2015, for the tax periods that begin from
that day. -/
theorem r228_eve_of_the_law_is_before_the_cell :
    (cell.standard r228eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Thirty-fourth transitional provision, letter i): 28 per cent for the periods that begin in
2015. -/
theorem r228_the_general_rate_of_2015 :
    r228says r228y2015 r228plain (r228flat r228at28) = true := by
  and_intros <;> rfl

/-- The same provision covers the periods that begin «dentro del año 2015». -/
theorem r228_the_general_rate_on_31_december_2015 :
    r228says r228y2015end r228plain (r228flat r228at28) = true := by
  and_intros <;> rfl

/-- Article 29.1: 25 per cent. -/
theorem r228_the_general_rate_of_2016 :
    r228says r228y2016 r228plain (r228flat r228at25) = true := by
  and_intros <;> rfl

/-- Letter j): 25 per cent to 300,000 euros and 28 per cent above. -/
theorem r228_small_companies_in_2015 :
    r228says r228y2015 r228small (r228split r228at25then28) = true := by
  and_intros <;> rfl

/-- Article 29.1 gave a company of article 101 no other rate until 2025. -/
theorem r228_small_companies_in_2016 :
    r228says r228y2016 r228small (r228flat r228at25) = true := by
  and_intros <;> rfl

/-- Letter k): 25 per cent under 5 million euros and 25 employees. -/
theorem r228_letter_k_in_2015 :
    r228says r228y2015 r228staffed (r228flat r228at25) = true := by
  and_intros <;> rfl

/-- Letter i), numbers 1.º to 8.º: 25 per cent. -/
theorem r228_listed_kinds_in_2015 :
    r228says r228y2015 r228listed (r228flat r228at25) = true := by
  and_intros <;> rfl

/-- Article 29.1: 15 per cent. -/
theorem r228_new_companies_in_2015 :
    r228says r228y2015 r228young (r228flat r228at15) = true := by
  and_intros <;> rfl

/-- The wording of 22 December 2024 keeps 15 per cent. -/
theorem r228_new_companies_in_2026 :
    r228says r228y2026 r228young (r228flat r228at15) = true := by
  and_intros <;> rfl

/-- Twenty-second transitional provision: the nineteenth additional provision of the text of 2004,
which the mirror does not hold. -/
theorem r228_companies_of_2013_and_2014_are_under_a_law_not_held :
    r228none r228y2015 r228earlier = true := by
  and_intros <;> rfl

/-- Article 29.6: 30 per cent. -/
theorem r228_banks_in_2015 :
    r228says r228y2015 r228bank (r228flat r228at30) = true := by
  and_intros <;> rfl

/-- Article 29.6 has not changed. -/
theorem r228_banks_in_2026 :
    r228says r228y2026 r228bank (r228flat r228at30) = true := by
  and_intros <;> rfl

/-- The scale does not reach a company with a rate other than the general one. -/
theorem r228_a_bank_of_small_turnover_in_2025 :
    r228says r228y2025 r228tinyBank (r228flat r228at30) = true := by
  and_intros <;> rfl

/-- Letter i), last paragraph but one: 33 per cent. -/
theorem r228_hydrocarbons_in_2015 :
    r228says r228y2015 r228driller (r228flat r228at33) = true := by
  and_intros <;> rfl

/-- Article 29.6: 30 per cent. -/
theorem r228_hydrocarbons_in_2016 :
    r228says r228y2016 r228driller (r228flat r228at30) = true := by
  and_intros <;> rfl

/-- Article 29.6, third paragraph: 25 per cent, in 2015 too. -/
theorem r228_storage_of_the_hydrocarbons_of_others :
    r228says r228y2015 r228storer (r228flat r228at25) = true := by
  and_intros <;> rfl

/-- Article 29.2: 20 per cent. -/
theorem r228_protected_cooperatives_until_2024 :
    r228says r228y2024 r228coop (r228flat r228at20) = true := by
  and_intros <;> rfl

/-- Letter i), number 3.º: 25 per cent. -/
theorem r228_credit_cooperatives_in_2015 :
    r228says r228y2015 r228ruralBank (r228flat r228at25) = true := by
  and_intros <;> rfl

/-- Article 29.2, second paragraph: the general rate. -/
theorem r228_credit_cooperatives_in_2016 :
    r228says r228y2016 r228ruralBank (r228flat r228at25) = true := by
  and_intros <;> rfl

/-- Article 29.3: 10 per cent. -/
theorem r228_entities_of_the_law_49_2002 :
    r228says r228y2016 r228charitable (r228flat r228at10) = true := by
  and_intros <;> rfl

/-- Article 29.4: 1 per cent. -/
theorem r228_investment_funds :
    r228says r228y2016 r228fund (r228flat r228at1) = true := by
  and_intros <;> rfl

/-- Article 29.5: nothing per hundred. -/
theorem r228_pension_funds :
    r228says r228y2016 r228pensions (r228flat r228at0) = true := by
  and_intros <;> rfl

/-- Article 115.1: the general rate of article 29.1, first paragraph, which letter i) puts at 28
per cent. -/
theorem r228_shipping_companies_in_2015 :
    r228says r228y2015 r228fleet (r228flat r228at28) = true := by
  and_intros <;> rfl

/-- Article 115.1: the general rate. -/
theorem r228_shipping_companies_in_2016 :
    r228says r228y2016 r228fleet (r228flat r228at25) = true := by
  and_intros <;> rfl

/-- Letter i), number 9.º: 25 per cent. -/
theorem r228_common_woodland_in_2015 :
    r228says r228y2015 r228commons (r228flat r228at25) = true := by
  and_intros <;> rfl

/-- Article 69: 30 per cent. -/
theorem r228_a_tax_group_with_a_bank :
    r228says r228y2016 r228bankGroup (r228flat r228at30) = true := by
  and_intros <;> rfl

/-- Article 9.1: wholly exempt. -/
theorem r228_the_state_pays_no_rate :
    r228none r228y2016 r228state = true := by
  and_intros <;> rfl

/-- Article 6.2: such entities do not pay this tax. -/
theorem r228_attributed_income_pays_no_rate :
    r228none r228y2016 r228estate = true := by
  and_intros <;> rfl

/-- Third final provision: the regime of the Law 11/2009, which the mirror does not hold. -/
theorem r228_a_socimi_is_under_a_law_not_held :
    r228none r228y2016 r228realEstate = true := by
  and_intros <;> rfl

/-- Until 31 December 2022 the general rate applies. -/
theorem r228_small_turnover_in_2022 :
    r228says r228y2022 r228tiny (r228flat r228at25) = true := by
  and_intros <;> rfl

/-- Article 29.1 in the wording of 1 January 2023: 23 per cent under 1 million euros. -/
theorem r228_small_turnover_in_2023 :
    r228says r228y2023 r228tiny (r228flat r228at23) = true := by
  and_intros <;> rfl

/-- The Law 7/2024, eighth final provision, number three: its rates are for the periods that begin
from 1 January 2025. -/
theorem r228_small_turnover_on_31_december_2024 :
    r228says r228y2024 r228tiny (r228flat r228at23) = true := by
  and_intros <;> rfl

/-- For the same reason the rate is still 25 per cent. -/
theorem r228_article_101_on_31_december_2024 :
    r228says r228y2024 r228small (r228flat r228at25) = true := by
  and_intros <;> rfl

/-- Forty-fourth transitional provision, 1 a): 21 per cent to 50,000 euros and 22 above. -/
theorem r228_small_turnover_in_2025 :
    r228says r228y2025 r228tiny (r228split r228at21then22) = true := by
  and_intros <;> rfl

/-- Forty-fourth transitional provision, 1 b): 24 per cent. -/
theorem r228_article_101_in_2025 :
    r228says r228y2025 r228small (r228flat r228at24) = true := by
  and_intros <;> rfl

/-- Article 29.1: 25 per cent. -/
theorem r228_the_general_rate_in_2025 :
    r228says r228y2025 r228plain (r228flat r228at25) = true := by
  and_intros <;> rfl

/-- Forty-fourth transitional provision, 2 a): 19 per cent to 50,000 euros and 21 above. -/
theorem r228_small_turnover_in_2026 :
    r228says r228y2026 r228tiny (r228split r228at19then21) = true := by
  and_intros <;> rfl

/-- Forty-fourth transitional provision, 2 b): 23 per cent. -/
theorem r228_article_101_in_2026 :
    r228says r228y2026 r228small (r228flat r228at23) = true := by
  and_intros <;> rfl

/-- Article 29.1: 17 per cent to 50,000 euros and 20 above, since no transitional rate is left for
them. -/
theorem r228_small_turnover_in_2027 :
    r228says r228y2027 r228tiny (r228split r228at17then20) = true := by
  and_intros <;> rfl

/-- Forty-fourth transitional provision, 3: 22 per cent. -/
theorem r228_article_101_in_2027 :
    r228says r228y2027 r228small (r228flat r228at22) = true := by
  and_intros <;> rfl

/-- Forty-fourth transitional provision, 4: 21 per cent. -/
theorem r228_article_101_in_2028 :
    r228says r228y2028 r228small (r228flat r228at21) = true := by
  and_intros <;> rfl

/-- Article 29.1: 20 per cent. -/
theorem r228_article_101_in_2029 :
    r228says r228y2029 r228small (r228flat r228at20) = true := by
  and_intros <;> rfl

/-- Article 29.1: 25 per cent. -/
theorem r228_the_general_rate_in_2029 :
    r228says r228y2029 r228plain (r228flat r228at25) = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.TaxCorporateIncomeRate
