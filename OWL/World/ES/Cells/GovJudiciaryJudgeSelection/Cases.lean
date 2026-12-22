import OWL.World.ES.Cells.GovJudiciaryJudgeSelection.Encoding

/-!
# Spain's judge selection: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovJudiciaryJudgeSelection

open OWL OWL.Topics.Gov.Judiciary.JudgeSelection.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The facts of the standard question. -/
def standardFacts : Local :=
  { access := .entry, unconstituted := false, called := false, lapsed := false }

/-- A Juez on a day before the first Consejo was constituted. -/
def beforeConstitution : Local :=
  { access := .entry, unconstituted := true, called := false, lapsed := false }

/-- A Magistrado of the Tribunal Supremo on such a day. -/
def beforeConstitutionSupreme : Local :=
  { access := .supreme, unconstituted := true, called := false, lapsed := false }

/-- A Juez promoted to Magistrado by seniority. -/
def bySeniority : Local :=
  { access := .seniority, unconstituted := false, called := false, lapsed := false }

/-- A Juez who becomes Magistrado by the selective or specialisation tests. -/
def byTests : Local :=
  { access := .tests, unconstituted := false, called := false, lapsed := false }

/-- A Juez who becomes Magistrado by the specialisation tests in commercial law. -/
def byCommercial : Local :=
  { access := .commercial, unconstituted := false, called := false, lapsed := false }

/-- A Juez who becomes Magistrado by the specialisation tests on violence against women. -/
def byViolence : Local :=
  { access := .violence, unconstituted := false, called := false, lapsed := false }

/-- A jurist who enters as Magistrado by competition. -/
def byCompetition : Local :=
  { access := .jurist, unconstituted := false, called := false, lapsed := false }

/-- A member of the Carrera Fiscal who enters by the specialisation tests. -/
def byProsecutor : Local :=
  { access := .prosecutor, unconstituted := false, called := false, lapsed := false }

/-- A member of the Carrera Fiscal who enters by the tests that article 311.2 adds in 2019. -/
def byProsecutorWide : Local :=
  { access := .prosecutorWide, unconstituted := false, called := false, lapsed := false }

/-- A Magistrado of the Tribunal Supremo. -/
def bySupreme : Local :=
  { access := .supreme, unconstituted := false, called := false, lapsed := false }

/-- A jurist named to a Tribunal Superior de Justicia from an assembly's list of three. -/
def byAssembly : Local :=
  { access := .assembly, unconstituted := false, called := false, lapsed := false }

/-- A former judge who asks to be rehabilitated. -/
def byRehabilitation : Local :=
  { access := .rehabilitation, unconstituted := false, called := false, lapsed := false }

/-- One who lost the condition of judge by a criminal sentence and asks to be rehabilitated. -/
def bySentence : Local :=
  { access := .sentenced, unconstituted := false, called := false, lapsed := false }

/-- A candidate in an open examination called before the Judiciary Act. -/
def calledEntry : Local :=
  { access := .entry, unconstituted := false, called := true, lapsed := false }

/-- A Juez in tests called before the Judiciary Act. -/
def calledTests : Local :=
  { access := .tests, unconstituted := false, called := true, lapsed := false }

/-- A jurist in a competition called before the Judiciary Act. -/
def calledCompetition : Local :=
  { access := .jurist, unconstituted := false, called := true, lapsed := false }

/-- A Juez promoted by seniority, with the fact of an earlier call. -/
def calledSeniority : Local :=
  { access := .seniority, unconstituted := false, called := true, lapsed := false }

/-- A Juez, while the Consejo is past its term. -/
def pastTermEntry : Local :=
  { access := .entry, unconstituted := false, called := false, lapsed := true }

/-- A Juez promoted by seniority, while the Consejo is past its term. -/
def pastTermSeniority : Local :=
  { access := .seniority, unconstituted := false, called := false, lapsed := true }

/-- A Magistrado of the Tribunal Supremo, while the Consejo is past its term. -/
def pastTermSupreme : Local :=
  { access := .supreme, unconstituted := false, called := false, lapsed := true }

/-- A jurist from an assembly's list, while the Consejo is past its term. -/
def pastTermAssembly : Local :=
  { access := .assembly, unconstituted := false, called := false, lapsed := true }

/-- A former judge who asks to come back, while the Consejo is past its term. -/
def pastTermRehabilitation : Local :=
  { access := .rehabilitation, unconstituted := false, called := false, lapsed := true }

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
  and_intros <;> rfl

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
  and_intros <;> rfl

/-- On a day before the first Consejo was constituted, the earlier bodies act under the earlier
laws, and every part is a gap, from 1 February 1980 to 2 July 1985. The fact changes nothing on 31
January 1980 or on 3 July 1985. -/
theorem before_the_council_every_part_is_a_gap :
    (cell.fire { year := 1980, month := 2, day := 1 } beforeConstitution).1 =
      "before-the-council" ∧
    (cell.fire { year := 1980, month := 2, day := 1 } beforeConstitution).2.value?.map
      (·.confirm) = some (.undetermined [earlier]) ∧
    (cell.fire { year := 1985, month := 7, day := 2 } beforeConstitution).1 =
      "before-the-council" ∧
    (cell.fire { year := 1980, month := 1, day := 31 } beforeConstitution).1 = "juez" ∧
    (cell.fire { year := 1985, month := 7, day := 3 } beforeConstitution).1 = "juez" := by
  and_intros <;> rfl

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
  and_intros <;> rfl

/-- From 3 July 1985 to the end of 1986 the age is seventy: on the Judiciary Act's first day and
on 31 December 1986. -/
theorem seventy_from_3_july_1985_to_the_end_of_1986 :
    (cell.standard { year := 1985, month := 7, day := 3 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 70 } }) ∧
    (cell.standard { year := 1986, month := 12, day := 31 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 70 } }) := by
  and_intros <;> rfl

/-- Sixty-nine in 1987, from its first day to its last. -/
theorem sixty_nine_in_1987 :
    (cell.standard { year := 1987, month := 1, day := 1 }).1 = "juez" ∧
    (cell.standard { year := 1987, month := 1, day := 1 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 69 } }) ∧
    (cell.standard { year := 1987, month := 12, day := 31 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 69 } }) := by
  and_intros <;> rfl

/-- Sixty-eight in 1988, from its first day to its last. -/
theorem sixty_eight_in_1988 :
    (cell.standard { year := 1988, month := 1, day := 1 }).1 = "juez" ∧
    (cell.standard { year := 1988, month := 1, day := 1 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 68 } }) ∧
    (cell.standard { year := 1988, month := 12, day := 31 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 68 } }) := by
  and_intros <;> rfl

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
  and_intros <;> rfl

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
  and_intros <;> rfl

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
  and_intros <;> rfl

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
  and_intros <;> rfl

/-- Article 388 has the Ministerio Fiscal and the Sala de Gobierno report on the file before the
Consejo resolves, and no text makes either report bind: two consultations, then the Consejo's
decision. The steps are the same on 8 December 1994, the last day that cites the first wording of
article 379.2, on 9 December 1994, the first that cites its second, and on 23 and 24 December
2000. -/
theorem two_reports_come_before_the_council_separates :
    (cell.standard { year := 1994, month := 12, day := 8 }).2.value?.map (·.remove.value?) =
      some (some [.forCause [.consultation (.other "Ministerio Fiscal"),
        .consultation (.other "Sala de Gobierno"), .decision .judicialCouncil]]) ∧
    (cell.standard { year := 1994, month := 12, day := 9 }).2.value?.map (·.remove.value?) =
      some (some [.forCause [.consultation (.other "Ministerio Fiscal"),
        .consultation (.other "Sala de Gobierno"), .decision .judicialCouncil]]) ∧
    (cell.standard { year := 2000, month := 12, day := 23 }).2.value?.map (·.remove.value?) =
      some (some [.forCause [.consultation (.other "Ministerio Fiscal"),
        .consultation (.other "Sala de Gobierno"), .decision .judicialCouncil]]) ∧
    (cell.standard { year := 2000, month := 12, day := 24 }).2.value?.map (·.remove.value?) =
      some (some [.forCause [.consultation (.other "Ministerio Fiscal"),
        .consultation (.other "Sala de Gobierno"), .decision .judicialCouncil]]) := by
  and_intros <;> rfl

/-- Seventy-one in 2004, from its first day to its last. -/
theorem seventy_one_in_2004 :
    (cell.standard { year := 2004, month := 1, day := 1 }).1 = "juez" ∧
    (cell.standard { year := 2004, month := 1, day := 1 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 71 } }) ∧
    (cell.standard { year := 2004, month := 12, day := 31 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 71 } }) := by
  and_intros <;> rfl

/-- Article 386's seventy again from 1 January 2005 to 30 September 2015. -/
theorem seventy_again_from_2005 :
    (cell.standard { year := 2005, month := 1, day := 1 }).1 = "juez" ∧
    (cell.standard { year := 2005, month := 1, day := 1 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 70 } }) ∧
    (cell.standard { year := 2015, month := 9, day := 30 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 70 } }) := by
  and_intros <;> rfl

/-- From 1 October 2015 the age is seventy-two, since a judge's request to stay binds the
Consejo. -/
theorem seventy_two_from_1_october_2015 :
    (cell.standard { year := 2015, month := 10, day := 1 }).1 = "juez" ∧
    (cell.standard { year := 2015, month := 10, day := 1 }).2.value?.map (·.term.value?) =
      some (some { retirement := some { years := 72 } }) := by
  and_intros <;> rfl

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
  and_intros <;> rfl

/-- The versions that the classes add start on 9 December 1994, 15 January and 30 December 2004, 5
November 2009, 6 March 2010, 30 June 2013, 18 January 2019 and 31 March 2021: the Juez keeps the
general branch on each first day, and on 8 December 1994. -/
theorem the_standard_judge_keeps_the_answer_in_the_new_versions :
    [{ year := 1994, month := 12, day := 8 }, { year := 1994, month := 12, day := 9 },
      { year := 2004, month := 1, day := 15 }, { year := 2004, month := 12, day := 30 },
      { year := 2009, month := 11, day := 5 }, { year := 2010, month := 3, day := 6 },
      { year := 2013, month := 6, day := 30 }, { year := 2019, month := 1, day := 18 },
      { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d standardFacts).1) =
    ["juez", "juez", "juez", "juez", "juez", "juez", "juez", "juez", "juez"] := by
  and_intros <;> rfl

/-- From 3 July 1985 a Juez promoted to Magistrado by seniority has the class's branch in every
version: the Consejo proposes the Juez first on the list, and the King appoints by Real Decreto. -/
theorem seniority_from_3_july_1985 :
    [{ year := 1985, month := 7, day := 3 }, { year := 1987, month := 1, day := 1 },
      { year := 1988, month := 1, day := 1 }, { year := 1989, month := 1, day := 1 },
      { year := 1989, month := 3, day := 1 }, { year := 1992, month := 11, day := 22 },
      { year := 1994, month := 12, day := 9 }, { year := 2000, month := 12, day := 24 },
      { year := 2004, month := 1, day := 1 }, { year := 2004, month := 1, day := 15 },
      { year := 2004, month := 12, day := 30 }, { year := 2005, month := 1, day := 1 },
      { year := 2009, month := 11, day := 5 }, { year := 2010, month := 3, day := 6 },
      { year := 2013, month := 6, day := 30 }, { year := 2015, month := 10, day := 1 },
      { year := 2019, month := 1, day := 18 }, { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d bySeniority).1) =
    ["seniority", "seniority", "seniority", "seniority", "seniority", "seniority", "seniority",
      "seniority", "seniority", "seniority", "seniority", "seniority", "seniority", "seniority",
      "seniority", "seniority", "seniority", "seniority"] ∧
    (cell.fire { year := 1985, month := 7, day := 3 } bySeniority).2.value?.map
      (·.nominate.value?) = some (some (.only [.actor .judicialCouncil])) ∧
    (cell.fire { year := 1985, month := 7, day := 3 } bySeniority).2.value?.map
      (·.appoint.value?) = some (some [.decision .headOfState]) ∧
    (cell.fire { year := 2021, month := 3, day := 31 } bySeniority).2.value?.map
      (·.confirm.value?) = some (some []) := by
  and_intros <;> rfl

/-- From 3 July 1985 a Juez who becomes Magistrado by tests applies, sits the tests whose board the
Consejo names, and the King appoints. -/
theorem tests_from_3_july_1985 :
    [{ year := 1985, month := 7, day := 3 }, { year := 1987, month := 1, day := 1 },
      { year := 1988, month := 1, day := 1 }, { year := 1989, month := 1, day := 1 },
      { year := 1989, month := 3, day := 1 }, { year := 1992, month := 11, day := 22 },
      { year := 1994, month := 12, day := 9 }, { year := 2000, month := 12, day := 24 },
      { year := 2004, month := 1, day := 1 }, { year := 2004, month := 1, day := 15 },
      { year := 2004, month := 12, day := 30 }, { year := 2005, month := 1, day := 1 },
      { year := 2009, month := 11, day := 5 }, { year := 2010, month := 3, day := 6 },
      { year := 2013, month := 6, day := 30 }, { year := 2015, month := 10, day := 1 },
      { year := 2019, month := 1, day := 18 }, { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d byTests).1) =
    ["tests", "tests", "tests", "tests", "tests", "tests", "tests", "tests", "tests", "tests",
      "tests", "tests", "tests", "tests", "tests", "tests", "tests", "tests"] ∧
    (cell.fire { year := 1985, month := 7, day := 3 } byTests).2.value?.map
      (·.nominate.value?) = some (some .application) ∧
    (cell.fire { year := 2019, month := 1, day := 18 } byTests).2.value?.map
      (·.appoint.value?) = some (some [.examination .judicialCouncil, .decision .headOfState]) := by
  and_intros <;> rfl

/-- The specialisation tests in commercial law join the class on 5 November 2009: the day before,
the fact gives the general branch. -/
theorem commercial_tests_from_5_november_2009 :
    [{ year := 2009, month := 11, day := 4 }, { year := 2009, month := 11, day := 5 },
      { year := 2010, month := 3, day := 6 }, { year := 2013, month := 6, day := 30 },
      { year := 2015, month := 10, day := 1 }, { year := 2019, month := 1, day := 18 },
      { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d byCommercial).1) =
    ["juez", "tests", "tests", "tests", "tests", "tests", "tests"] := by
  and_intros <;> rfl

/-- The specialisation tests on violence against women join the class on 18 January 2019: the day
before, the fact gives the general branch. -/
theorem violence_tests_from_18_january_2019 :
    [{ year := 2019, month := 1, day := 17 }, { year := 2019, month := 1, day := 18 },
      { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d byViolence).1) =
    ["juez", "tests", "tests"] := by
  and_intros <;> rfl

/-- From 3 July 1985 a jurist who enters as Magistrado by competition applies, the competition
decides, and the King appoints. The board of the open examination decides it until 14 January 2004,
so the Comisión de Selección, which names that board, holds it from 24 December 2000; from 15
January 2004 the Consejo, which calls it and approves its rules. -/
theorem jurists_from_3_july_1985 :
    [{ year := 1985, month := 7, day := 3 }, { year := 1987, month := 1, day := 1 },
      { year := 1988, month := 1, day := 1 }, { year := 1989, month := 1, day := 1 },
      { year := 1989, month := 3, day := 1 }, { year := 1992, month := 11, day := 22 },
      { year := 1994, month := 12, day := 9 }, { year := 2000, month := 12, day := 24 },
      { year := 2004, month := 1, day := 1 }, { year := 2004, month := 1, day := 15 },
      { year := 2004, month := 12, day := 30 }, { year := 2005, month := 1, day := 1 },
      { year := 2009, month := 11, day := 5 }, { year := 2010, month := 3, day := 6 },
      { year := 2013, month := 6, day := 30 }, { year := 2015, month := 10, day := 1 },
      { year := 2019, month := 1, day := 18 }, { year := 2021, month := 3, day := 31 },
      { year := 2004, month := 1, day := 14 }].map
      (fun d => (cell.fire d byCompetition).1) =
    ["jurists", "jurists", "jurists", "jurists", "jurists", "jurists", "jurists", "jurists",
      "jurists", "jurists", "jurists", "jurists", "jurists", "jurists", "jurists", "jurists",
      "jurists", "jurists", "jurists"] ∧
    (cell.fire { year := 2000, month := 12, day := 23 } byCompetition).2.value?.map
      (·.appoint.value?) = some (some [.examination .judicialCouncil, .decision .headOfState]) ∧
    (cell.fire { year := 2000, month := 12, day := 24 } byCompetition).2.value?.map
      (·.appoint.value?) =
        some (some [.examination (.other "Comisión de Selección"), .decision .headOfState]) ∧
    (cell.fire { year := 2004, month := 1, day := 14 } byCompetition).2.value?.map
      (·.appoint.value?) =
        some (some [.examination (.other "Comisión de Selección"), .decision .headOfState]) ∧
    (cell.fire { year := 2004, month := 1, day := 15 } byCompetition).2.value?.map
      (·.appoint.value?) = some (some [.examination .judicialCouncil, .decision .headOfState]) := by
  and_intros <;> rfl

/-- From 9 December 1994 a member of the Carrera Fiscal may enter as Magistrado by the
specialisation tests: the day before, the fact gives the general branch. -/
theorem prosecutors_from_9_december_1994 :
    [{ year := 1994, month := 12, day := 8 }, { year := 1994, month := 12, day := 9 },
      { year := 2000, month := 12, day := 24 }, { year := 2004, month := 1, day := 1 },
      { year := 2004, month := 1, day := 15 }, { year := 2004, month := 12, day := 30 },
      { year := 2005, month := 1, day := 1 }, { year := 2009, month := 11, day := 5 },
      { year := 2010, month := 3, day := 6 }, { year := 2013, month := 6, day := 30 },
      { year := 2015, month := 10, day := 1 }, { year := 2019, month := 1, day := 18 },
      { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d byProsecutor).1) =
    ["juez", "prosecutors", "prosecutors", "prosecutors", "prosecutors", "prosecutors",
      "prosecutors", "prosecutors", "prosecutors", "prosecutors", "prosecutors", "prosecutors",
      "prosecutors"] ∧
    (cell.fire { year := 1994, month := 12, day := 9 } byProsecutor).2.value?.map
      (·.appoint.value?) = some (some [.examination .judicialCouncil, .decision .headOfState]) := by
  and_intros <;> rfl

/-- Article 311.2 opens the selective tests and the other specialisation tests to the Carrera Fiscal
on 18 January 2019: the day before, the fact gives the general branch. -/
theorem more_tests_for_prosecutors_from_18_january_2019 :
    [{ year := 2019, month := 1, day := 17 }, { year := 2019, month := 1, day := 18 },
      { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d byProsecutorWide).1) =
    ["juez", "prosecutors", "prosecutors"] := by
  and_intros <;> rfl

/-- From 3 July 1985 a Magistrado of the Tribunal Supremo has the class's branch in every version.
-/
theorem the_supreme_court_from_3_july_1985 :
    [{ year := 1985, month := 7, day := 3 }, { year := 1987, month := 1, day := 1 },
      { year := 1988, month := 1, day := 1 }, { year := 1989, month := 1, day := 1 },
      { year := 1989, month := 3, day := 1 }, { year := 1992, month := 11, day := 22 },
      { year := 1994, month := 12, day := 9 }, { year := 2000, month := 12, day := 24 },
      { year := 2004, month := 1, day := 1 }, { year := 2004, month := 1, day := 15 },
      { year := 2004, month := 12, day := 30 }, { year := 2005, month := 1, day := 1 },
      { year := 2009, month := 11, day := 5 }, { year := 2010, month := 3, day := 6 },
      { year := 2013, month := 6, day := 30 }, { year := 2015, month := 10, day := 1 },
      { year := 2019, month := 1, day := 18 }, { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d bySupreme).1) =
    ["supreme-court", "supreme-court", "supreme-court", "supreme-court", "supreme-court",
      "supreme-court", "supreme-court", "supreme-court", "supreme-court", "supreme-court",
      "supreme-court", "supreme-court", "supreme-court", "supreme-court", "supreme-court",
      "supreme-court", "supreme-court", "supreme-court"] := by
  and_intros <;> rfl

/-- Until 29 December 2004 no text sets how the Consejo settles its proposal, so the Consejo is the
mover and the King's decision the one step. From 30 December 2004 the plenary votes by three fifths
of all its members, and no text says who puts the names before it. -/
theorem the_council_proposes_the_supreme_court_until_29_december_2004 :
    [{ year := 2004, month := 12, day := 29 }, { year := 2004, month := 12, day := 30 }].map
      (fun d => (cell.fire d bySupreme).1) =
    ["supreme-court", "supreme-court"] ∧
    (cell.fire { year := 2004, month := 12, day := 29 } bySupreme).2.value?.map
      (·.nominate.value?) = some (some (.only [.actor .judicialCouncil])) ∧
    (cell.fire { year := 2004, month := 12, day := 29 } bySupreme).2.value?.map
      (·.appoint.value?) = some (some [.decision .headOfState]) ∧
    (cell.fire { year := 2004, month := 12, day := 30 } bySupreme).2.value?.map
      (·.nominate) = some (.noRule searches [fifths2004, supremeList2004]) ∧
    (cell.fire { year := 2004, month := 12, day := 30 } bySupreme).2.value?.map
      (·.appoint.value?) =
        some (some [.vote .judicialCouncil [allFifths], .decision .headOfState]) := by
  and_intros <;> rfl

/-- On 6 March 2010 the Consejo's regulation on discretionary posts, which the mirror does not hold,
makes who puts the names a gap; on 30 June 2013 the three fifths end, and the whole route is a gap
until an open call and three fifths of the members present from 18 January 2019. -/
theorem the_supreme_court_from_6_march_2010_to_18_january_2019 :
    [{ year := 2010, month := 3, day := 5 }, { year := 2010, month := 3, day := 6 },
      { year := 2013, month := 6, day := 29 }, { year := 2013, month := 6, day := 30 },
      { year := 2019, month := 1, day := 17 }, { year := 2019, month := 1, day := 18 }].map
      (fun d => (cell.fire d bySupreme).1) =
    ["supreme-court", "supreme-court", "supreme-court", "supreme-court", "supreme-court",
      "supreme-court"] ∧
    (cell.fire { year := 2010, month := 3, day := 5 } bySupreme).2.value?.map
      (·.nominate) = some (.noRule searches [fifths2004, supremeList2004]) ∧
    (cell.fire { year := 2010, month := 3, day := 6 } bySupreme).2.value?.map
      (·.nominate) = some (.undetermined [rules2010]) ∧
    (cell.fire { year := 2013, month := 6, day := 29 } bySupreme).2.value?.map
      (·.appoint.value?) =
        some (some [.vote .judicialCouncil [allFifths], .decision .headOfState]) ∧
    (cell.fire { year := 2013, month := 6, day := 30 } bySupreme).2.value?.map
      (·.appoint) = some (.undetermined [rules2010]) ∧
    (cell.fire { year := 2019, month := 1, day := 17 } bySupreme).2.value?.map
      (·.appoint) = some (.undetermined [rules2010]) ∧
    (cell.fire { year := 2019, month := 1, day := 18 } bySupreme).2.value?.map
      (·.nominate.value?) = some (some .application) ∧
    (cell.fire { year := 2019, month := 1, day := 18 } bySupreme).2.value?.map
      (·.appoint.value?) =
        some (some [.vote .judicialCouncil [presentFifths], .decision .headOfState]) := by
  and_intros <;> rfl

/-- From 31 March 2021 a Consejo past its term may not propose a Magistrado of the Tribunal Supremo;
the day before, the fact changes nothing. The term is still any judge's. -/
theorem a_council_past_its_term_does_not_propose_the_supreme_court :
    [{ year := 2021, month := 3, day := 30 }, { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d pastTermSupreme).1) =
    ["supreme-court", "lapsed-supreme-court"] ∧
    (cell.fire { year := 2021, month := 3, day := 31 } pastTermSupreme).2.value?.map
      (·.appoint.value?) = some none ∧
    (cell.fire { year := 2021, month := 3, day := 31 } pastTermSupreme).2.value?.map
      (·.term) = (cell.standard { year := 2021, month := 3, day := 31 }).2.value?.map (·.term) := by
  and_intros <;> rfl

/-- From 3 July 1985 a jurist named to a Tribunal Superior de Justicia from an assembly's list has
the class's branch in every version: the assembly presents three, the Consejo proposes one, and the
King appoints. -/
theorem the_assembly_list_from_3_july_1985 :
    [{ year := 1985, month := 7, day := 3 }, { year := 1987, month := 1, day := 1 },
      { year := 1988, month := 1, day := 1 }, { year := 1989, month := 1, day := 1 },
      { year := 1989, month := 3, day := 1 }, { year := 1992, month := 11, day := 22 },
      { year := 1994, month := 12, day := 9 }, { year := 2000, month := 12, day := 24 },
      { year := 2004, month := 1, day := 1 }, { year := 2004, month := 1, day := 15 },
      { year := 2004, month := 12, day := 30 }, { year := 2005, month := 1, day := 1 },
      { year := 2009, month := 11, day := 5 }, { year := 2010, month := 3, day := 6 },
      { year := 2013, month := 6, day := 30 }, { year := 2015, month := 10, day := 1 },
      { year := 2019, month := 1, day := 18 }, { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d byAssembly).1) =
    ["assembly-list", "assembly-list", "assembly-list", "assembly-list", "assembly-list",
      "assembly-list", "assembly-list", "assembly-list", "assembly-list", "assembly-list",
      "assembly-list", "assembly-list", "assembly-list", "assembly-list", "assembly-list",
      "assembly-list", "assembly-list", "assembly-list"] ∧
    (cell.fire { year := 1985, month := 7, day := 3 } byAssembly).2.value?.map
      (·.nominate.value?) = some (some (.only [.actor .regions])) ∧
    (cell.fire { year := 2021, month := 3, day := 31 } byAssembly).2.value?.map
      (·.appoint.value?) = some (some [.decision .judicialCouncil, .decision .headOfState]) := by
  and_intros <;> rfl

/-- From 31 March 2021, whether a Consejo past its term may propose a jurist from an assembly's list
is left to a person; the day before, the fact changes nothing. -/
theorem a_council_past_its_term_and_the_assembly_list :
    [{ year := 2021, month := 3, day := 30 }, { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d pastTermAssembly).1) =
    ["assembly-list", "lapsed-assembly-list"] ∧
    (cell.fire { year := 2021, month := 3, day := 31 } pastTermAssembly).2.value?.map
      (·.appoint) = some (.undetermined [listPastTerm]) := by
  and_intros <;> rfl

/-- From 3 July 1985 a former judge asks to be rehabilitated, and the Consejo decides after the
reports of the Ministerio Fiscal and the Sala de Gobierno, with no other body to confirm. -/
theorem rehabilitation_from_3_july_1985 :
    [{ year := 1985, month := 7, day := 3 }, { year := 1987, month := 1, day := 1 },
      { year := 1988, month := 1, day := 1 }, { year := 1989, month := 1, day := 1 },
      { year := 1989, month := 3, day := 1 }, { year := 1992, month := 11, day := 22 },
      { year := 1994, month := 12, day := 9 }, { year := 2000, month := 12, day := 24 },
      { year := 2004, month := 1, day := 1 }, { year := 2004, month := 1, day := 15 },
      { year := 2004, month := 12, day := 30 }, { year := 2005, month := 1, day := 1 },
      { year := 2009, month := 11, day := 5 }, { year := 2010, month := 3, day := 6 },
      { year := 2013, month := 6, day := 30 }, { year := 2015, month := 10, day := 1 },
      { year := 2019, month := 1, day := 18 }, { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d byRehabilitation).1) =
    ["rehabilitation", "rehabilitation", "rehabilitation", "rehabilitation", "rehabilitation",
      "rehabilitation", "rehabilitation", "rehabilitation", "rehabilitation", "rehabilitation",
      "rehabilitation", "rehabilitation", "rehabilitation", "rehabilitation", "rehabilitation",
      "rehabilitation", "rehabilitation", "rehabilitation"] ∧
    (cell.fire { year := 1985, month := 7, day := 3 } byRehabilitation).2.value?.map
      (·.appoint.value?) = some (some [.consultation (.other "Ministerio Fiscal"),
        .consultation (.other "Sala de Gobierno"), .decision .judicialCouncil]) ∧
    (cell.fire { year := 1985, month := 7, day := 3 } byRehabilitation).2.value?.map
      (·.confirm.value?) = some (some []) := by
  and_intros <;> rfl

/-- From 9 December 1994 one who lost the condition of judge by a criminal sentence may ask to be
rehabilitated too: the day before, the fact gives the general branch. -/
theorem rehabilitation_after_a_sentence_from_9_december_1994 :
    [{ year := 1994, month := 12, day := 8 }, { year := 1994, month := 12, day := 9 },
      { year := 2000, month := 12, day := 24 }, { year := 2004, month := 1, day := 1 },
      { year := 2004, month := 1, day := 15 }, { year := 2004, month := 12, day := 30 },
      { year := 2005, month := 1, day := 1 }, { year := 2009, month := 11, day := 5 },
      { year := 2010, month := 3, day := 6 }, { year := 2013, month := 6, day := 30 },
      { year := 2015, month := 10, day := 1 }, { year := 2019, month := 1, day := 18 },
      { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d bySentence).1) =
    ["juez", "rehabilitation", "rehabilitation", "rehabilitation", "rehabilitation",
      "rehabilitation", "rehabilitation", "rehabilitation", "rehabilitation", "rehabilitation",
      "rehabilitation", "rehabilitation", "rehabilitation"] := by
  and_intros <;> rfl

/-- From 31 March 2021, whether a Consejo past its term may grant a rehabilitation is left to a
person; the day before, the fact changes nothing. -/
theorem a_council_past_its_term_and_rehabilitation :
    [{ year := 2021, month := 3, day := 30 }, { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d pastTermRehabilitation).1) =
    ["rehabilitation", "lapsed-rehabilitation"] ∧
    (cell.fire { year := 2021, month := 3, day := 31 } pastTermRehabilitation).2.value?.map
      (·.appoint) = some (.undetermined [rehabilitationPastTerm]) := by
  and_intros <;> rfl

/-- Tests and competitions called before 3 July 1985 are decided by the body the earlier laws named,
so the open examination, the tests and the competition called then are a gap in every version; a
fact of an earlier call does not reach a promotion by seniority. -/
theorem called_before_the_judiciary_act :
    [{ year := 1985, month := 7, day := 3 }, { year := 1987, month := 1, day := 1 },
      { year := 1988, month := 1, day := 1 }, { year := 1989, month := 1, day := 1 },
      { year := 1989, month := 3, day := 1 }, { year := 1992, month := 11, day := 22 },
      { year := 1994, month := 12, day := 9 }, { year := 2000, month := 12, day := 24 },
      { year := 2004, month := 1, day := 1 }, { year := 2004, month := 1, day := 15 },
      { year := 2004, month := 12, day := 30 }, { year := 2005, month := 1, day := 1 },
      { year := 2009, month := 11, day := 5 }, { year := 2010, month := 3, day := 6 },
      { year := 2013, month := 6, day := 30 }, { year := 2015, month := 10, day := 1 },
      { year := 2019, month := 1, day := 18 }, { year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d calledEntry).1) =
    ["called-before-1985", "called-before-1985", "called-before-1985", "called-before-1985",
      "called-before-1985", "called-before-1985", "called-before-1985", "called-before-1985",
      "called-before-1985", "called-before-1985", "called-before-1985", "called-before-1985",
      "called-before-1985", "called-before-1985", "called-before-1985", "called-before-1985",
      "called-before-1985", "called-before-1985"] ∧
    (cell.fire { year := 1985, month := 7, day := 3 } calledTests).1 = "called-before-1985" ∧
    (cell.fire { year := 2021, month := 3, day := 31 } calledCompetition).1 =
      "called-before-1985" ∧
    (cell.fire { year := 1985, month := 7, day := 3 } calledSeniority).1 = "seniority" ∧
    (cell.fire { year := 1985, month := 7, day := 3 } calledEntry).2.value?.map (·.appoint) =
      some (.undetermined [earlier]) := by
  and_intros <;> rfl

/-- From 1 February 1980 to 2 July 1985 a Magistrado's appointment is the Consejo's agreement that
the King signs, and the plenary appoints the Magistrados of the Tribunal Supremo; a day before the
first Consejo was constituted is a gap for both. -/
theorem the_classes_of_1980 :
    [{ year := 1980, month := 1, day := 31 }, { year := 1980, month := 2, day := 1 },
      { year := 1985, month := 7, day := 2 }, { year := 1985, month := 7, day := 3 }].map
      (fun d => (cell.fire d bySeniority).1) =
    ["juez", "magistrate", "magistrate", "seniority"] ∧
    (cell.fire { year := 1980, month := 2, day := 1 } byCompetition).1 = "magistrate" ∧
    (cell.fire { year := 1980, month := 2, day := 1 } bySeniority).2.value?.map (·.appoint) =
      some (.undetermined [magistrates1980]) ∧
    (cell.fire { year := 1980, month := 1, day := 31 } bySupreme).1 = "juez" ∧
    (cell.fire { year := 1980, month := 2, day := 1 } bySupreme).1 = "supreme-court" ∧
    (cell.fire { year := 1985, month := 7, day := 2 } bySupreme).2.value?.map
      (·.appoint.value?) = some (some [.decision .judicialCouncil, .decision .headOfState]) ∧
    (cell.fire { year := 1985, month := 7, day := 2 } bySupreme).2.value?.map (·.nominate) =
      some (.undetermined [accepted1980]) ∧
    (cell.fire { year := 1980, month := 2, day := 1 } beforeConstitutionSupreme).1 =
      "before-the-council" := by
  and_intros <;> rfl

/-- Each class from 3 July 1985 retires at the age, and is removed in the way, of any judge on the
day: the same as the standard answer on 3 July 1985, in January 1989, on 30 December 2004 and on 31
March 2021. -/
theorem every_class_retires_and_is_removed_as_any_judge :
    [{ year := 1985, month := 7, day := 3 }].map
      (fun d => (cell.fire d byAssembly).1) =
    ["assembly-list"] ∧
    (cell.fire { year := 1985, month := 7, day := 3 } bySeniority).2.value?.map (·.term) =
      (cell.standard { year := 1985, month := 7, day := 3 }).2.value?.map (·.term) ∧
    (cell.fire { year := 1989, month := 1, day := 1 } byTests).2.value?.map (·.term) =
      (cell.standard { year := 1989, month := 1, day := 1 }).2.value?.map (·.term) ∧
    (cell.fire { year := 2004, month := 12, day := 30 } bySupreme).2.value?.map (·.term) =
      (cell.standard { year := 2004, month := 12, day := 30 }).2.value?.map (·.term) ∧
    (cell.fire { year := 2021, month := 3, day := 31 } byRehabilitation).2.value?.map
      (·.term) = (cell.standard { year := 2021, month := 3, day := 31 }).2.value?.map (·.term) ∧
    (cell.fire { year := 1994, month := 12, day := 8 } byCompetition).2.value?.map
      (·.remove) = (cell.standard { year := 1994, month := 12, day := 8 }).2.value?.map
      (·.remove) ∧
    (cell.fire { year := 1994, month := 12, day := 9 } byProsecutor).2.value?.map
      (·.remove) = (cell.standard { year := 1994, month := 12, day := 9 }).2.value?.map
      (·.remove) := by
  and_intros <;> rfl

/-- From 31 March 2021 a Consejo past its term still takes part in the selection of judges and
decides regulated promotions: a Juez and a Juez promoted by seniority keep their branches. -/
theorem a_council_past_its_term_changes_nothing_for_the_other_routes :
    [{ year := 2021, month := 3, day := 31 }].map
      (fun d => (cell.fire d pastTermEntry).1) =
    ["juez"] ∧
    (cell.fire { year := 2021, month := 3, day := 31 } pastTermSeniority).1 = "seniority" := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovJudiciaryJudgeSelection
