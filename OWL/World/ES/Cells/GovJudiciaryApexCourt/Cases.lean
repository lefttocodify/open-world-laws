import OWL.World.ES.Cells.GovJudiciaryApexCourt.Encoding

/-!
# Spain's apex court: cases

Each case is a theorem that the kernel checks. The routes come in the order of article 159.1:
the Congress, the Senate, the Government and the council.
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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
  decide +kernel

/-- Article 127 in its wording of 7 May 2002, from its first day, which writes the share in
figures. -/
theorem article_127_in_its_wording_of_7_may_2002 :
    (cell.standard { year := 2002, month := 5, day := 7 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 2002, month := 5, day := 7 } =
      some (some [congressGroups1982, senateGroups2002, government1979, councilVote2002]) ∧
    routesOn { year := 2004, month := 12, day := 29 } =
      some (some [congressGroups1982, senateGroups2002, government1979, councilVote2002]) ∧
    councilVote2002.appointment.appoint = .determined [councilVote, king] [c159, j127y2002] := by
  decide +kernel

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
  decide +kernel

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
  decide +kernel

/-- From 23 November 2007 the Comisión de Nombramientos puts as many candidates as seats before
the Senate, and may add others where the assemblies presented too few. -/
theorem the_comision_de_nombramientos_from_23_november_2007 :
    (cell.standard { year := 2007, month := 11, day := 23 }).1 = "tribunal-constitucional" ∧
    routesOn { year := 2007, month := 11, day := 23 } =
      some (some [congressGroups2007, senateCommittee2007, government2007, councilVote2007]) ∧
    routesOn { year := 2013, month := 6, day := 29 } =
      some (some [congressGroups2007, senateCommittee2007, government2007, councilVote2007]) ∧
    senateCommittee2007.appointment.nominate.value? =
      some (.only [.actor .regions, .actor (.other "Comisión de Nombramientos")]) ∧
    senateCommittee2007.appointment.appoint.value? =
      some [.decision (.other "Comisión de Nombramientos"),
            .vote .upperChamber [{ share := { num := 3, den := 5 }, base := .allMembers,
                                   bound := .atLeast }],
            .decision .headOfState] := by
  decide +kernel

/-- From 30 June 2013 article 599 asks the council for three fifths and does not say of whom, so
its route's appointment is left to a person, and nothing else is. -/
theorem the_base_of_the_council_three_fifths_is_left_to_a_person_from_30_june_2013 :
    routesOn { year := 2013, month := 6, day := 30 } =
      some (some [congressGroups2013, senateCommittee2013, government2013, councilBase2013]) ∧
    routesOn { year := 2024, month := 8, day := 5 } =
      some (some [congressGroups2013, senateCommittee2013, government2013, councilBase2013]) ∧
    councilBase2013.appointment.nominate = .noRule searches [j599y2013] ∧
    councilBase2013.appointment.appoint = .undetermined [base2013] ∧
    humanPoints (cell.standard { year := 2013, month := 6, day := 30 }).2 = [base2013] ∧
    termsOn { year := 2013, month := 6, day := 30 } = nineYears := by
  decide +kernel

/-- From 6 to 21 August 2024 the mirror holds no wording of article 599, so the council's route is
a gap on those days. -/
theorem the_days_the_mirror_marks_article_599_as_not_held_are_a_gap :
    routesOn { year := 2024, month := 8, day := 6 } =
      some (some [congressGroups2013, senateCommittee2013, government2013, councilGap2024]) ∧
    routesOn { year := 2024, month := 8, day := 21 } =
      some (some [congressGroups2013, senateCommittee2013, government2013, councilGap2024]) ∧
    councilGap2024.appointment.nominate = .undetermined [marker599] ∧
    councilGap2024.appointment.appoint = .undetermined [marker599] ∧
    humanPoints (cell.standard { year := 2024, month := 8, day := 6 }).2 = [] := by
  decide +kernel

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
  decide +kernel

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
  decide +kernel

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
     seatsOn { year := 2013, month := 6, day := 30 },
     seatsOn { year := 2024, month := 8, day := 6 },
     seatsOn { year := 2024, month := 8, day := 22 },
     seatsOn day2026] =
      [seats, seats, seats, seats, seats, seats, seats, seats, seats, seats, seats, seats, seats,
       seats, seats, seats] := by
  decide +kernel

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
  decide +kernel

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_outside :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  decide

end OWL.World.ES.Cells.GovJudiciaryApexCourt
