import OWL.World.CU.Cells.GovOversightSupremeAudit.Encoding

/-!
# Cuba's supreme audit body: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovOversightSupremeAudit

open OWL OWL.Topics.Gov.Oversight.SupremeAudit.V1

/-- The first day of the Ley No. 107 of 2009. -/
def firstOf107 : Date := { year := 2009, month := 8, day := 1 }

/-- The day before the Constitution of 2019. -/
def lastOf107Alone : Date := { year := 2019, month := 4, day := 9 }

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

/-- The last day of the Ley No. 107. -/
def lastOf107 : Date := { year := 2023, month := 5, day := 29 }

/-- The first day of the Ley 158/2022. -/
def firstOf158 : Date := { year := 2023, month := 5, day := 30 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Today the Assembly elects the head on the proposal of the President of the Republic, no other
body confirms, and no text sets a term. -/
theorem the_assembly_elects_the_head_today :
    (cell.standard day2026).1 = "elected-by-assembly" ∧
    (cell.standard day2026).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) ∧
    (cell.standard day2026).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.standard day2026).2.value?.map (·.appointment.confirm.value?) = some (some []) ∧
    (cell.standard day2026).2.value?.map (·.appointment.term) =
      some (.noRule termSearches [s44, s52]) := by
  and_intros <;> rfl

/-- Today the body reports to the Assembly, the President of the Republic, the Consejo de Estado and
the Consejo de Ministros. -/
theorem whom_the_body_reports_to_today :
    (cell.standard day2026).2.value?.map (·.reports) =
      some (.determined [.legislature, .headOfState, .other "Consejo de Estado", .cabinet]
        [c162, s73, s74, p57, c125, s76, s78]) := by
  and_intros <;> rfl

/-- Today only the Assembly removes the head, by more than half of the valid votes with more than
half of the deputies present, on the proposal of the President of the Republic. -/
theorem only_the_assembly_removes_the_head_today :
    (cell.standard day2026).2.value?.map (·.appointment.remove.value?) =
      some (some [.atWill
        [.initiative [.actor .headOfState],
         .vote .legislature
          [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
          [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) := by
  and_intros <;> rfl

/-- On its first day the Ley No. 107 has the Assembly elect the head, on the proposal of the
president of the Consejo de Estado, who is the head of state, for no fixed term. -/
theorem the_head_on_the_first_day :
    (cell.standard firstOf107).1 = "elected-by-assembly" ∧
    (cell.standard firstOf107).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) ∧
    (cell.standard firstOf107).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.standard firstOf107).2.value?.map (·.appointment.term.value?) =
      some (some { term := none, retirement := none, limit := .unlimited, endsWith := none }) := by
  and_intros <;> rfl

/-- Under the Ley No. 107 alone, both the Assembly and the Consejo de Estado may remove the head, on
the initiative of that council's president, and the council does so by more than half of its
members. -/
theorem two_bodies_may_remove_the_head_until_2019 :
    (cell.standard lastOf107Alone).2.value?.map (·.appointment.remove.value?) =
      some (some
        [.atWill
          [.initiative [.actor .headOfState],
           .vote .legislature
            [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
         .atWill
          [.initiative [.actor .headOfState],
           .vote (.other "Consejo de Estado")
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) := by
  and_intros <;> rfl

/-- Under the Ley No. 107 alone, the body reports to the Assembly, to the Consejo de Estado and to
that council's president, the head of state. -/
theorem whom_the_body_reports_to_until_2019 :
    (cell.standard lastOf107Alone).2.value?.map (·.reports.value?) =
      some (some [.legislature, .other "Consejo de Estado", .headOfState]) := by
  and_intros <;> rfl

/-- The day before the Ley No. 107 is outside the cell. -/
theorem the_day_before_is_outside :
    (cell.standard { year := 2009, month := 7, day := 31 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2009, month := 7, day := 31 }).2 = true := by
  and_intros <;> rfl

/-- Until 9 April 2019 the Consejo de Estado elects the head where the Assembly does not, on the
same proposal and for no fixed term, and the reports are the same. -/
theorem the_council_elects_failing_the_assembly :
    (cell.fire lastOf107Alone { setting := .council }).1 = "elected-by-council" ∧
    (cell.fire lastOf107Alone { setting := .council }).2.value?.map
        (·.appointment.appoint.value?) =
      some (some [.elect (.other "Consejo de Estado")]) ∧
    (cell.fire lastOf107Alone { setting := .council }).2.value?.map
        (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) ∧
    (cell.fire lastOf107Alone { setting := .council }).2.value?.map (·.reports.value?) =
      some (some [.legislature, .other "Consejo de Estado", .headOfState]) := by
  and_intros <;> rfl

/-- A head whom the Consejo de Estado elected serves for no fixed term, and the Assembly or that
council may remove the head, on the initiative of the council's president. -/
theorem a_head_elected_by_the_council_leaves_as_any_other :
    (cell.fire firstOf107 { setting := .council }).2.value?.map (·.appointment.term) =
      some (.determined {} [l40]) ∧
    (cell.fire firstOf107 { setting := .council }).2.value?.map (·.appointment.remove.value?) =
      some (some
        [.atWill
          [.initiative [.actor .headOfState],
           .vote .legislature
            [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
         .atWill
          [.initiative [.actor .headOfState],
           .vote (.other "Consejo de Estado")
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) := by
  and_intros <;> rfl

/-- From the Ley No. 131/2019 to the last day of the Ley No. 107 the Assembly elects the head on the
proposal of the President of the Republic, and no other body confirms. -/
theorem the_assembly_elects_the_head_from_2020_to_2023 :
    (cell.standard firstOf131).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) ∧
    (cell.standard firstOf131).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.standard lastOf107).2.value?.map (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) ∧
    (cell.standard lastOf107).2.value?.map (·.appointment.confirm.value?) = some (some []) := by
  and_intros <;> rfl

/-- From 10 April 2019 the Consejo de Estado elects the head no more: the Assembly does, also for a
vacancy that falls between two of its sessions. -/
theorem the_council_elects_no_more_from_2019 :
    (cell.fire firstOfConstitution { setting := .council }).1 = "elected-by-assembly" ∧
    (cell.fire firstOfConstitution { setting := .council }).2.value?.map
        (·.appointment.appoint.value?) =
      some (some [.elect .legislature]) := by
  and_intros <;> rfl

/-- On the first day of the Constitution the President of the Republic proposes the head, who still
serves for no fixed term under the Ley No. 107, and the Assembly alone removes, by more than half
of the votes cast. -/
theorem the_head_on_the_first_day_of_the_constitution :
    (cell.standard firstOfConstitution).2.value?.map (·.appointment.nominate.value?) =
      some (some (.only [.actor .headOfState])) ∧
    (cell.standard firstOfConstitution).2.value?.map (·.appointment.term) =
      some (.determined {} [l40]) ∧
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

/-- From the Constitution to the Ley No. 136/2020, whom the body reports to is left to a person. -/
theorem the_reports_need_a_person_from_2019 :
    (cell.standard firstOfConstitution).2.value?.map (·.reports) =
      some (.undetermined [recipients2019]) ∧
    (cell.standard lastBefore136).2.value?.map (·.reports) =
      some (.undetermined [recipients2019]) := by
  and_intros <;> rfl

/-- From the Ley No. 136/2020 to the last day of the Ley No. 107, the point left to a person is
narrower: the President of the Republic is reported to on both readings. -/
theorem the_reports_need_a_person_until_2023 :
    (cell.standard firstOf136).1 = "elected-by-assembly" ∧
    (cell.standard firstOf136).2.value?.map (·.reports) =
      some (.undetermined [recipients2020]) ∧
    (cell.standard lastOf107).2.value?.map (·.reports) =
      some (.undetermined [recipients2020]) := by
  and_intros <;> rfl

/-- The tenure without a fixed term ends with the Ley No. 107: from the next day no text sets one,
and the reports are settled. -/
theorem the_term_falls_silent_with_law_158 :
    (cell.standard lastOf107).2.value?.map (·.appointment.term) =
      some (.determined {} [l40]) ∧
    (cell.standard firstOf158).2.value?.map (·.appointment.term) =
      some (.noRule termSearches [s44, s52]) ∧
    (cell.standard firstOf158).2.value?.map (·.reports.value?) =
      some (some [.legislature, .headOfState, .other "Consejo de Estado", .cabinet]) := by
  and_intros <;> rfl

/-- During an exceptional situation under the Ley No. 107 alone, who elects the head and whom the
body reports to are left to a person, with a gap; the tenure is still for no fixed term. -/
theorem an_exceptional_situation_until_2019 :
    (cell.fire lastOf107Alone { setting := .exceptional }).1 = "exceptional-situation" ∧
    (cell.fire lastOf107Alone { setting := .exceptional }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [situation, specialRules]) ∧
    (cell.fire lastOf107Alone { setting := .exceptional }).2.value?.map (·.reports) =
      some (.undetermined [situation, specialRules]) ∧
    (cell.fire lastOf107Alone { setting := .exceptional }).2.value?.map (·.appointment.term) =
      some (.determined {} [l40]) := by
  and_intros <;> rfl

/-- During an exceptional or disaster situation under the Constitution, the point rests on article
218 and, from the first day of the Ley No. 131/2019, on its article 236. -/
theorem an_exceptional_situation_from_2019 :
    (cell.fire firstOfConstitution { setting := .exceptional }).1 = "exceptional-situation" ∧
    (cell.fire firstOfConstitution { setting := .exceptional }).2.value?.map
        (·.appointment.appoint) =
      some (.undetermined [situation2019, specialRules2019]) ∧
    (cell.fire firstOf131 { setting := .exceptional }).2.value?.map (·.appointment.appoint) =
      some (.undetermined [situation2020, specialRules2019]) ∧
    (cell.fire lastOf107 { setting := .exceptional }).1 = "exceptional-situation" ∧
    (cell.fire lastOf107 { setting := .exceptional }).2.value?.map (·.reports) =
      some (.undetermined [situation2020, specialRules2019]) := by
  and_intros <;> rfl

/-- During an exceptional or disaster situation today, who elects and removes the head and whom the
body reports to are left to a person, with a gap, and no text sets a term. -/
theorem an_exceptional_situation_today :
    (cell.fire day2026 { setting := .exceptional }).1 = "exceptional-situation" ∧
    (cell.fire day2026 { setting := .exceptional }).2.value?.map (·.appointment.remove) =
      some (.undetermined [situation2023, specialRules2019]) ∧
    (cell.fire day2026 { setting := .exceptional }).2.value?.map (·.reports) =
      some (.undetermined [situation2023, specialRules2019]) ∧
    (cell.fire day2026 { setting := .exceptional }).2.value?.map (·.appointment.term) =
      some (.noRule termSearches [s44, s52]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovOversightSupremeAudit
