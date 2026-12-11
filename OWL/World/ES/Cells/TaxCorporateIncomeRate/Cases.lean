import OWL.World.ES.Cells.TaxCorporateIncomeRate.Encoding

/-!
# Spain's corporate income tax rate: cases

Each case is a theorem that the kernel checks. Each date is the first day of a company's tax
period.
-/

namespace OWL.World.ES.Cells.TaxCorporateIncomeRate

open OWL OWL.Topics.Tax.CorporateIncomeRate.V1

/-- A credit institution, not new, above the thresholds. -/
def coBank : Local :=
  { sector := .credit, newCompany := false, turnover := .large, letterK := false }

/-- A hydrocarbon company, not new, above the thresholds. -/
def coOil : Local :=
  { sector := .hydrocarbons, newCompany := false, turnover := .large, letterK := false }

/-- A new company in no sector of article 29.6, above the thresholds. -/
def coNew : Local :=
  { sector := .general, newCompany := true, turnover := .large, letterK := false }

/-- A new credit institution. -/
def coNewBank : Local :=
  { sector := .credit, newCompany := true, turnover := .large, letterK := false }

/-- A new hydrocarbon company. -/
def coNewOil : Local :=
  { sector := .hydrocarbons, newCompany := true, turnover := .large, letterK := false }

/-- A company under 1 million euros, not new, in no sector of article 29.6. -/
def coMicro : Local :=
  { sector := .general, newCompany := false, turnover := .micro, letterK := false }

/-- A company of article 101 at or above 1 million euros, not new, in no sector of article 29.6. -/
def coMedium : Local :=
  { sector := .general, newCompany := false, turnover := .medium, letterK := false }

/-- A credit institution under 1 million euros. -/
def coMicroBank : Local :=
  { sector := .credit, newCompany := false, turnover := .micro, letterK := false }

/-- A hydrocarbon company of article 101. -/
def coMediumOil : Local :=
  { sector := .hydrocarbons, newCompany := false, turnover := .medium, letterK := false }

/-- A new company under 1 million euros. -/
def coMicroNew : Local :=
  { sector := .general, newCompany := true, turnover := .micro, letterK := false }

/-- A new credit institution under 1 million euros. -/
def coMicroNewBank : Local :=
  { sector := .credit, newCompany := true, turnover := .micro, letterK := false }

/-- In 2015, a company of letter k) and of no other exception. -/
def coK : Local :=
  { sector := .general, newCompany := false, turnover := .large, letterK := true }

/-- In 2015, a company of letter k) and of article 101. -/
def coKMedium : Local :=
  { sector := .general, newCompany := false, turnover := .medium, letterK := true }

/-- In 2015, a credit institution of letter k). -/
def coKBank : Local :=
  { sector := .credit, newCompany := false, turnover := .large, letterK := true }

/-- In 2015, a credit institution of letter k) and of article 101. -/
def coKMicroBank : Local :=
  { sector := .credit, newCompany := false, turnover := .micro, letterK := true }

/-- In 2015, a hydrocarbon company of letter k). -/
def coKOil : Local :=
  { sector := .hydrocarbons, newCompany := false, turnover := .large, letterK := true }

/-- In 2015, a hydrocarbon company of letter k) and of article 101. -/
def coKMediumOil : Local :=
  { sector := .hydrocarbons, newCompany := false, turnover := .medium, letterK := true }

/-- In 2015, a new company of letter k). -/
def coKNew : Local :=
  { sector := .general, newCompany := true, turnover := .large, letterK := true }

/-- In 2015, a new company of letter k) and of article 101. -/
def coKMediumNew : Local :=
  { sector := .general, newCompany := true, turnover := .medium, letterK := true }

/-- In 2015, a new credit institution of letter k). -/
def coKNewBank : Local :=
  { sector := .credit, newCompany := true, turnover := .large, letterK := true }

/-- In 2015, a new hydrocarbon company of letter k) and of article 101. -/
def coKMediumNewOil : Local :=
  { sector := .hydrocarbons, newCompany := true, turnover := .medium, letterK := true }

/-- 15 per cent on the whole taxable base, written out apart from the encoding. -/
def rate15 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 15, den := 100 } }]
        marginal := false } }

/-- 20 per cent on the whole taxable base, written out apart from the encoding. -/
def rate20 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 20, den := 100 } }]
        marginal := false } }

/-- 21 per cent on the whole taxable base, written out apart from the encoding. -/
def rate21 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 21, den := 100 } }]
        marginal := false } }

/-- 22 per cent on the whole taxable base, written out apart from the encoding. -/
def rate22 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 22, den := 100 } }]
        marginal := false } }

/-- 23 per cent on the whole taxable base, written out apart from the encoding. -/
def rate23 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 23, den := 100 } }]
        marginal := false } }

/-- 24 per cent on the whole taxable base, written out apart from the encoding. -/
def rate24 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 24, den := 100 } }]
        marginal := false } }

/-- 25 per cent on the whole taxable base, written out apart from the encoding. -/
def rate25 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 25, den := 100 } }]
        marginal := false } }

/-- 28 per cent on the whole taxable base, written out apart from the encoding. -/
def rate28 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 28, den := 100 } }]
        marginal := false } }

/-- 30 per cent on the whole taxable base, written out apart from the encoding. -/
def rate30 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 30, den := 100 } }]
        marginal := false } }

/-- 33 per cent on the whole taxable base, written out apart from the encoding. -/
def rate33 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 33, den := 100 } }]
        marginal := false } }

/-- The scale of letter j) in 2015: 25 per cent of the first 300,000 euros and 28
per cent of the rest, written out apart from the encoding. -/
def bands2015 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "EUR" }, rate := { num := 25, den := 100 } },
            { above := { minor := 30000000, currency := "EUR" }
              rate := { num := 28, den := 100 } }]
        marginal := true } }

/-- Under 1 million euros in 2025: 21 per cent of the first 50,000 euros and 22 per
cent of the rest, written out apart from the encoding. -/
def bands2025 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "EUR" }, rate := { num := 21, den := 100 } },
            { above := { minor := 5000000, currency := "EUR" }
              rate := { num := 22, den := 100 } }]
        marginal := true } }

/-- Under 1 million euros in 2026: 19 per cent of the first 50,000 euros and 21 per
cent of the rest, written out apart from the encoding. -/
def bands2026 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "EUR" }, rate := { num := 19, den := 100 } },
            { above := { minor := 5000000, currency := "EUR" }
              rate := { num := 21, den := 100 } }]
        marginal := true } }

/-- Under 1 million euros from 2027: 17 per cent of the first 50,000 euros and 20
per cent of the rest, written out apart from the encoding. -/
def bands2027 : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "EUR" }, rate := { num := 17, den := 100 } },
            { above := { minor := 5000000, currency := "EUR" }
              rate := { num := 20, den := 100 } }]
        marginal := true } }

/-- For a tax period that begins on 11 December 2026, the standard company pays 25 per cent, in
the general branch, citing article 29.1 in the wording that the mirror dates 22 December 2024. -/
theorem twenty_five_per_cent_in_2026 :
    (cell.standard { year := 2026, month := 12, day := 11 }).1 = "tipo-general" ∧
    (cell.standard { year := 2026, month := 12, day := 11 }).2 =
      .determined rate25 [a29y2024] := by
  decide +kernel

/-- A tax period that begins before 1 January 2015 is outside the cell. -/
theorem outside_before_2015 :
    (cell.standard { year := 2014, month := 12, day := 31 }).1 = "outside-coverage" := by
  decide +kernel

/-- 28 per cent for the tax periods that begin in 2015, and 25 per cent from 1 January 2016. -/
theorem twenty_eight_per_cent_in_2015 :
    (cell.standard { year := 2015, month := 1, day := 1 }).1 = "tipo-general" ∧
    (cell.standard { year := 2015, month := 1, day := 1 }).2 =
      .determined rate28 [f12, dt34, dt34i] ∧
    (cell.standard { year := 2015, month := 12, day := 31 }).2.value? = some rate28 ∧
    (cell.standard { year := 2016, month := 1, day := 1 }).2.value? = some rate25 := by
  decide +kernel

/-- The general rate of 25 per cent in each version from 2016. Each version cites article 29.1
in its wording on the version's first day; the version from 1 January 2023 runs to 31 December
2024, and the version of 2025 also cites paragraph Tres of the eighth final provision of the Law
7/2024, which names its first day. -/
theorem twenty_five_per_cent_from_2016 :
    (cell.standard { year := 2016, month := 1, day := 1 }).1 = "tipo-general" ∧
    (cell.standard { year := 2016, month := 1, day := 1 }).2 = .determined rate25 [a29y2015] ∧
    (cell.standard { year := 2023, month := 1, day := 1 }).2 = .determined rate25 [a29y2023] ∧
    (cell.standard { year := 2024, month := 12, day := 22 }).2 = .determined rate25 [a29y2023] ∧
    (cell.standard { year := 2025, month := 1, day := 1 }).2 =
      .determined rate25 [a29y2024, effect2025] ∧
    (cell.standard { year := 2022, month := 12, day := 31 }).2.value? = some rate25 ∧
    (cell.standard { year := 2024, month := 12, day := 21 }).2.value? = some rate25 ∧
    (cell.standard { year := 2024, month := 12, day := 31 }).2.value? = some rate25 ∧
    (cell.standard { year := 2027, month := 1, day := 1 }).2.value? = some rate25 ∧
    (cell.standard { year := 2028, month := 1, day := 1 }).2.value? = some rate25 ∧
    (cell.standard { year := 2029, month := 1, day := 1 }).2.value? = some rate25 := by
  decide +kernel

/-- A credit institution pays 30 per cent in every version; for the periods that begin from 22
to 31 December 2024 the cell cites article 29.6 in the wording of 1 January 2023, as for the rest
of the version from that day. -/
theorem credit_institutions_pay_thirty :
    (cell.fire { year := 2015, month := 6, day := 1 } coBank).1 = "credit-institution" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coBank).2.value? = some rate30 ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coBank).2.value? = some rate30 ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coBank).2.value? = some rate30 ∧
    (cell.fire { year := 2024, month := 12, day := 22 } coBank).2 =
      .determined rate30 [a29sixY2023] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coBank).2.value? = some rate30 ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coBank).2.value? = some rate30 ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coBank).2.value? = some rate30 ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coBank).2.value? = some rate30 ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coBank).2.value? = some rate30 := by
  decide +kernel

/-- A hydrocarbon company pays 33 per cent for a period that begins in 2015, and 30 per cent
after. -/
theorem hydrocarbons_pay_thirty_three_then_thirty :
    (cell.fire { year := 2015, month := 12, day := 31 } coOil).1 = "hydrocarbons" ∧
    (cell.fire { year := 2015, month := 12, day := 31 } coOil).2 =
      .determined rate33 [dt34, dt34hydro] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coOil).2.value? = some rate30 ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coOil).2.value? = some rate30 ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coOil).2.value? = some rate30 ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coOil).2.value? = some rate30 ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coOil).2.value? = some rate30 ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coOil).2.value? = some rate30 ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coOil).2.value? = some rate30 ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coOil).2.value? = some rate30 := by
  decide +kernel

/-- A new company pays 15 per cent in every version. -/
theorem new_companies_pay_fifteen :
    (cell.fire { year := 2015, month := 6, day := 1 } coNew).1 = "new-company" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coNew).2.value? = some rate15 ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coNew).2.value? = some rate15 ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coNew).2.value? = some rate15 ∧
    (cell.fire { year := 2024, month := 12, day := 22 } coNew).2.value? = some rate15 ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coNew).2.value? = some rate15 ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coNew).2.value? = some rate15 ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coNew).2.value? = some rate15 ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coNew).2.value? = some rate15 ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coNew).2.value? = some rate15 := by
  decide +kernel

/-- Whether a new credit institution or hydrocarbon company pays 15 per cent or the rate of its
kind is left to a person, in each wording. -/
theorem new_bank_or_oil_company_is_left_to_a_person :
    (cell.fire { year := 2015, month := 6, day := 1 } coNewBank).1 = "new-in-article-29-6" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coNewBank).2 =
      .undetermined [newSectorY2015] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coNewOil).1 = "new-in-article-29-6" ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coNewOil).1 = "new-in-article-29-6" ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coNewBank).2 =
      .undetermined [newSectorY2023] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coNewBank).2 =
      .undetermined [newSectorY2024] := by
  decide +kernel

/-- In 2015, a company of article 101 pays the scale of letter j): 25 per cent of the first
300,000 euros and 28 per cent of the rest, under 1 million euros or above. -/
theorem letter_j_scale_in_2015 :
    (cell.fire { year := 2015, month := 1, day := 1 } coMedium).1 = "reduced-size" ∧
    (cell.fire { year := 2015, month := 1, day := 1 } coMedium).2.value? = some bands2015 ∧
    (cell.fire { year := 2015, month := 12, day := 31 } coMicro).2.value? = some bands2015 ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coMedium).1 = "tipo-general" := by
  decide +kernel

/-- Letter j) yields to the rates of article 29 other than the general one: a credit
institution, a hydrocarbon company and a new company of article 101 keep the rates of their
kinds in 2015. -/
theorem letter_j_yields_in_2015 :
    (cell.fire { year := 2015, month := 6, day := 1 }
      { sector := .credit, newCompany := false, turnover := .medium, letterK := false }).1 =
      "credit-institution" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coMediumOil).1 = "hydrocarbons" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coMicroNew).1 = "new-company" := by
  decide +kernel

/-- In 2015, a company of letter k) and of no other exception pays 25 per cent; letter k) does
nothing from 2016. -/
theorem letter_k_in_2015 :
    (cell.fire { year := 2015, month := 6, day := 1 } coK).1 = "letter-k" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coK).2.value? = some rate25 ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coK).1 = "tipo-general" := by
  decide +kernel

/-- In 2015, letter k) meets letter j), credit institutions and hydrocarbon companies with no
word on which prevails, and each meeting is left to a person. -/
theorem letter_k_overlaps_are_left_to_a_person :
    (cell.fire { year := 2015, month := 6, day := 1 } coKMedium).1 =
      "letter-k-and-reduced-size" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coKMedium).2 = .undetermined [kScale] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coKBank).1 = "letter-k-and-credit" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coKBank).2 = .undetermined [kCredit] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coKMicroBank).2 =
      .undetermined [kCredit, kScale] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coKOil).1 = "letter-k-and-hydrocarbons" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coKMediumOil).2 =
      .undetermined [kHydro, kScale] := by
  decide +kernel

/-- In 2015, a new company of letter k) is left to a person, with every other point its sector
and turnover add. -/
theorem new_company_under_letter_k :
    (cell.fire { year := 2015, month := 6, day := 1 } coKNew).1 = "new-and-letter-k" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coKNew).2 = .undetermined [kNew] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coKMediumNew).2 =
      .undetermined [kNew, kScale] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coKNewBank).2 =
      .undetermined [kNew, newSectorY2015, kCredit] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coKMediumNewOil).2 =
      .undetermined [kNew, newSectorY2015, kHydro, kScale] := by
  decide +kernel

/-- 23 per cent under 1 million euros for the periods that begin from 1 January 2023 to 31
December 2024, and the general rate the day before. -/
theorem twenty_three_per_cent_under_one_million :
    (cell.fire { year := 2022, month := 12, day := 31 } coMicro).1 = "tipo-general" ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coMicro).1 = "under-one-million" ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coMicro).2 =
      .determined rate23 [a29y2023] ∧
    (cell.fire { year := 2024, month := 12, day := 21 } coMicro).2.value? = some rate23 ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coMicro).2.value? = some rate23 ∧
    (cell.fire { year := 2023, month := 6, day := 1 } coMedium).1 = "tipo-general" := by
  decide +kernel

/-- From 2023, a credit institution, a hydrocarbon company and a new company under 1 million
euros keep the rates of their kinds, and a new credit institution is left to a person. -/
theorem under_one_million_yields_in_2023 :
    (cell.fire { year := 2023, month := 6, day := 1 } coMicroBank).1 = "credit-institution" ∧
    (cell.fire { year := 2023, month := 6, day := 1 }
      { sector := .hydrocarbons, newCompany := false, turnover := .micro, letterK := false }).1 =
      "hydrocarbons" ∧
    (cell.fire { year := 2023, month := 6, day := 1 } coMicroNew).1 = "new-company" ∧
    (cell.fire { year := 2023, month := 6, day := 1 } coMicroNewBank).1 =
      "new-in-article-29-6" := by
  decide +kernel

/-- For the periods that begin from 22 to 31 December 2024 the wording of 1 January 2023 still
holds, since paragraph Tres of the eighth final provision of the Law 7/2024 gives the wording of
2024 effect from 1 January 2025: a company under 1 million euros pays 23 per cent, one of article
101 above it the general 25 per cent, and the others keep the rates of their kinds. -/
theorem under_one_million_to_31_december_2024 :
    (cell.fire { year := 2024, month := 12, day := 22 } coMicro).1 = "under-one-million" ∧
    (cell.fire { year := 2024, month := 12, day := 22 } coMicro).2 =
      .determined rate23 [a29y2023] ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coMedium).1 = "tipo-general" ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coMedium).2.value? = some rate25 ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coMicroBank).1 = "credit-institution" ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coMicroNew).1 = "new-company" ∧
    from2023.general.basis = [a29y2023] := by
  decide +kernel

/-- In 2025, a company under 1 million euros pays the scale of 21 and 22 per cent, and one of
article 101 above it pays 24 per cent. -/
theorem scale_and_article_101_in_2025 :
    (cell.fire { year := 2025, month := 1, day := 1 } coMicro).1 = "under-one-million" ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coMicro).2.value? = some bands2025 ∧
    (cell.fire { year := 2025, month := 12, day := 31 } coMedium).1 = "reduced-size" ∧
    (cell.fire { year := 2025, month := 12, day := 31 } coMedium).2.value? = some rate24 := by
  decide +kernel

/-- In 2026, a company under 1 million euros pays the scale of 19 and 21 per cent, and one of
article 101 above it pays 23 per cent. -/
theorem scale_and_article_101_in_2026 :
    (cell.fire { year := 2026, month := 1, day := 1 } coMicro).1 = "under-one-million" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coMicro).2.value? = some bands2026 ∧
    (cell.fire { year := 2026, month := 12, day := 31 } coMedium).1 = "reduced-size" ∧
    (cell.fire { year := 2026, month := 12, day := 31 } coMedium).2.value? = some rate23 := by
  decide +kernel

/-- From 2027, a company under 1 million euros pays the scale of 17 and 20 per cent; one of
article 101 above it pays 22 per cent in 2027, 21 per cent in 2028 and 20 per cent from 2029. -/
theorem scale_and_article_101_from_2027 :
    (cell.fire { year := 2027, month := 1, day := 1 } coMicro).1 = "under-one-million" ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coMicro).2.value? = some bands2027 ∧
    (cell.fire { year := 2028, month := 12, day := 31 } coMicro).2.value? = some bands2027 ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coMicro).2.value? = some bands2027 ∧
    (cell.fire { year := 2027, month := 12, day := 31 } coMedium).1 = "reduced-size" ∧
    (cell.fire { year := 2027, month := 12, day := 31 } coMedium).2.value? = some rate22 ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coMedium).2.value? = some rate21 ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coMedium).2.value? = some rate20 ∧
    (cell.fire { year := 2040, month := 1, day := 1 } coMedium).2.value? = some rate20 := by
  decide +kernel

/-- From 2025, the scale and the rate of article 101 yield to the rates of a credit institution,
a hydrocarbon company and a new company. -/
theorem small_company_rates_yield_from_2025 :
    (cell.fire { year := 2025, month := 6, day := 1 } coMicroBank).1 = "credit-institution" ∧
    (cell.fire { year := 2026, month := 6, day := 1 } coMediumOil).1 = "hydrocarbons" ∧
    (cell.fire { year := 2027, month := 6, day := 1 } coMicroNew).1 = "new-company" ∧
    (cell.fire { year := 2029, month := 6, day := 1 } coMicroNewBank).1 =
      "new-in-article-29-6" := by
  decide +kernel

end OWL.World.ES.Cells.TaxCorporateIncomeRate
