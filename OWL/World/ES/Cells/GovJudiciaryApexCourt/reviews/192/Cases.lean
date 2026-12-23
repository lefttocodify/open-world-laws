import OWL.World.ES.Cells.GovJudiciaryApexCourt.Encoding

/-!
# Spain's apex court: the cases of review 192

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read. The texts are the Constitution of 1978,
the Organic Law 2/1979 of the Constitutional Court, the Organic Law 1/1980 on the General Council
of the Judiciary, the Organic Law 6/1985 of the Judiciary and the Standing Orders of the two
chambers, as the text mirror holds them.
-/

namespace OWL.World.ES.Cells.GovJudiciaryApexCourt

open OWL OWL.Topics.Gov.Judiciary.ApexCourt.V1

/-- 28 December 1978, the day before the Constitution came into force. -/
def r192eve : Date := { year := 1978, month := 12, day := 28 }

/-- 29 December 1978, the day the Constitution was published and came into force. -/
def r192first : Date := { year := 1978, month := 12, day := 29 }

/-- 24 October 1979, the day before the Organic Law of the Constitutional Court. -/
def r192beforeLaw : Date := { year := 1979, month := 10, day := 24 }

/-- 25 October 1979, the day the mirror dates the Organic Law of the Constitutional Court. -/
def r192law : Date := { year := 1979, month := 10, day := 25 }

/-- 3 July 1985, the day the mirror dates the Organic Law of the Judiciary. -/
def r192judiciary : Date := { year := 1985, month := 7, day := 3 }

/-- 25 May 2007, the last day of the first wording of article 16 of the Court's law. -/
def r192beforeAssemblies : Date := { year := 2007, month := 5, day := 25 }

/-- 26 May 2007, when article 16 first speaks of the Assemblies' candidates. -/
def r192assemblies : Date := { year := 2007, month := 5, day := 26 }

/-- 5 November 2010, when article 16 first speaks of vacancies and of late renewals. -/
def r192vacancies : Date := { year := 2010, month := 11, day := 5 }

/-- 30 March 2021, the day before article 570 bis of the Organic Law of the Judiciary. -/
def r192beforeLimits : Date := { year := 2021, month := 3, day := 30 }

/-- 31 March 2021, the first day of article 570 bis. -/
def r192limits : Date := { year := 2021, month := 3, day := 31 }

/-- 28 July 2022, the last day of the first wording of article 570 bis. -/
def r192lastLimits : Date := { year := 2022, month := 7, day := 28 }

/-- 29 July 2022, the first day of the second wording of article 570 bis. -/
def r192restored : Date := { year := 2022, month := 7, day := 29 }

/-- 10 August 2024, a day on which the mirror records article 599 as not held. -/
def r192notHeld : Date := { year := 2024, month := 8, day := 10 }

/-- 1 December 2026, under the texts the mirror holds at the pin. -/
def r192late : Date := { year := 2026, month := 12, day := 1 }

/-- The standard question's facts: a seat of the renewal by thirds. -/
def r192renewal : Local := { seat := .renewal, brief := false, lapsed := false }

/-- The same, while the council is in office past its term. -/
def r192acting : Local := { seat := .renewal, brief := false, lapsed := true }

/-- Article 159.1 of the Constitution, for the citation that a determined outcome carries. -/
def r192bench : Cite :=
  { source := "ES", provision := "boe-a-1978-31229/articulo-159", version := "1978-12-29"
    language := "es"
    quote := "El Tribunal Constitucional se compone de 12 miembros nombrados por el Rey" }

/-- Three fifths of all the members of a body. -/
def r192fifths : VoteThreshold :=
  { share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }

/-- More than half of all the members, the attendance that article 79.1 of the Constitution asks
of a chamber. -/
def r192half : VoteThreshold :=
  { share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }

/-- Three quarters of the members of the Court, article 23.2 of its law. -/
def r192quarters : VoteThreshold :=
  { share := { num := 3, den := 4 }, base := .allMembers, bound := .atLeast }

/-- Two thirds of the members, the attendance that article 14 of the Court's law asks. -/
def r192thirds : VoteThreshold :=
  { share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }

/-- Whether a step is a vote of a body by three fifths of all its members, with or without the
attendance it needs. -/
def r192votes : Actor → Step → Bool := fun a s =>
  Same.same s (.vote a [r192fifths]) || Same.same s (.vote a [r192fifths] [r192half])

/-- Whether the seats of a route are so many. -/
def r192seats : Nat → Route → Bool := fun n r =>
  if n == 4 then r.seats.value? == some (.exactly 4) else r.seats.value? == some (.exactly 2)

/-- Whether one of the steps that appoint is the one described. -/
def r192step : (Step → Bool) → Route → Bool := fun p r =>
  r.appointment.appoint.value?.map (·.any p) == some true

/-- Whether only this body may put a name forward. -/
def r192from : Actor → Route → Bool := fun a r =>
  if a == .cabinet then
    Same.same r.appointment.nominate (.determined (.only [.actor .cabinet]) [r192bench])
  else Same.same r.appointment.nominate (.determined (.only [.actor .judicialCouncil]) [r192bench])

/-- The King's appointment. -/
def r192king : Step → Bool := fun s => Same.same s (.decision .headOfState)

/-- Whether, on a day and for a seat, the answer has a route for which a statement holds. -/
def r192some : Date → Local → (Route → Bool) → Bool := fun d l p =>
  (cell.fire d l).2.value?.map (fun a => a.routes.value?.map (·.any p)) == some (some true)

/-- Whether, on a day and for a seat, a statement holds for every route of the answer. -/
def r192each : Date → Local → (Route → Bool) → Bool := fun d l p =>
  (cell.fire d l).2.value?.map (fun a => a.routes.value?.map (·.all p)) == some (some true)

/-- Nine years, and no second period straight after the first: article 159.3 of the Constitution
and article 16 of the Court's law. -/
def r192nine : Tenure :=
  { term := some { count := 9, unit := .year }, limit := .consecutive 1 }

/-- Whether a route's tenure is the standard one. -/
def r192standardTerm : Route → Bool := fun r =>
  Same.same r.appointment.term (.determined r192nine [r192bench])

/-- Whether one of the ways to remove a member is a vote of the Court by three quarters of its
members for a stated cause, with or without the attendance that article 14 asks. -/
def r192ousts : Route → Bool := fun r =>
  r.appointment.remove.value?.map (·.any (fun w =>
    Same.same w (.forCause [.vote .apexCourt [r192quarters]]) ||
      Same.same w (.forCause [.vote .apexCourt [r192quarters] [r192thirds]]))) == some true

/-- Whether the ways to remove a member are left to the legislature. -/
def r192leftToTheLaw : Route → Bool := fun r =>
  Same.outcomesBy Same.sets r.appointment.remove (.delegated (.body .legislature) [r192bench])

/-- The Constitution came into force on 29 December 1978; the day before is outside the cell. -/
theorem r192_eve_of_the_constitution_is_before_the_cell :
    (cell.standard r192eve).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Article 159.1, on the first day: four seats on the proposal of the Congress by three fifths of
its members. -/
theorem r192_congress_proposes_four_on_the_first_day :
    r192some r192first r192renewal (fun r => r192seats 4 r &&
      r192step (r192votes .lowerChamber) r && r192step r192king r) = true := by
  and_intros <;> rfl

/-- Article 159.1, in 2026: four seats on the proposal of the Congress by three fifths of its
members, and the King appoints. -/
theorem r192_congress_proposes_four_in_2026 :
    r192some r192late r192renewal (fun r => r192seats 4 r && r192step (r192votes .lowerChamber) r &&
      r192step r192king r) = true := by
  and_intros <;> rfl

/-- Article 159.1, in 2026: four seats on the proposal of the Senate, «con idéntica mayoría». -/
theorem r192_senate_proposes_four_in_2026 :
    r192some r192late r192renewal (fun r => r192seats 4 r && r192step (r192votes .upperChamber) r &&
      r192step r192king r) = true := by
  and_intros <;> rfl

/-- Article 159.1, in 2026: two seats on the proposal of the Government alone. -/
theorem r192_government_proposes_two_in_2026 :
    r192some r192late r192renewal (fun r => r192seats 2 r && r192from .cabinet r &&
      r192step r192king r) = true := by
  and_intros <;> rfl

/-- From 3 July 1985 article 127.2 of the Organic Law of the Judiciary asks three fifths of the
council's members. -/
theorem r192_council_votes_by_three_fifths_of_its_members_from_3_july_1985 :
    r192some r192judiciary r192renewal (fun r => r192seats 2 r &&
      r192step (fun s => Same.same s (.vote .judicialCouncil [r192fifths]) ||
        Same.same s (.vote .judicialCouncil [r192fifths]
          [{ share := { num := 14, den := 21 }, base := .allMembers, bound := .atLeast }])) r) =
      true := by
  and_intros <;> rfl

/-- On 10 August 2024 the mirror records the wording of article 599, which sets the council's
majority, as not held: the answer has a gap. -/
theorem r192_council_majority_is_a_gap_on_10_august_2024 :
    isPartial (cell.standard r192notHeld).2 = true := by
  and_intros <;> rfl

/-- From 25 October 1979 every member serves nine years, and is not proposed for another period
straight after: article 16.2 of the Court's law. -/
theorem r192_nine_years_and_no_second_term_in_a_row_from_25_october_1979 :
    r192each r192law r192renewal r192standardTerm = true := by
  and_intros <;> rfl

/-- The same in 2026, by article 16.3 and 16.4. -/
theorem r192_nine_years_and_no_second_term_in_a_row_in_2026 :
    r192each r192late r192renewal r192standardTerm = true := by
  and_intros <;> rfl

/-- On the first day the ways to remove a member are left to the organic law that article 165 of
the Constitution announces: «el estatuto de sus miembros». -/
theorem r192_removal_is_left_to_the_organic_law_on_the_first_day :
    r192each r192first r192renewal r192leftToTheLaw = true := by
  and_intros <;> rfl

/-- The day before the organic law came into force, removal is still left to it. -/
theorem r192_removal_is_left_to_the_organic_law_on_24_october_1979 :
    r192each r192beforeLaw r192renewal r192leftToTheLaw = true := by
  and_intros <;> rfl

/-- From 25 October 1979 the Court itself may remove a member, by three quarters of its members,
for causes that article 23 of its law states. -/
theorem r192_the_court_removes_by_three_quarters_from_25_october_1979 :
    r192each r192law r192renewal r192ousts = true := by
  and_intros <;> rfl

/-- The same in 2026. -/
theorem r192_the_court_removes_by_three_quarters_in_2026 :
    r192each r192late r192renewal r192ousts = true := by
  and_intros <;> rfl

/-- No other body approves the choice: the Court checks that a candidate meets the requirements,
article 10 of its law, and chooses nothing. -/
theorem r192_nobody_confirms_in_2026 :
    r192each r192late r192renewal (fun r =>
      Same.same r.appointment.confirm (.determined [] [r192bench])) = true := by
  and_intros <;> rfl

/-- A seat that the first lot picks ends after three years, by the ninth transitional provision of
the Constitution. -/
theorem r192_first_lot_leaves_after_three_years :
    r192each r192law { seat := .firstLot, brief := false, lapsed := false } (fun r =>
      r.appointment.term.value?.map (fun t =>
        Same.same t.term (some { count := 3, unit := .year })) == some true) = true := by
  and_intros <;> rfl

/-- The third transitional provision of the Court's law takes the bar on a second period straight
after away from those who leave after three years. -/
theorem r192_first_lot_has_no_bar_on_a_period_straight_after :
    r192each r192law { seat := .firstLot, brief := false, lapsed := false } (fun r =>
      r.appointment.term.value?.map (·.limit == .consecutive 1) == some false) = true := by
  and_intros <;> rfl

/-- A seat that the second lot picks ends after six years, and its holder is under the bar. -/
theorem r192_second_lot_leaves_after_six_years :
    r192each r192law { seat := .secondLot, brief := false, lapsed := false } (fun r =>
      Same.same r.appointment.term (.determined
        { term := some { count := 6, unit := .year }, limit := .consecutive 1 }
        [r192bench])) = true := by
  and_intros <;> rfl

/-- A seat of the first bench that neither lot picks runs its nine years. -/
theorem r192_founding_seat_runs_nine_years :
    r192each r192law { seat := .founding, brief := false, lapsed := false } r192standardTerm =
      true := by
  and_intros <;> rfl

/-- From 5 November 2010 a vacancy is filled for the time that was left, article 16.5: no route
gives its holder nine years. -/
theorem r192_vacancy_is_not_for_nine_years_from_5_november_2010 :
    r192each r192vacancies { seat := .vacancy, brief := false, lapsed := false } (fun r =>
      !r192standardTerm r) = true := by
  and_intros <;> rfl

/-- From 5 November 2010 the delay of a late renewal is taken from the new member's term, article
16.5: no route gives nine years. -/
theorem r192_late_renewal_is_not_for_nine_years_from_5_november_2010 :
    r192each r192vacancies { seat := .delayed, brief := false, lapsed := false } (fun r =>
      !r192standardTerm r) = true := by
  and_intros <;> rfl

/-- One who has held the office for three years or less may be proposed for the period straight
after, article 16.4: no route gives them the standard limit. -/
theorem r192_three_years_or_less_lifts_the_bar_in_2026 :
    r192each r192late { seat := .renewal, brief := true, lapsed := false } (fun r =>
      !r192standardTerm r) = true := by
  and_intros <;> rfl

/-- On 30 March 2021 a council in office past its term proposes as any council does. -/
theorem r192_acting_council_proposes_on_30_march_2021 :
    Same.same (cell.fire r192beforeLimits r192acting).2
      (cell.fire r192beforeLimits r192renewal).2 = true := by
  and_intros <;> rfl

/-- From 31 March 2021 article 570 bis lists what a council in office past its term may do, and
the proposal for this Court is not on the list. -/
theorem r192_acting_council_does_not_propose_from_31_march_2021 :
    Same.same (cell.fire r192limits r192acting).2 (cell.fire r192limits r192renewal).2 =
      false := by
  and_intros <;> rfl

/-- The same on 28 July 2022, the last day of that wording. -/
theorem r192_acting_council_does_not_propose_on_28_july_2022 :
    Same.same (cell.fire r192lastLimits r192acting).2 (cell.fire r192lastLimits r192renewal).2 =
      false := by
  and_intros <;> rfl

/-- From 29 July 2022 the list opens with the proposal of two members of this Court. -/
theorem r192_acting_council_proposes_again_from_29_july_2022 :
    Same.same (cell.fire r192restored r192acting).2 (cell.fire r192restored r192renewal).2 =
      true := by
  and_intros <;> rfl

/-- From 26 May 2007 the Senate elects among candidates that the Assemblies of the Autonomous
Communities present, article 16.1, so the answer is not that of the day before. -/
theorem r192_assemblies_present_candidates_from_26_may_2007 :
    Same.same (cell.standard r192assemblies).2 (cell.standard r192beforeAssemblies).2 =
      false := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovJudiciaryApexCourt
