import OWL.World.CU.Cells.GovLegislatureDissolution.Encoding

/-!
# Cuba's dissolution of the legislature: the cases of review 417

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovLegislatureDissolution

open OWL OWL.Topics.Gov.Legislature.Dissolution.V1

/-- Article 105 of the Constitution: the Assembly is elected for five years. -/
def r417_art105 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-105", version := "2019-04-10",
    language := "es",
    quote := "La Asamblea Nacional del Poder Popular es elegida por un período de cinco años." }

/-- On 10 April 2019 no text gives anyone the power to dissolve the Assembly. -/
theorem r417_no_way_on_the_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map (·.ways.value?) =
      some (some []) := by
  and_intros <;> rfl

/-- On 10 April 2019 there is no power whose use a bar could limit. -/
theorem r417_no_bars_on_the_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => Same.same a.bars (.notApplicable "a fixed term" [r417_art105])) = some true := by
  and_intros <;> rfl

/-- On 13 July 2019, the first day of the electoral law, there is still no way. -/
theorem r417_no_way_under_the_electoral_law :
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map (·.ways.value?) =
      some (some []) := by
  and_intros <;> rfl

/-- On 13 July 2019 there is still no power for a bar to limit. -/
theorem r417_no_bars_under_the_electoral_law :
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map
      (fun a => Same.same a.bars (.notApplicable "a fixed term" [r417_art105])) = some true := by
  and_intros <;> rfl

/-- On 24 December 2026 there is no way. -/
theorem r417_no_way_at_the_reading :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map (·.ways.value?) =
      some (some []) := by
  and_intros <;> rfl

/-- On 24 December 2026 there is no power for a bar to limit. -/
theorem r417_no_bars_at_the_reading :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => Same.same a.bars (.notApplicable "a fixed term" [r417_art105])) = some true := by
  and_intros <;> rfl

/-- On 17 July 2025, the day before the constitutional reform, there is no way. -/
theorem r417_no_way_before_the_reform :
    (cell.standard { year := 2025, month := 7, day := 17 }).2.value?.map (·.ways.value?) =
      some (some []) := by
  and_intros <;> rfl

/-- On 18 July 2025 the reform of article 127 gives no one a power to dissolve. -/
theorem r417_no_way_after_the_reform :
    (cell.standard { year := 2025, month := 7, day := 18 }).2.value?.map (·.ways.value?) =
      some (some []) := by
  and_intros <;> rfl

/-- The text settles the answer: nothing waits for a missing text, a fact or a judgment. -/
theorem r417_nothing_is_left_open :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => blockersOf a) = some [] ∧
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => blockersOf a) = some [] := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the days the cell covers. -/
theorem r417_day_before_the_constitution_is_outside :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovLegislatureDissolution
