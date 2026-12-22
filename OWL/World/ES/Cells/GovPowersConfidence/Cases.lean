import OWL.World.ES.Cells.GovPowersConfidence.Encoding

/-!
# Spain's confidence: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovPowersConfidence

open OWL OWL.Topics.Gov.Powers.Confidence.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- A tenth of the Deputies move the motion, five days pass, and more than half of all the
Deputies adopt it. -/
theorem censure_takes_a_tenth_five_days_and_a_majority_of_all :
    (cell.standard day2026).2.value?.map (·.motion.value?) =
      some (some
        [ .initiative
            [.members .lowerChamber
              (.share
                { share := { num := 1, den := 10 }, base := .allMembers, bound := .atLeast })],
          .wait { count := 5, unit := .unqualifiedDay },
          .vote .lowerChamber
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }] ]) := by
  and_intros <;> rfl

/-- The motion names the successor. -/
theorem the_candidate_succeeds :
    (cell.standard day2026).2.value?.map (·.follows.value?) = some (some .successor) := by
  and_intros <;> rfl

/-- The five days are counted as the text counts them. -/
theorem the_wait_is_five_days_as_the_text_counts :
    ((cell.standard day2026).2.value?.map (·.motion.value?.map (·.contains
      (.wait { count := 5, unit := .unqualifiedDay })))) = some (some true) := by
  and_intros <;> rfl

/-- Nothing in the answer is a gap or left to a person. -/
theorem nothing_is_left_open :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- From 24 February 1982 the vote also cites article 177.5 of the Congress's Standing Orders, and
the day before it cites the Constitution alone. -/
theorem article_177_from_24_february_1982 :
    (cell.standard { year := 1982, month := 2, day := 24 }).1 = "censure" ∧
    (cell.standard { year := 1982, month := 2, day := 24 }).2.value?.map (·.motion) =
      some (.determined
        [ .initiative [.members .lowerChamber (.share tenthOfAllMembers)],
          .wait { count := 5, unit := .unqualifiedDay },
          .vote .lowerChamber [majorityOfAllMembers] ]
        [a113move, a113wait, a113, rc177]) ∧
    (cell.standard { year := 1982, month := 2, day := 23 }).2.value?.map (·.motion) =
      some (.determined
        [ .initiative [.members .lowerChamber (.share tenthOfAllMembers)],
          .wait { count := 5, unit := .unqualifiedDay },
          .vote .lowerChamber [majorityOfAllMembers] ]
        [a113move, a113wait, a113]) := by
  and_intros <;> rfl

/-- The first day the Constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "censure" := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovPowersConfidence
