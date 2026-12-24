import OWL.World.CU.Cells.GovPowersConfidence.Encoding

/-!
# Cuba's confidence: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovPowersConfidence

open OWL OWL.Topics.Gov.Powers.Confidence.V1

/-- The first day of the Reglamento of the National Assembly of 1996. -/
def firstOfReglamento : Date := { year := 1996, month := 12, day := 27 }

/-- The day before the Constitution of 2019. -/
def lastBeforeConstitution : Date := { year := 2019, month := 4, day := 9 }

/-- The first day of the Constitution of 2019. -/
def firstOfConstitution : Date := { year := 2019, month := 4, day := 10 }

/-- The day before the Ley No. 131/2019 came into force. -/
def lastBefore131 : Date := { year := 2020, month := 1, day := 15 }

/-- The first day of the Ley No. 131/2019. -/
def firstOf131 : Date := { year := 2020, month := 1, day := 16 }

/-- The day before the Ley No. 134/2020 came into force. -/
def lastBefore134 : Date := { year := 2021, month := 1, day := 21 }

/-- The first day of the Ley No. 134/2020. -/
def firstOf134 : Date := { year := 2021, month := 1, day := 22 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Today the President of the Republic proposes the revocation, and the Assembly adopts it by more
than half of the valid votes, with more than half of all the deputies present. -/
theorem the_president_proposes_and_the_assembly_revokes_today :
    (cell.standard day2026).1 = "revocation" ∧
    (cell.standard day2026).2.value?.map (·.motion.value?) =
      some (some
        [ .initiative [.actor .headOfState],
          .vote .legislature
            [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }] ]) := by
  and_intros <;> rfl

/-- Today a revoked Government leaves office: the vote names no successor and dissolves nothing. -/
theorem the_government_leaves_office_today :
    (cell.standard day2026).2.value?.map (·.follows.value?) = some (some .resign) := by
  and_intros <;> rfl

/-- On an ordinary day in 2026 nothing in the answer is a gap or left to a person. -/
theorem nothing_is_left_open_on_an_ordinary_day :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- On the first day of the Constitution of 2019 the majority is of the votes cast. -/
theorem the_constitution_counts_the_votes_cast :
    (cell.standard firstOfConstitution).1 = "revocation" ∧
    (cell.standard firstOfConstitution).2.value?.map (·.motion.value?) =
      some (some
        [ .initiative [.actor .headOfState],
          .vote .legislature
            [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }] ]) ∧
    (cell.standard firstOfConstitution).2.value?.map (·.follows.value?) =
      some (some .resign) := by
  and_intros <;> rfl

/-- From 16 January 2020 the majority is of the valid votes, and the day before it is still of the
votes cast. -/
theorem law_131_counts_the_valid_votes :
    (cell.standard lastBefore131).2.value?.map (·.motion.value?) =
      some (some
        [ .initiative [.actor .headOfState],
          .vote .legislature
            [{ share := { num := 1, den := 2 }, base := .votesCast, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }] ]) ∧
    (cell.standard firstOf131).1 = "revocation" ∧
    (cell.standard firstOf131).2.value?.map (·.motion.value?) =
      some (some
        [ .initiative [.actor .headOfState],
          .vote .legislature
            [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }] ]) ∧
    (cell.standard firstOf131).2.value?.map (·.follows.value?) = some (some .resign) := by
  and_intros <;> rfl

/-- From 22 January 2021 what follows also rests on the Ley No. 134/2020, and the day before it does
not. -/
theorem law_134_from_22_january_2021 :
    (cell.standard lastBefore134).2.value?.map (·.follows) =
      some (.determined .resign [c109revoke, n21]) ∧
    (cell.standard firstOf134).1 = "revocation" ∧
    (cell.standard firstOf134).2.value?.map (·.follows) =
      some (.determined .resign [c109revoke, n21, m65, m78, m64]) := by
  and_intros <;> rfl

/-- From 22 January 2021 the motion also rests on articles 65 and 78 of the Ley No. 134/2020. -/
theorem the_motion_cites_law_134 :
    (cell.standard firstOf134).2.value?.map (·.motion) =
      some (.determined
        [ .initiative [.actor .headOfState],
          .vote .legislature [halfOfValid] [halfOfMembers] ]
        [m65, m78, c128, c125, c109revoke, n21, n22, c110, n18, n108, c110quorum]) := by
  and_intros <;> rfl

/-- Until 9 April 2019 the answer waits for the Constitution of 1976 and the rules for the
Assembly's sittings: a gap, and no point for a person. -/
theorem before_the_constitution_of_2019_the_answer_is_a_gap :
    (cell.standard lastBeforeConstitution).1 = "revocation" ∧
    (cell.standard lastBeforeConstitution).2.value?.map (·.motion) =
      some (.undetermined [constitution1976, sessions1983]) ∧
    (cell.standard lastBeforeConstitution).2.value?.map (·.follows) =
      some (.undetermined [constitution1976]) ∧
    humanPoints (cell.standard lastBeforeConstitution).2 = [] := by
  and_intros <;> rfl

/-- The first day of the Reglamento of 1996 is covered. -/
theorem the_first_day_is_covered :
    (cell.standard firstOfReglamento).1 = "revocation" ∧
    isPartial (cell.standard firstOfReglamento).2 = true := by
  and_intros <;> rfl

/-- The day before the Reglamento of 1996 is outside the cell. -/
theorem the_day_before_is_outside :
    (cell.standard { year := 1996, month := 12, day := 26 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1996, month := 12, day := 26 }).2 = true := by
  and_intros <;> rfl

/-- During an exceptional situation under the Ley No. 75, who may remove the Government is left to a
person, with the gaps. -/
theorem an_exceptional_situation_before_2019 :
    (cell.fire lastBeforeConstitution { exceptional := true }).1 = "exceptional-situation" ∧
    (cell.fire lastBeforeConstitution { exceptional := true }).2.value? =
      some
        { motion := .undetermined [situation, specialRules, constitution1976, sessions1983]
          follows := .undetermined [situation, specialRules, constitution1976] } := by
  and_intros <;> rfl

/-- The same from the first day of the Constitution of 2019, on its article 218, until the day
before the Ley No. 131/2019. -/
theorem an_exceptional_situation_in_2019 :
    (cell.fire firstOfConstitution { exceptional := true }).1 = "exceptional-situation" ∧
    (cell.fire firstOfConstitution { exceptional := true }).2.value? =
      some
        { motion := .undetermined [situation2019, specialRules2019]
          follows := .undetermined [situation2019, specialRules2019] } ∧
    (cell.fire lastBefore131 { exceptional := true }).2.value? =
      some
        { motion := .undetermined [situation2019, specialRules2019]
          follows := .undetermined [situation2019, specialRules2019] } := by
  and_intros <;> rfl

/-- From 16 January 2020 the Assembly ceases its functions during such a situation, and the point
stays with a person. -/
theorem an_exceptional_situation_since_2020 :
    (cell.fire firstOf131 { exceptional := true }).1 = "exceptional-situation" ∧
    (cell.fire firstOf131 { exceptional := true }).2.value? =
      some
        { motion := .undetermined [situation2020, specialRules2019]
          follows := .undetermined [situation2020, specialRules2019] } ∧
    (cell.fire day2026 { exceptional := true }).1 = "exceptional-situation" ∧
    (cell.fire day2026 { exceptional := true }).2.value? =
      some
        { motion := .undetermined [situation2020, specialRules2019]
          follows := .undetermined [situation2020, specialRules2019] } := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovPowersConfidence
