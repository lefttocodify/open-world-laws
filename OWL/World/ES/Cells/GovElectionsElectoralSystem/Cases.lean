import OWL.World.ES.Cells.GovElectionsElectoralSystem.Encoding

/-!
# Spain's electoral system: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovElectionsElectoralSystem

open OWL OWL.Topics.Gov.Elections.ElectoralSystem.V1

/-- A day in 1990. -/
def day1990 : Date := { year := 1990, month := 6, day := 1 }

/-- A day in December 2026, after the wording of article 161 of 3 July 2026. -/
def day2026 : Date := { year := 2026, month := 12, day := 1 }

/-- Three per cent of the valid votes in each province. -/
def three : Threshold :=
  { level := { share := { num := 3, den := 100 }, base := .validVotes, bound := .atLeast }
    scope := .district }

/-- Under the decree-law, from the first day the cell covers to the last before the electoral law,
the provinces elect 348 Diputados and Ceuta and Melilla one each. -/
theorem three_hundred_and_forty_eight_and_two_under_the_decree :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "congreso" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map
      (fun a => a.parts.value?.map (fun ps => ps.map (·.seats.value?))) =
      some (some [some (.exactly 348), some (.exactly 2)]) ∧
    (cell.standard { year := 1985, month := 6, day := 20 }).2.value?.map
      (fun a => a.parts.value?.map (fun ps => ps.map (·.seats.value?))) =
      some (some [some (.exactly 348), some (.exactly 2)]) := by
  and_intros <;> rfl

/-- Under the decree-law the provinces already share their seats by the d'Hondt method, and Ceuta
and Melilla each elect one Diputado by the most votes. -/
theorem dhondt_and_the_most_votes_under_the_decree :
    (cell.standard { year := 1982, month := 10, day := 1 }).2.value?.map
      (fun a => a.parts.value?.map (fun ps => ps.map (·.formula))) =
      some (some [.proportional .dHondt, .plurality]) := by
  and_intros <;> rfl

/-- Under the decree-law a list needs 3 per cent of the valid votes in the district; Ceuta and
Melilla have no threshold. -/
theorem three_per_cent_in_each_district_under_the_decree :
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map
      (fun a => a.parts.value?.map (fun ps => ps.map (·.threshold.value?))) =
      some (some [some (some three), some none]) ∧
    (cell.standard { year := 1985, month := 6, day := 20 }).2.value?.map
      (fun a => a.parts.value?.map (fun ps => ps.map (·.threshold.value?))) =
      some (some [some (some three), some none]) := by
  and_intros <;> rfl

/-- What changes on 21 June 1985: until the day before, the decree-law's own list gives each
province from 3 to 33 Diputados; from that day the electoral law sets a least of two and no
most. -/
theorem from_three_to_thirty_three_until_20_june_1985_and_then_at_least_two :
    (cell.standard { year := 1985, month := 6, day := 20 }).2.value?.map
      (fun a => a.parts.value?.map (fun ps => ps.map (·.magnitude.value?))) =
      some (some [some (.between 3 33), some (.exactly 1)]) ∧
    (cell.standard { year := 1985, month := 6, day := 21 }).2.value?.map
      (fun a => a.parts.value?.map (fun ps => ps.map (·.magnitude.value?))) =
      some (some [some (.atLeast 2), some (.exactly 1)]) := by
  and_intros <;> rfl

/-- The branch before the electoral law rests on the Constitution, the districts and seats of
article 19 of the decree-law, the rules of its article 20, and its article 69, which sends to
them. -/
theorem what_the_answer_under_the_decree_rests_on :
    since1978.general.basis =
      [c68, c68proportional, cdt8, d19, d19seats, d19cities, d20threshold, d20dhondt,
        d20quotients, d20plurality, d69] := by
  and_intros <;> rfl

/-- From 21 June 1985 the provinces elect 348 Diputados and Ceuta and Melilla one each. -/
theorem three_hundred_and_forty_eight_and_two_from_21_june_1985 :
    (cell.standard { year := 1985, month := 6, day := 21 }).1 = "congreso" ∧
    (cell.standard { year := 1985, month := 6, day := 21 }).2.value?.map
      (fun a => a.parts.value?.map (fun ps => ps.map (·.seats.value?))) =
      some (some [some (.exactly 348), some (.exactly 2)]) ∧
    (cell.standard day2026).2.value?.map
      (fun a => a.parts.value?.map (fun ps => ps.map (·.seats.value?))) =
      some (some [some (.exactly 348), some (.exactly 2)]) := by
  and_intros <;> rfl

/-- The provinces share their seats by the d'Hondt method, two at least in each, and Ceuta and
Melilla each elect one Diputado by the most votes. -/
theorem dhondt_in_the_provinces_and_the_most_votes_in_ceuta_and_melilla :
    (cell.standard day1990).2.value?.map (fun a => a.parts.value?.map (fun ps => ps.map
      (·.formula))) = some (some [.proportional .dHondt, .plurality]) ∧
    (cell.standard day1990).2.value?.map
      (fun a => a.parts.value?.map (fun ps => ps.map (·.magnitude.value?))) =
      some (some [some (.atLeast 2), some (.exactly 1)]) := by
  and_intros <;> rfl

/-- In each province a list needs 3 per cent of the valid votes there; Ceuta and Melilla have no
threshold. -/
theorem three_per_cent_in_each_province_and_none_in_ceuta_and_melilla :
    (cell.standard day1990).2.value?.map
      (fun a => a.parts.value?.map (fun ps => ps.map (·.threshold.value?))) =
      some (some [some (some three), some none]) ∧
    (cell.standard day2026).2.value?.map
      (fun a => a.parts.value?.map (fun ps => ps.map (·.threshold.value?))) =
      some (some [some (some three), some none]) := by
  and_intros <;> rfl

/-- The parts are compared as a set: Ceuta and Melilla first is the same answer. Three hundredths
in each province is the same threshold as 3 per cent, and 3 per cent in the nation is not. -/
theorem the_parts_in_any_order :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { parts := .determined
          [ { seats := .determined (.exactly 2) [l162min]
              formula := .plurality
              magnitude := .determined (.exactly 1) [l162min]
              threshold := .determined none [l163plurality] },
            { seats := .determined (.exactly 348) [l162]
              formula := .proportional .dHondt
              magnitude := .determined (.atLeast 2) [l162min]
              threshold := .determined
                (some
                  { level := { share := { num := 3, den := 100 }, base := .validVotes,
                               bound := .atLeast }
                    scope := .district })
                [l163threshold] } ]
          [l163dhondt] }) = some true ∧
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { parts := .determined
          [ { seats := .determined (.exactly 348) [l162]
              formula := .proportional .dHondt
              magnitude := .determined (.atLeast 2) [l162min]
              threshold := .determined
                (some
                  { level := { share := { num := 3, den := 100 }, base := .validVotes,
                               bound := .atLeast }
                    scope := .nation })
                [l163threshold] },
            { seats := .determined (.exactly 2) [l162min]
              formula := .plurality
              magnitude := .determined (.exactly 1) [l162min]
              threshold := .determined none [l163plurality] } ]
          [l163dhondt] }) = some false := by
  and_intros <;> rfl

/-- On no day the cell covers does anything stand in the way, and no person's judgment is needed. -/
theorem nothing_stands_in_the_way :
    blockersOf (cell.standard { year := 1978, month := 12, day := 29 }).2 = [] ∧
    blockersOf (cell.standard { year := 1985, month := 6, day := 20 }).2 = [] ∧
    humanPoints (cell.standard { year := 1985, month := 6, day := 20 }).2 = [] ∧
    blockersOf (cell.standard { year := 1985, month := 6, day := 21 }).2 = [] ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovElectionsElectoralSystem
