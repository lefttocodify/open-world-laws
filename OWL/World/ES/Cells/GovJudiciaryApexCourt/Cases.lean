import OWL.World.ES.Cells.GovJudiciaryApexCourt.Encoding

/-!
# Spain's apex court: cases

Each case is a theorem that the kernel checks. The routes come in the order of article 159.1:
the Congress, the Senate, the Government and the council, and the classes in the order of the
cell's exceptions.
-/

namespace OWL.World.ES.Cells.GovJudiciaryApexCourt

open OWL OWL.Topics.Gov.Judiciary.ApexCourt.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The four routes on a day, for the standard question. -/
def routesOn : Date → Option (Option (List Route)) :=
  fun d => (cell.standard d).2.value?.map (fun a => a.routes.value?)

/-- The seats each route fills on a day. -/
def seatsOn : Date → Option (Option (List (Option Size))) :=
  fun d => (routesOn d).map (fun o => o.map (fun rs => rs.map (fun r => r.seats.value?)))

/-- The tenure each route gives on a day. -/
def termsOn : Date → Option (Option (List (Option Tenure))) :=
  fun d => (routesOn d).map (fun o => o.map (fun rs => rs.map (fun r => r.appointment.term.value?)))

/-- The ways to remove a judge that each route gives on a day. -/
def removalsOn : Date → Option (Option (List (Option (List Removal)))) :=
  fun d =>
    (routesOn d).map (fun o => o.map (fun rs => rs.map (fun r => r.appointment.remove.value?)))

/-- Four seats for each chamber, and two for the Government and two for the council. -/
def seats : Option (Option (List (Option Size))) :=
  some (some [some (.exactly 4), some (.exactly 4), some (.exactly 2), some (.exactly 2)])

/-- Nine years, and no second term in a row, for every route. -/
def nineYears : Option (Option (List (Option Tenure))) :=
  some (some
    [some { term := some { count := 9, unit := .year }, limit := .consecutive 1 },
     some { term := some { count := 9, unit := .year }, limit := .consecutive 1 },
     some { term := some { count := 9, unit := .year }, limit := .consecutive 1 },
     some { term := some { count := 9, unit := .year }, limit := .consecutive 1 }])

/-- The Court in plenary removes a judge, by more than half of those who take part for incapacity
or an incompatibility that arises, and by three quarters of its members for the other causes,
with two thirds of its members present each time. -/
def plenary : Option (List Removal) :=
  some
    [.forCause
      [.vote .apexCourt [{ share := { num := 1, den := 2 }, base := .membersPresent,
                           bound := .moreThan }]
        [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }]],
     .forCause
      [.vote .apexCourt [{ share := { num := 3, den := 4 }, base := .allMembers,
                           bound := .atLeast }]
        [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }]]]

/-- Under the Constitution alone the members serve nine years with nothing on serving again, and
the organic law is to say how they leave: on the first day and on 24 October 1979. -/
theorem the_constitution_alone_until_24_october_1979 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 1978, month := 12, day := 29 } =
      some (some [congressGap1978, senateGap1978, government1978, councilAlone1978]) ∧
    routesOn { year := 1979, month := 10, day := 24 } =
      some (some [congressGap1978, senateGap1978, government1978, councilAlone1978]) ∧
    government1978.appointment.term =
      .determined { term := some { count := 9, unit := .year }, limit := .unlimited }
        [c159term] ∧
    government1978.appointment.remove = .delegated (.body .legislature) [c159fixed, c165] := by
  and_intros <;> rfl

/-- Under the Constitution alone each chamber votes by three fifths of its members, and who puts
candidates before it is a gap; the Government and the council each propose their two, and the
King names all twelve. -/
theorem who_moves_and_who_names_under_the_constitution_alone :
    congressGap1978.appointment.nominate = .undetermined [congress1977] ∧
    senateGap1978.appointment.nominate = .undetermined [senate1982] ∧
    congressGap1978.appointment.appoint.value? =
      some [.vote .lowerChamber [{ share := { num := 3, den := 5 }, base := .allMembers,
                                   bound := .atLeast }],
            .decision .headOfState] ∧
    senateGap1978.appointment.appoint.value? =
      some [.vote .upperChamber [{ share := { num := 3, den := 5 }, base := .allMembers,
                                   bound := .atLeast }],
            .decision .headOfState] ∧
    government1978.appointment.nominate.value? = some (.only [.actor .cabinet]) ∧
    government1978.appointment.appoint.value? = some [.decision .headOfState] ∧
    councilAlone1978.appointment.nominate.value? = some (.only [.actor .judicialCouncil]) ∧
    councilAlone1978.appointment.appoint.value? = some [.decision .headOfState] ∧
    councilAlone1978.appointment.confirm.value? = some [] := by
  and_intros <;> rfl

/-- From 25 October 1979 the Organic Law of the Constitutional Court bars a second term in a row,
and the council is still the mover under the Constitution alone until its law of 1980 comes into
force on 1 February 1980. -/
theorem the_organic_law_bars_a_second_term_in_a_row_from_25_october_1979 :
    (cell.standard { year := 1979, month := 10, day := 25 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 1979, month := 10, day := 25 } =
      some (some [congressGap1979, senateGap1979, government1979, councilAlone1979]) ∧
    routesOn { year := 1980, month := 1, day := 9 } =
      some (some [congressGap1979, senateGap1979, government1979, councilAlone1979]) ∧
    routesOn { year := 1980, month := 1, day := 31 } =
      some (some [congressGap1979, senateGap1979, government1979, councilAlone1979]) ∧
    termsOn { year := 1979, month := 10, day := 25 } = nineYears := by
  and_intros <;> rfl

/-- From 1 February 1980 the Organic Law 1/1980 gives the proposal to the council's plenary, with
no majority of its own, so the council is the mover and the King names its two, until 2 July
1985. -/
theorem the_council_proposes_by_its_plenary_from_1_february_1980 :
    (cell.standard { year := 1980, month := 2, day := 1 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 1980, month := 2, day := 1 } =
      some (some [congressGap1979, senateGap1979, government1979, councilPlenary1980]) ∧
    routesOn { year := 1982, month := 2, day := 23 } =
      some (some [congressGap1979, senateGap1979, government1979, councilPlenary1980]) ∧
    councilPlenary1980.appointment.nominate =
      .determined (.only [.actor .judicialCouncil]) [c159, g2court, g31, g31court] ∧
    councilPlenary1980.appointment.appoint = .determined [king] [c159] ∧
    councilPlenary1980.appointment.confirm.value? = some [] ∧
    termsOn { year := 1980, month := 2, day := 1 } = nineYears := by
  and_intros <;> rfl

/-- On each side of the days the Organic Law 1/1980 starts and ends to apply: on 31 January and 1
February 1980 the council is the mover and the King names its two, first under the Constitution
alone and then under the law; on 2 July 1985 still under the law, and on 3 July 1985 the council
votes by three fifths of its members. -/
theorem the_council_on_each_side_of_its_law_of_1980 :
    routesOn { year := 1980, month := 1, day := 31 } =
      some (some [congressGap1979, senateGap1979, government1979, councilAlone1979]) ∧
    routesOn { year := 1980, month := 2, day := 1 } =
      some (some [congressGap1979, senateGap1979, government1979, councilPlenary1980]) ∧
    councilAlone1979.appointment.nominate.value? = some (.only [.actor .judicialCouncil]) ∧
    councilPlenary1980.appointment.nominate.value? = some (.only [.actor .judicialCouncil]) ∧
    councilAlone1979.appointment.appoint.value? = some [.decision .headOfState] ∧
    councilPlenary1980.appointment.appoint.value? = some [.decision .headOfState] ∧
    routesOn { year := 1985, month := 7, day := 2 } =
      some (some [congressGroups1982, senateGap1979, government1979, councilPlenary1980]) ∧
    routesOn { year := 1985, month := 7, day := 3 } =
      some (some [congressGroups1982, senateGap1979, government1979, councilVote1985]) ∧
    councilVote1985.appointment.appoint.value? =
      some [.vote .judicialCouncil [{ share := { num := 3, den := 5 }, base := .allMembers,
                                      bound := .atLeast }],
            .decision .headOfState] := by
  and_intros <;> rfl

/-- From 24 February 1982 the Congress's parliamentary groups put the candidates forward. -/
theorem the_congress_groups_put_candidates_forward_from_24_february_1982 :
    (cell.standard { year := 1982, month := 2, day := 24 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 1982, month := 2, day := 24 } =
      some (some [congressGroups1982, senateGap1979, government1979, councilPlenary1980]) ∧
    routesOn { year := 1985, month := 7, day := 2 } =
      some (some [congressGroups1982, senateGap1979, government1979, councilPlenary1980]) ∧
    congressGroups1982.appointment.nominate = .determined (.only [.actor .parties]) [d204y1982] ∧
    congressGroups1982.appointment.appoint =
      .determined [congressVote, king] [c159, d204votey1982] := by
  and_intros <;> rfl

/-- From 3 July 1985 the council's plenary proposes by three fifths of its members, and no text
says who puts names before it. -/
theorem the_council_votes_by_three_fifths_of_its_members_from_3_july_1985 :
    (cell.standard { year := 1985, month := 7, day := 3 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 1985, month := 7, day := 3 } =
      some (some [congressGroups1982, senateGap1979, government1979, councilVote1985]) ∧
    routesOn { year := 1994, month := 5, day := 9 } =
      some (some [congressGroups1982, senateGap1979, government1979, councilVote1985]) ∧
    councilVote1985.appointment.nominate = .noRule searches [j127y1985] ∧
    councilVote1985.appointment.appoint.value? =
      some [.vote .judicialCouncil [{ share := { num := 3, den := 5 }, base := .allMembers,
                                      bound := .atLeast }],
            .decision .headOfState] := by
  and_intros <;> rfl

/-- From 10 May 1994 each parliamentary group of the Senate, or ten Senators, put candidates
forward. -/
theorem the_senate_groups_or_ten_senators_from_10_may_1994 :
    (cell.standard { year := 1994, month := 5, day := 10 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 1994, month := 5, day := 10 } =
      some (some [congressGroups1982, senateGroups1994, government1979, councilVote1985]) ∧
    routesOn { year := 2000, month := 6, day := 15 } =
      some (some [congressGroups1982, senateGroups1994, government1979, councilVote1985]) ∧
    senateGroups1994.appointment.nominate.value? =
      some (.only [.actor .parties, .members .upperChamber (.number 10)]) ∧
    senateGroups1994.appointment.appoint =
      .determined [senateVote, king] [c159, s184votey1994] := by
  and_intros <;> rfl

/-- From 16 June 2000 the Senate's parliamentary groups alone put candidates forward, and the
council's route cites article 127 in the wording of 9 December 1994. -/
theorem the_senate_groups_alone_from_16_june_2000 :
    (cell.standard { year := 2000, month := 6, day := 16 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 2000, month := 6, day := 16 } =
      some (some [congressGroups1982, senateGroups2000, government1979, councilVote2000]) ∧
    routesOn { year := 2002, month := 5, day := 6 } =
      some (some [congressGroups1982, senateGroups2000, government1979, councilVote2000]) ∧
    senateGroups2000.appointment.nominate = .determined (.only [.actor .parties]) [s184y2000] ∧
    councilVote2000.appointment.appoint = .determined [councilVote, king] [c159, j127y1994] := by
  and_intros <;> rfl

/-- Article 127 in its wording of 7 May 2002, from its first day, which writes the share in
figures. -/
theorem article_127_in_its_wording_of_7_may_2002 :
    (cell.standard { year := 2002, month := 5, day := 7 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 2002, month := 5, day := 7 } =
      some (some [congressGroups1982, senateGroups2002, government1979, councilVote2002]) ∧
    routesOn { year := 2004, month := 12, day := 29 } =
      some (some [congressGroups1982, senateGroups2002, government1979, councilVote2002]) ∧
    councilVote2002.appointment.appoint = .determined [councilVote, king] [c159, j127y2002] := by
  and_intros <;> rfl

/-- Article 127 in its wording of 30 December 2004, from its first day, which counts the three
fifths on all the council's members. -/
theorem article_127_in_its_wording_of_30_december_2004 :
    (cell.standard { year := 2004, month := 12, day := 30 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 2004, month := 12, day := 30 } =
      some (some [congressGroups1982, senateGroups2002, government1979, councilVote2004]) ∧
    routesOn { year := 2007, month := 5, day := 25 } =
      some (some [congressGroups1982, senateGroups2002, government1979, councilVote2004]) ∧
    councilVote2004.appointment.appoint =
      .determined [councilVote, king] [c159, j127y2004, j127courty2004, j127basey2004] := by
  and_intros <;> rfl

/-- From 26 May 2007 the Senate elects among the candidates of the regional assemblies. -/
theorem the_senate_elects_among_the_assemblies_candidates_from_26_may_2007 :
    (cell.standard { year := 2007, month := 5, day := 26 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 2007, month := 5, day := 26 } =
      some (some [congressGroups2007, senateAssemblies2007, government2007, councilVote2007]) ∧
    routesOn { year := 2007, month := 11, day := 22 } =
      some (some [congressGroups2007, senateAssemblies2007, government2007, councilVote2007]) ∧
    senateAssemblies2007.appointment.nominate =
      .determined (.only [.actor .regions]) [o16senatey2007] ∧
    termsOn { year := 2007, month := 5, day := 26 } = nineYears := by
  and_intros <;> rfl

/-- From 23 November 2007 the Comisión de Nombramientos puts as many candidates as seats before
the Senate, and may add others where the assemblies presented too few. -/
theorem the_comision_de_nombramientos_from_23_november_2007 :
    (cell.standard { year := 2007, month := 11, day := 23 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 2007, month := 11, day := 23 } =
      some (some [congressGroups2007, senateCommittee2007, government2007, councilVote2007]) ∧
    routesOn { year := 2010, month := 11, day := 4 } =
      some (some [congressGroups2007, senateCommittee2007, government2007, councilVote2007]) ∧
    senateCommittee2007.appointment.nominate.value? =
      some (.only [.actor .regions, .actor (.other "Comisión de Nombramientos")]) ∧
    senateCommittee2007.appointment.appoint.value? =
      some [.decision (.other "Comisión de Nombramientos"),
            .vote .upperChamber [{ share := { num := 3, den := 5 }, base := .allMembers,
                                   bound := .atLeast }],
            .decision .headOfState] := by
  and_intros <;> rfl

/-- From 30 June 2013 article 599 asks the council for three fifths and does not say of whom, so
its route's appointment is left to a person, and nothing else is. -/
theorem the_base_of_the_council_three_fifths_is_left_to_a_person_from_30_june_2013 :
    routesOn { year := 2013, month := 6, day := 30 } =
      some (some [congressGroups2010, senateCommittee2010, government2010, councilBase2013]) ∧
    routesOn { year := 2021, month := 3, day := 30 } =
      some (some [congressGroups2010, senateCommittee2010, government2010, councilBase2013]) ∧
    councilBase2013.appointment.nominate = .noRule searches [j599y2013] ∧
    councilBase2013.appointment.appoint = .undetermined [base2013] ∧
    humanPoints (cell.standard { year := 2013, month := 6, day := 30 }).2 = [base2013] ∧
    termsOn { year := 2013, month := 6, day := 30 } = nineYears := by
  and_intros <;> rfl

/-- From 6 to 21 August 2024 the mirror holds no wording of article 599, so the council's route is
a gap on those days. -/
theorem the_days_the_mirror_marks_article_599_as_not_held_are_a_gap :
    routesOn { year := 2024, month := 8, day := 6 } =
      some (some [congressGroups2010, senateCommittee2010, government2010, councilGap2024]) ∧
    routesOn { year := 2024, month := 8, day := 21 } =
      some (some [congressGroups2010, senateCommittee2010, government2010, councilGap2024]) ∧
    councilGap2024.appointment.nominate = .undetermined [marker599] ∧
    councilGap2024.appointment.appoint = .undetermined [marker599] ∧
    humanPoints (cell.standard { year := 2024, month := 8, day := 6 }).2 = [] := by
  and_intros <;> rfl

/-- From 22 August 2024 the wordings of that day apply, and the base is again left to a person. -/
theorem the_wordings_of_22_august_2024 :
    (cell.standard { year := 2024, month := 8, day := 22 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 2024, month := 8, day := 22 } =
      some (some [congressGroups2024, senateCommittee2024, government2024, councilBase2024]) ∧
    routesOn { year := 2025, month := 7, day := 30 } =
      some (some [congressGroups2024, senateCommittee2024, government2024, councilBase2024]) ∧
    councilBase2024.appointment.nominate = .noRule searches [j599y2024] ∧
    councilBase2024.appointment.appoint = .undetermined [base2024] ∧
    senateCommittee2024.appointment.nominate =
      .determined (.only [.actor .regions, .actor (.other "Comisión de Nombramientos")])
        [o16senatey2024, s184electiony2007, s184assemblyy2007, s184committeey2007] ∧
    termsOn { year := 2024, month := 8, day := 22 } = nineYears := by
  and_intros <;> rfl

/-- From 31 July 2025 the Congress's route cites its Standing Orders in the wording of that day,
and the standard question in 2026 has the same routes. -/
theorem the_congress_wording_of_31_july_2025 :
    routesOn { year := 2025, month := 7, day := 31 } =
      some (some [congressGroups2025, senateCommittee2024, government2024, councilBase2024]) ∧
    (cell.standard day2026).1 = "tribunal-constitucional" ∧
    routesOn day2026 =
      some (some [congressGroups2025, senateCommittee2024, government2024, councilBase2024]) ∧
    congressGroups2025.appointment.nominate = .determined (.only [.actor .parties]) [d204y2025] ∧
    congressGroups2025.appointment.appoint =
      .determined [congressVote, king] [c159, d204votey2025] := by
  and_intros <;> rfl

/-- Four seats for each chamber, and two for the Government and two for the council, in every
version. -/
theorem four_four_two_and_two_seats_in_every_version :
    [seatsOn { year := 1978, month := 12, day := 29 },
     seatsOn { year := 1979, month := 10, day := 25 },
     seatsOn { year := 1980, month := 1, day := 10 },
     seatsOn { year := 1980, month := 2, day := 1 },
     seatsOn { year := 1982, month := 2, day := 24 },
     seatsOn { year := 1985, month := 7, day := 3 },
     seatsOn { year := 1994, month := 5, day := 10 },
     seatsOn { year := 2000, month := 6, day := 16 },
     seatsOn { year := 2002, month := 5, day := 7 },
     seatsOn { year := 2004, month := 12, day := 30 },
     seatsOn { year := 2007, month := 5, day := 26 },
     seatsOn { year := 2007, month := 11, day := 23 },
     seatsOn { year := 2010, month := 11, day := 5 },
     seatsOn { year := 2013, month := 6, day := 30 },
     seatsOn { year := 2021, month := 3, day := 31 },
     seatsOn { year := 2022, month := 7, day := 29 },
     seatsOn { year := 2024, month := 8, day := 6 },
     seatsOn { year := 2024, month := 8, day := 22 },
     seatsOn day2026] =
      [seats, seats, seats, seats, seats, seats, seats, seats, seats, seats, seats, seats, seats,
       seats, seats, seats, seats, seats, seats] := by
  and_intros <;> rfl

/-- Nine years, no second term in a row, and removal by the Court in plenary, from 25 October
1979 to 2026. -/
theorem nine_years_and_removal_by_the_court_in_plenary :
    [termsOn { year := 1990, month := 1, day := 1 }, termsOn day2026] = [nineYears, nineYears] ∧
    [removalsOn { year := 1990, month := 1, day := 1 },
     removalsOn { year := 2010, month := 1, day := 1 },
     removalsOn day2026] =
      [some (some [plenary, plenary, plenary, plenary]),
       some (some [plenary, plenary, plenary, plenary]),
       some (some [plenary, plenary, plenary, plenary])] := by
  and_intros <;> rfl

/-- From 5 November 2010 the routes cite article 16 in its wording of that day, with the council's
route still under article 127, until 29 June 2013. -/
theorem article_16_in_its_wording_of_5_november_2010 :
    (cell.standard { year := 2010, month := 11, day := 5 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 2010, month := 11, day := 5 } =
      some (some [congressGroups2010, senateCommittee2010, government2010, councilVote2010]) ∧
    (cell.standard { year := 2013, month := 6, day := 29 }).1 = "tribunal-constitucional" ∧
    termsOn { year := 2013, month := 6, day := 29 } = nineYears := by
  and_intros <;> rfl

/-- From 31 March 2021 the council's route cites article 599 in its wording of 18 January 2019, and
from 29 July 2022 in its wording of that day; the base of the three fifths is still left to a
person. -/
theorem article_599_in_its_wordings_of_2019_and_2022 :
    (cell.standard { year := 2021, month := 3, day := 31 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 2021, month := 3, day := 31 } =
      some (some [congressGroups2010, senateCommittee2010, government2010, councilBase2019]) ∧
    (cell.standard { year := 2022, month := 7, day := 28 }).1 = "tribunal-constitucional" ∧
    (cell.standard { year := 2022, month := 7, day := 29 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 2022, month := 7, day := 29 } =
      some (some [congressGroups2010, senateCommittee2010, government2010, councilBase2022]) ∧
    (cell.standard { year := 2024, month := 8, day := 5 }).1 = "tribunal-constitucional" ∧
    termsOn { year := 2024, month := 8, day := 5 } = nineYears := by
  and_intros <;> rfl

/-- The standard member: a seat of the renewal by thirds, not in the class of three years or less,
with the council in its term. -/
def standardMember : Local := { seat := .renewal, brief := false, lapsed := false }

/-- A member who has held the office for three years or less. -/
def briefMember : Local := { seat := .renewal, brief := true, lapsed := false }

/-- A member of the first bench whom neither lot picks. -/
def foundingMember : Local := { seat := .founding, brief := false, lapsed := false }

/-- A member of the first bench whom the first lot picks. -/
def firstLotMember : Local := { seat := .firstLot, brief := false, lapsed := false }

/-- A member of the first bench whom the second lot picks. -/
def secondLotMember : Local := { seat := .secondLot, brief := false, lapsed := false }

/-- A member of the first bench designated after the others. -/
def laterMember : Local := { seat := .foundingLater, brief := false, lapsed := false }

/-- A member who fills a vacancy before the end of a term. -/
def vacancyMember : Local := { seat := .vacancy, brief := false, lapsed := false }

/-- A member designated in a renewal by thirds that came late. -/
def delayedMember : Local := { seat := .delayed, brief := false, lapsed := false }

/-- The standard member, while the council is in office past its term. -/
def outgoingCouncil : Local := { seat := .renewal, brief := false, lapsed := true }

/-- The classes, in the order of the cell's exceptions, after the standard member. -/
def members : List Local :=
  [standardMember, briefMember, foundingMember, firstLotMember, secondLotMember, laterMember,
   vacancyMember, delayedMember, outgoingCouncil]

/-- The tenure each route gives on a day, for a class. -/
def tenures : Date → Local → Option (Option (List (Option Tenure))) :=
  fun d l => (cell.fire d l).2.value?.map
    (fun a => a.routes.value?.map (fun rs => rs.map (fun r => r.appointment.term.value?)))

/-- Whether each route's steps are determined on a day, for a class. -/
def settled : Date → Local → Option (Option (List Bool)) :=
  fun d l => (cell.fire d l).2.value?.map
    (fun a => a.routes.value?.map (fun rs => rs.map (fun r => r.appointment.appoint.isDetermined)))

/-- Whether each route's confirmation is determined on a day, for a class. -/
def confirms : Date → Local → Option (Option (List Bool)) :=
  fun d l => (cell.fire d l).2.value?.map
    (fun a => a.routes.value?.map (fun rs => rs.map (fun r => r.appointment.confirm.isDetermined)))

/-- The same tenure on every route. -/
def every : Option Tenure → Option (Option (List (Option Tenure))) :=
  fun t => some (some [t, t, t, t])

/-- Under the Constitution alone the first lot serves three years and the second six, and the
term of one designated after the others is left to a person; one who has held the office three
years or less, and the first bench whom neither lot picks, have the general branch, since nothing
yet bars a second term in a row or sets the first proposals' three months. -/
theorem the_lots_of_the_first_bench_under_the_constitution_alone :
    ([{ year := 1978, month := 12, day := 29 }, { year := 1979, month := 10, day := 24 }] :
        List Date).all
      (fun d => members.map (fun l => (cell.fire d l).1) ==
        ["tribunal-constitucional", "tribunal-constitucional", "tribunal-constitucional",
         "first-lot", "second-lot", "first-bench-designated-later", "tribunal-constitucional",
         "tribunal-constitucional", "tribunal-constitucional"]) = true ∧
    tenures { year := 1978, month := 12, day := 29 } firstLotMember =
      every (some { term := some { count := 3, unit := .year }, limit := .unlimited }) ∧
    tenures { year := 1978, month := 12, day := 29 } secondLotMember =
      every (some { term := some { count := 6, unit := .year }, limit := .unlimited }) ∧
    tenures { year := 1978, month := 12, day := 29 } laterMember = every none ∧
    settled { year := 1978, month := 12, day := 29 } firstLotMember =
      some (some [true, true, true, true]) := by
  and_intros <;> rfl

/-- From 25 October 1979 the first bench's steps are left to a person, since their three months
run from a day the law fixes and stop for the chambers between sessions. The first lot serves three
years with no limit, the second six with no second term in a row, and those whom neither lot picks
nine. -/
theorem the_first_bench_from_25_october_1979 :
    (cell.fire { year := 1979, month := 10, day := 25 } foundingMember).1 = "first-bench" ∧
    tenures { year := 1979, month := 10, day := 25 } foundingMember =
      every (some { term := some { count := 9, unit := .year }, limit := .consecutive 1 }) ∧
    settled { year := 1979, month := 10, day := 25 } foundingMember =
      some (some [false, false, false, false]) ∧
    (cell.fire { year := 1979, month := 10, day := 25 } firstLotMember).1 = "first-lot" ∧
    tenures { year := 1979, month := 10, day := 25 } firstLotMember =
      every (some { term := some { count := 3, unit := .year }, limit := .unlimited }) ∧
    settled { year := 1979, month := 10, day := 25 } firstLotMember =
      some (some [false, false, false, false]) ∧
    (cell.fire { year := 1979, month := 10, day := 25 } secondLotMember).1 = "second-lot" ∧
    tenures { year := 1979, month := 10, day := 25 } secondLotMember =
      every (some { term := some { count := 6, unit := .year }, limit := .consecutive 1 }) ∧
    (cell.fire { year := 1979, month := 10, day := 25 } laterMember).1 =
      "first-bench-designated-later" ∧
    tenures { year := 1979, month := 10, day := 25 } laterMember = every none := by
  and_intros <;> rfl

/-- One who has held the office for three years or less may be proposed again straight after:
nine years with no limit, from 25 October 1979, in each wording of article 16; on 24 October 1979
the general branch gives the same, since nothing yet bars a second term. -/
theorem three_years_or_less_lifts_the_limit :
    (cell.fire { year := 1979, month := 10, day := 24 } briefMember).1 =
      "tribunal-constitucional" ∧
    tenures { year := 1979, month := 10, day := 24 } briefMember =
      every (some { term := some { count := 9, unit := .year }, limit := .unlimited }) ∧
    ([{ year := 1979, month := 10, day := 25 }, { year := 2007, month := 5, day := 26 },
      { year := 2010, month := 11, day := 5 }, { year := 2024, month := 8, day := 22 }] :
        List Date).all
      (fun d => (cell.fire d briefMember).1 == "three-years-or-less" &&
        tenures d briefMember ==
          every (some { term := some { count := 9, unit := .year }, limit := .unlimited })) =
      true ∧
    settled { year := 1979, month := 10, day := 25 } briefMember =
      some (some [true, true, true, true]) := by
  and_intros <;> rfl

/-- Where two classes meet: the first bench whom neither lot picks, or the second lot, in the class
of three years or less, have no limit; the first lot has none anyway. -/
theorem the_first_bench_in_the_class_of_three_years_or_less :
    (cell.fire { year := 1985, month := 7, day := 3 }
      { seat := .founding, brief := true, lapsed := false }).1 = "first-bench" ∧
    tenures { year := 1985, month := 7, day := 3 }
        { seat := .founding, brief := true, lapsed := false } =
      every (some { term := some { count := 9, unit := .year }, limit := .unlimited }) ∧
    (cell.fire { year := 1985, month := 7, day := 3 }
      { seat := .secondLot, brief := true, lapsed := false }).1 = "second-lot" ∧
    tenures { year := 1985, month := 7, day := 3 }
        { seat := .secondLot, brief := true, lapsed := false } =
      every (some { term := some { count := 6, unit := .year }, limit := .unlimited }) ∧
    tenures { year := 1985, month := 7, day := 3 }
        { seat := .firstLot, brief := true, lapsed := false } =
      every (some { term := some { count := 3, unit := .year }, limit := .unlimited }) := by
  and_intros <;> rfl

/-- From 25 October 1979 to 4 November 2010 every class has its branch, on the first day of each
version. -/
theorem every_class_has_its_branch_from_25_october_1979_to_4_november_2010 :
    ([{ year := 1979, month := 10, day := 25 }, { year := 1980, month := 2, day := 1 },
      { year := 1982, month := 2, day := 24 }, { year := 1985, month := 7, day := 3 },
      { year := 1994, month := 5, day := 10 }, { year := 2000, month := 6, day := 16 },
      { year := 2002, month := 5, day := 7 }, { year := 2004, month := 12, day := 30 },
      { year := 2007, month := 5, day := 26 }, { year := 2007, month := 11, day := 23 },
      { year := 2010, month := 11, day := 4 }] : List Date).all
      (fun d => members.map (fun l => (cell.fire d l).1) ==
        ["tribunal-constitucional", "three-years-or-less", "first-bench", "first-lot",
         "second-lot", "first-bench-designated-later", "tribunal-constitucional",
         "tribunal-constitucional", "tribunal-constitucional"]) = true := by
  and_intros <;> rfl

/-- From 5 November 2010 one who fills an early vacancy and one designated in a late renewal have
their branches too, on the first day of each version and in 2026, save from 31 March 2021 to 28
July 2022, when the council in office past its term has its own. -/
theorem every_class_has_its_branch_from_5_november_2010 :
    ([{ year := 2010, month := 11, day := 5 }, { year := 2013, month := 6, day := 30 },
      { year := 2021, month := 3, day := 30 }, { year := 2022, month := 7, day := 29 },
      { year := 2024, month := 8, day := 6 }, { year := 2024, month := 8, day := 22 },
      { year := 2025, month := 7, day := 31 }, day2026] : List Date).all
      (fun d => members.map (fun l => (cell.fire d l).1) ==
        ["tribunal-constitucional", "three-years-or-less", "first-bench", "first-lot",
         "second-lot", "first-bench-designated-later", "vacancy", "late-renewal",
         "tribunal-constitucional"]) = true ∧
    ([{ year := 2021, month := 3, day := 31 }, { year := 2022, month := 7, day := 28 }] :
        List Date).all
      (fun d => members.map (fun l => (cell.fire d l).1) ==
        ["tribunal-constitucional", "three-years-or-less", "first-bench", "first-lot",
         "second-lot", "first-bench-designated-later", "vacancy", "late-renewal",
         "council-in-office"]) = true := by
  and_intros <;> rfl

/-- One who fills an early vacancy serves the rest of the term, and one designated in a late renewal
nine years less the delay, from 5 November 2010: their terms are left to a person, and every other
part of the routes is the standard member's. On 4 November 2010 they have the general branch. -/
theorem a_vacancy_and_a_late_renewal_from_5_november_2010 :
    tenures { year := 2010, month := 11, day := 4 } vacancyMember = nineYears ∧
    tenures { year := 2010, month := 11, day := 4 } delayedMember = nineYears ∧
    (cell.fire { year := 2010, month := 11, day := 5 } vacancyMember).1 = "vacancy" ∧
    tenures { year := 2010, month := 11, day := 5 } vacancyMember = every none ∧
    settled { year := 2010, month := 11, day := 5 } vacancyMember =
      some (some [true, true, true, true]) ∧
    (cell.fire { year := 2010, month := 11, day := 5 } delayedMember).1 = "late-renewal" ∧
    tenures { year := 2010, month := 11, day := 5 } delayedMember = every none ∧
    (cell.fire day2026 vacancyMember).1 = "vacancy" ∧
    tenures day2026 vacancyMember = every none ∧
    tenures day2026 delayedMember = every none := by
  and_intros <;> rfl

/-- From 31 March 2021 to 28 July 2022 a council in office past its term may not propose its two:
the council's route has no steps to take or confirmation to give, and the other routes are the
standard member's. On 30 March 2021 and from 29 July 2022 the council in office proposes as any
council does. -/
theorem the_council_in_office_past_its_term_from_31_march_2021_to_28_july_2022 :
    (cell.fire { year := 2021, month := 3, day := 30 } outgoingCouncil).1 =
      "tribunal-constitucional" ∧
    confirms { year := 2021, month := 3, day := 30 } outgoingCouncil =
      some (some [true, true, true, true]) ∧
    (cell.fire { year := 2021, month := 3, day := 31 } outgoingCouncil).1 = "council-in-office" ∧
    confirms { year := 2021, month := 3, day := 31 } outgoingCouncil =
      some (some [true, true, true, false]) ∧
    tenures { year := 2021, month := 3, day := 31 } outgoingCouncil = nineYears ∧
    confirms { year := 2022, month := 7, day := 28 } outgoingCouncil =
      some (some [true, true, true, false]) ∧
    (cell.fire { year := 2022, month := 7, day := 29 } outgoingCouncil).1 =
      "tribunal-constitucional" ∧
    confirms { year := 2022, month := 7, day := 29 } outgoingCouncil =
      some (some [true, true, true, true]) := by
  and_intros <;> rfl

/-- Where the council in office past its term meets another class, from 31 March 2021 to 28 July
2022: the other class's branch answers, with the council's route as the council in office gives
it. -/
theorem the_council_in_office_with_another_class :
    (cell.fire { year := 2021, month := 3, day := 31 }
      { seat := .vacancy, brief := false, lapsed := true }).1 = "vacancy" ∧
    confirms { year := 2021, month := 3, day := 31 }
        { seat := .vacancy, brief := false, lapsed := true } =
      some (some [true, true, true, false]) ∧
    tenures { year := 2021, month := 3, day := 31 }
        { seat := .vacancy, brief := false, lapsed := true } = every none ∧
    (cell.fire { year := 2021, month := 3, day := 31 }
      { seat := .renewal, brief := true, lapsed := true }).1 = "three-years-or-less" ∧
    confirms { year := 2021, month := 3, day := 31 }
        { seat := .renewal, brief := true, lapsed := true } =
      some (some [true, true, true, false]) ∧
    tenures { year := 2021, month := 3, day := 31 }
        { seat := .renewal, brief := true, lapsed := true } =
      every (some { term := some { count := 9, unit := .year }, limit := .unlimited }) ∧
    (cell.fire { year := 2021, month := 3, day := 31 }
      { seat := .founding, brief := false, lapsed := true }).1 = "first-bench" ∧
    confirms { year := 2021, month := 3, day := 31 }
        { seat := .founding, brief := false, lapsed := true } =
      some (some [true, true, true, false]) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_outside :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovJudiciaryApexCourt
