import OWL.World.ES.Cells.GovConstitutionAmendment.Encoding

/-!
# Spain's constitutional amendment: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovConstitutionAmendment

open OWL OWL.Topics.Gov.Constitution.Amendment.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- A day in 1980, under the Constitution alone. -/
def day1980 : Date := { year := 1980, month := 6, day := 1 }

/-- A day in 1990, under the Congress's Standing Orders and before the Senate's. -/
def day1990 : Date := { year := 1990, month := 6, day := 1 }

/-- The standard amendment passes each chamber by three fifths of all its members, then fifteen
days pass, as the text counts them. -/
theorem three_fifths_of_each_chamber_then_fifteen_days :
    (cell.standard day2026).1 = "three-fifths" ∧
    (cell.standard day2026).2.value?.map (·.steps) =
      some
        [ .vote .lowerChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .vote .upperChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .wait { count := 15, unit := .unqualifiedDay } ] := by
  and_intros <;> rfl

/-- The joint committee presents a text, and it passes each chamber by three fifths. -/
theorem the_joint_committee_text :
    (cell.fire day2026 { part := .ordinary, passage := .committee, referendum := false }).1 =
      "committee" ∧
    (cell.fire day2026
        { part := .ordinary, passage := .committee, referendum := false }).2.value?.map
          (·.steps) =
      some
        [ .initiative
            [.actor (.other "Comisión de composición paritaria de Diputados y Senadores")],
          .vote .lowerChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .vote .upperChamber
            [{ share := { num := 3, den := 5 }, base := .allMembers, bound := .atLeast }],
          .wait { count := 15, unit := .unqualifiedDay } ] := by
  and_intros <;> rfl

/-- Under article 167.2, the joint committee's text, the Senate's absolute majority, then the
Congress's two thirds. -/
theorem the_committee_text_then_the_senate_majority_then_the_congress_two_thirds :
    (cell.fire day2026 { part := .ordinary, passage := .override, referendum := false }).1 =
      "override" ∧
    (cell.fire day2026
        { part := .ordinary, passage := .override, referendum := false }).2.value?.map
          (·.steps) =
      some
        [ .initiative
            [.actor (.other "Comisión de composición paritaria de Diputados y Senadores")],
          .vote .upperChamber
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }],
          .vote .lowerChamber
            [{ share := { num := 2, den := 3 }, base := .allMembers, bound := .atLeast }],
          .wait { count := 15, unit := .unqualifiedDay } ] := by
  and_intros <;> rfl

/-- Article 167.2 is the same way under the Constitution alone and under the Congress's Standing
Orders. -/
theorem the_override_in_1980_and_1990 :
    (cell.fire day1980 { part := .ordinary, passage := .override, referendum := false }).1 =
      "override" ∧
    (cell.fire day1990 { part := .ordinary, passage := .override, referendum := false }).1 =
      "override" ∧
    (cell.fire day1990
        { part := .ordinary, passage := .override, referendum := false }).2.value?.map
          (·.steps) =
      (cell.fire day2026
        { part := .ordinary, passage := .override, referendum := false }).2.value?.map
          (·.steps) := by
  and_intros <;> rfl

/-- On each way through article 167, a referendum asked for leaves its majority to a person. -/
theorem a_referendum_asked_for_is_left_to_a_person :
    (cell.fire day2026 { part := .ordinary, passage := .agreed, referendum := true }).1 =
      "referendum" ∧
    (cell.fire day2026 { part := .ordinary, passage := .committee, referendum := true }).1 =
      "committee-referendum" ∧
    (cell.fire day2026 { part := .ordinary, passage := .override, referendum := true }).1 =
      "override-referendum" ∧
    (cell.fire day2026 { part := .ordinary, passage := .agreed, referendum := true }).2.value? =
      none ∧
    humanPoints
        (cell.fire day2026 { part := .ordinary, passage := .override, referendum := true }).2 =
      [ratify167] := by
  and_intros <;> rfl

/-- Every part that article 168 names takes its procedure, whatever the other facts, and its
referendum leaves the majority to a person. -/
theorem the_protected_parts_take_article_168 :
    (cell.fire day2026 { part := .revision, passage := .agreed, referendum := false }).1 =
      "protected-part" ∧
    (cell.fire day2026 { part := .preliminary, passage := .committee, referendum := true }).1 =
      "protected-part" ∧
    (cell.fire day2026 { part := .fundamental, passage := .override, referendum := false }).1 =
      "protected-part" ∧
    (cell.fire day2026 { part := .crown, passage := .agreed, referendum := true }).1 =
      "protected-part" ∧
    humanPoints (cell.fire day1980 { part := .crown, passage := .agreed, referendum := false }).2 =
      [ratify168] := by
  and_intros <;> rfl

/-- Under the Constitution alone, the same ways, up to the day before the Congress's Standing
Orders. -/
theorem the_constitution_alone_until_23_february_1982 :
    (cell.standard { year := 1982, month := 2, day := 23 }).1 = "three-fifths" ∧
    (cell.standard { year := 1982, month := 2, day := 23 }).2.value?.map (·.steps) =
      (cell.standard day2026).2.value?.map (·.steps) ∧
    (cell.fire day1980 { part := .ordinary, passage := .committee, referendum := false }).1 =
      "committee" := by
  and_intros <;> rfl

/-- From 24 February 1982 the standard answer also cites article 146.2 of the Congress's Standing
Orders, and the day before it cites the Constitution alone. -/
theorem the_standing_orders_of_the_congress_from_24_february_1982 :
    (cell.standard { year := 1982, month := 2, day := 24 }).1 = "three-fifths" ∧
    (cell.standard { year := 1982, month := 2, day := 24 }).2 =
      .determined { steps := [congressVote, senateVote, fifteenDays] }
        [a167, rc146, a167referendum] ∧
    (cell.standard { year := 1982, month := 2, day := 23 }).2 =
      .determined { steps := [congressVote, senateVote, fifteenDays] } [a167, a167referendum] ∧
    (cell.standard { year := 1994, month := 5, day := 9 }).2.value?.map (·.steps) =
      (cell.standard day2026).2.value?.map (·.steps) ∧
    (cell.fire day1990 { part := .ordinary, passage := .committee, referendum := false }).1 =
      "committee" ∧
    (cell.fire day1990
        { part := .ordinary, passage := .committee, referendum := false }).2.value?.map
          (·.steps) =
      (cell.fire day2026
        { part := .ordinary, passage := .committee, referendum := false }).2.value?.map
          (·.steps) := by
  and_intros <;> rfl

/-- From 10 May 1994 the standard answer also cites article 156.1 of the Senate's Standing Orders,
and the day before it does not. -/
theorem the_standing_orders_of_the_senate_from_10_may_1994 :
    (cell.standard { year := 1994, month := 5, day := 10 }).1 = "three-fifths" ∧
    (cell.standard { year := 1994, month := 5, day := 10 }).2 =
      .determined { steps := [congressVote, senateVote, fifteenDays] }
        [a167, rc146, rs156, a167referendum] ∧
    (cell.standard { year := 1994, month := 5, day := 9 }).2 =
      .determined { steps := [congressVote, senateVote, fifteenDays] }
        [a167, rc146, a167referendum] ∧
    (cell.fire { year := 1994, month := 5, day := 10 }
        { part := .ordinary, passage := .committee, referendum := false }).1 = "committee" := by
  and_intros <;> rfl

/-- From 10 May 1994 the way of article 167.2 also cites article 156.4 of the Senate's Standing
Orders, and the day before it cites the Constitution alone. -/
theorem the_override_cites_the_senate_from_10_may_1994 :
    (cell.fire { year := 1994, month := 5, day := 10 }
        { part := .ordinary, passage := .override, referendum := false }).2 =
      .determined { steps := [jointCommittee, senateMajority, congressTwoThirds, fifteenDays] }
        [a167committee, a167override, rs156override, a167referendum] ∧
    (cell.fire { year := 1994, month := 5, day := 9 }
        { part := .ordinary, passage := .override, referendum := false }).2 =
      .determined { steps := [jointCommittee, senateMajority, congressTwoThirds, fifteenDays] }
        [a167committee, a167override, a167referendum] := by
  and_intros <;> rfl

/-- Nothing in the standard answer is left to a person. -/
theorem nothing_in_the_standard_answer_is_left_to_a_person :
    humanPoints (cell.standard day2026).2 = [] ∧
    isPartial (cell.standard day2026).2 = false := by
  and_intros <;> rfl

/-- The first day the Constitution was in force is covered. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "three-fifths" := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovConstitutionAmendment
