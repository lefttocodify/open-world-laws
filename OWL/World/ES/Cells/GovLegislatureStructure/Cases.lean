import OWL.World.ES.Cells.GovLegislatureStructure.Encoding

/-!
# Spain's structure of the legislature: cases

Each case is a theorem that the kernel checks.
-/

namespace OWL.World.ES.Cells.GovLegislatureStructure

open OWL OWL.Topics.Gov.Legislature.Structure.V1

/-- A day in 1990. -/
def day1990 : Date := { year := 1990, month := 6, day := 1 }

/-- A day in 2026. -/
def day2026 : Date := { year := 2026, month := 6, day := 1 }

/-- From the Constitution's first day the Cortes Generales have two chambers, each elected for
four years. -/
theorem two_chambers_of_four_years_from_29_december_1978 :
    (cell.standard { year := 1978, month := 12, day := 29 }).1 = "cortes-generales" ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map (·.lower.term.value?) =
      some (some { term := some { count := 4, unit := .year } }) ∧
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map
      (·.upper.value?.map (·.term.value?)) =
      some (some (some { term := some { count := 4, unit := .year } })) := by
  decide +kernel

/-- Until the electoral law, the number of Deputies is in the rules in force before the
Constitution, which the text mirror does not hold. -/
theorem the_deputies_are_a_gap_until_20_june_1985 :
    (cell.standard { year := 1978, month := 12, day := 29 }).2.value?.map (·.lower.seats) =
      some (.undetermined [decree]) ∧
    (cell.standard { year := 1985, month := 6, day := 20 }).2.value?.map (·.lower.seats) =
      some (.undetermined [decree]) ∧
    isPartial (cell.standard { year := 1985, month := 6, day := 20 }).2 = true := by
  decide +kernel

/-- From 21 June 1985 the Congress has 350 Deputies. -/
theorem three_hundred_and_fifty_deputies_from_21_june_1985 :
    (cell.standard { year := 1985, month := 6, day := 21 }).1 = "cortes-generales" ∧
    (cell.standard { year := 1985, month := 6, day := 21 }).2.value?.map
      (·.lower.seats.value?) = some (some (.exactly 350)) ∧
    (cell.standard day2026).2.value?.map (·.lower.seats.value?) = some (some (.exactly 350)) := by
  decide +kernel

/-- The Senate's size turns on which provinces and Communities there are and on the Communities'
populations, by the census of article 165.4 from 21 June 1985; before then the rules in force
before the Constitution also stand in the way. -/
theorem the_senators_turn_on_the_provinces_and_the_communities :
    (cell.standard { year := 1985, month := 6, day := 20 }).2.value?.map
      (·.upper.value?.map (·.seats)) =
      some (some (.undetermined [decree, provinces, statutes, inhabitants])) ∧
    (cell.standard { year := 1985, month := 6, day := 21 }).2.value?.map
      (·.upper.value?.map (·.seats)) = some (some (.undetermined [provinces, statutes, census])) ∧
    (cell.standard day2026).2.value?.map (·.upper.value?.map (·.seats)) =
      some (some (.undetermined [provinces, statutes, census])) := by
  decide +kernel

/-- Four years are the same term as 48 months, for each chamber, and no person's judgment is
needed anywhere in the answer. -/
theorem forty_eight_months_and_nothing_for_a_person :
    (cell.standard day1990).2.value?.map (fun a => Same.same a.lower.term
      (.determined { term := some { count := 48, unit := .month } } [c68term])) = some true ∧
    (cell.standard day1990).2.value?.map (fun a => Same.same (a.upper.value?.map (·.term))
      (some (.determined { term := some { count := 48, unit := .month } } [c69term]))) =
      some true ∧
    humanPoints (cell.standard day2026).2 = [] := by
  decide +kernel

/-- The day before the Constitution came into force is outside the cell. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 1978, month := 12, day := 28 }).1 = "outside-coverage" := by
  decide

end OWL.World.ES.Cells.GovLegislatureStructure
