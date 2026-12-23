import OWL.World.ES.Cells.GovLegislatureSelection.Encoding

/-!
# Spain's selection of the legislature: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovLegislatureSelection

open OWL OWL.Topics.Gov.Legislature.Selection.V1

/-- A day in 1990. -/
def day1990 : Date := { year := 1990, month := 6, day := 1 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- From the Constitution's first day the voters elect every Deputy, 350 in all: the seats that
article 19 of the Real Decreto-ley 20/1977 gives the provinces, Ceuta and Melilla. -/
theorem the_voters_elect_the_deputies_from_29_december_1978 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "cortes-generales" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map (·.lower.value?) =
      some (some
        [{ seats := .determined (.exactly 350) [c68seats, cdt8, d19, d19seats, d19cities]
           selection := .direct }]) ∧
    (cell.standard { year := 1985, month := 6, day := 20 }).2.value?.map (·.lower.value?) =
      some (some
        [{ seats := .determined (.exactly 350) [c68seats, cdt8, d19, d19seats, d19cities]
           selection := .direct }]) := by
  and_intros <;> rfl

/-- The chambers that approved the Constitution, while they hold the functions of the Congress and
the Senate, on the first and the last day they may: how each was made up is a gap for the law for
the political reform. -/
theorem the_chambers_that_approved_the_constitution_are_a_gap :
    cell.fire { year := 1978, month := 12, day := 29 } { constituent := true } =
      ("constituent-chambers",
        .determined { lower := .undetermined [reform], upper := .undetermined [reform] }
          [cdt8chambers, d1]) ∧
    (cell.fire { year := 1981, month := 6, day := 15 } { constituent := true }).1 =
      "constituent-chambers" := by
  and_intros <;> rfl

/-- From 16 June 1981, once their mandate has ended, the question on those chambers has the
standard answer, and the standard answer is the same on each side of that day. -/
theorem the_standard_answer_across_16_june_1981 :
    (cell.fire { year := 1981, month := 6, day := 16 } { constituent := true }).1 =
      "cortes-generales" ∧
    (cell.standard { year := 1981, month := 6, day := 15 }).1 = "cortes-generales" ∧
    (cell.standard { year := 1981, month := 6, day := 16 }).1 = "cortes-generales" ∧
    (cell.standard { year := 1981, month := 6, day := 15 }).2 =
      (cell.standard { year := 1981, month := 6, day := 16 }).2 := by
  and_intros <;> rfl

/-- From 21 June 1985 the voters elect 350 Deputies. -/
theorem three_hundred_and_fifty_deputies_from_21_june_1985 :
    (cell.standard { year := 1985, month := 6, day := 21 }).1 = "cortes-generales" ∧
    (cell.standard { year := 1985, month := 6, day := 21 }).2.value?.map (·.lower.value?) =
      some (some [{ seats := .determined (.exactly 350) [c68seats, l162], selection := .direct }]) ∧
    (cell.standard day2026).2.value?.map (·.lower.value?) =
      some (some
        [{ seats := .determined (.exactly 350) [c68seats, l162], selection := .direct }]) := by
  and_intros <;> rfl

/-- The voters elect the Senators of the provinces, the islands, Ceuta and Melilla, and the
Autonomous Communities designate the others; how many each way fills turns on the provinces, the
Statutes and the census, in either order. -/
theorem the_senate_is_filled_two_ways :
    (cell.standard day2026).2.value?.map (·.upper.value?) =
      some (some
        [{ seats := .undetermined [provinces], selection := .direct },
          { seats := .undetermined [statutes, census], selection := .indirect .regions }]) ∧
    (cell.standard day1990).2.value?.map (fun a => Same.same a
      { lower := a.lower
        upper := .determined
          [{ seats := .undetermined [statutes, census], selection := .indirect .regions },
            { seats := .undetermined [provinces], selection := .direct }] [c69designated] }) =
      some true := by
  and_intros <;> rfl

/-- Until the electoral law, how many Senators the voters elect turns on which are the island
provinces, and how many the Communities designate on the Statutes and their inhabitants. -/
theorem the_senate_before_21_june_1985 :
    (cell.standard { year := 1985, month := 6, day := 20 }).2.value?.map (·.upper.value?) =
      some (some
        [{ seats := .undetermined [islandProvinces], selection := .direct },
          { seats := .undetermined [statutes, inhabitants]
            selection := .indirect .regions }]) := by
  and_intros <;> rfl

/-- The Communities' Senators are elected by a body of the Community, not appointed by it: an
appointment would be a different answer. -/
theorem designated_by_an_assembly_not_appointed :
    (cell.standard day2026).2.value?.map (fun a => Same.same a
      { lower := a.lower
        upper := .determined
          [{ seats := .undetermined [provinces], selection := .direct },
            { seats := .undetermined [statutes, census], selection := .appointed .regions }]
          [c69designated] }) = some false ∧
    humanPoints (cell.standard day2026).2 = [] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ES.Cells.GovLegislatureSelection
