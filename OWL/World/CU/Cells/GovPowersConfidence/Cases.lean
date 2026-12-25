import OWL.World.CU.Cells.GovPowersConfidence.Encoding

/-!
# Cuba's confidence: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovPowersConfidence

open OWL OWL.Topics.Gov.Powers.Confidence.V1

/-- The first day of the Decreto-Ley No. 67. -/
def firstOf67 : Date := { year := 1983, month := 4, day := 19 }

/-- The first day of the articles of the Constitution of 1976 on the Assembly and the Government. -/
def firstOfFirstWording : Date := { year := 1976, month := 12, day := 3 }

/-- The day before the Ley No. 37. -/
def lastBefore37 : Date := { year := 1982, month := 9, day := 17 }

/-- The first day of the Ley No. 37. -/
def firstOf37 : Date := { year := 1982, month := 9, day := 18 }

/-- The day before the Decreto-Ley No. 67. -/
def lastBefore67 : Date := { year := 1983, month := 4, day := 18 }

/-- The day before the reform of the Constitution of 1976. -/
def lastBeforeReform : Date := { year := 1992, month := 7, day := 12 }

/-- The first day of the Constitution of 1976 as reformed. -/
def firstOf1976 : Date := { year := 1992, month := 7, day := 13 }

/-- The day before the Ley No. 75. -/
def lastBefore75 : Date := { year := 1995, month := 2, day := 23 }

/-- The first day of the Ley No. 75. -/
def firstOf75 : Date := { year := 1995, month := 2, day := 24 }

/-- The day before the Reglamento of 1996. -/
def lastBefore1996 : Date := { year := 1996, month := 12, day := 26 }

/-- The first day of the Reglamento of 1996. -/
def firstOf1996 : Date := { year := 1996, month := 12, day := 27 }

/-- The day before the Ley No. 89. -/
def lastBefore89 : Date := { year := 1999, month := 9, day := 22 }

/-- The first day of the Ley No. 89. -/
def firstOf89 : Date := { year := 1999, month := 9, day := 23 }

/-- The day before the Decreto-Ley 272. -/
def lastBefore272 : Date := { year := 2010, month := 8, day := 12 }

/-- The first day of the Decreto-Ley 272. -/
def firstOf272 : Date := { year := 2010, month := 8, day := 13 }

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

/-- Under the first wording of the Constitution of 1976 a revoked Government leaves office, and who
may propose to revoke it is left to a person, with gaps for the laws and rules not held. -/
theorem under_the_first_wording :
    (cell.standard firstOfFirstWording).1 = "revocation" ∧
    (cell.standard firstOfFirstWording).2.value? =
      some
        { motion := .undetermined [movers1976, law1305, law1323, rules1976]
          follows := .determined .resign [k73revoke] } ∧
    (cell.standard lastBefore37).1 = "revocation" ∧
    (cell.standard lastBefore37).2.value? =
      some
        { motion := .undetermined [movers1976, law1305, law1323, rules1976]
          follows := .determined .resign [k73revoke] } := by
  and_intros <;> rfl

/-- From 18 September 1982 the Ley No. 37 settles a part of who may propose, and from 19 April 1983
the Decreto-Ley No. 67 stands beside it. -/
theorem before_the_reform_of_1992 :
    (cell.standard firstOf37).1 = "revocation" ∧
    (cell.standard firstOf37).2.value? =
      some
        { motion := .undetermined [movers1982, law1323, rules1982, sessions1983]
          follows := .determined .resign [k73revoke] } ∧
    (cell.standard lastBefore67).1 = "revocation" ∧
    (cell.standard lastBefore67).2.value? =
      some
        { motion := .undetermined [movers1982, law1323, rules1982, sessions1983]
          follows := .determined .resign [k73revoke] } ∧
    (cell.standard firstOf67).1 = "revocation" ∧
    (cell.standard firstOf67).2.value? =
      some
        { motion := .undetermined [movers1983, rules1982, sessions1983]
          follows := .determined .resign [k73revoke] } ∧
    (cell.standard lastBeforeReform).1 = "revocation" ∧
    (cell.standard lastBeforeReform).2.value? =
      some
        { motion := .undetermined [movers1983, rules1982, sessions1983]
          follows := .determined .resign [k73revoke] } := by
  and_intros <;> rfl

/-- In a war or an emergency before the reform of 1992 the answer is that of an ordinary day. -/
theorem a_war_before_1992_changes_nothing :
    (cell.fire firstOfFirstWording { exceptional := true }).1 = "revocation" ∧
    (cell.fire firstOfFirstWording { exceptional := true }).2.value? =
      some
        { motion := .undetermined [movers1976, law1305, law1323, rules1976]
          follows := .determined .resign [k73revoke] } ∧
    (cell.fire firstOf37 { exceptional := true }).1 = "revocation" ∧
    (cell.fire firstOf37 { exceptional := true }).2.value? =
      some
        { motion := .undetermined [movers1982, law1323, rules1982, sessions1983]
          follows := .determined .resign [k73revoke] } ∧
    (cell.fire firstOf67 { exceptional := true }).1 = "revocation" ∧
    (cell.fire firstOf67 { exceptional := true }).2.value? =
      some
        { motion := .undetermined [movers1983, rules1982, sessions1983]
          follows := .determined .resign [k73revoke] } := by
  and_intros <;> rfl

/-- Under the Constitution of 1976 a revoked Government leaves office, and who may propose to revoke
it is left to a person, with gaps for the rules of the Assembly. -/
theorem under_the_constitution_of_1976 :
    (cell.standard firstOf1976).1 = "revocation" ∧
    (cell.standard firstOf1976).2.value?.map (·.motion) =
      some (.undetermined [movers, rules1982, sessions1983]) ∧
    (cell.standard firstOf1976).2.value?.map (·.follows.value?) =
      some (some .resign) ∧
    (cell.standard firstOf75).1 = "revocation" ∧
    (cell.standard firstOf75).2.value?.map (·.motion) =
      some (.undetermined [movers, rules1982, sessions1983]) ∧
    (cell.standard firstOf75).2.value?.map (·.follows.value?) =
      some (some .resign) ∧
    (cell.standard lastBefore1996).1 = "revocation" ∧
    (cell.standard lastBefore1996).2.value?.map (·.motion) =
      some (.undetermined [movers, rules1982, sessions1983]) ∧
    (cell.standard lastBefore1996).2.value?.map (·.follows.value?) =
      some (some .resign) := by
  and_intros <;> rfl

/-- From 27 December 1996 the Reglamento held is the one in force, and the older one is no gap. -/
theorem the_reglamento_of_1996_ends_a_gap :
    (cell.standard firstOf1996).1 = "revocation" ∧
    (cell.standard firstOf1996).2.value?.map (·.motion) =
      some (.undetermined [movers, sessions1983]) ∧
    (cell.standard firstOf1996).2.value?.map (·.follows.value?) =
      some (some .resign) ∧
    (cell.standard lastBefore89).1 = "revocation" ∧
    (cell.standard lastBefore89).2.value?.map (·.motion) =
      some (.undetermined [movers, sessions1983]) ∧
    (cell.standard lastBefore89).2.value?.map (·.follows.value?) =
      some (some .resign) := by
  and_intros <;> rfl

/-- From 23 September 1999 the Ley No. 89 settles a part of who may propose, and not the whole. From
13 August 2010 the Decreto-Ley 272 is in the place of the Decreto-Ley No. 67. -/
theorem law_89_settles_a_part :
    (cell.standard firstOf89).1 = "revocation" ∧
    (cell.standard firstOf89).2.value?.map (·.motion) =
      some (.undetermined [movers1999, sessions1983]) ∧
    (cell.standard firstOf89).2.value?.map (·.follows.value?) =
      some (some .resign) ∧
    (cell.standard lastBefore272).1 = "revocation" ∧
    (cell.standard lastBefore272).2.value?.map (·.motion) =
      some (.undetermined [movers1999, sessions1983]) ∧
    (cell.standard lastBefore272).2.value?.map (·.follows.value?) =
      some (some .resign) ∧
    (cell.standard firstOf272).1 = "revocation" ∧
    (cell.standard firstOf272).2.value?.map (·.motion) =
      some (.undetermined [movers2010, sessions1983]) ∧
    (cell.standard firstOf272).2.value?.map (·.follows.value?) =
      some (some .resign) ∧
    (cell.standard lastBeforeConstitution).1 = "revocation" ∧
    (cell.standard lastBeforeConstitution).2.value?.map (·.motion) =
      some (.undetermined [movers2010, sessions1983]) ∧
    (cell.standard lastBeforeConstitution).2.value?.map (·.follows.value?) =
      some (some .resign) := by
  and_intros <;> rfl

/-- The day before the first wording of the Constitution of 1976 is outside the cell. -/
theorem the_day_before_is_outside :
    (cell.standard { year := 1976, month := 12, day := 2 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1976, month := 12, day := 2 }).2 = true := by
  and_intros <;> rfl

/-- During a war or an emergency before the Ley No. 75, and during an exceptional situation under
it, who may remove the Government is left to a person, with the gaps. -/
theorem an_exceptional_situation_before_1999 :
    (cell.fire lastBefore75 { exceptional := true }).1 = "exceptional-situation" ∧
    (cell.fire lastBefore75 { exceptional := true }).2.value? =
      some
        { motion := .undetermined
            [situation1992, specialRules1992, movers, rules1982, sessions1983]
          follows := .undetermined [situation1992, specialRules1992] } ∧
    (cell.fire firstOf75 { exceptional := true }).1 = "exceptional-situation" ∧
    (cell.fire firstOf75 { exceptional := true }).2.value? =
      some
        { motion := .undetermined
            [situation, specialRules, movers, rules1982, sessions1983]
          follows := .undetermined [situation, specialRules] } ∧
    (cell.fire firstOf1996 { exceptional := true }).1 = "exceptional-situation" ∧
    (cell.fire firstOf1996 { exceptional := true }).2.value? =
      some
        { motion := .undetermined
            [situation, specialRules, movers, sessions1983]
          follows := .undetermined [situation, specialRules] } := by
  and_intros <;> rfl

/-- The same under the Ley No. 89, until the Constitution of 2019. -/
theorem an_exceptional_situation_before_2019 :
    (cell.fire firstOf89 { exceptional := true }).1 = "exceptional-situation" ∧
    (cell.fire firstOf89 { exceptional := true }).2.value? =
      some
        { motion := .undetermined
            [situation, specialRules, movers1999, sessions1983]
          follows := .undetermined [situation, specialRules] } ∧
    (cell.fire firstOf272 { exceptional := true }).1 = "exceptional-situation" ∧
    (cell.fire firstOf272 { exceptional := true }).2.value? =
      some
        { motion := .undetermined
            [situation, specialRules, movers2010, sessions1983]
          follows := .undetermined [situation, specialRules] } ∧
    (cell.fire lastBeforeConstitution { exceptional := true }).1 = "exceptional-situation" ∧
    (cell.fire lastBeforeConstitution { exceptional := true }).2.value? =
      some
        { motion := .undetermined
            [situation, specialRules, movers2010, sessions1983]
          follows := .undetermined [situation, specialRules] } := by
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
