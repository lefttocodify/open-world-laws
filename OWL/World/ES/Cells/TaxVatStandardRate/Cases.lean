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
    (cell.standard day2026).2 =
      .determined { rate := { num := 21, den := 100 } } [a90in2012, effect2012, item2012] := by
  and_intros <;> rfl

/-- 15 per cent from the law's first day to 31 December 1994. -/
theorem fifteen_per_cent_from_1_january_1993 :
    (cell.standard { year := 1993, month := 1, day := 1 }).1 = "tipo-general" ∧
    (cell.standard { year := 1993, month := 1, day := 1 }).2 =
      .determined { rate := { num := 15, den := 100 } } [a90in1993] ∧
    (cell.standard { year := 1994, month := 12, day := 31 }).2 =
      .determined { rate := { num := 15, den := 100 } } [a90in1993] := by
  and_intros <;> rfl

/-- 16 per cent from 1 January 1995, the day article 78 of the Law 41/1994 names. On the days
before 20 January 1995, the day the mirror dates the wording, the cell cites that wording and the
clause, and the version rests on both. -/
theorem sixteen_per_cent_from_1_january_1995 :
    (cell.standard { year := 1995, month := 1, day := 1 }).1 = "tipo-general" ∧
    (cell.standard { year := 1995, month := 1, day := 1 }).2 =
      .determined { rate := { num := 16, den := 100 } } [a90in1995, effect1995] ∧
    (cell.standard { year := 1995, month := 1, day := 19 }).2 =
      .determined { rate := { num := 16, den := 100 } } [a90in1995, effect1995] ∧
    since1995.general.basis = [a1, a90in1995, effect1995] := by
  and_intros <;> rfl

/-- 16 per cent from 20 January 1995 to 30 June 2010. -/
theorem sixteen_per_cent_to_30_june_2010 :
    (cell.standard { year := 1995, month := 1, day := 20 }).2 =
      .determined { rate := { num := 16, den := 100 } } [a90in1995, effect1995] ∧
    (cell.standard { year := 2010, month := 6, day := 30 }).2 =
      .determined { rate := { num := 16, den := 100 } } [a90in1995, effect1995] := by
  and_intros <;> rfl

/-- 18 per cent from 1 July 2010, the day article 79 of the Law 26/2009 names, to 14 July 2012. -/
theorem eighteen_per_cent_from_1_july_2010 :
    (cell.standard { year := 2010, month := 7, day := 1 }).2 =
      .determined { rate := { num := 18, den := 100 } } [a90in2010, effect2010] ∧
    (cell.standard { year := 2012, month := 7, day := 14 }).2 =
      .determined { rate := { num := 18, den := 100 } } [a90in2010, effect2010] := by
  and_intros <;> rfl

/-- Still 18 per cent from 15 July to 31 August 2012: the mirror dates the wording of 21 per cent
15 July 2012, and article 23 of the Real Decreto-ley 20/2012 gives it effect from 1 September
2012. -/
theorem eighteen_per_cent_to_31_august_2012 :
    (cell.standard { year := 2012, month := 7, day := 15 }).1 = "tipo-general" ∧
    (cell.standard { year := 2012, month := 7, day := 15 }).2 =
      .determined { rate := { num := 18, den := 100 } } [a90in2010, effect2010] ∧
    (cell.standard { year := 2012, month := 8, day := 31 }).2 =
      .determined { rate := { num := 18, den := 100 } } [a90in2010, effect2010] := by
  and_intros <;> rfl

/-- 21 per cent from 1 September 2012, citing the wording that the mirror dates 15 July 2012 and
article 23 of the Real Decreto-ley 20/2012: its opening, which names the day, and its item on
article 90. -/
theorem twenty_one_per_cent_from_1_september_2012 :
    (cell.standard { year := 2012, month := 9, day := 1 }).1 = "tipo-general" ∧
    (cell.standard { year := 2012, month := 9, day := 1 }).2 =
      .determined { rate := { num := 21, den := 100 } } [a90in2012, effect2012, item2012] := by
  and_intros <;> rfl

/-- Nothing is left open on the days that were gaps while the mirror held neither norm. -/
theorem nothing_left_open_before_the_mirror_s_days :
    blockersOf (cell.standard { year := 1995, month := 1, day := 10 }).2 = [] ∧
    blockersOf (cell.standard { year := 2012, month := 8, day := 1 }).2 = [] := by
  and_intros <;> rfl

/-- 21 per cent is twenty-one hundredths, and not twenty-one thousandths. -/
theorem twenty_one_hundredths :
    Same.same (cell.standard day2026).2
      (.determined { rate := { num := 210, den := 1000 } } [a90in2012]) = true ∧
    Same.same (cell.standard day2026).2
      (.determined { rate := { num := 21, den := 1000 } } [a90in2012]) = false := by
  and_intros <;> rfl

/-- Nothing in today's answer is left open or to a person. -/
theorem nothing_left_open :
    blockersOf (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- Before the law's first day the cell gives no answer. -/
theorem outside_coverage_before_1_january_1993 :
    (cell.standard { year := 1992, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.TaxVatStandardRate
