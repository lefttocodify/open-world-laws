import OWL.World.ES.Cells.GovElectionsManagementBody.Encoding

/-!
# Spain's election management body: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovElectionsManagementBody

open OWL OWL.Topics.Gov.Elections.ManagementBody.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Until the electoral law, the electoral boards of the Real Decreto-ley 20/1977 run the
elections: on the Constitution's first day and on 20 June 1985. -/
theorem the_electoral_boards_run_them_from_the_constitution :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "congress-elections" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map (·.body) =
      some (.determined .electionBody [t8, d5, dt1, d69]) ∧
    (cell.standard { year := 1985, month := 6, day := 20 }).2.value?.map (·.body) =
      some (.determined .electionBody [t8, d5, dt1, d69]) := by
  and_intros <;> rfl

/-- Until the electoral law, how the members of the Junta Electoral Central are chosen is in
article 7 of the decree-law, whose wording the mirror does not hold. It is the answer's only
blocker. -/
theorem the_members_are_a_gap_until_20_june_1985 :
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map (·.routes) =
      some (.undetermined [article7]) ∧
    (cell.standard { year := 1985, month := 6, day := 20 }).2.value?.map (·.routes) =
      some (.undetermined [article7]) ∧
    blockersOf (cell.standard { year := 1985, month := 6, day := 20 }).2 = [article7] ∧
    isPartial (cell.standard { year := 1985, month := 6, day := 20 }).2 = true := by
  and_intros <;> rfl

/-- The whole answer under the decree-law, with what it cites. -/
theorem whole_answer_under_the_decree :
    (cell.standard { year := 1982, month := 10, day := 1 }).2 =
      .determined
        { body := .determined .electionBody [t8, d5, dt1, d69]
          routes := .undetermined [article7] }
        [t8, d5, dt1, d69, d14, d6, dt1members] := by
  and_intros <;> rfl

/-- From 21 June 1985 the electoral administration runs the elections. -/
theorem the_electoral_administration_runs_them_from_21_june_1985 :
    (cell.standard { year := 1985, month := 6, day := 21 }).1 = "congress-elections" ∧
    (cell.standard { year := 1985, month := 6, day := 21 }).2.value?.map (·.body.value?) =
      some (some .electionBody) := by
  and_intros <;> rfl

/-- The Junta Electoral Central has eight judges and five professors. -/
theorem eight_judges_and_five_professors_from_21_june_1985 :
    (cell.standard { year := 1985, month := 6, day := 21 }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.seats.value?))) =
      some (some [some (.exactly 8), some (.exactly 5)]) := by
  and_intros <;> rfl

/-- The judges are put forward by no one: the General Council of the Judiciary draws them by lot,
and the King appoints them. -/
theorem the_council_draws_the_judges_and_the_king_appoints :
    Same.same judges.appointment.nominate (.notApplicable "drawn by lot" [l9judges]) = true ∧
    judges.appointment.appoint.value? = some [.lot .judicialCouncil, .decision .headOfState] ∧
    judges.appointment.confirm.value? = some [] := by
  and_intros <;> rfl

/-- The parties represented in the Congress propose the professors, and the King appoints
them. -/
theorem the_parties_propose_the_professors_and_the_king_appoints :
    professors.appointment.nominate.value? = some (.only [.actor .parties]) ∧
    professors.appointment.appoint.value? = some [.decision .headOfState] ∧
    professors.appointment.confirm.value? = some [] := by
  and_intros <;> rfl

/-- The members serve until the next legislature's board takes office, may serve again, and
cannot be removed. -/
theorem members_serve_with_the_legislature_and_cannot_be_removed :
    (cell.standard { year := 1990, month := 1, day := 1 }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.term.value?))) =
      some (some
        [some { endsWith := some .lowerChamber }, some { endsWith := some .lowerChamber }]) ∧
    (cell.standard { year := 1990, month := 1, day := 1 }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.remove.value?))) =
      some (some [some [], some []]) := by
  and_intros <;> rfl

/-- On 14 and 15 March 1991 the answer is the same: the new wording lets the professors be of
political science and sociology too, and changes no seat or step. -/
theorem same_answer_across_15_march_1991 :
    (cell.standard { year := 1991, month := 3, day := 15 }).1 = "congress-elections" ∧
    (cell.standard { year := 1991, month := 3, day := 14 }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.appoint.value?))) =
      some (some [some [.lot .judicialCouncil, .decision .headOfState],
        some [.decision .headOfState]]) ∧
    (cell.standard { year := 1991, month := 3, day := 15 }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.appoint.value?))) =
      some (some [some [.lot .judicialCouncil, .decision .headOfState],
        some [.decision .headOfState]]) ∧
    (cell.standard { year := 1991, month := 3, day := 15 }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.seats.value?))) =
      some (some [some (.exactly 8), some (.exactly 5)]) := by
  and_intros <;> rfl

/-- On 14 March 1991 the seats cite article 9 in its first wording, and from 15 March 1991 in the
wording that adds political science and sociology. -/
theorem the_wording_of_15_march_1991_from_its_first_day :
    (cell.standard { year := 1991, month := 3, day := 14 }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.seats))) =
      some (some [.determined (.exactly 8) [l9judges], .determined (.exactly 5) [l9professors]]) ∧
    (cell.standard { year := 1991, month := 3, day := 15 }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.seats))) =
      some (some [.determined (.exactly 8) [l9judgesy1991],
        .determined (.exactly 5) [l9professorsy1991]]) := by
  and_intros <;> rfl

/-- In 2026 the electoral administration still runs the elections, with the same two routes. -/
theorem same_in_2026 :
    (cell.standard day2026).1 = "congress-elections" ∧
    (cell.standard day2026).2.value?.map (·.body.value?) = some (some .electionBody) ∧
    (cell.standard day2026).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.nominate.value?))) =
      some (some [none, some (.only [.actor .parties])]) := by
  and_intros <;> rfl

/-- From the electoral law each answer is finished: nothing in it is left open or to a
person. -/
theorem answers_are_finished_from_1985 :
    isPartial (cell.standard { year := 1990, month := 1, day := 1 }).2 = false ∧
    humanPoints (cell.standard { year := 1990, month := 1, day := 1 }).2 = [] ∧
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovElectionsManagementBody
