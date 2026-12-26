import OWL.World.CU.Cells.GovElectionsManagementBody.Encoding

/-!
# Cuba's election management body: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovElectionsManagementBody

open OWL OWL.Topics.Gov.Elections.ManagementBody.V1

/-- The first day of the Ley No. 72 of 1992. -/
def firstOf72 : Date := { year := 1992, month := 11, day := 2 }

/-- The day before the Ley No. 75 of 1994 came into force. -/
def lastBefore75 : Date := { year := 1995, month := 2, day := 23 }

/-- The first day of the Ley No. 75. -/
def firstOf75 : Date := { year := 1995, month := 2, day := 24 }

/-- The day before the Constitution of 2019. -/
def lastOf72 : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def firstDay : Date := { year := 2019, month := 4, day := 10 }

/-- The day before the Ley Electoral of 2019 came into force. -/
def lastBefore127 : Date := { year := 2019, month := 7, day := 12 }

/-- The first day of the Ley Electoral of 2019. -/
def firstOf127 : Date := { year := 2019, month := 7, day := 13 }

/-- The day before the Ley No. 131/2019 came into force. -/
def lastBefore131 : Date := { year := 2020, month := 1, day := 15 }

/-- The first day of the Ley No. 131/2019. -/
def firstOf131 : Date := { year := 2020, month := 1, day := 16 }

/-- The day before the Ley No. 136/2020 came into force. -/
def lastBefore136 : Date := { year := 2020, month := 12, day := 23 }

/-- The first day of the Ley No. 136/2020. -/
def firstOf136 : Date := { year := 2020, month := 12, day := 24 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Today an election body runs the elections, and its twenty-one members come in three ways: one,
two and eighteen. -/
theorem a_council_of_twenty_one_runs_them_today :
    (cell.standard day2026).1 = "national-council" ∧
    (cell.standard day2026).2.value?.map (·.body) =
      some (.determined .electionBody [c211, c212, e34, e35, e51]) ∧
    (cell.standard day2026).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.seats.value?))) =
      some (some [some (.exactly 1), some (.exactly 2), some (.exactly 18)]) := by
  and_intros <;> rfl

/-- Today the President of the Republic proposes three of the members, and the president of the
council the other eighteen. -/
theorem who_proposes_the_members_today :
    (cell.standard day2026).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.nominate.value?))) =
      some (some [some (.only [.actor .headOfState]), some (.only [.actor .headOfState]),
        some (.only [.actor (.other "presidente del Consejo Electoral Nacional")])]) := by
  and_intros <;> rfl

/-- Today the Assembly approves each proposal by more than half of the valid votes, with more than
half of all the deputies there, and then elects; no other body confirms. -/
theorem the_assembly_approves_and_elects_today :
    (cell.standard day2026).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.appoint.value?))) =
      some (some [
        some [.vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
          .elect .legislature],
        some [.vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
          .elect .legislature],
        some [.vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
          .elect .legislature]]) ∧
    (cell.standard day2026).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.confirm.value?))) =
      some (some [some [], some [], some []]) := by
  and_intros <;> rfl

/-- Today every member serves five years, with no limit on serving again. -/
theorem the_members_serve_five_years :
    (cell.standard day2026).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.term))) =
      some (some [
        .determined { term := some { count := 5, unit := .year }, limit := .unlimited } [e27],
        .determined { term := some { count := 5, unit := .year }, limit := .unlimited } [e27],
        .determined { term := some { count := 5, unit := .year }, limit := .unlimited }
          [e27]]) := by
  and_intros <;> rfl

/-- Today only the Assembly revokes the council's president, on the proposal of the President of the
Republic, and the Consejo de Estado may revoke the others too. -/
theorem who_revokes_the_members_today :
    chairLaw136.appointment.remove.value? =
      some [.atWill [.initiative [.actor .headOfState], assemblyVoteSince2020]] ∧
    deputiesLaw136.appointment.remove.value? =
      some [.atWill [.initiative [.actor .headOfState], assemblyVoteSince2020],
        .atWill [.initiative [.actor .headOfState], councilVote]] ∧
    vocalesLaw136.appointment.remove.value? =
      some [.atWill [assemblyVoteSince2020], .atWill [councilVote]] := by
  and_intros <;> rfl

/-- Today's standard answer is finished: nothing in it is left open or to a person. -/
theorem standard_answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the Ley No. 72 of 1992 is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1992, month := 11, day := 1 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1992, month := 11, day := 1 }).2 = true := by
  and_intros <;> rfl

/-- From 2 November 1992 to 9 April 2019 the electoral commissions run the elections, and the
Consejo de Estado designates the seventeen members of the national one, by the vote of more than
half of all its own members. -/
theorem a_commission_of_seventeen_until_2019 :
    (cell.standard firstOf72).1 = "national-commission" ∧
    (cell.standard firstOf72).2.value?.map (·.body) =
      some (.determined .electionBody [l16, l22, l123]) ∧
    (cell.standard firstOf72).2.value?.map (·.routes) =
      some (.determined [commission] [l20, l21]) ∧
    commission.seats = .determined (.exactly 17) [l20] ∧
    commission.appointment.appoint =
      .determined
        [.vote (.other "Consejo de Estado")
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]
        [l21, e91] ∧
    (cell.standard lastBefore75).2 = (cell.standard firstOf72).2 ∧
    (cell.standard firstOf75).1 = "national-commission" ∧
    (cell.standard firstOf75).2 = (cell.standard firstOf72).2 ∧
    (cell.standard lastOf72).1 = "national-commission" ∧
    (cell.standard lastOf72).2 = (cell.standard firstOf72).2 := by
  and_intros <;> rfl

/-- Until 9 April 2019 who proposes the members waits for the Consejo de Estado's own rules, how
they are removed is left to a person and waits for those rules too, and how long they serve is left
to a person. -/
theorem what_is_open_under_the_law_of_1992 :
    blockersOf (cell.standard lastOf72).2 = [ownRules, untilDone, relief, ownRules] ∧
    commission.appointment.nominate = .undetermined [ownRules] ∧
    commission.appointment.remove = .undetermined [relief, ownRules] ∧
    isPartial (cell.standard lastOf72).2 = true := by
  and_intros <;> rfl

/-- In a war or an emergency before the Ley No. 75, who runs the elections and who designates the
members rest on article 101 of the Constitution of 1976, and are left to a person. -/
theorem a_war_or_an_emergency_before_law_75 :
    (cell.fire firstOf72 { setting := .exceptional }).1 = "exceptional-situation" ∧
    (cell.fire lastBefore75 { setting := .exceptional }).1 = "exceptional-situation" ∧
    (cell.fire lastBefore75 { setting := .exceptional }).2.value?.map (·.body) =
      some (.undetermined [runner1992, specialRules1992]) ∧
    (cell.fire lastBefore75 { setting := .exceptional }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.seats.value?))) =
      some (some [some (.exactly 17)]) ∧
    commissionSituation1992.appointment.appoint =
      .undetermined [elector1992, specialRules1992] := by
  and_intros <;> rfl

/-- From 24 February 1995 to 9 April 2019 the same points rest on the Ley No. 75. -/
theorem an_exceptional_situation_under_law_75 :
    (cell.fire firstOf75 { setting := .exceptional }).1 = "exceptional-situation" ∧
    (cell.fire firstOf75 { setting := .exceptional }).2.value?.map (·.body) =
      some (.undetermined [runner1995, specialRules1995]) ∧
    (cell.fire lastOf72 { setting := .exceptional }).2 =
      (cell.fire firstOf75 { setting := .exceptional }).2 ∧
    commissionSituation1995.appointment.appoint =
      .undetermined [elector1995, specialRules1995] := by
  and_intros <;> rfl

/-- On the Constitution's first day the Assembly elects the members of a council, and the number of
its other members, their proposal and the term are left to the law to come. -/
theorem first_day_leaves_the_rest_to_the_law :
    (cell.standard firstDay).1 = "national-council" ∧
    (cell.standard firstDay).2.value?.map (·.routes.value?) =
      some (some [chair2019, deputies2019, vocales2019]) ∧
    chair2019.appointment.nominate = .determined (.only [.actor .headOfState]) [c128] ∧
    chair2019.appointment.appoint = .determined [.elect .legislature] [c109, c213elected] ∧
    chair2019.appointment.term = .delegated (.body .legislature) [c214, transitional1] ∧
    deputies2019.appointment.nominate = .delegated (.body .legislature) [c214, transitional1] ∧
    vocales2019.seats = .delegated (.body .legislature) [c213, transitional1] := by
  and_intros <;> rfl

/-- The Ley Electoral fixes the eighteen other members from 13 July 2019, and not the day
before. -/
theorem the_electoral_law_fixes_the_number :
    (cell.standard lastBefore127).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.seats.value?))) =
      some (some [some (.exactly 1), some (.exactly 2), none]) ∧
    (cell.standard firstOf127).1 = "national-council" ∧
    (cell.standard firstOf127).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.seats.value?))) =
      some (some [some (.exactly 1), some (.exactly 2), some (.exactly 18)]) := by
  and_intros <;> rfl

/-- The Assembly's majority is one of the valid votes from 16 January 2020, and of the votes cast
the day before. -/
theorem law_131_defines_the_majority :
    (cell.standard lastBefore131).1 = "national-council" ∧
    (cell.standard lastBefore131).2.value?.map (·.routes.value?) =
      some (some [chairLaw127, deputiesLaw127, vocalesLaw127]) ∧
    chairLaw127.appointment.appoint.value? =
      some [.vote .legislature
        [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
        [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
        .elect .legislature] ∧
    (cell.standard firstOf131).1 = "national-council" ∧
    (cell.standard firstOf131).2.value?.map (·.routes.value?) =
      some (some [chairLaw131, deputiesLaw131, vocalesLaw131]) ∧
    chairLaw131.appointment.appoint.value? =
      some [.vote .legislature
        [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
        [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
        .elect .legislature] := by
  and_intros <;> rfl

/-- The President of the Republic proposes to revoke the vice-president and the secretary from 24
December 2020, and no one is named for it the day before. -/
theorem law_136_names_who_proposes_to_revoke :
    (cell.standard lastBefore136).2.value?.map (·.routes.value?) =
      some (some [chairLaw131, deputiesLaw131, vocalesLaw131]) ∧
    deputiesLaw131.appointment.remove.value? =
      some [.atWill [assemblyVoteSince2020], .atWill [councilVote]] ∧
    (cell.standard firstOf136).1 = "national-council" ∧
    (cell.standard firstOf136).2.value?.map (·.routes.value?) =
      some (some [chairLaw136, deputiesLaw136, vocalesLaw136]) := by
  and_intros <;> rfl

/-- Between sessions, on the Constitution alone, the Consejo de Estado elects every member but the
council's president. -/
theorem between_sessions_on_the_constitution_alone :
    (cell.fire firstDay { setting := .recess }).1 = "between-sessions" ∧
    (cell.fire firstDay { setting := .recess }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.appoint.value?))) =
      some (some [some [.elect .legislature], some [.elect (.other "Consejo de Estado")],
        some [.elect (.other "Consejo de Estado")]]) := by
  and_intros <;> rfl

/-- Between sessions, under the Ley Electoral, the Consejo de Estado elects the eighteen, and who
elects the vice-president and the secretary is left to a person until 23 December 2020. -/
theorem between_sessions_two_members_are_left_to_a_person :
    (cell.fire firstOf127 { setting := .recess }).1 = "between-sessions" ∧
    vocalesRecessLaw127.appointment.appoint.value? =
      some [.vote (.other "Consejo de Estado")
        [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
        .elect (.other "Consejo de Estado")] ∧
    blockersOf (cell.fire firstOf127 { setting := .recess }).2 =
      [recessElector, recessElector] ∧
    (cell.fire lastBefore136 { setting := .recess }).1 = "between-sessions" ∧
    blockersOf (cell.fire lastBefore136 { setting := .recess }).2 =
      [recessElectorSince2020, recessElectorSince2020] := by
  and_intros <;> rfl

/-- From 24 December 2020 who elects those two between sessions is still left to a person: article
24 p) of the Ley No. 136/2020 names both the Assembly and the Consejo de Estado. The Consejo de
Estado elects the eighteen, and never the council's president. -/
theorem between_sessions_since_law_136 :
    (cell.fire firstOf136 { setting := .recess }).1 = "between-sessions" ∧
    (cell.fire firstOf136 { setting := .recess }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.appoint.value?))) =
      some (some [some [assemblyVoteSince2020, .elect .legislature], none,
        some [councilVote, .elect (.other "Consejo de Estado")]]) ∧
    deputiesRecessLaw136.appointment.appoint = .undetermined [recessElectorSince136] ∧
    blockersOf (cell.fire firstOf136 { setting := .recess }).2 =
      [recessElectorSince136, recessElectorSince136] ∧
    (cell.fire day2026 { setting := .recess }).1 = "between-sessions" ∧
    humanPoints (cell.fire day2026 { setting := .recess }).2 =
      humanPoints (cell.fire firstOf136 { setting := .recess }).2 ∧
    isPartial (cell.fire day2026 { setting := .recess }).2 = false := by
  and_intros <;> rfl

/-- From 10 April 2019 the Assembly ratifies, by a vote, what the Consejo de Estado elects between
sessions. The council's president, whom the Assembly elects even then, needs no other body. From 13
July 2019 this is open for the vice-president and the secretary, since who elects them is. -/
theorem the_assembly_ratifies_what_the_consejo_de_estado_elects :
    (cell.fire firstDay { setting := .recess }).1 = "between-sessions" ∧
    (cell.fire firstDay { setting := .recess }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.confirm))) =
      some (some [.determined [] [c213elected], ratified2019, ratified2019]) ∧
    (cell.fire lastBefore127 { setting := .recess }).2 =
      (cell.fire firstDay { setting := .recess }).2 ∧
    isPartial (cell.fire firstDay { setting := .recess }).2 = false ∧
    humanPoints (cell.fire firstDay { setting := .recess }).2 = [] ∧
    (cell.fire firstOf127 { setting := .recess }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.confirm))) =
      some (some [.determined [] [c213elected, e36chairs], .undetermined [recessElector],
        ratifiedLaw127]) ∧
    (cell.fire lastBefore131 { setting := .recess }).2 =
      (cell.fire firstOf127 { setting := .recess }).2 ∧
    (cell.fire firstOf131 { setting := .recess }).1 = "between-sessions" ∧
    (cell.fire firstOf131 { setting := .recess }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.confirm))) =
      some (some [.determined [] [c213elected, e36chairs],
        .undetermined [recessElectorSince2020], ratifiedLaw131]) ∧
    (cell.fire day2026 { setting := .recess }).1 = "between-sessions" ∧
    (cell.fire day2026 { setting := .recess }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.confirm))) =
      some (some [.determined [] [c213elected, e36chairs],
        .undetermined [recessElectorSince136], ratifiedLaw136]) := by
  and_intros <;> rfl

/-- The Assembly ratifies by more than half of the votes cast, and from 16 January 2020 by more than
half of the valid votes, with more than half of all the deputies there. -/
theorem how_the_assembly_ratifies :
    ratified2019.value? = some
      [.vote .legislature
        [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
        [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]] ∧
    ratifiedLaw127.value? = ratified2019.value? ∧
    ratifiedLaw131.value? = some
      [.vote .legislature
        [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
        [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]] ∧
    ratifiedLaw136.value? = ratifiedLaw131.value? := by
  and_intros <;> rfl

/-- The first council, of 2019, has all its members proposed by the president of the Consejos de
Estado y de Ministros and elected by the Assembly, on a day under each law since. -/
theorem the_first_council_has_another_proposer :
    (cell.fire firstOf127 { setting := .founding }).1 = "first-council" ∧
    (cell.fire firstOf127 { setting := .founding }).2.value?.map
        (fun a => a.routes.value?.map (·.map (·.appointment.nominate))) =
      some (some [
        .determined (.only [.actor (.other "presidente de los Consejos de Estado y de Ministros")])
          [t1],
        .determined (.only [.actor (.other "presidente de los Consejos de Estado y de Ministros")])
          [t1],
        .determined (.only [.actor (.other "presidente de los Consejos de Estado y de Ministros")])
          [t1]]) ∧
    (cell.fire firstOf131 { setting := .founding }).1 = "first-council" ∧
    (cell.fire firstOf131 { setting := .founding }).2.value?.map (·.routes.value?) =
      some (some [chairFirstLaw131, deputiesFirstLaw131, vocalesFirstLaw131]) ∧
    (cell.fire firstOf136 { setting := .founding }).1 = "first-council" ∧
    (cell.fire firstOf136 { setting := .founding }).2.value?.map (·.routes.value?) =
      some (some [chairFirstLaw136, deputiesFirstLaw136, vocalesFirstLaw136]) := by
  and_intros <;> rfl

/-- In an exceptional situation who runs the elections, and who proposes, elects and revokes the
members, are left to a person, with a gap. On the Constitution alone the proposal of two routes
stays with the law to come. -/
theorem exceptional_situation_is_left_to_a_person :
    (cell.fire firstDay { setting := .exceptional }).1 = "exceptional-situation" ∧
    (cell.fire firstDay { setting := .exceptional }).2.value?.map (·.body) =
      some (.undetermined [runner, councilRules]) ∧
    chairSituation2019.appointment.appoint = .undetermined [elector, councilRules] ∧
    chairSituation2019.appointment.nominate = .undetermined [proposer, councilRules] ∧
    deputiesSituation2019.appointment.nominate =
      .delegated (.body .legislature) [c214, transitional1] ∧
    (cell.fire firstOf127 { setting := .exceptional }).1 = "exceptional-situation" ∧
    vocalesSituationLaw127.appointment.appoint = .undetermined [elector, councilRules] ∧
    vocalesSituationLaw127.appointment.nominate = .undetermined [proposer, councilRules] := by
  and_intros <;> rfl

/-- From 16 January 2020 the Assembly and the Consejo de Estado cease in such a situation, and the
point is still left to a person. -/
theorem exceptional_situation_since_law_131 :
    (cell.fire firstOf131 { setting := .exceptional }).1 = "exceptional-situation" ∧
    chairSituationLaw131.appointment.appoint = .undetermined [electorSince2020, councilRules] ∧
    chairSituationLaw131.appointment.remove = .undetermined [electorSince2020, councilRules] ∧
    (cell.fire day2026 { setting := .exceptional }).1 = "exceptional-situation" ∧
    isPartial (cell.fire day2026 { setting := .exceptional }).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovElectionsManagementBody
