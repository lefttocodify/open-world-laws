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
  { sector := .credit, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- A hydrocarbon company, not new, above the thresholds. -/
def coOil : Local :=
  { sector := .hydrocarbons, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- A new company in no sector of article 29.6, above the thresholds. -/
def coNew : Local :=
  { sector := .general, standing := .recent, turnover := .large, letterK := false
    letterI := false }

/-- A new credit institution. -/
def coNewBank : Local :=
  { sector := .credit, standing := .recent, turnover := .large, letterK := false
    letterI := false }

/-- A new hydrocarbon company. -/
def coNewOil : Local :=
  { sector := .hydrocarbons, standing := .recent, turnover := .large, letterK := false
    letterI := false }

/-- A company under 1 million euros, not new, in no sector of article 29.6. -/
def coMicro : Local :=
  { sector := .general, standing := .settled, turnover := .micro, letterK := false
    letterI := false }

/-- A company of article 101 at or above 1 million euros, not new, in no sector of article 29.6. -/
def coMedium : Local :=
  { sector := .general, standing := .settled, turnover := .medium, letterK := false
    letterI := false }

/-- A credit institution under 1 million euros. -/
def coMicroBank : Local :=
  { sector := .credit, standing := .settled, turnover := .micro, letterK := false
    letterI := false }

/-- A hydrocarbon company of article 101. -/
def coMediumOil : Local :=
  { sector := .hydrocarbons, standing := .settled, turnover := .medium, letterK := false
    letterI := false }

/-- A new company under 1 million euros. -/
def coMicroNew : Local :=
  { sector := .general, standing := .recent, turnover := .micro, letterK := false
    letterI := false }

/-- A new credit institution under 1 million euros. -/
def coMicroNewBank : Local :=
  { sector := .credit, standing := .recent, turnover := .micro, letterK := false
    letterI := false }

/-- In 2015, a company of letter k) and of no other exception. -/
def coK : Local :=
  { sector := .general, standing := .settled, turnover := .large, letterK := true
    letterI := false }

/-- In 2015, a company of letter k) and of article 101. -/
def coKMedium : Local :=
  { sector := .general, standing := .settled, turnover := .medium, letterK := true
    letterI := false }

/-- In 2015, a credit institution of letter k). -/
def coKBank : Local :=
  { sector := .credit, standing := .settled, turnover := .large, letterK := true
    letterI := false }

/-- In 2015, a credit institution of letter k) and of article 101. -/
def coKMicroBank : Local :=
  { sector := .credit, standing := .settled, turnover := .micro, letterK := true
    letterI := false }

/-- In 2015, a hydrocarbon company of letter k). -/
def coKOil : Local :=
  { sector := .hydrocarbons, standing := .settled, turnover := .large, letterK := true
    letterI := false }

/-- In 2015, a hydrocarbon company of letter k) and of article 101. -/
def coKMediumOil : Local :=
  { sector := .hydrocarbons, standing := .settled, turnover := .medium, letterK := true
    letterI := false }

/-- In 2015, a new company of letter k). -/
def coKNew : Local :=
  { sector := .general, standing := .recent, turnover := .large, letterK := true
    letterI := false }

/-- In 2015, a new company of letter k) and of article 101. -/
def coKMediumNew : Local :=
  { sector := .general, standing := .recent, turnover := .medium, letterK := true
    letterI := false }

/-- In 2015, a new credit institution of letter k). -/
def coKNewBank : Local :=
  { sector := .credit, standing := .recent, turnover := .large, letterK := true
    letterI := false }

/-- In 2015, a new hydrocarbon company of letter k) and of article 101. -/
def coKMediumNewOil : Local :=
  { sector := .hydrocarbons, standing := .recent, turnover := .medium, letterK := true
    letterI := false }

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
  and_intros <;> rfl

/-- A tax period that begins before 1 January 2015 is outside the cell. -/
theorem outside_before_2015 :
    (cell.standard { year := 2014, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- 28 per cent for the tax periods that begin in 2015, and 25 per cent from 1 January 2016. -/
theorem twenty_eight_per_cent_in_2015 :
    (cell.standard { year := 2015, month := 1, day := 1 }).1 = "tipo-general" ∧
    (cell.standard { year := 2015, month := 1, day := 1 }).2 =
      .determined rate28 [f12, dt34, dt34i] ∧
    (cell.standard { year := 2015, month := 12, day := 31 }).2.value? = some rate28 ∧
    (cell.standard { year := 2016, month := 1, day := 1 }).2.value? = some rate25 := by
  and_intros <;> rfl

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
  and_intros <;> rfl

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
  and_intros <;> rfl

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
  and_intros <;> rfl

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
  and_intros <;> rfl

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
  and_intros <;> rfl

/-- In 2015, a company of article 101 pays the scale of letter j): 25 per cent of the first
300,000 euros and 28 per cent of the rest, under 1 million euros or above. -/
theorem letter_j_scale_in_2015 :
    (cell.fire { year := 2015, month := 1, day := 1 } coMedium).1 = "reduced-size" ∧
    (cell.fire { year := 2015, month := 1, day := 1 } coMedium).2.value? = some bands2015 ∧
    (cell.fire { year := 2015, month := 12, day := 31 } coMicro).2.value? = some bands2015 ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coMedium).1 = "tipo-general" := by
  and_intros <;> rfl

/-- Letter j) yields to the rates of article 29 other than the general one: a credit
institution, a hydrocarbon company and a new company of article 101 keep the rates of their
kinds in 2015. -/
theorem letter_j_yields_in_2015 :
    (cell.fire { year := 2015, month := 6, day := 1 }
      { sector := .credit, standing := .settled, turnover := .medium, letterK := false
        letterI := false }).1 =
      "credit-institution" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coMediumOil).1 = "hydrocarbons" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coMicroNew).1 = "new-company" := by
  and_intros <;> rfl

/-- In 2015, a company of letter k) and of no other exception pays 25 per cent; letter k) does
nothing from 2016. -/
theorem letter_k_in_2015 :
    (cell.fire { year := 2015, month := 6, day := 1 } coK).1 = "letter-k" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coK).2.value? = some rate25 ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coK).1 = "tipo-general" := by
  and_intros <;> rfl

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
  and_intros <;> rfl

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
  and_intros <;> rfl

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
  and_intros <;> rfl

/-- From 2023, a credit institution, a hydrocarbon company and a new company under 1 million
euros keep the rates of their kinds, and a new credit institution is left to a person. -/
theorem under_one_million_yields_in_2023 :
    (cell.fire { year := 2023, month := 6, day := 1 } coMicroBank).1 = "credit-institution" ∧
    (cell.fire { year := 2023, month := 6, day := 1 }
      { sector := .hydrocarbons, standing := .settled, turnover := .micro, letterK := false
        letterI := false }).1 =
      "hydrocarbons" ∧
    (cell.fire { year := 2023, month := 6, day := 1 } coMicroNew).1 = "new-company" ∧
    (cell.fire { year := 2023, month := 6, day := 1 } coMicroNewBank).1 =
      "new-in-article-29-6" := by
  and_intros <;> rfl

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
  and_intros <;> rfl

/-- In 2025, a company under 1 million euros pays the scale of 21 and 22 per cent, and one of
article 101 above it pays 24 per cent. -/
theorem scale_and_article_101_in_2025 :
    (cell.fire { year := 2025, month := 1, day := 1 } coMicro).1 = "under-one-million" ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coMicro).2.value? = some bands2025 ∧
    (cell.fire { year := 2025, month := 12, day := 31 } coMedium).1 = "reduced-size" ∧
    (cell.fire { year := 2025, month := 12, day := 31 } coMedium).2.value? = some rate24 := by
  and_intros <;> rfl

/-- In 2026, a company under 1 million euros pays the scale of 19 and 21 per cent, and one of
article 101 above it pays 23 per cent. -/
theorem scale_and_article_101_in_2026 :
    (cell.fire { year := 2026, month := 1, day := 1 } coMicro).1 = "under-one-million" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coMicro).2.value? = some bands2026 ∧
    (cell.fire { year := 2026, month := 12, day := 31 } coMedium).1 = "reduced-size" ∧
    (cell.fire { year := 2026, month := 12, day := 31 } coMedium).2.value? = some rate23 := by
  and_intros <;> rfl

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
  and_intros <;> rfl

/-- From 2025, the scale and the rate of article 101 yield to the rates of a credit institution,
a hydrocarbon company and a new company. -/
theorem small_company_rates_yield_from_2025 :
    (cell.fire { year := 2025, month := 6, day := 1 } coMicroBank).1 = "credit-institution" ∧
    (cell.fire { year := 2026, month := 6, day := 1 } coMediumOil).1 = "hydrocarbons" ∧
    (cell.fire { year := 2027, month := 6, day := 1 } coMicroNew).1 = "new-company" ∧
    (cell.fire { year := 2029, month := 6, day := 1 } coMicroNewBank).1 =
      "new-in-article-29-6" := by
  and_intros <;> rfl

/-- An entity that article 9.1 exempts entirely. -/
def coExempt : Local :=
  { sector := .exempt, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- An entity that article 9.1 exempts entirely, set up in 2014. -/
def coExemptEarly : Local :=
  { sector := .exempt, standing := .early, turnover := .large, letterK := false
    letterI := false }

/-- The representative entity of a tax group that holds a credit institution. -/
def coGroup : Local :=
  { sector := .creditGroup, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- The same, set up in 2014, of article 101 and of letter k). -/
def coGroupEarly : Local :=
  { sector := .creditGroup, standing := .early, turnover := .medium, letterK := true
    letterI := false }

/-- The same, new and under 1 million euros. -/
def coGroupNewMicro : Local :=
  { sector := .creditGroup, standing := .recent, turnover := .micro, letterK := false
    letterI := false }

/-- A new company set up in 2014, of no kind with a rate of its own, under 1 million euros, and
of letter k) in 2015. -/
def coEarly : Local :=
  { sector := .general, standing := .early, turnover := .micro, letterK := true
    letterI := false }

/-- A cooperative of no kind that article 29.2 names, set up in 2014. -/
def coEarlyOther : Local :=
  { sector := .unprotected, standing := .early, turnover := .large, letterK := false
    letterI := false }

/-- A SOCIMI set up in 2014. -/
def coEarlySocimi : Local :=
  { sector := .socimi, standing := .early, turnover := .large, letterK := false
    letterI := false }

/-- A cooperative of no kind that article 29.2 names, under 1 million euros. -/
def coOther : Local :=
  { sector := .unprotected, standing := .settled, turnover := .micro, letterK := false
    letterI := false }

/-- A SOCIMI. -/
def coSocimi : Local :=
  { sector := .socimi, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- A company that only stores the hydrocarbons of others, above the thresholds. -/
def coStore : Local :=
  { sector := .storage, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- The same, under 1 million euros. -/
def coStoreMicro : Local :=
  { sector := .storage, standing := .settled, turnover := .micro, letterK := false
    letterI := false }

/-- The same, of article 101 above 1 million euros. -/
def coStoreMedium : Local :=
  { sector := .storage, standing := .settled, turnover := .medium, letterK := false
    letterI := false }

/-- The same, of article 101 and, in 2015, of letter k). -/
def coStoreK : Local :=
  { sector := .storage, standing := .settled, turnover := .medium, letterK := true
    letterI := false }

/-- The same, new. -/
def coStoreNew : Local :=
  { sector := .storage, standing := .recent, turnover := .large, letterK := false
    letterI := false }

/-- The same, new and, in 2015, of letter k). -/
def coStoreNewK : Local :=
  { sector := .storage, standing := .recent, turnover := .large, letterK := true
    letterI := false }

/-- A protected cooperative, above the thresholds. -/
def coCoop : Local :=
  { sector := .cooperative, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- The same, under 1 million euros. -/
def coCoopMicro : Local :=
  { sector := .cooperative, standing := .settled, turnover := .micro, letterK := false
    letterI := false }

/-- The same, of article 101 above 1 million euros. -/
def coCoopMedium : Local :=
  { sector := .cooperative, standing := .settled, turnover := .medium, letterK := false
    letterI := false }

/-- The same, of letter k) in 2015. -/
def coCoopK : Local :=
  { sector := .cooperative, standing := .settled, turnover := .large, letterK := true
    letterI := false }

/-- The same, new. -/
def coCoopNew : Local :=
  { sector := .cooperative, standing := .recent, turnover := .large, letterK := false
    letterI := false }

/-- The same, new and of letter k) in 2015. -/
def coCoopNewK : Local :=
  { sector := .cooperative, standing := .recent, turnover := .large, letterK := true
    letterI := false }

/-- A credit cooperative, not fiscally protected, above the thresholds. -/
def coCredCoop : Local :=
  { sector := .creditCooperative, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- The same, under 1 million euros. -/
def coCredCoopMicro : Local :=
  { sector := .creditCooperative, standing := .settled, turnover := .micro, letterK := false
    letterI := false }

/-- The same, of article 101 above 1 million euros. -/
def coCredCoopMedium : Local :=
  { sector := .creditCooperative, standing := .settled, turnover := .medium, letterK := false
    letterI := false }

/-- The same, of article 101 and of letter k) in 2015. -/
def coCredCoopMediumK : Local :=
  { sector := .creditCooperative, standing := .settled, turnover := .medium, letterK := true
    letterI := false }

/-- The same, new. -/
def coCredCoopNew : Local :=
  { sector := .creditCooperative, standing := .recent, turnover := .large, letterK := false
    letterI := false }

/-- A credit cooperative that is fiscally protected too. -/
def coBoth : Local :=
  { sector := .protectedCredit, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- An entity of the Law 49/2002. -/
def coCharity : Local :=
  { sector := .charity, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- The same, of letter k) in 2015. -/
def coCharityK : Local :=
  { sector := .charity, standing := .settled, turnover := .large, letterK := true
    letterI := false }

/-- The same, new and under 1 million euros. -/
def coCharityNew : Local :=
  { sector := .charity, standing := .recent, turnover := .micro, letterK := false
    letterI := false }

/-- An investment company or fund of article 29.4. -/
def coFund : Local :=
  { sector := .investment, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- The same, new and of letter k) in 2015. -/
def coFundKNew : Local :=
  { sector := .investment, standing := .recent, turnover := .large, letterK := true
    letterI := false }

/-- A pension fund under 1 million euros. -/
def coPension : Local :=
  { sector := .pension, standing := .settled, turnover := .micro, letterK := false
    letterI := false }

/-- A pension fund of letter k) in 2015. -/
def coPensionK : Local :=
  { sector := .pension, standing := .settled, turnover := .large, letterK := true
    letterI := false }

/-- In 2015, a company of a kind that letter i) lists, above the thresholds. -/
def coI : Local :=
  { sector := .general, standing := .settled, turnover := .large, letterK := false
    letterI := true }

/-- The same, of article 101. -/
def coIMedium : Local :=
  { sector := .general, standing := .settled, turnover := .medium, letterK := false
    letterI := true }

/-- The same, of article 101 and of letter k). -/
def coIKMedium : Local :=
  { sector := .general, standing := .settled, turnover := .medium, letterK := true
    letterI := true }

/-- The same, new. -/
def coINew : Local :=
  { sector := .general, standing := .recent, turnover := .large, letterK := false
    letterI := true }

/-- The same, new and of letter k). -/
def coINewK : Local :=
  { sector := .general, standing := .recent, turnover := .large, letterK := true
    letterI := true }

/-- A credit institution for which the fact of letter i) is set. -/
def coIBank : Local :=
  { sector := .credit, standing := .settled, turnover := .large, letterK := false
    letterI := true }

/-- 0 per cent on the whole taxable base, written out apart from the encoding. -/
def rate0 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 0, den := 100 } }]
        marginal := false } }

/-- 1 per cent on the whole taxable base, written out apart from the encoding. -/
def rate1 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 1, den := 100 } }]
        marginal := false } }

/-- 10 per cent on the whole taxable base, written out apart from the encoding. -/
def rate10 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 10, den := 100 } }]
        marginal := false } }

/-- 12 per cent on the whole taxable base, written out apart from the encoding. -/
def rate12 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 12, den := 100 } }]
        marginal := false } }

/-- 17 per cent on the whole taxable base, written out apart from the encoding. -/
def rate17 : Answer :=
  { rates :=
      { bands := [{ above := { minor := 0, currency := "EUR" }, rate := { num := 17, den := 100 } }]
        marginal := false } }

/-- A protected cooperative under 1 million euros from 2027: 14 per cent of the first 50,000 euros
and 17 per cent of the rest, written out apart from the encoding. -/
def coopBands : Answer :=
  { rates :=
      { bands :=
          [{ above := { minor := 0, currency := "EUR" }, rate := { num := 14, den := 100 } },
            { above := { minor := 5000000, currency := "EUR" }
              rate := { num := 17, den := 100 } }]
        marginal := true } }

/-- A political party. -/
def coParty : Local :=
  { sector := .party, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- A political party that is new, under 1 million euros. -/
def coPartyNew : Local :=
  { sector := .party, standing := .recent, turnover := .micro, letterK := false
    letterI := false }

/-- A political party set up in 2014. -/
def coPartyEarly : Local :=
  { sector := .party, standing := .early, turnover := .large, letterK := false
    letterI := false }

/-- A shipping company in the tonnage regime, above the thresholds. -/
def coShip : Local :=
  { sector := .shipping, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- The same, under 1 million euros. -/
def coShipMicro : Local :=
  { sector := .shipping, standing := .settled, turnover := .micro, letterK := false
    letterI := false }

/-- The same, of article 101. -/
def coShipMedium : Local :=
  { sector := .shipping, standing := .settled, turnover := .medium, letterK := false
    letterI := false }

/-- The same, new, and of letter k) in 2015. -/
def coShipNew : Local :=
  { sector := .shipping, standing := .recent, turnover := .large, letterK := true
    letterI := false }

/-- The same, set up in 2014 and under 1 million euros. -/
def coShipEarly : Local :=
  { sector := .shipping, standing := .early, turnover := .micro, letterK := false
    letterI := false }

/-- The same, having taken up the reduced rate for jobs. -/
def coShipJobs : Local :=
  { sector := .shipping, standing := .jobs, turnover := .medium, letterK := false
    letterI := false }

/-- A community that owns common woodland, above the thresholds. -/
def coWood : Local :=
  { sector := .woodland, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- The same, under 1 million euros. -/
def coWoodMicro : Local :=
  { sector := .woodland, standing := .settled, turnover := .micro, letterK := false
    letterI := false }

/-- The same, of article 101. -/
def coWoodMedium : Local :=
  { sector := .woodland, standing := .settled, turnover := .medium, letterK := false
    letterI := false }

/-- The same, of letter k) in 2015. -/
def coWoodK : Local :=
  { sector := .woodland, standing := .settled, turnover := .large, letterK := true
    letterI := false }

/-- The same, new. -/
def coWoodNew : Local :=
  { sector := .woodland, standing := .recent, turnover := .large, letterK := false
    letterI := false }

/-- The same, new and of letter k) in 2015. -/
def coWoodNewK : Local :=
  { sector := .woodland, standing := .recent, turnover := .large, letterK := true
    letterI := false }

/-- An entity in the regime of income attribution. -/
def coAttributed : Local :=
  { sector := .attributed, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- The same, having taken up the reduced rate for jobs. -/
def coAttributedJobs : Local :=
  { sector := .attributed, standing := .jobs, turnover := .micro, letterK := false
    letterI := false }

/-- An economic interest grouping, under 1 million euros. -/
def coGrouping : Local :=
  { sector := .grouping, standing := .settled, turnover := .micro, letterK := false
    letterI := false }

/-- The same, set up in 2014. -/
def coGroupingEarly : Local :=
  { sector := .grouping, standing := .early, turnover := .large, letterK := false
    letterI := false }

/-- An entity to which another law or a treaty gives a rate of its own. -/
def coKept : Local :=
  { sector := .kept, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- The same, set up in 2014. -/
def coKeptEarly : Local :=
  { sector := .kept, standing := .early, turnover := .medium, letterK := false
    letterI := false }

/-- A company that had taken up the reduced rate for jobs, of article 101 and, in 2015, of letter
k). -/
def coJobs : Local :=
  { sector := .general, standing := .jobs, turnover := .medium, letterK := true
    letterI := false }

/-- A cooperative of no kind that article 29.2 names, that had taken up the reduced rate for jobs.
-/
def coJobsOther : Local :=
  { sector := .unprotected, standing := .jobs, turnover := .large, letterK := false
    letterI := false }

/-- A SOCIMI that had taken up the reduced rate for jobs. -/
def coJobsSocimi : Local :=
  { sector := .socimi, standing := .jobs, turnover := .large, letterK := false
    letterI := false }

/-- A political party that had taken up the reduced rate for jobs. -/
def coJobsParty : Local :=
  { sector := .party, standing := .jobs, turnover := .large, letterK := false
    letterI := false }

/-- An entity to which another law or a treaty gives a rate of its own, that had taken up the
reduced rate for jobs. -/
def coJobsKept : Local :=
  { sector := .kept, standing := .jobs, turnover := .large, letterK := false
    letterI := false }

/-- The representative entity of a tax group that holds a credit institution, that had taken up the
reduced rate for jobs. -/
def coGroupJobs : Local :=
  { sector := .creditGroup, standing := .jobs, turnover := .micro, letterK := false
    letterI := false }

/-- A credit cooperative or rural bank that is fiscally protected too, new. -/
def coBothNew : Local :=
  { sector := .protectedCredit, standing := .recent, turnover := .large, letterK := false
    letterI := false }

/-- The same, new and of letter k) in 2015. -/
def coBothNewK : Local :=
  { sector := .protectedCredit, standing := .recent, turnover := .large, letterK := true
    letterI := false }

/-- The same, not new, above the thresholds and of letter k) in 2015. -/
def coBothK : Local :=
  { sector := .protectedCredit, standing := .settled, turnover := .large, letterK := true
    letterI := false }

/-- The same, not new, under 1 million euros. -/
def coBothMicro : Local :=
  { sector := .protectedCredit, standing := .settled, turnover := .micro, letterK := false
    letterI := false }

/-- The same, not new, of article 101. -/
def coBothMedium : Local :=
  { sector := .protectedCredit, standing := .settled, turnover := .medium, letterK := false
    letterI := false }

/-- The same, not new, of article 101 and of letter k) in 2015. -/
def coBothMediumK : Local :=
  { sector := .protectedCredit, standing := .settled, turnover := .medium, letterK := true
    letterI := false }

/-- An especially protected cooperative, above the thresholds. -/
def coSpecial : Local :=
  { sector := .especiallyProtected, standing := .settled, turnover := .large, letterK := false
    letterI := false }

/-- The same, new. -/
def coSpecialNew : Local :=
  { sector := .especiallyProtected, standing := .recent, turnover := .large, letterK := false
    letterI := false }

/-- The same, new and of letter k) in 2015. -/
def coSpecialNewK : Local :=
  { sector := .especiallyProtected, standing := .recent, turnover := .large, letterK := true
    letterI := false }

/-- The same, not new, of letter k) in 2015. -/
def coSpecialK : Local :=
  { sector := .especiallyProtected, standing := .settled, turnover := .large, letterK := true
    letterI := false }

/-- The same, not new, under 1 million euros. -/
def coSpecialMicro : Local :=
  { sector := .especiallyProtected, standing := .settled, turnover := .micro, letterK := false
    letterI := false }

/-- The same, not new, of article 101. -/
def coSpecialMedium : Local :=
  { sector := .especiallyProtected, standing := .settled, turnover := .medium, letterK := false
    letterI := false }

/-- The same, set up in 2014. -/
def coSpecialEarly : Local :=
  { sector := .especiallyProtected, standing := .early, turnover := .large, letterK := false
    letterI := false }

/-- An entity that article 9.1 exempts entirely is outside the tax in every version, citing the
wording of article 9.1 in force on the version's first day, and set up in 2014 too. -/
theorem exempt_entities_are_outside_the_tax :
    (cell.fire { year := 2015, month := 6, day := 1 } coExempt).1 = "exempt" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coExempt).2 =
      .notApplicable "Article 9.1 exempts the entity from the tax entirely, so that no rate of \
        the tax falls on it." [a9Y2015] ∧
    (cell.fire { year := 2022, month := 12, day := 31 } coExempt).1 = "exempt" ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coExemptEarly).1 = "exempt" ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coExempt).2 =
      .notApplicable "Article 9.1 exempts the entity from the tax entirely, so that no rate of \
        the tax falls on it." [a9Y2020] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coExempt).1 = "exempt" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coExempt).1 = "exempt" ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coExempt).1 = "exempt" ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coExempt).1 = "exempt" ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coExempt).1 = "exempt" := by
  and_intros <;> rfl

/-- A tax group that holds a credit institution pays 30 per cent in every version, whatever its
representative entity's age, size or, in 2015, letter k). -/
theorem a_group_with_a_credit_institution_pays_thirty :
    (cell.fire { year := 2015, month := 6, day := 1 } coGroup).1 = "credit-group" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coGroup).2 = .determined rate30 [a69] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coGroupEarly).1 = "credit-group" ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coGroup).2.value? = some rate30 ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coGroup).2.value? = some rate30 ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coGroupNewMicro).1 = "credit-group" ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coGroupNewMicro).2.value? = some rate30 ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coGroup).2.value? = some rate30 ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coGroup).2.value? = some rate30 ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coGroup).2.value? = some rate30 ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coGroup).2.value? = some rate30 := by
  and_intros <;> rfl

/-- A new company set up in 2013 or 2014 waits in every version for the text its rate rests on,
and for the law of its kind where the mirror holds neither; its size and letter k) do not reach
it. -/
theorem companies_set_up_in_2013_or_2014_wait_for_a_text :
    (cell.fire { year := 2015, month := 6, day := 1 } coEarly).1 = "set-up-in-2013-or-2014" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coEarly).2 = .undetermined [earlyGap] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coEarly).2 = .undetermined [earlyGap] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coEarly).2 = .undetermined [earlyGap] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coEarly).2 = .undetermined [earlyGap] ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coEarly).2 = .undetermined [earlyGap] ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coEarly).2 = .undetermined [earlyGap] ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coEarly).2 = .undetermined [earlyGap] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coEarly).2 = .undetermined [earlyGap] ∧
    (cell.fire { year := 2020, month := 6, day := 1 } coEarlyOther).2 =
      .undetermined [earlyGap, coopGap] ∧
    (cell.fire { year := 2026, month := 6, day := 1 } coEarlySocimi).2 =
      .undetermined [earlyGap, socimiGap] := by
  and_intros <;> rfl

/-- A cooperative of no kind that article 29.2 names and a SOCIMI wait in every version for the
laws that the first and third final provisions send them to. -/
theorem other_cooperatives_and_socimi_wait_for_their_laws :
    (cell.fire { year := 2015, month := 6, day := 1 } coOther).1 = "other-cooperative" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coOther).2 = .undetermined [coopGap] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coOther).2 = .undetermined [coopGap] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coOther).2 = .undetermined [coopGap] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coOther).1 = "other-cooperative" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coOther).1 = "other-cooperative" ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coOther).1 = "other-cooperative" ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coOther).1 = "other-cooperative" ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coOther).1 = "other-cooperative" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coSocimi).1 = "socimi" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coSocimi).2 = .undetermined [socimiGap] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coSocimi).1 = "socimi" ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coSocimi).1 = "socimi" ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coSocimi).1 = "socimi" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coSocimi).1 = "socimi" ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coSocimi).1 = "socimi" ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coSocimi).1 = "socimi" ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coSocimi).2 =
      .undetermined [socimiGap] := by
  and_intros <;> rfl

/-- A company that only stores the hydrocarbons of others pays 25 per cent: in 2015, when the
general rate is 28 per cent, under letters j) and k) too; from 2023, under 1 million euros too,
where the general rate is 23 per cent; and from 2025 above the thresholds. -/
theorem storage_of_others_hydrocarbons_pays_twenty_five :
    (cell.fire { year := 2015, month := 6, day := 1 } coStore).1 = "hydrocarbon-storage" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coStore).2 =
      .determined rate25 [a29storeY2015] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coStoreK).2.value? = some rate25 ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coStore).2 =
      .determined rate25 [a29storeY2015] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coStoreMicro).2 =
      .determined rate25 [a29storeY2023] ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coStoreMicro).2.value? = some rate25 ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coStore).2 =
      .determined rate25 [a29storeY2024] ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coStore).2.value? = some rate25 ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coStore).2.value? = some rate25 ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coStore).2.value? = some rate25 ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coStore).2.value? = some rate25 := by
  and_intros <;> rfl

/-- A new company that only stores the hydrocarbons of others is left to a person in every
version, and from 2025 so is one under the thresholds. -/
theorem storage_points_left_to_a_person :
    (cell.fire { year := 2015, month := 6, day := 1 } coStoreNew).2 =
      .undetermined [newKindY2015] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coStoreNewK).2 =
      .undetermined [newKindY2015, kNew] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coStoreNew).2 =
      .undetermined [newKindY2015] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coStoreNew).2 =
      .undetermined [newKindY2023] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coStoreNew).2 =
      .undetermined [newKindY2024] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coStoreMicro).1 = "hydrocarbon-storage" ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coStoreMicro).2 =
      .undetermined [storageSmall] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coStoreMedium).2 =
      .undetermined [storageSmall] := by
  and_intros <;> rfl

/-- A protected cooperative pays 20 per cent to 31 December 2024: in 2015 under letter j) too,
from 2016 whatever letter k) says, and from 2023 under 1 million euros too. -/
theorem protected_cooperatives_pay_twenty_to_2024 :
    (cell.fire { year := 2015, month := 6, day := 1 } coCoop).1 = "protected-cooperative" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coCoop).2 =
      .determined rate20 [a29coopY2015] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coCoopMedium).2.value? = some rate20 ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coCoop).2 =
      .determined rate20 [a29coopY2015] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coCoopK).2.value? = some rate20 ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coCoopMicro).2 =
      .determined rate20 [a29coopY2023] ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coCoop).2.value? = some rate20 := by
  and_intros <;> rfl

/-- To 31 December 2024, a new protected cooperative is left to a person, and so, in 2015, is one
of letter k). -/
theorem protected_cooperative_points_to_2024 :
    (cell.fire { year := 2015, month := 6, day := 1 } coCoopK).2 = .undetermined [kKind] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coCoopNew).2 =
      .undetermined [newKindY2015] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coCoopNewK).2 =
      .undetermined [newKindY2015, kKind, kNew] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coCoopNew).2 =
      .undetermined [newKindY2015] ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coCoopNew).2 =
      .undetermined [newKindY2023] := by
  and_intros <;> rfl

/-- From 2025 a protected cooperative pays the rates of article 29.1 less three points: 12 per
cent when new, and from 2027 14 and 17 per cent under 1 million euros, and from 2029 17 per cent
of article 101. Above the thresholds, and under them while the forty-fourth transitional
provision gives other rates, it is left to a person. -/
theorem protected_cooperatives_from_2025 :
    (cell.fire { year := 2025, month := 1, day := 1 } coCoopNew).1 = "protected-cooperative" ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coCoopNew).2 =
      .determined rate12 [a29coopY2024, a29newY2024] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coCoopNew).2.value? = some rate12 ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coCoop).2 = .undetermined [coopCap] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coCoop).2 = .undetermined [coopCap] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coCoopMicro).2 =
      .undetermined [coopTransition] ∧
    (cell.fire { year := 2026, month := 12, day := 31 } coCoopMicro).2 =
      .undetermined [coopTransition] ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coCoopMicro).2 =
      .determined coopBands [a29coopY2024, a29y2024] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coCoopMicro).2.value? = some coopBands ∧
    (cell.fire { year := 2025, month := 6, day := 1 } coCoopMedium).2 =
      .undetermined [coopTransition] ∧
    (cell.fire { year := 2028, month := 12, day := 31 } coCoopMedium).2 =
      .undetermined [coopTransition] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coCoopMedium).2 =
      .determined rate17 [a29coopY2024, a29reducedY2024] := by
  and_intros <;> rfl

/-- To 31 December 2024 a credit cooperative pays 25 per cent: in 2015 by letter i) 3.º, from
2016 as the general rate, which from 2023 is 23 per cent under 1 million euros. In 2015 its
meetings with letter j) and with a new company, and from 2016 a new one, are left to a person. -/
theorem credit_cooperatives_to_2024 :
    (cell.fire { year := 2015, month := 6, day := 1 } coCredCoop).1 = "credit-cooperative" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coCredCoop).2 =
      .determined rate25 [dt34, dt34list, dt34coop] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coCredCoopMedium).2 =
      .undetermined [iScale] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coCredCoopMediumK).2 =
      .undetermined [iScale, kScale] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coCredCoopNew).2 = .undetermined [iNew] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coCredCoop).2 =
      .determined rate25 [a29creditY2015, a29y2015] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coCredCoopNew).2 =
      .undetermined [newKindY2015] ∧
    (cell.fire { year := 2022, month := 12, day := 31 } coCredCoopMicro).2.value? = some rate25 ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coCredCoopMicro).2 =
      .determined rate23 [a29creditY2023, a29y2023] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coCredCoop).2 =
      .determined rate25 [a29creditY2023, a29y2023] ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coCredCoopNew).2 =
      .undetermined [newKindY2023] := by
  and_intros <;> rfl

/-- An entity of the Law 49/2002 pays 10 per cent in every version, new and under 1 million euros
too; in 2015 its meeting with letter k) is left to a person. -/
theorem law_49_2002_entities_pay_ten :
    (cell.fire { year := 2015, month := 6, day := 1 } coCharity).1 = "law-49-2002" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coCharity).2 =
      .determined rate10 [a29charityY2015] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coCharityNew).2.value? = some rate10 ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coCharityK).2 = .undetermined [kKind] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coCharityK).2.value? = some rate10 ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coCharityNew).2 =
      .determined rate10 [a29charityY2015, a29newY2015] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coCharity).2 =
      .determined rate10 [a29charityY2023] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coCharityNew).2 =
      .determined rate10 [a29charityY2024, a29newY2024] ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coCharity).2.value? = some rate10 ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coCharity).2.value? = some rate10 ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coCharity).2.value? = some rate10 ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coCharity).2.value? = some rate10 := by
  and_intros <;> rfl

/-- A pension fund pays 0 per cent in every version, under 1 million euros too; in 2015 its
meeting with letter k) is left to a person. -/
theorem pension_funds_pay_nothing :
    (cell.fire { year := 2015, month := 6, day := 1 } coPension).1 = "pension-fund" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coPension).2 =
      .determined rate0 [a29pensionY2015] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coPensionK).2 = .undetermined [kKind] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coPension).2.value? = some rate0 ∧
    (cell.fire { year := 2023, month := 6, day := 1 } coPension).2 =
      .determined rate0 [a29pensionY2023] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coPension).2 =
      .determined rate0 [a29pensionY2024] ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coPension).2.value? = some rate0 ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coPension).2.value? = some rate0 ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coPension).2.value? = some rate0 ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coPension).2.value? = some rate0 := by
  and_intros <;> rfl

/-- In 2015 a company of a kind that letter i) lists pays 25 per cent, and from 2016 the general
rate; its meetings with letters j) and k) and with a new company are left to a person, and the
fact changes nothing for a company of another kind. -/
theorem letter_i_in_2015 :
    (cell.fire { year := 2015, month := 1, day := 1 } coI).1 = "letter-i" ∧
    (cell.fire { year := 2015, month := 1, day := 1 } coI).2 =
      .determined rate25 [dt34, dt34list] ∧
    (cell.fire { year := 2015, month := 12, day := 31 } coI).2.value? = some rate25 ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coI).1 = "tipo-general" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coIMedium).2 = .undetermined [iScale] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coIKMedium).2 =
      .undetermined [iScale, kScale] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coINew).2 = .undetermined [iNew] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coINewK).2 = .undetermined [iNew, kNew] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coINew).1 = "new-company" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coIBank).1 = "credit-institution" := by
  and_intros <;> rfl

/-- From 2025 a credit cooperative pays the rates of article 29.1 for the year: 15 per cent when
new and 25 per cent above the thresholds; under them, the rates that the forty-fourth transitional
provision gives for 2025 to 2028, both for the purposes of article 29.1 and directly to a company
that need not pay a rate other than the general one, and from 2029 the rates of article 29.1. -/
theorem credit_cooperatives_from_2025 :
    (cell.fire { year := 2024, month := 12, day := 31 } coCredCoopMedium).2.value? =
      some rate25 ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coCredCoopNew).1 = "credit-cooperative" ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coCredCoopNew).2 =
      .determined rate15 [a29creditY2024, a29newY2024] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coCredCoop).2 =
      .determined rate25 [a29creditY2024, a29y2024] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coCredCoopMicro).2 =
      .determined bands2025 [a29creditY2024, dt44y2025, dt44microY2025] ∧
    (cell.fire { year := 2025, month := 12, day := 31 } coCredCoopMedium).2 =
      .determined rate24 [a29creditY2024, dt44y2025, dt44reducedY2025] ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coCredCoopMicro).1 = "credit-cooperative" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coCredCoopMicro).2 =
      .determined bands2026 [a29creditY2024, dt44y2026, dt44microY2026] ∧
    (cell.fire { year := 2026, month := 12, day := 31 } coCredCoopMedium).2 =
      .determined rate23 [a29creditY2024, dt44y2026, dt44reducedY2026] ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coCredCoopMicro).2 =
      .determined bands2027 [a29creditY2024, a29y2024] ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coCredCoopMedium).1 = "credit-cooperative" ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coCredCoopMedium).2 =
      .determined rate22 [a29creditY2024, dt44y2027] ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coCredCoopMicro).2.value? = some bands2027 ∧
    (cell.fire { year := 2028, month := 12, day := 31 } coCredCoopMedium).2 =
      .determined rate21 [a29creditY2024, dt44y2028] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coCredCoopMedium).1 = "credit-cooperative" ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coCredCoopMedium).2 =
      .determined rate20 [a29creditY2024, a29reducedY2024] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coCredCoopMicro).2.value? =
      some bands2027 ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coCredCoopNew).2.value? = some rate15 := by
  and_intros <;> rfl

/-- A credit cooperative that is fiscally protected too is left to a person in every version,
with every point that its age, size and, in 2015, letter k) add. -/
theorem protected_credit_cooperatives_are_left_to_a_person :
    (cell.fire { year := 2015, month := 6, day := 1 } coBoth).1 =
      "protected-credit-cooperative" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coBoth).2 = .undetermined [bothY2015] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coBothNew).2 =
      .undetermined [bothY2015, newKindY2015, iNew] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coBothNewK).2 =
      .undetermined [bothY2015, newKindY2015, iNew, kNew] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coBothK).2 =
      .undetermined [bothY2015, kKind] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coBothMedium).2 =
      .undetermined [bothY2015, iScale] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coBothMediumK).2 =
      .undetermined [bothY2015, iScale, kScale, kKind] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coBothNew).2 =
      .undetermined [bothY2015, newKindY2015] ∧
    (cell.fire { year := 2022, month := 12, day := 31 } coBothMedium).2 =
      .undetermined [bothY2015] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coBoth).2 = .undetermined [bothY2023] ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coBothNew).2 =
      .undetermined [bothY2023, newKindY2023] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coBoth).2 =
      .undetermined [bothY2024, coopCap] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coBothMicro).2 =
      .undetermined [bothY2024, coopTransition] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coBothNew).2 = .undetermined [bothY2024] ∧
    (cell.fire { year := 2026, month := 12, day := 31 } coBothMedium).2 =
      .undetermined [bothY2024, coopTransition] ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coBothMicro).2 =
      .undetermined [bothY2024] ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coBoth).2 =
      .undetermined [bothY2024, coopCap] ∧
    (cell.fire { year := 2028, month := 12, day := 31 } coBothMedium).2 =
      .undetermined [bothY2024, coopTransition] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coBothMedium).2 =
      .undetermined [bothY2024] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coBoth).2 =
      .undetermined [bothY2024, coopCap] := by
  and_intros <;> rfl

/-- An investment company or fund of article 29.4 pays 1 per cent in every version, citing the
words of each letter in the wording on the version's first day, and from 2016 to 2024 the
forty-first transitional provision too; in 2015 a new one of letter k) is left to a person. -/
theorem investment_funds_pay_one :
    (cell.fire { year := 2015, month := 6, day := 1 } coFund).1 = "one-per-cent" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coFund).2 =
      .determined rate1 [a29investY2015, a29housingY2015, a29mortgageY2015] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coFundKNew).2 =
      .undetermined [kKind, kNew] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coFundKNew).2 =
      .determined rate1
        [a29investY2015, a29housingY2015, a29mortgageY2015, dt41, a29newY2015] ∧
    (cell.fire { year := 2022, month := 12, day := 31 } coFund).2 =
      .determined rate1 [a29investY2015, a29housingY2015, a29mortgageY2015, dt41] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coFund).2 =
      .determined rate1
        [a29sicavY2023, a29investY2023, a29housingY2023, a29mortgageY2023, dt41] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coFund).2 =
      .determined rate1 [a29sicavY2024, a29investY2024, a29housingY2024, a29mortgageY2024] ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coFund).2.value? = some rate1 ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coFund).2.value? = some rate1 ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coFund).2.value? = some rate1 ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coFund).1 = "one-per-cent" ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coFund).2.value? = some rate1 := by
  and_intros <;> rfl

/-- A political party waits in every version for the law on whose terms article 9.4 exempts it
in part, new or set up in 2014 too. -/
theorem political_parties_wait_for_their_law :
    (cell.fire { year := 2015, month := 6, day := 1 } coParty).1 = "political-party" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coParty).2 = .undetermined [partyGap] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coPartyNew).1 = "political-party" ∧
    (cell.fire { year := 2022, month := 12, day := 31 } coPartyNew).2 =
      .undetermined [partyGap] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coParty).1 = "political-party" ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coParty).2 = .undetermined [partyGap] ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coParty).1 = "political-party" ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coParty).1 = "political-party" ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coParty).1 = "political-party" ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coParty).1 = "political-party" ∧
    (cell.fire { year := 2026, month := 6, day := 1 } coPartyEarly).1 =
      "set-up-in-2013-or-2014" ∧
    (cell.fire { year := 2026, month := 6, day := 1 } coPartyEarly).2 =
      .undetermined [earlyGap, partyGap] := by
  and_intros <;> rfl

/-- A shipping company in the tonnage regime pays the general rate of the first paragraph of
article 29.1 in every case: 28 per cent in 2015, new, of article 101 or of letter k) too; 25 per
cent from 2016, new too; from 2023 to 2024, 23 per cent under 1 million euros, which that
paragraph writes as the general rate; and from 2025, 25 per cent, of article 101 too. Under 1
million euros from 2025 it is left to a person. Set up in 2014, or having taken up the reduced
rate for jobs, it pays the same. -/
theorem tonnage_regime_pays_the_general_rate :
    (cell.fire { year := 2015, month := 6, day := 1 } coShip).1 = "tonnage-regime" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coShip).2 =
      .determined rate28 [a115, dt34, dt34i] ∧
    (cell.fire { year := 2015, month := 12, day := 31 } coShipNew).2.value? = some rate28 ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coShipMedium).2.value? = some rate28 ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coShipNew).1 = "tonnage-regime" ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coShipNew).2 =
      .determined rate25 [a115, a29y2015] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coShipEarly).1 = "tonnage-regime" ∧
    (cell.fire { year := 2022, month := 12, day := 31 } coShipMicro).2.value? = some rate25 ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coShipMicro).2 =
      .determined rate23 [a115, a29y2023] ∧
    (cell.fire { year := 2023, month := 6, day := 1 } coShipJobs).1 = "tonnage-regime" ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coShip).2 =
      .determined rate25 [a115, a29y2023] ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coShipMicro).2.value? = some rate23 ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coShipMedium).2 =
      .determined rate25 [a115, a29y2024] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coShipMicro).1 = "tonnage-regime" ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coShipMicro).2 =
      .undetermined [shipScale] ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coShipNew).2.value? = some rate25 ∧
    (cell.fire { year := 2026, month := 6, day := 1 } coShipMicro).2 =
      .undetermined [shipScale] ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coShip).2.value? = some rate25 ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coShipMedium).2.value? = some rate25 ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coShip).2.value? = some rate25 ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coShipMicro).2 =
      .undetermined [shipScale] := by
  and_intros <;> rfl

/-- A community that owns common woodland pays 25 per cent in 2015 by letter i) 9.º; the general
rate from 2016, which is 23 per cent under 1 million euros from 2023 to 2024; and from 2025 25
per cent above the thresholds. Under them from 2025, and a new one from 2016, it is left to a
person, and so in 2015 are its meetings with letter j) and with a new company. -/
theorem common_woodland_pays_the_general_rate :
    (cell.fire { year := 2015, month := 6, day := 1 } coWood).1 = "letter-i" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coWood).2 =
      .determined rate25 [dt34, dt34wood] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coWoodK).2.value? = some rate25 ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coWoodMedium).2 = .undetermined [iScale] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coWoodNew).2 = .undetermined [iNew] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coWoodNewK).2 =
      .undetermined [iNew, kNew] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coWood).1 = "common-woodland" ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coWood).2 =
      .determined rate25 [a112, a29y2015] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coWoodNew).2 = .undetermined [woodNew] ∧
    (cell.fire { year := 2022, month := 12, day := 31 } coWoodMicro).2.value? = some rate25 ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coWoodMicro).2 =
      .determined rate23 [a112, a29y2023] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coWoodNew).2 = .undetermined [woodNew] ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coWoodMedium).2 =
      .determined rate25 [a112, a29y2023] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coWood).2 =
      .determined rate25 [a112, a29y2024] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coWoodMicro).2 =
      .undetermined [woodSmall] ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coWoodMedium).2 =
      .undetermined [woodSmall] ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coWood).2.value? = some rate25 ∧
    (cell.fire { year := 2028, month := 12, day := 31 } coWoodMedium).2 =
      .undetermined [woodSmall] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coWoodMicro).2 =
      .undetermined [woodSmall] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coWoodNew).1 = "common-woodland" ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coWoodNew).2 =
      .undetermined [woodNew] := by
  and_intros <;> rfl

/-- An entity in the regime of income attribution is outside the tax in every version, citing
the wording of article 6.2 in force on the version's first day, and so it is having taken up the
reduced rate for jobs. -/
theorem income_attribution_is_outside_the_tax :
    (cell.fire { year := 2015, month := 6, day := 1 } coAttributed).1 = "income-attribution" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coAttributed).2 =
      .notApplicable "Article 6.2 says that the entities in the regime of income attribution are \
        not taxed by the corporate income tax, so that no rate of the tax falls on them."
        [a6Y2015] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coAttributedJobs).1 =
      "income-attribution" ∧
    (cell.fire { year := 2022, month := 12, day := 31 } coAttributed).2 =
      .notApplicable "Article 6.2 says that the entities in the regime of income attribution are \
        not taxed by the corporate income tax, so that no rate of the tax falls on them."
        [a6Y2015] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coAttributed).2 =
      .notApplicable "Article 6.2 says that the entities in the regime of income attribution are \
        not taxed by the corporate income tax, save as article 15 bis.12 provides, so that no rate \
        of the tax falls on the income it does not tax." [a6Y2022] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coAttributed).1 = "income-attribution" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coAttributed).1 = "income-attribution" ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coAttributed).1 = "income-attribution" ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coAttributedJobs).1 =
      "income-attribution" ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coAttributed).1 =
      "income-attribution" := by
  and_intros <;> rfl

/-- An economic interest grouping or a temporary joint venture pays no tax on the part of its
taxable base attributable to members resident in Spain, in every version, set up in 2014 too. -/
theorem groupings_pay_no_tax_on_their_members_part :
    (cell.fire { year := 2015, month := 6, day := 1 } coGrouping).1 = "grouping" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coGrouping).2 =
      .notApplicable "Articles 43.1 a), 44.1 a) and 45.1 relieve the grouping of paying the tax \
        on the part of its taxable base attributable to members resident in Spain, so that the \
        grouping pays no tax at any rate on it." [a43, a44, a45] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coGroupingEarly).1 = "grouping" ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coGrouping).1 = "grouping" ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coGrouping).1 = "grouping" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coGrouping).1 = "grouping" ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coGrouping).1 = "grouping" ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coGrouping).1 = "grouping" ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coGroupingEarly).1 = "grouping" := by
  and_intros <;> rfl

/-- An entity to which a provision that the repealing provision keeps in force, or a treaty,
gives a rate of its own waits in every version for those texts, and for the text of 2004 too if
it was set up in 2014 or took up the reduced rate for jobs. -/
theorem other_laws_wait_for_their_texts :
    (cell.fire { year := 2015, month := 6, day := 1 } coKept).1 = "other-law" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coKept).2 = .undetermined [keptGap] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coKept).1 = "other-law" ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coKept).2 = .undetermined [keptGap] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coKept).1 = "other-law" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coKept).1 = "other-law" ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coKept).1 = "other-law" ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coKept).1 = "other-law" ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coKept).2 = .undetermined [keptGap] ∧
    (cell.fire { year := 2020, month := 6, day := 1 } coKeptEarly).2 =
      .undetermined [earlyGap, keptGap] ∧
    (cell.fire { year := 2027, month := 6, day := 1 } coJobsKept).2 =
      .undetermined [jobsGap, keptGap] := by
  and_intros <;> rfl

/-- A company that had taken up the reduced rate for jobs of the text of 2004 waits in every
version for that text, and for the law of its kind where the mirror holds neither; its size and
letter k) do not reach it, and a kind that the law takes out of the tax, or that pays a rate in
every case, keeps its own branch. -/
theorem reduced_rate_for_jobs_waits_for_a_text :
    (cell.fire { year := 2015, month := 6, day := 1 } coJobs).1 = "reduced-rate-for-jobs" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coJobs).2 = .undetermined [jobsGap] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coJobs).2 = .undetermined [jobsGap] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coJobs).2 = .undetermined [jobsGap] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coJobs).1 = "reduced-rate-for-jobs" ∧
    (cell.fire { year := 2026, month := 1, day := 1 } coJobs).2 = .undetermined [jobsGap] ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coJobs).2 = .undetermined [jobsGap] ∧
    (cell.fire { year := 2028, month := 1, day := 1 } coJobs).2 = .undetermined [jobsGap] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coJobs).2 = .undetermined [jobsGap] ∧
    (cell.fire { year := 2018, month := 6, day := 1 } coJobsOther).2 =
      .undetermined [jobsGap, coopGap] ∧
    (cell.fire { year := 2024, month := 6, day := 1 } coJobsSocimi).2 =
      .undetermined [jobsGap, socimiGap] ∧
    (cell.fire { year := 2025, month := 6, day := 1 } coJobsParty).2 =
      .undetermined [jobsGap, partyGap] ∧
    (cell.fire { year := 2025, month := 6, day := 1 } coGroupJobs).1 = "credit-group" ∧
    (cell.fire { year := 2025, month := 6, day := 1 } coGroupJobs).2.value? = some rate30 := by
  and_intros <;> rfl

/-- An especially protected cooperative waits in every version for the law that gives it a bonus on
the tax, with every point that a protected cooperative of its age, size and, in 2015, letter k)
has, and set up in 2014, for the text of 2004 too. -/
theorem especially_protected_cooperatives_wait_for_their_law :
    (cell.fire { year := 2015, month := 6, day := 1 } coSpecial).1 =
      "especially-protected-cooperative" ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coSpecial).2 = .undetermined [bonusGap] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coSpecialK).2 =
      .undetermined [bonusGap, kKind] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coSpecialNew).2 =
      .undetermined [bonusGap, newKindY2015] ∧
    (cell.fire { year := 2015, month := 6, day := 1 } coSpecialNewK).2 =
      .undetermined [bonusGap, newKindY2015, kKind, kNew] ∧
    (cell.fire { year := 2016, month := 1, day := 1 } coSpecialNew).2 =
      .undetermined [bonusGap, newKindY2015] ∧
    (cell.fire { year := 2022, month := 12, day := 31 } coSpecialMedium).2 =
      .undetermined [bonusGap] ∧
    (cell.fire { year := 2023, month := 1, day := 1 } coSpecialMicro).2 =
      .undetermined [bonusGap] ∧
    (cell.fire { year := 2024, month := 12, day := 31 } coSpecialNew).2 =
      .undetermined [bonusGap, newKindY2023] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coSpecial).2 =
      .undetermined [bonusGap, coopCap] ∧
    (cell.fire { year := 2025, month := 1, day := 1 } coSpecialNew).2 = .undetermined [bonusGap] ∧
    (cell.fire { year := 2026, month := 12, day := 31 } coSpecialMicro).2 =
      .undetermined [bonusGap, coopTransition] ∧
    (cell.fire { year := 2027, month := 1, day := 1 } coSpecialMicro).2 =
      .undetermined [bonusGap] ∧
    (cell.fire { year := 2028, month := 12, day := 31 } coSpecialMedium).2 =
      .undetermined [bonusGap, coopTransition] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coSpecialMedium).1 =
      "especially-protected-cooperative" ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coSpecialMedium).2 =
      .undetermined [bonusGap] ∧
    (cell.fire { year := 2029, month := 1, day := 1 } coSpecial).2 =
      .undetermined [bonusGap, coopCap] ∧
    (cell.fire { year := 2020, month := 6, day := 1 } coSpecialEarly).2 =
      .undetermined [earlyGap, bonusGap] := by
  and_intros <;> rfl

end OWL.World.ES.Cells.TaxCorporateIncomeRate
