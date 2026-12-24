import OWL.World.CU.Cells.GovLegislatureSelection.Encoding

/-!
# Cuba's selection of the legislature: the cases of review 490

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovLegislatureSelection

open OWL OWL.Topics.Gov.Legislature.Selection.V1

/-- Whether the lower chamber's seats are listed, some filled by the voters and none any other
way. -/
def r490_onlyVoters : Answer → Option Bool :=
  fun a => a.lower.value?.map (fun rs =>
    rs.any (fun s => s.selection == .direct) && rs.all (fun s => s.selection == .direct))

/-- Whether the lower chamber's seats are listed, some filled by the voters and some another
way. -/
def r490_alsoABody : Answer → Option Bool :=
  fun a => a.lower.value?.map (fun rs =>
    rs.any (fun s => s.selection == .direct) && rs.any (fun s => !(s.selection == .direct)))

/-- An Assembly elected under the electoral law in force, with no seat filled by a college. -/
def r490_ordinary : Local := { assembly := .ordinary, college := false }

/-- The same, after a municipal electoral college has filled a vacant seat. -/
def r490_filled : Local := { assembly := .ordinary, college := true }

/-- The Assembly in office when Ley 72/1992 came into force. -/
def r490_sitting : Local := { assembly := .sitting, college := false }

/-- The IX Legislatura, in office when the Constitution of 2019 came into force. -/
def r490_ninth : Local := { assembly := .ninth, college := false }

/-- The IX Legislatura, after a college has filled a vacant seat. -/
def r490_ninthFilled : Local := { assembly := .ninth, college := true }

/-- The day before the cell's first day. -/
def r490_before : Date := { year := 1992, month := 11, day := 1 }

/-- The day Ley 72/1992 starts, in the mirror. -/
def r490_first : Date := { year := 1992, month := 11, day := 2 }

/-- The day before the Constitution of 2019 came into force. -/
def r490_lastOld : Date := { year := 2019, month := 4, day := 9 }

/-- The day the Constitution came into force. -/
def r490_constitution : Date := { year := 2019, month := 4, day := 10 }

/-- The day Ley 127/2019 starts, in the mirror. -/
def r490_electoral : Date := { year := 2019, month := 7, day := 13 }

/-- A day after the last dated text the reader read; a later text can end what it says. -/
def r490_today : Date := { year := 2026, month := 12, day := 24 }

/-- The cell starts with Ley 72/1992. -/
theorem r490_before_the_law_of_1992 :
    (cell.fire r490_before r490_ordinary).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Ley 72/1992, article 14: the deputies are elected by the direct vote of the electors. -/
theorem r490_first_day_elected_by_the_voters :
    (cell.fire r490_first r490_ordinary).2.value?.map r490_onlyVoters =
      some (some true) := by
  and_intros <;> rfl

/-- The same on the last day before the Constitution of 2019. -/
theorem r490_last_day_before_2019_elected_by_the_voters :
    (cell.fire r490_lastOld r490_ordinary).2.value?.map r490_onlyVoters =
      some (some true) := by
  and_intros <;> rfl

/-- Constitution of 2019, articles 104 and 209: elected by the free, equal, direct and secret
vote of the electors. -/
theorem r490_constitution_elected_by_the_voters :
    (cell.fire r490_constitution r490_ordinary).2.value?.map r490_onlyVoters =
      some (some true) := by
  and_intros <;> rfl

/-- Ley 127/2019, article 21.3. -/
theorem r490_electoral_law_elected_by_the_voters :
    (cell.fire r490_electoral r490_ordinary).2.value?.map r490_onlyVoters =
      some (some true) := by
  and_intros <;> rfl

/-- The same today. -/
theorem r490_a_day_in_2026_elected_by_the_voters :
    (cell.fire r490_today r490_ordinary).2.value?.map r490_onlyVoters =
      some (some true) := by
  and_intros <;> rfl

/-- No text gives the legislature a second chamber. -/
theorem r490_first_day_no_upper_chamber :
    ((cell.fire r490_first r490_ordinary).2.value?.map (fun a => a.upper.value? == none) ==
      some false) = false := by
  and_intros <;> rfl

/-- Constitution of 2019, articles 103 and 104: the National Assembly is the only organ with
legislative power. -/
theorem r490_constitution_no_upper_chamber :
    ((cell.fire r490_constitution r490_ordinary).2.value?.map (fun a => a.upper.value? == none) ==
      some false) = false := by
  and_intros <;> rfl

/-- The same today. -/
theorem r490_a_day_in_2026_no_upper_chamber :
    ((cell.fire r490_today r490_ordinary).2.value?.map (fun a => a.upper.value? == none) ==
      some false) = false := by
  and_intros <;> rfl

/-- The Assembly in office in 1992 had no second chamber either; no text read gives one. -/
theorem r490_sitting_no_upper_chamber :
    ((cell.fire r490_first r490_sitting).2.value?.map (fun a => a.upper.value? == none) ==
      some false) = false := by
  and_intros <;> rfl

/-- Constitution, first special provision: the IX Legislatura stays. It was elected under Ley
72, article 14, by direct vote. -/
theorem r490_ninth_elected_by_the_voters :
    (cell.fire r490_constitution r490_ninth).2.value?.map r490_onlyVoters =
      some (some true) := by
  and_intros <;> rfl

/-- The same after Ley 127 came into force. -/
theorem r490_ninth_under_the_electoral_law_elected_by_the_voters :
    (cell.fire r490_electoral r490_ninth).2.value?.map r490_onlyVoters =
      some (some true) := by
  and_intros <;> rfl

/-- Ley 72/1992, articles 125 b) and 153: the Council of State may have the municipal assembly,
as an electoral college, elect a deputy for a vacant seat. -/
theorem r490_first_day_a_college_fills_a_vacancy :
    (cell.fire r490_first r490_filled).2.value?.map r490_alsoABody =
      some (some true) := by
  and_intros <;> rfl

/-- The same on the last day before the Constitution of 2019. -/
theorem r490_last_day_before_2019_a_college_fills_a_vacancy :
    (cell.fire r490_lastOld r490_filled).2.value?.map r490_alsoABody =
      some (some true) := by
  and_intros <;> rfl

/-- Ley 127/2019, articles 211.1 b) and 232: the municipal delegates, as an electoral college,
elect the deputy. -/
theorem r490_electoral_law_a_college_fills_a_vacancy :
    (cell.fire r490_electoral r490_filled).2.value?.map r490_alsoABody =
      some (some true) := by
  and_intros <;> rfl

/-- The same today. -/
theorem r490_a_day_in_2026_a_college_fills_a_vacancy :
    (cell.fire r490_today r490_filled).2.value?.map r490_alsoABody =
      some (some true) := by
  and_intros <;> rfl

/-- A vacancy of the IX Legislatura after Ley 127 came into force is filled in the same way. -/
theorem r490_ninth_a_college_fills_a_vacancy :
    (cell.fire r490_electoral r490_ninthFilled).2.value?.map r490_alsoABody =
      some (some true) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovLegislatureSelection
