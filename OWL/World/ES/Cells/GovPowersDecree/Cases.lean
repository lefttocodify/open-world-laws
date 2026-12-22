import OWL.World.ES.Cells.GovPowersDecree.Encoding

/-!
# Spain's decree: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovPowersDecree

open OWL OWL.Topics.Gov.Powers.Decree.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The Government makes a decree-law alone. -/
theorem the_government_decides :
    (cell.standard day2026).2.value?.map (·.make.value?) = some (some [.decision .cabinet]) := by
  and_intros <;> rfl

/-- A decree-law may not touch five matters: the duties of title I beside its rights. -/
theorem five_matters_are_excluded :
    (cell.standard day2026).2.value?.map (·.matters.value?) =
      some (some
        (.allBut
          [.institutions, .rights, .other "deberes de los ciudadanos regulados en el Título I",
            .regions, .elections])) := by
  and_intros <;> rfl

/-- The Congress votes within thirty days, as the text counts them, by more than half of the
members present, with more than half of all its members there. -/
theorem the_congress_votes_within_thirty_days :
    (cell.standard day2026).2.value?.map (·.approve.value?) =
      some (some
        [ .deadline { count := 30, unit := .unqualifiedDay } .unstated,
          .vote .lowerChamber
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }] ]) := by
  and_intros <;> rfl

/-- Once the Congress is dissolved, its standing committee votes within the thirty days, by more
than half of the members present, with more than half of all its members there. -/
theorem the_standing_committee_votes_within_thirty_days :
    (cell.fire day2026 { dissolved := true }).1 = "congress-dissolved" ∧
    (cell.fire day2026 { dissolved := true }).2.value?.map (·.approve.value?) =
      some (some
        [ .deadline { count := 30, unit := .unqualifiedDay } .unstated,
          .vote (.other "Diputación Permanente")
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }] ]) ∧
    isPartial (cell.fire day2026 { dissolved := true }).2 = false := by
  and_intros <;> rfl

/-- Before the Congress's Standing Orders of 1982, how its standing committee votes is a gap. -/
theorem before_1982_the_standing_committee_is_a_gap :
    (cell.fire { year := 1982, month := 2, day := 23 } { dissolved := true }).1 =
      "congress-dissolved" ∧
    (cell.fire { year := 1982, month := 2, day := 23 } { dissolved := true }).2.value?.map
      (·.approve.value?) = some none ∧
    isPartial (cell.fire { year := 1982, month := 2, day := 23 } { dissolved := true }).2 =
      true := by
  and_intros <;> rfl

/-- From 24 February 1982 the Standing Orders give the standing committee's majority and quorum. -/
theorem the_standing_orders_from_24_february_1982 :
    (cell.fire { year := 1982, month := 2, day := 24 } { dissolved := true }).1 =
      "congress-dissolved" ∧
    isPartial (cell.fire { year := 1982, month := 2, day := 24 } { dissolved := true }).2 =
      false := by
  and_intros <;> rfl

/-- With the Congress in office, nothing is left open. -/
theorem nothing_is_left_open :
    (cell.standard day2026).1 = "decree-law" ∧
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- On the first day the Constitution was in force, the Congress votes as it does today. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "decree-law" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map (·.approve.value?) =
      some (some
        [ .deadline { count := 30, unit := .unqualifiedDay } .unstated,
          .vote .lowerChamber
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }] ]) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovPowersDecree
