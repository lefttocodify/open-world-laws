import OWL.World.CU.Cells.CivicCitizenshipNaturalisation.Encoding

/-!
# Cuba's residence for naturalisation: the cases of review 486

Each case is a theorem that the kernel checks, written from the text before the cell's
`Encoding.lean`, `Cases.lean` and `NOTES.md` were read.
-/

namespace OWL.World.CU.Cells.CivicCitizenshipNaturalisation

open OWL OWL.Topics.Civic.Citizenship.Naturalisation.V1

/-- The cell covers from 10 April 2019. -/
theorem r486_day_before_coverage :
    (cell.standard { year := 2019, month := 4, day := 9 }).1 = "outside-coverage" := by
  and_intros <;> rfl

/-- Constitution, article 35 a), leaves the period to a law, and the one in force then is not held.
-/
theorem r486_constitution_day_open :
    (cell.standard { year := 2019, month := 4, day := 10 }).2.isDetermined = false := by
  and_intros <;> rfl

/-- On 31 October 2026 the period is still open. -/
theorem r486_last_day_before_ley_open :
    (cell.standard { year := 2026, month := 10, day := 31 }).2.isDetermined = false := by
  and_intros <;> rfl

/-- Before Ley 172, the period of a spouse is open as well. -/
theorem r486_spouse_before_ley_open :
    (cell.fire { year := 2020, month := 6, day := 1 }
      { spouse := true, progenitor := false, partner := false, adopted := false, child := false,
        presidential := false }).2.isDetermined = false := by
  and_intros <;> rfl

/-- Ley 172, article 36.1 b): five years as a permanent resident, from 1 November 2026. -/
theorem r486_ley_day_five_years :
    (cell.standard { year := 2026, month := 11, day := 1 }).2.value?.map
      (fun a => Same.same a.residence { count := 5, unit := .year }) = some true := by
  and_intros <;> rfl

/-- The same on 24 December 2026. -/
theorem r486_december_2026_five_years :
    (cell.standard { year := 2026, month := 12, day := 24 }).2.value?.map
      (fun a => Same.same a.residence { count := 5, unit := .year }) = some true := by
  and_intros <;> rfl

/-- Article 36.1 c): two years for the spouse of a Cuban by birth. -/
theorem r486_spouse_two_years :
    (cell.fire { year := 2026, month := 11, day := 1 }
      { spouse := true, progenitor := false, partner := false, adopted := false, child := false,
        presidential := false }).2.value?.map
      (fun a => Same.same a.residence { count := 2, unit := .year }) = some true := by
  and_intros <;> rfl

/-- Article 36.1 c): two years for the mother or father of a Cuban by birth. -/
theorem r486_progenitor_two_years :
    (cell.fire { year := 2026, month := 11, day := 1 }
      { spouse := false, progenitor := true, partner := false, adopted := false, child := false,
        presidential := false }).2.value?.map
      (fun a => Same.same a.residence { count := 2, unit := .year }) = some true := by
  and_intros <;> rfl

/-- One who is both waits two years. -/
theorem r486_spouse_and_progenitor_two_years :
    (cell.fire { year := 2026, month := 12, day := 24 }
      { spouse := true, progenitor := true, partner := false, adopted := false, child := false,
        presidential := false }).2.value?.map
      (fun a => Same.same a.residence { count := 2, unit := .year }) = some true := by
  and_intros <;> rfl

/-- Article 38.1 g) asks the certificate of an affective union in the cases of article 36.1 c), so a
partner does not wait the five years of anyone. -/
theorem r486_partner_not_five_years :
    ¬ ((cell.fire { year := 2026, month := 11, day := 1 }
      { spouse := false, progenitor := false, partner := true, adopted := false, child := false,
        presidential := false }).2.value?.map
      (fun a => Same.same a.residence { count := 5, unit := .year }) = some true) := by
  decide +kernel

/-- Article 37 sets the requirements of an adopted minor, with no five years of the minor's own. -/
theorem r486_adopted_not_five_years :
    ¬ ((cell.fire { year := 2026, month := 11, day := 1 }
      { spouse := false, progenitor := false, partner := false, adopted := true, child := false,
        presidential := false }).2.value?.map
      (fun a => Same.same a.residence { count := 5, unit := .year }) = some true) := by
  decide +kernel

/-- Article 36.2: a parent by naturalisation asks for a minor child, and article 36.1 asks an
applicant to be of age, so its five years are not the child's. -/
theorem r486_child_not_five_years :
    ¬ ((cell.fire { year := 2026, month := 11, day := 1 }
      { spouse := false, progenitor := false, partner := false, adopted := false, child := true,
        presidential := false }).2.value?.map
      (fun a => Same.same a.residence { count := 5, unit := .year }) = some true) := by
  decide +kernel

/-- Article 40.2 lets the President approve without the requirement of article 36.1 b). -/
theorem r486_presidential_not_five_years :
    ¬ ((cell.fire { year := 2026, month := 11, day := 1 }
      { spouse := false, progenitor := false, partner := false, adopted := false, child :=
        false, presidential := true }).2.value?.map
      (fun a => Same.same a.residence { count := 5, unit := .year }) = some true) := by
  decide +kernel

end OWL.World.CU.Cells.CivicCitizenshipNaturalisation
