import OWL.World.CU.Cells.GovHeadOfStateTermLimit.Encoding

/-!
# Cuba's head-of-state term limit: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.CU.Cells.GovHeadOfStateTermLimit

open OWL OWL.Topics.Gov.HeadOfState.TermLimit.V1

/-- A day before the Ley Electoral of 2019. -/
def early2019 : Date := { year := 2019, month := 5, day := 2 }

/-- A day under the Ley Electoral of 2019 and before the Ley No. 136/2020. -/
def day2020 : Date := { year := 2020, month := 3, day := 1 }

/-- The day before the Ley Electoral of 2019 came into force. -/
def lastBefore127 : Date := { year := 2019, month := 7, day := 12 }

/-- The first day of the Ley Electoral of 2019. -/
def firstOf127 : Date := { year := 2019, month := 7, day := 13 }

/-- The day before the Ley No. 136/2020 came into force. -/
def lastBefore136 : Date := { year := 2020, month := 12, day := 23 }

/-- The first day of the Ley No. 136/2020. -/
def firstOf136 : Date := { year := 2020, month := 12, day := 24 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The term is five years, and one person serves two periods at most, with the words that say so.
-/
theorem five_years_and_two_periods :
    (cell.standard day2026).1 = "presidential-period" ∧
    (cell.standard day2026).2 =
      .determined
        { term := .determined { count := 5, unit := .year } [a126term, p8]
          limit := .determined (.total 2) [a126limit, e11, p11] }
        [a125, a126term, p8, a126limit, e11, p11] := by
  and_intros <;> rfl

/-- The standard answer is finished: nothing in it is left open or to a person. -/
theorem standard_answer_is_finished :
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The first day of the Constitution already has the five years and the two periods, which rest on
it alone. -/
theorem first_day_is_covered :
    (cell.standard { year := 2019, month := 4, day := 10 }).1 = "presidential-period" ∧
    (cell.standard { year := 2019, month := 4, day := 10 }).2 =
      .determined
        { term := .determined { count := 5, unit := .year } [a126term]
          limit := .determined (.total 2) [a126limit] }
        [a125, a126term, a126limit] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 2019, month := 4, day := 9 }).2 = true := by
  and_intros <;> rfl

/-- The Ley Electoral backs the limit from 13 July 2019, and not the day before. -/
theorem electoral_law_joins_the_limit :
    ((cell.standard lastBefore127).2.value?.map (·.limit)) =
      some (.determined (.total 2) [a126limit]) ∧
    ((cell.standard firstOf127).2.value?.map (·.limit)) =
      some (.determined (.total 2) [a126limit, e11]) := by
  and_intros <;> rfl

/-- The Ley No. 136/2020 backs the limit from 24 December 2020, and not the day before. -/
theorem law_136_joins_the_limit :
    ((cell.standard lastBefore136).2.value?.map (·.limit)) =
      some (.determined (.total 2) [a126limit, e11]) ∧
    ((cell.standard firstOf136).2.value?.map (·.limit)) =
      some (.determined (.total 2) [a126limit, e11, p11]) := by
  and_intros <;> rfl

/-- The reform of article 127 on 18 July 2025 leaves the answer as it was the day before. -/
theorem same_after_the_reform_of_2025 :
    (cell.standard { year := 2025, month := 7, day := 18 }).1 = "presidential-period" ∧
    (cell.standard { year := 2025, month := 7, day := 18 }).2 =
      (cell.standard { year := 2025, month := 7, day := 17 }).2 := by
  and_intros <;> rfl

/-- After a break the term is still five years, and the limit is left to a person in each version.
-/
theorem break_leaves_the_limit_to_a_person :
    (cell.fire early2019 { holding := .elected, brokenService := true }).1 =
      "broken-service" ∧
    ((cell.fire early2019 { holding := .elected, brokenService := true }).2.value?.map
      (·.term)) = some (.determined { count := 5, unit := .year } [a126term]) ∧
    ((cell.fire early2019 { holding := .elected, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [afterBreak]) ∧
    (cell.fire day2020 { holding := .elected, brokenService := true }).1 =
      "broken-service" ∧
    ((cell.fire day2020 { holding := .elected, brokenService := true }).2.value?.map
      (·.term)) = some (.determined { count := 5, unit := .year } [a126term]) ∧
    ((cell.fire day2020 { holding := .elected, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [returnAfterBreak]) ∧
    (cell.fire day2026 { holding := .elected, brokenService := true }).1 =
      "broken-service" ∧
    ((cell.fire day2026 { holding := .elected, brokenService := true }).2.value?.map
      (·.term)) = some (.determined { count := 5, unit := .year } [a126term]) ∧
    ((cell.fire day2026 { holding := .elected, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [returnAfterBreak]) := by
  and_intros <;> rfl

/-- The first President's time is open until the Ley Electoral, which gives the rest of the
mandate. -/
theorem first_president_serves_the_rest_of_the_mandate :
    (cell.fire lastBefore127 { holding := .firstElection, brokenService := false }).1 =
      "first-election" ∧
    ((cell.fire lastBefore127 { holding := .firstElection, brokenService := false }).2.value?.map
      (·.term)) = some (.undetermined [firstLength]) ∧
    ((cell.fire lastBefore127 { holding := .firstElection, brokenService := false }).2.value?.map
      (·.limit)) = some (.undetermined [shortCounts]) ∧
    (cell.fire firstOf127 { holding := .firstElection, brokenService := false }).1 =
      "first-election" ∧
    ((cell.fire firstOf127 { holding := .firstElection, brokenService := false }).2.value?.map
      (·.term)) = some (.undetermined [restOfMandate]) ∧
    ((cell.fire firstOf127 { holding := .firstElection, brokenService := false }).2.value?.map
      (·.limit)) = some (.undetermined [shortCounts]) ∧
    (cell.fire day2026 { holding := .firstElection, brokenService := false }).1 =
      "first-election" ∧
    ((cell.fire day2026 { holding := .firstElection, brokenService := false }).2.value?.map
      (·.term)) = some (.undetermined [restOfMandate]) ∧
    ((cell.fire day2026 { holding := .firstElection, brokenService := false }).2.value?.map
      (·.limit)) = some (.undetermined [shortCounts]) := by
  and_intros <;> rfl

/-- A replacement's term and limit are left to a person in each version. -/
theorem replacement_is_open :
    (cell.fire early2019 { holding := .replacement, brokenService := false }).1 =
      "replacement-president" ∧
    ((cell.fire early2019 { holding := .replacement, brokenService := false }).2.value?.map
      (·.term)) = some (.undetermined [replacementLength]) ∧
    ((cell.fire early2019 { holding := .replacement, brokenService := false }).2.value?.map
      (·.limit)) = some (.undetermined [shortCounts]) ∧
    (cell.fire day2020 { holding := .replacement, brokenService := false }).1 =
      "replacement-president" ∧
    ((cell.fire day2020 { holding := .replacement, brokenService := false }).2.value?.map
      (·.term)) = some (.undetermined [replacementElectoral]) ∧
    ((cell.fire day2020 { holding := .replacement, brokenService := false }).2.value?.map
      (·.limit)) = some (.undetermined [shortCounts]) ∧
    (cell.fire day2026 { holding := .replacement, brokenService := false }).1 =
      "replacement-president" ∧
    ((cell.fire day2026 { holding := .replacement, brokenService := false }).2.value?.map
      (·.term)) = some (.undetermined [replacementSince2020]) ∧
    ((cell.fire day2026 { holding := .replacement, brokenService := false }).2.value?.map
      (·.limit)) = some (.undetermined [shortCounts]) := by
  and_intros <;> rfl

/-- A President kept on serves until a successor is elected, which is no length, and gains no
period by it. -/
theorem kept_on_until_a_successor :
    (cell.fire early2019 { holding := .keptOn, brokenService := false }).1 =
      "kept-on" ∧
    ((cell.fire early2019 { holding := .keptOn, brokenService := false }).2.value?.map
      (·.term)) = some (.undetermined [untilSuccessor]) ∧
    ((cell.fire early2019 { holding := .keptOn, brokenService := false }).2.value?.map
      (·.limit)) = some (.determined (.total 2) [a126limit]) ∧
    (cell.fire day2020 { holding := .keptOn, brokenService := false }).1 =
      "kept-on" ∧
    ((cell.fire day2020 { holding := .keptOn, brokenService := false }).2.value?.map
      (·.term)) = some (.undetermined [untilSuccessor]) ∧
    ((cell.fire day2020 { holding := .keptOn, brokenService := false }).2.value?.map
      (·.limit)) = some (.determined (.total 2) [a126limit]) ∧
    (cell.fire day2026 { holding := .keptOn, brokenService := false }).1 =
      "kept-on" ∧
    ((cell.fire day2026 { holding := .keptOn, brokenService := false }).2.value?.map
      (·.term)) = some (.undetermined [untilSuccessor]) ∧
    ((cell.fire day2026 { holding := .keptOn, brokenService := false }).2.value?.map
      (·.limit)) = some (.determined (.total 2) [a126limit]) := by
  and_intros <;> rfl

/-- The interim holder serves until the election, and from 24 December 2020 for 180 days at most.
-/
theorem interim_for_180_days_at_most :
    (cell.fire early2019 { holding := .interim, brokenService := false }).1 =
      "interim-president" ∧
    ((cell.fire early2019 { holding := .interim, brokenService := false }).2.value?.map
      (·.term)) = some (.undetermined [untilElection]) ∧
    ((cell.fire early2019 { holding := .interim, brokenService := false }).2.value?.map
      (·.limit)) = some (.undetermined [interimCounts]) ∧
    (cell.fire lastBefore136 { holding := .interim, brokenService := false }).1 =
      "interim-president" ∧
    ((cell.fire lastBefore136 { holding := .interim, brokenService := false }).2.value?.map
      (·.term)) = some (.undetermined [untilElection]) ∧
    ((cell.fire lastBefore136 { holding := .interim, brokenService := false }).2.value?.map
      (·.limit)) = some (.undetermined [interimCounts]) ∧
    (cell.fire firstOf136 { holding := .interim, brokenService := false }).1 =
      "interim-president" ∧
    ((cell.fire firstOf136 { holding := .interim, brokenService := false }).2.value?.map
      (·.term)) = some (.undetermined [interimMaximum]) ∧
    ((cell.fire firstOf136 { holding := .interim, brokenService := false }).2.value?.map
      (·.limit)) = some (.undetermined [interimCounts]) := by
  and_intros <;> rfl

/-- Before the Ley No. 136/2020 too, the answers for a replacement and for the interim holder wait
for no law: what is open is left to a person. -/
theorem vacancy_waits_for_no_law :
    isPartial (cell.fire early2019 { holding := .replacement, brokenService := false }).2 =
      false ∧
    isPartial (cell.fire lastBefore127 { holding := .replacement, brokenService := false }).2 =
      false ∧
    isPartial (cell.fire firstOf127 { holding := .replacement, brokenService := false }).2 =
      false ∧
    isPartial (cell.fire lastBefore136 { holding := .replacement, brokenService := false }).2 =
      false ∧
    isPartial (cell.fire early2019 { holding := .interim, brokenService := false }).2 =
      false ∧
    isPartial (cell.fire lastBefore127 { holding := .interim, brokenService := false }).2 =
      false ∧
    isPartial (cell.fire firstOf127 { holding := .interim, brokenService := false }).2 =
      false ∧
    isPartial (cell.fire lastBefore136 { holding := .interim, brokenService := false }).2 =
      false := by
  and_intros <;> rfl

/-- A person in two classes at once is answered by the branch for how they hold the office, and the
limit there keeps the point of the break: version 1. -/
theorem break_stays_open_in_every_class_1 :
    (cell.fire early2019 { holding := .firstElection, brokenService := true }).1 =
      "first-election" ∧
    ((cell.fire early2019 { holding := .firstElection, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [shortCounts, afterBreak]) ∧
    (cell.fire early2019 { holding := .replacement, brokenService := true }).1 =
      "replacement-president" ∧
    ((cell.fire early2019 { holding := .replacement, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [shortCounts, afterBreak]) ∧
    (cell.fire early2019 { holding := .keptOn, brokenService := true }).1 =
      "kept-on" ∧
    ((cell.fire early2019 { holding := .keptOn, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [afterBreak]) ∧
    (cell.fire early2019 { holding := .interim, brokenService := true }).1 =
      "interim-president" ∧
    ((cell.fire early2019 { holding := .interim, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [interimCounts, afterBreak]) := by
  and_intros <;> rfl

/-- A person in two classes at once is answered by the branch for how they hold the office, and the
limit there keeps the point of the break: version 2. -/
theorem break_stays_open_in_every_class_2 :
    (cell.fire day2020 { holding := .firstElection, brokenService := true }).1 =
      "first-election" ∧
    ((cell.fire day2020 { holding := .firstElection, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [shortCounts, returnAfterBreak]) ∧
    (cell.fire day2020 { holding := .replacement, brokenService := true }).1 =
      "replacement-president" ∧
    ((cell.fire day2020 { holding := .replacement, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [shortCounts, returnAfterBreak]) ∧
    (cell.fire day2020 { holding := .keptOn, brokenService := true }).1 =
      "kept-on" ∧
    ((cell.fire day2020 { holding := .keptOn, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [returnAfterBreak]) ∧
    (cell.fire day2020 { holding := .interim, brokenService := true }).1 =
      "interim-president" ∧
    ((cell.fire day2020 { holding := .interim, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [interimCounts, returnAfterBreak]) := by
  and_intros <;> rfl

/-- A person in two classes at once is answered by the branch for how they hold the office, and the
limit there keeps the point of the break: version 3. -/
theorem break_stays_open_in_every_class_3 :
    (cell.fire day2026 { holding := .firstElection, brokenService := true }).1 =
      "first-election" ∧
    ((cell.fire day2026 { holding := .firstElection, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [shortCounts, returnAfterBreak]) ∧
    (cell.fire day2026 { holding := .replacement, brokenService := true }).1 =
      "replacement-president" ∧
    ((cell.fire day2026 { holding := .replacement, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [shortCounts, returnAfterBreak]) ∧
    (cell.fire day2026 { holding := .keptOn, brokenService := true }).1 =
      "kept-on" ∧
    ((cell.fire day2026 { holding := .keptOn, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [returnAfterBreak]) ∧
    (cell.fire day2026 { holding := .interim, brokenService := true }).1 =
      "interim-president" ∧
    ((cell.fire day2026 { holding := .interim, brokenService := true }).2.value?.map
      (·.limit)) = some (.undetermined [interimCounts, returnAfterBreak]) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovHeadOfStateTermLimit
