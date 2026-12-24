import OWL.World.CU.Cells.MobilityDigitalNomadVisa.Encoding

/-!
# Cuba's remote work visa: the cases of review 411

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.MobilityDigitalNomadVisa

open OWL OWL.Topics.Mobility.DigitalNomadVisa.V1

/-- Ley 171, article 34: the classifications of a resident foreigner. The cases below compare
only the kind of the answer, so any citation serves them. -/
def r411_residents : Cite :=
  { source := "CU", provision := "goc-2026-290-o39/articulo-34", version := "2026-11-01"
    language := "es"
    quote := "Los extranjeros comprendidos en la categoría migratoria de residente se clasifican \
      en:" }

/-- What the reader expects: there is no permit for remote work to apply for. -/
def r411_none : Outcome OWL.Topics.Mobility.DigitalNomadVisa.V1.Answer :=
  .notApplicable "No permit for remote work." [r411_residents]

/-- The day before the laws on migration take force is not covered. -/
theorem r411_day_before :
    (cell.standard { year := 2026, month := 10, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- On their first day the laws set up no permit for remote work. -/
theorem r411_first_day :
    Same.same (cell.standard { year := 2026, month := 11, day := 1 }).2 r411_none = true := by
  and_intros <;> rfl

/-- Nor do they on the day of the reading. -/
theorem r411_reading_day :
    Same.same (cell.standard { year := 2026, month := 12, day := 24 }).2 r411_none = true := by
  and_intros <;> rfl

/-- Nor later, with no change in the mirror. -/
theorem r411_later :
    Same.same (cell.standard { year := 2028, month := 1, day := 1 }).2 r411_none = true := by
  and_intros <;> rfl

/-- The silence is not an answer of no rule: the law lists the classifications it sets up. -/
theorem r411_not_no_rule :
    Same.same (cell.standard { year := 2026, month := 12, day := 24 }).2
      (.noRule ["the reader's searches"] []) = false := by
  and_intros <;> rfl

/-- An applicant with no university degree gets the same answer. -/
theorem r411_no_degree :
    Same.same
      (cell.answer { year := 2026, month := 12, day := 24 }
        { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := false
          meetsIncome := true })
      r411_none = true := by
  and_intros <;> rfl

/-- So does one who has not worked remotely before and has no experience. -/
theorem r411_new_to_the_work :
    Same.same
      (cell.answer { year := 2026, month := 12, day := 24 }
        { age := 18, monthsRemote := 0, yearsExperience := 0, hasDegree := false
          meetsIncome := true })
      r411_none = true := by
  and_intros <;> rfl

/-- So does one whose income is small: no permit sets a minimum. -/
theorem r411_low_income :
    Same.same
      (cell.answer { year := 2026, month := 12, day := 24 }
        { age := 35, monthsRemote := 12, yearsExperience := 5, hasDegree := true
          meetsIncome := false })
      r411_none = true := by
  and_intros <;> rfl

/-- So does one of pensionable age. -/
theorem r411_old :
    Same.same
      (cell.answer { year := 2026, month := 12, day := 24 }
        { age := 70, monthsRemote := 60, yearsExperience := 40, hasDegree := true
          meetsIncome := true })
      r411_none = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.MobilityDigitalNomadVisa
