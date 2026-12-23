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

/-- From the Constitution's first day the voters elect every Deputy, and until the electoral law
how many is in the rules in force before, which the text mirror does not hold. -/
theorem the_voters_elect_the_deputies_from_29_december_1978 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "cortes-generales" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map (·.lower.value?) =
      some (some [{ seats := .undetermined [decree], selection := .direct }]) ∧
    (cell.standard { year := 1985, month := 6, day := 20 }).2.value?.map (·.lower.value?) =
      some (some [{ seats := .undetermined [decree], selection := .direct }]) := by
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

/-- Until the electoral law, the Senators the voters elect also turn on the rules in force before
the Constitution, and those the Communities designate on their inhabitants. -/
theorem the_senate_before_21_june_1985 :
    (cell.standard { year := 1985, month := 6, day := 20 }).2.value?.map (·.upper.value?) =
      some (some
        [{ seats := .undetermined [decree, provinces], selection := .direct },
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
