import OWL.World.CU.Cells.CivicCitizenshipNaturalisation.Encoding

/-!
# Cuba's residence for naturalisation: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipNaturalisation

open OWL OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-- The first day of the cell, the day the Constitution came into force. -/
def opening : Date := { year := 2019, month := 4, day := 10 }

/-- The last day before Ley 172/2024. -/
def eve : Date := { year := 2026, month := 10, day := 31 }

/-- The first day of Ley 172/2024. -/
def dawn : Date := { year := 2026, month := 11, day := 1 }

/-- A day in December 2026. -/
def later : Date := { year := 2026, month := 12, day := 24 }

/-- Five years. -/
def fiveYears : Duration := { count := 5, unit := .year }

/-- Two years. -/
def twoYears : Duration := { count := 2, unit := .year }

/-- A spouse of a citizen by birth, in no other class. -/
def married : Local :=
  { spouse := true, progenitor := false, partner := false, adopted := false, child := false
    presidential := false }

/-- A mother or father of a citizen by birth, in no other class. -/
def mother : Local :=
  { spouse := false, progenitor := true, partner := false, adopted := false, child := false
    presidential := false }

/-- A registered partner of a citizen by birth, in no other class. -/
def cohabitant : Local :=
  { spouse := false, progenitor := false, partner := true, adopted := false, child := false
    presidential := false }

/-- A minor adopted abroad by a Cuban, in no other class. -/
def adoptedOnly : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := true, child := false
    presidential := false }

/-- A minor child of a citizen by naturalisation, in no other class. -/
def childOnly : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false, child := true
    presidential := false }

/-- An adult in a case the President decides, in no other class. -/
def chosen : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false, child := false
    presidential := true }

/-- A minor adopted abroad by a citizen by naturalisation. -/
def adoptedChild : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := true, child := true
    presidential := false }

/-- A minor adopted abroad by a Cuban, in a case of article 40. -/
def adoptedChosen : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := true, child := false
    presidential := true }

/-- A minor child of a citizen by naturalisation, in a case of article 40. -/
def childChosen : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false, child := true
    presidential := true }

/-- A spouse of a citizen by birth, in a case of article 40. -/
def marriedChosen : Local :=
  { spouse := true, progenitor := false, partner := false, adopted := false, child := false
    presidential := true }

/-- A registered partner of a citizen by birth who is also a parent of one. -/
def parentPartner : Local :=
  { spouse := false, progenitor := true, partner := true, adopted := false, child := false
    presidential := false }

/-- The standard applicant needs five years as a permanent resident. -/
theorem standard_applicant_needs_five_years :
    (cell.standard later).1 = "permanent-residence" ∧
    (cell.standard later).2.value? = some { residence := fiveYears } := by
  and_intros <;> rfl

/-- The five years hold on the first day of Ley 172/2024, on the words of articles 36 and 38. -/
theorem five_years_from_the_first_day :
    (cell.standard dawn).1 = "permanent-residence" ∧
    (cell.standard dawn).2 = .determined { residence := fiveYears } [five, certificate] := by
  and_intros <;> rfl

/-- Until 31 October 2026 the answer waits for the Decreto 358 of 1944. -/
theorem earlier_period_is_a_gap :
    cell.standard eve = ("earlier-regulation", .undetermined [decree]) := by
  and_intros <;> rfl

/-- The first day of the cell is inside it, and waits for the same decree. -/
theorem first_day_of_coverage_is_a_gap :
    cell.standard opening = ("earlier-regulation", .undetermined [decree]) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

/-- A spouse of a citizen by birth needs two years. -/
theorem spouse_needs_two_years :
    (cell.fire later married).1 = "spouse-or-parent" ∧
    (cell.fire later married).2.value? = some { residence := twoYears } := by
  and_intros <;> rfl

/-- A mother or father of a citizen by birth needs two years, from the law's first day. -/
theorem mother_needs_two_years :
    (cell.fire dawn mother).1 = "spouse-or-parent" ∧
    (cell.fire dawn mother).2.value? = some { residence := twoYears } := by
  and_intros <;> rfl

/-- A registered partner of a citizen by birth needs two years, as a spouse does. -/
theorem partner_needs_two_years :
    (cell.fire later cohabitant).1 = "registered-partner" ∧
    (cell.fire later cohabitant).2.value? = some { residence := twoYears } := by
  and_intros <;> rfl

/-- On the day before Ley 172/2024 a spouse's period waits for the decree too. -/
theorem spouse_before_the_law :
    cell.fire eve married = ("earlier-regulation", .undetermined [decree]) := by
  and_intros <;> rfl

/-- In a case the President decides, no written rule sets a period. -/
theorem president_has_no_written_period :
    (cell.fire later chosen).1 = "president-decides" ∧
    (cell.fire later chosen).2 = .noRule searches [president, waiver] := by
  and_intros <;> rfl

/-- On the day before Ley 172/2024 a case the President decides waits for the decree too. -/
theorem president_before_the_law :
    cell.fire eve chosen = ("earlier-regulation", .undetermined [decree]) := by
  and_intros <;> rfl

/-- The two years of article 37 are the parents', and the cell cannot write them. -/
theorem adopted_minor_is_left_to_a_person :
    (cell.fire later adoptedOnly).1 = "adopted-minor" ∧
    (cell.fire later adoptedOnly).2 = .undetermined [parental] := by
  and_intros <;> rfl

/-- Whether the minor child of a citizen by naturalisation needs a period is left to a person. -/
theorem minor_child_is_left_to_a_person :
    (cell.fire later childOnly).1 = "minor-child" ∧
    (cell.fire later childOnly).2 = .undetermined [formalities] := by
  and_intros <;> rfl

/-- For a minor adopted abroad by a citizen by naturalisation, article 37 answers. -/
theorem adoption_comes_before_the_child :
    (cell.fire later adoptedChild).1 = "adopted-minor" ∧
    (cell.fire later adoptedChild).2 = .undetermined [parental] := by
  and_intros <;> rfl

/-- Article 40.2 does not lift the age of majority, so article 37 answers for the adopted minor. -/
theorem adopted_minor_and_the_president :
    (cell.fire later adoptedChosen).1 = "adopted-minor" ∧
    (cell.fire later adoptedChosen).2 = .undetermined [parental] := by
  and_intros <;> rfl

/-- Article 40.2 does not lift the age of majority, so article 36.2 answers for the minor child. -/
theorem minor_child_and_the_president :
    (cell.fire later childChosen).1 = "minor-child" ∧
    (cell.fire later childChosen).2 = .undetermined [formalities] := by
  and_intros <;> rfl

/-- A spouse whose application the President decides needs no written period. -/
theorem spouse_and_the_president :
    (cell.fire later marriedChosen).1 = "president-decides" ∧
    (cell.fire later marriedChosen).2 = .noRule searches [president, waiver] := by
  and_intros <;> rfl

/-- One who is both a parent and a partner is answered once, by article 36.1 c) itself. -/
theorem parent_and_partner :
    (cell.fire later parentPartner).1 = "spouse-or-parent" ∧
    (cell.fire later parentPartner).2.value? = some { residence := twoYears } := by
  and_intros <;> rfl

end OWL.World.CU.Cells.CivicCitizenshipNaturalisation
