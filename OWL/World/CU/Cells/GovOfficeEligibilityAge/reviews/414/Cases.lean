import OWL.World.CU.Cells.GovOfficeEligibilityAge.Encoding

/-!
# Cuba's eligibility age for office: the cases of review 414

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.GovOfficeEligibilityAge

open OWL OWL.Topics.Gov.Office.EligibilityAge.V1

/-- Article 103 of the Constitution: the Assembly is the only body with legislative power. -/
def r414_art103 : Cite :=
  { source := "CU", provision := "goc-2019-406-ex5/articulo-103", version := "2019-04-10",
    language := "es",
    quote := "es el único órgano con potestad constituyente y legislativa en la República." }

/-- On 10 April 2019, a person must be thirty-five to be President of the Republic. -/
theorem r414_president_thirty_five_on_the_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (·.headOfState.value?) = some (some { years := 35 }) := by
  and_intros <;> rfl

/-- On 24 December 2020, the first day of the law on the President, the minimum is thirty-five. -/
theorem r414_president_thirty_five_under_the_president_law :
    (cell.standard { year := 2020, month := 12, day := 24 }).2.value?.map
      (·.headOfState.value?) = some (some { years := 35 }) := by
  and_intros <;> rfl

/-- On 17 July 2025, the eve of the reform of article 127, the minimum is thirty-five. -/
theorem r414_president_thirty_five_before_the_reform :
    (cell.standard { year := 2025, month := 7, day := 17 }).2.value?.map
      (·.headOfState.value?) = some (some { years := 35 }) := by
  and_intros <;> rfl

/-- On 18 July 2025 the reform removes the upper limit and keeps the minimum of thirty-five. -/
theorem r414_president_thirty_five_from_the_reform :
    (cell.standard { year := 2025, month := 7, day := 18 }).2.value?.map
      (·.headOfState.value?) = some (some { years := 35 }) := by
  and_intros <;> rfl

/-- On 24 December 2026 the minimum is thirty-five. -/
theorem r414_president_thirty_five_at_the_reading :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.headOfState.value?) = some (some { years := 35 }) := by
  and_intros <;> rfl

/-- On 10 April 2019, before the electoral law, a deputy must be eighteen. -/
theorem r414_deputy_eighteen_on_the_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (·.lowerChamber.value?) = some (some { years := 18 }) := by
  and_intros <;> rfl

/-- On 13 July 2019, the first day of the electoral law, a deputy must be eighteen. -/
theorem r414_deputy_eighteen_from_the_electoral_law :
    (cell.standard { year := 2019, month := 7, day := 13 }).2.value?.map
      (·.lowerChamber.value?) = some (some { years := 18 }) := by
  and_intros <;> rfl

/-- On 24 December 2026 a deputy must be eighteen. -/
theorem r414_deputy_eighteen_at_the_reading :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (·.lowerChamber.value?) = some (some { years := 18 }) := by
  and_intros <;> rfl

/-- The Assembly is the only chamber, so no age for an upper chamber exists, on the first day. -/
theorem r414_no_upper_chamber_on_the_first_day :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.value?.map
      (fun a => Same.same a.upperChamber (.notApplicable "one chamber" [r414_art103])) =
      some true := by
  and_intros <;> rfl

/-- The Assembly is the only chamber on 24 December 2026. -/
theorem r414_no_upper_chamber_at_the_reading :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => Same.same a.upperChamber (.notApplicable "one chamber" [r414_art103])) =
      some true := by
  and_intros <;> rfl

/-- Before the reform, the limit of sixty years bars no second period: the minimum is
still thirty-five for a person past sixty elected again. -/
theorem r414_second_period_past_sixty_before_the_reform :
    (cell.fire { year := 2025, month := 7, day := 17 }
      { pastSixty := true, accession := .secondPeriod }).2.value?.map (·.headOfState.value?) =
      some (some { years := 35 }) := by
  and_intros <;> rfl

/-- On the first day, the minimum for a second period is thirty-five. -/
theorem r414_second_period_on_the_first_day :
    (cell.fire { year := 2019, month := 4, day := 10 }
      { pastSixty := false, accession := .secondPeriod }).2.value?.map (·.headOfState.value?) =
      some (some { years := 35 }) := by
  and_intros <;> rfl

/-- The limit of sixty years is for the President alone: a person past sixty is elected a
deputy from eighteen. -/
theorem r414_deputy_past_sixty_is_eighteen :
    (cell.fire { year := 2019, month := 4, day := 10 }
      { pastSixty := true, accession := .firstPeriod }).2.value?.map (·.lowerChamber.value?) =
      some (some { years := 18 }) := by
  and_intros <;> rfl

/-- The day before the Constitution came into force is outside the days the cell covers. -/
theorem r414_day_before_the_constitution_is_outside :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.CU.Cells.GovOfficeEligibilityAge
