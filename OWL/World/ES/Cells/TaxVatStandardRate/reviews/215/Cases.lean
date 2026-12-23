import OWL.World.ES.Cells.TaxVatStandardRate.Encoding

/-!
# Spain's standard rate of consumption tax: the cases of review 215

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The text is article 90.1 of the Law
37/1992 in its wordings, and the clauses that say from which day each has effect: article 78 of
the Law 41/1994, article 79 of the Law 26/2009 and article 23 of the Real Decreto-ley 20/2012, as
the text mirror holds them.
-/

namespace OWL.World.ES.Cells.TaxVatStandardRate

open OWL OWL.Topics.Tax.VatStandardRate.V1

/-- Whether, on a day, the standard sale bears this rate. -/
def r215bears : Date → Ratio → Bool := fun d r =>
  (cell.standard d).2.value?.map (fun a => Same.same a.rate r) == some true

/-- 31 December 1992. Second final provision: the law came into force on 1 January 1993. -/
theorem r215_the_day_before_the_law :
    (cell.standard { year := 1992, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- 1 January 1993. Article 90.1 as first worded: 15 per cent. -/
theorem r215_the_first_day :
    r215bears { year := 1993, month := 1, day := 1 } { num := 15, den := 100 } = true := by
  and_intros <;> rfl

/-- 31 December 1994. The day before the effect of article 78 of the Law 41/1994. -/
theorem r215_the_last_day_of_1994 :
    r215bears { year := 1994, month := 12, day := 31 } { num := 15, den := 100 } = true := by
  and_intros <;> rfl

/-- 1 January 1995. Article 78 of the Law 41/1994 has effect from 1 January 1995. -/
theorem r215_the_first_day_of_16 :
    r215bears { year := 1995, month := 1, day := 1 } { num := 16, den := 100 } = true := by
  and_intros <;> rfl

/-- 19 January 1995. The mirror dates the wording from the next day, and the clause of effect
reaches this one. -/
theorem r215_before_the_wording_of_1995 :
    r215bears { year := 1995, month := 1, day := 19 } { num := 16, den := 100 } = true := by
  and_intros <;> rfl

/-- 20 January 1995. The day from which the mirror dates the wording. -/
theorem r215_the_wording_of_1995 :
    r215bears { year := 1995, month := 1, day := 20 } { num := 16, den := 100 } = true := by
  and_intros <;> rfl

/-- 1 January 1996. The wording of 1996 changes article 90.3 alone. -/
theorem r215_the_wording_of_1996 :
    r215bears { year := 1996, month := 1, day := 1 } { num := 16, den := 100 } = true := by
  and_intros <;> rfl

/-- 1 January 2010. The Law 26/2009 is in force, and its article 79 has effect from 1 July 2010.
-/
theorem r215_the_law_of_2009_before_its_effect :
    r215bears { year := 2010, month := 1, day := 1 } { num := 16, den := 100 } = true := by
  and_intros <;> rfl

/-- 30 June 2010. The day before the effect of article 79 of the Law 26/2009. -/
theorem r215_the_last_day_of_16 :
    r215bears { year := 2010, month := 6, day := 30 } { num := 16, den := 100 } = true := by
  and_intros <;> rfl

/-- 1 July 2010. Article 79 of the Law 26/2009: 18 per cent. -/
theorem r215_the_first_day_of_18 :
    r215bears { year := 2010, month := 7, day := 1 } { num := 18, den := 100 } = true := by
  and_intros <;> rfl

/-- 15 July 2012. The Real Decreto-ley 20/2012 is in force, and its article 23 has effect from 1
September. -/
theorem r215_the_decree_of_2012_before_its_effect :
    r215bears { year := 2012, month := 7, day := 15 } { num := 18, den := 100 } = true := by
  and_intros <;> rfl

/-- 31 August 2012. The day before the effect of article 23 of the Real Decreto-ley 20/2012. -/
theorem r215_the_last_day_of_18 :
    r215bears { year := 2012, month := 8, day := 31 } { num := 18, den := 100 } = true := by
  and_intros <;> rfl

/-- 1 September 2012. Article 23 of the Real Decreto-ley 20/2012: 21 per cent. -/
theorem r215_the_first_day_of_21 :
    r215bears { year := 2012, month := 9, day := 1 } { num := 21, den := 100 } = true := by
  and_intros <;> rfl

/-- 23 December 2026. No later wording of article 90.1 is in the mirror. -/
theorem r215_the_rate_today :
    r215bears { year := 2026, month := 12, day := 23 } { num := 21, den := 100 } = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.TaxVatStandardRate
