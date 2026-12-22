import OWL.World.ES.Cells.GovEmergencyPowers.Encoding

/-!
# Spain's emergency powers: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovEmergencyPowers

open OWL OWL.Topics.Gov.EmergencyPowers.V1

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 3, day := 1 }

/-- The Government moves, and the Congress authorises the state of exception. -/
theorem the_government_moves_and_the_congress_authorises :
    (cell.standard day2026).2.value?.map (·.declare.value?) =
      some (some
        [ .initiative [.actor .cabinet],
          .vote .lowerChamber
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }] ]) := by
  and_intros <;> rfl

/-- One declaration lasts at most thirty days, as the text counts them. -/
theorem one_declaration_lasts_thirty_days :
    (cell.standard day2026).2.value?.map (·.lasts.value?) =
      some (some { count := 30, unit := .unqualifiedDay }) := by
  and_intros <;> rfl

/-- An extension takes the same steps. -/
theorem an_extension_takes_the_same_steps :
    (cell.standard day2026).2.value?.map (·.renew.value?) =
      (cell.standard day2026).2.value?.map (·.declare.value?) := by
  and_intros <;> rfl

/-- With its one extension, a state of exception lasts at most sixty days. -/
theorem the_longest_is_sixty_days :
    (cell.standard day2026).2.value?.map (·.longest.value?) =
      some (some (some { count := 60, unit := .unqualifiedDay })) := by
  and_intros <;> rfl

/-- Only the rights of article 55.1 may be suspended. -/
theorem only_the_listed_rights :
    (cell.standard day2026).2.value?.map (·.rights.value?) =
      some (some (.only [.liberty, .habeasCorpus, .home, .privacy, .movement, .expression,
        .assembly, .strike])) := by
  and_intros <;> rfl

/-- With the Congress in office, nothing is left open. -/
theorem nothing_is_left_open :
    (cell.standard day2026).1 = "state-of-exception" ∧
    isPartial (cell.standard day2026).2 = false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- Once the Congress is dissolved, its standing committee authorises, by the majority of the
members present, with a majority of its members there. -/
theorem the_standing_committee_authorises_after_a_dissolution :
    (cell.fire day2026 { dissolved := true }).1 = "congress-dissolved" ∧
    (cell.fire day2026 { dissolved := true }).2.value?.map (·.declare.value?) =
      some (some
        [ .initiative [.actor .cabinet],
          .vote (.other "Diputación Permanente")
            [{ share := { num := 1, den := 2 }, base := .membersPresent, bound := .moreThan }]
            [{ share := { num := 1, den := 2 }, base := .allMembers, bound := .moreThan }] ]) ∧
    isPartial (cell.fire day2026 { dissolved := true }).2 = false := by
  and_intros <;> rfl

/-- Before 24 February 1982, how the standing committee votes is a gap, in both versions. -/
theorem before_1982_the_standing_committee_is_a_gap :
    (cell.fire { year := 1980, month := 1, day := 1 } { dissolved := true }).1 =
      "congress-dissolved" ∧
    (cell.fire { year := 1980, month := 1, day := 1 } { dissolved := true }).2.value?.map
      (·.declare.value?) = some none ∧
    (cell.fire { year := 1982, month := 2, day := 23 } { dissolved := true }).1 =
      "congress-dissolved" ∧
    (cell.fire { year := 1982, month := 2, day := 23 } { dissolved := true }).2.value?.map
      (·.renew.value?) = some none ∧
    (cell.fire { year := 1982, month := 2, day := 23 } { dissolved := true }).2.value?.map
      (·.lasts.value?) = some (some { count := 30, unit := .unqualifiedDay }) := by
  and_intros <;> rfl

/-- The standing committee's vote is determined from 24 February 1982, the day the mirror dates
the Congress's Standing Orders. -/
theorem the_standing_orders_from_24_february_1982 :
    (cell.fire { year := 1982, month := 2, day := 24 } { dissolved := true }).1 =
      "congress-dissolved" ∧
    isPartial (cell.fire { year := 1982, month := 2, day := 24 } { dissolved := true }).2 =
      false ∧
    isPartial (cell.fire { year := 1982, month := 2, day := 23 } { dissolved := true }).2 =
      true := by
  and_intros <;> rfl

/-- From 6 June 1981 the Organic Law 4/1981 is cited beside the Constitution, with the same
steps. -/
theorem the_organic_law_from_6_june_1981 :
    (cell.standard { year := 1981, month := 6, day := 6 }).1 = "state-of-exception" ∧
    (cell.standard { year := 1981, month := 6, day := 6 }).2.value?.map (·.declare) =
      some (.determined [cabinetMoves, congressVote] [a116, lo13, lo14, a79quorum, a79majority]) ∧
    (cell.standard { year := 1981, month := 6, day := 6 }).2.value?.map (·.renew) =
      some (.determined [cabinetMoves, congressVote]
        [a116length, a116, lo15, a79quorum, a79majority]) ∧
    (cell.standard { year := 1981, month := 6, day := 5 }).2.value?.map (·.declare) =
      some (.determined [cabinetMoves, congressVote] [a116, a79quorum, a79majority]) := by
  and_intros <;> rfl

/-- The first day the Constitution was in force is covered, with the same steps. -/
theorem first_day_is_covered :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "state-of-exception" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map (·.declare.value?) =
      (cell.standard day2026).2.value?.map (·.declare.value?) ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 29 }).2 = false := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is a gap. -/
theorem day_before_the_constitution_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" ∧
    isPartial (cell.standard { year := 1978, month := 12, day := 28 }).2 = true := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovEmergencyPowers
