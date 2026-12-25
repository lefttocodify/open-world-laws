import OWL.World.CU.Cells.GovLegislatureStructure.Encoding

/-!
# Cuba's structure of the legislature: the cases of review 645

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The classes are those of the cell's
`Local.lean`, which the reading allows.
-/

namespace OWL.World.CU.Cells.GovLegislatureStructure

open OWL OWL.Topics.Gov.Legislature.Structure.V1

def r645_usual : Local :=
  { ninth := false, extended := false, vacancy := false }

def r645_ninth : Local :=
  { ninth := true, extended := false, vacancy := false }

def r645_extended : Local :=
  { ninth := false, extended := true, vacancy := false }

def r645_vacancy : Local :=
  { ninth := false, extended := false, vacancy := true }

def r645_five : Date → Local → Bool :=
  fun d l => (cell.fire d l).2.value?.any (fun a =>
    a.lower.term.value?.any (fun t => t.term == some { count := 5, unit := .year }))

def r645_single : Date → Local → Bool :=
  fun d l => (cell.fire d l).2.value?.any (fun a =>
    !a.upper.isDetermined && a.upper.stops == [])

def r645_uncounted : Date → Local → Bool :=
  fun d l => (cell.fire d l).2.value?.all (fun a => !a.lower.seats.isDetermined)

/-- Article 105: the Assembly is elected for five years. -/
theorem r645_term_first_day :
    r645_five { year := 2019, month := 4, day := 10 } r645_usual = true := by
  and_intros <;> rfl

/-- The same on the last day of the electoral law of 1992. -/
theorem r645_term_last_day_of_ley_72 :
    r645_five { year := 2019, month := 7, day := 12 } r645_usual = true := by
  and_intros <;> rfl

/-- Ley 127 article 12: five years. -/
theorem r645_term_under_ley_127 :
    r645_five { year := 2019, month := 7, day := 13 } r645_usual = true := by
  and_intros <;> rfl

/-- Ley 131 article 9.1: a legislature lasts five years. -/
theorem r645_term_under_the_rules_of_2020 :
    r645_five { year := 2020, month := 1, day := 16 } r645_usual = true := by
  and_intros <;> rfl

/-- The same today. -/
theorem r645_term_today :
    r645_five { year := 2026, month := 12, day := 24 } r645_usual = true := by
  and_intros <;> rfl

/-- Article 102 and 103: one Assembly, so no upper chamber. -/
theorem r645_one_chamber_first_day :
    r645_single { year := 2019, month := 4, day := 10 } r645_usual = true := by
  and_intros <;> rfl

/-- The same under Ley 127. -/
theorem r645_one_chamber_under_ley_127 :
    r645_single { year := 2019, month := 7, day := 13 } r645_usual = true := by
  and_intros <;> rfl

/-- The same today. -/
theorem r645_one_chamber_today :
    r645_single { year := 2026, month := 12, day := 24 } r645_usual = true := by
  and_intros <;> rfl

/-- Ley 72 article 14 gives a rule by inhabitants, and no number. -/
theorem r645_no_count_under_ley_72 :
    r645_uncounted { year := 2019, month := 4, day := 10 } r645_usual = true ∧
    r645_uncounted { year := 2019, month := 7, day := 12 } r645_usual = true := by
  and_intros <;> rfl

/-- Ley 127 article 21 gives a rule by inhabitants, and no number. -/
theorem r645_no_count_under_ley_127 :
    r645_uncounted { year := 2019, month := 7, day := 13 } r645_usual = true := by
  and_intros <;> rfl

/-- The same today. -/
theorem r645_no_count_today :
    r645_uncounted { year := 2026, month := 12, day := 24 } r645_usual = true := by
  and_intros <;> rfl

/-- The first special provision keeps those deputies to the end of their mandate. -/
theorem r645_ninth_term :
    r645_five { year := 2019, month := 4, day := 10 } r645_ninth = true ∧
    r645_five { year := 2020, month := 1, day := 16 } r645_ninth = true := by
  and_intros <;> rfl

/-- The same single Assembly. -/
theorem r645_ninth_one_chamber :
    r645_single { year := 2019, month := 7, day := 13 } r645_ninth = true := by
  and_intros <;> rfl

/-- No text held gives a number for that legislature. -/
theorem r645_ninth_no_count :
    r645_uncounted { year := 2019, month := 7, day := 13 } r645_ninth = true := by
  and_intros <;> rfl

/-- Article 105, second sentence: an extended period is not five years. -/
theorem r645_extended_not_five :
    r645_five { year := 2019, month := 4, day := 10 } r645_extended = false ∧
    r645_five { year := 2026, month := 12, day := 24 } r645_extended = false := by
  and_intros <;> rfl

/-- An extension adds no chamber. -/
theorem r645_extended_one_chamber :
    r645_single { year := 2026, month := 12, day := 24 } r645_extended = true := by
  and_intros <;> rfl

/-- A seat filled later is in the same single Assembly. -/
theorem r645_vacancy_one_chamber :
    r645_single { year := 2019, month := 4, day := 10 } r645_vacancy = true ∧
    r645_single { year := 2026, month := 12, day := 24 } r645_vacancy = true := by
  and_intros <;> rfl

/-- A seat filled later fixes no number. -/
theorem r645_vacancy_no_count :
    r645_uncounted { year := 2026, month := 12, day := 24 } r645_vacancy = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovLegislatureStructure
