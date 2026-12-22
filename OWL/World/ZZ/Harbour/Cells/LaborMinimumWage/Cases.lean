import OWL.World.ZZ.Harbour.Cells.LaborMinimumWage.Encoding

/-!
# Harbour City's minimum wage: cases

Each case is a theorem the kernel checks. A case gives the national answer directly in the local
facts; the composition with Zedland's own cell is a query. The law is invented.
-/

namespace OWL.World.ZZ.Harbour.Cells.LaborMinimumWage

open OWL OWL.Topics.Labor.MinimumWage.V1

/-- A day in August 2026. -/
def august2026 : Date := { year := 2026, month := 8, day := 1 }

/-- A national answer for the cases: 12.50 an hour, citing Zedland's Wage Act. -/
def nationalRate : Outcome Answer :=
  .determined { rate := { amount := { minor := 1250, currency := "ZZD" }, per := .hour } }
    [{ source := "ZZ", provision := "wage-act/3", version := "2026-01-01", language := "en"
       quote := "The minimum wage is 12.50 per hour." }]

/-- The standard worker gets the city's rate. -/
theorem standard_worker_gets_city_rate :
    (cell.answer august2026 standardWorker).value? =
      some { rate := { amount := { minor := 1500, currency := "ZZD" }, per := .hour } } := by
  and_intros <;> rfl

/-- Before the bylaw, the city has no rule of its own, and says where it looked. -/
theorem no_city_rate_before_the_bylaw :
    (cell.standard { year := 2026, month := 6, day := 30 }).1 = "no-city-rate" ∧
    (cell.standard { year := 2026, month := 6, day := 30 }).2 = .noRule searches [b1] := by
  and_intros <;> rfl

/-- The branch before the bylaw cites no text and rests on the searches its answer reports. -/
theorem branch_before_the_bylaw_rests_on_searches :
    beforeBylaw.general.basis = [] ∧ beforeBylaw.general.searched = searches := by
  and_intros <;> rfl

/-- The bylaw's rate applies from its first day. -/
theorem city_rate_from_the_first_day :
    (cell.standard { year := 2026, month := 7, day := 1 }).1 = "city-rate" := by
  and_intros <;> rfl

/-- The bylaw's classes begin with the bylaw: the day before, an apprentice and a share fisher had
the answer of any worker. -/
theorem classes_begin_with_the_bylaw :
    (cell.fire { year := 2026, month := 6, day := 30 }
      { apprentice := true, shareFisher := false, national := nationalRate }).1 = "no-city-rate" ∧
    (cell.fire { year := 2026, month := 6, day := 30 }
      { apprentice := false, shareFisher := true, national := nationalRate }).1 = "no-city-rate" ∧
    (cell.fire { year := 2026, month := 7, day := 1 }
      { apprentice := true, shareFisher := false, national := nationalRate }).1 = "apprentice" ∧
    (cell.fire { year := 2026, month := 7, day := 1 }
      { apprentice := false, shareFisher := true, national := nationalRate }).1 =
        "share-fisher" := by
  and_intros <;> rfl

/-- A share fisher's pay rests on custom: an outside blocker, a finished answer. -/
theorem share_fisher_is_paid_by_custom :
    blockersOf (cell.fire august2026
      { apprentice := false, shareFisher := true, national := nationalRate }).2 =
      [.outside .custom "the pay of a share fisher, by the custom of the harbour"] ∧
    isPartial (cell.fire august2026
      { apprentice := false, shareFisher := true, national := nationalRate }).2 = false := by
  and_intros <;> rfl

/-- An apprentice gets the national answer, citing the bylaw first. -/
theorem apprentice_takes_the_national_rate :
    (cell.fire august2026
      { apprentice := true, shareFisher := false, national := nationalRate }).2 =
      nationalRate.cite [b4] := by
  and_intros <;> rfl

/-- Without Zedland's answer, the apprentice's rate shows the missing fact by name. -/
theorem apprentice_alone_lacks_the_national_answer :
    blockersOf (cell.fire august2026
      { apprentice := true, shareFisher := false, national := national.missing }).2 =
      [.fact "cell:ZZ:labor.minimum-wage"] := by
  and_intros <;> rfl

/-- An apprentice who is a share fisher falls under two exceptions and the bylaw does not say
which prevails: the answer is the conflict gap, naming both. -/
theorem apprentice_share_fisher_is_a_conflict :
    (cell.fire august2026
      { apprentice := true, shareFisher := true, national := nationalRate }).1 = "conflict" ∧
    isPartial (cell.fire august2026
      { apprentice := true, shareFisher := true, national := nationalRate }).2 = true := by
  and_intros <;> rfl

/-- The day before coverage is a gap. -/
theorem day_before_coverage_is_a_gap :
    (cell.standard { year := 2025, month := 12, day := 31 }).1 = "outside-coverage" := by
  and_intros <;> rfl

end OWL.World.ZZ.Harbour.Cells.LaborMinimumWage
