import OWL.World.ES.Cells.CivicVotingExclusions.Encoding

/-!
# Spain's exclusion from voting: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.CivicVotingExclusions

open OWL OWL.Topics.Civic.VotingExclusions.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- Until the electoral law, the decree of 1977 gives the vote to those in the census and in full
use of their rights, and the whole answer waits for the Penal Code of 1973 and for the rules on
the census: on the Constitution's first day and on 20 June 1985. -/
theorem the_code_and_the_census_are_a_gap_until_20_june_1985 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "electores" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2 =
      .undetermined [code1973, census] ∧
    (cell.standard { year := 1985, month := 6, day := 20 }).2 =
      .undetermined [code1973, census] ∧
    isPartial (cell.standard { year := 1985, month := 6, day := 20 }).2 = true := by
  and_intros <;> rfl

/-- From 21 June 1985 to 23 May 1996 the penalties on the vote are those of the Penal Code of
1973, so the whole answer is a gap for that Code alone. -/
theorem the_code_of_1973_is_a_gap_until_23_may_1996 :
    (cell.standard { year := 1985, month := 6, day := 21 }).1 = "electores" ∧
    (cell.standard { year := 1985, month := 6, day := 21 }).2.stops = [code1973] ∧
    (cell.standard { year := 1996, month := 5, day := 23 }).2.stops = [code1973] := by
  and_intros <;> rfl

/-- From 24 May 1996 the vote is qualified, and three groups lack it, each only by a court's
decision in their own case: on the first day of the Penal Code of 1995 and on 6 December
2018. -/
theorem three_groups_lack_the_vote_from_24_may_1996 :
    (cell.standard { year := 1996, month := 5, day := 24 }).1 = "electores" ∧
    (cell.standard { year := 1996, month := 5, day := 24 }).2.value?.map (·.headline.value?) =
      some (some .qualified) ∧
    (cell.standard { year := 1996, month := 5, day := 24 }).2.value?.map (·.found) =
      some [.convicted, .underGuardianship] ∧
    (cell.standard { year := 2018, month := 12, day := 6 }).2.value?.map (·.effective.value?) =
      some (some
        { groups :=
            [{ group := .convicted, condition := .determined .byCourt [l3a1985] },
             { group := .underGuardianship, condition := .determined .byCourt [l3b] },
             { group := .other "Los internados en un hospital psiquiátrico con autorización \
                 judicial",
               condition := .determined .byCourt [l3c] }] }) := by
  and_intros <;> rfl

/-- From 7 December 2018 article 3 has lost letters b) and c): people under guardianship rest on
the searches, and only those sentenced to lose the vote lack it. -/
theorem those_declared_incapable_keep_the_vote_from_7_december_2018 :
    (cell.standard { year := 2018, month := 12, day := 7 }).1 = "electores" ∧
    (cell.standard { year := 2018, month := 12, day := 7 }).2.value?.map
        (·.conditions .underGuardianship) =
      some (.searched guardianshipSearches) ∧
    (cell.standard { year := 2018, month := 12, day := 7 }).2.value?.map (·.found) =
      some [.convicted] ∧
    (cell.standard { year := 2018, month := 12, day := 7 }).2.value?.map (·.effective.value?) =
      some (some
        { groups := [{ group := .convicted, condition := .determined .byCourt [l3a2018] }] }) := by
  and_intros <;> rfl

/-- From 24 May 1996 the Penal Code of 1995 has repealed the words of article 137 on the vote, so
those sentenced to lose the vote lack it under article 3.1 a) alone; the publisher's shorter
wording of article 137, dated 7 July 2021, changes nothing. -/
theorem article_137_no_longer_takes_the_vote_from_24_may_1996 :
    (cell.standard { year := 1996, month := 5, day := 24 }).2.value?.map
        (·.conditions .convicted) =
      some (.found .narrows [l3a1985]) ∧
    (cell.standard { year := 2021, month := 7, day := 6 }).2.value?.map
        (·.conditions .convicted) =
      some (.found .narrows [l3a2018]) ∧
    (cell.standard { year := 2021, month := 7, day := 7 }).1 = "electores" ∧
    (cell.standard { year := 2021, month := 7, day := 7 }).2.value?.map
        (·.conditions .convicted) =
      some (.found .narrows [l3a2018]) ∧
    (cell.standard day2026).2.value?.map (·.headline.value?) = some (some .qualified) ∧
    (cell.standard day2026).2.value?.map (·.effective.value?) =
      some (some
        { groups := [{ group := .convicted, condition := .determined .byCourt [l3a2018] }] }) := by
  and_intros <;> rfl

/-- Someone sentenced under the Penal Code of 1973 is answered by that Code, which the mirror does
not hold: from the first day of the Code of 1995, on both sides of 7 December 2018, and today. -/
theorem a_sentence_under_the_code_of_1973_is_a_gap_after_1996 :
    cell.fire { year := 1996, month := 5, day := 24 } { earlierCode := true } =
      ("code-of-1973", .undetermined [code1973later]) ∧
    cell.fire { year := 2018, month := 12, day := 6 } { earlierCode := true } =
      ("code-of-1973", .undetermined [code1973later]) ∧
    cell.fire { year := 2018, month := 12, day := 7 } { earlierCode := true } =
      ("code-of-1973", .undetermined [code1973later]) ∧
    cell.fire day2026 { earlierCode := true } =
      ("code-of-1973", .undetermined [code1973later]) := by
  and_intros <;> rfl

/-- While that Code was in force it is the general branch's own gap, for everyone. -/
theorem a_sentence_under_the_code_of_1973_has_the_general_gap_until_1996 :
    cell.fire { year := 1996, month := 5, day := 23 } { earlierCode := true } =
      ("electores", .undetermined [code1973]) := by
  and_intros <;> rfl

/-- No text leaves prisoners as such, citizens abroad, the armed forces, the police, naturalised
citizens, ministers of religion or those who cannot read out of the vote: those kinds rest on
the searches. -/
theorem seven_kinds_rest_on_the_searches :
    (cell.standard day2026).2.value?.map (·.conditions .prisoners) =
      some (.searched prisonSearches) ∧
    (cell.standard day2026).2.value?.map (·.conditions .abroad) =
      some (.searched abroadSearches) ∧
    (cell.standard day2026).2.value?.map (·.conditions .military) =
      some (.searched forcesSearches) ∧
    (cell.standard day2026).2.value?.map (·.conditions .police) =
      some (.searched forcesSearches) ∧
    (cell.standard day2026).2.value?.map (·.conditions .naturalised) =
      some (.searched naturalisedSearches) ∧
    (cell.standard day2026).2.value?.map (·.conditions .clergy) =
      some (.searched clergySearches) ∧
    (cell.standard day2026).2.value?.map (·.conditions .illiterate) =
      some (.searched readSearches) := by
  and_intros <;> rfl

/-- Every kind on the checklist is accounted for, found or searched for, in its order. -/
theorem every_kind_is_accounted_for :
    (cell.standard day2026).2.value?.map (·.accounted.map (·.1)) =
      some [.prisoners, .convicted, .underGuardianship, .abroad, .military, .police,
        .naturalised, .clergy, .illiterate] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell's coverage. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.CivicVotingExclusions
