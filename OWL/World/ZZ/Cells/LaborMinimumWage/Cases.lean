import OWL.World.ZZ.Cells.LaborMinimumWage.Encoding

/-!
# Zedland's minimum wage: cases

Each case is a theorem the kernel checks. The law is invented.
-/

namespace OWL.World.ZZ.Cells.LaborMinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- A day in June 2026. -/
def june2026 : Date := { year := 2026, month := 6, day := 1 }

/-- The standard worker gets the statutory rate, and the case pins the amount. -/
theorem standard_worker_gets_statutory_rate :
    (cell.answer june2026 standardWorker).value? =
      some { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } } := by
  and_intros <;> rfl

/-- The answer cites section 3 in both authentic languages. -/
theorem statutory_rate_cites_both_languages :
    (cell.standard june2026).2 =
      .determined { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } }
        [s3, s3fr] := by
  and_intros <;> rfl

/-- The first day of coverage already has the statutory rate. -/
theorem first_day_of_coverage_gets_statutory_rate :
    (cell.standard { year := 2026, month := 1, day := 1 }).1 = "statutory-rate" := by
  and_intros <;> rfl

/-- The day before coverage is a gap, never a guess. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2025, month := 12, day := 31 }).1 = "outside-coverage" ∧
    isPartial (cell.answer { year := 2025, month := 12, day := 31 } standardWorker) = true := by
  and_intros <;> rfl

/-- The last day of 2026 keeps the rate of 2026. -/
theorem last_day_of_2026_keeps_the_old_rate :
    (cell.answer { year := 2026, month := 12, day := 31 } standardWorker).value? =
      some { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } } := by
  and_intros <;> rfl

/-- The amended rate applies from 1 January 2027. -/
theorem amended_rate_from_2027 :
    (cell.answer { year := 2027, month := 1, day := 1 } standardWorker).value? =
      some { rate := { amount := { minor := 1300, currency := "ZZD" }, per := .hour } } := by
  and_intros <;> rfl

/-- The case names the branch it expects to fire, and the apprentice rate is left to a person. -/
theorem apprentice_needs_a_person :
    (cell.fire june2026 { apprentice := true, sector := .general }).1 = "apprentice" ∧
    (cell.fire june2026 { apprentice := true, sector := .general }).2.isDetermined = false := by
  and_intros <;> rfl

/-- The apprentice branch leaves exactly one point to a person: what is reasonable. -/
theorem apprentice_rate_is_one_human_point :
    humanPoints (cell.fire june2026 { apprentice := true, sector := .general }).2 =
      [.human s4 "reasonable" "The Act sets no apprentice rate."] ∧
    isPartial (cell.fire june2026 { apprentice := true, sector := .general }).2 = false := by
  and_intros <;> rfl

/-- The amendment of 2027 changed the rate alone: an apprentice and an agricultural worker keep
their own answers. -/
theorem classes_keep_their_answers_in_2027 :
    cell.fire { year := 2027, month := 1, day := 1 } { apprentice := true, sector := .general } =
      cell.fire june2026 { apprentice := true, sector := .general } ∧
    cell.fire { year := 2027, month := 1, day := 1 }
      { apprentice := false, sector := .agriculture } =
      cell.fire june2026 { apprentice := false, sector := .agriculture } := by
  and_intros <;> rfl

/-- An agricultural worker's rate is delegated to the Agricultural Wages Board. -/
theorem agricultural_worker_is_left_to_the_board :
    (cell.fire june2026 { apprentice := false, sector := .agriculture }).2 =
      .delegated (.body (.other "Agricultural Wages Board")) [s7] := by
  and_intros <;> rfl

/-- An agricultural apprentice falls under section 7, which the text says prevails. -/
theorem agricultural_apprentice_follows_section_7 :
    (cell.fire june2026 { apprentice := true, sector := .agriculture }).1 = "agriculture" ∧
    (cell.fire { year := 2027, month := 3, day := 1 }
      { apprentice := true, sector := .agriculture }).1 = "agriculture" := by
  and_intros <;> rfl

end OWL.World.ZZ.Cells.LaborMinimumWage
