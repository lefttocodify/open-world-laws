import OWL.World.CU.Cells.CivicCitizenshipNaturalisation.Encoding

/-!
# Cuba's residence for naturalisation: the cases of review 625

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipNaturalisation

open OWL OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-- The residence the cell answers, where the text settles one. -/
def r625_res : Date → Local → Option Duration :=
  fun d f => (cell.fire d f).2.value?.map (fun a => a.residence)

/-- Five years. -/
def r625_five : Duration := { count := 5, unit := .year }

/-- Two years. -/
def r625_two : Duration := { count := 2, unit := .year }

/-- The standard applicant. -/
def r625_std : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false, child := false,
    presidential := false, earlier := .ordinary }

/-- Married to a Cuban citizen by birth. -/
def r625_spouse : Local :=
  { spouse := true, progenitor := false, partner := false,
    adopted := false, child := false,
    presidential := false, earlier := .ordinary }

/-- Mother or father of a Cuban citizen by birth. -/
def r625_parent : Local :=
  { spouse := false, progenitor := true, partner := false,
    adopted := false, child := false,
    presidential := false, earlier := .ordinary }

/-- A minor adopted abroad by a Cuban. -/
def r625_adopted : Local :=
  { spouse := false, progenitor := false, partner := false,
    adopted := true, child := false,
    presidential := false, earlier := .ordinary }

/-- A minor for whom a parent naturalised in Cuba asks. -/
def r625_child : Local :=
  { spouse := false, progenitor := false, partner := false,
    adopted := false, child := true,
    presidential := false, earlier := .ordinary }

/-- Married to a person Cuban by naturalisation, without a child. -/
def r625_married : Local :=
  { spouse := false, progenitor := false, partner := false,
    adopted := false, child := false,
    presidential := false, earlier := .married }

/-- Married to a Cuban, with a child of the marriage. -/
def r625_issue : Local :=
  { spouse := false, progenitor := false, partner := false,
    adopted := false, child := false,
    presidential := false, earlier := .issue }

/-- Married to a Cuban by birth, with a child of the marriage. -/
def r625_both : Local :=
  { spouse := true, progenitor := false, partner := false,
    adopted := false, child := false,
    presidential := false, earlier := .issue }

/-- A foreign woman married to a Cuban before 10 October 1940. -/
def r625_wife : Local :=
  { spouse := false, progenitor := false, partner := false,
    adopted := false, child := false,
    presidential := false, earlier := .wife }

/-- Born abroad to a parent naturalised during the childhood, now of age. -/
def r625_grown : Local :=
  { spouse := false, progenitor := false, partner := false,
    adopted := false, child := false,
    presidential := false, earlier := .descendant }

/-- One whom an organ of the State grants citizenship or whose merits it recognises. -/
def r625_honoured : Local :=
  { spouse := false, progenitor := false, partner := false,
    adopted := false, child := false,
    presidential := false, earlier := .honoured }

/-- The day before the first day of the cell. -/
def r625_uncovered : Date := { year := 1992, month := 7, day := 12 }

/-- The first day of the cell. -/
def r625_first : Date := { year := 1992, month := 7, day := 13 }

/-- The last day of the Constitution of 1976. -/
def r625_oldlast : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def r625_new : Date := { year := 2019, month := 4, day := 10 }

/-- The last day of Decreto 358. -/
def r625_last : Date := { year := 2026, month := 10, day := 31 }

/-- The first day of Ley 172. -/
def r625_law : Date := { year := 2026, month := 11, day := 1 }

/-- The day of this reading. -/
def r625_today : Date := { year := 2026, month := 12, day := 24 }

/-- Article 8 a) of Decreto 358 asks five years of continuous residence. -/
theorem r625_std_first : r625_res r625_first r625_std = some r625_five := by
  and_intros <;> rfl

/-- The same on the last day of the Constitution of 1976. -/
theorem r625_std_old_last : r625_res r625_oldlast r625_std = some r625_five := by
  and_intros <;> rfl

/-- Article 35 a) of the Constitution of 2019 leaves it to the law, still Decreto 358. -/
theorem r625_std_new_const : r625_res r625_new r625_std = some r625_five := by
  and_intros <;> rfl

/-- Still five years on the last day of Decreto 358. -/
theorem r625_std_last : r625_res r625_last r625_std = some r625_five := by
  and_intros <;> rfl

/-- Article 36.1 b) of Ley 172 asks five years as a permanent resident. -/
theorem r625_std_law : r625_res r625_law r625_std = some r625_five := by
  and_intros <;> rfl

/-- The same today. -/
theorem r625_std_today : r625_res r625_today r625_std = some r625_five := by
  and_intros <;> rfl

/-- Article 8 b) of Decreto 358: two years after the marriage. -/
theorem r625_spouse_first : r625_res r625_first r625_spouse = some r625_two := by
  and_intros <;> rfl

/-- The same on its last day. -/
theorem r625_spouse_last : r625_res r625_last r625_spouse = some r625_two := by
  and_intros <;> rfl

/-- Article 36.1 c) of Ley 172: two years for the spouse of a Cuban by birth. -/
theorem r625_spouse_law : r625_res r625_law r625_spouse = some r625_two := by
  and_intros <;> rfl

/-- The same today. -/
theorem r625_spouse_today : r625_res r625_today r625_spouse = some r625_two := by
  and_intros <;> rfl

/-- Decreto 358 has no rule for the parent of a Cuban. -/
theorem r625_parent_last : r625_res r625_last r625_parent = some r625_five := by
  and_intros <;> rfl

/-- Article 36.1 c) of Ley 172 names the mother or father of a Cuban by birth. -/
theorem r625_parent_law : r625_res r625_law r625_parent = some r625_two := by
  and_intros <;> rfl

/-- The same today. -/
theorem r625_parent_today : r625_res r625_today r625_parent = some r625_two := by
  and_intros <;> rfl

/-- Article 8 b) says cubana and cubano, by birth or not. -/
theorem r625_married_first : r625_res r625_first r625_married = some r625_two := by
  and_intros <;> rfl

/-- The same on the last day of Decreto 358. -/
theorem r625_married_last : r625_res r625_last r625_married = some r625_two := by
  and_intros <;> rfl

/-- Article 36.1 c) of Ley 172 names a Cuban by birth only. -/
theorem r625_married_law : r625_res r625_law r625_married = some r625_five := by
  and_intros <;> rfl

/-- From Ley 172 a marriage to one who is not a Cuban by birth shortens nothing. -/
theorem r625_issue_law : r625_res r625_law r625_issue = some r625_five := by
  and_intros <;> rfl

/-- The spouse of a Cuban by birth has two years, with or without a child. -/
theorem r625_both_law : r625_res r625_law r625_both = some r625_two := by
  and_intros <;> rfl

/-- Ley 172 gives the adult child of a naturalised citizen no shorter period. -/
theorem r625_grown_law : r625_res r625_law r625_grown = some r625_five := by
  and_intros <;> rfl

/-- Ley 172 keeps no rule for a marriage before 1940. -/
theorem r625_wife_law : r625_res r625_law r625_wife = some r625_five := by
  and_intros <;> rfl

/-- Article 8 b) asks no two years where there is a child of the marriage. -/
theorem r625_issue_not_five_1 : r625_res r625_first r625_issue ≠ some r625_five := by
  decide

/-- Article 8 b) asks no two years where there is a child of the marriage. -/
theorem r625_issue_not_five_2 : r625_res r625_last r625_issue ≠ some r625_five := by
  decide

/-- Nor does it give such an applicant a period of two years. -/
theorem r625_issue_not_two_1 : r625_res r625_first r625_issue ≠ some r625_two := by
  decide

/-- Nor does it give such an applicant a period of two years. -/
theorem r625_issue_not_two_2 : r625_res r625_last r625_issue ≠ some r625_two := by
  decide

/-- The same where the Cuban is one by birth. -/
theorem r625_both_not_two : r625_res r625_last r625_both ≠ some r625_two := by
  decide

/-- Nor five. -/
theorem r625_both_not_five : r625_res r625_last r625_both ≠ some r625_five := by
  decide

/-- The first transitional provision of Decreto 358 asks no residence of her. -/
theorem r625_wife_not_five_1 : r625_res r625_first r625_wife ≠ some r625_five := by
  decide

/-- The first transitional provision of Decreto 358 asks no residence of her. -/
theorem r625_wife_not_five_2 : r625_res r625_last r625_wife ≠ some r625_five := by
  decide

/-- Article 8 g) of Decreto 358 asks no period of residence. -/
theorem r625_grown_not_five_1 : r625_res r625_first r625_grown ≠ some r625_five := by
  decide

/-- Article 8 g) of Decreto 358 asks no period of residence. -/
theorem r625_grown_not_five_2 : r625_res r625_last r625_grown ≠ some r625_five := by
  decide

/-- A minor born abroad to a naturalised parent falls under article 8 g). -/
theorem r625_child_not_five : r625_res r625_last r625_child ≠ some r625_five := by
  decide

/-- Article 30 b) and c) of 1976, article 35 b) of 2019 and article 8 c) of Decreto 358 ask no
period. -/
theorem r625_honoured_not_five_1 : r625_res r625_first r625_honoured ≠ some r625_five := by
  decide

/-- Article 30 b) and c) of 1976, article 35 b) of 2019 and article 8 c) of Decreto 358 ask no
period. -/
theorem r625_honoured_not_five_2 : r625_res r625_oldlast r625_honoured ≠ some r625_five := by
  decide

/-- Article 30 b) and c) of 1976, article 35 b) of 2019 and article 8 c) of Decreto 358 ask no
period. -/
theorem r625_honoured_not_five_3 : r625_res r625_new r625_honoured ≠ some r625_five := by
  decide

/-- Article 30 b) and c) of 1976, article 35 b) of 2019 and article 8 c) of Decreto 358 ask no
period. -/
theorem r625_honoured_not_five_4 : r625_res r625_last r625_honoured ≠ some r625_five := by
  decide

/-- Article 37 of Ley 172 asks residence of the parents, not five years of the child. -/
theorem r625_adopted_not_five_1 : r625_res r625_law r625_adopted ≠ some r625_five := by
  decide

/-- Article 37 of Ley 172 asks residence of the parents, not five years of the child. -/
theorem r625_adopted_not_five_2 : r625_res r625_today r625_adopted ≠ some r625_five := by
  decide

/-- The cell starts on 13 July 1992. -/
theorem r625_uncovered_day :
    (cell.fire r625_uncovered r625_std).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The partner of a Cuban citizen by birth, in a registered union. -/
def r625_partner : Local :=
  { spouse := false, progenitor := false, partner := true, adopted := false, child := false,
    presidential := false, earlier := .ordinary }

/-- Written after reading: the thirty-sixth final provision of the Código de las Familias
includes the partner where a norm names the spouse. -/
theorem r625_after_partner_law : r625_res r625_law r625_partner = some r625_two := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCitizenshipNaturalisation
