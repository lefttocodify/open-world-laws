import OWL.World.ES.Cells.GovJudiciaryJudgeSelection.Encoding

/-!
# Spain's judge selection: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovJudiciaryJudgeSelection

open OWL OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Until the Organic Law 1/1980, every part rests on the earlier laws, which the mirror does not
hold: on the Constitution's first day and on 31 January 1980. -/
theorem the_earlier_laws_are_a_gap_until_31_january_1980 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "juez" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map (·.appoint) =
      some (.undetermined [earlier]) ∧
    (cell.standard { year := 1980, month := 1, day := 31 }).1 = "juez" ∧
    (cell.standard { year := 1980, month := 1, day := 31 }).2.value?.map (·.nominate) =
      some (.undetermined [earlier]) ∧
    (cell.standard { year := 1980, month := 1, day := 31 }).2.value?.map (·.confirm) =
      some (.undetermined [earlier]) ∧
    (cell.standard { year := 1980, month := 1, day := 31 }).2.value?.map (·.term) =
      some (.undetermined [earlier]) ∧
    (cell.standard { year := 1980, month := 1, day := 31 }).2.value?.map (·.remove) =
      some (.undetermined [earlier]) ∧
    isPartial (cell.standard { year := 1980, month := 1, day := 31 }).2 = true := by
  decide +kernel

/-- From 1 February 1980 the Consejo appoints Jueces by Real Orden, and its acts take effect at
once: no other body confirms. The other four parts rest on the earlier laws, which the Organic Law
1/1980 keeps for the regime of appointments: on its first day and on 2 July 1985. -/
theorem nobody_confirms_from_1_february_1980 :
    (cell.standard { year := 1980, month := 2, day := 1 }).1 = "juez" ∧
    (cell.standard { year := 1980, month := 2, day := 1 }).2.value?.map (·.confirm.value?) =
      some (some []) ∧
    (cell.standard { year := 1980, month := 2, day := 1 }).2.value?.map (·.appoint) =
      some (.undetermined [earlier]) ∧
    (cell.standard { year := 1985, month := 7, day := 2 }).1 = "juez" ∧
    (cell.standard { year := 1985, month := 7, day := 2 }).2.value?.map (·.confirm.value?) =
      some (some []) ∧
    (cell.standard { year := 1985, month := 7, day := 2 }).2.value?.map (·.nominate) =
      some (.undetermined [earlier]) ∧
    (cell.standard { year := 1985, month := 7, day := 2 }).2.value?.map (·.appoint) =
      some (.undetermined [earlier]) ∧
    (cell.standard { year := 1985, month := 7, day := 2 }).2.value?.map (·.term) =
      some (.undetermined [earlier]) ∧
    (cell.standard { year := 1985, month := 7, day := 2 }).2.value?.map (·.remove) =
      some (.undetermined [earlier]) ∧
    isPartial (cell.standard { year := 1985, month := 7, day := 2 }).2 = true := by
  decide +kernel

/-- On a day before the first Consejo was constituted, the earlier bodies act under the earlier
laws, and every part is a gap, from 1 February 1980 to 2 July 1985. The fact changes nothing on 31
January 1980 or on 3 July 1985. -/
theorem before_the_council_every_part_is_a_gap :
    (cell.fire { year := 1980, month := 2, day := 1 } { unconstituted := true }).1 =
      "before-the-council" ∧
    (cell.fire { year := 1980, month := 2, day := 1 } { unconstituted := true }).2.value?.map
      (·.confirm) = some (.undetermined [earlier]) ∧
    (cell.fire { year := 1985, month := 7, day := 2 } { unconstituted := true }).1 =
      "before-the-council" ∧
    (cell.fire { year := 1980, month := 1, day := 31 } { unconstituted := true }).1 = "juez" ∧
    (cell.fire { year := 1985, month := 7, day := 3 } { unconstituted := true }).1 = "juez" := by
  decide +kernel

/-- From 3 July 1985 a candidate applies to sit the open examination, whose board the Consejo
names, and the Consejo appoints, with no other body to confirm. A judge is separated only for a
cause the law sets, after the reports of the Ministerio Fiscal and the Sala de Gobierno, on the
Consejo's decision. -/
theorem candidates_apply_and_the_council_appoints_from_3_july_1985 :
    (cell.standard { year := 1985, month := 7, day := 3 }).1 = "juez" ∧
    (cell.standard { year := 1985, month := 7, day := 3 }).2.value?.map (·.nominate.value?) =
      some (some .application) ∧
    (cell.standard { year := 1985, month := 7, day := 3 }).2.value?.map (·.appoint.value?) =
      some (some [.examination .judicialCouncil, .decision .judicialCouncil]) ∧
    (cell.standard { year := 1985, month := 7, day := 3 }).2.value?.map (·.confirm.value?) =
      some (some []) ∧
    (cell.standard { year := 1985, month := 7, day := 3 }).2.value?.map (·.remove.value?) =
      some (some [.forCause [.consultation (.other "Ministerio Fiscal"),
        .consultation (.other "Sala de Gobierno"), .decision .judicialCouncil]]) := by
  decide +kernel

/-- From 3 July 1985 to the end of 1986 the age is seventy: on the Judiciary Act's first day and
on 31 December 1986. -/
theorem seventy_from_3_july_1985_to_the_end_of_1986 :
    (cell.standard { year := 1985, month := 7, day := 3 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 70 } }) ∧
    (cell.standard { year := 1986, month := 12, day := 31 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 70 } }) := by
  decide +kernel

/-- Sixty-nine in 1987, from its first day to its last. -/
theorem sixty_nine_in_1987 :
    (cell.standard { year := 1987, month := 1, day := 1 }).1 = "juez" ∧
    (cell.standard { year := 1987, month := 1, day := 1 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 69 } }) ∧
    (cell.standard { year := 1987, month := 12, day := 31 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 69 } }) := by
  decide +kernel

/-- Sixty-eight in 1988, from its first day to its last. -/
theorem sixty_eight_in_1988 :
    (cell.standard { year := 1988, month := 1, day := 1 }).1 = "juez" ∧
    (cell.standard { year := 1988, month := 1, day := 1 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 68 } }) ∧
    (cell.standard { year := 1988, month := 12, day := 31 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 68 } }) := by
  decide +kernel

/-- In January and February 1989 the age is a gap: the provision that replaced the schedule from
1 January 1989 is in the mirror only from 1 March 1989. A candidate still applies, and the Consejo
still appoints and separates. -/
theorem the_law_of_1988_is_a_gap_in_january_and_february_1989 :
    (cell.standard { year := 1989, month := 1, day := 1 }).1 = "juez" ∧
    (cell.standard { year := 1989, month := 1, day := 1 }).2.value?.map (·.term) =
      some (.undetermined [law1988]) ∧
    (cell.standard { year := 1989, month := 2, day := 28 }).2.value?.map (·.term) =
      some (.undetermined [law1988]) ∧
    (cell.standard { year := 1989, month := 2, day := 28 }).2.value?.map (·.nominate.value?) =
      some (some .application) ∧
    (cell.standard { year := 1989, month := 2, day := 28 }).2.value?.map (·.appoint.value?) =
      some (some [.examination .judicialCouncil, .decision .judicialCouncil]) ∧
    (cell.standard { year := 1989, month := 2, day := 28 }).2.value?.map (·.remove.value?) =
      some (some [.forCause [.consultation (.other "Ministerio Fiscal"),
        .consultation (.other "Sala de Gobierno"), .decision .judicialCouncil]]) ∧
    isPartial (cell.standard { year := 1989, month := 1, day := 1 }).2 = true := by
  decide +kernel

/-- Sixty-eight from 1 March 1989, the day the mirror dates the Organic Law 7/1988's first
additional provision, to 21 November 1992, the day before the Organic Law 7/1992 repealed it. -/
theorem sixty_eight_from_1_march_1989_to_21_november_1992 :
    (cell.standard { year := 1989, month := 3, day := 1 }).1 = "juez" ∧
    (cell.standard { year := 1989, month := 3, day := 1 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 68 } }) ∧
    (cell.standard { year := 1992, month := 11, day := 21 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 68 } }) ∧
    (cell.standard { year := 1992, month := 11, day := 21 }).2.value?.map (·.appoint.value?) =
      some (some [.examination .judicialCouncil, .decision .judicialCouncil]) ∧
    isPartial (cell.standard { year := 1989, month := 3, day := 1 }).2 = false := by
  decide +kernel

/-- Seventy from 22 November 1992 to 23 December 2000, the last day on which the Consejo names
the examining board. -/
theorem seventy_from_22_november_1992 :
    (cell.standard { year := 1992, month := 11, day := 22 }).1 = "juez" ∧
    (cell.standard { year := 1992, month := 11, day := 22 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 70 } }) ∧
    (cell.standard { year := 2000, month := 12, day := 23 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 70 } }) ∧
    (cell.standard { year := 2000, month := 12, day := 23 }).2.value?.map (·.appoint.value?) =
      some (some [.examination .judicialCouncil, .decision .judicialCouncil]) := by
  decide +kernel

/-- From 24 December 2000 the Comisión de Selección calls the examination, and the age is
seventy-two until the end of 2003. -/
theorem the_comision_calls_the_examination_and_seventy_two_from_24_december_2000 :
    (cell.standard { year := 2000, month := 12, day := 24 }).1 = "juez" ∧
    (cell.standard { year := 2000, month := 12, day := 24 }).2.value?.map (·.appoint.value?) =
      some (some [.examination (.other "Comisión de Selección"), .decision .judicialCouncil]) ∧
    (cell.standard { year := 2000, month := 12, day := 24 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 72 } }) ∧
    (cell.standard { year := 2003, month := 12, day := 31 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 72 } }) := by
  decide +kernel

/-- Article 388 has the Ministerio Fiscal and the Sala de Gobierno report on the file before the
Consejo resolves, and no text makes either report bind: two consultations, then the Consejo's
decision. The steps are the same on the last day that cites the first wording of article 379.2 and
on the first day that cites its second. -/
theorem two_reports_come_before_the_council_separates :
    (cell.standard { year := 2000, month := 12, day := 23 }).2.value?.map (·.remove.value?) =
      some (some [.forCause [.consultation (.other "Ministerio Fiscal"),
        .consultation (.other "Sala de Gobierno"), .decision .judicialCouncil]]) ∧
    (cell.standard { year := 2000, month := 12, day := 24 }).2.value?.map (·.remove.value?) =
      some (some [.forCause [.consultation (.other "Ministerio Fiscal"),
        .consultation (.other "Sala de Gobierno"), .decision .judicialCouncil]]) := by
  decide +kernel

/-- Seventy-one in 2004, from its first day to its last. -/
theorem seventy_one_in_2004 :
    (cell.standard { year := 2004, month := 1, day := 1 }).1 = "juez" ∧
    (cell.standard { year := 2004, month := 1, day := 1 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 71 } }) ∧
    (cell.standard { year := 2004, month := 12, day := 31 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 71 } }) := by
  decide +kernel

/-- Article 386's seventy again from 1 January 2005 to 30 September 2015. -/
theorem seventy_again_from_2005 :
    (cell.standard { year := 2005, month := 1, day := 1 }).1 = "juez" ∧
    (cell.standard { year := 2005, month := 1, day := 1 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 70 } }) ∧
    (cell.standard { year := 2015, month := 9, day := 30 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 70 } }) := by
  decide +kernel

/-- From 1 October 2015 the age is seventy-two, since a judge's request to stay binds the
Consejo. -/
theorem seventy_two_from_1_october_2015 :
    (cell.standard { year := 2015, month := 10, day := 1 }).1 = "juez" ∧
    (cell.standard { year := 2015, month := 10, day := 1 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 72 } }) := by
  decide +kernel

/-- In 2026 the answer is that of 1 October 2015. -/
theorem same_in_2026 :
    (cell.standard day2026).1 = "juez" ∧
    (cell.standard day2026).2.value?.map (·.nominate.value?) = some (some .application) ∧
    (cell.standard day2026).2.value?.map (·.appoint.value?) =
      some (some [.examination (.other "Comisión de Selección"), .decision .judicialCouncil]) ∧
    (cell.standard day2026).2.value?.map (·.confirm.value?) = some (some []) ∧
    (cell.standard day2026).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 72 } }) ∧
    (cell.standard day2026).2.value?.map (·.remove.value?) =
      some (some [.forCause [.consultation (.other "Ministerio Fiscal"),
        .consultation (.other "Sala de Gobierno"), .decision .judicialCouncil]]) := by
  decide +kernel

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  decide

end OWL.World.ES.Cells.GovJudiciaryJudgeSelection
