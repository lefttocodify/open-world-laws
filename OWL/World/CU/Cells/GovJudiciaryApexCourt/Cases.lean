import OWL.World.CU.Cells.GovJudiciaryApexCourt.Encoding

/-!
# Cuba's apex court: cases

Each case is a theorem that the kernel checks. The routes come in this order: the court's President,
the Vice-Presidents, the chamber presidents and other professional judges, the Sala de lo Militar's
professional judges, the lay judges, and the Sala de lo Militar's lay judges. From 1 January 2022
the law has no rule of its own for the Sala de lo Militar, and four routes are left. From 19 January
2022 the presidents of chamber and section have a route of their own after the Vice-Presidents'.
-/

namespace OWL.World.CU.Cells.GovJudiciaryApexCourt

open OWL OWL.Topics.Gov.Judiciary.ApexCourt.V1

/-- The first day of the Ley No. 82/1997. -/
def firstOf82 : Date := { year := 1998, month := 1, day := 1 }

/-- The day before the Reglamento of the Ley No. 82/1997 was published. -/
def lastWithoutRegulation : Date := { year := 1998, month := 2, day := 1 }

/-- The first day of the Reglamento of the Ley No. 82/1997. -/
def firstOfRegulation : Date := { year := 1998, month := 2, day := 2 }

/-- The day before the Decreto-Ley No. 195/1999 came into force. -/
def lastBefore195 : Date := { year := 1999, month := 12, day := 24 }

/-- The first day of the Decreto-Ley No. 195/1999. -/
def firstOf195 : Date := { year := 1999, month := 12, day := 25 }

/-- The day before the Decreto-Ley No. 215/2000 came into force. -/
def lastBefore215 : Date := { year := 2000, month := 12, day := 26 }

/-- The first day of the Decreto-Ley No. 215/2000. -/
def firstOf215 : Date := { year := 2000, month := 12, day := 27 }

/-- The day before the Ley No. 97/2002 came into force. -/
def lastBeforeMilitaryLaw : Date := { year := 2003, month := 5, day := 8 }

/-- The first day of the Ley No. 97/2002. -/
def firstOfMilitaryLaw : Date := { year := 2003, month := 5, day := 9 }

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

/-- The day before the Reglamento of the Ley 140/2021. -/
def lastBeforeRules : Date := { year := 2022, month := 1, day := 18 }

/-- The first day of the Reglamento of the Ley 140/2021. -/
def firstOfRules : Date := { year := 2022, month := 1, day := 19 }

/-- The day before the Ley No. 146/2021, on the military courts. -/
def lastBefore146 : Date := { year := 2022, month := 1, day := 31 }

/-- The first day of the Ley No. 146/2021. -/
def firstOf146 : Date := { year := 2022, month := 2, day := 1 }

/-- The day before the regulation of the Ley No. 146. -/
def lastBefore426 : Date := { year := 2022, month := 6, day := 12 }

/-- The first day of the regulation of the Ley No. 146. -/
def firstOf426 : Date := { year := 2022, month := 6, day := 13 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- The examining board holds the competition. -/
def examined : Step := .examination (.other "tribunal examinador")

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

/-- The same, where that judge had been elected to a vacancy. -/
def heldOverFromVacancy : Local :=
  { elector := .assembly, lay := .heldOverVacancy, entry := .competition, began := .current }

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

/-- A revocation begun before 1 January 2022. -/
def earlierCase : Local :=
  { elector := .assembly, lay := .ordinary, entry := .competition, began := .revocation }

/-- The same, with the Consejo de Estado as elector. -/
def earlierCaseBetweenSessions : Local :=
  { elector := .council, lay := .ordinary, entry := .competition, began := .revocation }

/-- The same, in an exceptional situation. -/
def earlierCaseExceptional : Local :=
  { elector := .exceptional, lay := .ordinary, entry := .competition, began := .revocation }

/-- A revocation begun before 1 January 2022 against a judge of the Sala de lo Militar. -/
def earlierMilitaryCase : Local :=
  { elector := .assembly, lay := .ordinary, entry := .competition, began := .military }

/-- The same, with the Consejo de Estado as elector. -/
def earlierMilitaryCaseBetweenSessions : Local :=
  { elector := .council, lay := .ordinary, entry := .competition, began := .military }

/-- A disciplinary proceeding begun in January 2022 against a judge of the Sala de lo Militar. -/
def januaryProceeding : Local :=
  { elector := .assembly, lay := .ordinary, entry := .competition, began := .januaryProceeding }

/-- A revocation begun in January 2022 against such a judge, or the Vice-President who heads the
military courts. -/
def januaryCase : Local :=
  { elector := .assembly, lay := .ordinary, entry := .competition, began := .januaryRevocation }

/-- The same, with the Consejo de Estado as elector. -/
def januaryCaseBetweenSessions : Local :=
  { elector := .council, lay := .ordinary, entry := .competition, began := .januaryRevocation }

/-- The Minister of the armed forces is heard before the proposal. -/
def minister : Step := .consultation .minister

/-- The ways to remove a judge that each route gives, open points included. -/
def removesWith : Date → Local → Option (Option (List (Outcome (List Removal)))) :=
  fun d l =>
    (routesWith d l).map (fun o => o.map (fun rs => rs.map (fun r => r.appointment.remove)))

/-- Five years, with no limit on serving again. -/
def fiveYears : Option Tenure := some { term := some { count := 5, unit := .year } }

/-- A simple majority of the votes cast in the court's Consejo de Gobierno, with all its members. -/
def approved : Step :=
  .vote .judicialCouncil
    [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
    [{ share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }]

/-- The Comisión de Cuadros of the court evaluates or is heard. -/
def evaluated : Step := .consultation (.other "Comisión de Cuadros del Tribunal Supremo Popular")

/-- The court's President proposes or asks. -/
def asked : Step := .initiative [.actor (.other "Presidente del Tribunal Supremo Popular")]

/-- The court's President is heard. -/
def heard : Step := .consultation (.other "Presidente del Tribunal Supremo Popular")

/-- The union is heard. -/
def union : Step := .consultation (.other "organización sindical")

/-- The Assembly votes, by more than half of the valid votes. -/
def assembly : Step :=
  .vote .legislature
    [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
    [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]

/-- The Consejo de Estado votes, by more than half of its members. -/
def council : Step :=
  .vote (.other "Consejo de Estado")
    [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]

/-- From 1 to 18 January 2022 the President of the Republic proposes the court's President, the
court's President the Vice-Presidents, and the national commission the lay judges; any jurist who
qualifies may sit the competition for the other magistrates. -/
theorem who_proposes_before_the_regulation :
    (cell.standard lastBeforeRules).1 = "elected-by-assembly" ∧
    moversOn lastBeforeRules =
      some (some
        [some (.only [.actor .headOfState]),
         some (.only [.actor (.other "Presidente del Tribunal Supremo Popular")]),
         some .application,
         some (.only [.actor (.other "Comisión Nacional de Candidatura")])]) := by
  and_intros <;> rfl

/-- From 1 to 18 January 2022 the Assembly elects every judge, and the court's Consejo de Gobierno
first approves the proposals for all the magistrates but the President. -/
theorem the_assembly_elects_before_the_regulation :
    stepsWith lastBeforeRules ordinaryDay =
      some (some
        [some [.elect .legislature],
         some [.vote .judicialCouncil
              [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
              [{ share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }],
            .elect .legislature],
         some competitionSteps2022,
         some [.elect .legislature]]) := by
  and_intros <;> rfl

/-- From 1 to 18 January 2022 the court's President and the other magistrates have no term, and the
lay judges serve five years. -/
theorem the_terms_before_the_regulation :
    termsWith lastBeforeRules ordinaryDay = some (some [some {}, some {}, some {}, fiveYears]) := by
  and_intros <;> rfl

/-- From 1 to 18 January 2022 the law fixes one President, and leaves the number of all the other
judges to the court's Consejo de Gobierno. -/
theorem the_seats_before_the_regulation :
    seatsOn lastBeforeRules = some (some [some (.exactly 1), none, none, none]) ∧
    (routesOn lastBeforeRules).map (fun o => o.map (fun rs => rs.map (fun r => r.seats))) =
      some (some
        [.determined (.exactly 1) [t27],
         .delegated (.body .judicialCouncil) [t29posts, t27],
         .delegated (.body .judicialCouncil) [t35, t29posts],
         .delegated (.body .judicialCouncil) [t35, t29posts]]) := by
  and_intros <;> rfl

/-- From 1 to 18 January 2022 the removal of the court's President is left to a person, whoever
elects the other judges. It is the one point that the standard answer leaves open. -/
theorem how_the_president_is_removed_before_the_regulation :
    (president2022 ordinaryDay).appointment.remove = .undetermined [chiefRemoval] ∧
    (president2022 betweenSessions).appointment.remove = .undetermined [chiefRemoval] ∧
    (president2022 earlierProceeding).appointment.remove = .undetermined [chiefRemoval] ∧
    routesOn lastBeforeRules = some (some (bench2022 ordinaryDay)) ∧
    humanPoints (cell.standard lastBeforeRules).2 = [chiefRemoval] ∧
    isPartial (cell.standard lastBeforeRules).2 = false := by
  and_intros <;> rfl

/-- From 1 to 18 January 2022 the Assembly or, between its sessions, the Consejo de Estado removes a
lay judge. -/
theorem how_a_lay_judge_is_removed_before_the_regulation :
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

/-- From 1 to 18 January 2022 a chamber president or another magistrate can be revoked in the six
ways open for a Vice-President, or moved down for good by the court's Consejo de Gobierno. -/
theorem how_a_magistrate_is_removed_before_the_regulation :
    (vice2022 ordinaryDay).appointment.remove.value? = some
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

/-- From 1 to 18 January 2022, between the Assembly's sessions, the Consejo de Estado elects every
judge but the court's President. -/
theorem the_council_elects_between_sessions_before_the_regulation :
    (cell.fire lastBeforeRules betweenSessions).1 = "elected-by-council" ∧
    stepsWith lastBeforeRules betweenSessions =
      some (some
        [some [.elect .legislature],
         some [.vote .judicialCouncil
              [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
              [{ share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }],
            .elect (.other "Consejo de Estado")],
         some competitionSteps2022ByCouncil,
         some [.elect (.other "Consejo de Estado")]]) ∧
    termsWith lastBeforeRules betweenSessions =
      some (some [some {}, some {}, some {}, fiveYears]) := by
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

/-- From 1 to 18 January 2022 a lay judge elected to a vacancy serves five years like any other. -/
theorem a_vacancy_since_2022 :
    (cell.fire lastBeforeRules toVacancy).1 = "elected-by-assembly" ∧
    termsWith lastBeforeRules toVacancy = some (some [some {}, some {}, some {}, fiveYears]) := by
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

/-- On its first day the Ley No. 82 has the Assembly elect every judge. For the professional
judges who sit the competition, who holds it is left to a person. -/
theorem who_elected_on_the_first_day :
    stepsWith firstOf82 ordinaryDay =
      some (some
        [some [.elect .legislature],
         some [.elect .legislature],
         none,
         none,
         some [.elect .legislature],
         some [.elect .legislature]]) ∧
    (judges1998 ordinaryDay).appointment.appoint = .undetermined [regulationOf1990] ∧
    (military1998 ordinaryDay).appointment.appoint = .undetermined [regulationOf1990] ∧
    stepsWith lastWithoutRegulation ordinaryDay = stepsWith firstOf82 ordinaryDay ∧
    termsWith firstOf82 ordinaryDay =
      some (some [some {}, some {}, some {}, some {}, fiveYears, fiveYears]) := by
  and_intros <;> rfl

/-- Until 9 April 2019 whether the Consejo de Estado revokes a judge between the Assembly's sessions
is left to a person, for every judge and whoever elected them. For the Sala de lo Militar so is the
part of the Minister and, until 8 May 2003, whether a cause is needed. -/
theorem who_revoked_until_2019_is_left_to_a_person :
    removesWith firstOf82 ordinaryDay =
      some (some
        [.undetermined [councilRevokes], .undetermined [councilRevokes],
         .undetermined [councilRevokes],
         .undetermined [militaryRemoval, militaryCause, councilRevokes],
         .undetermined [councilRevokes],
         .undetermined [militaryRemoval, militaryCause, councilRevokes]]) ∧
    removesWith lastBeforeConstitution ordinaryDay =
      some (some
        [.undetermined [councilRevokes], .undetermined [councilRevokes],
         .undetermined [councilRevokes],
         .undetermined [militaryRemoval2003, militaryRules, councilRevokes],
         .undetermined [councilRevokes],
         .undetermined [militaryRemoval2003, militaryRules, councilRevokes]]) ∧
    removesWith lastBeforeConstitution betweenSessions =
      removesWith lastBeforeConstitution ordinaryDay := by
  and_intros <;> rfl

/-- Until 24 December 1999 the number of lay judges is left to a person; from the next day the
Decreto-Ley No. 195 gives it to the court's Consejo de Gobierno. From 9 May 2003 the general
staff of the armed forces sets the number of judges of the Sala de lo Militar, by the Ley No.
97/2002. -/
theorem the_number_of_lay_judges_changes_hands_on_25_december_1999 :
    (cell.standard lastBefore195).1 = "elected-by-assembly" ∧
    (cell.standard firstOf195).1 = "elected-by-assembly" ∧
    (lay1998 ordinaryDay).seats = .undetermined [layNumber] ∧
    routesOn lastBefore195 = some (some (benchRegulated ordinaryDay)) ∧
    (lay1999 ordinaryDay).seats = .delegated (.body .judicialCouncil) [e23] ∧
    routesOn firstOf195 = some (some (bench1999 ordinaryDay)) ∧
    routesOn lastBefore215 = some (some (bench1999 ordinaryDay)) ∧
    routesOn lastBeforeMilitaryLaw = some (some (bench2000 ordinaryDay)) ∧
    (cell.standard firstOfMilitaryLaw).1 = "elected-by-assembly" ∧
    routesOn firstOfMilitaryLaw = some (some (bench2003 ordinaryDay)) ∧
    (military2003 ordinaryDay).seats =
      .delegated
        (.body (.other "Estado Mayor General de las Fuerzas Armadas Revolucionarias"))
        [m12] ∧
(militaryLay2003 ordinaryDay).seats =
      .delegated
        (.body (.other "Estado Mayor General de las Fuerzas Armadas Revolucionarias"))
        [m12] ∧
    (military2003 ordinaryDay).appointment.remove =
      .undetermined [militaryRemoval2003, militaryRules, councilRevokes] ∧
    seatsOn firstOfMilitaryLaw = some (some [some (.exactly 1), none, none, none, none, none]) ∧
    (cell.fire firstOfMilitaryLaw withoutCompetition).1 = "without-competition" ∧
    (cell.fire firstOfMilitaryLaw toVacancy).1 = "lay-vacancy" ∧
    (cell.fire firstOfMilitaryLaw heldOver).1 = "lay-held-over" ∧
    (cell.fire firstOfMilitaryLaw exceptionalDay).1 = "exceptional-situation" ∧
    stepsWith firstOfMilitaryLaw fromLowerCourt = stepsWith firstOfMilitaryLaw ordinaryDay ∧
    routesOn lastBeforeConstitution = some (some (bench2003 ordinaryDay)) := by
  and_intros <;> rfl

/-- From 27 December 2000 to 8 May 2003 one Vice-President heads the military courts, on a route of
its own. The proposal is that of the Ley No. 82, and the Minister's part in the election is left to
a person. No such office stood the day before, and from 9 May 2003 the Ley No. 97 has it elected as
the other Vice-Presidents. -/
theorem the_vice_president_of_the_military_courts_from_2000_to_2003 :
    (cell.standard lastBefore215).1 = "elected-by-assembly" ∧
    (cell.standard firstOf215).1 = "elected-by-assembly" ∧
    routesOn firstOf215 = some (some (bench2000 ordinaryDay)) ∧
    seatsOn lastBefore215 = some (some [some (.exactly 1), none, none, none, none, none]) ∧
    seatsOn firstOf215 =
      some (some [some (.exactly 1), none, some (.exactly 1), none, none, none, none]) ∧
    moversOn firstOf215 =
      some (some
        [some (.only [.actor .headOfState]), some (.only [.actor .headOfState]),
         some (.only [.actor .headOfState]), some .application, some .application,
         some commission, some jointly]) ∧
    (militaryVice2000 ordinaryDay).appointment.appoint = .undetermined [militaryViceElection] ∧
    (militaryVice2000 betweenSessions).appointment.appoint =
      .undetermined [militaryViceElection, councilElects] ∧
    (militaryVice2000 betweenSessions).appointment.confirm = .undetermined [councilReports] ∧
    stepsWith firstOf215 ordinaryDay =
      some (some
        [some [.elect .legislature], some [.elect .legislature], none,
         some competitionStepsRegulated, some jointStepsRegulated,
         some [.elect .legislature], some [.elect .legislature]]) ∧
    termsWith firstOf215 ordinaryDay =
      some (some [some {}, some {}, some {}, some {}, some {}, fiveYears, fiveYears]) ∧
    seatsOn firstOfMilitaryLaw = seatsOn lastBefore215 := by
  and_intros <;> rfl

/-- On those days too the branches of the other facts answer, and a judge of the Sala de lo Militar
is removed as before. -/
theorem the_other_facts_from_2000_to_2003 :
    (cell.fire firstOf215 betweenSessions).1 = "elected-by-council" ∧
    (cell.fire firstOf215 withoutCompetition).1 = "without-competition" ∧
    (cell.fire firstOf215 toVacancy).1 = "lay-vacancy" ∧
    (cell.fire firstOf215 heldOver).1 = "lay-held-over" ∧
    (cell.fire firstOf215 exceptionalDay).1 = "exceptional-situation" ∧
    (cell.fire lastBefore215 betweenSessions).1 = "elected-by-council" ∧
    (cell.fire lastBefore215 withoutCompetition).1 = "without-competition" ∧
    (cell.fire lastBefore215 toVacancy).1 = "lay-vacancy" ∧
    (cell.fire lastBefore215 heldOver).1 = "lay-held-over" ∧
    routesWith firstOf215 withoutCompetition = some (some (bench2000 withoutCompetition)) ∧
    routesWith firstOf215 toVacancy = some (some (bench2000 toVacancy)) ∧
    routesWith firstOf215 heldOver = some (some (bench2000 heldOver)) ∧
    routesWith firstOf215 betweenSessions = some (some (bench2000 betweenSessions)) ∧
    removesWith lastBeforeMilitaryLaw ordinaryDay =
      some (some
        [.undetermined [councilRevokes], .undetermined [councilRevokes],
         .undetermined [councilRevokes], .undetermined [councilRevokes],
         .undetermined [militaryRemoval, militaryCause, councilRevokes],
         .undetermined [councilRevokes],
         .undetermined [militaryRemoval, militaryCause, councilRevokes]]) := by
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

/-- A lay judge elected under the law of 1990 serves out a mandate of five years. The Minister of
Justice proposed them, and for the Sala de lo Militar that Minister and the Minister of the armed
forces together. -/
theorem a_lay_judge_of_the_law_of_1990 :
    (cell.fire firstOf82 heldOver).1 = "lay-held-over" ∧
    termsWith firstOf82 heldOver =
      some (some [some {}, some {}, some {}, some {}, fiveYears, fiveYears]) ∧
    (cell.fire firstOfRegulation heldOver).1 = "lay-held-over" ∧
    termsWith firstOfRegulation heldOver =
      some (some [some {}, some {}, some {}, some {}, fiveYears, fiveYears]) ∧
    (cell.fire firstOf195 heldOver).1 = "lay-held-over" ∧
    termsWith firstOf195 heldOver =
      some (some [some {}, some {}, some {}, some {}, fiveYears, fiveYears]) ∧
    (cell.fire firstOfMilitaryLaw heldOver).1 = "lay-held-over" ∧
    termsWith firstOfMilitaryLaw heldOver =
      some (some [some {}, some {}, some {}, some {}, fiveYears, fiveYears]) ∧
    (cell.fire firstOfConstitution heldOver).1 = "lay-held-over" ∧
    termsWith firstOfConstitution heldOver =
      some (some [some {}, some {}, some {}, some {}, fiveYears, fiveYears]) ∧
    (cell.fire firstOf131 heldOver).1 = "lay-held-over" ∧
    termsWith firstOf131 heldOver =
      some (some [some {}, some {}, some {}, some {}, fiveYears, fiveYears]) ∧
    (cell.fire lastOf82 heldOver).1 = "lay-held-over" ∧
    termsWith lastOf82 heldOver =
      some (some [some {}, some {}, some {}, some {}, fiveYears, fiveYears]) ∧
    (lay1998 heldOver).appointment.nominate =
      .determined (.only [.actor .minister]) [s44lay] ∧
    (militaryLay1998 heldOver).appointment.nominate = .determined ministersJointly [s44military] ∧
    (lay2020 heldOver).appointment.nominate = (lay1998 heldOver).appointment.nominate := by
  and_intros <;> rfl

/-- A lay judge whom the law of 1990 had elected to a vacancy serves what was left of the mandate, a
fact that the question does not give. -/
theorem a_lay_judge_of_the_law_of_1990_from_a_vacancy :
    (cell.fire firstOf82 heldOverFromVacancy).1 = "lay-held-over" ∧
    termsWith firstOf82 heldOverFromVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire firstOfRegulation heldOverFromVacancy).1 = "lay-held-over" ∧
    termsWith firstOfRegulation heldOverFromVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire firstOf195 heldOverFromVacancy).1 = "lay-held-over" ∧
    termsWith firstOf195 heldOverFromVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire firstOfMilitaryLaw heldOverFromVacancy).1 = "lay-held-over" ∧
    termsWith firstOfMilitaryLaw heldOverFromVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire firstOfConstitution heldOverFromVacancy).1 = "lay-held-over" ∧
    termsWith firstOfConstitution heldOverFromVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire firstOf131 heldOverFromVacancy).1 = "lay-held-over" ∧
    termsWith firstOf131 heldOverFromVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    (cell.fire lastOf82 heldOverFromVacancy).1 = "lay-held-over" ∧
    termsWith lastOf82 heldOverFromVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) ∧
    layTerm1998 .heldOverVacancy = .undetermined [remainderOf1990] ∧
    (lay1998 heldOverFromVacancy).appointment.nominate =
      (lay1998 heldOver).appointment.nominate ∧
    (cell.fire firstOf140 heldOverFromVacancy).1 = "lay-held-over" ∧
    termsWith firstOf140 heldOverFromVacancy = termsWith firstOf140 heldOver ∧
    (cell.fire day2026 heldOverFromVacancy).1 = "lay-held-over" ∧
    termsWith day2026 heldOverFromVacancy = termsWith day2026 heldOver := by
  and_intros <;> rfl

/-- The Assembly had elected those lay judges, so between sessions from 10 April 2019 the Consejo de
Estado elects the others and not them, and there is nothing to ratify. -/
theorem a_lay_judge_of_the_law_of_1990_between_sessions :
    (cell.fire firstOfConstitution heldOverBetweenSessions).1 = "elected-by-council" ∧
    (layByCouncil2019 heldOverBetweenSessions).appointment.appoint =
      .determined [.elect .legislature] [s44lay] ∧
    (layByCouncil2019 heldOverBetweenSessions).appointment.confirm = .determined [] [s44lay] ∧
    (militaryLayByCouncil2020 heldOverBetweenSessions).appointment.appoint =
      .determined [.elect .legislature] [s44military] ∧
    (militaryLayByCouncil2020 heldOverBetweenSessions).appointment.confirm =
      .determined [] [s44military] ∧
    (layByCouncil2020 heldOverBetweenSessions).appointment =
      (lay2020 heldOver).appointment := by
  and_intros <;> rfl

/-- The head of state proposes the court's President before and after 10 April 2019: the president
of the Consejo de Estado until the day before, and the President of the Republic since. From that
day who proposes the Vice-Presidents is left to a person. -/
theorem the_proposal_changes_on_10_april_2019 :
    (cell.standard lastBeforeConstitution).1 = "elected-by-assembly" ∧
    (cell.standard firstOfConstitution).1 = "elected-by-assembly" ∧
    (president1998 ordinaryDay).appointment.nominate =
      .determined (.only [.actor .headOfState]) [l45heads, k74, l42except] ∧
    (vice1998 ordinaryDay).appointment.nominate =
      .determined (.only [.actor .headOfState]) [l45heads, k74, l42except] ∧
    routesOn firstOfConstitution = some (some (bench2019 ordinaryDay)) ∧
    routesOn lastBefore131 = some (some (bench2019 ordinaryDay)) ∧
    president2019.appointment.nominate =
      .determined (.only [.actor .headOfState]) [c128, c125] ∧
    vice2019.appointment.nominate = .undetermined [viceProposer] := by
  and_intros <;> rfl

/-- Until 9 April 2019 whether the Consejo de Estado elects a judge between the Assembly's sessions
is left to a person, and so is whether the Assembly had to approve that election. Who proposes does
not turn on it, and the Assembly had elected the lay judges of the law of 1990. -/
theorem whether_the_council_elected_until_2019 :
    (cell.fire firstOf82 betweenSessions).1 = "elected-by-council" ∧
    (cell.fire lastWithoutRegulation betweenSessions).1 = "elected-by-council" ∧
    (cell.fire firstOfRegulation betweenSessions).1 = "elected-by-council" ∧
    (cell.fire firstOf195 betweenSessions).1 = "elected-by-council" ∧
    (cell.fire firstOfMilitaryLaw betweenSessions).1 = "elected-by-council" ∧
    (cell.fire lastBeforeConstitution betweenSessions).1 = "elected-by-council" ∧
    (cell.fire lastBeforeConstitution directBetweenSessions).1 = "elected-by-council" ∧
    stepsWith firstOf82 betweenSessions = some (some [none, none, none, none, none, none]) ∧
    stepsWith lastBeforeConstitution betweenSessions =
      some (some [none, none, none, none, none, none]) ∧
    (president1998 betweenSessions).appointment.appoint = .undetermined [councilElects] ∧
    (vice1998 betweenSessions).appointment.appoint = .undetermined [councilElects] ∧
    (vice1998 betweenSessions).appointment.nominate =
      .determined (.only [.actor .headOfState]) [l45heads, k74, l42except] ∧
    (vice1998 betweenSessions).appointment.confirm = .undetermined [councilReports] ∧
    (judges1998 betweenSessions).appointment.appoint =
      .undetermined [regulationOf1990, councilElects] ∧
    (judges1998 directBetweenSessions).appointment.appoint = .undetermined [councilElects] ∧
    (military1998 fromLowerCourtBetweenSessions).appointment.appoint =
      .undetermined [sittingJudge, regulationOf1990, councilElects] ∧
    (judgesRegulated betweenSessions).appointment.appoint = .undetermined [councilElects] ∧
    (military2003 betweenSessions).appointment.appoint = .undetermined [councilElects] ∧
    (lay1999 betweenSessions).appointment.appoint = .undetermined [councilElects] ∧
    (militaryLay2003 betweenSessions).appointment.appoint = .undetermined [councilElects] ∧
    (lay1999 heldOverBetweenSessions).appointment.appoint =
      .determined [.elect .legislature] [s44lay] ∧
    (lay1999 heldOverBetweenSessions).appointment.confirm = .determined [] [s44lay] ∧
    confirmsWith firstOf82 betweenSessions =
      some (some [.undetermined [councilReports], .undetermined [councilReports],
        .undetermined [councilReports], .undetermined [councilReports],
        .undetermined [councilReports], .undetermined [councilReports]]) ∧
    confirmsWith lastBeforeConstitution betweenSessions =
      confirmsWith firstOf82 betweenSessions ∧
    termsWith lastBeforeConstitution betweenSessions =
      some (some [some {}, some {}, some {}, some {}, fiveYears, fiveYears]) := by
  and_intros <;> rfl

/-- From 10 April 2019 the Consejo de Estado elects every judge but the court's President between
the Assembly's sessions. -/
theorem the_council_elects_from_10_april_2019 :
    (cell.fire firstOfConstitution betweenSessions).1 = "elected-by-council" ∧
    (cell.fire lastBefore131 betweenSessions).1 = "elected-by-council" ∧
    (cell.fire firstOf131 betweenSessions).1 = "elected-by-council" ∧
    (cell.fire lastOf82 betweenSessions).1 = "elected-by-council" ∧
    stepsWith firstOfConstitution betweenSessions =
      some (some
        [some [.elect .legislature],
         some [.elect (.other "Consejo de Estado")],
         some competitionStepsRegulatedByCouncil,
         some jointStepsRegulatedByCouncil,
         some [.elect (.other "Consejo de Estado")],
         some [.elect (.other "Consejo de Estado")]]) ∧
    stepsWith firstOf131 betweenSessions =
      some (some
        [some [.elect .legislature],
         some [.elect (.other "Consejo de Estado")],
         some competitionStepsRegulatedByCouncil,
         some jointStepsRegulatedByCouncil,
         some [.elect (.other "Consejo de Estado")],
         some [.elect (.other "Consejo de Estado")]]) := by
  and_intros <;> rfl

/-- From 10 April 2019 the Assembly ratifies, by a vote, what the Consejo de Estado elects between
sessions. The court's President, whom the Assembly elects even then, needs no other body. The
majority is that of the votes cast, and from 16 January 2020 that of the valid votes. -/
theorem the_assembly_ratifies_what_the_council_elects :
    ratified2019.value? = some
      [.vote .legislature
        [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
        [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]] ∧
    ratified2020.value? = some
      [.vote .legislature
        [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
        [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]] ∧
    confirmsWith firstOfConstitution betweenSessions =
      some (some [.determined [] [c109president], ratified2019,
        ratified2019, ratified2019,
        ratified2019, ratified2019]) ∧
    confirmsWith lastBefore131 betweenSessions =
      confirmsWith firstOfConstitution betweenSessions ∧
    confirmsWith firstOf131 betweenSessions =
      some (some [.determined [] [c109president], ratified2020,
        ratified2020, ratified2020,
        ratified2020, ratified2020]) ∧
    confirmsWith lastBeforeRules betweenSessions =
      some (some [.determined [] [t79president], ratified2020,
        ratified2020, ratified2020]) ∧
    confirmsWith lastBeforeRules earlierProceedingBetweenSessions =
      confirmsWith lastBeforeRules betweenSessions := by
  and_intros <;> rfl

/-- Where the Assembly elects no other body confirms, before and after the Constitution of 2019. -/
theorem no_ratification_where_the_assembly_elects :
    confirmsWith lastBeforeConstitution ordinaryDay =
      some (some [.determined [] [l45heads], .determined [] [l45heads],
        .determined [] [l45judges], .determined [] [l45military], .determined [] [l49],
        .determined [] [l45military]]) ∧
    confirmsWith firstOfConstitution ordinaryDay =
      some (some [.determined [] [c109president], .determined [] [c149],
        .determined [] [c149], .determined [] [c149], .determined [] [c149],
        .determined [] [c149]]) ∧
    confirmsWith lastBeforeRules ordinaryDay =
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
    (vice2022 ordinaryDay).appointment.nominate.value? =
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
    (cell.fire lastBeforeRules exceptionalDay).1 = "exceptional-situation" ∧
    (cell.fire lastBeforeRules exceptionalDay).2.value?.map (·.routes) =
      some (.undetermined [situation2022, specialRules2019]) := by
  and_intros <;> rfl

/-- From 1 to 18 January 2022 a professional judge enters by the competition, then the court's
Consejo de Gobierno approves, the court's President proposes and the Assembly elects. -/
theorem the_competition_and_the_steps_after_it :
    competitionSteps2022 =
      [examined, courtVote,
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
    (cell.fire lastBeforeRules withoutCompetition).1 = "without-competition" ∧
    (cell.fire firstOf82 ordinaryDay).1 = "elected-by-assembly" ∧
    (cell.fire firstOf195 ordinaryDay).1 = "elected-by-assembly" ∧
    (cell.fire firstOfConstitution ordinaryDay).1 = "elected-by-assembly" ∧
    (cell.fire firstOf131 ordinaryDay).1 = "elected-by-assembly" ∧
    (cell.fire lastOf82 ordinaryDay).1 = "elected-by-assembly" ∧
    (cell.fire lastBeforeRules ordinaryDay).1 = "elected-by-assembly" := by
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
    stepsWith lastBeforeRules withoutCompetition =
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
    (cell.fire lastBeforeRules directBetweenSessions).1 = "elected-by-council" ∧
    stepsWith firstOfConstitution directBetweenSessions =
      some (some
        [some [.elect .legislature],
         some [.elect (.other "Consejo de Estado")],
         some [courtVote, .elect (.other "Consejo de Estado")],
         some [courtVote, .elect (.other "Consejo de Estado")],
         some [.elect (.other "Consejo de Estado")],
         some [.elect (.other "Consejo de Estado")]]) ∧
    stepsWith lastBeforeRules directBetweenSessions =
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

/-- In January 1998 whether a judge of a lower court sits the competition to be elected to this one
is left to a person, and with it who may put the name forward and by what steps. The other routes
stay as they are. -/
theorem a_judge_of_a_lower_court_in_january_1998 :
    (cell.fire firstOf82 fromLowerCourt).1 = "sitting-judge" ∧
    routesWith firstOf82 fromLowerCourt = some (some (bench1998 fromLowerCourt)) ∧
    (judges1998 fromLowerCourt).appointment.nominate = .undetermined [sittingJudge] ∧
    (judges1998 fromLowerCourt).appointment.appoint = .undetermined [sittingJudge,
      regulationOf1990] ∧
    (military1998 fromLowerCourt).appointment.nominate = .undetermined [sittingJudge] ∧
    (military1998 fromLowerCourt).appointment.appoint = .undetermined [sittingJudge,
      regulationOf1990] ∧
    stepsWith firstOf82 fromLowerCourt =
      some (some
        [some [.elect .legislature], some [.elect .legislature], none, none,
         some [.elect .legislature], some [.elect .legislature]]) ∧
    (cell.fire lastWithoutRegulation fromLowerCourt).1 = "sitting-judge" ∧
    (cell.fire firstOf82 fromLowerCourtExceptional).1 = "exceptional-situation" ∧
    (cell.fire firstOf82 fromLowerCourtAndVacancy).1 = "sitting-judge" ∧
    termsWith firstOf82 fromLowerCourtAndVacancy =
      some (some [some {}, some {}, some {}, some {}, none, none]) := by
  and_intros <;> rfl

/-- From 2 February 1998 the Reglamento of the Ley No. 82 asks a competition of every promotion, so
that judge has the general answer, and the court's Consejo de Gobierno approves by a vote. -/
theorem the_regulation_of_1998 :
    (cell.standard firstOfRegulation).1 = "elected-by-assembly" ∧
    routesOn firstOfRegulation = some (some (benchRegulated ordinaryDay)) ∧
    competitionStepsRegulated =
      [examined,
       .vote .judicialCouncil
        [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
        [{ share := { num := 1, den := 1 }, base := .allMembers, bound := .atLeast }],
       .initiative [.actor (.other "Presidente del Tribunal Supremo Popular")],
       .elect .legislature] ∧
    stepsWith firstOfRegulation ordinaryDay =
      some (some
        [some [.elect .legislature], some [.elect .legislature], some competitionStepsRegulated,
         some jointStepsRegulated, some [.elect .legislature], some [.elect .legislature]]) ∧
    (cell.fire firstOfRegulation fromLowerCourt).1 = "elected-by-assembly" ∧
    stepsWith firstOfRegulation fromLowerCourt = stepsWith firstOfRegulation ordinaryDay ∧
    (judgesRegulated fromLowerCourt).appointment.nominate.value? = some .application ∧
    stepsWith firstOf195 fromLowerCourt = stepsWith firstOfRegulation ordinaryDay ∧
    stepsWith firstOfConstitution fromLowerCourt = stepsWith firstOfRegulation ordinaryDay ∧
    (cell.fire lastOf82 fromLowerCourt).1 = "elected-by-assembly" ∧
    stepsWith lastOf82 fromLowerCourt = stepsWith firstOfRegulation ordinaryDay ∧
    (cell.fire lastOf82 fromLowerCourtBetweenSessions).1 = "elected-by-council" ∧
    stepsWith lastOf82 fromLowerCourtBetweenSessions = stepsWith lastOf82 betweenSessions ∧
    (cell.fire firstOfRegulation withoutCompetition).1 = "without-competition" ∧
    (judgesRegulated withoutCompetition).appointment.appoint.value? =
      some [courtVote, .elect .legislature] ∧
    (cell.fire firstOfRegulation toVacancy).1 = "lay-vacancy" ∧
    (cell.fire firstOfRegulation fromLowerCourtAndVacancy).1 = "lay-vacancy" ∧
    (cell.fire firstOfRegulation heldOver).1 = "lay-held-over" ∧
    (cell.fire firstOfRegulation exceptionalDay).1 = "exceptional-situation" := by
  and_intros <;> rfl

/-- From 1 January 2022 the promotion of a judge to this court starts from the competition too, so
the general answer holds, and so does that on a lay judge held over. -/
theorem a_judge_of_a_lower_court_since_2022 :
    (cell.fire firstOf140 fromLowerCourt).1 = "elected-by-assembly" ∧
    stepsWith firstOf140 fromLowerCourt = stepsWith firstOf140 ordinaryDay ∧
    (judges2022 fromLowerCourt).appointment.nominate.value? = some .application ∧
    (cell.fire lastBeforeRules fromLowerCourtBetweenSessions).1 = "elected-by-council" ∧
    stepsWith lastBeforeRules fromLowerCourtBetweenSessions =
      stepsWith lastBeforeRules betweenSessions ∧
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

/-- From 1 to 18 January 2022, in a revocation begun before that year, every removal is left to a
person, and how the judges are chosen and serve stays as on any other day. -/
theorem a_revocation_begun_before_2022 :
    (cell.fire firstOf140 earlierCase).1 = "earlier-revocation" ∧
    removesWith firstOf140 earlierCase = some (some
      [.undetermined [chiefRemoval, earlierRevocation],
       .undetermined [earlierRevocation],
       .undetermined [earlierRevocation],
       .undetermined [earlierRevocation]]) ∧
    stepsWith firstOf140 earlierCase = stepsWith firstOf140 ordinaryDay ∧
    termsWith firstOf140 earlierCase = termsWith firstOf140 ordinaryDay ∧
    (cell.fire firstOf140 earlierCaseBetweenSessions).1 = "earlier-revocation" ∧
    removesWith lastBeforeRules earlierCaseBetweenSessions = removesWith firstOf140 earlierCase ∧
    stepsWith firstOf140 earlierCaseBetweenSessions = stepsWith firstOf140 betweenSessions ∧
    (cell.fire firstOf140 earlierCaseExceptional).1 = "exceptional-situation" ∧
    (cell.fire lastOf82 earlierCase).1 = "elected-by-assembly" ∧
    routesWith lastOf82 earlierCase = routesOn lastOf82 := by
  and_intros <;> rfl

/-- From 19 to 31 January 2022 five routes fill the bench, and the Comisión de Cuadros evaluates
each proposal of a magistrate before the elector has it, but not that of the court's President or
of a lay judge. -/
theorem who_is_elected_in_late_january_2022 :
    (cell.standard lastBefore146).1 = "elected-by-assembly" ∧
    (cell.standard firstOfRules).1 = "elected-by-assembly" ∧
    routesOn firstOfRules = some (some (benchRules ordinaryDay)) ∧
    moversOn lastBefore146 =
      some (some
        [some (.only [.actor .headOfState]),
         some (.only [.actor (.other "Presidente del Tribunal Supremo Popular")]),
         some .application, some .application,
         some (.only [.actor (.other "Comisión Nacional de Candidatura")])]) ∧
    stepsWith lastBefore146 ordinaryDay =
      some (some
        [some [.elect .legislature], some [approved, evaluated, .elect .legislature],
         some [examined, approved, evaluated, asked, .elect .legislature],
         some [examined, approved, evaluated, asked, .elect .legislature],
         some [.elect .legislature]]) ∧
    seatsOn lastBefore146 = some (some [some (.exactly 1), none, none, none, none]) ∧
    termsWith lastBefore146 ordinaryDay =
      some (some [some {}, some {}, some {}, some {}, fiveYears]) := by
  and_intros <;> rfl

/-- On those days the Consejo de Gobierno decides to ask for the revocation of a magistrate, then
the court's President sends the request. The Comisión de Cuadros is heard first on a Vice-President
or a chamber or section president, but not where that President goes straight to the council. The
last two ways of the third and fourth routes are the definitive demotion. -/
theorem how_a_magistrate_is_removed_in_late_january_2022 :
    removalsOn lastBefore146 = some (some
      [none,
       some
        [.forCause [heard, assembly], .forCause [evaluated, approved, asked, assembly],
         .forCause [approved, asked, assembly], .forCause [union, approved, asked, assembly],
         .forCause [heard, council], .forCause [evaluated, approved, asked, council],
         .forCause [approved, asked, council], .forCause [union, approved, asked, council]],
       some
        [.forCause [heard, assembly], .forCause [evaluated, approved, asked, assembly],
         .forCause [approved, asked, assembly], .forCause [union, approved, asked, assembly],
         .forCause [heard, council], .forCause [evaluated, approved, asked, council],
         .forCause [approved, asked, council], .forCause [union, approved, asked, council],
         .forCause [evaluated, asked, .consultation .legislature, approved],
         .forCause [evaluated, asked, .consultation (.other "Consejo de Estado"), approved]],
       some
        [.forCause [heard, assembly], .forCause [approved, asked, assembly],
         .forCause [union, approved, asked, assembly], .forCause [heard, council],
         .forCause [approved, asked, council], .forCause [union, approved, asked, council],
         .forCause [asked, .consultation .legislature, approved],
         .forCause [asked, .consultation (.other "Consejo de Estado"), approved]],
       some
        [.forCause [asked, assembly], .forCause [heard, assembly], .forCause [asked, council]]]) ∧
    humanPoints (cell.standard lastBefore146).2 = [chiefRemovalByRules] ∧
    isPartial (cell.standard lastBefore146).2 = false := by
  and_intros <;> rfl

/-- On those days, between sessions, without the competition, for a judge of a lower court and for
a lay judge held over, the branches are those of the days before, with the commission's evaluation.
-/
theorem the_other_facts_in_late_january_2022 :
    (cell.fire lastBefore146 betweenSessions).1 = "elected-by-council" ∧
    stepsWith lastBefore146 betweenSessions =
      some (some
        [some [.elect .legislature],
         some [approved, evaluated, .elect (.other "Consejo de Estado")],
         some [examined, approved, evaluated, asked,
           .elect (.other "Consejo de Estado")],
         some [examined, approved, evaluated, asked,
           .elect (.other "Consejo de Estado")],
         some [.elect (.other "Consejo de Estado")]]) ∧
    confirmsWith lastBefore146 betweenSessions =
      some (some [.determined [] [t79president], ratified2020,
        ratified2020, ratified2020,
        ratified2020]) ∧
    (cell.fire lastBefore146 withoutCompetition).1 = "without-competition" ∧
    stepsWith lastBefore146 withoutCompetition =
      some (some
        [some [.elect .legislature], some [approved, evaluated, .elect .legislature],
         some [approved, evaluated, .elect .legislature],
         some [approved, evaluated, .elect .legislature], some [.elect .legislature]]) ∧
    (cell.fire lastBefore146 fromLowerCourt).1 = "elected-by-assembly" ∧
    stepsWith lastBefore146 fromLowerCourt = stepsWith lastBefore146 ordinaryDay ∧
    (cell.fire lastBefore146 heldOver).1 = "lay-held-over" ∧
    termsWith lastBefore146 heldOver =
      some (some [some {}, some {}, some {}, some {}, none]) ∧
    (cell.fire lastBefore146 exceptionalDay).1 = "exceptional-situation" ∧
    (cell.fire lastBefore146 exceptionalDay).2.value?.map (·.routes) =
      some (.undetermined [situation2022, specialRules2019]) := by
  and_intros <;> rfl

/-- From 19 January 2022 a disciplinary proceeding begun before that year still ends in no
demotion, and a revocation begun since follows the Ley 140 with its Reglamento. -/
theorem an_earlier_proceeding_since_the_regulation :
    (cell.fire firstOfRules earlierProceeding).1 = "earlier-proceeding" ∧
    (chamberRules earlierProceeding).appointment.remove.value? = some directorRemovals ∧
    (judgesRules earlierProceeding).appointment.remove.value? = some magistrateRemovals ∧
    (viceRules earlierProceeding).appointment.remove.value? = some directorRemovals ∧
    routesWith firstOfRules earlierProceedingBetweenSessions =
      some (some (benchRules earlierProceedingBetweenSessions)) := by
  and_intros <;> rfl

/-- From 19 January 2022 a revocation begun before that year goes on under the Ley No. 82: the ways
are those of 31 December 2021, and the court's President has the two of that day. How the judges are
chosen stays as on any other day. -/
theorem a_revocation_begun_earlier_goes_on_under_the_law_of_1997 :
    (cell.fire firstOfRules earlierCase).1 = "earlier-revocation" ∧
    routesWith firstOfRules earlierCase = some (some (benchRules earlierCase)) ∧
    (presidentRules earlierCase).appointment.remove.value? = some
      [.forCause [.initiative [.actor .headOfState], assembly], .forCause [heard, assembly]] ∧
    (viceRules earlierCase).appointment.remove.value? = some
      [.forCause [asked, assembly], .forCause [heard, assembly], .forCause [asked, council],
       .forCause [heard, council]] ∧
    (chamberRules earlierCase).appointment.remove.value? =
      (judges2020 ordinaryDay).appointment.remove.value? ∧
    (judgesRules earlierCase).appointment.remove.value? =
      (judges2020 ordinaryDay).appointment.remove.value? ∧
    (layRules earlierCase).appointment.remove.value? =
      (lay2020 ordinaryDay).appointment.remove.value? ∧
    (judgesRules earlierCase).appointment.appoint =
      (judgesRules ordinaryDay).appointment.appoint ∧
    (cell.fire firstOfRules earlierCaseBetweenSessions).1 = "earlier-revocation" ∧
    (cell.fire firstOfRules earlierCaseExceptional).1 = "exceptional-situation" := by
  and_intros <;> rfl

/-- Where such a revocation is against a judge of the Sala de lo Militar, professional or lay, the
Minister's part is left open again, with the gap on the law of the military courts. The rest of the
bench is as in any other. Until 31 December 2021 the fact changes nothing. -/
theorem a_revocation_begun_earlier_in_the_military_chamber :
    (cell.fire firstOfRules earlierMilitaryCase).1 = "earlier-revocation" ∧
    removesWith firstOfRules earlierMilitaryCase = some (some
      [(presidentRules earlierCase).appointment.remove, (viceRules earlierCase).appointment.remove,
       .undetermined [militaryRemoval2003, militaryRules],
       .undetermined [militaryRemoval2003, militaryRules],
       .undetermined [militaryRemoval2003, militaryRules]]) ∧
    stepsWith firstOfRules earlierMilitaryCase = stepsWith firstOfRules ordinaryDay ∧
    (cell.fire firstOf140 earlierMilitaryCase).1 = "earlier-revocation" ∧
    removesWith firstOf140 earlierMilitaryCase = some (some
      [.undetermined [chiefRemoval, earlierRevocation], .undetermined [earlierRevocation],
       .undetermined [earlierRevocation, militaryRemoval2003, militaryRules],
       .undetermined [earlierRevocation, militaryRemoval2003, militaryRules]]) ∧
    removesWith lastBeforeRules earlierMilitaryCaseBetweenSessions =
      removesWith firstOf140 earlierMilitaryCase ∧
    routesWith lastOf82 earlierMilitaryCase = routesOn lastOf82 := by
  and_intros <;> rfl

/-- Today eight routes fill the bench: the Vice-President who heads the military courts, and the
magistrates and the lay judges of the Sala de lo Militar, have routes of their own since 1 February
2022. The court and the ministry of the armed forces set the seats of that chamber together. -/
theorem who_is_elected_today :
    (cell.standard day2026).1 = "elected-by-assembly" ∧
    (cell.standard firstOf146).1 = "elected-by-assembly" ∧
    routesOn firstOf146 = some (some (bench146 ordinaryDay)) ∧
    routesOn lastBefore426 = some (some (bench146 ordinaryDay)) ∧
    routesOn firstOf426 = some (some (bench426 ordinaryDay)) ∧
    moversOn day2026 =
      some (some
        [some (.only [.actor .headOfState]),
         some (.only [.actor (.other "Presidente del Tribunal Supremo Popular")]),
         some (.only [.actor (.other "Presidente del Tribunal Supremo Popular")]),
         some .application, some .application,
         some (.only [.actor (.other "Presidente del Tribunal Supremo Popular")]),
         some (.only [.actor (.other "Comisión Nacional de Candidatura")]),
         some (.only [.actor (.other
           "comisiones de candidaturas de los ministerios de las Fuerzas Armadas Revolucionarias \
             y del Interior")])]) ∧
    stepsWith day2026 ordinaryDay =
      some (some
        [some [.elect .legislature], some [approved, evaluated, .elect .legislature],
         some [approved, evaluated, minister, .elect .legislature],
         some [examined, approved, evaluated, asked, .elect .legislature],
         some [examined, approved, evaluated, asked, .elect .legislature],
         some [approved, evaluated, minister, .elect .legislature],
         some [.elect .legislature], some [.elect .legislature]]) ∧
    stepsWith firstOf146 ordinaryDay = stepsWith day2026 ordinaryDay ∧
    seatsOn day2026 = some (some
      [some (.exactly 1), none, some (.exactly 1), none, none, none, none, none]) ∧
    (militaryJudges426 ordinaryDay).seats = .delegated (.body (.other
      "Tribunal Supremo Popular, de conjunto con el Ministerio de las Fuerzas Armadas \
        Revolucionarias")) [b24, b24seats] ∧
    (militaryLayRules ordinaryDay).seats = (militaryJudges146 ordinaryDay).seats ∧
    termsWith day2026 ordinaryDay =
      some (some [some {}, some {}, some {}, some {}, some {}, some {}, fiveYears, fiveYears]) := by
  and_intros <;> rfl

/-- Today the removal of that Vice-President and of a magistrate of the Sala de lo Militar is left
to a person: whether the Consejo de Gobierno may still promote it for a loss of capacity. The lay
judges of the chamber are removed as the others. -/
theorem how_a_judge_of_the_military_chamber_is_removed_today :
    (militaryVice426 ordinaryDay).appointment.remove = .undetermined [capacity] ∧
    (militaryJudges426 ordinaryDay).appointment.remove = .undetermined [capacity] ∧
    (militaryVice426 betweenSessions).appointment.remove = .undetermined [capacity] ∧
    (militaryLayRules ordinaryDay).appointment.remove.value? = some
      [.forCause [asked, assembly], .forCause [heard, assembly], .forCause [asked, council]] ∧
    (chamberOrdinary ordinaryDay).appointment.remove.value? = some chamberRemovals ∧
    (judgesOrdinary ordinaryDay).appointment.remove.value? = some judgeRemovals ∧
    humanPoints (cell.standard day2026).2 = [chiefRemovalByRules, capacity, capacity] ∧
    isPartial (cell.standard day2026).2 = false := by
  and_intros <;> rfl

/-- From 1 February to 12 June 2022 what the coordination with the ministry is in a removal is left
to a person, for that Vice-President and for the magistrates of that chamber. -/
theorem the_part_of_the_ministry_until_the_regulation :
    removesWith firstOf146 ordinaryDay = some (some
      [.undetermined [chiefRemovalByRules], (viceRules ordinaryDay).appointment.remove,
       .undetermined [coordination], (chamberRules ordinaryDay).appointment.remove,
       (judgesRules ordinaryDay).appointment.remove, .undetermined [coordination],
       (layRules ordinaryDay).appointment.remove,
       (militaryLayRules ordinaryDay).appointment.remove]) ∧
    removesWith lastBefore426 ordinaryDay = removesWith firstOf146 ordinaryDay ∧
    humanPoints (cell.standard firstOf146).2 =
      [chiefRemovalByRules, coordination, coordination] := by
  and_intros <;> rfl

/-- Today, the other facts: between sessions, without the competition, for a judge of a lower
court, for a lay judge held over and in an exceptional situation. No competition is asked for the
Sala de lo Militar, so its steps are the same with it or without it. -/
theorem the_other_facts_today :
    (cell.fire day2026 betweenSessions).1 = "elected-by-council" ∧
    (cell.fire firstOf146 betweenSessions).1 = "elected-by-council" ∧
    stepsWith firstOf146 betweenSessions = stepsWith day2026 betweenSessions ∧
    stepsWith day2026 betweenSessions =
      some (some
        [some [.elect .legislature],
         some [approved, evaluated, .elect (.other "Consejo de Estado")],
         some [approved, evaluated, minister, .elect (.other "Consejo de Estado")],
         some [examined, approved, evaluated, asked, .elect (.other "Consejo de Estado")],
         some [examined, approved, evaluated, asked, .elect (.other "Consejo de Estado")],
         some [approved, evaluated, minister, .elect (.other "Consejo de Estado")],
         some [.elect (.other "Consejo de Estado")],
         some [.elect (.other "Consejo de Estado")]]) ∧
    confirmsWith day2026 betweenSessions =
      some (some [.determined [] [t79president], ratified2020,
        ratified2020, ratified2020,
        ratified2020, ratified2020,
        ratified2020, ratified2020]) ∧
    (cell.fire day2026 withoutCompetition).1 = "without-competition" ∧
    (cell.fire firstOf146 withoutCompetition).1 = "without-competition" ∧
    (chamberOrdinary withoutCompetition).appointment.appoint.value? =
      some [approved, evaluated, .elect .legislature] ∧
    (militaryJudges426 withoutCompetition).appointment =
      (militaryJudges426 ordinaryDay).appointment ∧
    (cell.fire day2026 fromLowerCourt).1 = "elected-by-assembly" ∧
    stepsWith day2026 fromLowerCourt = stepsWith day2026 ordinaryDay ∧
    (cell.fire day2026 heldOver).1 = "lay-held-over" ∧
    (cell.fire firstOf146 heldOver).1 = "lay-held-over" ∧
    termsWith day2026 heldOver =
      some (some [some {}, some {}, some {}, some {}, some {}, some {}, none, none]) ∧
    termsWith day2026 toVacancy = termsWith day2026 ordinaryDay ∧
    (cell.fire day2026 exceptionalDay).1 = "exceptional-situation" ∧
    (cell.fire day2026 exceptionalDay).2.value?.map (·.routes) =
      some (.undetermined [situation2022, specialRules2019]) := by
  and_intros <;> rfl

/-- What was begun before the Ley No. 146 goes on under the law of its day. Under which law a
revocation begun in January 2022 goes on is left to a person. -/
theorem what_was_begun_before_the_law_on_the_military_courts :
    (cell.fire firstOf146 januaryCase).1 = "earlier-revocation" ∧
    (militaryVice146 januaryCase).appointment.remove = .undetermined [januaryRevocation,
      coordination] ∧
    (militaryJudges146 januaryCase).appointment.remove = .undetermined [januaryRevocation,
      coordination] ∧
    (cell.fire day2026 januaryCase).1 = "earlier-revocation" ∧
    removesWith day2026 januaryCase = some (some
      [.undetermined [chiefRemovalByRules], (viceRules ordinaryDay).appointment.remove,
       .undetermined [januaryRevocation, capacity], (chamberRules ordinaryDay).appointment.remove,
       (judgesRules ordinaryDay).appointment.remove, .undetermined [januaryRevocation, capacity],
       (layRules ordinaryDay).appointment.remove,
       (militaryLayRules ordinaryDay).appointment.remove]) ∧
    (cell.fire day2026 januaryProceeding).1 = "earlier-proceeding" ∧
    (militaryJudges426 januaryProceeding).appointment.remove = .undetermined [capacity] ∧
    (cell.fire day2026 earlierProceeding).1 = "earlier-proceeding" ∧
    (militaryJudges426 earlierProceeding).appointment.remove = .undetermined [capacity] ∧
    (cell.fire firstOf146 earlierProceeding).1 = "earlier-proceeding" ∧
    (cell.fire day2026 earlierMilitaryCase).1 = "earlier-revocation" ∧
    (militaryJudges426 earlierMilitaryCase).appointment.remove = .undetermined
      [militaryRemoval2003, militaryRules] ∧
    (militaryLayRules earlierMilitaryCase).appointment.remove = .undetermined
      [militaryRemoval2003, militaryRules] ∧
    (judgesOrdinary earlierMilitaryCase).appointment.remove.value? = some judgeRemovals ∧
    (militaryVice426 earlierCase).appointment.remove.value? = some removals2020 ∧
    (cell.fire lastBefore146 januaryCase).1 = "elected-by-assembly" ∧
    routesWith lastBefore146 januaryCase = routesOn lastBefore146 ∧
    (cell.fire lastBefore146 januaryCaseBetweenSessions).1 = "elected-by-council" ∧
    (cell.fire lastBeforeRules januaryCaseBetweenSessions).1 = "elected-by-council" := by
  and_intros <;> rfl

/-- The cell says nothing before 1 January 1998. -/
theorem before_the_first_day :
    (cell.standard { year := 1997, month := 12, day := 31 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1997, month := 12, day := 31 }).2 = true := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovJudiciaryApexCourt
