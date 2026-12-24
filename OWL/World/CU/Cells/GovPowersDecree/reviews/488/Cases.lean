import OWL.World.CU.Cells.GovPowersDecree.Encoding

/-!
# Cuba's decree: the cases of review 488

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovPowersDecree

open OWL OWL.Topics.Gov.Powers.Decree.V1

/-- Whether a procedure has the government's or the head of state's decision in it. -/
def r488_byExecutiveAct : List Step → Bool :=
  fun s => s.contains (.decision .cabinet) || s.contains (.decision .headOfState) ||
    s.contains (.decision .headOfGovernment)

/-- Whether an answer is something other than a decree made by the government or the head of
state. An answer with no list of steps passes. -/
def r488_notByExecutiveAct : Answer → Bool :=
  fun a => a.make.value?.map r488_byExecutiveAct != some true

/-- Whether the matters, where they are listed, exclude nothing. -/
def r488_excludesNothing : Answer → Bool :=
  fun a => a.matters.value?.map (fun m => m == .allBut []) != some false

/-- Whether the answer never says that a decree needs no approval. -/
def r488_needsApprovalOrSaysNothing : Answer → Bool :=
  fun a => a.approve.value? != some []

/-- An ordinary day. -/
def r488_plain : Local := { exceptional := false }

/-- A day on which an exceptional or disaster situation is in force. -/
def r488_situation : Local := { exceptional := true }

/-- The day before the Constitution came into force. -/
def r488_before : Date := { year := 2019, month := 4, day := 9 }

/-- The day the Constitution came into force. -/
def r488_first : Date := { year := 2019, month := 4, day := 10 }

/-- The day Ley 131/2019 starts, in the mirror. -/
def r488_assemblyLaw : Date := { year := 2020, month := 1, day := 16 }

/-- The day Ley 136/2020 starts, in the mirror. -/
def r488_presidentLaw : Date := { year := 2020, month := 12, day := 24 }

/-- A day after the last dated text the reader read; a later text can end what it says. -/
def r488_today : Date := { year := 2026, month := 12, day := 24 }

/-- The cell starts with the Constitution. -/
theorem r488_before_the_constitution :
    (cell.fire r488_before r488_plain).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- The Constitution is in force, so the cell answers. -/
theorem r488_covers_its_first_day :
    ((cell.fire r488_first r488_plain).1 == "outside-coverage") = false := by
  and_intros <;> rfl

/-- Article 218 hands the organs' functions to the National Defence Council, not to the
government. -/
theorem r488_in_a_situation_no_government_decree :
    (cell.fire r488_today r488_situation).2.value?.map r488_notByExecutiveAct = some true := by
  and_intros <;> rfl

/-! The cases below were written after the cell's encoding and notes were read, so they are not
blind: `NOTES.md` says why they were added. -/

/-- Whether an outcome is that there is no rule, whatever was searched. -/
def r488_isNoRule : Outcome Answer → Bool :=
  fun o => Same.outcomesBy (fun _ _ => false) o (.noRule ["any search"] [])

/-- No text gives the executive a decree with the force of an act on 10 April 2019. -/
theorem r488_after_first_day_no_rule :
    r488_isNoRule (cell.fire r488_first r488_plain).2 = true := by
  and_intros <;> rfl

/-- No text gives the executive a decree with the force of an act on 16 January 2020. -/
theorem r488_after_law_131_no_rule :
    r488_isNoRule (cell.fire r488_assemblyLaw r488_plain).2 = true := by
  and_intros <;> rfl

/-- No text gives the executive a decree with the force of an act on 24 December 2020. -/
theorem r488_after_president_law_no_rule :
    r488_isNoRule (cell.fire r488_presidentLaw r488_plain).2 = true := by
  and_intros <;> rfl

/-- No text gives the executive a decree with the force of an act on 24 December 2026. -/
theorem r488_after_a_day_in_2026_no_rule :
    r488_isNoRule (cell.fire r488_today r488_plain).2 = true := by
  and_intros <;> rfl

/-- An answer that lists steps does not have the government or the head of state make a decree. -/
theorem r488_after_first_day_no_government_decree :
    ((cell.fire r488_first r488_plain).2.value?.map r488_notByExecutiveAct ==
      some false) = false := by
  and_intros <;> rfl

/-- An answer that lists steps does not have the government or the head of state make a decree. -/
theorem r488_after_law_131_no_government_decree :
    ((cell.fire r488_assemblyLaw r488_plain).2.value?.map r488_notByExecutiveAct ==
      some false) = false := by
  and_intros <;> rfl

/-- An answer that lists steps does not have the government or the head of state make a decree. -/
theorem r488_after_president_law_no_government_decree :
    ((cell.fire r488_presidentLaw r488_plain).2.value?.map r488_notByExecutiveAct ==
      some false) = false := by
  and_intros <;> rfl

/-- An answer that lists steps does not have the government or the head of state make a decree. -/
theorem r488_after_a_day_in_2026_no_government_decree :
    ((cell.fire r488_today r488_plain).2.value?.map r488_notByExecutiveAct ==
      some false) = false := by
  and_intros <;> rfl

/-- An answer that lists matters excludes none. -/
theorem r488_after_first_day_no_matter_excluded :
    ((cell.fire r488_first r488_plain).2.value?.map r488_excludesNothing ==
      some false) = false := by
  and_intros <;> rfl

/-- An answer that lists approval steps does not list none. -/
theorem r488_after_first_day_never_without_approval :
    ((cell.fire r488_first r488_plain).2.value?.map r488_needsApprovalOrSaysNothing ==
      some false) = false := by
  and_intros <;> rfl

/-- An answer that lists matters excludes none. -/
theorem r488_after_a_day_in_2026_no_matter_excluded :
    ((cell.fire r488_today r488_plain).2.value?.map r488_excludesNothing ==
      some false) = false := by
  and_intros <;> rfl

/-- An answer that lists approval steps does not list none. -/
theorem r488_after_a_day_in_2026_never_without_approval :
    ((cell.fire r488_today r488_plain).2.value?.map r488_needsApprovalOrSaysNothing ==
      some false) = false := by
  and_intros <;> rfl

/-- Article 218: the National Defence Council takes on the organs' functions. -/
theorem r488_after_first_day_situation_the_council_decides :
    (cell.fire r488_first r488_situation).2.value?.map (·.make.value?) =
      some (some [.decision (.other "Consejo de Defensa Nacional")]) := by
  and_intros <;> rfl

/-- The same article keeps the constituent power from it. -/
theorem r488_after_first_day_situation_all_but_the_constitution :
    (cell.fire r488_first r488_situation).2.value?.map (·.matters.value?) =
      some (some (.allBut [.constitution .anyPart])) := by
  and_intros <;> rfl

/-- Whether what the Council makes needs approval is left to a person. -/
theorem r488_after_first_day_situation_approval_left_to_a_person :
    (cell.fire r488_first r488_situation).2.value?.map (fun a =>
      a.approve.stops.any (·.isHuman)) = some true := by
  and_intros <;> rfl

/-- Article 218: the National Defence Council takes on the organs' functions. -/
theorem r488_after_law_131_situation_the_council_decides :
    (cell.fire r488_assemblyLaw r488_situation).2.value?.map (·.make.value?) =
      some (some [.decision (.other "Consejo de Defensa Nacional")]) := by
  and_intros <;> rfl

/-- The same article keeps the constituent power from it. -/
theorem r488_after_law_131_situation_all_but_the_constitution :
    (cell.fire r488_assemblyLaw r488_situation).2.value?.map (·.matters.value?) =
      some (some (.allBut [.constitution .anyPart])) := by
  and_intros <;> rfl

/-- Whether what the Council makes needs approval is left to a person. -/
theorem r488_after_law_131_situation_approval_left_to_a_person :
    (cell.fire r488_assemblyLaw r488_situation).2.value?.map (fun a =>
      a.approve.stops.any (·.isHuman)) = some true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPowersDecree
