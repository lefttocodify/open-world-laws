import OWL.World.CU.Cells.GovJudiciaryApexCourt.Encoding

/-!
# Cuba's apex court: cases

Each case is a theorem that the kernel checks. The routes come in this order: the court's President,
the Vice-Presidents, the chamber presidents and other professional judges, the Sala de lo Militar's
professional judges, the lay judges, and the Sala de lo Militar's lay judges. From 1 January 2022
the law has no rule of its own for the Sala de lo Militar, and four routes are left.
-/

namespace OWL.World.CU.Cells.GovJudiciaryApexCourt

open OWL OWL.Topics.Gov.Judiciary.ApexCourt.V1

/-- The first day of the Ley No. 82/1997. -/
def firstOf82 : Date := { year := 1998, month := 1, day := 1 }

/-- The day before the Decreto-Ley No. 195/1999 came into force. -/
def lastBefore195 : Date := { year := 1999, month := 12, day := 24 }

/-- The first day of the Decreto-Ley No. 195/1999. -/
def firstOf195 : Date := { year := 1999, month := 12, day := 25 }

/-- The day before the Constitution of 2019. -/
def lastBeforeConstitution : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def firstOfConstitution : Date := { year := 2019, month := 4, day := 10 }

/-- The day before the Ley No. 131/2019 came into force. -/
def lastBefore131 : Date := { year := 2020, month := 1, day := 15 }

/-- The first day of the Ley No. 131/2019. -/
def firstOf131 : Date := { year := 2020, month := 1, day := 16 }

/-- The last day of the Ley No. 82/1997. -/
def lastOf82 : Date := { year := 2021, month := 12, day := 31 }

/-- The first day of the Ley 140/2021. -/
def firstOf140 : Date := { year := 2022, month := 1, day := 1 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The routes on a day, for the standard question. -/
def routesOn : Date → Option (Option (List Route)) :=
  fun d => (cell.standard d).2.value?.map (fun a => a.routes.value?)

/-- The routes on a day, for local facts of one's own. -/
def routesWith : Date → Local → Option (Option (List Route)) :=
  fun d l => (cell.fire d l).2.value?.map (fun a => a.routes.value?)

/-- The seats each route fills on a day. -/
def seatsOn : Date → Option (Option (List (Option Size))) :=
  fun d => (routesOn d).map (fun o => o.map (fun rs => rs.map (fun r => r.seats.value?)))

/-- Who may propose for each route on a day. -/
def moversOn : Date → Option (Option (List (Option Nomination))) :=
  fun d =>
    (routesOn d).map (fun o => o.map (fun rs => rs.map (fun r => r.appointment.nominate.value?)))

/-- The steps that appoint on each route, for local facts of one's own. -/
def stepsWith : Date → Local → Option (Option (List (Option (List Step)))) :=
  fun d l =>
    (routesWith d l).map
      (fun o => o.map (fun rs => rs.map (fun r => r.appointment.appoint.value?)))

/-- The tenure each route gives, for local facts of one's own. -/
def termsWith : Date → Local → Option (Option (List (Option Tenure))) :=
  fun d l =>
    (routesWith d l).map (fun o => o.map (fun rs => rs.map (fun r => r.appointment.term.value?)))

/-- Whether another body confirms on each route, for local facts of one's own. -/
def confirmsWith : Date → Local → Option (Option (List (Outcome (List Step)))) :=
  fun d l =>
    (routesWith d l).map (fun o => o.map (fun rs => rs.map (fun r => r.appointment.confirm)))

/-- The ways to remove a judge that each route gives on a day. -/
def removalsOn : Date → Option (Option (List (Option (List Removal)))) :=
  fun d =>
    (routesOn d).map (fun o => o.map (fun rs => rs.map (fun r => r.appointment.remove.value?)))

/-- The Assembly elects, for a lay judge elected for a whole mandate. -/
def ordinaryDay : Local :=
  { elector := .assembly, lay := .ordinary, entry := .competition, began := .current }

/-- The Consejo de Estado elects, for the same lay judge. -/
def betweenSessions : Local :=
  { elector := .council, lay := .ordinary, entry := .competition, began := .current }

/-- A lay judge elected to a vacancy. -/
def toVacancy : Local :=
  { elector := .assembly, lay := .vacancy, entry := .competition, began := .current }

/-- A lay judge held over from the law before. -/
def heldOver : Local :=
  { elector := .assembly, lay := .heldOver, entry := .competition, began := .current }

/-- An exceptional or disaster situation. -/
def exceptionalDay : Local :=
  { elector := .exceptional, lay := .ordinary, entry := .competition, began := .current }

/-- A professional judge chosen without the competition. -/
def withoutCompetition : Local :=
  { elector := .assembly, lay := .ordinary, entry := .direct, began := .current }

/-- The same, with the Consejo de Estado as elector. -/
def directBetweenSessions : Local :=
  { elector := .council, lay := .ordinary, entry := .direct, began := .current }

/-- A judge of a lower court elected to this one. -/
def fromLowerCourt : Local :=
  { elector := .assembly, lay := .ordinary, entry := .sitting, began := .current }

/-- The same, with the Consejo de Estado as elector. -/
def fromLowerCourtBetweenSessions : Local :=
  { elector := .council, lay := .ordinary, entry := .sitting, began := .current }

/-- The same, in an exceptional situation. -/
def fromLowerCourtExceptional : Local :=
  { elector := .exceptional, lay := .ordinary, entry := .sitting, began := .current }

/-- The same, asked with a lay judge elected to a vacancy. -/
def fromLowerCourtAndVacancy : Local :=
  { elector := .assembly, lay := .vacancy, entry := .sitting, began := .current }

/-- The same, asked with a lay judge held over from the law before. -/
def fromLowerCourtAndHeldOver : Local :=
  { elector := .assembly, lay := .heldOver, entry := .sitting, began := .current }

/-- A lay judge held over from the law before, with the Consejo de Estado as elector. -/
def heldOverBetweenSessions : Local :=
  { elector := .council, lay := .heldOver, entry := .competition, began := .current }

/-- A disciplinary proceeding begun before 1 January 2022. -/
def earlierProceeding : Local :=
  { elector := .assembly, lay := .ordinary, entry := .competition, began := .proceeding }

/-- The same, with the Consejo de Estado as elector. -/
def earlierProceedingBetweenSessions : Local :=
  { elector := .council, lay := .ordinary, entry := .competition, began := .proceeding }

/-- The same, in an exceptional situation. -/
def earlierProceedingExceptional : Local :=
  { elector := .exceptional, lay := .ordinary, entry := .competition, began := .proceeding }

/-- Five years, with no limit on serving again. -/
def fiveYears : Option Tenure := some { term := some { count := 5, unit := .year } }

/-- Today the President of the Republic proposes the court's President, the court's President the
Vice-Presidents, and the national commission the lay judges; any jurist who qualifies may sit the
competition for the other magistrates. -/
theorem who_proposes_today :
    (cell.standard day2026).1 = "elected-by-assembly" ∧
    moversOn day2026 =
      some (some
        [some (.only [.actor .headOfState]),
         some (.only [.actor (.other "Presidente del Tribunal Supremo Popular")]),
         some .application,
         some (.only [.actor (.other "Comisión Nacional de Candidatura")])]) := by
  and_intros <;> rfl

/-- Today the Assembly elects every judge, and the court's Consejo de Gobierno first approves the
proposals for all the magistrates but the President. -/
theorem the_assembly_elects_today :
    stepsWith day2026 ordinaryDay =
      some (some
        [some [.elect .legislature],
         some [.vote .judicialCouncil
              [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
              [{ share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }],
            .elect .legislature],
         some competitionSteps2022,
         some [.elect .legislature]]) := by
  and_intros <;> rfl

/-- Today the court's President and the other magistrates have no term, and the lay judges serve
five years. -/
theorem the_terms_today :
    termsWith day2026 ordinaryDay = some (some [some {}, some {}, some {}, fiveYears]) := by
  and_intros <;> rfl

/-- Today the law fixes one President, and leaves the number of all the other judges to the court's
Consejo de Gobierno. -/
theorem the_seats_today :
    seatsOn day2026 = some (some [some (.exactly 1), none, none, none]) ∧
    (routesOn day2026).map (fun o => o.map (fun rs => rs.map (fun r => r.seats))) =
      some (some
        [.determined (.exactly 1) [t27],
         .delegated (.body .judicialCouncil) [t29posts, t27],
         .delegated (.body .judicialCouncil) [t35, t29posts],
         .delegated (.body .judicialCouncil) [t35, t29posts]]) := by
  and_intros <;> rfl

/-- Today only the Assembly removes the court's President, for a cause the law lists: at the
proposal of the President of the Republic, on its own motion after hearing the court's President, or
when the court's Consejo de Gobierno promotes it. -/
theorem how_the_president_is_removed_today :
    president2022.appointment.remove.value? = some
      [.forCause
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "Presidente del Tribunal Supremo Popular"),
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "organización sindical"),
         .initiative [.actor .judicialCouncil],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]] := by
  and_intros <;> rfl

/-- Today the Assembly or, between its sessions, the Consejo de Estado removes a lay judge. -/
theorem how_a_lay_judge_is_removed_today :
    (lay2022 ordinaryDay).appointment.remove.value? = some
      [.forCause
        [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "Presidente del Tribunal Supremo Popular"),
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
         .vote (.other "Consejo de Estado")
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]] := by
  and_intros <;> rfl

/-- Today a chamber president or another magistrate can be revoked in the six ways open for a
Vice-President, or moved down for good by the court's Consejo de Gobierno. -/
theorem how_a_magistrate_is_removed_today :
    vice2022.appointment.remove.value? = some
      [.forCause
        [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "Presidente del Tribunal Supremo Popular"),
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
         .vote (.other "Consejo de Estado")
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "Presidente del Tribunal Supremo Popular"),
         .vote (.other "Consejo de Estado")
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "organización sindical"),
         .initiative [.actor .judicialCouncil],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "organización sindical"),
         .initiative [.actor .judicialCouncil],
         .vote (.other "Consejo de Estado")
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]] ∧
    (judges2022 ordinaryDay).appointment.remove.value? = some
      [.forCause
        [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "Presidente del Tribunal Supremo Popular"),
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
         .vote (.other "Consejo de Estado")
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "Presidente del Tribunal Supremo Popular"),
         .vote (.other "Consejo de Estado")
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "organización sindical"),
         .initiative [.actor .judicialCouncil],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "organización sindical"),
         .initiative [.actor .judicialCouncil],
         .vote (.other "Consejo de Estado")
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
         .consultation .legislature,
         .vote .judicialCouncil
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
          [{ share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }]],
       .forCause
        [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
         .consultation (.other "Consejo de Estado"),
         .vote .judicialCouncil
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
          [{ share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }]]] := by
  and_intros <;> rfl

/-- Since 1 January 2022, between the Assembly's sessions, the Consejo de Estado elects every judge
but the court's President. -/
theorem the_council_elects_between_sessions_today :
    (cell.fire day2026 betweenSessions).1 = "elected-by-council" ∧
    stepsWith day2026 betweenSessions =
      some (some
        [some [.elect .legislature],
         some [.vote .judicialCouncil
              [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
              [{ share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }],
            .elect (.other "Consejo de Estado")],
         some competitionSteps2022ByCouncil,
         some [.elect (.other "Consejo de Estado")]]) ∧
    termsWith day2026 betweenSessions = some (some [some {}, some {}, some {}, fiveYears]) := by
  and_intros <;> rfl

/-- A lay judge in office on 1 January 2022 stays until replaced, so the length turns on a day that
the question does not give, whichever body elects. -/
theorem a_lay_judge_held_over_since_2022 :
    (cell.fire firstOf140 heldOver).1 = "lay-held-over" ∧
    termsWith firstOf140 heldOver = some (some [some {}, some {}, some {}, none]) ∧
    (cell.fire firstOf140 heldOverBetweenSessions).1 =
      "elected-by-council" ∧
    termsWith firstOf140 heldOverBetweenSessions =
      some (some [some {}, some {}, some {}, none]) := by
  and_intros <;> rfl

/-- Since 1 January 2022 a lay judge elected to a vacancy serves five years like any other. -/
theorem a_vacancy_since_2022 :
    (cell.fire day2026 toVacancy).1 = "elected-by-assembly" ∧
    termsWith day2026 toVacancy = some (some [some {}, some {}, some {}, fiveYears]) := by
  and_intros <;> rfl

/-- On its first day the Ley No. 82 has six ways to fill the bench: the president of the Consejo de
Estado, then the head of state, proposes the first two, with a competition for the other
professional judges and a joint proposal for the lay judges of the Sala de lo Militar. -/
theorem who_proposed_on_the_first_day :
    (cell.standard firstOf82).1 = "elected-by-assembly" ∧
    moversOn firstOf82 =
      some (some
        [some (.only [.actor .headOfState]),
         some (.only [.actor .headOfState]),
         some .application,
         some .application,
         some commission,
         some jointly]) := by
  and_intros <;> rfl

/-- On its first day the Ley No. 82 has the Assembly elect every judge, after the court's Consejo de
Gobierno approved the proposals for the professional judges. -/
theorem who_elected_on_the_first_day :
    stepsWith firstOf82 ordinaryDay =
      some (some
        [some [.elect .legislature],
         some [.elect .legislature],
         some competitionSteps1998,
         some jointSteps1998,
         some [.elect .legislature],
         some [.elect .legislature]]) ∧
    termsWith firstOf82 ordinaryDay =
      some (some [some {}, some {}, some {}, some {}, fiveYears, fiveYears]) := by
  and_intros <;> rfl

/-- Until 9 April 2019 the Assembly alone removes, by a simple majority of the votes, the court's
President in the same two ways as the others; for the Sala de lo Militar the way is left to a
person. -/
theorem how_judges_were_removed_until_2019 :
    removalsOn lastBeforeConstitution =
      some (some
        [some removals1998,
         some removals1998,
         some removals1998,
         none,
         some removals1998,
         none]) ∧
    removals1998 =
      [.forCause
        [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "Presidente del Tribunal Supremo Popular"),
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]] ∧
    (military1998 ordinaryDay).appointment.remove =
      .undetermined [militaryRemoval, militaryLaw] := by
  and_intros <;> rfl

/-- Until 24 December 1999 the number of lay judges is left to a person; from the next day the
Decreto-Ley No. 195 gives it to the court's Consejo de Gobierno. -/
theorem the_number_of_lay_judges_changes_hands_on_25_december_1999 :
    (cell.standard lastBefore195).1 = "elected-by-assembly" ∧
    (cell.standard firstOf195).1 = "elected-by-assembly" ∧
    (lay1998 ordinaryDay).seats = .undetermined [layNumber] ∧
    routesOn lastBefore195 = some (some (bench1998 ordinaryDay)) ∧
    (lay1999 ordinaryDay).seats = .delegated (.body .judicialCouncil) [e23] ∧
    routesOn firstOf195 = some (some (bench1999 ordinaryDay)) ∧
    routesOn lastBeforeConstitution = some (some (bench1999 ordinaryDay)) := by
  and_intros <;> rfl

/-- Until 31 December 2021 a lay judge elected to a vacancy serves what is left of the mandate,
which the question does not give. -/
theorem a_vacancy_until_2021 :
    (cell.fire firstOf82 toVacancy).1 = "lay-vacancy" ∧
    termsWith firstOf82 toVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire firstOf195 toVacancy).1 = "lay-vacancy" ∧
    termsWith firstOf195 toVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire firstOfConstitution toVacancy).1 = "lay-vacancy" ∧
    termsWith firstOfConstitution toVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire firstOf131 toVacancy).1 = "lay-vacancy" ∧
    termsWith firstOf131 toVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire lastOf82 toVacancy).1 = "lay-vacancy" ∧
    termsWith lastOf82 toVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    layTerm1998 .vacancy = .undetermined [remainder] := by
  and_intros <;> rfl

/-- A lay judge elected under the law of 1990 serves out that mandate, whose length and proposal
wait for that law. -/
theorem a_lay_judge_of_the_law_of_1990 :
    (cell.fire firstOf82 heldOver).1 = "lay-held-over" ∧
    termsWith firstOf82 heldOver =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire firstOf195 heldOver).1 = "lay-held-over" ∧
    termsWith firstOf195 heldOver =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire firstOfConstitution heldOver).1 = "lay-held-over" ∧
    termsWith firstOfConstitution heldOver =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire firstOf131 heldOver).1 = "lay-held-over" ∧
    termsWith firstOf131 heldOver =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire lastOf82 heldOver).1 = "lay-held-over" ∧
    termsWith lastOf82 heldOver =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (lay1998 heldOver).appointment.nominate = .undetermined [lawOf1990] ∧
    (militaryLay1998 heldOver).appointment.nominate = .undetermined [lawOf1990] := by
  and_intros <;> rfl

/-- The head of state proposes the court's President before and after 10 April 2019: the president
of the Consejo de Estado until the day before, and the President of the Republic since. From that
day who proposes the Vice-Presidents is left to a person. -/
theorem the_proposal_changes_on_10_april_2019 :
    (cell.standard lastBeforeConstitution).1 = "elected-by-assembly" ∧
    (cell.standard firstOfConstitution).1 = "elected-by-assembly" ∧
    president1998.appointment.nominate =
      .determined (.only [.actor .headOfState]) [l45heads, k74, l42except] ∧
    vice1998.appointment.nominate =
      .determined (.only [.actor .headOfState]) [l45heads, k74, l42except] ∧
    routesOn firstOfConstitution = some (some (bench2019 ordinaryDay)) ∧
    routesOn lastBefore131 = some (some (bench2019 ordinaryDay)) ∧
    president2019.appointment.nominate =
      .determined (.only [.actor .headOfState]) [c128, c125] ∧
    vice2019.appointment.nominate = .undetermined [viceProposer] := by
  and_intros <;> rfl

/-- The Consejo de Estado has no election of its own until 9 April 2019; from the next day it elects
every judge but the court's President between the Assembly's sessions. -/
theorem the_council_elects_from_10_april_2019 :
    (cell.fire lastBeforeConstitution betweenSessions).1 = "elected-by-assembly" ∧
    (cell.fire firstOfConstitution betweenSessions).1 = "elected-by-council" ∧
    (cell.fire lastBefore131 betweenSessions).1 = "elected-by-council" ∧
    (cell.fire firstOf131 betweenSessions).1 = "elected-by-council" ∧
    (cell.fire lastOf82 betweenSessions).1 = "elected-by-council" ∧
    stepsWith firstOfConstitution betweenSessions =
      some (some
        [some [.elect .legislature],
         some [.elect (.other "Consejo de Estado")],
         some competitionSteps1998ByCouncil,
         some jointSteps1998ByCouncil,
         some [.elect (.other "Consejo de Estado")],
         some [.elect (.other "Consejo de Estado")]]) ∧
    stepsWith firstOf131 betweenSessions =
      some (some
        [some [.elect .legislature],
         some [.elect (.other "Consejo de Estado")],
         some competitionSteps1998ByCouncil,
         some jointSteps1998ByCouncil,
         some [.elect (.other "Consejo de Estado")],
         some [.elect (.other "Consejo de Estado")]]) := by
  and_intros <;> rfl

/-- Whether the Assembly must ratify what the Consejo de Estado elects between sessions is left to a
person from 10 April 2019. The court's President, whom the Assembly elects even then, needs no other
body. -/
theorem ratification_between_sessions_is_left_to_a_person :
    confirmsWith firstOfConstitution betweenSessions =
      some (some [.determined [] [c109president], .undetermined [ratification],
        .undetermined [ratification], .undetermined [ratification],
        .undetermined [ratification], .undetermined [ratification]]) ∧
    confirmsWith lastBefore131 betweenSessions =
      confirmsWith firstOfConstitution betweenSessions ∧
    confirmsWith firstOf131 betweenSessions =
      some (some [.determined [] [c109president], .undetermined [ratificationSince2020],
        .undetermined [ratificationSince2020], .undetermined [ratificationSince2020],
        .undetermined [ratificationSince2020], .undetermined [ratificationSince2020]]) ∧
    confirmsWith day2026 betweenSessions =
      some (some [.determined [] [t79president], .undetermined [ratificationSince2020],
        .undetermined [ratificationSince2020], .undetermined [ratificationSince2020]]) ∧
    confirmsWith day2026 earlierProceedingBetweenSessions =
      confirmsWith day2026 betweenSessions := by
  and_intros <;> rfl

/-- Where the Assembly elects no other body confirms, before and after the Constitution of 2019. -/
theorem no_ratification_where_the_assembly_elects :
    confirmsWith lastBeforeConstitution ordinaryDay =
      some (some [.determined [] [l45heads], .determined [] [l45heads],
        .determined [] [l45judges], .determined [] [l45military], .determined [] [l49],
        .determined [] [l45military]]) ∧
    confirmsWith lastBeforeConstitution betweenSessions =
      confirmsWith lastBeforeConstitution ordinaryDay ∧
    confirmsWith firstOfConstitution ordinaryDay =
      some (some [.determined [] [c109president], .determined [] [c149],
        .determined [] [c149], .determined [] [c149], .determined [] [c149],
        .determined [] [c149]]) ∧
    confirmsWith day2026 ordinaryDay =
      some (some [.determined [] [t79president], .determined [] [t79judges],
        .determined [] [t79judges], .determined [] [t126]]) := by
  and_intros <;> rfl

/-- The hearing of the court's President stays when their own removal is at stake and the Assembly
acts on its own motion. From 10 April 2019 the President of the Republic may also propose it. -/
theorem how_the_president_is_removed_from_2019 :
    president2019.appointment.remove.value? = some
      [.forCause
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "Presidente del Tribunal Supremo Popular"),
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]] ∧
    president2020.appointment.remove.value? = some
      [.forCause
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "Presidente del Tribunal Supremo Popular"),
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]] := by
  and_intros <;> rfl

/-- From 16 January 2020 the Ley No. 131/2019 counts the Assembly's majority on the valid votes.
That of the Consejo de Estado is on all its members before and after, by article 123 of the
Constitution. -/
theorem the_majority_of_the_assembly_changes_on_16_january_2020 :
    (cell.standard lastBefore131).1 = "elected-by-assembly" ∧
    (cell.standard firstOf131).1 = "elected-by-assembly" ∧
    removals2019 =
      [.forCause
        [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "Presidente del Tribunal Supremo Popular"),
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
         .vote (.other "Consejo de Estado")
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "Presidente del Tribunal Supremo Popular"),
         .vote (.other "Consejo de Estado")
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]] ∧
    (judges2019 ordinaryDay).appointment.remove.value? = some removals2019 ∧
    removals2020 =
      [.forCause
        [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "Presidente del Tribunal Supremo Popular"),
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
         .vote (.other "Consejo de Estado")
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
       .forCause
        [.consultation (.other "Presidente del Tribunal Supremo Popular"),
         .vote (.other "Consejo de Estado")
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]] ∧
    (judges2020 ordinaryDay).appointment.remove.value? = some removals2020 ∧
    routesOn firstOf131 = some (some (bench2020 ordinaryDay)) ∧
    routesOn lastOf82 = some (some (bench2020 ordinaryDay)) := by
  and_intros <;> rfl

/-- On 1 January 2022 the Ley 140/2021 replaces the law of 1997: four routes in place of six, and
the court's President proposes the Vice-Presidents. -/
theorem the_law_changes_on_1_january_2022 :
    (cell.standard lastOf82).1 = "elected-by-assembly" ∧
    (cell.standard firstOf140).1 = "elected-by-assembly" ∧
    routesOn firstOf140 = some (some (bench2022 ordinaryDay)) ∧
    vice2020.appointment.nominate = .undetermined [viceProposer] ∧
    vice2022.appointment.nominate.value? =
      some (.only [.actor (.other "Presidente del Tribunal Supremo Popular")]) := by
  and_intros <;> rfl

/-- During an exceptional or disaster situation the bench is left to a person, with a gap for the
special legislation. -/
theorem an_exceptional_situation :
    (cell.fire firstOf82 exceptionalDay).1 = "exceptional-situation" ∧
    (cell.fire firstOf82 exceptionalDay).2.value?.map (·.routes) =
      some (.undetermined [situation, specialRules]) ∧
    (cell.fire firstOf195 exceptionalDay).1 = "exceptional-situation" ∧
    (cell.fire firstOf195 exceptionalDay).2.value?.map (·.routes) =
      some (.undetermined [situation, specialRules]) ∧
    (cell.fire firstOfConstitution exceptionalDay).1 = "exceptional-situation" ∧
    (cell.fire firstOfConstitution exceptionalDay).2.value?.map (·.routes) =
      some (.undetermined [situation2019, specialRules2019]) ∧
    (cell.fire firstOf131 exceptionalDay).1 = "exceptional-situation" ∧
    (cell.fire firstOf131 exceptionalDay).2.value?.map (·.routes) =
      some (.undetermined [situation2020, specialRules2019]) ∧
    (cell.fire day2026 exceptionalDay).1 = "exceptional-situation" ∧
    (cell.fire day2026 exceptionalDay).2.value?.map (·.routes) =
      some (.undetermined [situation2022, specialRules2019]) := by
  and_intros <;> rfl

/-- From 1998 a professional judge enters by the competition, then the court's Consejo de Gobierno
approves, the court's President proposes and the Assembly elects; the Sala de lo Militar has the
same steps with a joint proposal. -/
theorem the_competition_and_the_steps_after_it :
    competitionSteps1998 =
      [.examination .judicialCouncil, .decision .judicialCouncil,
       .initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
       .elect .legislature] ∧
    jointSteps1998 =
      [.examination .judicialCouncil, .decision .judicialCouncil, jointMoves, .elect .legislature] ∧
    competitionSteps2022 =
      [.examination .judicialCouncil, courtVote,
       .initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
       .elect .legislature] := by
  and_intros <;> rfl

/-- In every version a professional judge can be chosen without the competition, which has a branch
of its own. -/
theorem a_judge_without_the_competition :
    (cell.fire firstOf82 withoutCompetition).1 = "without-competition" ∧
    (cell.fire firstOf195 withoutCompetition).1 = "without-competition" ∧
    (cell.fire firstOfConstitution withoutCompetition).1 = "without-competition" ∧
    (cell.fire firstOf131 withoutCompetition).1 = "without-competition" ∧
    (cell.fire lastOf82 withoutCompetition).1 = "without-competition" ∧
    (cell.fire day2026 withoutCompetition).1 = "without-competition" ∧
    (cell.fire firstOf82 ordinaryDay).1 = "elected-by-assembly" ∧
    (cell.fire firstOf195 ordinaryDay).1 = "elected-by-assembly" ∧
    (cell.fire firstOfConstitution ordinaryDay).1 = "elected-by-assembly" ∧
    (cell.fire firstOf131 ordinaryDay).1 = "elected-by-assembly" ∧
    (cell.fire lastOf82 ordinaryDay).1 = "elected-by-assembly" ∧
    (cell.fire day2026 ordinaryDay).1 = "elected-by-assembly" := by
  and_intros <;> rfl

/-- Without the competition only the court's President proposes, or for the Sala de lo Militar that
President and the Minister together. -/
theorem who_proposes_without_the_competition :
    (judges1998 withoutCompetition).appointment.nominate.value? =
      some (.only [.actor (.other "Presidente del Tribunal Supremo Popular")]) ∧
    (judges1998 withoutCompetition).appointment.appoint.value? =
      some [.decision .judicialCouncil, .elect .legislature] ∧
    (military1998 withoutCompetition).appointment.nominate.value? = some jointly ∧
    (judges2022 withoutCompetition).appointment.nominate.value? =
      some (.only [.actor (.other "Presidente del Tribunal Supremo Popular")]) ∧
    (judges2022 withoutCompetition).appointment.appoint.value? =
      some [courtVote, .elect .legislature] ∧
    stepsWith day2026 withoutCompetition =
      some (some
        [some [.elect .legislature],
         some [.vote .judicialCouncil
              [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
              [{ share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }],
            .elect .legislature],
         some [.vote .judicialCouncil
              [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
              [{ share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }],
            .elect .legislature],
         some [.elect .legislature]]) := by
  and_intros <;> rfl

/-- Between sessions the Consejo de Estado elects such a judge too, in the branch of that council.
-/
theorem without_the_competition_between_sessions :
    (cell.fire firstOfConstitution directBetweenSessions).1 = "elected-by-council" ∧
    (cell.fire day2026 directBetweenSessions).1 = "elected-by-council" ∧
    stepsWith firstOfConstitution directBetweenSessions =
      some (some
        [some [.elect .legislature],
         some [.elect (.other "Consejo de Estado")],
         some [.decision .judicialCouncil, .elect (.other "Consejo de Estado")],
         some [.decision .judicialCouncil, .elect (.other "Consejo de Estado")],
         some [.elect (.other "Consejo de Estado")],
         some [.elect (.other "Consejo de Estado")]]) ∧
    stepsWith day2026 directBetweenSessions =
      some (some
        [some [.elect .legislature],
         some [.vote .judicialCouncil
              [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
              [{ share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }],
            .elect (.other "Consejo de Estado")],
         some [.vote .judicialCouncil
              [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
              [{ share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }],
            .elect (.other "Consejo de Estado")],
         some [.elect (.other "Consejo de Estado")]]) := by
  and_intros <;> rfl

/-- Until 31 December 2021 whether a judge of a lower court sits the competition to be elected to
this one is left to a person, and with it who may put the name forward and by what steps. The other
routes stay as they are. -/
theorem a_judge_of_a_lower_court_until_2021 :
    (cell.fire firstOf82 fromLowerCourt).1 = "sitting-judge" ∧
    routesWith firstOf82 fromLowerCourt = some (some (bench1998 fromLowerCourt)) ∧
    (judges1998 fromLowerCourt).appointment.nominate = .undetermined [sittingJudge] ∧
    (judges1998 fromLowerCourt).appointment.appoint = .undetermined [sittingJudge] ∧
    (military1998 fromLowerCourt).appointment.nominate = .undetermined [sittingJudge] ∧
    (military1998 fromLowerCourt).appointment.appoint = .undetermined [sittingJudge] ∧
    stepsWith firstOf82 fromLowerCourt =
      some (some
        [some [.elect .legislature], some [.elect .legislature], none, none,
         some [.elect .legislature], some [.elect .legislature]]) ∧
    (cell.fire firstOf195 fromLowerCourt).1 = "sitting-judge" ∧
    stepsWith firstOf195 fromLowerCourt = stepsWith firstOf82 fromLowerCourt ∧
    (cell.fire firstOfConstitution fromLowerCourt).1 = "sitting-judge" ∧
    stepsWith firstOfConstitution fromLowerCourt = stepsWith firstOf82 fromLowerCourt ∧
    (cell.fire firstOf131 fromLowerCourt).1 = "sitting-judge" ∧
    stepsWith firstOf131 fromLowerCourt = stepsWith firstOf82 fromLowerCourt ∧
    (cell.fire lastOf82 fromLowerCourt).1 = "sitting-judge" ∧
    (judges2020 fromLowerCourt).appointment.nominate = .undetermined [sittingJudge] ∧
    (military2020 fromLowerCourt).appointment.nominate = .undetermined [sittingJudge] := by
  and_intros <;> rfl

/-- Between sessions the same point is open in the branch of the Consejo de Estado; an exceptional
situation goes before it; and it does not hide the term of a lay judge elected to a vacancy. -/
theorem a_judge_of_a_lower_court_beside_the_other_facts :
    (cell.fire lastBeforeConstitution fromLowerCourtBetweenSessions).1 = "sitting-judge" ∧
    (cell.fire firstOfConstitution fromLowerCourtBetweenSessions).1 = "elected-by-council" ∧
    stepsWith firstOfConstitution fromLowerCourtBetweenSessions =
      some (some
        [some [.elect .legislature], some [.elect (.other "Consejo de Estado")], none, none,
         some [.elect (.other "Consejo de Estado")],
         some [.elect (.other "Consejo de Estado")]]) ∧
    (cell.fire lastOf82 fromLowerCourtBetweenSessions).1 = "elected-by-council" ∧
    stepsWith lastOf82 fromLowerCourtBetweenSessions =
      stepsWith firstOfConstitution fromLowerCourtBetweenSessions ∧
    (cell.fire firstOf82 fromLowerCourtExceptional).1 = "exceptional-situation" ∧
    (cell.fire firstOf82 fromLowerCourtAndVacancy).1 = "sitting-judge" ∧
    termsWith firstOf82 fromLowerCourtAndVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) := by
  and_intros <;> rfl

/-- From 1 January 2022 the promotion of a judge to this court starts from the competition too, so
the general answer holds, and so does that on a lay judge held over. -/
theorem a_judge_of_a_lower_court_since_2022 :
    (cell.fire firstOf140 fromLowerCourt).1 = "elected-by-assembly" ∧
    stepsWith firstOf140 fromLowerCourt = stepsWith firstOf140 ordinaryDay ∧
    (judges2022 fromLowerCourt).appointment.nominate.value? = some .application ∧
    (cell.fire day2026 fromLowerCourtBetweenSessions).1 = "elected-by-council" ∧
    stepsWith day2026 fromLowerCourtBetweenSessions = stepsWith day2026 betweenSessions ∧
    (cell.fire firstOf140 fromLowerCourtAndHeldOver).1 = "lay-held-over" ∧
    termsWith firstOf140 fromLowerCourtAndHeldOver =
      some (some [some {}, some {}, some {}, none]) := by
  and_intros <;> rfl

/-- In a disciplinary proceeding begun before 1 January 2022 no demotion is open, and the ways to
revoke a magistrate are those of the Ley 140, the one for a loss of capacity among them. -/
theorem a_proceeding_begun_before_2022 :
    (cell.fire firstOf140 earlierProceeding).1 = "earlier-proceeding" ∧
    (cell.fire firstOf140 ordinaryDay).1 = "elected-by-assembly" ∧
    routesWith firstOf140 earlierProceeding =
      some (some (benchProceeding earlierProceeding)) ∧
    (judgesProceeding ordinaryDay).appointment.remove.value? = some viceRemovals2022 ∧
    (judges2022 ordinaryDay).appointment.remove.value? = some judgeRemovals2022 := by
  and_intros <;> rfl

/-- Between sessions the same branch answers, with the Consejo de Estado as elector; an exceptional
situation goes before it; and until 31 December 2021 the fact changes nothing. -/
theorem the_earlier_proceeding_beside_the_other_facts :
    (cell.fire firstOf140 earlierProceedingBetweenSessions).1 = "earlier-proceeding" ∧
    routesWith firstOf140 earlierProceedingBetweenSessions =
      some (some (benchProceedingByCouncil earlierProceedingBetweenSessions)) ∧
    (cell.fire firstOf140 earlierProceedingExceptional).1 = "exceptional-situation" ∧
    (cell.fire lastOf82 earlierProceeding).1 = "elected-by-assembly" := by
  and_intros <;> rfl

/-- The cell says nothing before 1 January 1998. -/
theorem before_the_first_day :
    (cell.standard { year := 1997, month := 12, day := 31 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1997, month := 12, day := 31 }).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovJudiciaryApexCourt
