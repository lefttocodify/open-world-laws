import OWL.World.CU.Cells.GovLegislatureStructure.Encoding

/-!
# Cuba's structure of the legislature: the cases of review 416

Each case is a theorem that the kernel checks, written from the text. The first thirteen were
written before the cell's `Encoding.lean`, `Cases.lean` and `NOTES.md` were first read, and the
others after the cell was amended and before the amended files were read.
-/

namespace OWL.World.CU.Cells.GovLegislatureStructure

open OWL OWL.Topics.Gov.Legislature.Structure.V1

/-- Article 105 of the Constitution: the Assembly is elected for five years. -/
def r416_art105 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-105", version := "2019-04-10",
    language := "es",
    quote := "La Asamblea Nacional del Poder Popular es elegida por un período de cinco años." }

/-- Article 103 of the Constitution: the Assembly is the only body with legislative power. -/
def r416_art103 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-103", version := "2019-04-10",
    language := "es",
    quote := "es el único órgano con potestad constituyente y legislativa en la República." }

/-- On 10 April 2019 the Assembly is elected for five years. -/
theorem r416_five_years_on_the_first_day :
    Same.same
      ((cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.lower.term))
      (some (.determined { term := some { count := 5, unit := .year } } [r416_art105])) = true := by
  and_intros <;> rfl

/-- On 13 July 2019, the first day of the electoral law, the term is five years. -/
theorem r416_five_years_from_the_electoral_law :
    Same.same
      ((cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.lower.term))
      (some (.determined { term := some { count := 5, unit := .year } } [r416_art105])) = true := by
  and_intros <;> rfl

/-- On 24 December 2026 the term is five years. -/
theorem r416_five_years_at_the_reading :
    Same.same
      ((cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map (·.lower.term))
      (some (.determined { term := some { count := 5, unit := .year } } [r416_art105])) = true := by
  and_intros <;> rfl

/-- There is one Assembly, so no upper chamber, on 10 April 2019. -/
theorem r416_one_chamber_on_the_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => Same.same a.upper (.notApplicable "one chamber" [r416_art103])) =
      some true := by
  and_intros <;> rfl

/-- There is one Assembly, so no upper chamber, on 24 December 2026. -/
theorem r416_one_chamber_at_the_reading :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => Same.same a.upper (.notApplicable "one chamber" [r416_art103])) =
      some true := by
  and_intros <;> rfl

/-- On 12 July 2019 the law that set the number of deputies, the Ley 72 of 1992, is not
in the mirror, so the number is not settled. -/
theorem r416_seats_not_settled_before_the_electoral_law :
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map
      (fun a => isPartial a.lower.seats) = some true := by
  and_intros <;> rfl

/-- Since 13 July 2019 the number follows from each municipality's population, which the
texts do not give. -/
theorem r416_seats_not_settled_under_the_electoral_law :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => isPartial a.lower.seats) = some true := by
  and_intros <;> rfl

/-- What the number of seats waits for is facts or texts, not a judgment. -/
theorem r416_seats_are_no_point_for_a_person :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => humanPoints a.lower.seats) = some [] := by
  and_intros <;> rfl

/-- A deputy chosen for a vacant seat sits in the one Assembly. -/
theorem r416_vacancy_has_one_chamber :
    (cell.fire { year := 2026, month := 12, day := 24 }
      { ninth := false, extended := false, vacancy := true }).2.value?.map
      (fun a => Same.same a.upper (.notApplicable "one chamber" [r416_art103])) =
      some true := by
  and_intros <;> rfl

/-- An Assembly whose period is extended is still the only chamber. -/
theorem r416_extended_has_one_chamber :
    (cell.fire { year := 2026, month := 12, day := 24 }
      { ninth := false, extended := true, vacancy := false }).2.value?.map
      (fun a => Same.same a.upper (.notApplicable "one chamber" [r416_art103])) =
      some true := by
  and_intros <;> rfl

/-- The IX Legislatura was a single Assembly too. -/
theorem r416_ninth_has_one_chamber :
    (cell.fire { year := 2019, month := 4, day := 10 }
      { ninth := true, extended := false, vacancy := false }).2.value?.map
      (fun a => Same.same a.upper (.notApplicable "one chamber" [r416_art103])) =
      some true := by
  and_intros <;> rfl

/-- The number of deputies of the IX Legislatura was set by a law the mirror does not hold. -/
theorem r416_ninth_seats_not_settled :
    (cell.fire { year := 2019, month := 4, day := 10 }
      { ninth := true, extended := false, vacancy := false }).2.value?.map
      (fun a => isPartial a.lower.seats) = some true := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the days the cell covers. -/
theorem r416_day_before_the_constitution_is_outside :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- On 12 July 2019, the last day of the Ley 72 of 1992, deputies are elected for five years. -/
theorem r416_five_years_on_the_last_day_of_the_1992_law :
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map (·.lower.term.value?) =
      some (some { term := some { count := 5, unit := .year } }) := by
  and_intros <;> rfl

/-- Article 14 of the Ley 72 gives a ratio, so what the seats wait for on 12 July 2019 is no
judgment. -/
theorem r416_seats_wait_for_no_person_under_the_1992_law :
    (cell.standard { year := 2019, month := 7, day := 12 }).2.value?.map
      (fun a => humanPoints a.lower.seats) = some [] := by
  and_intros <;> rfl

/-- Articles 125 and 153 of the Ley 72 say who fills a vacant seat, so on 12 July 2019 no missing
text stands in the way of the term. -/
theorem r416_vacancy_term_before_2019_07_13_waits_for_no_text :
    (cell.fire { year := 2019, month := 7, day := 12 }
      { ninth := false, extended := false, vacancy := true }).2.value?.map
      (fun a => isPartial a.lower.term) = some false := by
  and_intros <;> rfl

/-- Article 105 of the Constitution says how long an extension lasts, so no missing text stands
in the way of the term. -/
theorem r416_extended_term_before_2019_07_13_waits_for_no_text :
    (cell.fire { year := 2019, month := 7, day := 12 }
      { ninth := false, extended := true, vacancy := false }).2.value?.map
      (fun a => isPartial a.lower.term) = some false := by
  and_intros <;> rfl

/-- The IX Legislatura was chosen for five years under article 11 of the Ley 72. -/
theorem r416_ninth_term_under_the_1992_law :
    (cell.fire { year := 2019, month := 7, day := 12 }
      { ninth := true, extended := false, vacancy := false }).2.value?.map (·.lower.term.value?) =
      some (some { term := some { count := 5, unit := .year } }) := by
  and_intros <;> rfl

/-- From 13 July 2019 the IX Legislatura keeps the mandate it was chosen for, of five years. -/
theorem r416_ninth_term_after_the_1992_law :
    (cell.fire { year := 2019, month := 7, day := 13 }
      { ninth := true, extended := false, vacancy := false }).2.value?.map (·.lower.term.value?) =
      some (some { term := some { count := 5, unit := .year } }) := by
  and_intros <;> rfl

/-- From 13 July 2019 the number of deputies of the IX Legislatura waits for no judgment. -/
theorem r416_ninth_seats_after_the_1992_law_wait_for_no_person :
    (cell.fire { year := 2019, month := 7, day := 13 }
      { ninth := true, extended := false, vacancy := false }).2.value?.map
      (fun a => humanPoints a.lower.seats) = some [] := by
  and_intros <;> rfl

/-- On 15 January 2020 the term is five years. -/
theorem r416_five_years_on_the_day_before_the_assembly_law :
    (cell.standard { year := 2020, month := 1, day := 15 }).2.value?.map (·.lower.term.value?) =
      some (some { term := some { count := 5, unit := .year } }) := by
  and_intros <;> rfl

/-- On 16 January 2020, the first day of the Ley 131, the term is five years. -/
theorem r416_five_years_from_the_assembly_law :
    (cell.standard { year := 2020, month := 1, day := 16 }).2.value?.map (·.lower.term.value?) =
      some (some { term := some { count := 5, unit := .year } }) := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovLegislatureStructure
