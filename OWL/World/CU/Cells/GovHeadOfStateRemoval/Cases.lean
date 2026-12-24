import OWL.World.CU.Cells.GovHeadOfStateRemoval.Encoding

/-!
# Cuba's removal of the head of state: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovHeadOfStateRemoval

open OWL OWL.Topics.Gov.HeadOfState.Removal.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Today there are two ways, each for a cause the law states. A third of all the deputies or more
start a revocation, and three votes follow, each by more than half of the valid votes. The Assembly
declares an incapacity by more than half of all the deputies. -/
theorem revocation_and_incapacity_today :
    (cell.standard day2026).1 = "revocation-or-incapacity" ∧
    ((cell.standard day2026).2.value?.map (·.ways.value?)) =
      some (some
        [.forCause
          [.initiative
            [.members .legislature
              (.share
                { share := { num := 1, den := 3 }, base := .allMembers, bound := .atLeast })],
           .vote .legislature
            [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
           .vote .legislature
            [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
           .vote .legislature
            [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]],
         .forCause
          [.vote .legislature
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) := by
  and_intros <;> rfl

/-- Today's standard answer is finished: nothing in it is left open or to a person. -/
theorem standard_answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The first day of the Ley No. 136/2020 already has both ways. -/
theorem first_day_of_law_136_has_both_ways :
    (cell.standard { year := 2020, month := 12, day := 24 }).1 = "revocation-or-incapacity" ∧
    (cell.standard { year := 2020, month := 12, day := 24 }).2 = (cell.standard day2026).2 := by
  and_intros <;> rfl

/-- The day before, the first of the Ley No. 135/2020, has the revocation alone. -/
theorem only_revocation_on_the_day_of_law_135 :
    (cell.standard { year := 2020, month := 12, day := 23 }).1 = "assembly-revocation" ∧
    ((cell.standard { year := 2020, month := 12, day := 23 }).2.value?.map (·.ways.value?)) =
      some (some
        [.forCause
          [.initiative
            [.members .legislature
              (.share
                { share := { num := 1, den := 3 }, base := .allMembers, bound := .atLeast })],
           .vote .legislature
            [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
           .vote .legislature
            [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
           .vote .legislature
            [{ share := { num := 1, den := 2 }, base := .validVotes, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }]]]) := by
  and_intros <;> rfl

/-- On the last day before the Ley No. 135/2020, the causes and the steps are left to a person, on
the words of the Ley Electoral. -/
theorem causes_left_to_a_person_before_law_135 :
    cell.standard { year := 2020, month := 12, day := 22 } =
      ("assembly-revocation", .undetermined [causes2019]) ∧
    causes2019.isHuman = true := by
  and_intros <;> rfl

/-- The first day of the Ley No. 131/2019 and the day before it have the same standard answer. -/
theorem law_131_leaves_the_causes_open :
    cell.standard { year := 2020, month := 1, day := 15 } =
      ("assembly-revocation", .undetermined [causes2019]) ∧
    cell.standard { year := 2020, month := 1, day := 16 } =
      ("assembly-revocation", .undetermined [causes2019]) := by
  and_intros <;> rfl

/-- The words that leave the causes to the law are those of the Ley No. 72 until 12 July 2019, and
those of the Ley Electoral of 2019 from the next day. -/
theorem electoral_law_changes_the_words :
    cell.standard { year := 2019, month := 7, day := 12 } =
      ("assembly-revocation", .undetermined [causes1992]) ∧
    cell.standard { year := 2019, month := 7, day := 13 } =
      ("assembly-revocation", .undetermined [causes2019]) := by
  and_intros <;> rfl

/-- The Constitution's first day is covered, and its causes are left to a person. -/
theorem first_day_is_covered :
    cell.standard { year := 2019, month := 4, day := 10 } =
      ("assembly-revocation", .undetermined [causes1992]) := by
  and_intros <;> rfl

/-- The day before the Constitution of 2019 is outside the cell. -/
theorem day_before_is_outside :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

/-- During an exceptional or disaster situation today, whether the Consejo de Defensa Nacional
removes is left to a person, with a gap for the rules the mirror does not hold. -/
theorem exceptional_situation_today :
    cell.fire day2026 { exceptional := true } =
      ("exceptional-situation", .undetermined [council136, councilRules]) ∧
    council136.isHuman = true ∧
    councilRules.isOpen = true := by
  and_intros <;> rfl

/-- The same situation on each side of the first days of the Leyes No. 135 and No. 136. -/
theorem exceptional_situation_in_december_2020 :
    cell.fire { year := 2020, month := 12, day := 22 } { exceptional := true } =
      ("exceptional-situation", .undetermined [council2020, councilRules, causes2019]) ∧
    cell.fire { year := 2020, month := 12, day := 23 } { exceptional := true } =
      ("exceptional-situation", .undetermined [council135, councilRules]) ∧
    cell.fire { year := 2020, month := 12, day := 24 } { exceptional := true } =
      ("exceptional-situation", .undetermined [council136, councilRules]) := by
  and_intros <;> rfl

/-- The same situation in 2019 and on the first day of the Ley No. 131/2019. -/
theorem exceptional_situation_before_december_2020 :
    cell.fire { year := 2019, month := 7, day := 12 } { exceptional := true } =
      ("exceptional-situation", .undetermined [council2019, councilRules, causes1992]) ∧
    cell.fire { year := 2019, month := 7, day := 13 } { exceptional := true } =
      ("exceptional-situation", .undetermined [council2019, councilRules, causes2019]) ∧
    cell.fire { year := 2020, month := 1, day := 15 } { exceptional := true } =
      ("exceptional-situation", .undetermined [council2019, councilRules, causes2019]) ∧
    cell.fire { year := 2020, month := 1, day := 16 } { exceptional := true } =
      ("exceptional-situation", .undetermined [council2020, councilRules, causes2019]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovHeadOfStateRemoval
