import OWL.World.CU.Cells.GovConstitutionAmendment.Encoding

/-!
# Cuba's constitutional amendment: the cases of review 500

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovConstitutionAmendment

open OWL OWL.Topics.Gov.Constitution.Amendment.V1

/-- Constitution, article 229. The comparisons below do not compare citations. -/
def r500_a229 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-229", version := "2019-04-10",
    language := "es"
    quote := "En ningún caso resultan reformables los pronunciamientos" }

/-- Article 226: the Assembly, by two thirds of all its members. -/
def r500_vote : Step :=
  .vote .legislature
    [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }]

/-- Whether an answer asks for that vote and for no other step than it. -/
def r500_voteOnly : Answer → Bool :=
  fun a => a.steps.any (fun s => Same.same s r500_vote) &&
    a.steps.all (fun s => Same.same s r500_vote)

/-- Whether an outcome asks for the Assembly's vote alone. -/
def r500_assemblyAlone : Outcome Answer → Bool :=
  fun o => o.value?.map r500_voteOnly == some true

/-- Whether an outcome says that no amendment of this kind can be adopted. -/
def r500_cannotPass : Outcome Answer → Bool :=
  fun o => Same.outcomesBy (fun _ _ => false) o (.notApplicable "cannot pass" [r500_a229])

/-- The standard question. -/
def r500_plain : Local :=
  { referendumMatter := false, unamendable := false, exceptional := false,
    rejectedBefore := false, rulesOf1996 := false }

/-- A reform of a matter that article 228 names. -/
def r500_referendum : Local :=
  { referendumMatter := true, unamendable := false, exceptional := false,
    rejectedBefore := false, rulesOf1996 := false }

/-- A reform of a pronouncement that article 229 protects. -/
def r500_protected : Local :=
  { referendumMatter := false, unamendable := true, exceptional := false,
    rejectedBefore := false, rulesOf1996 := false }

/-- A protected pronouncement that is also a matter of article 228. -/
def r500_protectedRights : Local :=
  { referendumMatter := true, unamendable := true, exceptional := false,
    rejectedBefore := false, rulesOf1996 := false }

/-- A reform that would be adopted during an exceptional or disaster situation. -/
def r500_situation : Local :=
  { referendumMatter := false, unamendable := false, exceptional := true,
    rejectedBefore := false, rulesOf1996 := false }

/-- A request like one the Assembly already rejected. -/
def r500_rejected : Local :=
  { referendumMatter := false, unamendable := false, exceptional := false,
    rejectedBefore := true, rulesOf1996 := false }

/-- A matter that only the list of the rules of 1996 names. -/
def r500_oldList : Local :=
  { referendumMatter := false, unamendable := false, exceptional := false,
    rejectedBefore := false, rulesOf1996 := true }

/-- The day before the Constitution came into force. -/
def r500_before : Date := { year := 2019, month := 4, day := 9 }

/-- The day the Constitution came into force. -/
def r500_first : Date := { year := 2019, month := 4, day := 10 }

/-- The last day of the Assembly's rules of 1996. -/
def r500_lastOfRules : Date := { year := 2020, month := 1, day := 15 }

/-- The day Ley 131/2019 starts, in the mirror. -/
def r500_assemblyLaw : Date := { year := 2020, month := 1, day := 16 }

/-- A day after the last dated text the reader read; a later text can end what it says. -/
def r500_today : Date := { year := 2026, month := 12, day := 24 }

/-- The cell starts with the Constitution. -/
theorem r500_before_the_constitution :
    (cell.fire r500_before r500_plain).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 226: the Assembly, by no less than two thirds of all its members. -/
theorem r500_first_day_two_thirds_of_the_assembly :
    (cell.fire r500_first r500_plain).2.value?.map (fun a => Same.same a.steps [r500_vote]) =
      some true := by
  and_intros <;> rfl

/-- The same while the rules of 1996 are in force, whose article 80 asks for that vote. -/
theorem r500_last_day_of_the_rules_two_thirds :
    (cell.fire r500_lastOfRules r500_plain).2.value?.map (fun a => Same.same a.steps [r500_vote]) =
      some true := by
  and_intros <;> rfl

/-- Ley 131/2019, article 248.1: the same majority of the Assembly, and no referendum for a
provision that no rule protects. -/
theorem r500_law_131_no_other_body :
    r500_assemblyAlone (cell.fire r500_assemblyLaw r500_plain).2 = true := by
  and_intros <;> rfl

/-- The same on a day after the last dated text the reader read. -/
theorem r500_a_day_in_2026_no_other_body :
    r500_assemblyAlone (cell.fire r500_today r500_plain).2 = true := by
  and_intros <;> rfl

/-- Article 228: ratification by the voters in a referendum is needed besides. -/
theorem r500_first_day_referendum_matter_needs_more :
    (r500_assemblyAlone (cell.fire r500_first r500_referendum).2 ||
      r500_cannotPass (cell.fire r500_first r500_referendum).2) = false := by
  and_intros <;> rfl

/-- The same today. -/
theorem r500_a_day_in_2026_referendum_matter_needs_more :
    (r500_assemblyAlone (cell.fire r500_today r500_referendum).2 ||
      r500_cannotPass (cell.fire r500_today r500_referendum).2) = false := by
  and_intros <;> rfl

/-- The referendum is added to the Assembly's vote and does not replace it. -/
theorem r500_referendum_matter_keeps_the_assembly :
    ((cell.fire r500_today r500_referendum).2.value?.map (fun a =>
      a.steps.any (fun s => Same.same s r500_vote)) == some false) = false := by
  and_intros <;> rfl

/-- No text read bars a new request before that law. -/
theorem r500_before_law_131_a_rejection_bars_nothing :
    r500_assemblyAlone (cell.fire r500_lastOfRules r500_rejected).2 = true := by
  and_intros <;> rfl

/-- The rules of 1996 are repealed by Ley 131/2019, so their list adds no referendum from then. -/
theorem r500_old_list_ends_with_the_rules :
    r500_assemblyAlone (cell.fire r500_assemblyLaw r500_oldList).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovConstitutionAmendment
