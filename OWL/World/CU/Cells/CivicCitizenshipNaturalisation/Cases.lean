import OWL.World.CU.Cells.CivicCitizenshipNaturalisation.Encoding

/-!
# Cuba's residence for naturalisation: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipNaturalisation

open OWL OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-- The first day of the cell, the first on which the mirror holds the Constitution of 1976. -/
def start : Date := { year := 1992, month := 7, day := 13 }

/-- The last day of the Constitution of 1976. -/
def last : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def opening : Date := { year := 2019, month := 4, day := 10 }

/-- The last day before the Código de las Familias. -/
def vigil : Date := { year := 2022, month := 9, day := 26 }

/-- The first day of the Código de las Familias. -/
def code : Date := { year := 2022, month := 9, day := 27 }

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
    presidential := false, earlier := .ordinary }

/-- A mother or father of a citizen by birth, in no other class. -/
def mother : Local :=
  { spouse := false, progenitor := true, partner := false, adopted := false, child := false
    presidential := false, earlier := .ordinary }

/-- A registered partner of a citizen by birth, in no other class. -/
def cohabitant : Local :=
  { spouse := false, progenitor := false, partner := true, adopted := false, child := false
    presidential := false, earlier := .ordinary }

/-- A minor adopted abroad by a Cuban, in no other class. -/
def adoptedOnly : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := true, child := false
    presidential := false, earlier := .ordinary }

/-- A minor child of a citizen by naturalisation, in no other class. -/
def childOnly : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false, child := true
    presidential := false, earlier := .ordinary }

/-- An adult in a case the President decides, in no other class. -/
def chosen : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false, child := false
    presidential := true, earlier := .ordinary }

/-- A minor adopted abroad by a citizen by naturalisation. -/
def adoptedChild : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := true, child := true
    presidential := false, earlier := .ordinary }

/-- A minor adopted abroad by a Cuban, in a case of article 40. -/
def adoptedChosen : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := true, child := false
    presidential := true, earlier := .ordinary }

/-- A minor child of a citizen by naturalisation, in a case of article 40. -/
def childChosen : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false, child := true
    presidential := true, earlier := .ordinary }

/-- A spouse of a citizen by birth, in a case of article 40. -/
def marriedChosen : Local :=
  { spouse := true, progenitor := false, partner := false, adopted := false, child := false
    presidential := true, earlier := .ordinary }

/-- A registered partner of a citizen by birth who is also a parent of one. -/
def parentPartner : Local :=
  { spouse := false, progenitor := true, partner := true, adopted := false, child := false
    presidential := false, earlier := .ordinary }

/-- One married to a Cuban by naturalisation, with no child of the marriage. -/
def naturalSpouse : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false, child := false
    presidential := false, earlier := .married }

/-- One married to a Cuban, with a child of the marriage. -/
def withIssue : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false, child := false
    presidential := false, earlier := .issue }

/-- A foreign woman married to a Cuban before 10 October 1940. -/
def oldWife : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false, child := false
    presidential := false, earlier := .wife }

/-- One of age, whose parent became Cuban by naturalisation while they were a minor. -/
def grownChild : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false, child := false
    presidential := false, earlier := .descendant }

/-- A registered partner of a Cuban by naturalisation. -/
def naturalPartner : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false, child := false
    presidential := false, earlier := .united }

/-- One whose citizenship an organ of the State grants, or whose merits the texts recognise. -/
def honouredOne : Local :=
  { spouse := false, progenitor := false, partner := false, adopted := false, child := false
    presidential := false, earlier := .honoured }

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

/-- Until 31 October 2026 the standard applicant needs five years of continuous residence, on the
first and last day of each version. -/
theorem five_years_under_the_decree :
    cell.standard start =
      ("continuous-residence", .determined { residence := fiveYears } [c30, r8a]) ∧
    cell.standard last =
      ("continuous-residence", .determined { residence := fiveYears } [c30, r8a]) ∧
    cell.standard opening =
      ("continuous-residence", .determined { residence := fiveYears } [c35, r8a]) ∧
    cell.standard vigil =
      ("continuous-residence", .determined { residence := fiveYears } [c35, r8a]) ∧
    cell.standard code =
      ("continuous-residence", .determined { residence := fiveYears } [c35, r8a]) ∧
    cell.standard eve =
      ("continuous-residence", .determined { residence := fiveYears } [c35, r8a]) := by
  and_intros <;> rfl

/-- The day before the mirror holds the Constitution of 1976 is outside the cell. -/
theorem day_before_coverage :
    (cell.standard { year := 1992, month := 7, day := 12 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1992, month := 7, day := 12 }).2 = true := by
  and_intros <;> rfl

/-- Until 31 October 2026 the husband or wife of a Cuban by birth needs two years after the
marriage. -/
theorem spouse_under_the_decree :
    cell.fire start married =
      ("spouse-of-a-cuban", .determined { residence := twoYears } [r8b, oath]) ∧
    cell.fire opening married =
      ("spouse-of-a-cuban", .determined { residence := twoYears } [r8b, oath]) ∧
    cell.fire eve married =
      ("spouse-of-a-cuban", .determined { residence := twoYears } [r8b, oath]) := by
  and_intros <;> rfl

/-- So does that of a Cuban by naturalisation, who needs five years from 1 November 2026. -/
theorem spouse_of_a_naturalised_cuban :
    cell.fire last naturalSpouse =
      ("spouse-of-a-cuban", .determined { residence := twoYears } [r8b, oath]) ∧
    cell.fire eve naturalSpouse =
      ("spouse-of-a-cuban", .determined { residence := twoYears } [r8b, oath]) ∧
    (cell.fire dawn naturalSpouse).1 = "permanent-residence" ∧
    (cell.fire dawn naturalSpouse).2.value? = some { residence := fiveYears } := by
  and_intros <;> rfl

/-- Until 31 October 2026 no written rule sets a period for one with a child of the marriage. -/
theorem child_of_the_marriage :
    cell.fire start withIssue = ("child-of-the-marriage", .noRule inquiries [r8b, oath]) ∧
    cell.fire opening withIssue = ("child-of-the-marriage", .noRule inquiries [r8b, oath]) ∧
    cell.fire eve withIssue = ("child-of-the-marriage", .noRule inquiries [r8b, oath]) := by
  and_intros <;> rfl

/-- Whether the rule on the marriages before 10 October 1940 was still in force is a gap. -/
theorem married_before_october_1940 :
    cell.fire start oldWife = ("married-before-october-1940", .undetermined [standing]) ∧
    cell.fire opening oldWife = ("married-before-october-1940", .undetermined [standing]) ∧
    cell.fire eve oldWife = ("married-before-october-1940", .undetermined [standing]) := by
  and_intros <;> rfl

/-- Until 31 October 2026 the residence of the child of a naturalised parent is a gap, whether they
are of age or not. -/
theorem child_of_a_naturalised_parent :
    cell.fire start grownChild = ("child-of-a-naturalised-parent", .undetermined [childhood]) ∧
    cell.fire opening childOnly = ("child-of-a-naturalised-parent", .undetermined [childhood]) ∧
    cell.fire eve grownChild = ("child-of-a-naturalised-parent", .undetermined [childhood]) := by
  and_intros <;> rfl

/-- No written rule sets a period where an organ of the State decides, before Ley 172/2024. -/
theorem state_before_the_law :
    cell.fire last honouredOne =
      ("state-decides", .noRule inquiries [merits, officers, recognised]) ∧
    cell.fire opening honouredOne =
      ("state-decides", .noRule inquiries [c35, officers, recognised]) ∧
    cell.fire eve honouredOne =
      ("state-decides", .noRule inquiries [c35, officers, recognised]) := by
  and_intros <;> rfl

/-- A registered partner needs the five years of anyone until 26 September 2022. From the next day
to 31 October 2026 whether two are enough is left to a person. -/
theorem partner_before_the_law :
    (cell.fire vigil cohabitant).1 = "continuous-residence" ∧
    (cell.fire vigil cohabitant).2.value? = some { residence := fiveYears } ∧
    cell.fire code cohabitant = ("registered-partner", .undetermined [partnered]) ∧
    cell.fire eve cohabitant = ("registered-partner", .undetermined [partnered]) ∧
    cell.fire eve naturalPartner = ("registered-partner", .undetermined [partnered]) ∧
    (cell.fire dawn naturalPartner).1 = "permanent-residence" := by
  and_intros <;> rfl

/-- The mother or father of a citizen by birth has no shorter period before Ley 172/2024. -/
theorem mother_before_the_law :
    (cell.fire eve mother).1 = "continuous-residence" ∧
    (cell.fire eve mother).2.value? = some { residence := fiveYears } := by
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

/-- In a case the President decides, no written rule sets a period. -/
theorem president_has_no_written_period :
    (cell.fire later chosen).1 = "president-decides" ∧
    (cell.fire later chosen).2 = .noRule searches [president, waiver] := by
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
