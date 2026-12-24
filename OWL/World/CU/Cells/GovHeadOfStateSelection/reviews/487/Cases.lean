import OWL.World.CU.Cells.GovHeadOfStateSelection.Encoding

/-!
# Cuba's selection of the head of state: the cases of review 487

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovHeadOfStateSelection

open OWL OWL.Topics.Gov.HeadOfState.Selection.V1

/-- Constitution, article 126, first paragraph. The comparisons below do not compare citations. -/
def r487_a126 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-126", version := "2019-04-10",
    language := "es"
    quote := "El Presidente de la República es elegido por la Asamblea Nacional" }

/-- Whether an outcome is left to the National Assembly's law. -/
def r487_toTheAssembly : Outcome Nomination → Bool :=
  fun o => Same.outcomesBy (fun _ _ => false) o (.delegated (.body .legislature) [r487_a126])

/-- Whether the vetting is left to the National Assembly's law. -/
def r487_vettingByLaw : Outcome (List Actor) → Bool :=
  fun o => Same.outcomesBy (fun _ _ => false) o (.delegated (.body .legislature) [r487_a126])

/-- Whether the nomination does not apply. -/
def r487_noNomination : Outcome Nomination → Bool :=
  fun o => Same.outcomesBy (fun _ _ => false) o (.notApplicable "by another office" [r487_a126])

/-- Whether the vetting does not apply. -/
def r487_noVetting : Outcome (List Actor) → Bool :=
  fun o => Same.outcomesBy (fun _ _ => false) o (.notApplicable "by another office" [r487_a126])

/-- A President elected, in a normal time. -/
def r487_elected : Local := { holding := .elected, exceptional := false }

/-- The President of the National Assembly in the interim, article 131. -/
def r487_interim : Local := { holding := .interim, exceptional := false }

/-- A President who would be elected while an exceptional or disaster situation lasts. -/
def r487_situation : Local := { holding := .elected, exceptional := true }

/-- The day before the Constitution came into force. -/
def r487_before : Date := { year := 2019, month := 4, day := 9 }

/-- The day the Constitution came into force. -/
def r487_first : Date := { year := 2019, month := 4, day := 10 }

/-- The day Ley 127/2019 starts, in the mirror. -/
def r487_electoral : Date := { year := 2019, month := 7, day := 13 }

/-- The day Ley 131/2019 starts, in the mirror. -/
def r487_assemblyLaw : Date := { year := 2020, month := 1, day := 16 }

/-- The day Ley 136/2020 starts, in the mirror. -/
def r487_presidentLaw : Date := { year := 2020, month := 12, day := 24 }

/-- A day after the last dated text the reader read; a later text can end what it says. -/
def r487_today : Date := { year := 2026, month := 12, day := 24 }

/-- The cell starts with the Constitution. -/
theorem r487_before_the_constitution :
    (cell.fire r487_before r487_elected).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 126: the National Assembly elects the President from among its deputies. -/
theorem r487_first_day_elected_by_the_assembly :
    (cell.fire r487_first r487_elected).2.value?.map (·.method.value?) =
      some (some (.indirect .legislature)) := by
  and_intros <;> rfl

/-- No electoral law of the new Constitution was in force: its first transitional provision has the
Assembly approve one that regulates the election of the President. -/
theorem r487_first_day_nomination_left_to_a_law :
    (cell.fire r487_first r487_elected).2.value?.map (fun a => r487_toTheAssembly a.nominate) =
      some true := by
  and_intros <;> rfl

/-- The same for who must approve a candidate. -/
theorem r487_first_day_vetting_left_to_a_law :
    (cell.fire r487_first r487_elected).2.value?.map (fun a => r487_vettingByLaw a.vetting) =
      some true := by
  and_intros <;> rfl

/-- Ley 127/2019, article 224: the deputies elect by an absolute majority. -/
theorem r487_electoral_law_elected_by_the_assembly :
    (cell.fire r487_electoral r487_elected).2.value?.map (·.method.value?) =
      some (some (.indirect .legislature)) := by
  and_intros <;> rfl

/-- Article 221: the National Candidature Commission presents the candidacy, on the deputies'
proposals. -/
theorem r487_electoral_law_names_the_nomination :
    (cell.fire r487_electoral r487_elected).2.value?.map (·.nominate.isDetermined) = some true := by
  and_intros <;> rfl

/-- Neither an application nor anyone's proposal of a name puts a candidate forward. -/
theorem r487_electoral_law_no_open_nomination :
    (cell.fire r487_electoral r487_elected).2.value?.map (fun a =>
      a.nominate.value? == some .anyone || a.nominate.value? == some .application) =
      some false := by
  and_intros <;> rfl

/-- The electoral law is in force, so neither the nomination nor the vetting is still left to it. -/
theorem r487_electoral_law_no_longer_delegated :
    (cell.fire r487_electoral r487_elected).2.value?.map (fun a => r487_toTheAssembly a.nominate ||
      r487_vettingByLaw a.vetting) = some false := by
  and_intros <;> rfl

/-- No text has a party or the head of state approve a candidate before the Assembly votes. -/
theorem r487_electoral_law_no_outside_vetting :
    ((cell.fire r487_electoral r487_elected).2.value?.map (fun a => a.vetting.value?.map (fun vs =>
      vs.contains .parties || vs.contains .headOfState)) == some (some true)) = false := by
  and_intros <;> rfl

/-- Ley 136/2020, article 8. -/
theorem r487_president_law_elected_by_the_assembly :
    (cell.fire r487_presidentLaw r487_elected).2.value?.map (·.method.value?) =
      some (some (.indirect .legislature)) := by
  and_intros <;> rfl

/-- The same on a day after the last dated text the reader read. -/
theorem r487_a_day_in_2026_elected_by_the_assembly :
    (cell.fire r487_today r487_elected).2.value?.map (·.method.value?) =
      some (some (.indirect .legislature)) := by
  and_intros <;> rfl

/-- Article 131: the President of the Assembly takes the office in the interim, so no vote of the
Assembly chooses that holder. -/
theorem r487_interim_holds_by_another_office :
    (cell.fire r487_first r487_interim).2.value?.map (fun a => a.method.isDetermined &&
      a.method.value? != some (.indirect .legislature)) = some true := by
  and_intros <;> rfl

/-- An office that goes with another office has no nomination. -/
theorem r487_interim_no_nomination :
    (cell.fire r487_today r487_interim).2.value?.map (fun a => r487_noNomination a.nominate) =
      some true := by
  and_intros <;> rfl

/-- Nor any vetting. -/
theorem r487_interim_no_vetting :
    (cell.fire r487_today r487_interim).2.value?.map
      (fun a => r487_noVetting a.vetting) = some true := by
  and_intros <;> rfl

/-- Ley 131/2019, article 236: the Assembly ceases in its functions while the situation lasts. -/
theorem r487_in_a_situation_the_assembly_does_not_elect :
    ((cell.fire r487_assemblyLaw r487_situation).2.value?.map (fun a =>
      a.method.value? == some (.indirect .legislature)) == some true) = false := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovHeadOfStateSelection
