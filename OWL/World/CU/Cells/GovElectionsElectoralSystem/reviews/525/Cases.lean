import OWL.World.CU.Cells.GovElectionsElectoralSystem.Encoding

/-!
# Cuba's electoral system: the cases of review 525

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovElectionsElectoralSystem

open OWL OWL.Topics.Gov.Elections.ElectoralSystem.V1

/-- Whether the parts are listed and some part passes the test. -/
def r525_has : (Part → Bool) → Answer → Option Bool :=
  fun test a => a.parts.value?.map (fun ps => ps.any test)

/-- A part won by the candidates with the most votes. -/
def r525_mostVotes : Part → Bool :=
  fun p => p.formula == .plurality

/-- A part won neither by the most votes nor by a majority with a further round. -/
def r525_ranked : Part → Bool :=
  fun p => !(p.formula == .plurality || p.formula == .twoRound)

/-- A part with a threshold that lists must reach. -/
def r525_barred : Part → Bool :=
  fun p => !(p.threshold.value?.bind (fun t => t) == none)

/-- A part whose districts elect one seat each. -/
def r525_single : Part → Bool :=
  fun p => p.magnitude.value? == some (.exactly 1)

/-- The seats that the voters fill. -/
def r525_voters : Local := { filling := .voters }

/-- A seat left unfilled, before the Council of State has chosen what follows. -/
def r525_undecided : Local := { filling := .undecided }

/-- A seat vacant during the mandate, given to the municipal delegates. -/
def r525_inMandate : Local := { filling := .collegeInMandate }

/-- The day before the cell's first day. -/
def r525_before : Date := { year := 1992, month := 11, day := 1 }

/-- The day Ley 72/1992 starts, in the mirror. -/
def r525_first : Date := { year := 1992, month := 11, day := 2 }

/-- The day before the Constitution of 2019 came into force. -/
def r525_lastOld : Date := { year := 2019, month := 4, day := 9 }

/-- The day the Constitution came into force. -/
def r525_constitution : Date := { year := 2019, month := 4, day := 10 }

/-- The day Ley 127/2019 starts, in the mirror. -/
def r525_electoral : Date := { year := 2019, month := 7, day := 13 }

/-- A day after the last dated text the reader read; a later text can end what it says. -/
def r525_today : Date := { year := 2026, month := 12, day := 24 }

/-- The cell starts with Ley 72/1992. -/
theorem r525_before_the_law_of_1992 :
    (cell.fire r525_before r525_voters).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Ley 72/1992, article 124: a candidate is elected only with more than half of the valid
votes. -/
theorem r525_first_day_not_by_the_most_votes :
    ((cell.fire r525_first r525_voters).2.value?.bind (r525_has r525_mostVotes) ==
      some true) = false := by
  and_intros <;> rfl

/-- The same on the last day before the Constitution of 2019. -/
theorem r525_last_day_before_2019_not_by_the_most_votes :
    ((cell.fire r525_lastOld r525_voters).2.value?.bind (r525_has r525_mostVotes) ==
      some true) = false := by
  and_intros <;> rfl

/-- Constitution of 2019, article 210: more than half of the valid votes. -/
theorem r525_constitution_not_by_the_most_votes :
    ((cell.fire r525_constitution r525_voters).2.value?.bind (r525_has r525_mostVotes) ==
      some true) = false := by
  and_intros <;> rfl

/-- Ley 127/2019, article 208. -/
theorem r525_electoral_law_not_by_the_most_votes :
    ((cell.fire r525_electoral r525_voters).2.value?.bind (r525_has r525_mostVotes) ==
      some true) = false := by
  and_intros <;> rfl

/-- The same today. -/
theorem r525_a_day_in_2026_not_by_the_most_votes :
    ((cell.fire r525_today r525_voters).2.value?.bind (r525_has r525_mostVotes) ==
      some true) = false := by
  and_intros <;> rfl

/-- Ley 72/1992, articles 14 and 124: each candidate is elected or not by their own votes, so no
seats are shared among lists and no votes are transferred. -/
theorem r525_first_day_no_sharing_of_seats :
    ((cell.fire r525_first r525_voters).2.value?.bind (r525_has r525_ranked) ==
      some true) = false := by
  and_intros <;> rfl

/-- Ley 127/2019, articles 21 and 208: the same today. -/
theorem r525_a_day_in_2026_no_sharing_of_seats :
    ((cell.fire r525_today r525_voters).2.value?.bind (r525_has r525_ranked) ==
      some true) = false := by
  and_intros <;> rfl

/-- No list has to reach a share of the votes: each candidate stands on their own votes. -/
theorem r525_first_day_no_threshold :
    ((cell.fire r525_first r525_voters).2.value?.bind (r525_has r525_barred) ==
      some true) = false := by
  and_intros <;> rfl

/-- The same today. -/
theorem r525_a_day_in_2026_no_threshold :
    ((cell.fire r525_today r525_voters).2.value?.bind (r525_has r525_barred) ==
      some true) = false := by
  and_intros <;> rfl

/-- Ley 72/1992, article 14: a municipality elects two deputies at least, and article 15 gives
no district fewer than 50,000 inhabitants, which is two. -/
theorem r525_first_day_no_district_of_one :
    ((cell.fire r525_first r525_voters).2.value?.bind (r525_has r525_single) ==
      some true) = false := by
  and_intros <;> rfl

/-- Ley 127/2019, articles 21 and 22: a municipality or district elects two deputies at least. -/
theorem r525_a_day_in_2026_no_district_of_one :
    ((cell.fire r525_today r525_voters).2.value?.bind (r525_has r525_single) ==
      some true) = false := by
  and_intros <;> rfl

/-- Ley 127/2019, article 235.2: for a seat vacant during the mandate, the candidate needs more
than half of the valid votes. -/
theorem r525_electoral_law_vacancy_not_by_the_most_votes :
    ((cell.fire r525_electoral r525_inMandate).2.value?.bind (r525_has r525_mostVotes) ==
      some true) = false := by
  and_intros <;> rfl

/-- The same today. -/
theorem r525_a_day_in_2026_vacancy_not_by_the_most_votes :
    ((cell.fire r525_today r525_inMandate).2.value?.bind (r525_has r525_mostVotes) ==
      some true) = false := by
  and_intros <;> rfl

/-- Ley 72/1992, article 153: the delegates elect the deputy for a vacant seat, so no seats are
shared among lists. -/
theorem r525_first_day_vacancy_no_sharing_of_seats :
    ((cell.fire r525_first r525_inMandate).2.value?.bind (r525_has r525_ranked) ==
      some true) = false := by
  and_intros <;> rfl

/-- Ley 72/1992, article 125: none of the three ways to follow shares seats among lists. -/
theorem r525_first_day_undecided_no_sharing_of_seats :
    ((cell.fire r525_first r525_undecided).2.value?.bind (r525_has r525_ranked) ==
      some true) = false := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovElectionsElectoralSystem
