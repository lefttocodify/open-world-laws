import OWL.World.ES.Cells.TaxVatStandardRate.Encoding

/-!
# Spain's standard rate of consumption tax: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.TaxVatStandardRate

open OWL OWL.Topics.Tax.VatStandardRate.V1

/-- A day in December 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The standard rate today is 21 per cent, in the general branch. -/
theorem twenty_one_per_cent :
    (cell.standard day2026).1 = "tipo-general" ∧
    (cell.standard day2026).2 = .determined { rate := { num := 21, den := 100 } } [a90in2012] := by
  decide +kernel

/-- 15 per cent from the law's first day to 31 December 1994. -/
theorem fifteen_per_cent_from_1_january_1993 :
    (cell.standard { year := 1993, month := 1, day := 1 }).1 = "tipo-general" ∧
    (cell.standard { year := 1993, month := 1, day := 1 }).2 =
      .determined { rate := { num := 15, den := 100 } } [a90in1993] ∧
    (cell.standard { year := 1994, month := 12, day := 31 }).2 =
      .determined { rate := { num := 15, den := 100 } } [a90in1993] := by
  decide +kernel

/-- From 1 to 19 January 1995 the rate waits for the Law 41/1994, which the mirror does not
hold, and the branch cites no wording of article 90. -/
theorem a_gap_from_1_to_19_january_1995 :
    (cell.standard { year := 1995, month := 1, day := 1 }).2 = .undetermined [budget1995] ∧
    (cell.standard { year := 1995, month := 1, day := 19 }).2 = .undetermined [budget1995] ∧
    early1995.general.basis = [a1] := by
  decide +kernel

/-- 16 per cent from 20 January 1995 to 30 June 2010. -/
theorem sixteen_per_cent_from_20_january_1995 :
    (cell.standard { year := 1995, month := 1, day := 20 }).2 =
      .determined { rate := { num := 16, den := 100 } } [a90in1995] ∧
    (cell.standard { year := 2010, month := 6, day := 30 }).2 =
      .determined { rate := { num := 16, den := 100 } } [a90in1995] := by
  decide +kernel

/-- 18 per cent from 1 July 2010 to 14 July 2012. -/
theorem eighteen_per_cent_from_1_july_2010 :
    (cell.standard { year := 2010, month := 7, day := 1 }).2 =
      .determined { rate := { num := 18, den := 100 } } [a90in2010] ∧
    (cell.standard { year := 2012, month := 7, day := 14 }).2 =
      .determined { rate := { num := 18, den := 100 } } [a90in2010] := by
  decide +kernel

/-- From 15 July to 31 August 2012 the rate waits for the Real Decreto-ley 20/2012, which the
mirror does not hold, and the branch does not cite the wording of article 90 that the mirror
dates 15 July 2012. -/
theorem a_gap_from_15_july_to_31_august_2012 :
    (cell.standard { year := 2012, month := 7, day := 15 }).2 = .undetermined [decree2012] ∧
    (cell.standard { year := 2012, month := 8, day := 31 }).2 = .undetermined [decree2012] ∧
    summer2012.general.basis = [a1] := by
  decide +kernel

/-- 21 per cent from 1 September 2012, citing the wording that the mirror dates 15 July 2012. -/
theorem twenty_one_per_cent_from_1_september_2012 :
    (cell.standard { year := 2012, month := 9, day := 1 }).1 = "tipo-general" ∧
    (cell.standard { year := 2012, month := 9, day := 1 }).2 =
      .determined { rate := { num := 21, den := 100 } } [a90in2012] := by
  decide +kernel

/-- Each gap names its own norm, and nothing else is left open on those days. -/
theorem each_gap_names_its_norm :
    blockersOf (cell.standard { year := 1995, month := 1, day := 10 }).2 = [budget1995] ∧
    blockersOf (cell.standard { year := 2012, month := 8, day := 1 }).2 = [decree2012] := by
  decide +kernel

/-- 21 per cent is twenty-one hundredths, and not twenty-one thousandths. -/
theorem twenty_one_hundredths :
    Same.same (cell.standard day2026).2
      (.determined { rate := { num := 210, den := 1000 } } [a90in2012]) = true ∧
    Same.same (cell.standard day2026).2
      (.determined { rate := { num := 21, den := 1000 } } [a90in2012]) = false := by
  decide +kernel

/-- Nothing in today's answer is left open or to a person. -/
theorem nothing_left_open :
    blockersOf (cell.standard day2026).2 = [] := by
  decide +kernel

/-- Before the law's first day the cell gives no answer. -/
theorem outside_coverage_before_1_january_1993 :
    (cell.standard { year := 1992, month := 12, day := 31 }).1 = "outside-coverage" := by
  decide

end OWL.World.ES.Cells.TaxVatStandardRate
