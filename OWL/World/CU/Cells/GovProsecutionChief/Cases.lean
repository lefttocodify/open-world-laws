import OWL.World.CU.Cells.GovProsecutionChief.Encoding

/-!
# Cuba's chief prosecutor: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovProsecutionChief

open OWL OWL.Topics.Gov.Prosecution.Chief.V1

/-- The first day of the Ley No. 4 of 1977, and of the cell. -/
def firstOf4 : Date := { year := 1977, month := 8, day := 12 }

/-- The day before the reform of the Constitution of 1976. -/
def lastBeforeReform : Date := { year := 1992, month := 7, day := 12 }

/-- The first day of that reform. -/
def firstOfReform : Date := { year := 1992, month := 7, day := 13 }

/-- The day before the Ley No. 75. -/
def lastBefore75 : Date := { year := 1995, month := 2, day := 23 }

/-- The first day of the Ley No. 75. -/
def firstOf75 : Date := { year := 1995, month := 2, day := 24 }

/-- The day before the Assembly's Reglamento of 1996. -/
def lastBefore1996 : Date := { year := 1996, month := 12, day := 26 }

/-- The first day of the Assembly's Reglamento of 1996. -/
def firstOf1996 : Date := { year := 1996, month := 12, day := 27 }

/-- The last day of Book Two of the Ley No. 4. -/
def lastOf4 : Date := { year := 1997, month := 12, day := 31 }

/-- The first day of the Ley No. 83 of 1997. -/
def firstOf83 : Date := { year := 1998, month := 1, day := 1 }

/-- The day before the Reglamento of the Ley No. 83. -/
def lastBeforeReglamento : Date := { year := 1998, month := 12, day := 17 }

/-- The first day of the Reglamento of the Ley No. 83. -/
def firstOfReglamento : Date := { year := 1998, month := 12, day := 18 }

/-- The day before the Constitution of 2019, the last day of the Constitution of 1976. -/
def lastOf83Alone : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def firstOfConstitution : Date := { year := 2019, month := 4, day := 10 }

/-- The day before the Ley No. 131/2019 came into force. -/
def lastBefore131 : Date := { year := 2020, month := 1, day := 15 }

/-- The first day of the Ley No. 131/2019. -/
def firstOf131 : Date := { year := 2020, month := 1, day := 16 }

/-- The day before the Ley No. 136/2020 came into force. -/
def lastBefore136 : Date := { year := 2020, month := 12, day := 23 }

/-- The first day of the Ley No. 136/2020. -/
def firstOf136 : Date := { year := 2020, month := 12, day := 24 }

/-- The last day of the Ley No. 83. -/
def lastOf83 : Date := { year := 2023, month := 5, day := 9 }

/-- The first day of the Ley 160/2022. -/
def firstOf160 : Date := { year := 2023, month := 5, day := 10 }

/-- The day before the Reglamento of the Ley 160/2022. -/
def lastBefore679 : Date := { year := 2023, month := 10, day := 18 }

/-- The first day of the Reglamento of the Ley 160/2022. -/
def firstOf679 : Date := { year := 2023, month := 10, day := 19 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Today the Assembly elects the Fiscal General on the proposal of the President of the Republic,
no other body confirms, and no text sets a term. -/
theorem the_assembly_elects_the_head_today :
    (cell.standard day2026).1 = "elected-by-assembly" ∧
    (cell.standard day2026).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) ∧
    (cell.standard day2026).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.standard day2026).2.value?.map (·.appointment.confirm.value?) =
      some (some []) ∧
    (cell.standard day2026).2.value?.map (·.appointment.term) =
      some (.noRule termSearches679 [f22, f72]) := by
  and_intros <;> rfl

/-- Today only the Assembly removes the Fiscal General, for any reason, by more than half of the
valid votes with more than half of the deputies present, on the proposal of the President of the
Republic. -/
theorem only_the_assembly_removes_the_head_today :
    (cell.standard day2026).2.value?.map (·.appointment.remove.value?) =
      some (some [.atWill
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) := by
  and_intros <;> rfl

/-- Today, whether the National Assembly gives the Fiscal General general instructions beside the
President of the Republic is left to a person, and so is whether one may concern a particular
case. -/
theorem instructions_need_a_person_today :
    (cell.standard day2026).2.value?.map (·.general) =
      some (.undetermined [assembly679]) ∧
    (cell.standard day2026).2.value?.map (·.inCase) =
      some (.undetermined [singleCase679, assembly679]) := by
  and_intros <;> rfl

/-- On the first day of the Ley No. 83 the Constitution of 1976 and the Ley No. 83 have the Assembly
elect the Fiscal General, on the proposal of the president of the Consejo de Estado, who is the head
of state, and no text sets a term. -/
theorem the_head_on_the_first_day_of_law_83 :
    (cell.standard firstOf83).1 = "elected-by-assembly" ∧
    (cell.standard firstOf83).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) ∧
    (cell.standard firstOf83).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.standard firstOf83).2.value?.map (·.appointment.confirm.value?) =
      some (some []) ∧
    (cell.standard firstOf83).2.value?.map (·.appointment.term) =
      some (.noRule termSearches1976 [e129, l34]) := by
  and_intros <;> rfl

/-- Until the Constitution of 2019, whether the Assembly instructs the Fiscal General beside the
Consejo de Estado is left to a person, and so is whether instructions may concern a particular case.
-/
theorem instructions_need_a_person_until_2019 :
    (cell.standard firstOf83).1 = "elected-by-assembly" ∧
    (cell.standard firstOf83).2.value?.map (·.general) =
      some (.undetermined [assembly1998, reglamento1978]) ∧
    (cell.standard lastOf83Alone).2.value?.map (·.general) =
      some (.undetermined [assemblySince1998]) ∧
    (cell.standard lastOf83Alone).2.value?.map (·.inCase) =
      some (.undetermined [assemblySince1998, singleCaseSince1998]) := by
  and_intros <;> rfl

/-- The Reglamento of the Ley No. 83 takes the place of a gap: from its first day the point on
instructions in a particular case rests on its words. -/
theorem the_reglamento_changes_what_is_open :
    (cell.standard lastBeforeReglamento).2.value?.map (·.inCase) =
      some (.undetermined [assembly1998, singleCase, reglamento1978]) ∧
    (cell.standard firstOfReglamento).1 = "elected-by-assembly" ∧
    (cell.standard firstOfReglamento).2.value?.map (·.inCase) =
      some (.undetermined [assemblySince1998, singleCaseSince1998]) ∧
    (cell.standard firstOfReglamento).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) ∧
    (cell.standard firstOfReglamento).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) := by
  and_intros <;> rfl

/-- On the last day of the Constitution of 1976 the Assembly elects the Fiscal General and no text
sets a term. Whether the Consejo de Estado could revoke them too, between two sessions of the
Assembly, is left to a person. -/
theorem the_removal_needs_a_person_until_2019 :
    (cell.standard lastOf83Alone).1 = "elected-by-assembly" ∧
    (cell.standard lastOf83Alone).2.value?.map (·.appointment.term) =
      some (.noRule termSearches1976 [e129, l34]) ∧
    (cell.standard lastOf83Alone).2.value?.map (·.appointment.remove) =
      some (.undetermined [councilRevokes]) := by
  and_intros <;> rfl

/-- The day before the Ley No. 4 is outside the cell. -/
theorem the_day_before_is_outside :
    (cell.standard { year := 1977, month := 8, day := 11 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1977, month := 8, day := 11 }).2 = true := by
  and_intros <;> rfl

/-- On the cell's first day the Assembly elects the Fiscal General for five years, on the proposal
of the president of the Consejo de Estado, who is the head of state. Whether that council could
revoke between two sessions is left to a person, and who else instructs is a gap. -/
theorem the_head_on_the_first_day :
    (cell.standard firstOf4).1 = "elected-by-assembly" ∧
    (cell.standard firstOf4).2.value?.map (·.appointment.nominate) =
      some (.determined (.only [.actor .headOfState]) [a119, k72]) ∧
    (cell.standard firstOf4).2.value?.map (·.appointment.appoint) =
      some (.determined [.elect .legislature] [k73, k132, a119]) ∧
    (cell.standard firstOf4).2.value?.map (·.appointment.confirm) =
      some (.determined [] [k132, a119]) ∧
    (cell.standard firstOf4).2.value?.map (·.appointment.term) =
      some (.determined { term := some { count := 5, unit := .year } } [k132, a120]) ∧
    (cell.standard firstOf4).2.value?.map (·.appointment.remove) =
      some (.undetermined [councilRevokes1977]) ∧
    (cell.standard firstOf4).2.value?.map (·.general) =
      some (.undetermined [assemblyRules, reglamento1978]) ∧
    (cell.standard firstOf4).2.value?.map (·.inCase) =
      some (.undetermined [singleCase1977, assemblyRules, reglamento1978]) := by
  and_intros <;> rfl

/-- The reform of 13 July 1992 changes no answer on an ordinary day: the Constitution of 1976 has
the same rules before and after it, under other numbers. -/
theorem the_reform_of_1992 :
    (cell.standard lastBeforeReform).2.value?.map
        (·.appointment.nominate) =
      some (.determined (.only [.actor .headOfState]) [a119, k72]) ∧
    (cell.standard lastBeforeReform).2.value?.map
        (·.appointment.remove) =
      some (.undetermined [councilRevokes1977]) ∧
    (cell.standard firstOfReform).1 =
      "elected-by-assembly" ∧
    (cell.standard firstOfReform).2.value?.map
        (·.appointment.nominate) =
      some (.determined (.only [.actor .headOfState]) [a119, e74]) ∧
    (cell.standard firstOfReform).2.value?.map
        (·.appointment.appoint) =
      some (.determined [.elect .legislature] [e75, e129, a119]) ∧
    (cell.standard firstOfReform).2.value?.map
        (·.appointment.confirm.value?) =
      some (some []) ∧
    (cell.standard firstOfReform).2.value?.map
        (·.appointment.term) =
      some (.determined { term := some { count := 5, unit := .year } } [a120]) ∧
    (cell.standard firstOfReform).2.value?.map
        (·.appointment.remove) =
      some (.undetermined [councilRevokes1992]) ∧
    (cell.standard firstOfReform).2.value?.map
        (·.general) =
      some (.undetermined [assemblyRules, reglamento1978]) ∧
    (cell.standard firstOfReform).2.value?.map
        (·.inCase) =
      some (.undetermined [singleCase1992, assemblyRules, reglamento1978]) ∧
    (cell.standard lastBefore75).2.value?.map
        (·.appointment.term) =
      some (.determined { term := some { count := 5, unit := .year } } [a120]) := by
  and_intros <;> rfl

/-- The Ley No. 75 changes nothing on an ordinary day. The Assembly's Reglamento of 1996 takes the
place of a gap: whether the Assembly instructs too is left to a person from its first day. -/
theorem the_assembly_rules_of_1996 :
    (cell.standard firstOf75).1 =
      "elected-by-assembly" ∧
    (cell.standard firstOf75).2.value?.map
        (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) ∧
    (cell.standard firstOf75).2.value?.map
        (·.appointment.term) =
      some (.determined { term := some { count := 5, unit := .year } } [a120]) ∧
    (cell.standard lastBefore1996).2.value?.map
        (·.general) =
      some (.undetermined [assemblyRules, reglamento1978]) ∧
    (cell.standard firstOf1996).1 =
      "elected-by-assembly" ∧
    (cell.standard firstOf1996).2.value?.map
        (·.general) =
      some (.undetermined [assembly1996, reglamento1978]) ∧
    (cell.standard firstOf1996).2.value?.map
        (·.inCase) =
      some (.undetermined [assembly1996, singleCase1992, reglamento1978]) ∧
    (cell.standard firstOf1996).2.value?.map
        (·.appointment.remove) =
      some (.undetermined [councilRevokes1992]) := by
  and_intros <;> rfl

/-- The term of five years ends with the Ley No. 4: a Fiscal General elected from the next day on
has none. -/
theorem the_term_ends_with_law_4 :
    (cell.standard lastOf4).2.value?.map
        (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) ∧
    (cell.standard lastOf4).2.value?.map
        (·.appointment.term) =
      some (.determined { term := some { count := 5, unit := .year } } [a120]) ∧
    (cell.standard firstOf83).2.value?.map
        (·.appointment.term) =
      some (.noRule termSearches1976 [e129, l34]) := by
  and_intros <;> rfl

/-- In a war or an emergency before the Ley No. 83, who elects, removes and instructs the Fiscal
General is open, on the texts of each day. The term is that of an ordinary day. -/
theorem an_exceptional_situation_before_1998 :
    (cell.fire firstOf4 { exceptional := true, holder := .elected }).1 =
      "exceptional-situation" ∧
    (cell.fire firstOf4 { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [specialRules1977]) ∧
    (cell.fire firstOf4 { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.term) =
      some (.determined { term := some { count := 5, unit := .year } } [k132, a120]) ∧
    (cell.fire lastBeforeReform { exceptional := true, holder := .byCouncil }).1 =
      "exceptional-situation" ∧
    (cell.fire lastBeforeReform { exceptional := true, holder := .byCouncil }).2.value?.map
        (·.general) =
      some (.undetermined [assemblyRules, reglamento1978, specialRules1977]) ∧
    (cell.fire firstOfReform { exceptional := true, holder := .elected }).1 =
      "exceptional-situation" ∧
    (cell.fire firstOfReform { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.remove) =
      some (.undetermined [situation1992, specialRules1992]) ∧
    (cell.fire lastBefore75 { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.term) =
      some (.determined { term := some { count := 5, unit := .year } } [a120]) ∧
    (cell.fire firstOf75 { exceptional := true, holder := .keptBefore1992 }).1 =
      "exceptional-situation" ∧
    (cell.fire firstOf75 { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.nominate) =
      some (.undetermined [situation1995, specialRules]) ∧
    (cell.fire firstOf75 { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.term) =
      some (.determined { term := some { count := 5, unit := .year } } [a120]) ∧
    (cell.fire lastOf4 { exceptional := true, holder := .elected }).1 =
      "exceptional-situation" ∧
    (cell.fire lastOf4 { exceptional := true, holder := .elected }).2.value?.map
        (·.general) =
      some (.undetermined
        [assembly1996, situation1995, reglamento1978, specialRules]) ∧
    (cell.fire lastOf4 { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.term) =
      some (.determined { term := some { count := 5, unit := .year } } [a120]) := by
  and_intros <;> rfl

/-- On the first day of the Constitution the President of the Republic proposes the Fiscal General,
the Assembly elects, no text sets a term, and the removal is on the President's proposal. -/
theorem the_head_on_the_first_day_of_the_constitution :
    (cell.standard firstOfConstitution).1 = "elected-by-assembly" ∧
    (cell.standard firstOfConstitution).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) ∧
    (cell.standard firstOfConstitution).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.standard firstOfConstitution).2.value?.map (·.appointment.confirm.value?) =
      some (some []) ∧
    (cell.standard firstOfConstitution).2.value?.map (·.appointment.term) =
      some (.noRule termSearches [l34]) ∧
    (cell.standard firstOfConstitution).2.value?.map (·.appointment.remove.value?) =
      some (some [.atWill
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) := by
  and_intros <;> rfl

/-- The Ley No. 131/2019 changes what a majority in the Assembly is counted on: the votes cast the
day before, the valid votes from its first day. -/
theorem the_majority_changes_with_law_131 :
    (cell.standard lastBefore131).2.value?.map (·.appointment.remove.value?) =
      some (some [.atWill
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) ∧
    (cell.standard firstOf131).2.value?.map (·.appointment.remove.value?) =
      some (some [.atWill
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) := by
  and_intros <;> rfl

/-- From the Constitution to the Ley No. 136/2020, who instructs the Fiscal General is left to a
person, also in general. Until 15 January 2020 the Reglamento of 1996 leaves open whether the
Assembly does, and from the next day the Ley No. 131/2019. -/
theorem instructions_need_a_person_from_2019 :
    (cell.standard firstOfConstitution).2.value?.map (·.general) =
      some (.undetermined [instruct2019, assembly2019]) ∧
    (cell.standard firstOfConstitution).2.value?.map (·.inCase) =
      some (.undetermined [instruct2019, assembly2019, singleCaseSince2019]) ∧
    (cell.standard lastBefore131).2.value?.map (·.general) =
      some (.undetermined [instruct2019, assembly2019]) ∧
    (cell.standard firstOf131).2.value?.map (·.general) =
      some (.undetermined [instruct2019, assembly2020]) ∧
    (cell.standard firstOf131).2.value?.map (·.inCase) =
      some (.undetermined [instruct2019, assembly2020, singleCaseSince2019]) ∧
    (cell.standard lastBefore136).2.value?.map (·.general) =
      some (.undetermined [instruct2019, assembly2020]) := by
  and_intros <;> rfl

/-- From the Ley No. 136/2020 to the last day of the Ley No. 83 the point is still left to a person,
with what that law says of the President of the Republic. -/
theorem instructions_need_a_person_until_2023 :
    (cell.standard firstOf136).1 = "elected-by-assembly" ∧
    (cell.standard firstOf136).2.value?.map (·.general) =
      some (.undetermined [instruct2020, assembly2020]) ∧
    (cell.standard lastOf83).2.value?.map (·.inCase) =
      some (.undetermined [instruct2020, assembly2020, singleCaseSince2019]) := by
  and_intros <;> rfl

/-- From the Ley No. 131/2019 to the last day of the Ley No. 83 the Assembly elects the Fiscal
General on the proposal of the President of the Republic, and no text sets a term. -/
theorem the_election_from_2020_to_2023 :
    (cell.standard firstOf131).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) ∧
    (cell.standard firstOf131).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.standard lastOf83).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.standard lastOf83).2.value?.map (·.appointment.confirm.value?) =
      some (some []) ∧
    (cell.standard lastOf83).2.value?.map (·.appointment.term) =
      some (.noRule termSearches [l34]) := by
  and_intros <;> rfl

/-- On its first day the Ley 160/2022 keeps the election by the Assembly, and what is left to a
person on instructions rests on its own words. -/
theorem the_law_of_2022_on_its_first_day :
    (cell.standard firstOf160).1 = "elected-by-assembly" ∧
    (cell.standard firstOf160).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.standard firstOf160).2.value?.map (·.general) =
      some (.undetermined [instruct2023, assembly2023]) := by
  and_intros <;> rfl

/-- From its first day, 19 October 2023, the Reglamento of the Ley 160/2022 narrows what is open on
general instructions to whether the Assembly gives them beside the President of the Republic. The
day before, no regulation is held as in force, and whether the President does is open too. -/
theorem the_reglamento_of_2023_narrows_what_is_open :
    (cell.standard lastBefore679).1 = "elected-by-assembly" ∧
    (cell.standard lastBefore679).2.value?.map (·.general) =
      some (.undetermined [instruct2023, assembly2023]) ∧
    (cell.standard lastBefore679).2.value?.map (·.inCase) =
      some (.undetermined [instruct2023, assembly2023]) ∧
    (cell.standard firstOf679).1 = "elected-by-assembly" ∧
    (cell.standard firstOf679).2.value?.map (·.general) =
      some (.undetermined [assembly679]) ∧
    (cell.standard firstOf679).2.value?.map (·.inCase) =
      some (.undetermined [singleCase679, assembly679]) := by
  and_intros <;> rfl

/-- The Reglamento of the Ley 160/2022 leaves the election and the removal as they were: the
Assembly elects and removes, on the proposal of the President of the Republic, for any reason. -/
theorem the_reglamento_of_2023_keeps_the_removal :
    (cell.standard lastBefore679).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.standard lastBefore679).2.value?.map (·.appointment.remove.value?) =
      some (some [.atWill
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) ∧
    (cell.standard lastBefore679).2.value?.map (·.appointment.term) =
      some (.noRule termSearches2023 [f22, f72]) ∧
    (cell.standard firstOf679).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.standard firstOf679).2.value?.map (·.appointment.remove.value?) =
      some (some [.atWill
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) := by
  and_intros <;> rfl

/-- A Fiscal General in office on 1 January 1998 and elected by the Assembly since 13 July 1992
stays without a new ratification: the head of state proposed them and no other body confirmed.
How long they serve, who instructs them, and whether the Consejo de Estado could revoke them
are left to a person. -/
theorem a_holder_kept_on_in_1998 :
    (cell.fire firstOf83 { exceptional := false, holder := .keptSince1992 }).1 = "kept-on-in-1998" ∧
    (cell.fire firstOf83 { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.appointment.nominate) =
      some (.determined (.only [.actor .headOfState]) [a119, e74]) ∧
    (cell.fire firstOf83 { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.appointment.appoint) =
      some (.determined [.elect .legislature] [e75, e129, a119]) ∧
    (cell.fire firstOf83 { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.appointment.confirm) =
      some (.determined [] [e129, a119]) ∧
    (cell.fire firstOf83 { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.appointment.term) =
      some (.undetermined [keptTerm]) ∧
    (cell.fire lastOf83Alone { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.appointment.term) =
      some (.undetermined [keptTerm]) ∧
    (cell.fire firstOf83 { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.general) =
      some (.undetermined [assembly1998, reglamento1978]) ∧
    (cell.fire lastOf83Alone { exceptional := false, holder := .keptSince1992 }).1 =
      "kept-on-in-1998" ∧
    (cell.fire lastOf83Alone { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.general) =
      some (.undetermined [assemblySince1998]) ∧
    (cell.fire firstOf83 { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.appointment.remove) =
      some (.undetermined [councilRevokes]) := by
  and_intros <;> rfl

/-- Under the Constitution the holder kept on since 1998 is removed on the proposal of the President
of the Republic, by the majority of the day, and who instructs them is left to a person. -/
theorem a_holder_kept_on_under_the_constitution :
    (cell.fire firstOfConstitution { exceptional := false, holder := .keptSince1992 }).1 =
      "kept-on-in-1998" ∧
    (cell.fire firstOfConstitution { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.appointment.remove.value?) =
      some (some [.atWill
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) ∧
    (cell.fire firstOfConstitution { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.general) =
      some (.undetermined [instruct2019, assembly2019]) ∧
    (cell.fire firstOf131 { exceptional := false, holder := .keptSince1992 }).1 =
      "kept-on-in-1998" ∧
    (cell.fire firstOf131 { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.general) =
      some (.undetermined [instruct2019, assembly2020]) ∧
    (cell.fire firstOf131 { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.appointment.remove.value?) =
      some (some [.atWill
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) := by
  and_intros <;> rfl

/-- The rule for the holder kept on since 1998 lasts as long as the Ley No. 83, and the general
branch answers from the next day. -/
theorem a_holder_kept_on_until_2023 :
    (cell.fire lastOf83 { exceptional := false, holder := .keptSince1992 }).1 = "kept-on-in-1998" ∧
    (cell.fire lastOf83 { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.appointment.appoint) =
      some (.determined [.elect .legislature] [e75, e129, a119]) ∧
    (cell.fire lastOf83 { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.appointment.term) =
      some (.undetermined [keptTerm]) ∧
    (cell.fire lastOf83 { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.general) =
      some (.undetermined [instruct2020, assembly2020]) ∧
    (cell.fire lastOf83 { exceptional := false, holder := .keptSince1992 }).2.value?.map
        (·.appointment.remove.value?) =
      some (some [.atWill
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) ∧
    (cell.fire firstOf160 { exceptional := false, holder := .keptSince1992 }).1 =
      "elected-by-assembly" := by
  and_intros <;> rfl

/-- A Fiscal General whom the Assembly elected before 13 July 1992 was elected under the first
wording of the Constitution of 1976. Until 31 December 1997 the general branch answers, with those
words. From the first to the last day of the Ley No. 83 their term is left to a person. -/
theorem a_holder_chosen_before_1992 :
    (cell.fire firstOfReform { exceptional := false, holder := .keptBefore1992 }).1 =
      "elected-by-assembly" ∧
    (cell.fire firstOfReform { exceptional := false, holder := .keptBefore1992 }).2.value?.map
        (·.appointment.nominate) =
      some (.determined (.only [.actor .headOfState]) [a119, k72]) ∧
    (cell.fire firstOfReform { exceptional := false, holder := .keptBefore1992 }).2.value?.map
        (·.appointment.appoint) =
      some (.determined [.elect .legislature] [k73, k132, a119]) ∧
    (cell.fire lastOf4 { exceptional := false, holder := .keptBefore1992 }).1 =
      "elected-by-assembly" ∧
    (cell.fire lastOf4 { exceptional := false, holder := .keptBefore1992 }).2.value?.map
        (·.appointment.appoint) =
      some (.determined [.elect .legislature] [k73, k132, a119]) ∧
    (cell.fire lastOf4 { exceptional := false, holder := .keptSince1992 }).1 =
      "elected-by-assembly" ∧
    (cell.fire firstOf83 { exceptional := false, holder := .keptBefore1992 }).1 =
      "kept-on-in-1998" ∧
    (cell.fire firstOf83 { exceptional := false, holder := .keptBefore1992 }).2.value?.map
        (·.appointment.nominate) =
      some (.determined (.only [.actor .headOfState]) [a119, k72]) ∧
    (cell.fire firstOf83 { exceptional := false, holder := .keptBefore1992 }).2.value?.map
        (·.appointment.appoint) =
      some (.determined [.elect .legislature] [k73, k132, a119]) ∧
    (cell.fire firstOf83 { exceptional := false, holder := .keptBefore1992 }).2.value?.map
        (·.appointment.term) =
      some (.undetermined [keptTerm]) ∧
    (cell.fire firstOfConstitution { exceptional := false, holder := .keptBefore1992 }).2.value?.map
        (·.appointment.appoint) =
      some (.determined [.elect .legislature] [k73, k132, a119]) ∧
    (cell.fire lastOf83 { exceptional := false, holder := .keptBefore1992 }).2.value?.map
        (·.appointment.appoint) =
      some (.determined [.elect .legislature] [k73, k132, a119]) ∧
    (cell.fire lastOf83 { exceptional := false, holder := .keptBefore1992 }).2.value?.map
        (·.appointment.remove.value?) =
      some (some [.atWill
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) ∧
    (cell.fire firstOf160 { exceptional := false, holder := .keptBefore1992 }).1 =
      "elected-by-assembly" := by
  and_intros <;> rfl

/-- Until 12 July 1992, whether the Consejo de Estado could elect the Fiscal General between two
sessions of the Assembly, and whether the Assembly had to approve it, are left to a person. The
proposer and the term are those of an election by the Assembly. -/
theorem elected_by_the_council_before_1992 :
    (cell.fire firstOf4 { exceptional := false, holder := .byCouncil }).1 =
      "elected-by-council" ∧
    (cell.fire firstOf4 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.nominate) =
      some (.determined (.only [.actor .headOfState]) [a119, k72]) ∧
    (cell.fire firstOf4 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [councilElects1977]) ∧
    (cell.fire firstOf4 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.confirm) =
      some (.undetermined [councilReports1977, reportRules]) ∧
    (cell.fire firstOf4 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.term) =
      some (.determined { term := some { count := 5, unit := .year } } [k132, a120]) ∧
    (cell.fire firstOf4 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.remove) =
      some (.undetermined [councilRevokes1977]) ∧
    (cell.fire firstOf4 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.general) =
      some (.undetermined [assemblyRules, reglamento1978]) ∧
    (cell.fire lastBeforeReform { exceptional := false, holder := .byCouncil }).1 =
      "elected-by-council" ∧
    (cell.fire lastBeforeReform { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [councilElects1977]) ∧
    (cell.fire lastBeforeReform { exceptional := false, holder := .keptByCouncil }).1 =
      "elected-by-council" := by
  and_intros <;> rfl

/-- The same from the reform of 1992 to the last day of the Ley No. 4. From the Assembly's
Reglamento of 1996 on, no text on what the Assembly approved is missing. -/
theorem elected_by_the_council_before_1998 :
    (cell.fire firstOfReform { exceptional := false, holder := .byCouncil }).1 =
      "elected-by-council" ∧
    (cell.fire firstOfReform { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.nominate) =
      some (.determined (.only [.actor .headOfState]) [a119, e74]) ∧
    (cell.fire firstOfReform { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [councilElects1992]) ∧
    (cell.fire firstOfReform { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.confirm) =
      some (.undetermined [councilReports1992, reportRules]) ∧
    (cell.fire firstOfReform { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.term) =
      some (.determined { term := some { count := 5, unit := .year } } [a120]) ∧
    (cell.fire firstOfReform { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.remove) =
      some (.undetermined [councilRevokes1992]) ∧
    (cell.fire lastBefore75 { exceptional := false, holder := .byCouncil }).1 =
      "elected-by-council" ∧
    (cell.fire firstOf75 { exceptional := false, holder := .byCouncil }).1 =
      "elected-by-council" ∧
    (cell.fire firstOf75 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [councilElects1992]) ∧
    (cell.fire firstOf75 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.term) =
      some (.determined { term := some { count := 5, unit := .year } } [a120]) ∧
    (cell.fire lastBefore1996 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.confirm) =
      some (.undetermined [councilReports1992, reportRules]) ∧
    (cell.fire firstOf1996 { exceptional := false, holder := .byCouncil }).1 =
      "elected-by-council" ∧
    (cell.fire firstOf1996 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.nominate) =
      some (.determined (.only [.actor .headOfState]) [a119, e74]) ∧
    (cell.fire firstOf1996 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [councilElects1992]) ∧
    (cell.fire firstOf1996 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.confirm) =
      some (.undetermined [councilReports]) ∧
    (cell.fire lastOf4 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.term) =
      some (.determined { term := some { count := 5, unit := .year } } [a120]) ∧
    (cell.fire lastOf4 { exceptional := false, holder := .keptByCouncil }).1 =
      "elected-by-council" := by
  and_intros <;> rfl

/-- The same under the Ley No. 83, until the last day of the Constitution of 1976. The Consejo de
Estado named a Fiscal General in 2010 and in 2018. -/
theorem elected_by_the_council_until_2019 :
    (cell.fire firstOf83 { exceptional := false, holder := .byCouncil }).1 =
      "elected-by-council" ∧
    (cell.fire firstOf83 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.nominate) =
      some (.determined (.only [.actor .headOfState]) [l29, e74]) ∧
    (cell.fire firstOf83 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [councilElects]) ∧
    (cell.fire firstOf83 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.confirm) =
      some (.undetermined [councilReports]) ∧
    (cell.fire firstOf83 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.term) =
      some (.noRule termSearches1976 [e129, l34]) ∧
    (cell.fire firstOf83 { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.remove) =
      some (.undetermined [councilRevokes]) ∧
    (cell.fire lastBeforeReglamento { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.general) =
      some (.undetermined [assembly1998, reglamento1978]) ∧
    (cell.fire firstOfReglamento { exceptional := false, holder := .byCouncil }).1 =
      "elected-by-council" ∧
    (cell.fire firstOfReglamento { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.nominate) =
      some (.determined (.only [.actor .headOfState]) [l29, e74]) ∧
    (cell.fire firstOfReglamento { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.general) =
      some (.undetermined [assemblySince1998]) ∧
    (cell.fire lastOf83Alone { exceptional := false, holder := .byCouncil }).1 =
      "elected-by-council" ∧
    (cell.fire lastOf83Alone { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [councilElects]) ∧
    (cell.fire lastOf83Alone { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.confirm) =
      some (.undetermined [councilReports]) ∧
    (cell.fire lastOf83Alone { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.remove) =
      some (.undetermined [councilRevokes]) := by
  and_intros <;> rfl

/-- From 10 April 2019 the Consejo de Estado may only suspend the Fiscal General, so the general
branch answers: the Assembly elects and removes. -/
theorem no_election_by_the_council_since_2019 :
    (cell.fire firstOfConstitution { exceptional := false, holder := .byCouncil }).1 =
      "elected-by-assembly" ∧
    (cell.fire firstOfConstitution { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.fire firstOfConstitution { exceptional := false, holder := .byCouncil }).2.value?.map
        (·.appointment.remove.value?) =
      some (some [.atWill
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) ∧
    (cell.fire firstOf131 { exceptional := false, holder := .byCouncil }).1 =
      "elected-by-assembly" ∧
    (cell.fire day2026 { exceptional := false, holder := .byCouncil }).1 =
      "elected-by-assembly" := by
  and_intros <;> rfl

/-- A Fiscal General in office on 1 January 1998 whom the Consejo de Estado had elected stays too.
Whether that council could elect them, and whether the Assembly had to approve it, stay open until
the last day of the Ley No. 83. -/
theorem a_holder_kept_on_whom_the_council_elected :
    (cell.fire firstOf83 { exceptional := false, holder := .keptByCouncil }).1 =
      "kept-on-in-1998" ∧
    (cell.fire firstOf83 { exceptional := false, holder := .keptByCouncil }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [councilElects1992]) ∧
    (cell.fire firstOf83 { exceptional := false, holder := .keptByCouncil }).2.value?.map
        (·.appointment.term) =
      some (.undetermined [keptTerm]) ∧
    (cell.fire firstOf83 { exceptional := false, holder := .keptByCouncil }).2.value?.map
        (·.appointment.remove) =
      some (.undetermined [councilRevokes]) ∧
    (cell.fire firstOfReglamento { exceptional := false, holder := .keptByCouncil }).1 =
      "kept-on-in-1998" ∧
    (cell.fire firstOfConstitution { exceptional := false, holder := .keptByCouncil }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [councilElects1992]) ∧
    (cell.fire firstOf131 { exceptional := false, holder := .keptByCouncil }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [councilElects1992]) ∧
    (cell.fire lastOf83 { exceptional := false, holder := .keptByCouncil }).1 =
      "kept-on-in-1998" ∧
    (cell.fire lastOf83 { exceptional := false, holder := .keptByCouncil }).2.value?.map
        (·.appointment.confirm) =
      some (.undetermined [councilReports1992, reportRules]) ∧
    (cell.fire firstOf160 { exceptional := false, holder := .keptByCouncil }).1 =
      "elected-by-assembly" := by
  and_intros <;> rfl

/-- During an exceptional situation until the Constitution of 2019, who elects, removes and
instructs the Fiscal General is left to a person, with a gap, also for a holder kept on since 1998.
-/
theorem an_exceptional_situation_until_2019 :
    (cell.fire firstOf83 { exceptional := true, holder := .elected }).1 = "exceptional-situation" ∧
    (cell.fire firstOf83 { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.term) =
      some (.noRule termSearches1976 [e129, l34]) ∧
    (cell.fire firstOf83 { exceptional := true, holder := .elected }).2.value?.map (·.general) =
      some (.undetermined
        [assembly1998, situation, reglamento1978, specialRules]) ∧
    (cell.fire lastOf83Alone { exceptional := true, holder := .elected }).1 =
      "exceptional-situation" ∧
    (cell.fire lastOf83Alone { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [situation, specialRules]) ∧
    (cell.fire lastOf83Alone { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.remove) =
      some (.undetermined [situation, specialRules]) ∧
    (cell.fire lastOf83Alone { exceptional := true, holder := .elected }).2.value?.map (·.general) =
      some (.undetermined [assemblySince1998, situation, specialRules]) ∧
    (cell.fire lastOf83Alone { exceptional := true, holder := .keptSince1992 }).1 =
      "exceptional-situation" ∧
    (cell.fire lastOf83Alone { exceptional := true, holder := .keptSince1992 }).2.value?.map
        (·.appointment.term) =
      some (.undetermined [keptTerm]) ∧
    (cell.fire lastOf83 { exceptional := true, holder := .keptBefore1992 }).2.value?.map
        (·.appointment.term) =
      some (.undetermined [keptTerm]) ∧
    (cell.fire lastOf83 { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.term) =
      some (.noRule termSearches [l34]) := by
  and_intros <;> rfl

/-- During an exceptional or disaster situation under the Constitution the point rests on article
218 and, from the first day of the Ley No. 131/2019, on its article 236. -/
theorem an_exceptional_situation_from_2019 :
    (cell.fire firstOfConstitution { exceptional := true, holder := .elected }).1 =
      "exceptional-situation" ∧
    (cell.fire firstOfConstitution { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [situation2019, specialRules2019]) ∧
    (cell.fire firstOfConstitution { exceptional := true, holder := .elected }).2.value?.map
        (·.general) =
      some (.undetermined [instruct2019, assembly2019, situation2019, specialRules2019]) ∧
    (cell.fire firstOf131 { exceptional := true, holder := .elected }).1 = "exceptional-situation" ∧
    (cell.fire firstOf131 { exceptional := true, holder := .elected }).2.value?.map (·.general) =
      some (.undetermined [instruct2019, assembly2020, situation2020, specialRules2019]) ∧
    (cell.fire firstOf131 { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [situation2020, specialRules2019]) ∧
    (cell.fire lastOf83 { exceptional := true, holder := .elected }).1 = "exceptional-situation" ∧
    (cell.fire lastOf83 { exceptional := true, holder := .elected }).2.value?.map (·.general) =
      some (.undetermined [instruct2020, assembly2020, situation2020, specialRules2019]) := by
  and_intros <;> rfl

/-- During an exceptional or disaster situation under the Ley 160/2022, who instructs the Fiscal
General is left to a person before and after its Reglamento, which names no such situation. -/
theorem an_exceptional_situation_in_2023 :
    (cell.fire lastBefore679 { exceptional := true, holder := .elected }).1 =
      "exceptional-situation" ∧
    (cell.fire lastBefore679 { exceptional := true, holder := .elected }).2.value?.map (·.general) =
      some (.undetermined [instruct2023, assembly2023, situation2023, specialRules2019]) ∧
    (cell.fire lastBefore679 { exceptional := true, holder := .elected }).2.value?.map (·.inCase) =
      some (.undetermined [instruct2023, assembly2023, situation2023, specialRules2019]) ∧
    (cell.fire firstOf679 { exceptional := true, holder := .elected }).1 =
      "exceptional-situation" ∧
    (cell.fire firstOf679 { exceptional := true, holder := .elected }).2.value?.map (·.general) =
      some (.undetermined [assembly679, situation679, specialRules2019]) := by
  and_intros <;> rfl

/-- During an exceptional or disaster situation today, who elects, removes and instructs the Fiscal
General is left to a person, with a gap, and no text sets a term. -/
theorem an_exceptional_situation_today :
    (cell.fire day2026 { exceptional := true, holder := .elected }).1 = "exceptional-situation" ∧
    (cell.fire day2026 { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.remove) =
      some (.undetermined [situation2023, specialRules2019]) ∧
    (cell.fire day2026 { exceptional := true, holder := .elected }).2.value?.map (·.inCase) =
      some (.undetermined [singleCase679, assembly679, situation679, specialRules2019]) ∧
    (cell.fire day2026 { exceptional := true, holder := .elected }).2.value?.map
        (·.appointment.term) =
      some (.noRule termSearches679 [f22, f72]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovProsecutionChief
