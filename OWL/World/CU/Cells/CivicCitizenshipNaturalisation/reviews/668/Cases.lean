import OWL.World.CU.Cells.CivicCitizenshipNaturalisation.Encoding

/-!
# Cuba's residence for naturalisation: the cases of review 668

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipNaturalisation

open OWL OWL.Topics.Civic.Citizenship.Naturalisation.V1

def r668_at : Date → Local → Outcome Answer :=
  fun d l => (cell.fire d l).2

/-- Whether the answer is a period of exactly this many years. -/
def r668_years : Date → Local → Nat → Bool :=
  fun d l n => (r668_at d l).value?.any (fun a =>
    a.residence.count == n && a.residence.unit == .year)

def r668_std : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false,
    child := false, presidential := false, earlier := .ordinary }

def r668_spouse : Local :=
  { spouse := true, progenitor := false, partner := false, adopted := false,
    child := false, presidential := false, earlier := .ordinary }

def r668_mnat : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false,
    child := false, presidential := false, earlier := .married }

def r668_parent : Local :=
  { spouse := false, progenitor := true, partner := false, adopted := false,
    child := false, presidential := false, earlier := .ordinary }

def r668_issue : Local :=
  { spouse := true, progenitor := false, partner := false, adopted := false,
    child := false, presidential := false, earlier := .issue }

def r668_issuenat : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false,
    child := false, presidential := false, earlier := .issue }

def r668_wife : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false,
    child := false, presidential := false, earlier := .wife }

def r668_desc : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false,
    child := false, presidential := false, earlier := .descendant }

def r668_honoured : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false,
    child := false, presidential := false, earlier := .honoured }

def r668_united : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false,
    child := false, presidential := false, earlier := .united }

def r668_partner : Local :=
  { spouse := false, progenitor := false, partner := true, adopted := false,
    child := false, presidential := false, earlier := .ordinary }

def r668_adopted : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := true,
    child := false, presidential := false, earlier := .ordinary }

def r668_presidential : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false,
    child := false, presidential := true, earlier := .ordinary }

/-- Decreto 358, article 8 a): five years. -/
theorem r668_std_first :
    r668_years { year := 1992, month := 7, day := 13 }
      r668_std 5 = true := by
  and_intros <;> rfl

/-- The same rule on the last day of the Constitution of 1976. -/
theorem r668_std_1976_last :
    r668_years { year := 2019, month := 4, day := 9 }
      r668_std 5 = true := by
  and_intros <;> rfl

/-- Article 35 a) of the Constitution of 2019 leaves it to the law. -/
theorem r668_std_2019 :
    r668_years { year := 2019, month := 4, day := 10 }
      r668_std 5 = true := by
  and_intros <;> rfl

/-- The last day of Decreto 358. -/
theorem r668_std_358_last :
    r668_years { year := 2026, month := 10, day := 31 }
      r668_std 5 = true := by
  and_intros <;> rfl

/-- Ley 172, article 36.1 b): five years. -/
theorem r668_std_172_first :
    r668_years { year := 2026, month := 11, day := 1 }
      r668_std 5 = true := by
  and_intros <;> rfl

/-- Article 8 b): two years after the marriage. -/
theorem r668_spouse_first :
    r668_years { year := 1992, month := 7, day := 13 }
      r668_spouse 2 = true := by
  and_intros <;> rfl

/-- The same article on its last day. -/
theorem r668_spouse_358_last :
    r668_years { year := 2026, month := 10, day := 31 }
      r668_spouse 2 = true := by
  and_intros <;> rfl

/-- Ley 172, article 36.1 c): two years. -/
theorem r668_spouse_172 :
    r668_years { year := 2026, month := 11, day := 1 }
      r668_spouse 2 = true := by
  and_intros <;> rfl

/-- Article 8 b) takes any Cuban spouse. -/
theorem r668_mnat_2000 :
    r668_years { year := 2000, month := 6, day := 15 }
      r668_mnat 2 = true := by
  and_intros <;> rfl

/-- Article 36.1 c) takes a Cuban by birth only. -/
theorem r668_mnat_172 :
    r668_years { year := 2026, month := 11, day := 1 }
      r668_mnat 5 = true := by
  and_intros <;> rfl

/-- No shorter period for a parent before Ley 172. -/
theorem r668_parent_358 :
    r668_years { year := 2026, month := 10, day := 31 }
      r668_parent 5 = true := by
  and_intros <;> rfl

/-- Article 36.1 c): the mother or father of a Cuban by birth. -/
theorem r668_parent_172 :
    r668_years { year := 2026, month := 11, day := 1 }
      r668_parent 2 = true := by
  and_intros <;> rfl

/-- Article 8 b): a child of the marriage stands in place of the two years. -/
theorem r668_issue_2000 :
    r668_years { year := 2000, month := 6, day := 15 }
      r668_issue 2 = false ∧
    r668_years { year := 2000, month := 6, day := 15 }
      r668_issue 5 = false := by
  and_intros <;> rfl

/-- The same, with a spouse who is Cuban by naturalisation. -/
theorem r668_issuenat_2000 :
    r668_years { year := 2000, month := 6, day := 15 }
      r668_issuenat 2 = false ∧
    r668_years { year := 2000, month := 6, day := 15 }
      r668_issuenat 5 = false := by
  and_intros <;> rfl

/-- A child of the marriage adds nothing under article 36.1 c). -/
theorem r668_issue_172 :
    r668_years { year := 2026, month := 11, day := 1 }
      r668_issue 2 = true := by
  and_intros <;> rfl

/-- Nor does it help the spouse of a Cuban by naturalisation. -/
theorem r668_issuenat_172 :
    r668_years { year := 2026, month := 11, day := 1 }
      r668_issuenat 5 = true := by
  and_intros <;> rfl

/-- The first transitional provision asks no residence. -/
theorem r668_wife_2000 :
    r668_years { year := 2000, month := 6, day := 15 }
      r668_wife 5 = false := by
  and_intros <;> rfl

/-- Ley 172 repeals Decreto 358. -/
theorem r668_wife_172 :
    r668_years { year := 2026, month := 11, day := 1 }
      r668_wife 5 = true := by
  and_intros <;> rfl

/-- Article 8 g) asks no residence. -/
theorem r668_desc_2000 :
    r668_years { year := 2000, month := 6, day := 15 }
      r668_desc 5 = false := by
  and_intros <;> rfl

/-- Ley 172 has no such class. -/
theorem r668_desc_172 :
    r668_years { year := 2026, month := 11, day := 1 }
      r668_desc 5 = true := by
  and_intros <;> rfl

/-- Article 30 b) and c) of 1976 and article 8 c) 2) set no period. -/
theorem r668_honoured_2000 :
    r668_years { year := 2000, month := 6, day := 15 }
      r668_honoured 5 = false := by
  and_intros <;> rfl

/-- Article 35 b) of 2019 sets no period. -/
theorem r668_honoured_2020 :
    r668_years { year := 2020, month := 6, day := 15 }
      r668_honoured 5 = false := by
  and_intros <;> rfl

/-- The earlier classes end with Decreto 358. -/
theorem r668_honoured_172 :
    r668_years { year := 2026, month := 11, day := 1 }
      r668_honoured 5 = true := by
  and_intros <;> rfl

/-- Article 36.1 c) names a Cuban by birth only. -/
theorem r668_united_172 :
    r668_years { year := 2026, month := 11, day := 1 }
      r668_united 5 = true := by
  and_intros <;> rfl

/-- Article 38.1 g) asks the certificate of the union for article 36.1 c). -/
theorem r668_partner_172 :
    r668_years { year := 2026, month := 11, day := 1 }
      r668_partner 5 = false := by
  and_intros <;> rfl

/-- Article 37 asks two years of the parents, not five of the child. -/
theorem r668_adopted_172 :
    r668_years { year := 2026, month := 11, day := 1 }
      r668_adopted 5 = false := by
  and_intros <;> rfl

/-- Article 40.2: the President may do without the period. -/
theorem r668_presidential_172 :
    r668_years { year := 2026, month := 11, day := 1 }
      r668_presidential 5 = false := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCitizenshipNaturalisation
